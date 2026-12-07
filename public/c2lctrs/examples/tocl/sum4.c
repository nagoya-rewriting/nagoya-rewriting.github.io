int sum4(int arr[], int k) {
  if (k <= 0) return 0;
  return arr[k-1] + sum4(arr, k-1);
}

/* origianl in tocl paper 
int sum4(int *arr, int k) {
  if (k <= 0) return 0;
  return arr[k-1] + sum4(arr, k-1);
}
*/
