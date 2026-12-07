
datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du( Tp1(x) ) = Tp2( x, x )
  | du( Tp2(x,y) ) = if x = y then Tp1(x) else Tp2(x,y);

fun snoc( [], y ) = [y]
  | snoc( x::xs, y ) = x :: snoc( xs, y );

fun snocrev( [] ) = []
  | snocrev( x::xs ) = snoc( snocrev( xs ), x );

fun double( [] ) = []
  | double( x::xs ) = case du( Tp1(x) )
    of Tp2( x1, x2 ) => x1 :: x2 :: double( xs );

fun mirror( [] ) = []
  | mirror( x::xs ) = case du( Tp1(x) )
    of Tp2( y1, y2 ) => y1 :: snoc( mirror(xs), y2 );

fun zip( [], [] ) = []
  | zip( x::xs, y::ys ) = (x,y) :: zip( xs, ys );

fun inc( [] ) = [0]
  | inc( 0::xs ) = 1 :: xs
  | inc( 1::xs ) = 0 :: inc( xs );

fun octbin( [1] ) = []
  | octbin( [2] ) = [0]
  | octbin( [3] ) = [1]
  | octbin( [4] ) = [0,0]
  | octbin( [5] ) = [1,0]
  | octbin( [6] ) = [0,1]
  | octbin( [7] ) = [1,1]
  | octbin( 0::xs ) = 0 :: 0 :: 0 :: octbin( xs )
  | octbin( 1::xs ) = 1 :: 0 :: 0 :: octbin( xs )
  | octbin( 2::xs ) = 0 :: 1 :: 0 :: octbin( xs )
  | octbin( 3::xs ) = 1 :: 1 :: 0 :: octbin( xs )
  | octbin( 4::xs ) = 0 :: 0 :: 1 :: octbin( xs )
  | octbin( 5::xs ) = 1 :: 0 :: 1 :: octbin( xs )
  | octbin( 6::xs ) = 0 :: 1 :: 1 :: octbin( xs )
  | octbin( 7::xs ) = 1 :: 1 :: 1 :: octbin( xs );

datatype Tree = Leaf | Bin of Tree * Tree;

fun appendn( [], ys ) = ( [], ys )
  | appendn( x::xs, ys ) = 
    let
	val (n,zs) = appendn( xs, ys )
    in
	( inc(n), x::zs )
    end;

fun treelist( Leaf ) = [[]]
  | treelist( Bin(t1,t2) ) =
    let
	val (n,rs) = appendn( treelist(t1), treelist(t2) )
    in
	n :: rs
    end;

val t = Bin( Leaf, Bin( Bin( Leaf,Leaf),Bin(Bin(Leaf,Leaf),Leaf)));

datatype Sexp = Symbol of string | Nil | Cons of Sexp * Sexp;
datatype SigSexp = Left | Right | Dot | Str of string;

fun pcar t (Symbol x) = (Str x) :: t
  | pcar t Nil = Left :: Right :: t
  | pcar t (Cons(x,y)) = Left :: pcar (pcdr t y) x
and pcdr t (Symbol x) = Dot :: (Str x) :: Right :: t
  | pcdr t Nil = Right :: t
  | pcdr t (Cons(x,y)) = pcar (pcdr t y) x;

fun printsexp s = pcar [] s;

val s = Cons(Symbol "a",Cons(Cons(Symbol "b",Nil),Cons(Symbol "c",Cons(Symbol ".", Cons(Symbol "d",Nil)))));

(*
datatype XmlTree = Leaf | Branch of string * XmlTree * XmlTree;
datatype XmlLabel = Open of string | Close of string;

fun prnxml cn t Leaf = (Close cn) :: t
  | prnxml cn t (Branch(n,x1,x2)) =
    case du (Tp1(n))
	of Tp2(n1,n2) => (Open n2) :: (prnxml n1 (prnxml cn t x2) x1);

fun prnxmlnil Leaf = []
  | prnxmlnil (Branch(n,x1,x2)) =
    case du (Tp1(n))
	of Tp2(n1,n2) => (Open n2) :: (prnxml n1 (prnxmlnil x2) x1);

fun printxml x = prnxmlnil x;

val x = Branch("name",Branch("first",Leaf,Branch("last",Leaf,Leaf)),Branch("tel",Leaf,Leaf));

*)

fun frev [] ys = ys
  | frev (x::xs) ys = frev xs (x::ys);

fun reverse xs = frev xs [];

datatype Nat = One | Suc of Nat;

fun ub One b = b
  | ub (Suc v) b = ub v (inc b);

fun unbin u = ub u [];

val n = Suc( Suc (Suc One));

fun paths Leaf p ps = p :: ps
  | paths (Bin(l,r)) p ps =
    case du (Tp1(p))
	of Tp2(c1,c2) => paths l (0 :: c2) (paths r (1 :: c1) ps);

fun treepath t = paths t [] [];

fun sub t n [] = (t,n) :: []
  | sub t n (s1::ss) =
    case du (Tp2(t,s1))
	of Tp1(u) => sub u (Suc n) ss
      | Tp2(t2,s2) => (t2,n) :: sub s2 One ss

fun pack [] = []
  | pack (s1::ss) = sub s1 One ss;

val p = ["a","a","a","a","a","a","a","b","c","c","c"];

fun sub t n [] = (t,n)::nil
  | sub t n (s1::ss) =
    case du (Tp2(t,s1))
	of Tp1(u) => sub u (inc n) ss
      | Tp2(t2,s2) => (t2,n)::sub s2 [] ss;

fun packbin [] = []
  | packbin (s1::ss) = sub s1 [] ss;