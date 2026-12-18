// Sanity check (enumeration only) for the four-dimensional control inequality.
// F free on x_1..x_r, x_j -> A_j = I + 8 u_j f_j, u_j=(j,1)^T, f_j=(1,-j).
// For random pairs of reduced words (g1,g2) != (1,1) check
//   |a1 c2 + c1 a2| * K >= ||g1 (x) g2||   (max absolute row sum), K = 4E^2, E=(r+1)^2+1,
// and the entry bounds of the modified Lemma 3.1.
#include <cstdio>
#include <cstdlib>
#include <random>
typedef long double LD;
struct M2 { LD a,b,c,d; };
static M2 mul(const M2&x,const M2&y){return {x.a*y.a+x.b*y.c,x.a*y.b+x.b*y.d,x.c*y.a+x.d*y.c,x.c*y.b+x.d*y.d};}
static M2 gen(int j,int m){ // A_j^m = I + 8m u_j f_j
  LD s=8.0L*m; return {1+s*j, -s*j*j, s, 1-s*j};}
static LD fabsl2(LD x){return x<0?-x:x;}
int main(){
  const int r=5; const LD E=(r+1)*(r+1)+1; const LD K=4*E*E;
  std::mt19937_64 rng(12345);
  long checked=0, bad=0, badEntry=0;
  for(int trial=0;trial<400000;trial++){
    M2 g[2]; bool triv[2];
    for(int f=0;f<2;f++){
      int len = rng()%6; // 0..5 syllables
      M2 x={1,0,0,1}; int prev=-1;
      for(int t=0;t<len;t++){
        int j; do{ j=1+rng()%r; }while(j==prev);
        int m; do{ m=(int)(rng()%5)-2; }while(m==0);
        x=mul(gen(j,m),x); prev=j; // left multiplication: last applied letter is leftmost
      }
      g[f]=x; triv[f]=(len==0);
      if(!triv[f]){
        LD c=fabsl2(x.c);
        if(c<0.5L || fabsl2(x.a)>(r+1)*c || fabsl2(x.d)>(r+1)*c || fabsl2(x.b)>E*c) badEntry++;
      }
    }
    if(triv[0]&&triv[1]) continue;
    LD ell = g[0].a*g[1].c + g[0].c*g[1].a;
    LD r1 = fabsl2(g[0].a)+fabsl2(g[0].b), r2=fabsl2(g[0].c)+fabsl2(g[0].d);
    LD s1 = fabsl2(g[1].a)+fabsl2(g[1].b), s2=fabsl2(g[1].c)+fabsl2(g[1].d);
    LD n1 = r1>r2?r1:r2, n2 = s1>s2?s1:s2; // Kronecker row sums are products
    LD norm = n1*n2;
    checked++;
    if(fabsl2(ell)*K < norm) bad++;
  }
  printf("pairs checked %ld, control violations %ld, entry-bound violations %ld\n",checked,bad,badEntry);
  return 0;
}
