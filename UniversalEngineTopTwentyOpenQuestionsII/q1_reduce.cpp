// Sanity check of the harmonic-sum reduction of beta_p (p = 1 mod 4, c=(p-1)/2, r=c/2):
//  beta_p == -2X - P2 + L(c-1)*O  (mod p), X = sum_{i<j, j odd<=c-1} (-1)^{i+1}/(ij), P2 = sum_{j odd<=c-1} 1/j^2,
//  and the conjectured closed forms beta_p == q + q^2/2, sum_{l=0}^{r-1} H_l/(2l+1) == (5/4) q^2 (mod p).
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef __int128 L;
ll md(L a, ll m){ a%=m; if(a<0)a+=m; return (ll)a; }
ll pw(ll a, ll e, ll m){ ll r=1%m; a=md(a,m); while(e){ if(e&1) r=md((L)r*a,m); a=md((L)a*a,m); e>>=1;} return r; }
ll inv(ll a, ll p){ return pw(md(a,p),p-2,p); }
int main(int argc,char**argv){ ll P=atoll(argv[1]); ll n=0,b1=0,b2=0,b3=0;
 for(ll p=5;p<=P;p+=4){ bool pr=true; for(ll d=2;d*d<=p;d++) if(p%d==0){pr=false;break;} if(!pr) continue; n++; ll c=(p-1)/2, r=c/2;
  vector<ll> U0(c+2,0),U1(c+2,0),V0(c+2,0),V1(c+2,0); V0[1]=1;
  for(ll i=1;i<c;i++){ ll li0=md(-(L)i*(i-1),p);
   if(i%2==1){ U0[i+1]=md(2*V0[i]-(L)li0*U0[i-1],p); U1[i+1]=md(2*V1[i]-(L)li0*U1[i-1]-U0[i-1],p);} else { V0[i+1]=md(-(L)li0*V0[i-1],p); V1[i+1]=md(-(L)li0*V1[i-1]-V0[i-1],p);} }
  ll f=1; for(ll i=1;i<=c-1;i++) f=md((L)f*i,p); ll beta=md((L)U1[c]*inv(2*f,p),p);
  ll q=md((pw(2,p-1,p*p)-1+(L)p*p)/p,p);
  ll Lr=0,X=0,P2=0,O=0; // running alternating sum L(j-1)
  for(ll j=1;j<=c-1;j++){ if(j%2==1){ X=md(X+(L)Lr*inv(j,p),p); P2=md(P2+inv(md((L)j*j,p),p),p); O=md(O+inv(j,p),p);} Lr=md(Lr+((j%2)?1:-1)*inv(j,p),p); }
  ll Lc1=Lr; // L(c-1)
  ll red=md(-2*X-P2+(L)Lc1*O,p); if(red!=beta) b1++;
  if(beta!=md(q+(L)q*q%p*inv(2,p),p)) b2++;
  ll S=0,H=0; for(ll l=0;l<=r-1;l++){ if(l>0) H=md(H+inv(l,p),p); S=md(S+(L)H*inv(2*l+1,p),p);} if(S!=md((L)5*q%p*q%p*inv(4,p),p)) b3++;
 }
 printf("primes p=1 mod 4 in [5,%lld]: %lld; reduction mismatches %lld; beta!=q+q^2/2: %lld; sum H_l/(2l+1)!=5q^2/4: %lld\n",P,n,b1,b2,b3); }
