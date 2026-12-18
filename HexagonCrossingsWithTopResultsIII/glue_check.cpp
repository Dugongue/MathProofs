// Sanity checks only (enumeration-only data), g++ -O2 -std=c++17.
// Part A (fields without F_{p^2}): for F = Q(sqrt p), l = least prime factor of 4p-1,
//   s = 1/2 mod l: checks s^2 = p, x^2 - x + p = (x-s)^2 mod l, s != -s,
//   and the Eichler mass  (1/2) zeta_F(-1) h_F (l+1)^2  >  h+(F).
//   zeta_F(-1) by Siegel's formula (1/60) sum sigma_1((D-b^2)/4); h, h+ by cycles of reduced forms.
// Part B (fields containing F_{p^2}), p >= 3: l = largest prime < 4p; checks l > 2p, l >= 11,
//   t = l - 2p ordinary for q = p^2 (|t| <= 2p, p !| t), x^2 - t x + p^2 = (x+p)^2 mod l.
// Part C: explicit unit groups of maximal orders of B_{p,oo} (p = 2, 3, 7), explicit splittings
//   mod l, and the exact number of free-free gluing classes, minimised over all lines.
#include <cstdio>
#include <cmath>
#include <set>
#include <tuple>
#include <vector>
#include <array>
#include <algorithm>
typedef long long ll;
typedef std::tuple<ll,ll,ll> F3;
static ll D, sD;
static ll isqrtl(ll n){ ll r=(ll)std::sqrt((double)n); while(r*r>n) --r; while((r+1)*(r+1)<=n) ++r; return r; }
static bool lt_sqrtD(ll x){ return x<0 || x*x< D; }
static bool gt_sqrtD(ll x){ return x>0 && x*x> D; }
static bool reduced(ll a,ll b){ ll A= a<0?-a:a; if(!(b>0 && lt_sqrtD(b))) return false; return gt_sqrtD(b+2*A) && lt_sqrtD(2*A-b); }
static F3 rho(ll a,ll b,ll c){ (void)a; ll C=c<0?-c:c; ll r; ll m=2*C; ll base=((-b)%m+m)%m;
  if(gt_sqrtD(C)){ r=base; if(r> C) r-=m; } else { r = sD - ((sD-base)%m+m)%m; if(!lt_sqrtD(r)) r-=m; }
  return F3(c,r,(r*r-D)/(4*c)); }
static ll sigma1(ll n){ ll s=0; for(ll d=1; d*d<=n; ++d) if(n%d==0){ s+=d; if(d*d!=n) s+=n/d; } return s; }
static bool isprime(ll n){ if(n<2) return false; for(ll d=2; d*d<=n; ++d) if(n%d==0) return false; return true; }
static ll md(ll a,ll m){ a%=m; return a<0?a+m:a; }
static ll pw(ll a,ll e,ll m){ ll r=1; a=md(a,m); while(e){ if(e&1) r=r*a%m; a=a*a%m; e>>=1;} return r; }
static ll inv(ll a,ll m){ return pw(a,m-2,m); }

static void classnumbers(ll p, int &hplus, int &h, ll &S){
  D = (p%4==1)? p : 4*p; sD=isqrtl(D);
  std::vector<F3> red;
  for(ll b=1; lt_sqrtD(b); ++b){ if(((b*b-D)%4)!=0) continue; ll ac=(b*b-D)/4; ll n=-ac;
    for(ll A=1; A<=n; ++A){ if(n%A) continue; for(int s=-1;s<=1;s+=2){ ll a=s*A, c=ac/a; if(reduced(a,b)) red.push_back(F3(a,b,c)); } } }
  std::set<F3> seen; int cycles=0;
  for(auto f: red){ if(seen.count(f)) continue; ++cycles; F3 g=f; do{ seen.insert(g); g=rho(std::get<0>(g),std::get<1>(g),std::get<2>(g)); } while(g!=f); }
  std::set<F3> princ; for(auto f: red) if(std::get<0>(f)==1){ F3 g=f; do{ princ.insert(g); g=rho(std::get<0>(g),std::get<1>(g),std::get<2>(g)); } while(g!=f); break; }
  bool normm1=false; for(auto f: princ) if(std::get<0>(f)==-1) normm1=true;
  hplus=cycles; h = normm1? hplus : hplus/2;
  S=0; for(ll b=-sD-1; b<=sD+1; ++b){ if(b*b>=D) continue; if(((b-D)%2+2)%2) continue; S+=sigma1((D-b*b)/4);} }

