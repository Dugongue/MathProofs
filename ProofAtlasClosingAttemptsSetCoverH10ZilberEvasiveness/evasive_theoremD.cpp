// Check of the case analysis in Theorem 6 (REPORT.md): for odd u <= U with a prime factor p >= sqrt(u), p != 1093,
// every k in [1,u-1] satisfies criterion A (mod p), B (p = 3 mod 4) or C (p = 1 mod 4) with I = p.
// Also counts odd u <= U covered by Theorem 6 or by 3|u, 5|u.  Usage: theoremD U
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
ll pw(ll b,ll e,ll m){ll r=1;b%=m;if(b<0)b+=m;while(e){if(e&1)r=r*b%m;b=b*b%m;e>>=1;}return r;}
ll binp(ll a,ll b,ll p){ if(b<0||a<0||b>a) return 0; ll r=1; while(a||b){ ll x=a%p,y=b%p; if(y>x) return 0; ll n=1,d=1; for(ll t=0;t<y;t++){n=n*(x-t)%p; d=d*(t+1)%p;} r=r*n%p*pw(d,p-2,p)%p; a/=p;b/=p;} return r; }
int main(int argc,char**argv){ ll U=atoll(argv[1]); ll odd=0,covD=0,cov35=0,fail=0;
 for(ll u=3;u<=U;u+=2){ odd++; ll t=u,P=0; for(ll p=3;p*p<=t;p+=2) while(t%p==0){t/=p;P=max(P,p);} if(t>1)P=max(P,t);
  bool d=(P*P>=u && P!=1093); if(u%3==0||u%5==0||d) cov35++; if(!d) continue; covD++; ll p=P, u1=u/p, M=u1-1;
  if(u1==1) continue; for(ll k=1;k<=u-1;k++){ ll e=2*k-1,s=e%p,Q=e/p; bool ok=false;
   if(s!=p-1) ok = binp(u1-1,Q/2,p) && binp((p-3)/2,s/2,p);
   else if(p%4==3) ok = (M%p) && binp(M-1,k/p-1,p);
   else { ll t0=k/p-1; ok = (M%p)*((M-1)%p)%p && (binp(M-2,t0,p)-binp(M-2,t0-1,p))%p; }
   if(!ok){fail++; if(fail<10) printf("FAIL u=%lld p=%lld k=%lld\n",u,p,k);} } }
 printf("U=%lld odd u=%lld covered by Thm6=%lld covered by Thm6 or 3|u or 5|u=%lld failures=%lld\n",U,odd,covD,cov35,fail); }
