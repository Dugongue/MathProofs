// Enumeration only: smallest rational point of a x^3 + b y^3 + c z^3 = 0 with |x|,|y| <= H.
#include <cstdio>
#include <cmath>
typedef long long ll; typedef __int128 L;
int main(){
  int T[][3]={{3,4,13},{1,2,39},{1,3,26},{1,6,13},{2,5,13},{1,10,13},{3,5,13},{1,4,39},{2,3,31}};
  ll H=3000;
  for(auto&t:T){ ll a=t[0],b=t[1],c=t[2]; bool f=false;
    for(ll x=0;x<=H&&!f;x++)for(ll y=-H;y<=H&&!f;y++){ if(!x&&!y) continue;
      L s=-((L)a*x*x*x+(L)b*y*y*y); if(s%c) continue; s/=c; ll z=llround(cbrt((double)s));
      for(ll w=z-2;w<=z+2;w++) if((L)w*w*w==s){printf("%lld %lld %lld: point (%lld,%lld,%lld)\n",a,b,c,x,y,w);f=true;break;} }
    if(!f) printf("%lld %lld %lld: none up to %lld\n",a,b,c,H); }
}
