#include <stdio.h>

int up(int);

void nag() {
  for (int i = 0; i < 10; i++) {
    int k;
    output("Please type an integer: ");
    input(k);
    up(k);
  }
}
