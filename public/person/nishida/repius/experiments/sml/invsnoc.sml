fun invsnoc (x::ys) =
    case ys
	of [] => ([],x)
      |_ => (case invsnoc ys
		 of (xs,y) => ( x::xs, y ) );
