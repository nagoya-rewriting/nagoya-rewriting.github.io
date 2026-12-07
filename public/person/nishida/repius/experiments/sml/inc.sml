fun inc [] = [0]
  | inc (0::xs) = 1 :: xs
  | inc (1::xs) = 0 :: inc xs;
