fun snoc ([], y) = [y]
  | snoc (x::xs, y) = x :: snoc (xs, y);

fun snocrev [] = []
  | snocrev (x::xs) = snoc (snocrev xs , x);
