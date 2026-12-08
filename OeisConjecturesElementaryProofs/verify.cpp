// Exact checks accompanying the written proofs (integer arithmetic only).
// Build: g++ -O2 -std=c++17 verify.cpp -o verify
// (1) A394407: for every m < 10^7, no prime p > m has phi(m)/tau(m) = phi(p)/tau(p) = (p-1)/2, except m = 1, p = 3.
// (2) A394678: for 1 <= n <= 3000, (n! - 1) mod n^2 equals n^2-n-1 (n prime), 7 (n = 4), n^2-1 (n composite > 4), 0 (n = 1).
// (3) A397683: f(m) = 0 for every m = 3^k, 7^k <= 10^6 (k >= 1), by full count.
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef unsigned __int128 u128;
bool isprime(ll n){ if(n<2) return false; for(ll d=2;d*d<=n;d++) if(n%d==0) return false; return true; }
ll pw(ll a, ll e, ll m){ ll r=1%m; a%=m; while(e){ if(e&1) r=(ll)((u128)r*a%m); a=(ll)((u128)a*a%m); e>>=1; } return r; }
ll ordmod(ll x, ll m){ // m = b^k with b in {3,7}; phi(m) = (b-1) b^(k-1); x a unit
  ll ph=m/ (m%3==0?3:7) * (m%3==0?2:6); ll o=ph; for(ll q: {2LL,3LL,7LL}) while(o%q==0 && pw(x,o/q,m)==1) o/=q; return o; }
int main(){
  // (1)
  const ll P=10000000; vector<int> phi(P), tau(P,0);
  for(ll i=0;i<P;i++) phi[i]=i;
  for(ll i=2;i<P;i++) if(phi[i]==i) for(ll j=i;j<P;j+=i) phi[j]-=phi[j]/i;
  for(ll i=1;i<P;i++) for(ll j=i;j<P;j+=i) tau[j]++;
  ll viol=0;
  for(ll m=1;m<P;m++){ ll num=2LL*phi[m]; if(num%tau[m]) continue; ll p=num/tau[m]+1; if(p>m && isprime(p)){ if(!(m==1&&p==3)){ viol++; printf("violation m=%lld p=%lld\n",m,p);} } }
  printf("(1) A394407: m < %lld checked, violations other than (m,p)=(1,3): %lld\n",P,viol);
  // (2)
  ll bad=0;
  for(ll n=1;n<=3000;n++){ ll M=n*n; ll f=1%M; for(ll i=1;i<=n;i++) f=(ll)((u128)f*i%M); ll a=((f-1)%M+M)%M;
    ll expect; if(n==1) expect=0; else if(isprime(n)) expect=M-n-1; else if(n==4) expect=7; else expect=M-1;
    if(a!=expect){bad++; printf("mismatch n=%lld a=%lld\n",n,a);} }
  printf("(2) A394678: n <= 3000, mismatches with the closed form: %lld\n",bad);
  // (3)
  for(ll b: {3LL,7LL}){ for(ll m=b;m<=1000000;m*=b){ ll f=0; for(ll x=1;x<m;x++){ if(std::gcd(x,m)!=1||std::gcd(x+1,m)!=1) continue; if(ordmod(x,m)==ordmod(x+1,m)) f++; } printf("(3) f(%lld) = %lld\n",m,f); } }
}
