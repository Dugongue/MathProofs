// Sanity check only. For primes p < LIMIT computes zeta_F(-1) for F = Q(sqrt p)
// by the Siegel-Cohen formula  zeta_F(-1) = (1/60) * sum_{|b|<sqrt D, b = D mod 2} sigma_1((D-b^2)/4),
// and the narrow class number criterion of the report:
//   p = 1 mod 4 : need zeta_F(-1) > 2  (h+ = h, fundamental unit of norm -1)
//   p = 3 mod 4 : need zeta_F(-1) > 4  (h+ = 2h)
//   p = 2       : need zeta_F(-1) > 2  (h+ = h = 1)
// Prints the exact value S/60 and whether the mass criterion holds.
#include <cstdio>
#include <cstdlib>
typedef long long ll;
static ll sigma1(ll n){ ll s=0; for(ll d=1; d*d<=n; ++d) if(n%d==0){ s+=d; if(d*d!=n) s+=n/d; } return s; }
static bool isprime(ll n){ if(n<2) return false; for(ll d=2; d*d<=n; ++d) if(n%d==0) return false; return true; }
int main(int argc,char**argv){
  ll LIMIT = argc>1? atoll(argv[1]) : 200;
  // checks: D=5 -> 1/30, D=8 -> 1/12, D=12 -> 1/6
  ll checks[3]={5,8,12};
  for(int i=0;i<3;++i){ ll D=checks[i], S=0; for(ll b=-D; b<=D; ++b){ if(b*b>=D) continue; if(((b-D)%2+2)%2) continue; S+=sigma1((D-b*b)/4);} printf("check D=%lld: zeta(-1) = %lld/60\n",D,S); }
  for(ll p=2;p<LIMIT;++p){ if(!isprime(p)) continue;
    ll D = (p%4==1)? p : 4*p;
    ll S=0; for(ll b=-D; b<=D; ++b){ if(b*b>=D) continue; if(((b-D)%2+2)%2) continue; S+=sigma1((D-b*b)/4);}
    // zeta = S/60
    ll need = (p%4==3)? 240 : 120;   // zeta > 4  <=> S > 240 ; zeta > 2 <=> S > 120
    printf("p=%lld D=%lld zeta(-1)=%lld/60=%.4f  criterion(%s) %s\n",p,D,S,S/60.0,(p%4==3)?"zeta>4":"zeta>2", S>need?"HOLDS":"fails");
  }
  return 0;
}
