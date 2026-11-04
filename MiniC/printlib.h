//#include <stdio.h>
/**
 * Compatibility layer with C (meant to be #included in MiniC source
 * files). Defines types, constants and functions that are built-in
 * MiniC, to allow compiling MiniC programs with GCC.
 */

typedef char * string;
/* Get definitions for bool type and true/false constants (exist since C99, but
   aren't always present by default). */
#include <stdbool.h>

void print_int(int);
void println_int(int);
void println_bool(int);
void println_float(double);

//int printf(const char*, ...);

/*void print_float(float f){
  printf("%.2f",f);
  }*/

void print_string(string s);
void println_string(string);
