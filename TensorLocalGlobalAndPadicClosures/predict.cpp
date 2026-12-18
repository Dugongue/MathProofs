// Closed-form predictions (enumeration-only cross-check partner for arcount.cpp).
// A_n over F_{2^m}, K = F_{2^n}: if gcd(m,n)=1: Q^{n-1}(3Q-2), Q=e^n.
//   general gcd d: sum over d-periodic S of (Q-1)^{(n-|S|)d/n} * e^{n(n-1)}-part ... computed by the
//   orbit formula of Theorem B in REPORT.md (implemented for d=1 and d=n only).
// T_k over F_{2^m}, gcd(m,k)=d: sum over S subset Z/k with S+d=S of
//   (Q-1)^{(k-|S|)d/k} e^{2|S|} Q^{d-2g'} (2Q-1)^{g'},  Q=e^{k/d}, g'=g(S)d/k.
// g++ -O2 -std=c++17 predict.cpp -o predict
#include <cstdio>
#include <cstdlib>
#include <numeric>
typedef unsigned __int128 u128; typedef unsigned long long u64;
u128 pw(u128 b,int e){u128 r=1; while(e-->0) r*=b; return r;}
void pr(u128 v){ char buf[64]; int i=63; buf[i]=0; if(!v){printf("0");return;} while(v){buf[--i]='0'+(int)(v%10); v/=10;} printf("%s",buf+i);}
int main(int argc,char**argv){
  int kind=atoi(argv[1]), n=atoi(argv[2]), m=atoi(argv[3]);
  u128 e=pw(2,m);
  int d=std::gcd(m,n);
  if(kind==1){ int k=n; u128 Q=pw(e,k/d); u128 tot=0;
    for(int S=0;S<(1<<k);S++){ bool per=true; for(int i=0;i<k;i++){ int j=(i+d)%k; if(((S>>i)&1)!=((S>>j)&1)) per=false;} if(!per) continue;
      int s=__builtin_popcount(S), g=0; for(int i=0;i<k;i++) if(((S>>i)&1)&&((S>>((i+1)%k))&1)) g++;
      int gp=g*d/k; tot+= pw(Q-1,(k-s)*d/k)*pw(e,2*s-2*g)*pw(Q,d)*pw(2*Q-1,gp); }
    printf("T_%d m=%d gcd=%d predicted #Z=",k,m,d); pr(tot); printf("\n"); }
  else {
    if(d==1){ u128 Q=pw(e,n); u128 tot=pw(Q,n-1)*(3*Q-2); printf("A_%d m=%d gcd=1 predicted #Z=",n,m); pr(tot); printf("\n"); }
    else if(d==n){ // split: sum_s C(n,s)(e-1)^{n-s} e^{n(n-1)-s(s-1)+s} N_s(e)
      u128 tot=0; for(int s=0;s<=n;s++){ u128 C=1; for(int i=0;i<s;i++) C=C*(n-i)/(i+1);
        u128 Ns = (s==0)? 1 : pw(e,s*(s-1)) + (u128)s*(e-1)*pw(e,(s-1)*(s-1)) + (pw(e,s)-1-(u128)s*(e-1))*pw(e,s*(s-2)>0? s*(s-2):0);
        if(s==1) Ns=e; // Gamma=[0]
        tot+= C*pw(e-1,n-s)*pw(e,n*(n-1)-s*(s-1)+s)*Ns; }
      printf("A_%d m=%d split predicted #Z=",n,m); pr(tot); printf("\n"); }
  }
}
