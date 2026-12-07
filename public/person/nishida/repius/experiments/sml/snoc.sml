fun snoc ([], y) = [y]
  | snoc (x::xs, y) = x :: snoc (xs, y);
