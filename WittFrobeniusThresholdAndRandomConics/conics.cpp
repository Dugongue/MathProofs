// Sanity check only: Monte Carlo estimate of the probability that a random
// conic f(x,y) = a00 + a10 x + a01 y + a20 x^2 + a11 xy + a02 y^2,
// coefficients uniform in [-H,H], has an integer zero with max(|x|,|y|) <= B.
// For each x in [-B,B] solve the quadratic in y exactly (integer arithmetic).
// Prints p, p*H/log(H) for several H.  Build: g++ -O2 -std=c++17 conics.cpp
#include <cstdio>
#include <cmath>
#include <random>
#include <cstdint>
typedef long long ll;
typedef __int128 i128;
static bool isqrt_exact(i128 n, i128 &r){
  if(n<0) return false;
  long double s = sqrtl((long double)n);
  i128 t = (i128)s;
  for(i128 c=t-2;c<=t+2;c++) if(c>=0 && c*c==n){ r=c; return true; }
  return false;
}
static bool has_zero(const ll a[6], ll B){
  // a: a00 a10 a01 a20 a11 a02
  for(ll x=-B;x<=B;x++){
    i128 A=a[5], Bc=(i128)a[2]+(i128)a[4]*x, C=(i128)a[0]+(i128)a[1]*x+(i128)a[3]*x*x;
    if(A==0){
      if(Bc==0){ if(C==0) return true; continue; }
      if(C%Bc==0){ i128 y=-C/Bc; if(y>=-B && y<=B) return true; }
      continue;
    }
    i128 D=Bc*Bc-4*A*C, r;
    if(!isqrt_exact(D,r)) continue;
    for(int s=-1;s<=1;s+=2){
      i128 num=-Bc+s*r, den=2*A;
      if(num%den==0){ i128 y=num/den; if(y>=-B && y<=B) return true; }
    }
  }
  return false;
}
int main(){
  std::mt19937_64 rng(12345);
  ll Hs[]={30,100,300,1000,3000,10000};
  for(ll H: Hs){
    std::uniform_int_distribution<ll> U(-H,H);
    ll B=(ll)floor(sqrt((double)H));
    int T=400000; int hit=0;
    for(int t=0;t<T;t++){
      ll a[6]; for(int i=0;i<6;i++) a[i]=U(rng);
      if(has_zero(a,B)) hit++;
    }
    double p=(double)hit/T;
    printf("H=%lld B=%lld p=%.6f  p*H=%.3f  p*H/logH=%.3f\n",H,B,p,p*H,p*H/log((double)H));
    fflush(stdout);
  }
}
