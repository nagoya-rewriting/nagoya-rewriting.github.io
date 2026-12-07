/**************
This solves the magic square with size 5.

Modified from the original program found in 
   http://blog.unfindable.net/archives/7179

2014.12.19 sakai at is.nagoya-u.ac.jp
***************
y11(6)  y12(10) y13(11) y14[12] y15(8)
y21(20) y22(1)  y23(18) y24(2)  y25[21]
y31(22) y32(13) y33(5)  y34[16] y35[23]
y41[24] y42(3)  y43(19) y44(4)  y45[25]
y51[9]  y52[14] y53[17] y54(15) y55[7]
***************
Additional constraints are
  y11 < y22, 
  y22 < y24 || y22 < y15
  max(y24,y15) < max(y42,51)
  y22 < y44 || y22 < y55
  1 <= y11 <= N-3
  2 <= y22 <= N-2
  1 <= y24 <= N-1
  1 <= y15 <= N-1
  1 <= y33 <= N/2 + 1  
where double count is necessary for 1 <= y33 <= N/2.
This is guaranteed by the fact that replacing each cell y with (S-y) is also a solution.
****************/

#include <iostream>
#include <fstream>
#include <sstream>
#include <algorithm>
#include <ctime>
#include <omp.h>
using namespace std;

////////////////////////////////////////////////////////////

//#define DEBUG
//#define RECORD

#define outputfile "result"
#define size 5                  // size of square
////////////////////////////////////////////////////////////

///// macros
#define N (size*size)
#define S (size*(1+N)/2)         // sum of each line
#define flip(u,x)           u ^= (1 << (x))
#define notUsed(u, x)      ( !( (u) & (1 << (x)) ) )
#define from2(x)           (S-(x)-N-(N-1))
#define from3(x)           (S-(x)-N)
#define to2(x)             (S-(x)-3)
#define to3(x)             (S-(x)-1) 
#define exact4(x)          (S-(x))

#ifdef DEBUG
  #define check assert
  #include <cassert>
#else
  #define check(expr) {}
#endif  

