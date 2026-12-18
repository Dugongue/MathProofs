// Search coprime (x,z), z>=0, with x^4 - 17 z^4 a perfect square s^2.
#include <cstdio>
#include <cmath>
#include <numeric>
typedef __int128 L;
int main(){
  const long long N=20000;
  for(long long z=0;z<=N;z++) for(long long x=-N;x<=N;x++){
    if(std::gcd(x<0?-x:x,z)!=1) continue;
    if(z==0 && x!=1) continue;
    L v=(L)x*x*x*x-(L)17*z*z*z*z; if(v<0) continue;
    long double r=sqrtl((long double)v); L s=(L)r; while(s*s>v) s--; while((s+1)*(s+1)<=v) s++;
    if(s*s==v) printf("x=%lld z=%lld s=%lld\n",x,z,(long long)s);
  }
}
