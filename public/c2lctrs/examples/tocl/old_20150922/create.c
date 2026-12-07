#include <stdlib.h>

int *create() {
  int *a = (int *) malloc(sizeof(int)*10);
  int *b = a + 1;
  for (int i = 0; i < 10; i += 2) b[i] = 42;
  return a;
}
