/*
	Simple C program to introduce datatypes.
*/



#include <stdio.h>
#include <limits.h> // To get min and max values of datatypes.
#include <float.h> // To get min and max values of float and double



// Predefine functions...
void print_array(void *e, char type) {
	int elements = sizeof(e) / sizeof(e[0]);
	for (int i=0; i<elements; i++) {
		switch(type) {
			case 'i': printf(" %d", *((int*)e));
			case 'c': printf(" %c", *((char*)e));
			case 'd': printf(" %e", *((double*)e));
			default: printf(" -");
	};
	printf("\n");
}



// Main program. Type of int because we make it return errorcode.
int main() {

	int a = 55;
	char b = 'k';
	float c = 1.24;
	double d = 3.14159265358;
	int e[] = { 7, 2, 3, 81, -10 };
	char f[] = { 'H', 'e', 'l', 'l', 'o' };
	double g[] = { -233.4, 111.22, 0, 0.000001, 7 };

	printf("TYPE     VALUE     SIZE     MIN            MAX\n");
	printf("                   (bytes)\n");
	printf("int:     %d        %lu       %+d     %+d\n", \
		a, sizeof(int), INT_MIN, INT_MAX);
	printf("uint:    %d        %lu       %+d               %u\n", \
		a, sizeof(unsigned int), 0, UINT_MAX);
	printf("char:    %c         %lu       %+d            %+d\n", \
		b, sizeof(unsigned char), CHAR_MIN, CHAR_MAX);
	printf("uchar:   %c         %lu       %+d              %+d\n", \
		b, sizeof(char), 0, UCHAR_MAX);
	printf("float:   %f  %lu       %+e   %+e\n", \
		c, sizeof(float), -FLT_MAX, FLT_MAX);
	printf("double:  %lf  %lu       %+e  %+e\n", \
		d, sizeof(double), -DBL_MAX, DBL_MAX);

	printf("\n---\n\n");

	printf("Array of integers     int varname[] = { integer, integer, ... }\n");
	printf("Array of chars       char varname[] = { character, character, ... }\n");
	printf("Array of doubles   double varname[] = { double, double, ... }\n");

	printf("\n\n");

	printf("Elements in array of integers: ", print_array(&e, 'i'));
	printf("Elements in array of chars:    ", print_array(&f, 'c'));
	printf("Elements in array of doubles:  ", print_array(&g, 'd'));


	return 0;
}

