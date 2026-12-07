/* Dummy */
int b;
int up(int k){
  return k;
}

int input(){
  return 0;
}

void nag() {
  for (int i = 0; i < 10; i++) {
    int k;
    /* ignore the following printing function. */
    /* output("Please type an integer: "); */
    k = input();
    up(k);
  }
}
