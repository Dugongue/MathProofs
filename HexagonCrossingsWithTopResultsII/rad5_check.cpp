// Sanity checks (enumeration only).
// 1. Identities used in Theorem A hold exactly for 1 <= y <= 10^6.
// 2. For 1 <= y <= N: P(y) = rad(y(y+1)(y+2)(y+3)(y+4)). Report min P(y)/y, every y with P(y) <= y,
//    and min of P^6/y^7 (Theorem A says P^6 > y^7/864 under c < rad(abc)^3).
// 3. Same for the pattern {0,2,3,4,6} (Theorem C): min P/y and y with P <= y.
// 4. For the window {0,1,2,3} (k = 4): smallest values of P/y (no theorem; shows how close it gets).
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cmath>
#include <cstdint>
typedef long long ll; typedef __int128 i128;
int main(int argc,char**argv){
  ll N = argc>1? atoll(argv[1]) : 20000000;
  ll M = N+8;
  std::vector<uint32_t> spf(M+1,0);
  for(ll i=2;i<=M;i++) if(!spf[i]) for(ll j=i;j<=M;j+=i) if(!spf[j]) spf[j]=i;
  std::vector<uint32_t> rad(M+1,1);
  for(ll n=2;n<=M;n++){ ll p=spf[n], m=n/p; rad[n] = (m%p==0)? rad[m] : rad[m]*p; }
  // 1. identities
  for(ll y=1;y<=1000000;y++){
    i128 Y=y;
    if (Y*(Y+2)+1 != (Y+1)*(Y+1)) { printf("id1 fails %lld\n",y); return 1; }
    if ((Y+2)*(Y+4)+1 != (Y+3)*(Y+3)) { printf("id2 fails %lld\n",y); return 1; }
    if (Y*(Y+3)*(Y+3)+4 != (Y+1)*(Y+1)*(Y+4)) { printf("id3 fails %lld\n",y); return 1; }
  }
  printf("identities of Theorem A verified for y <= 10^6\n");
  auto radprod = [&](ll y, const int* off, int k)->long double{
    // rad of product = product of distinct primes; compute by factoring each
    std::vector<ll> ps;
    for(int t=0;t<k;t++){ ll n=y+off[t]; while(n>1){ ll p=spf[n]; bool have=false; for(ll q:ps) if(q==p){have=true;break;} if(!have) ps.push_back(p); while(n%p==0) n/=p; } }
    long double P=1; for(ll q:ps) P*=q; return P;
  };
  int w5[5]={0,1,2,3,4}, p5[5]={0,2,3,4,6}, w4[4]={0,1,2,3};
  long double minr5=1e30, minA=1e30, minr56=1e30, minr4=1e30; ll at5=0, atA=0, at56=0, at4=0; ll bad5=0,bad56=0; long double mine5=1e9,mine4=1e9; ll ate5=0,ate4=0;
  for(ll y=1;y<=N;y++){
    long double P=radprod(y,w5,5), r=P/y;
    if(r<minr5){minr5=r;at5=y;}
    if(P<=y) bad5++;
    long double A=powl(P/y,6)*864.0L/y; // P^6*864/y^7
    if(A<minA){minA=A;atA=y;}
    long double Q=radprod(y,p5,5), r2=Q/y; if(r2<minr56){minr56=r2;at56=y;} if(Q<=y) bad56++;
    long double R4=radprod(y,w4,4), r4=R4/y; if(r4<minr4){minr4=r4;at4=y;}
    if(y>=1000){ long double e5=logl(P)/logl((long double)y), e4=logl(R4)/logl((long double)y); if(e5<mine5){mine5=e5;ate5=y;} if(e4<mine4){mine4=e4;ate4=y;} }
  }
  printf("window {0..4}: min P/y = %.4Lf at y=%lld; #y with P<=y: %lld\n",minr5,at5,bad5);
  printf("window {0..4}: min 864*P^6/y^7 = %.4Lf at y=%lld (Theorem A needs > 1)\n",minA,atA);
  printf("pattern {0,2,3,4,6}: min P/y = %.4Lf at y=%lld; #y with P<=y: %lld\n",minr56,at56,bad56);
  printf("window {0..3}: min P/y = %.6Lf at y=%lld\n",minr4,at4);
  printf("y>=1000: min log P/log y: window5 %.4Lf at %lld; window4 %.4Lf at %lld\n",mine5,ate5,mine4,ate4);
}
