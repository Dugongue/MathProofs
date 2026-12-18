// Sanity check only. Narrow class number h+ of Q(sqrt p) (discriminant D = p or 4p)
// by counting cycles of reduced indefinite binary quadratic forms under the reduction
// operator rho.  Also reports whether -1 is a norm of a unit (a cycle of odd length
// of the principal form signals norm -1) by comparing h+ with the number of
// classes up to GL2 equivalence, computed as cycles modulo (a,b,c)->(-a,b,-c).
// Also prints the mass (1/2) zeta_F(-1) h_F for the primes of interest.
#include <cstdio>
#include <cmath>
#include <set>
#include <map>
#include <tuple>
#include <vector>
#include <cstdlib>
typedef long long ll;
typedef std::tuple<ll,ll,ll> F3;
static ll D;
static ll isqrtl(ll n){ ll r=(ll)std::sqrt((double)n); while(r*r>n) --r; while((r+1)*(r+1)<=n) ++r; return r; }
static ll sD;
// x < sqrt(D) for integer x  <=> x<0 || x*x < D ; D nonsquare
static bool lt_sqrtD(ll x){ return x<0 || x*x< D; }
static bool gt_sqrtD(ll x){ return x>0 && x*x> D; }
static bool reduced(ll a,ll b,ll c){ (void)c; ll A= a<0?-a:a; // |sqrtD - 2|a|| < b < sqrtD
  if(!(b>0 && lt_sqrtD(b))) return false;
  // sqrtD - 2A < b  <=> sqrtD < b+2A ; and 2A - sqrtD < b <=> 2A - b < sqrtD
  return gt_sqrtD(b+2*A) && lt_sqrtD(2*A-b);
}
static F3 rho(ll a,ll b,ll c){ ll C=c<0?-c:c; ll r;
  ll m=2*C; ll base=((-b)%m+m)%m; // r = base mod m
  if(gt_sqrtD(C)){ // choose -C < r <= C
    r=base; if(r> C) r-=m; }
  else { // choose sqrtD - 2C < r < sqrtD : largest r < sqrtD with r = base mod m
    r = sD - ((sD-base)%m+m)%m; if(!lt_sqrtD(r)) r-=m; }
  ll a2=c, b2=r, c2=(r*r-D)/(4*c);
  return F3(a2,b2,c2);
}
static ll sigma1(ll n){ ll s=0; for(ll d=1; d*d<=n; ++d) if(n%d==0){ s+=d; if(d*d!=n) s+=n/d; } return s; }
int main(){
  ll ps[]={2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97};
  for(ll p: ps){
    D = (p%4==1)? p : 4*p; sD=isqrtl(D);
    std::vector<F3> red;
    for(ll b=1; lt_sqrtD(b); ++b){ if(((b*b-D)%4)!=0) continue; ll ac=(b*b-D)/4; // ac<0
      ll n=-ac; for(ll A=1; A<=n; ++A){ if(n%A) continue; for(int s=-1;s<=1;s+=2){ ll a=s*A, c=ac/a; if(reduced(a,b,c)) red.push_back(F3(a,b,c)); } } }
    std::set<F3> seen; int cycles=0; std::vector<int> lens;
    for(auto f: red){ if(seen.count(f)) continue; ++cycles; F3 g=f; int len=0; do{ seen.insert(g); g=rho(std::get<0>(g),std::get<1>(g),std::get<2>(g)); ++len; if(len>100000){printf("loop?\n");break;} } while(g!=f); lens.push_back(len); }
    // h_F: classes up to the action (a,b,c)->(-a,b,-c) composed appropriately; h = h+ if -1 is a unit norm.
    // test norm -1: principal cycle contains (-a,b,-c) partner of its own forms?
    // principal form reduced representative: take cycle containing a form with a=1.
    std::set<F3> princ; for(auto f: red) if(std::get<0>(f)==1){ F3 g=f; do{ princ.insert(g); g=rho(std::get<0>(g),std::get<1>(g),std::get<2>(g)); } while(g!=f); break; }
    bool normm1=false; for(auto f: princ) if(std::get<0>(f)==-1) normm1=true;
    int hplus=cycles; int h = normm1? hplus : hplus/2;
    ll S=0; for(ll b=-sD-1; b<=sD+1; ++b){ if(b*b>=D) continue; if(((b-D)%2+2)%2) continue; S+=sigma1((D-b*b)/4);}
    // mass = (1/2)(S/60) h = S h /120
    printf("p=%lld D=%lld h+=%d h=%d N(eps)=%s zeta(-1)=%lld/60 mass=%lld*%d/120 = %.4f  mass>h+? %s\n",
      p,D,hplus,h,normm1?"-1":"+1",S,S,h,(double)S*h/120.0,(S*h>120LL*hplus)?"yes":"no");
  }
}
