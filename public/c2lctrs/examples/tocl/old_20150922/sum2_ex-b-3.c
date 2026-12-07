int sum2(int x) {
  int i = 0, j = 0, z = 0;
  for(i = 0; i <= x; i++) {
    for(j = 0; j < i; j++) {
      z++;
    } 
  }
  return z; 
}
