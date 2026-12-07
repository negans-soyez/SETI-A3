
#include <stdio.h>
#include <stdint.h>
#include "sys/alt_timestamp.h"
#include "system.h"
#include "alt_types.h"
#include "io.h"

#define valmax 0xFFFFFFFFUL

unsigned int *timer = (volatile unsigned int *) 0x82109000;


/* Lancement du compteur en mode continu */
void start_cnt()
{
    timer[1] = 0x8;       // STOP
    //timer[2] = 0xFFFF;    // Periode basse
    //timer[3] = 0xFFFF;    // Periode haute
    timer[1] = 0x6;       // START + CONT
}

/* Lecture du compteur */
unsigned int val_cnt(void)
{
    IOWR(TIMER_BASE, 4, 0);  // Capture du compteur

    return ((IORD(TIMER_BASE, 5) & 0xFFFF) << 16)
           | (IORD(TIMER_BASE, 4) & 0xFFFF);
}

/* Calcul */
unsigned int calcul_sqrt(alt_u32 A, int n) {
    signed int R = 0;        // alt_32 : entier signé 32 bits (nécessaire car R peut être négatif)
    unsigned int Z = 0;       // alt_u32 : entier non signé 32 bits
    unsigned int D = A;

    int i;
    for( i = n - 1; i >= 0; i--) {
        // Terme de division (puissance 2^(2n-2))
    	unsigned int terme_division = (1UL << (2 * n - 2));

        if (R >= 0) {
            R = R * 4 + (D / terme_division) - (4 * Z + 1);
        } else {
            R = R * 4 + (D / terme_division) + (4 * Z + 3);
        }

        if (R >= 0) {
            Z = 2 * Z + 1;
        } else {
            Z = 2 * Z;
        }

        D = D * 4;
    }

    return Z;
}





int main(void) {

	 start_cnt();

	 unsigned int tab_entrees[200];
	 unsigned int tab_resultats[200];
    int n_iterations = 16;
    int nb_essais = 100;
    unsigned int c1, c2, cTotal, nb;
    cTotal = 0;
    nb = 0;

    // 1. Initialisation du tableau d'entiers avec le carré de l'indice
    int i;
    for (i = 0; i < 200; i++) {
        tab_entrees[i] = (unsigned int)(i * i);
        tab_resultats[i] = 0;
    }



    // 3. Boucle effectuant 100 essais sur les 200 valeurs
    int essai;





    c1 = val_cnt();
    for (essai = 0; essai < nb_essais; essai++) {
        // Exécution du calcul pour les 200 cases
        int j;
        for (j = 0; j < 200; j++) {
            tab_resultats[j] = calcul_sqrt(tab_entrees[j], n_iterations);
        }

    }
    // Mesure du temps après le calcul
    c2 = val_cnt();
    int cycles = c1 - c2 ;




    printf(" Cycles ecoules : %lu , %lu  \n",cycles,  cycles/20000);




    return 0;
}




