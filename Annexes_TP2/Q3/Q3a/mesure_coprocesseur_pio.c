#include <stdint.h>
#include <stdio.h>
#include "system.h"
#include "io.h"
#include "sys/alt_timestamp.h"

static unsigned lire_timer(void)
{
    IOWR(TIMER_0_BASE, 4, 0);
    unsigned bas = IORD(TIMER_0_BASE, 4) & 0xffffu;
    unsigned haut = IORD(TIMER_0_BASE, 5) & 0xffffu;
    return (haut << 16) | bas;
}

static unsigned calculer_racine(uint32_t valeur)
{
    IOWR(SQRT_START_BASE, 0, 0);
    IOWR(SQRT_A_BASE, 0, valeur);
    IOWR(SQRT_START_BASE, 0, 1);

    for (unsigned attente = 0; attente < 1000000; ++attente) {
        if (IORD(SQRT_DONE_BASE, 0) & 1u)
            return IORD(SQRT_RESULT_BASE, 0) & 0xffffu;
    }
    IOWR(SQRT_START_BASE, 0, 0);
    return UINT32_MAX;
}

enum { TAILLE = 200, ESSAIS = 100 };
static volatile uint32_t entrees[TAILLE];
static volatile uint32_t resultats[TAILLE];

int main(void)
{
    for (unsigned i = 0; i < TAILLE; ++i)
        entrees[i] = i * i;
    if (alt_timestamp_start() < 0) return 1;

    unsigned debut = lire_timer();
    for (unsigned essai = 0; essai < ESSAIS; ++essai) {
        for (unsigned i = 0; i < TAILLE; ++i) {
            resultats[i] = calculer_racine(entrees[i]);
            if (resultats[i] == UINT32_MAX) {
                printf("Delai depasse pour %u\n", (unsigned)entrees[i]);
                return 1;
            }
        }
    }
    unsigned cycles = debut - lire_timer();

    for (unsigned i = 0; i < TAILLE; ++i) {
        if (resultats[i] != i) {
            printf("Erreur pour %u : %u au lieu de %u\n",
                   i * i, (unsigned)resultats[i], i);
            return 1;
        }
    }
    printf("%u cycles pour 20000 calculs\n", cycles);
    return 0;
}
