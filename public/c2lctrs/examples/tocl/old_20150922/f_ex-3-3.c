int f(x) {
  int y,z;
  if (x < 0) return 0;
  z = 0;
  while (x > 0) {
    x--;
    z += x; 
  }
  y = z + x;
  return y;
}
