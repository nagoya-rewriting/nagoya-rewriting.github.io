//#include <iostream>
//using namespace std;

int *create() {
  int *a = new int[10];
  int *b = a + 1;
  for (int i = 0; i < 10; i += 2) b[i] = 42;
  return a;
}
