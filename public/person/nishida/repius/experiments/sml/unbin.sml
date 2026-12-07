fun inc [] = [0]
  | inc (0::xs) = 1 :: xs
  | inc (1::xs) = 0 :: inc xs;

datatype Nat = One | Suc of Nat;

fun ub One b = b
  | ub (Suc v) b = ub v (inc b);

fun unbin u = ub u [];

val n = Suc( Suc (Suc One));
