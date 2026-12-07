datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

fun invdouble ys =
    (case ys
	 of [] => []
       | _ => (case invcasedouble ys
		   of (v1,xs) => (case du v1
				      of Tp1(x) => x::xs) ) )
and invcasedouble (x1::x2::ys) =
    (case invdouble ys
	 of xs => (Tp2(x1,x2),xs) );
