datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

fun inc [] = [0]
  | inc (0::xs) = 1 :: xs
  | inc (1::xs) = 0 :: inc xs;

datatype Nat = One | Suc of Nat;

fun sub t n [] = (t,n)::nil
  | sub t n (s1::ss) =
    case du (Tp2(t,s1))
	of Tp1(u) => sub u (inc n) ss
      | Tp2(t2,s2) => (t2,n)::sub s2 [] ss;

fun packbin [] = []
  | packbin (s1::ss) = sub s1 [] ss;
