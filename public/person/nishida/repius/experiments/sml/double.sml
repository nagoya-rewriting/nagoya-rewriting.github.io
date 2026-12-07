datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

fun double [] = []
  | double (x::xs) = 
    case du (Tp1(x))
	of Tp2(x1,x2) => x1 :: x2 :: double xs ;
