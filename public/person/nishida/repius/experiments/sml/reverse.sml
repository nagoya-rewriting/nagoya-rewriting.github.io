fun frev [] ys = ys
  | frev (x::xs) ys = frev xs (x::ys);

fun reverse xs = frev xs [];
