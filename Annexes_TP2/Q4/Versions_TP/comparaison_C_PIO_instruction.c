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
#include "HAL/inc/sys/alt_timestamp.h"
#include "system.h"
#include "sqrt.h"

#define ITERATIONS 100
#define VAL_MAX TIMER_0_LOAD_VALUE

unsigned short *sw = 0x82109030; //SW_BASE 0x2109030
unsigned short *ledr = 0x82109020; //LEDR_BASE 0x2109020
unsigned short *timer_status = 0x82109000; // TIMER_0_BASE 0x821090000
unsigned short *timer_control = 0x82109004;
unsigned short *timer_snapl = 0x82109010;
unsigned short *timer_snaph = 0x82109014;
unsigned int   *sqrt_number = 0x82109060;
unsigned int   *sqrt_start = 0x82109070;
unsigned int   *sqrt_done = 0x82109080;
unsigned int   *sqrt_result = 0x82109090;

unsigned int sqrt_refs[200];
unsigned int sqrt_results[200];
unsigned int Valmax;

unsigned int fpga_sqrt(unsigned int number){
	*sqrt_start = 0;
	*sqrt_number = number;
	*sqrt_start = 1;
	while((*sqrt_done & 0x1)==0){
		//printf("\n*sqrt_number=%u", *sqrt_number);
	}
	return *sqrt_result;
}

unsigned int fpga_sqrt_instr(unsigned int number){
	return ALT_CI_SQRT_INSTR(number, NULL);
}

void start_timer() {
	*timer_control = 6;
}

void stop_timer() {
	*timer_control = 0xA;
}

unsigned char get_timer_status() {
	return *timer_status & 0x2;
}

unsigned int get_timer() {
	*timer_snapl = 0; // Write to refresh
	return (*timer_snaph << 16) | *timer_snapl;
}

unsigned int test_altera_timestamp(){
	unsigned int t1_1, t1_2;

	alt_timestamp_start();
	t1_1 = alt_timestamp();
	t1_2 = alt_timestamp();
	return t1_2 - t1_1;
}

unsigned int test_timer(){
	unsigned int t2_1, t2_2;

	start_timer();
	t2_1 = get_timer();
	t2_2 = get_timer();

	if( t2_1 > t2_2){
		return t2_1 - t2_2;
	}else{
		return t2_2 - t2_1;
	}
}


int main() {
  printf("Hello from Nios II!\n");

  // Test timers
  unsigned int result = test_timer();
  printf("Custom Timer Delay: %u cycles\n", result);
  result = test_altera_timestamp();
  printf("Altera Timer Delay: %u cycles\n", result);
  stop_timer();

  unsigned int t1, t2, total_time;
  // Init sqrt references
  int i;
  for (i=0; i<(sizeof(sqrt_refs)/sizeof(unsigned int)); i++) {
	  sqrt_refs[i] = i*i;
  }

  unsigned int tab_size = sizeof(sqrt_refs)/sizeof(unsigned int);
  int it;


  // PROCESSOR CALCULATIONS
  start_timer();
  t1 = get_timer();
  // Calculate 100 times
  for (it=0; it<ITERATIONS; it++) {
	  for (i=0; i<tab_size; i++) {
		  sqrt_result[i] = my_sqrt(sqrt_refs[i]);
		  //printf("Result: sqrt(%d x %d) = %u\n", i, i, sqrt_results[i]);
	  }
  }
  t2 = get_timer();

  // Get total time
  if( t2 > t1){
	  total_time = t2 - t1;
  }else{
	  total_time =  t1 - t2;
  }
  printf("Duration (100x200) my_sqrt(): %u cycles\n", total_time);



  // ON-FPGA CALCULATIONS
  start_timer();
  t1 = get_timer();
  // Calculate 100 times
  for (it=0; it<ITERATIONS; it++) {
	  for (i=0; i<tab_size; i++) {
		  sqrt_result[i] = fpga_sqrt(sqrt_refs[i]);
		  printf("Result: sqrt(%d x %d) = %u\n", i, i, sqrt_results[i]);
	  }
  }
  t2 = get_timer();

  // Get total time
  if( t2 > t1){
	  total_time = t2 - t1;
  }else{
	  total_time =  t1 - t2;
  }
  printf("Duration (100x200) fpga_sqrt(): %u cycles\n", total_time);

  // ON-FPGA CALCULATIONS (Custom Instruction)
  stop_timer();
  start_timer();
  t1 = get_timer();
  // Calculate 100 times
  for (it=0; it<ITERATIONS; it++) {
	  for (i=0; i<tab_size; i++) {
		  sqrt_result[i] = fpga_sqrt_instr(sqrt_refs[i]);
		  printf("Result: sqrt(%d x %d) = %u\n", i, i, sqrt_results[i]);
	  }
  }
  t2 = get_timer();

  // Get total time
  if( t2 > t1){
	  total_time = t2 - t1;
  }else{
	  total_time =  t1 - t2;
  }
  printf("Duration (100x200) fpga_sqrt_instr(): %u cycles\n", total_time);

  while(1) {
	  *ledr = *sw;
  }

  return 0;
}
