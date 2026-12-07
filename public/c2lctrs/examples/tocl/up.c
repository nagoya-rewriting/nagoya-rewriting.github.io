int best;
int up(int x) {
  if (x > best) { 
    best = x;
    return 1;
  }
  return 0;
}
