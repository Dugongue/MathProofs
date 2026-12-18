// Finite search (sanity check; the chosen function is then verified by hand).
// Enumerate monotone Boolean functions on n<=5 bits (via pairs f0<=f1 of
// monotone functions on n-1 bits), keep balanced ones depending on every
// variable, and report those maximizing kappa(g) = min_m K_m(g), where
//   K_m(g) = sum_{S not containing m} |g^(S) g^(S+m)| / I_m(g).
// Encoding: bit x of the truth table is 1 iff g(x) = -1, where bit i of x is 1
// iff x_i = -1.  Monotone here means: flipping an input from +1 to -1 never
// changes the output from -1 to +1.
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <cstdint>
using namespace std;
static vector<uint32_t> mono(int n){
  if(n==0) return {0u,1u};
  vector<uint32_t> s=mono(n-1), r; int h=1<<(n-1);
  for(uint32_t a:s) for(uint32_t b:s) if((a&b)==a) r.push_back(a | ((uint64_t)b<<h));
  return r;
}
int main(int argc,char**argv){
  int n=atoi(argv[1]); int N=1<<n; auto M=mono(n);
  printf("monotone functions on %d bits: %zu\n",n,M.size());
  double best=-1;
  for(uint32_t t:M){
    int ones=__builtin_popcount(t); if(ones*2!=N) continue;
    vector<double> a(N); for(int x=0;x<N;x++) a[x]=((t>>x)&1)?-1:1;
    // FWHT
    for(int h=1;h<N;h<<=1) for(int i=0;i<N;i+=2*h) for(int j=i;j<i+h;j++){double u=a[j],v=a[j+h];a[j]=u+v;a[j+h]=u-v;}
    for(auto&v:a) v/=N;
    double kap=1e9; bool rel=true; double I=0;
    for(int m=0;m<n;m++){ double Im=0,E=0; for(int S=0;S<N;S++) if(S>>m&1) Im+=a[S]*a[S]; else E+=fabs(a[S]*a[S|1<<m]);
      if(Im<1e-12){rel=false;break;} I+=Im; kap=min(kap,E/Im); }
    if(!rel) continue;
    if(kap>best-1e-9){ if(kap>best+1e-9) best=kap; printf("kappa=%.6f I=%.6f table=%08x\n",kap,I,t); }
  }
}
