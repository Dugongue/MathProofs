// Remark check: fit (O_p + q_p/2)/p == x*q_p^2 + y*E_{p-3} (mod p) for p = 1 mod 4, x,y small rationals.
// O_p = sum_{j odd, j<(p-1)/2} 1/j computed mod p^2; q_p = (2^{p-1}-1)/p mod p; E_{p-3} Euler number mod p.
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef __int128 L;
ll md(L a, ll m){ a%=m; if(a<0)a+=m; return (ll)a; }
ll pw(ll a, ll e, ll m){ ll r=1%m; a=md(a,m); while(e){ if(e&1) r=md((L)r*a,m); a=md((L)a*a,m); e>>=1;} return r; }
ll invm(ll a, ll m){ // m = p or p^2, a coprime
  ll g=m, x=0, x1=1, a1=md(a,m); ll r0=a1,r1=m,s0=1,s1=0; while(r1){ ll qq=r0/r1,t=r0-qq*r1; r0=r1;r1=t; t=s0-qq*s1; s0=s1;s1=t;} (void)g;(void)x;(void)x1; return md(s0,m);}
int main(){ vector<array<ll,4>> D; // p, lhs, q, E
 for(ll p=13;p<=700;p+=4){ bool pr=true; for(ll d=2;d*d<=p;d++) if(p%d==0){pr=false;break;} if(!pr) continue;
  ll m2=p*p, c=(p-1)/2; ll O=0; for(ll j=1;j<c;j+=2) O=md(O+invm(j,m2),m2);
  ll q2=md((pw(2,p-1,(ll)((L)p*m2))-1+(L)p*m2)/p,m2); // q mod p^2
  ll lhs=md(O+(L)q2*invm(2,m2),m2); if(lhs%p){printf("not divisible p=%lld\n",p); return 0;} lhs/=p;
  // Euler numbers mod p: sum_{k=0}^{n} C(2n,2k) E_{2k} = 0, E_0=1
  ll n=(p-3)/2; vector<ll> E(n+1); vector<vector<ll>> C; // binomials mod p via factorials
  vector<ll> fa(p,1); for(ll i=1;i<p;i++) fa[i]=md((L)fa[i-1]*i,p);
  auto bin=[&](ll a,ll b){ return md((L)fa[a]*invm(fa[b],p)%p*invm(fa[a-b],p),p); };
  E[0]=1; for(ll m=1;m<=n;m++){ ll s=0; for(ll k=0;k<m;k++) s=md(s+(L)bin(2*m,2*k)*E[k],p); E[m]=md(-s,p);} 
  D.push_back({p,lhs,q2%p,E[n]}); }
 int R=40; int found=0;
 for(int a1=-R;a1<=R;a1++) for(int b1=1;b1<=R;b1++) for(int a2=-R;a2<=R;a2++) for(int b2=1;b2<=R;b2++){
  if(a1==0&&b1!=1) continue; if(a2==0&&b2!=1) continue; if(a1&&std::gcd(abs(a1),b1)!=1) continue; if(a2&&std::gcd(abs(a2),b2)!=1) continue;
  bool ok=true; for(auto&d:D){ ll p=d[0]; ll x=md((L)a1*invm(b1,p),p), y=md((L)a2*invm(b2,p),p);
   if(md((L)x*d[2]%p*d[2]+(L)y*d[3],p)!=d[1]){ok=false;break;} }
  if(ok){ printf("x=%d/%d y=%d/%d\n",a1,b1,a2,b2); found++; } }
 printf("primes %zu, fits %d\n",D.size(),found); }
