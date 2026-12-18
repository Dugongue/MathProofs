// Sanity check (enumeration only) for Theorem 2: the positive existential
// definition of multiplication from h(n) = floor(p(n)), deg p >= 2.
// Build: g++ -O2 -std=c++17 check_mult.cpp -o check_mult
#include <cstdio>
#include <cmath>
#include <vector>
#include <set>
typedef long double LD;
typedef long long ll;

struct Poly { std::vector<LD> c; }; // c[i] coefficient of n^i

static LD ev(const Poly& p, LD n){ LD r=0; for(int i=(int)p.c.size()-1;i>=0;--i) r=r*n+p.c[i]; return r; }
static ll h(const Poly& p, ll n){ return (ll)floorl(ev(p,(LD)n)); }
static ll binom(int n,int k){ ll r=1; for(int i=1;i<=k;i++) r=r*(n-k+i)/i; return r; }

// q(n) = (d-2)-th forward difference of h
static ll q(const Poly& p,int d,ll n){ ll s=0; for(int i=0;i<=d-2;i++){ ll sg=((d-2-i)%2)?-1:1; s+=sg*binom(d-2,i)*h(p,n+i);} return s; }
// exact real (d-2)-th difference of p, as quadratic A n^2 + B n + C (computed numerically by sampling)
static LD qr(const Poly& p,int d,LD n){ LD s=0; for(int i=0;i<=d-2;i++){ LD sg=((d-2-i)%2)?-1:1; s+=sg*binom(d-2,i)*ev(p,n+i);} return s; }

static int run(const Poly& p,int d,const char* name){
  LD C=qr(p,d,0), s1=qr(p,d,1), sm=qr(p,d,-1);
  LD A=(s1+sm-2*C)/2, B=(s1-sm)/2;
  LD E=powl(2,d-2);
  std::set<ll> M; for(ll m=-1000;m<=1000;m++) if (fabsl((LD)m+A+B)<6*E) M.insert(m);
  ll N=(ll)floorl(12*E/fabsl(A))+1;
  int R=40; ll CR=1700; long bad=0, tot=0;
  for(ll a=-R;a<=R;a++) for(ll b=-R;b<=R;b++){
    ll D=q(p,d,a+b)-q(p,d,a)-q(p,d,b)+q(p,d,0);
    for(ll c=-CR;c<=CR;c++){
      ll L=q(p,d,c+1)-q(p,d,c);
      bool f1=M.count(D-L)>0;
      bool f2=(((c-a*b)%N)+N)%N==0;
      bool phi=f1&&f2; bool truth=(c==a*b);
      tot++; if(phi!=truth) bad++;
    }
  }
  printf("%s: d=%d A=%.6Lf B=%.6Lf |M|=%zu N=%lld checked=%ld mismatches=%ld\n",name,d,A,B,M.size(),N,tot,bad);
  return bad==0;
}

int main(){
  Poly p1; p1.c={0,0,sqrtl(2)};                       // sqrt2 n^2
  Poly p2; p2.c={0.3L,-1/7.0L,0,sqrtl(3)};            // sqrt3 n^3 - n/7 + 0.3
  Poly p3; p3.c={0,expl(1),-0.5L*acosl(-1)};          // -(pi/2) n^2 + e n
  Poly p4; p4.c={0,0,0,0,cbrtl(2)/10};                // 2^{1/3}/10 n^4
  int ok=1;
  ok&=run(p1,2,"sqrt2*n^2");
  ok&=run(p2,3,"sqrt3*n^3-n/7+0.3");
  ok&=run(p3,2,"-(pi/2)n^2+e*n");
  ok&=run(p4,4,"cbrt2/10*n^4");
  printf(ok?"ALL OK\n":"FAIL\n");
}
