#include <stdint.h>
#include <stdio.h>
#include "system.h"
#include "io.h"

#ifndef TIMER_BASE
#define TIMER_BASE TIMER_0_BASE
#endif

#ifndef TIMER_FREQ
#ifdef TIMER_0_FREQ
#define TIMER_FREQ TIMER_0_FREQ
#else
#define TIMER_FREQ 50000000u
#endif
#endif

enum {
    REG_START = 0,
    REG_A = 4,
    REG_RESULTAT = 8,
    REG_STATUS = 12,
    TAILLE = 200,
    ESSAIS = 100,
    NB_CALCULS = TAILLE * ESSAIS
};

static volatile uint32_t entrees[TAILLE];
static volatile uint32_t resultats[TAILLE];

/* Lancement du compteur en mode continu. La periode reste celle de Qsys. */
void start_cnt(void)
{
    IOWR(TIMER_BASE, 1, 0x8u);  /* STOP */
    IOWR(TIMER_BASE, 1, 0x6u);  /* START + CONT */
}

/* Lecture du compteur par capture. */
unsigned int val_cnt(void)
{
    IOWR(TIMER_BASE, 4, 0);

    return ((IORD(TIMER_BASE, 5) & 0xFFFFu) << 16)
         |  (IORD(TIMER_BASE, 4) & 0xFFFFu);
}

static uint32_t fpga_sqrt_avalon(uint32_t valeur)
{
    IOWR(SQRT_AVALON_INSTR_BASE, REG_START, 0);
    IOWR(SQRT_AVALON_INSTR_BASE, REG_A, valeur);
    IOWR(SQRT_AVALON_INSTR_BASE, REG_START, 1);

    for (unsigned attente = 0; attente < 1000000u; ++attente) {
        if (IORD(SQRT_AVALON_INSTR_BASE, REG_STATUS) & 1u) {
            uint32_t racine = IORD(SQRT_AVALON_INSTR_BASE, REG_RESULTAT) & 0xFFFFu;
            IOWR(SQRT_AVALON_INSTR_BASE, REG_START, 0);
            return racine;
        }
    }
    IOWR(SQRT_AVALON_INSTR_BASE, REG_START, 0);
    return UINT32_MAX;
}

int main(void)
{
    const char nom_essai[] = "Q5 - Utilisation d'un composant directement associé au Nios";

    for (unsigned i = 0; i < TAILLE; ++i)
        entrees[i] = i * i;

    start_cnt();
    uint32_t rechargement = ((IORD(TIMER_BASE, 3) & 0xFFFFu) << 16)
                         |  (IORD(TIMER_BASE, 2) & 0xFFFFu);
    uint32_t debut = val_cnt();

    for (unsigned essai = 0; essai < ESSAIS; ++essai) {
        for (unsigned i = 0; i < TAILLE; ++i)
            resultats[i] = 0;

        for (unsigned i = 0; i < TAILLE; ++i) {
            uint32_t racine = fpga_sqrt_avalon(entrees[i]);
            if (racine == UINT32_MAX) {
                printf("Delai depasse pour %u\n", (unsigned)entrees[i]);
                return 1;
            }
            resultats[i] = racine;
        }
    }

    uint32_t fin = val_cnt();
    uint32_t cycles = debut - fin;
    /* Correction si la serie chevauche un rechargement du decompteur. */
    if (fin > debut)
        cycles += rechargement + 1u;

    for (unsigned i = 0; i < TAILLE; ++i) {
        if (resultats[i] != i) {
            printf("Erreur pour %u : %u au lieu de %u\n",
                   i * i, (unsigned)resultats[i], i);
            return 1;
        }
    }
    /* Deux decimales avec printf entier, compatible avec le petit BSP. */
    unsigned cycles_moy_100 = (unsigned)(((uint64_t)cycles * 100u
                                         + NB_CALCULS / 2u) / NB_CALCULS);
    uint64_t diviseur_us = (uint64_t)NB_CALCULS * TIMER_FREQ;
    unsigned us_moy_100 = (unsigned)(((uint64_t)cycles * 100000000u
                                      + diviseur_us / 2u) / diviseur_us);

    puts("Nom de l'essai | Calculs | Cycles totaux | Cycles/racine | us/racine");
    printf("%s | %u | %u | %u.%02u | %u.%02u\n",
           nom_essai, (unsigned)NB_CALCULS, (unsigned)cycles,
           cycles_moy_100 / 100u, cycles_moy_100 % 100u,
           us_moy_100 / 100u, us_moy_100 % 100u);
    return 0;
}
