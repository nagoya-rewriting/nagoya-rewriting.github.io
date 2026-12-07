datatype Tree = Leaf | Bin of Tree * Tree;

fun invinc (1::xs) = 0::xs
  | invinc (0::ys) =
    case ys 
	of [] => []
      | _ => (case invinc ys 
		  of xs => 1::xs);

fun invletappendn (v1,x1::z) =
    (case invinc v1
	 of n => ((n,z),x1) );

fun invlettreelist (n::rs) = (n,rs);

fun invappendn v2 =
    (case v2
	 of ([],y) => ([],y)
       | _ => (case invletappendn v2
		   of (v1,x1) => (case invappendn v1
				      of (xs,y) => (x1::xs,y) ) ) );

fun invtreelist v4 =
    (case invlettreelist v4
	 of v3 =>
	     (case invappendn v3
		  of (v1,v2) => 
		      (case (v1,v4,v3)
			   of ([],[[]],([],[])) => Leaf
			 | _ => 
			       (case invtreelist v1
				    of t1 => 
					(case invtreelist v2
					     of t2 => Bin( t1, t2 ) ) ) ) ) );
