// Sanity check: random f = a x^2 + b xy + c y^2 + d x + e y + g, coefficients uniform in [-H,H].
// Estimates Pr(exists integral zero with max(|x|,|y|) <= B), split by sign of D = b^2-4ac,
// and the constant c2 = int_0^{2pi} phi(cos t, sin t) dt, phi = density at 0 of u^2A+uvB+v^2C, A,B,C ~ U[-1,1].
#include <cstdio>
const double PI=3.14159265358979323846;
#include <cmath>
#include <random>
#include <cstdlib>
int main(int argc,char**argv){
  long long H=atoll(argv[1]); int B=atoi(argv[2]); long long N=atoll(argv[3]);
  std::mt19937_64 rng(12345);
  std::uniform_int_distribution<long long> U(-H,H);
  long long hit=0,hitDef=0,hitSq=0,hitIrr=0;
  for(long long t=0;t<N;t++){
    long long a=U(rng),b=U(rng),c=U(rng),d=U(rng),e=U(rng),g=U(rng);
    bool found=false;
    for(long long x=-B;x<=B&&!found;x++)for(long long y=-B;y<=B;y++){
      if(a*x*x+b*x*y+c*y*y+d*x+e*y+g==0){found=true;break;}
    }
    if(found){hit++; long long D=b*b-4*a*c;
      if(D<0)hitDef++; else { long long r=llround(sqrt((double)D)); bool sq=false; for(long long s=r-1;s<=r+1;s++) if(s>=0&&s*s==D) sq=true; if(sq)hitSq++; else hitIrr++; } }
  }
  double p=(double)hit/N;
  printf("H=%lld B=%d N=%lld  Pr=%.6g  H*Pr=%.4f  H*Pr/log(B)=%.4f  def=%lld sq=%lld irr=%lld\n",H,B,N,p,H*p,H*p/log((double)B),hitDef,hitSq,hitIrr);
  // c2 by Monte Carlo
  std::uniform_real_distribution<double> R(-1,1); double delta=5e-3, s=0; int M=1000, K=200000;
  for(int i=0;i<M;i++){ double th=2*PI*(i+0.5)/M, u=cos(th), v=sin(th); int cnt=0;
    for(int k=0;k<K;k++){ double T=u*u*R(rng)+u*v*R(rng)+v*v*R(rng); if(fabs(T)<delta)cnt++; }
    s+= (double)cnt/K/(2*delta); }
  printf("c2 ~ %.4f\n", s*2*PI/M);
}