int main()
{
  time_t start = time(NULL);

  int threads = omp_get_max_threads();
  cout << "num of threads: " << threads << endl;
  int* counts = new int[threads];
#ifdef RECORD
  ofstream** files = new ofstream*[threads];
#endif
  for (int t = 0; t < threads; ++t){
    counts[t] = 0;
#ifdef RECORD
    stringstream ss;
    ss << outputfile << t;
    files[t] = new ofstream(ss.str().c_str(), ios_base::binary);
#endif
  }

#pragma omp parallel
#pragma omp for schedule(dynamic, N*(N/2+1))
  for (int i = 0; i < (N-3)*(N-1)*N*N*(N/2+1); ++i) {

    int y22, y24, y42, y44, y33;
    int m, used=0;

    if (i % ((N-1)*N*N*(N/2+1)) == 0) cout << (i / ((N-1)*N*N*(N/2+1))+1) << "/" << (N-3) << " " << flush;

    y22 = i % (N-3) + 2;   check(2 <= y22 && y22 <= N-2);
    m = i / (N-3);
    flip(used, y22);            // for used = 1000000000000000000000011 represents 25, 2, and 1 is used.
    y24 = m % (N-1) + 1;   check(1 <= y24 && y24 <= N-1);
    if (!notUsed(used, y24)) continue;
    m  = m / (N-1);
    flip(used, y24);
    y42 = m % N + 1;       check(1 <= y42 && y42 <= N);
    if (!notUsed(used, y42)) continue;  
    m  = m / N;
    flip(used, y42);
    y44 = m % N + 1;       check(1 <= y44 && y44 <= N);
    if (!notUsed(used, y44)) continue;
    flip(used, y44);

    y33 = m / N + 1;       check(1 <= y33 && y33 <= (N/2+1));
    if (!notUsed(used, y33)) continue;
    flip(used, y33);

    int y11, y55, y15, y51, y12, y13, y14, y32, y52, y54, y34, y53, y23, y43, y21, y25, y31, y35, y41, y45;
    int H11, H15, H12, H13, H32, H54, H23, H21, H31;
    int t= omp_get_thread_num(); 
    int num = 4;

    if(y33 == (N/2+1)) num = 2;

    y11 = max(1, from3(y22+y33+y44)); H11 = min(N-3, to3(y22+y33+y44));
    for (; y11 <= H11; ++y11) {
      check(1 <= y11 && y11 <= N-3);
      if (y11 < y22 && notUsed(used, y11)) { // restriction for rotation
        flip(used, y11);
        y55 = exact4(y11+y22+y33+y44); check(1<= y55 && y55 <= N);
        if ((y22 < y44 || y22 < y55) && notUsed(used, y55) ) {   // restriction for rotation
          flip(used, y55);
          y15 = max(1, from3(y24+y33+y42)); H15 = min(N-1, to3(y24+y33+y42));
          for (; y15 <= H15; ++y15) {
            if ( (y22 < y24 || y22 < y15 ) && (notUsed(used, y15)) ) { // restriction for rotation
              flip(used, y15);
              y51 = exact4(y15+y24+y33+y42); check(1<= y51 && y51 <= N);
              if ((notUsed(used, y51)) && max(y15,y24) < max(y42,y51)) {  // restiction for flipping in addition to rotation
                flip(used, y51);
                y12 = max(1, max(from2(y11+y15), from2(y22+y42))); H12 = min(N, min(to2(y11+y15), to2(y22+y42)));
                for (; y12 <= H12; ++y12) {
                  if (notUsed(used, y12)) {
                    flip(used, y12);
                    y13 = max(1, from3(y11+y12+y15)); H13 = min(N, to3(y11+y12+y15));
                    for (; y13 <= H13; ++y13) {
                      if (notUsed(used, y13)) {
                        flip(used, y13);
                        y14 = exact4(y11+y12+y13+y15); check(1<= y14 && y14 <= N);
                        if (notUsed(used, y14)) {
                          flip(used, y14);
                          y32 = max(1, from3(y12+y22+y42)); H32 = min(N, to3(y12+y22+y42));
                          for (; y32 <= H32; ++y32) {
                            if (notUsed(used, y32)) {
                              flip(used, y32);
                              y52 = exact4(y12+y22+y32+y42); check(1<= y52 && y52 <= N);
                              if (notUsed(used, y52)) {
                                flip(used, y52);
                                y54 = max(1, max(from3(y14+y24+y44), from3(y51+y52+y55))); H54 = min(N, min(to3(y14+y24+y44), to3(y51+y52+y55)));
                                for (; y54 <= H54; ++y54) {
                                  if (notUsed(used, y54)) {
                                    flip(used, y54);
                                    y34 = exact4(y14+y24+y44+y54); check(1<= y34 && y34 <= N);
                                    if (notUsed(used, y34)) {
                                      flip(used, y34);
                                      y53 = exact4(y51+y52+y54+y55); check(1<= y53 && y53 <= N);
                                      if (notUsed(used, y53)) {
                                        flip(used, y53);
                                        y23 = max(1, from3(y13+y33+y53)); H23 = min(N, to3(y13+y33+y53));
                                        for (; y23 <= H23; ++y23) {
                                          if (notUsed(used, y23)) {
                                            flip(used, y23);
                                            y43 = exact4(y13+y23+y33+y53); check(1<= y43 && y43 <= N);
                                            if (notUsed(used, y43)) {
                                              flip(used, y43);
                                              y21 = max(1, from3(y22+y23+y24)); H21 = min(N, to3(y22+y23+y24));
                                              for (; y21 <= H21; ++y21) {
                                                if (notUsed(used, y21)) {
                                                  flip(used, y21);
                                                  y25 = exact4(y21+y22+y23+y24); check(1<= y25 && y25 <= N);
                                                  if (notUsed(used, y25)) {
                                                    flip(used, y25);
                                                    y31 = max(1, max(from3(y11+y21+y51), from3(y32+y33+y34))); H31 = min(N, min(to3(y11+y21+y51), to3(y32+y33+y34)));
                                                    for (; y31 <= H31; ++y31) {
                                                      if (notUsed(used, y31)) {
                                                        flip(used, y31);
                                                        y35 = exact4(y31+y32+y33+y34); check(1<= y35 && y35 <= N);
                                                        if (notUsed(used, y35)) {
                                                          flip(used, y35);
                                                          y41 = exact4(y11+y21+y31+y51); check(1<= y41 && y41 <= N);
                                                          if (notUsed(used, y41)) {
							    counts[t] += num;
							    check(1<= (y45 = exact4(y15+y25+y35+y55)) && y45 <= N && y41 != y45 && notUsed(used, y45) && y45 == exact4(y41+y42+y43+y44));
#ifdef RECORD
                                                            y45 = exact4(y15+y25+y35+y55); 
							    *files[t] << (char)y11 << (char)y12 << (char)y13 << (char)y14 << (char)y15 << (char)y21 << (char)y22 << (char)y23 << (char)y24 << (char)y25 << (char)y31 << (char)y32 << (char)y33 << (char)y34 << (char)y35 << (char)y41 << (char)y42 << (char)y43 << (char)y44 << (char)y45 << (char)y51 << (char)y52 << (char)y53 << (char)y54 << (char)y55;
#endif
                                                          }
                                                          flip(used, y35); check(notUsed(used, y35));
                                                        }
                                                        flip(used, y31); check(notUsed(used, y31));
                                                      }
                                                    }
                                                    flip(used, y25); check(notUsed(used, y25));
                                                  }
                                                  flip(used, y21); check(notUsed(used, y21));
                                                }
                                              }
                                              flip(used, y43); check(notUsed(used, y43));
                                            }
                                            flip(used, y23); check(notUsed(used, y23));
                                          }
                                        }
                                        flip(used, y53); check(notUsed(used, y53));
                                      }
                                      flip(used, y34); check(notUsed(used, y34));
                                    }
                                    flip(used, y54); check(notUsed(used, y54));
                                  }
                                }
                                flip(used, y52); check(notUsed(used, y52));
                              }
                              flip(used, y32); check(notUsed(used, y32));
                            }
                          }
                          flip(used, y14); check(notUsed(used, y14));
                        }
                        flip(used, y13); check(notUsed(used, y13));
                      }
                    }
                    flip(used, y12); check(notUsed(used, y12));
                  }
                }
                flip(used, y51); check(notUsed(used, y51));
              }
              flip(used, y15); check(notUsed(used, y15));
            }
          }
          flip(used, y55); check(notUsed(used, y55));
        }
	flip(used, y11); check(notUsed(used, y11));
      }
    }

  }
  int sum = 0;
  for (int t = 0; t < threads; ++t) {
    sum += counts[t];
#ifdef RECORD
    files[t]->close();
#endif
  }
  cout << "\nNumber of solutions: " << sum << endl;
  cout << "time: " << (time(NULL) - start) << " sec." << endl;
  return 0;
}

