fun invsnoc (x::ys) =
    case ys
	of [] => ([],x)
      |_ => (case invsnoc ys
		 of (xs,y) => ( x::xs, y ) );

fun invsnocrev ys =
    case ys
	of [] => []
      | _ => (case invsnoc ys
		  of (zs,x1) => (case invsnocrev zs
				     of xs => x1 :: xs) );

