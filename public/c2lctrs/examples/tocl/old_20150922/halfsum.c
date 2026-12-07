int halfsum(int thold) {
  int ret = 0;
  int d = 2;
  for(int d = 2 ; d < 100000; d *= 2) {
    ret += 1/d;
    if (ret > thold)
      return ret;
  }
  return 0;
}

/* original in tocl paper 
int halfsum(float thold) {
  double ret = 0;
  for(int d = 2 ; d < 100000; d *= 2) {
    ret += 1/d;
    if (ret > thold)
      return ret;
  }
}
*/
