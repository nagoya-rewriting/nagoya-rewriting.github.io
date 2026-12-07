fun invinc (1::xs) = 0::xs
  | invinc (0::ys) =
    case ys 
	of [] => []
      | _ => (case invinc ys 
		  of xs => 1::xs);
