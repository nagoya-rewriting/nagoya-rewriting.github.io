char *create(int k) {
  int *a = new int[k];
  int *b = a + 1;
  for (int i = 0; i < k; i += 2)
    b[i] = 42;
  return a;
}
