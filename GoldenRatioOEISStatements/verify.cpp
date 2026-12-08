// Integer-exact checks of four golden-ratio OEIS statements (see Proofs.md).
// Build: g++ -O3 -std=c++17 -o verify verify.cpp && ./verify
// floor(k*phi) is computed exactly as floor((k + isqrt(5k^2))/2), valid because sqrt(5)k is irrational for k >= 1.
#include <cstdio>
#include <cmath>
#include <vector>
typedef long long ll; typedef __int128 L;
static L isqrt(L v){ if(v<=0) return 0; L r=(L)sqrtl((long double)v); while(r*r>v) r--; while((r+1)*(r+1)<=v) r++; return r; }
static L fphi(L k){ if(k<=0) return 0; return (k+isqrt(5*k*k))/2; }             // floor(k*phi), k>=0
static L cphi(L k){ if(k<=0) return 0; return fphi(k)+1; }                        // ceil(k*phi), k>=1
static L fdivphi(L n){ return fphi(n)-n; }                                         // floor(n/phi) = floor(n*phi)-n
static L cdivphi(L n){ if(n<=0) return 0; return fdivphi(n)+1; }                   // ceil(n/phi), n>=1
int main(){
  // (1) A001519, Cloitre: solutions x>1 of x^2 = ceiling(x*phi*floor(x/phi)) are the odd-indexed Fibonacci numbers.
  const ll X=3000000; std::vector<ll> sol;
  for(ll x=1;x<=X;x++){ L m=fdivphi(x); L A=(L)x*m; L c=(A==0)?0:((A+isqrt(5*A*A))/2+1); /* ceil(A*phi) */ if(c==(L)x*x) sol.push_back(x); }
  printf("(1) solutions x<=%lld:",X); for(ll s:sol) printf(" %lld",s); printf("\n");
  // (2) A293688 = partial sums of A002251, equals (n+1)*A005206(n), A005206(n)=floor((n+1)/phi)
  const ll N=2000000; std::vector<ll> a(N+1,0); for(ll n=0;n<=N;n++) a[n]=n;
  for(ll k=1;;k++){ L l=fphi(k), u=l+k; if(u>N) break; a[(ll)l]=(ll)u; a[(ll)u]=(ll)l; }
  // positions l<=N whose partner u>N are left unswapped; restrict the check to n < first such l
  ll lim=N; for(ll k=1;;k++){ L l=fphi(k); if(l>N) break; if(l+k>N){ lim=(ll)l-1; break; } }
  ll S=0,bad2=0; for(ll n=0;n<=lim;n++){ S+=a[n]; if((L)S!=(L)(n+1)*fdivphi(n+1)) bad2++; }
  printf("(2) sum_{k<=n} A002251(k) = (n+1)*floor((n+1)/phi), n<=%lld: failures %lld\n",lim,bad2);
  // (3) A019446(n)=ceil(n/phi): indices of records equal A026351(k)=floor(k*phi)+1
  ll rec=0,bad3=0,cnt3=0; L best=-1; for(ll n=1;n<=N;n++){ L v=cdivphi(n); if(v>best){ best=v; L want=fphi(rec)+1; if((L)n!=want) bad3++; rec++; cnt3++; } }
  printf("(3) records of ceil(n/phi), first %lld: failures %lld\n",cnt3,bad3);
  // (4) A060144(n)=floor(n/phi^2): run of value k has length 1+floor((k+1)phi)-floor(k phi) for k>=1, and 3 for k=0
  // exact: floor(n/phi^2) = floor(n(3-sqrt5)/2) = floor((3n - isqrt(5n^2) - 1)/2) for n>=1, and 0 for n=0
  ll bad4=0,cnt4=0; ll n=0; for(ll k=0;k<200000;k++){ ll len=0; while(true){
        L q = (n==0) ? 0 : (3*(L)n - isqrt(5*(L)n*n) - 1)/2;
        if(q!=k) break; len++; n++; }
      ll want=(k==0)?3:(ll)(1+fphi(k+1)-fphi(k)); if(len!=want) bad4++; cnt4++; }
  printf("(4) run lengths of floor(n/phi^2), first %lld runs: failures %lld\n",cnt4,bad4);
}
