
#include <stdio.h>
#include <unistd.h>

#define CHR_FULL 88
#define CHR_HALF 58
#define BAR_MAX 50



void draw_bar(int x, int y, int d, float p) {
	// TODo coords
	// TODo direction

	int chars = (int)p;
	for(int i=1; i<BAR_MAX; i++) {
		if(i < chars) {
			printf("%c", CHR_FULL);
		}
		else
			if(i == chars && p - chars > 0.5)
				printf("%c", CHR_HALF);
			else
				printf(" ");
	}
}



int main() {
	int x = 2;
	int y = 20;
	int d = 1; // 0=up, 1=right, 2=down, 3=left

	float p = 0.0;
	int dir = 1;
	while(1) {

		p = dir * (p + 0.01);
		if(p < 0.0 || p > ((float)BAR_MAX))
			dir = dir * -1;
		draw_bar(x, y, d, p);
		printf("\r");
		usleep(1000*100);
	}

	printf("\n");
	return 0;
}
