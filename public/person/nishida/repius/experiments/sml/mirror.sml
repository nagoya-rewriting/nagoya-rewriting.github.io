datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

fun snoc ([], y) = [y]
  | snoc (x::xs, y) = x :: snoc (xs, y);

fun mirror [] = []
  | mirror (x::xs) = 
    case du (Tp1(x))
	of Tp2(y1,y2) => y1 :: snoc (mirror xs, y2);
