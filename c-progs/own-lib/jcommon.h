#pragma once	// allow including only once

#include <stdio.h>



// Some common math
#define J_PI 3.14159265
#define J_CIRCLECIRC(r) 2*J_PI*(r)
#define J_CIRCLEAREA(r) J_PI*(r)*(r)
#define J_SQUAREAREA(s1, s2) (s1)*(s2)



// Debug printing
#define J_PRINTI(x) printf("'%s'=%d\n", #x, (x))
#define J_PRINTF(x) printf("'%s'=%f\n", #x, (x))
#define J_PRINTS(x) printf("'%s'='%s'\n", #x, (x))



// Common tools
#define J_ARR_SIZE(x) sizeof(x)/sizeof((x)[0])



