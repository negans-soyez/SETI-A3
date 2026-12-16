/*
 * "Hello World" example.
 *
 * This example prints 'Hello from Nios II' to the STDOUT stream. It runs on
 * the Nios II 'standard', 'full_featured', 'fast', and 'low_cost' example
 * designs. It runs with or without the MicroC/OS-II RTOS and requires a STDOUT
 * device in your system's hardware.
 * The memory footprint of this hosted application is ~69 kbytes by default
 * using the standard reference design.
 *
 * For a reduced footprint version of this template, and an explanation of how
 * to reduce the memory footprint for a given application, see the
 * "small_hello_world" template.
 *
 */

#include <stdio.h>
#include "sys/alt_timestamp.h"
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
unsigned int val_cnt()
{
    unsigned int low, high;

    timer[4] = 0;         // Capture
    low = timer[4] & 0xFFFF;
    high = timer[5] & 0xFFFF;

    return (high << 16) | low;
}


unsigned int calcul_temps(t1, t2){
	  if (t1 > t2){
		  printf("t1 > t2\n");
	  	  return (unsigned int)(t2 - t1);
	  }
	  else {
		  printf("t2 > t1\n");
		  return (unsigned int)(valmax - 1 - t2 + t1); // valmax - t2 - t1
	  }
}


int main()
{

	//1 définir periode Valmax
	//2 alt_timestamp_start();
	//3 alt_timestamp(); 	--- transformer décompteur en compteur
	//4 t1
	//5 t2
	//6 val_cnt() 			--- écrire une valeur dans registre partie haute ou basse, en continu. on compare alt_time ezt ça pour voir
	//7 start_cnt()

  printf("Hello from Nios II!\n");

  alt_timestamp_start();


  alt_u32 t1, t2;
  unsigned int tps;

  t1 = alt_timestamp();
  //calcul
  t2 = alt_timestamp();

  tps = calcul_temps(t1, t2);

  printf("Total alt_timestamp : %u, T1 : %u, T2 : %u",tps, t1, t2);





  return 0;
}
