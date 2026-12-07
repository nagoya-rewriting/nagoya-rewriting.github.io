fun inc [] = [0]
  | inc (0::xs) = 1 :: xs
  | inc (1::xs) = 0 :: inc xs;

datatype Tree = Leaf | Bin of Tree * Tree;

fun appendn ([], ys) = ([], ys)
  | appendn (x::xs, ys) = 
    let
	val (n,zs) = appendn (xs,ys)
    in
	(inc n, x::zs)
    end;

fun treelist Leaf = [[]]
  | treelist (Bin(t1,t2)) =
    let
	val (n,rs) = appendn (treelist(t1), treelist(t2))
    in
	n :: rs
    end;

val t = Bin( Leaf, Bin( Bin( Leaf,Leaf),Bin(Bin(Leaf,Leaf),Leaf)));
