
#include <stdio.h>
#include <stdint.h>
#include "system.h"
#include "io.h"

#define N 200
#define NB_TESTS 100

volatile unsigned int A[N];
volatile unsigned int resultat[N];

/* Initialisation du timer */
void start_cnt(void)
{
    IOWR(TIMER_0_BASE, 1, 0x8);
    IOWR(TIMER_0_BASE, 2, 0xFFFF);
    IOWR(TIMER_0_BASE, 3, 0xFFFF);
    IOWR(TIMER_0_BASE, 1, 0x6);
}

/* Lecture du timer */
unsigned int val_cnt(void)
{
    IOWR(TIMER_0_BASE, 4, 0);

    return ((IORD(TIMER_0_BASE, 5) & 0xFFFF) << 16)
           | (IORD(TIMER_0_BASE, 4) & 0xFFFF);
}

/* Algorithme de racine carrée */
__attribute__((noinline)) unsigned int mon_sqrt(unsigned int A)
{
    uint32_t D = A;
    int32_t R = 0;
    unsigned int Z = 0;
    int i;

    for (i = 15; i >= 0; i--)
    {
        if (R >= 0)
            R = 4 * R + (int32_t)(D >> 30) - (4 * (int32_t)Z + 1);
        else
            R = 4 * R + (int32_t)(D >> 30) + (4 * (int32_t)Z + 3);

        if (R >= 0)
            Z = 2 * Z + 1;
        else
            Z = 2 * Z;

        D = D << 2;
    }

    return Z;
}

/* Initialisation du tableau */
void init_tableau(void)
{
    int i;

    for (i = 0; i < N; i++)
        A[i] = i * i;
}

/* Mesure des performances */
void test_sqrt(void)
{
    unsigned int t1, t2;
    unsigned int temps_avec, temps_sans;
    int i, j, k;

    /* AVEC appel de fonction */

    t1 = val_cnt();

    for (j = 0; j < NB_TESTS; j++)
    {
        for (i = 0; i < N; i++)
            resultat[i] = 0;

        for (i = 0; i < N; i++)
            resultat[i] = mon_sqrt(A[i]);
    }

    t2 = val_cnt();

    temps_avec = t1 - t2;

    /* SANS appel de fonction */

    t1 = val_cnt();

    for (j = 0; j < NB_TESTS; j++)
    {
        for (i = 0; i < N; i++)
            resultat[i] = 0;

        for (i = 0; i < N; i++)
        {
            uint32_t D = A[i];
            int32_t R = 0;
            unsigned int Z = 0;

            for (k = 15; k >= 0; k--)
            {
                if (R >= 0)
                    R = 4 * R + (int32_t)(D >> 30) - (4 * (int32_t)Z + 1);
                else
                    R = 4 * R + (int32_t)(D >> 30) + (4 * (int32_t)Z + 3);

                if (R >= 0)
                    Z = 2 * Z + 1;
                else
                    Z = 2 * Z;

                D = D << 2;
            }

            resultat[i] = Z;
        }
    }

    t2 = val_cnt();

    temps_sans = t1 - t2;

    /* Résultats */

    printf("Avec fonction : %u cycles\n", temps_avec);
    printf("Sans fonction : %u cycles\n", temps_sans);

    printf("Moyenne avec fonction : %u cycles\n",
           temps_avec / 20000);

    printf("Moyenne sans fonction : %u cycles\n",
           temps_sans / 20000);

    printf("sqrt(10000) = %u\n", resultat[100]);
    printf("sqrt(39601) = %u\n", resultat[199]);
}

int main(void)
{
    init_tableau();
    start_cnt();
    test_sqrt();

    return 0;
}
