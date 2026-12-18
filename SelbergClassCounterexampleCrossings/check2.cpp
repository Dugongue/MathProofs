// Sanity check (enumeration only): the thin set B0 of primes where
// floor(sum_{3<=p<=y} 1/log p) increases. Compare #B0(x) with x/(log x)^2
// and print partial sums of 1/p over B0.
#include <bits/stdc++.h>
using namespace std;
int main(){
  const long long N=100000000; vector<bool> c(N+1,false);
  double S=0,rc=0; long long fl=0,cn=0; long long cp[3]={1000000,10000000,100000000}; int k=0;
  for(long long p=2;p<=N;p++){
    if(!c[p]){ for(long long q=p*p;q<=N;q+=p) c[q]=true;
      if(p>=3){ S+=1.0/log((double)p); long long nf=(long long)floor(S); if(nf>fl){fl=nf;cn++;rc+=1.0/p;} } }
    if(k<3 && p==cp[k]){ double x=p; printf("x=%.0e  #B0(x)=%lld  x/(log x)^2=%.0f  ratio=%.3f  sum_{p in B0, p<=x} 1/p=%.5f\n",x,cn,x/(log(x)*log(x)),cn/(x/(log(x)*log(x))),rc); k++; }
  }
}
