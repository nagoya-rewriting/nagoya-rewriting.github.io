datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

datatype XmlTree = Leaf | Branch of string * XmlTree * XmlTree;
datatype XmlLabel = Open of string | Close of string;

fun invprnxml v2 =
    (case v2
	 of ((Close cn)::t) => (cn,t,Leaf)
       | _ => (case invcaseprnxml v2
		   of (v1,cn,t,x1,x2) => 
		       (case du v1
			    of Tp1(n) => (cn,t,Branch(n,x1,x2)) ) ) )
and invcaseprnxml ((Open n2)::v2) =
    (case invprnxml v2
	 of (n1,v1,x1) => (case invprnxml v1
			       of (cn,t,x2) => (Tp2(n1,n2),cn,t,x1,x2) ) );

fun invprnxmlnil v2 =
    (case v2
	 of [] => Leaf
       | _ => (case invcaseprnxmlnil v2
		   of (v1,x1,x2) => (case du v1
					 of Tp1(n) => Branch(n,x1,x2) ) ) )
and invcaseprnxmlnil ((Open n2)::v2) =
    (case invprnxml v2
	 of (n1,v1,x1) => (case invprnxmlnil v1
			       of x2 => (Tp2(n1,n2),x1,x2) ) );

fun invprintxml v1 = (case invprnxmlnil v1
			  of x => x);
