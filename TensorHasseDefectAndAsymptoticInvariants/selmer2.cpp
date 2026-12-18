// Enumeration only. Diagonal cubics a x^3+b y^3+c z^3, pairwise coprime cube-free, abc<=2000.
// Local solubility (rigorous sufficient+necessary test for p != 3 dividing abc; Hensel-at-27 sufficient test at 3),
// circulant cube condition PQ(P+Q) = -abc R^3 (|P|,|Q|<=400), and no point with |x|,|y|<=H.
#include <cstdio>
#include <cmath>
#include <numeric>
typedef long long ll; typedef __int128 L;
bool cf(ll n){for(ll p=2;p*p*p<=n;p++) if(n%(p*p*p)==0) return false; return true;}
bool iscube(ll r,ll p){ r%=p; if(r<0) r+=p; for(ll t=0;t<p;t++) if(t*t%p*t%p==r) return true; return false;}
ll inv(ll a,ll p){a%=p;if(a<0)a+=p; for(ll t=1;t<p;t++) if(a*t%p==1) return t; return 0;}
bool locp(ll a,ll b,ll c,ll p){ // p != 3, p divides exactly one coefficient (say c)
  ll A[3]={a,b,c}; for(int i=0;i<3;i++) if(A[i]%p==0){ ll u=A[(i+1)%3],v=A[(i+2)%3]; return iscube((-v%p+p)%p*inv(u,p)%p,p);} return true;}
bool loc3(ll a,ll b,ll c){ ll m=27; for(ll x=0;x<m;x++)for(ll y=0;y<m;y++)for(ll z=0;z<m;z++){
  if((a*x*x*x+b*y*y*y+c*z*z*z)%m) continue; if((a*x)%3||(b*y)%3||(c*z)%3) return true;} return false;}
int main(){ int H=1500;
 for(ll a=1;a<=2000;a++)for(ll b=a;a*b<=2000;b++)for(ll c=b;a*b*c<=2000;c++){
  if(std::gcd(a,b)!=1||std::gcd(a,c)!=1||std::gcd(b,c)!=1||!cf(a)||!cf(b)||!cf(c)) continue; ll d=a*b*c;
  bool ok=loc3(a,b,c); for(ll p=2;p<=d&&ok;p++){ if(d%p||p==3) continue; bool pr=true; for(ll q=2;q*q<=p;q++) if(p%q==0) pr=false; if(pr&&!locp(a,b,c,p)) ok=false;}
  if(!ok) continue;
  bool jac=false; ll PP=0,QQ=0,RR=0;
  for(ll P=-400;P<=400&&!jac;P++)for(ll Q=-400;Q<=400&&!jac;Q++){ if(!P||!Q||P+Q==0) continue; L v=(L)P*Q*(P+Q); if(v%d) continue; v/=-d; ll r=llround(cbrt((double)v)); for(ll t=r-1;t<=r+1;t++) if(t&&(L)t*t*t==v){jac=true;PP=P;QQ=Q;RR=t;}}
  if(!jac) continue;
  bool f=false; for(ll x=0;x<=H&&!f;x++)for(ll y=-H;y<=H&&!f;y++){ if(!x&&!y) continue; L s=-((L)a*x*x*x+(L)b*y*y*y); if(s%c) continue; s/=c; ll z=llround(cbrt((double)s)); for(ll w=z-2;w<=z+2;w++) if((L)w*w*w==s) f=true;}
  if(!f) printf("%lld %lld %lld d=%lld P=%lld Q=%lld R=%lld\n",a,b,c,d,PP,QQ,RR);
 }}
