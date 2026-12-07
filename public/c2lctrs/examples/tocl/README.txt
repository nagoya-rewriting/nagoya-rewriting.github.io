
* FrontC supports C only.

* "for( int i=0 ; ... ; ... ) ..."
  -> modified FrontC part.

* "for( ... ;  ; ... ) ..."
  -> replaced by "for( ... ; 1 ; ... ) ..."

* pointers
  -> not supported yet

* "double" "float"
  -> not supported yet

* function calls in variable declaration
  -> done.

* "char" arrays
  -> not supported yet

* cast
  -> not supported yet

* function calls in arithmetic expressions, e.g., "while(f(x)) ..."
  and "x = f(x) + 3;".
  -> Done, except for those in formulas "while(f(x)) ...".
  -> function calls are not allowed in expressions which are expected
     to be formulas due to the semantics of "&&"-"||" operators. 

* initialization of global 
  -> not supported yet. This will be ignored when there is no "main" function.

* compile error for "create.cpp"
  -> solved.

* function calls with array names 
  -> done.

* For "int f(...) { }" s.t. there's no operation, "f" is not defined.

* Is "f(f(x))" okay for any semantics?

* an error on printing char values, e.g., '\0' is printed as '\000'.

* "c99conv" does't work well for "for(int i=0; ; i++)".
