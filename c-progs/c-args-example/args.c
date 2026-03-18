/*
	Basic C program to print given arguments.

	Compiling example:
	  gcc args.c -o args

	Running:
	  chmod +x args
	  ./args
*/



// Standard input/output library needed only for printf in this code.
#include <stdio.h>



/*
	This is the main function. Getting arguments argc and argv.
	 argc is number of arguments given. First one is command itself.
	 argv is more complicates:
	  (char = one character)
	  argv[] = array of characters (aka string)
	  * makes it as a pointer
*/
int main(int argc, char *argv[]) {

	if(argc > 1) { // If arguments given
		printf("Arguments:");
		for(int i=1; i<argc; i++) {
			printf(" %s", argv[i]);
		}
	}
	else { // If no arguments given
		printf("Try giving some arguments.");
	}

	printf("\n"); // Final line feed so prompt continues from next line.
	return 0; // 0 = no errors
}
