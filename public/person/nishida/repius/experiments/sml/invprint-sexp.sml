datatype Sexp = Symbol of string | Nil | Cons of Sexp * Sexp;
datatype SigSexp = Left | Right | Dot | Str of string;

exception EQCheck;

fun invpcario (Str(x)::t) t' =
    if t = t' then Symbol x else raise EQCheck
  | invpcario (Left::v2) t =
    (case v2
	 of (Right::t1) => if t = t1 then Nil else raise EQCheck
       | _ => (case invpcar v2
		   of (v1,x) => (case invpcdrio v1 t
				     of y => Cons(x,y) ) ) )
and invpcdrio v2 t =
    (case v2
	 of (Right::t1) => if t = t1 then Nil else raise EQCheck
       | (Dot::Str(x)::Right::t1) => if t = t1 then Symbol(x) 
				     else raise EQCheck
       | _ => (case invpcar v2
		   of (v1,x) => (case invpcdrio v1 t
				     of y => Cons(x,y) ) ) )
and invpcar (Str(x)::t) = (t,Symbol(x))
  | invpcar (Left::v2) = 
    (case v2
	 of (Right::t) => (t,Nil)
       | _ => (case invpcar v2 
		   of (v1,x) => (case invpcdr v1
				     of (t,y) => (t,Cons(x,y)) ) ) )
and invpcdr v2 =
    (case v2
	 of (Right::t) => (t,Nil)
       | (Dot::Str(x)::Right::t) => (t,Symbol(x))
       | _ => (case invpcar v2
		   of (v1,x) => (case invpcdr v1
				     of (t,y) => (t,Cons(x,y)) ) ) );

fun invprintsexp v1 = (case invpcario v1 []
			   of s => s);
