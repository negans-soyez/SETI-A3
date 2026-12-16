void test_sqrt(void)
{
    unsigned int done, resultat;
    unsigned int compteur = 0;

    IOWR(PIO_START_BASE, 0, 0);
    IOWR(PIO_A_BASE, 0, 10000);

    printf("A = %u\n", IORD(PIO_A_BASE, 0));
    printf("DONE avant = %u\n", IORD(PIO_DONE_BASE, 0));

    IOWR(PIO_START_BASE, 0, 1);
    IOWR(PIO_START_BASE, 0, 0);

    do {
        done = IORD(PIO_DONE_BASE, 0) & 1;
        compteur++;
    } while (done != 1 && compteur < 1000000);

    resultat = IORD(PIO_S_BASE, 0) & 0xFFFF;

    printf("DONE apres = %u\n", done);
    printf("RESULTAT = %u\n", resultat);
    printf("Iterations attente = %u\n", compteur);
}