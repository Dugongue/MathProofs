#include <bits/stdc++.h>
using namespace std; typedef long double D;
int main(int argc,char**argv){int l=atoi(argv[1]),k=atoi(argv[2]),M=atoi(argv[3]);
 size_t N=1; for(int i=0;i<M;i++) N*=l; vector<D> b(N), pre(N+1); b[0]=1; pre[1]=1;
 for(size_t n=1;n<N;n++){ long long jmin = (long long)n>= k ? ((long long)n-k+l-1)/l : 0; long long jmax=n/l; b[n]=pre[jmax+1]-pre[jmin]; pre[n+1]=pre[n]+b[n];}
 D prev=0; size_t P=1; for(int m=0;m+1<M;m++){ D best=1e300; size_t arg=0; for(size_t n=P;n<P*l;n++) if(b[n]<best){best=b[n];arg=n;}
  string d; size_t x=arg; while(x){d=char('0'+x%l)+d; x/=l;}
  if(m>=M-4) printf("m=%d min=%.0Lf ratio=%.6Lf arg=%s\n",m,best,prev>0?best/prev:0,d.c_str()); prev=best; P*=l;}
}
