#include <bits/stdc++.h>
using namespace std; typedef long double D;
int main(int argc,char**argv){int l=atoi(argv[1]),k=atoi(argv[2]),M=atoi(argv[3]);
 size_t N=1; for(int i=0;i<M;i++) N*=l; vector<D> b(N), pre(N+1); b[0]=1; pre[0]=0; pre[1]=1;
 for(size_t n=1;n<N;n++){ long long jmin = (long long)n>= k ? ((long long)n-k+l-1)/l : 0; long long jmax=n/l; b[n]=pre[jmax+1]-pre[jmin]; pre[n+1]=pre[n]+b[n];}
 // recompute exactly-ish: prefix sums in long double may lose precision; fine for ratios
 D prev=0; size_t P=1; for(int m=0;m<M;m++){P*=l; if(P>N)break; D best=0; size_t arg=0; for(size_t n=0;n<P;n++) if(b[n]>best){best=b[n];arg=n;}
  string d; size_t x=arg; while(x){d=char('0'+x%l)+d; x/=l;}
  if(m>=M-4) printf("m=%d ratio=%.7Lf sq=%.7Lf arg=%s\n",m,best/prev, prev>0?sqrtl(best/prev):0, d.c_str()); prev=best;}
}
