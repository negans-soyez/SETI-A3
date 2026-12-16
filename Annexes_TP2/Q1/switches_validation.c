#include "system.h"
#include "io.h"

/* VALID_BASE : PIO d'entree actif a 1, a declarer dans Qsys. */
int main(void)
{
    for (;;) {
        while (!(IORD(VALID_BASE, 0) & 1u)) {}
        IOWR(LEDR_BASE, 0, IORD(SW_BASE, 0) & 0x3ffu);
        while (IORD(VALID_BASE, 0) & 1u) {}
    }
}
