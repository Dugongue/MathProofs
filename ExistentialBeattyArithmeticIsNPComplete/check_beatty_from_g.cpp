// Sanity check (enumeration only) for Proposition 3: floor(alpha n) is recovered
// from g(n) = n*floor(alpha n) by f(n+1) = u - eps*n, u = g(n+1)-g(n)-a*n,
// eps = [u >= (a+1)n], for n >= n0.
// Build: g++ -O2 -std=c++17 check_beatty_from_g.cpp -o check_beatty_from_g
#include <cstdio>
#include <cmath>
typedef long double LD; typedef long long ll;
int main(){
  LD als[]={sqrtl(2),(1+sqrtl(5))/2,expl(1),acosl(-1),cbrtl(2)-1,0.5L*sqrtl(3)-0.8L};
  int ok=1;
  for(LD al: als){
    ll a=(ll)floorl(al);
    auto f=[&](ll n){return (ll)floorl(al*n);};
    auto g=[&](ll n){return n*f(n);};
    LD t1=al/(a+1-al), t2=(1-al)/(al-a);
    ll n0=(ll)ceill(fmaxl(fmaxl(t1,t2),0))+1;
    long bad=0;
    for(ll n=n0;n<=2000000;n++){
      ll u=g(n+1)-g(n)-a*n; ll eps=(u>=(a+1)*n)?1:0;
      if(u-eps*n!=f(n+1)) bad++;
    }
    printf("alpha=%.6Lf n0=%lld mismatches=%ld\n",al,n0,bad); ok&=(bad==0);
  }
  printf(ok?"ALL OK\n":"FAIL\n");
}
