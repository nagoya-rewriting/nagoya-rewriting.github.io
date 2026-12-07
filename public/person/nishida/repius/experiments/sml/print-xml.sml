datatype 'a Tuple = Tp1 of 'a | Tp2 of 'a * 'a;

fun du (Tp1(x)) = Tp2( x, x )
  | du (Tp2(x,y)) = if x = y then Tp1(x) else Tp2(x,y);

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
