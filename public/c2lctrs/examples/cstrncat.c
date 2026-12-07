void cstrncat(int dst[], int src[], int n) {
  if (n != 0) {
    int d = 0;
    int s = 0;
    while (dst[d] != 0)
      d++;
    do {
      dst[d] = src[s];
      s++;
      if (src[s] == 0)
        break;
      d++;
      --n;
    } while (n != 0);
    dst[d] = 0;
  }
}

int main(char length1, char length2, int n, int a[], int b[]) {
  if (length1 < n || length1 - n < length2) return 0;
  a[length1-n-1] = '\0';
  b[length2-1] = '\0';
  cstrncat(a, b, n);
  return 0;
}

