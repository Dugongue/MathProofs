// Checks Theorem 5 (both cases) of REPORT.md numerically:
//  p = 3 mod 4, p | u, p | k:  S_p(k) == -4 p M (-1)^{t0} C(M-1,t0)            (mod p^2)  
//  p = 1 mod 4, p | u, p | k:  S_p(k) == p^2 (-1)^{t0} C(M,2) R1 (C(M-2,t0)-C(M-2,t0-1))   (mod p^3)
//  with M = u/p - 1, t0 = k/p - 1, R1 == -8 q_p(2) (mod p), q_p(2) = (2^{p-1}-1)/p.
// S_p(k) = [x^{2k-1}] (1-x)^{p-1} (1-x^2)^{u-1-(p-1)/2} is computed mod p^3 by polynomial multiplication.
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
ll pw(ll b,ll e,ll m){ll r=1;b%=m;if(b<0)b+=m;while(e){if(e&1)r=(__int128)r*b%m;b=(__int128)b*b%m;e>>=1;}return r;}
ll binp(ll a,ll b,ll p){ if(b<0||a<0||b>a) return 0; ll r=1; while(a||b){ ll x=a%p,y=b%p; if(y>x) return 0; ll n=1,d=1; for(ll t=0;t<y;t++){n=n*(x-t)%p; d=d*(t+1)%p;} r=r*n%p*pw(d,p-2,p)%p; a/=p;b/=p;} return r; }
int main(){ ll checks=0, bad=0;
 for(ll p: {7LL,11LL,13LL,17LL,19LL,23LL,29LL,31LL,37LL,41LL,43LL}) for(ll u1=3;u1<=3*p+2 && p*u1<=1500;u1+=2){
  ll u=p*u1, m=p*p*p, c=(p-1)/2, J=u-1-c, D=2*u; vector<ll> a(D+1,0); a[0]=1;
  for(ll i=0;i<p-1;i++) for(ll d=D;d>=1;d--) a[d]=((a[d]-a[d-1])%m+m)%m;
  for(ll i=0;i<J;i++) for(ll d=D;d>=2;d--) a[d]=((a[d]-a[d-2])%m+m)%m;
  ll M=u1-1; ll q2=((pw(2,p-1,p*p)-1+p*p)%(p*p))/p; ll R1=((-8*q2)%p+p)%p;
  for(ll k=p;k<=u-1;k+=p){ ll t0=k/p-1; ll S=a[2*k-1]; checks++; ll sg=(t0%2)?p-1:1;
   if(p%4==3){ if(S%p){bad++;continue;} ll lhs=(S/p)%p; ll rhs=(p-4%p)*(M%p)%p*binp(M-1,t0,p)%p*sg%p; ll rhs2=(p-rhs)%p; if(lhs!=rhs){bad++; printf("mismatch3 p=%lld u=%lld k=%lld lhs=%lld rhs=%lld\n",p,u,k,lhs,rhs);} }
   else { if(S%(p*p)){bad++; printf("not div p^2 p=%lld u=%lld k=%lld\n",p,u,k); continue;} ll lhs=(S/(p*p))%p; ll CM2=(M%p)*((M-1)%p)%p*pw(2,p-2,p)%p; ll br=(binp(M-2,t0,p)-binp(M-2,t0-1,p)+p)%p; ll rhs=sg*CM2%p*R1%p*br%p; if(lhs!=rhs){bad++; printf("mismatch1 p=%lld u=%lld k=%lld lhs=%lld rhs=%lld\n",p,u,k,lhs,rhs);} } } }
 printf("checks=%lld bad=%lld\n",checks,bad); }
