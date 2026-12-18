// Coverage of the hand criteria of REPORT.md on pairs (u,k), u odd, 1 <= k <= u-1.
// Criteria (items 2, 3 and 5 of REPORT.md):
//  Z : 3 | u or 5 | u or u prime (earlier work)
//  A : some prime power q = p^b | u, e = 2k-1 = qQ + s, s != q-1, C(u/q-1, floor(Q/2)) != 0 mod p, C((q-3)/2, floor(s/2)) != 0 mod p
//  B : some prime p = 3 mod 4, p | u, p | k, p does not divide u/p-1, C(u/p-2, k/p-1) != 0 mod p
//  C : some prime p = 1 mod 4, p != 1093, p | u, p | k, p does not divide C(u/p-1,2), C(u/p-3,t0) != C(u/p-3,t0-1) mod p, t0=k/p-1
//  T : C(u-2,k-1) odd; or C(u-2,k-1) = 2 mod 4 and u has a prime power divisor = 1 mod 4; or u has a prime power divisor = 3 mod 4 and C(u-2,k-1) - 2 C(u-3,k-2) not div by 4
// Prints counts and the first few uncovered pairs. Usage: coverage U
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
ll pw(ll b,ll e,ll m){ll r=1;b%=m;if(b<0)b+=m;while(e){if(e&1)r=r*b%m;b=b*b%m;e>>=1;}return r;}
ll binp(ll a,ll b,ll p){ if(b<0||a<0||b>a) return 0; ll r=1; while(a||b){ ll x=a%p,y=b%p; if(y>x) return 0; ll n=1,d=1; for(ll t=0;t<y;t++){n=n*(x-t)%p; d=d*(t+1)%p;} r=r*n%p*pw(d,p-2,p)%p; a/=p;b/=p;} return r; }
ll C4(ll a,ll b){ if(b<0||b>a) return 0; int v=__builtin_popcountll(b)+__builtin_popcountll(a-b)-__builtin_popcountll(a); if(v>=2) return 0;
  // C(a,b) mod 4 via product of odd parts (Granville style is overkill for v<=1; direct loop)
  ll odd=1; int vv=0; for(ll i=0;i<b;i++){ ll n=a-i,d=i+1; while(n%2==0){n/=2;vv++;} while(d%2==0){d/=2;vv--;} odd=odd*(n%4)%4*(d%4)%4; } ll r=odd; for(int t=0;t<vv;t++) r=r*2%4; return r; }
int main(int argc,char**argv){ ll U=atoll(argv[1]); ll tot=0,cZ=0,cA=0,cB=0,cC=0,cT=0,left=0; int shown=0; set<ll> leftU;
 for(ll u=3;u<=U;u+=2){ vector<pair<ll,ll>> pp; vector<ll> ps; ll t=u; for(ll p=3;p*p<=t;p+=2) if(t%p==0){ps.push_back(p); ll q=1; while(t%p==0){t/=p;q*=p;pp.push_back({p,q});}} if(t>1){ps.push_back(t);pp.push_back({t,t});}
  bool Z=(u%3==0)||(u%5==0)||(pp.size()==1&&pp[0].second==u&&pp[0].first==u);
  for(ll k=1;k<=u-1;k++){ tot++; if(Z){cZ++;continue;} ll e=2*k-1; bool ok=false;
   for(auto [p,q]:pp){ ll s=e%q,Q=e/q; if(s!=q-1 && binp(u/q-1,Q/2,p) && binp((q-3)/2,s/2,p)){ok=true;break;} }
   if(ok){cA++;continue;}
   for(ll p:ps) if(p%4==3 && k%p==0){ ll M=u/p-1; if(M%p && binp(M-1,k/p-1,p)){ok=true;break;} }
   if(ok){cB++;continue;}
   for(ll p:ps) if(p%4==1 && p!=1093 && k%p==0){ ll M=u/p-1, t0=k/p-1; ll cm2=(M%p)*((M-1)%p)%p; if(cm2 && (binp(M-2,t0,p)-binp(M-2,t0-1,p))%p){ok=true;break;} }
   if(ok){cC++;continue;}
   bool has3=false, has1=false; for(auto [p,q]:pp){ if(q%4==3) has3=true; else has1=true; }
   { ll a=C4(u-2,k-1); if(a%2) ok=true; else if(a==2 && has1) ok=true; else if(has3){ ll b=(a-2*(C4(u-3,k-2)%2)+8)%4; if(b) ok=true; } }
   if(ok){cT++;continue;}
   left++; leftU.insert(u); if(shown<40){printf("left u=%lld k=%lld [",u,k); for(auto [p,q]:pp) printf(" %lld",q); printf(" ]\n"); shown++;} } }
 for(ll x:leftU) printf("%lld ",x); printf("\n"); printf("U=%lld pairs=%lld Z=%lld A=%lld B=%lld C=%lld T=%lld uncovered=%lld in %zu values of u\n",U,tot,cZ,cA,cB,cC,cT,left,leftU.size()); }
