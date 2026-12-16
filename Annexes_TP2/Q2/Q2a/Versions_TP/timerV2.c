
#include <stdio.h>
#include "sys/alt_timestamp.h"
#include "system.h"
#include "alt_types.h"

#define valmax 0xFFFFFFFFUL

unsigned int *timer = (unsigned int *) 0x00000000;

/* Lancement du compteur en mode continu */
void start_cnt()
{
    timer[1] = 0x8;       // STOP
    timer[2] = 0xFFFF;    // Periode basse
    timer[3] = 0xFFFF;    // Periode haute
    timer[1] = 0x6;       // START + CONT
}

/* Lecture du compteur */
unsigned int val_cnt(void)
{
    unsigned int low, high;

    __builtin_stwio((void *)&timer[4], 0);

    low = __builtin_ldwio((void *)&timer[4]) & 0xFFFF;
    high = __builtin_ldwio((void *)&timer[5]) & 0xFFFF;

    return (high << 16) | low;
}
/* Calcul du temps */
unsigned int calcul_temps(unsigned int t1, unsigned int t2)
{
    if (t1 > t2)
    {
        printf("t1 > t2\n");
        return (unsigned int)(t2 - t1);
    }
    else
    {
        printf("t2 > t1\n");
        return (unsigned int)(valmax - 1 - t2 + t1);
    }
}

int main()
{
    printf("Hello from Nios II!\n");

    alt_timestamp_start();
    start_cnt();


    printf("Control = %u\n", timer[1]);
    printf("Period Low = %u\n", timer[2]);
    printf("Period High = %u\n", timer[3]);

    timer[4] = 0;

    printf("Snap Low = %u\n", timer[4]);
    printf("Snap High = %u\n", timer[5]);

    alt_u32 t1, t2;
    unsigned int tps;

    /* Timer Altera */
    t1 = alt_timestamp();
    // calcul
    t2 = alt_timestamp();

    tps = calcul_temps(t1, t2);

    printf("Total alt_timestamp : %u, T1 : %u, T2 : %u\n",
           tps, t1, t2);

    /* Notre compteur */
    unsigned int c1, c2;

    c1 = val_cnt();
    // calcul
    c2 = val_cnt();
    unsigned int cycles = c1 - c2;

    printf("Compteur : C1 = %u, C2 = %u, Cycles = %u\n", c1, c2, cycles);

    return 0;
}
