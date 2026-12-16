#include "sqrt.h"

unsigned int my_sqrt(unsigned int NB) {

    int R = 0;
    unsigned int Z = 0;
    unsigned int n = 0;
    unsigned int temp = NB;

    while (temp != 0) {
        n++;
        temp >>= 2;
    }

    if (n == 0)
        return 0;

    int i;
    for(i = n-1; i >= 0; i--) {
        unsigned int digit = (NB >> (2 * i)) & 0x3;

        if (R >= 0) {
            R = R * 4 + digit - (4 * Z + 1);
        } else {
            R = R * 4 + digit + (4 * Z + 3);
        }

        if (R >= 0) {
            Z = 2 * Z + 1;
        } else {
            Z = 2 * Z;
        }
    }

    return Z;
}
