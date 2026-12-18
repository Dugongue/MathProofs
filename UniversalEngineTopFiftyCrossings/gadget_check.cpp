// Sanity check: for every nonzero w with |w| <= W, some integer t with |t| < |w|*6
// satisfies w | (2t-1)(3t-1).  (Expected by CRT: t can be taken mod |w|.)
// Also: density of {x in [-N,N] : exists y, (y^2-x)(2y-x)=0} should approach 1/2.
#include <cstdio>
#include <cstdlib>
#include <cmath>
int main(){
  const long long W=200000; long long bad=0;
  for(long long w=1; w<=W; ++w){
    bool ok=false;
    for(long long t=0;t<w && !ok;++t){ __int128 v=(__int128)(2*t-1)*(3*t-1); if(v% w==0) ok=true; }
    if(!ok){ ++bad; if(bad<5) printf("fail w=%lld\n",w);}
  }
  printf("gadget: nonzero w up to %lld, failures=%lld\n",W,bad);
  const long long N=10000000; long long cnt=0;
  for(long long x=-N;x<=N;++x){
    bool hit=(x%2==0);
    if(!hit && x>=0){ long long r=(long long)llround(sqrt((double)x)); for(long long s=r-1;s<=r+1;++s) if(s>=0&&s*s==x) hit=true; }
    if(hit) ++cnt;
  }
  printf("density (y^2-x)(2y-x): %.6f over [-%lld,%lld]\n",(double)cnt/(2*N+1),N,N);
}
