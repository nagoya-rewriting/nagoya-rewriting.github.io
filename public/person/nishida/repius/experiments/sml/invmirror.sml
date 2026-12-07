datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

fun invsnoc (x::ys) =
    case ys
	of [] => ([],x)
      |_ => (case invsnoc ys
		 of (xs,y) => ( x::xs, y ) );

fun invmirror ys = 
    (case ys
	 of [] => []
       | _ => (case invcasemirror ys
		   of (v1,xs) => (case du v1
				      of Tp1(x) => x::xs) ))
and invcasemirror (y1::ys) =
    case invsnoc ys
	of (v1,y2) => (case invmirror v1
			   of xs => (Tp2(y1,y2),xs) );
