datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

datatype Nat = One | Suc of Nat;

fun sub t n [] = (t,n) :: []
  | sub t n (s1::ss) =
    case du (Tp2(t,s1))
	of Tp1(u) => sub u (Suc n) ss
      | Tp2(t2,s2) => (t2,n) :: sub s2 One ss

fun pack [] = []
  | pack (s1::ss) = sub s1 One ss;
