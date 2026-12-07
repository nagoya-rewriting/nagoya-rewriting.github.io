datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

datatype Tree = Leaf | Bin of Tree * Tree;

val t = Bin( Leaf, Bin( Bin( Leaf,Leaf),Bin(Bin(Leaf,Leaf),Leaf)));

fun paths Leaf p ps = p :: ps
  | paths (Bin(l,r)) p ps =
    case du (Tp1(p))
	of Tp2(c1,c2) => paths l (0 :: c2) (paths r (1 :: c1) ps);

fun treepath t = paths t [] [];
