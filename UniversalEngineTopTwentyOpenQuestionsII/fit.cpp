// fit beta_p == x*q + y*q^2 (mod p) with x,y small rationals, using the data from q1_padic logic
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef __int128 L;
ll md(L a, ll m){ a%=m; if(a<0)a+=m; return (ll)a; }
ll pw(ll a, ll e, ll m){ ll r=1%m; a=md(a,m); while(e){ if(e&1) r=md((L)r*a,m); a=md((L)a*a,m); e>>=1;} return r; }
ll inv(ll a, ll p){ return pw(md(a,p),p-2,p); }
int main(){ vector<array<ll,4>> D;
 for(ll p=13;p<=1200;p+=4){ bool pr=true; for(ll d=2;d*d<=p;d++) if(p%d==0){pr=false;break;} if(!pr) continue; ll c=(p-1)/2;
  vector<ll> U0(c+2,0),U1(c+2,0),V0(c+2,0),V1(c+2,0); V0[1]=1;
  for(ll i=1;i<c;i++){ ll li0=md(-(L)i*(i-1),p);
   if(i%2==1){ U0[i+1]=md(2*V0[i]-(L)li0*U0[i-1],p); U1[i+1]=md(2*V1[i]-(L)li0*U1[i-1]-U0[i-1],p);} else { V0[i+1]=md(-(L)li0*V0[i-1],p); V1[i+1]=md(-(L)li0*V1[i-1]-V0[i-1],p);} }
  ll f=1; for(ll i=1;i<=c-1;i++) f=md((L)f*i,p); ll n2=inv(2*f,p);
  ll beta=md((L)U1[c]*n2,p); ll q=md((pw(2,p-1,p*p)-1+(L)p*p)/p,p); D.push_back({p,beta,q,0}); }
 int R=48; for(int a1=-R;a1<=R;a1++) for(int b1=1;b1<=R;b1++) for(int a2=-R;a2<=R;a2++) for(int b2=1;b2<=R;b2++){
  if(std::gcd(abs(a1),b1)!=1 && a1!=0) continue; if(a1==0&&b1!=1) continue; if(std::gcd(abs(a2),b2)!=1 && a2!=0) continue; if(a2==0&&b2!=1) continue;
  bool ok=true; for(auto&d:D){ ll p=d[0]; if(b1%p==0||b2%p==0) continue; ll x=md((L)a1*inv(b1,p),p), y=md((L)a2*inv(b2,p),p);
   if(md((L)x*d[2]+(L)y*d[2]%p*d[2],p)!=d[1]){ok=false;break;} }
  if(ok) printf("x=%d/%d y=%d/%d\n",a1,b1,a2,b2); }
 printf("done %zu primes\n",D.size()); }
