#include <stdio.h>
#include "jcommon.h"



int main(void) {
	printf("Hello!\n");



	// Example of some math macros
	printf("---------------------------------\n");
	float circle_radius = 4.6;
	float square_side1 = 2.3;
	float square_side2 = 3.4;

	printf("Circle with radius of %.2f\n", circle_radius);
	printf("  Circumrefence: %.2f\n", J_CIRCLECIRC(circle_radius));
	printf("  Area: %.2f\n", J_CIRCLEAREA(circle_radius));

	printf("Square with sides of %.2f and %.2f\n", square_side1, square_side2);
	printf("  Area: %.2f\n", J_SQUAREAREA(square_side1, square_side2));



	// Example for debug printing
	printf("---------------------------------\n");
	int x = 4;
	char s[] = "Test";

	J_PRINTI(x);
	J_PRINTS(s);



	return 0;
}