// ---- quaternion units, split mod l ----
typedef std::array<ll,4> M2; // a b ; c d
static M2 mul(const M2&x,const M2&y,ll l){ return {md(x[0]*y[0]+x[1]*y[2],l),md(x[0]*y[1]+x[1]*y[3],l),md(x[2]*y[0]+x[3]*y[2],l),md(x[2]*y[1]+x[3]*y[3],l)}; }
struct Split{ ll l; M2 I,J,K; };
static Split split(ll a,ll b,ll l){ Split s; s.l=l; s.I={0,1,md(a,l),0}; // I^2 = a
  for(ll x=0;x<l;++x)for(ll y=0;y<l;++y)for(ll z=0;z<l;++z)for(ll w=0;w<l;++w){ M2 J={x,y,z,w};
    M2 J2=mul(J,J,l); if(!(J2[0]==md(b,l)&&J2[1]==0&&J2[2]==0&&J2[3]==md(b,l))) continue;
    M2 A=mul(s.I,J,l), B=mul(J,s.I,l); bool ok=true; for(int i=0;i<4;++i) if(md(A[i]+B[i],l)) ok=false;
    if(ok){ s.J=J; s.K=A; return s; } }
  printf("no splitting!\n"); return s; }
// element (x0 + x1 i + x2 j + x3 k)/2 with integer x
static M2 image(const std::array<ll,4>&e,const Split&s){ ll l=s.l, h=inv(2,l); M2 r;
  for(int t=0;t<4;++t) r[t]= md( md(e[0],l)*((t==0||t==3)?1:0) + e[1]*s.I[t] + e[2]*s.J[t] + e[3]*s.K[t], l)*h%l; return r; }
// lines of F_l^2: v=(1,y) or (0,1); returns eigenvalue or -1
static ll eig(const M2&m,ll y,bool inf,ll l){ ll v0=inf?0:1, v1=inf?1:y; ll w0=md(m[0]*v0+m[1]*v1,l), w1=md(m[2]*v0+m[3]*v1,l);
  if(md(w0*v1-w1*v0,l)) return -1; return v0? w0*inv(v0,l)%l : w1*inv(v1,l)%l; }
static std::vector<std::array<ll,4>> units(ll a,ll b,const std::vector<std::array<ll,4>>&basis2){
  // enumerate x = sum c_i basis_i (basis in doubled coords), |c_i|<=3, nrd = 1
  std::set<std::array<ll,4>> U;
  for(ll c0=-3;c0<=3;++c0)for(ll c1=-3;c1<=3;++c1)for(ll c2=-3;c2<=3;++c2)for(ll c3=-3;c3<=3;++c3){
    std::array<ll,4> e{0,0,0,0}; ll c[4]={c0,c1,c2,c3};
    for(int i=0;i<4;++i) for(int t=0;t<4;++t) e[t]+=c[i]*basis2[i][t];
    // nrd of (e/2) = (e0^2 - a e1^2 - b e2^2 + a b e3^2)/4
    ll n = e[0]*e[0] - a*e[1]*e[1] - b*e[2]*e[2] + a*b*e[3]*e[3];
    if(n==4) U.insert(e); }
  return std::vector<std::array<ll,4>>(U.begin(),U.end()); }
static int subgroup_size(std::vector<std::pair<ll,ll>> gens, ll l1, ll l2){ // in F_l1^* x F_l2^*
  std::set<std::pair<ll,ll>> G; G.insert({1,1}); bool grew=true;
  while(grew){ grew=false; std::vector<std::pair<ll,ll>> cur(G.begin(),G.end());
    for(auto g: cur) for(auto x: gens){ std::pair<ll,ll> y{g.first*x.first%l1, g.second*x.second%l2}; if(!G.count(y)){ G.insert(y); grew=true; } } }
  return (int)G.size(); }

