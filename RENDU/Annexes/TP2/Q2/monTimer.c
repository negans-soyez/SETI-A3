#include <stdio.h>
#include "system.h"
#include "io.h"
#include "sys/alt_timestamp.h"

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

int main(void)
{
    if (alt_timestamp_start() < 0) {
        printf("Impossible de demarrer le timer de timestamp.\n");
        return 1;
    }

     start_cnt();

    unsigned int c1 = val_cnt();
    unsigned int c2 = val_cnt();

    unsigned int t1 = alt_timestamp();
    unsigned int t2 = alt_timestamp();

    printf("Notre timer    : %u cycles\n", c1 - c2);
    printf("alt_timestamp  : %u cycles\n", t2 - t1);

    return 0;
}
