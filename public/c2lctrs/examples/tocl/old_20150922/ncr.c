int fact(int);

/* dummy */
int fact(int x){
  return x;
}

int ncr(int x, int y) {
  int a = fact(x);
  int b = fact(y) * fact(x - y); 
  return a / b;
}

int ncr2(int x, int y) {
  int a = fact(x);
  int tmp1 = fact(y);
  int tmp2 = fact(x - y);
  int b = tmp1 * tmp2;
  return a / b;
}

