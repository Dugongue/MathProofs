// Counts the exceptional set E of Freitas-Kraus (arXiv 2612.28053, eq. (norms)):
// squarefree d>5, d = 5 mod 8, with positive divisors u,v of d (possibly equal),
// w = gcd(u,v), 3 | w, u = v = 3 mod 4, u and v norms from Q(sqrt d),
// 2w a norm from Q(sqrt(-d)).  Norm tests via Hilbert symbols (Hasse norm theorem).
#include <cstdio>
#include <vector>
#include <cstdlib>
typedef long long ll;
static int legendre(ll a, ll p){ a%=p; if(a<0)a+=p; if(a==0) return 0; ll r=1,b=a,e=(p-1)/2;
  while(e){ if(e&1) r=(r*b)%p; b=(b*b)%p; e>>=1; } return r==1?1:-1; }
static int hilbert(ll a, ll b, ll p){ // a,b nonzero integers, p prime (p=2 allowed)
  int al=0, be=0; while(a%p==0){a/=p;al++;} while(b%p==0){b/=p;be++;}
  if(p==2){
    auto eps=[](ll u){ ll m=((u%4)+4)%4; return (m==3)?1:0; };
    auto om=[](ll u){ ll m=((u%8)+8)%8; return (m==3||m==5)?1:0; };
    int e = eps(a)*eps(b) + al*om(b) + be*om(a);
    return (e&1)?-1:1;
  }
  int s=1; if((al*be)&1) if(((p-1)/2)&1) s=-s;
  if(be&1) s*=legendre(a,p);
  if(al&1) s*=legendre(b,p);
  return s;
}
static bool isNorm(ll x, ll D, const std::vector<ll>& primes){ // x norm from Q(sqrt D)?
  if(x<0 && D<0) return false;
  for(ll p: primes) if(hilbert(x,D,p)!=1) return false;
  return true;
}
int main(int argc, char** argv){
  ll X = argc>1 ? atoll(argv[1]) : 2000000;
  std::vector<int> spf(X+1,0);
  for(ll i=2;i<=X;i++) if(!spf[i]) for(ll j=i;j<=X;j+=i) if(!spf[j]) spf[j]=i;
  ll sf=0, c58=0, c58r3=0, cE=0; ll next=1000;
  for(ll d=2; d<=X; d++){
    std::vector<ll> pr; ll m=d; bool ok=true;
    while(m>1){ ll p=spf[m]; int e=0; while(m%p==0){m/=p;e++;} if(e>1){ok=false;break;} pr.push_back(p); }
    if(ok){ sf++;
      if(d>5 && d%8==5){ c58++;
        if(d%3==0){ c58r3++;
          std::vector<ll> pl=pr; bool has2=false; for(ll p:pl) if(p==2) has2=true; if(!has2) pl.push_back(2);
          std::vector<ll> cand; int n=pr.size();
          for(int s=1;s<(1<<n);s++){ ll u=1; for(int i=0;i<n;i++) if(s>>i&1) u*=pr[i];
            if(u%3==0 && u%4==3 && isNorm(u,d,pl)) cand.push_back(u); }
          bool inE=false;
          for(size_t i=0;i<cand.size()&&!inE;i++) for(size_t j=i;j<cand.size()&&!inE;j++){
            ll u=cand[i], v=cand[j], a=u, b=v; while(b){ll t=a%b;a=b;b=t;} ll w=a;
            if(w%3) continue;
            if(isNorm(2*w,-d,pl)) inE=true; }
          if(inE) cE++;
        }
      }
    }
    if(d==next || d==X){ printf("X=%lld  sf=%lld  d=5(8):%lld  and 3|d:%lld  E:%lld  E/sf=%.5f  E/(5mod8,3|d)=%.4f\n",
        d,sf,c58,c58r3,cE,(double)cE/sf, c58r3? (double)cE/c58r3:0.0); next*=10; }
  }
  return 0;
}
