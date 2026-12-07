void strcpy(char goal[], char original[]) {
  int i = 0;
  for (; original[i] != 0; i++) 
    goal[i] = original[i];
  goal[i] = 0;
}

/* original in the paper
void strcpy(char[] goal, char[] original) {
  int i = 0;
  for (; original[i] != 0; i++) 
    goal[i] = original[i];
  goal[i] = 0;
}
*/
