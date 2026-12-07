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

