// Enumeration only: numerical values of the constants of Lemma 4 (b),(c),(d) modulo p.
// For primes p = 1 mod 4: constants in S_p(k) mod p^3 when p | k.
// g(x) = ((1-x)^p - 1 + x^p)/p exactly (integers, computed mod p^3), F = (1+x)(1-x^2)^{c-1}
// Delta = H_{2p-1}-H_{p-1}, H = g(x^2)F ; W = g(x)g(x^2)F ; R_m = [y^m] g(y)^2 (1-y)^{c-1}
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
ll MOD; vector<ll> mul(const vector<ll>&a,const vector<ll>&b){vector<ll> r(a.size()+b.size()-1,0); for(size_t i=0;i<a.size();i++) if(a[i]) for(size_t j=0;j<b.size();j++) r[i+j]=(r[i+j]+a[i]*b[j])%MOD; return r;}
ll pw(ll b,ll e,ll m){ll r=1;b%=m;while(e){if(e&1)r=r*b%m;b=b*b%m;e>>=1;}return r;}
int main(int argc,char**argv){ for(ll p: {5LL,13LL,17LL,29LL,37LL,41LL,53LL,61LL,7LL,11LL,19LL,23LL}){ MOD=p*p*p; ll c=(p-1)/2;
  vector<ll> bin(p+1); bin[0]=1; for(int i=1;i<=p;i++){ // C(p,i) exact via ll (p small)
    }
  // exact C(p,i) using long double-free recurrence with __int128
  vector<__int128> B(p+1); B[0]=1; for(int i=1;i<=p;i++) B[i]=B[i-1]*(p-i+1)/i;
  vector<ll> g(p,0); for(int i=1;i<=p-1;i++){ __int128 v=B[i]/p; if(i%2) v=-v; ll w=(ll)(v%MOD); g[i]=(w%MOD+MOD)%MOD; }
  vector<ll> g2(2*p-1,0); for(int i=0;i<p;i++) g2[2*i]=g[i];
  vector<ll> F={1,1}; for(int i=0;i<c-1;i++) F=mul(F,{1,0,MOD-1});
  vector<ll> H=mul(g2,F), W=mul(mul(g,g2),F); vector<ll> Rg=mul(g,g); for(int i=0;i<c-1;i++) Rg=mul(Rg,{1,MOD-1});
  auto at=[&](const vector<ll>&v,ll i){return (i>=0&&i<(ll)v.size())?v[i]:0;};
  ll Delta=(at(H,2*p-1)-at(H,p-1)+MOD)%MOD; ll Wv=at(W,2*p-1); ll r1=(at(Rg,p-1)-at(Rg,c)+MOD)%MOD, r2=(at(Rg,3*c+1)-at(Rg,2*p-1)+MOD)%MOD;
  printf("p=%lld Delta mod p=%lld Delta/p mod p=%lld W mod p=%lld R1 mod p=%lld R2 mod p=%lld\n",p,Delta%p,(Delta/p)%p,Wv%p,r1%p,r2%p); } }
