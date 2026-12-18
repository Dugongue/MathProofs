// Enumeration only: the constant Delta_p (mod p) of Lemma 4(b), showing Delta_p = 4 or 0 mod p.
// delta_p = [y^{p-1}] - [y^c] of L(y)(1-y)^{c-1} mod p, L(y)=sum_{i=1}^{p-1} y^i/i, c=(p-1)/2.
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
ll pw(ll b,ll e,ll m){ll r=1;b%=m;while(e){if(e&1)r=r*b%m;b=b*b%m;e>>=1;}return r;}
int main(int argc,char**argv){ ll P=atoll(argv[1]); int bad=0;
 for(ll p=7;p<=P;p+=2){ bool pr=true; for(ll d=3;d*d<=p;d+=2) if(p%d==0){pr=false;break;} if(!pr) continue;
  ll c=(p-1)/2; vector<ll> L(p,0); for(ll i=1;i<p;i++) L[i]=pw(i,p-2,p);
  vector<ll> B(c,0); // (1-y)^{c-1}
  ll bin=1; for(ll j=0;j<=c-1;j++){ B[j]= (j%2? (p-bin)%p : bin); bin=bin*((c-1-j)%p)%p*pw(j+1,p-2,p)%p; }
  auto coef=[&](ll n){ ll s=0; for(ll j=0;j<=c-1;j++){ ll i=n-j; if(i>=1&&i<p) s=(s+L[i]*B[j])%p; } return s; };
  ll d=(coef(p-1)-coef(c)+p)%p; if(d==0){printf("delta_%lld = 0\n",p);bad++;} else if(p<60) printf("p=%lld delta=%lld\n",p,d);
 }
 printf("zeros: %d\n",bad); }
