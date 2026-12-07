fun invoctbin [] = [1]
  | invoctbin [0] = [2]
  | invoctbin [1] = [3]
  | invoctbin [0,0] = [4]
  | invoctbin [1,0] = [5]
  | invoctbin [0,1] = [6]
  | invoctbin [1,1] = [7]
  | invoctbin (0::0::0::ys) =
    (case invoctbin ys
	of xs => 0::xs )
  | invoctbin (1::0::0::ys) =
    (case invoctbin ys
	 of xs => 1::xs )
  | invoctbin (0::1::0::ys) =
    (case invoctbin ys
	 of xs => 2::xs )
  | invoctbin (1::1::0::ys) =
    (case invoctbin ys
	 of xs => 3::xs )
  | invoctbin (0::0::1::ys) =
    (case invoctbin ys
	 of xs => 4::xs )
  | invoctbin (1::0::1::ys) =
    (case invoctbin ys
	 of xs => 5::xs )
  | invoctbin (0::1::1::ys) =
    (case invoctbin ys
	 of xs => 6::xs )
  | invoctbin (1::1::1::ys) =
    (case invoctbin ys
	 of xs => 7::xs );
