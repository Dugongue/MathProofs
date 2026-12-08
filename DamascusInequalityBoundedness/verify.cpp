// Exact check of the boundedness criterion for the Damascus-type sets
//   I_n^m = { x in (0,inf)^m : x_1...x_m = 1, sum_j (x_j^n - 1)/(x_j^{n+1} + 1) > 0 }.
// Criterion (Proofs.md): I_n^m is unbounded  <=>  (m-2) c_n >= 1, where c_n = max_{x>0} (x^n-1)/(x^{n+1}+1)
//   = n/((n+1) xi_n) and xi_n > 1 is the root of g(x) = x^{n+1} - (n+1)x - n.
// (m-2)c_n >= 1  <=>  xi_n <= x0 := n(m-2)/(n+1)  <=>  x0 > 1 and g(x0) >= 0.
// For every unbounded case we also exhibit a rational a = k/1000 with (m-2) f(a) >= 1, which by the proof gives
// S(t, a, ..., a, 1/(t a^{m-2})) > (m-2) f(a) - 1 >= 0 for every t > 1.  All arithmetic is in __int128.
// Build: g++ -O3 -std=c++17 -o verify verify.cpp && ./verify
#include <cstdio>
typedef __int128 L;
static L pw(L b,int e){ L r=1; while(e--) r*=b; return r; }
int main(){
  printf("m\\n ");
  for(int n=1;n<=8;n++) printf("  n=%d",n); printf("\n");
  for(int m=3;m<=10;m++){
    printf("m=%-3d",m);
    for(int n=1;n<=8;n++){
      L p=(L)n*(m-2), q=n+1;                       // x0 = p/q
      bool unb=false;
      if(p>q){ L s = pw(p,n+1) - (L)(n+1)*p*pw(q,n) - (L)n*pw(q,n+1); unb = (s>=0); }
      char tag='B';
      if(unb){ tag='?'; for(L k=1001;k<=5000;k++){ L P=k, Q=1000;
          if( (L)(m-2)*(pw(P,n)*Q - pw(Q,n+1)) >= pw(P,n+1) + pw(Q,n+1) ){ tag='U'; break; } } }
      printf("     %c",tag);
    }
    printf("\n");
  }
  printf("B = bounded (criterion fails), U = unbounded with explicit rational witness a, ? = criterion says unbounded but no witness found\n");
}
