int strlen(char str[]) {
  for (int i = 0; ; i++) {
    if (str[i] == 0) 
      return i;
  }
}

/* original in tocl paper
int strlen(char *str) {
  for (int i = 0; ; i++) {
    if (str[i] == 0) 
      return i;
  }
}
*/
