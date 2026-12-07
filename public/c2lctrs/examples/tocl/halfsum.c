double halfsum(double thold) {
  double ret = 0.0;
  for (int d = 2; d < 10000; d*=2){
    ret += 1.0 / d;
    if (ret > thold)
      return ret;
  }
}
