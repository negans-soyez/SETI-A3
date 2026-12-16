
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


/* Calcul de racine carrée avec le coprocesseur */
unsigned int calcul_sqrt_hardware(unsigned int A)
{
    unsigned int resultat;


    IOWR(0x81109030, 0, 0); //start 0

    printf("START %u\n",IORD(0x81109030, 0));


    /* Envoyer la valeur au coprocesseur */
    IOWR(0x81109020, 0, A);


    printf("A %u\n",IORD(0x81109020, 0));


    /* Lancer le calcul */
    IOWR(0x81109030, 0, 1);

    printf("Start %u\n",IORD(0x81109030, 0));


    //printf("START %u",IORD(0x81109030, 0));


    /* Attendre la fin du calcul */
    while ((IORD(0x81109040, 0) & 1) == 0)
    {
        //printf("DONE %u/n",IORD(0x81109040, 0));
    }

    printf("DONE %u\n",IORD(0x81109040, 0));


    /* Lire le résultat */
    resultat = (IORD(0x81109050, 0)& 0xFFFF );

    printf("Redsult %u\n",resultat);

    return resultat;
}



/* Test de fonctionnement */
void test_sqrt_hardware(void)
{
    unsigned int A[6] =
        {16, 1, 15, 512, 10000, 39601};

    int i;

    for (i = 0; i < 6; i++)
    {
        unsigned int resultat = calcul_sqrt_hardware(A[i]);

        printf("A = %u, sqrt = %u\n", A[i], resultat);
    }
}




void test_sqrt(void)
{
    unsigned int done, resultat;
    unsigned int compteur = 0;
    int i = 0;

    IOWR(0x81109030, 0, 0);
    IOWR(0x81109020, 0, 10000);

    printf("A = %u\n", IORD(0x81109020, 0));
    printf("DONE avant = %u\n", IORD(0x81109040, 0));

    IOWR(0x81109030, 0, 1);

    do {
        done = IORD(0x81109040, 0) & 1;
        compteur++;
    } while (done != 1 && compteur < 1000000);

    resultat = IORD(0x81109050, 0) & 0xFFFF;

    printf("DONE apres = %u\n", done);
    printf("RESULTAT = %u\n", resultat);
    printf("Iterations attente = %u\n", compteur);
}


int main(void)
{
    test_sqrt_hardware();
	//test_sqrt();

    return 0;
}