int main(){
  // Part A
  printf("== Part A: fields without F_{p^2}; traces +1 and -1, level l O_F ==\n");
  int failA=0, cntA=0;
  for(ll p=2;p<1500;++p){ if(!isprime(p)) continue; ++cntA;
    ll n=4*p-1, l=0; for(ll d=3; d<=n; d+=2) if(n%d==0){ l=d; break; }
    ll s=inv(2,l); bool sq = md(s*s-p,l)==0, dbl = md(s*s-s+p,l)==0 && md(2*s-1,l)==0, dist = md(2*s,l)!=0;
    int hp,h; ll S; classnumbers(p,hp,h,S);
    // mass = S/60 * 1/2 * h * (l+1)^2 ; compare with hp
    bool ok = sq && dbl && dist && l!=p && (S*h*(l+1)*(l+1) > 120LL*hp);
    if(!ok) ++failA;
    if(p<=61 || !ok) printf("p=%lld l=%lld s=%lld  zeta(-1)=%lld/60 h=%d h+=%d  mass=%lld*%d*%lld/120=%.3f  %s\n",
      p,l,s,S,h,hp,S,h,(l+1)*(l+1),(double)S*h*(l+1)*(l+1)/120.0, ok?"OK":"FAIL");
  }
  printf("Part A: %d primes < 1500, failures %d\n", cntA, failA);
  // Part B
  printf("== Part B: fields containing F_{p^2}, p>=3 ==\n");
  int failB=0, cntB=0;
  for(ll p=3;p<1500;++p){ if(!isprime(p)) continue; ++cntB;
    ll l=0; for(ll x=4*p-1; x>2*p; --x) if(isprime(x)){ l=x; break; }
    ll t=l-2*p; bool ok = l>2*p && l>=11 && std::llabs(t)<=2*p && t%p!=0 && md(t+2*p,l)==0 && md(p*p - p*p,l)==0;
    // (x+p)^2 = x^2 + 2p x + p^2 ; need -t = 2p mod l
    if(!ok) ++failB;
    if(p<=31 || !ok) printf("p=%lld l=%lld t=%lld index>= %lld  %s\n",p,l,t,(l-1)/6, ok?"OK":"FAIL");
  }
  printf("Part B: %d primes, failures %d\n",cntB,failB);
  // Part C
  printf("== Part C: explicit unit groups ==\n");
  { // p=2: Hurwitz order of (-1,-1); basis (doubled) 1, i, j, (1+i+j+k)/2
    std::vector<std::array<ll,4>> bas={{2,0,0,0},{0,2,0,0},{0,0,2,0},{1,1,1,1}};
    auto U=units(-1,-1,bas); printf("p=2: |O^x| = %zu\n",U.size());
    Split s5=split(-1,-1,5), s7=split(-1,-1,7);
    // Frobenius check: t1=1, t2=3 over F_4: x^2 - t x + 4 = (x+2)^2 mod 5, 7
    printf("  x^2-x+4 mod5 == (x+2)^2: %s ; x^2-3x+4 mod7 == (x+2)^2: %s\n", (md(-1-4,5)==0&&md(4-4,5)==0)?"yes":"no", (md(-3-4,7)==0)?"yes":"no");
    int best=1000, worst=0;
    for(int a=0;a<=5;++a) for(int b=0;b<=7;++b){
      std::vector<std::pair<ll,ll>> gens={{4,1},{1,6}}; // psi(R1^x) x psi(R2^x) = {+-1} x {+-1}
      for(auto&u:U){ ll e5=eig(image(u,s5),a,a==5,5), e7=eig(image(u,s7),b,b==7,7); if(e5>=0&&e7>=0) gens.push_back({e5,e7}); }
      int g=subgroup_size(gens,5,7); int cls=24/g; best=std::min(best,cls); worst=std::max(worst,cls); }
    printf("  free-free gluing classes over all line pairs: min %d max %d\n",best,worst);
  }
  { // p=2 over F_16: E with pi = 4, C with t = -5: x^2 + 5x + 16 = (x-4)^2 mod 13 ; single line
    std::vector<std::array<ll,4>> bas={{2,0,0,0},{0,2,0,0},{0,0,2,0},{1,1,1,1}};
    auto U=units(-1,-1,bas); ll l=13; Split s=split(-1,-1,l); int best=1000;
    for(int a=0;a<=l;++a){ std::vector<std::pair<ll,ll>> gens={{l-1,1}};
      for(auto&u:U){ ll e=eig(image(u,s),a,a==l,l); if(e>=0) gens.push_back({e,1}); }
      int g=subgroup_size(gens,l,2); best=std::min(best,(int)((l-1)/g)); }
    printf("p=2 over F_16, l=13 (t=-5): x^2+5x+16 == (x-4)^2 mod 13: %s ; min gluing classes %d\n",(md(5+8,13)==0&&md(16-16,13)==0)?"yes":"no",best);
  }
  { // p=3: (-1,-3), basis 1, i, (1+j)/2, (i+k)/2
    std::vector<std::array<ll,4>> bas={{2,0,0,0},{0,2,0,0},{1,0,1,0},{0,1,0,1}};
    auto U=units(-1,-3,bas); printf("p=3: |O^x| = %zu\n",U.size());
    ll l=11; Split s=split(-1,-3,l); int best=1000;
    for(int a=0;a<=l;++a){ std::vector<std::pair<ll,ll>> gens={{l-1,1}};
      for(auto&u:U){ ll e=eig(image(u,s),a,a==l,l); if(e>=0) gens.push_back({e,1}); }
      int g=subgroup_size(gens,l,2); best=std::min(best,(int)((l-1)/g)); }
    printf("  l=11 (t=5): x^2-5x+9 == (x+3)^2 mod 11: %s ; min gluing classes %d\n",(md(-5-6,11)==0&&md(9-9,11)==0)?"yes":"no",best);
  }
  { // p=7: (-1,-7), basis 1, i, (1+j)/2, (i+k)/2
    std::vector<std::array<ll,4>> bas={{2,0,0,0},{0,2,0,0},{1,0,1,0},{0,1,0,1}};
    auto U=units(-1,-7,bas); printf("p=7: |O^x| = %zu\n",U.size());
    ll l=23; Split s=split(-1,-7,l); int best=1000;
    for(int a=0;a<=l;++a){ std::vector<std::pair<ll,ll>> gens={{l-1,1}};
      for(auto&u:U){ ll e=eig(image(u,s),a,a==l,l); if(e>=0) gens.push_back({e,1}); }
      int g=subgroup_size(gens,l,2); best=std::min(best,(int)((l-1)/g)); }
    printf("  l=23 (t=9): min gluing classes %d\n",best);
  }
  return 0;
}
