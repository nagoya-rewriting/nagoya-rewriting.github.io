int sum3(int arr[], int len) {
  int i;
  for (i = 0; i < len-1; i++)
    arr[i+1] += arr[i];
  return arr[len-1];
}
