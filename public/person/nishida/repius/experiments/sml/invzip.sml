fun invzip [] = ([],[])
  | invzip ((x,y)::xs) =
    case invzip xs
	of (xs,ys) => (x::xs,y::ys);
