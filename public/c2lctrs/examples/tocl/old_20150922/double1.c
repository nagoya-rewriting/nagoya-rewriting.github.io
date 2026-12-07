int sucsuc(int x);

int double1(int x) {
  int i = 1, z = 0;
  for (i = 1; i <= x; i++) {
    z = sucsuc(z);
  }
  return z;
}

int sucsuc(int x){
  return x + 2;
}

