
#include <stdio.h>
#include "system.h"
#include "io.h"

/* Calcul de racine carrée avec le coprocesseur */
unsigned int calcul_sqrt_hardware(unsigned int A)
{
    unsigned int resultat;

    /* Envoyer la valeur au coprocesseur */
    IOWR(PIO_A_BASE, 0, A);

    /* Lancer le calcul */
    IOWR(PIO_START_BASE, 0, 1);
    IOWR(PIO_START_BASE, 0, 0);

    /* Attendre la fin du calcul */
    while ((IORD(PIO_DONE_BASE, 0) & 1) == 0)
    {
    }

    /* Lire le résultat */
    resultat = IORD(PIO_S_BASE, 0);

    return resultat;
}

/* Test de fonctionnement */
void test_sqrt_hardware(void)
{
    unsigned int A[6] =
        {0, 1, 15, 512, 10000, 39601};

    int i;

    for (i = 0; i < 6; i++)
    {
        unsigned int resultat =
            calcul_sqrt_hardware(A[i]);

        printf("A = %u, sqrt = %u\n",
               A[i], resultat);
    }
}

int main(void)
{
    test_sqrt_hardware();

    return 0;
}
