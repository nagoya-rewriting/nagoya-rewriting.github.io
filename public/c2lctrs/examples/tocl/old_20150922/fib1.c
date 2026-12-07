int fib1(int x) {
  int i = 0, y = 0, z = 1;
  for (i = 0; i < x; i++) {
    int tmp = y;
    y = z;
    z += tmp;
  }
  return y; 
}
