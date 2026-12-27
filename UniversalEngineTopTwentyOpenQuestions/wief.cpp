// For primes p = 1 mod 4: O_p = sum_{j odd, 1<=j<=(p-3)/2} 1/j. Check O_p == -q/2 (mod p), q = (2^{p-1}-1)/p,
// list p with O_p == 0 mod p, and for those give O_p mod p^2.
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long ull; typedef __uint128_t u128;
ull mulm(ull a,ull b,ull m){return (u128)a*b%m;} ull pw(ull a,ull e,ull m){ull r=1%m;a%=m;while(e){if(e&1)r=mulm(r,a,m);a=mulm(a,a,m);e>>=1;}return r;}
long long inv_mod(long long a,long long m){ long long g=m,x=0,x1=1,a1=a%m; long long b=m; long long s0=1,s1=0; // ext gcd
  long long r0=a1,r1=m; while(r1){ long long q=r0/r1; long long t=r0-q*r1; r0=r1; r1=t; t=s0-q*s1; s0=s1; s1=t;} (void)g;(void)x;(void)x1;(void)b; long long r=s0%m; if(r<0)r+=m; return r;}
int main(int argc,char**argv){ ull P=atoll(argv[1]); vector<char> isp(P+1,1); long long cnt=0,mism=0;
 for(ull i=2;i*i<=P;i++) if(isp[i]) for(ull j=i*i;j<=P;j+=i) isp[j]=0;
 for(ull p=5;p<=P;p++) if(isp[p] && p%4==1){ cnt++; ull s=0; for(ull j=1;j<=(p-3)/2;j+=2) s=(s+inv_mod(j,p))%p;
   ull q=((pw(2,p-1,p*p)+p*p-1)%(p*p))/p; ull rhs=(p - mulm(q%p, inv_mod(2,p), p))%p; if(s!=rhs) mism++;
   if(s==0){ ull m2=p*p; ull s2=0; for(ull j=1;j<=(p-3)/2;j+=2) s2=(s2+inv_mod(j,m2))%m2; printf("p=%llu O_p==0 mod p; O_p mod p^2 = %llu (= %llu * p)\n",p,s2,s2/p);} }
 printf("primes p=1 mod 4 up to %llu: %lld, mismatches with -q/2: %lld\n",P,cnt,mism); }
