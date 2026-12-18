// Enumeration-only: check min over triangles (s=1) of D_A^2 - 1, A opposite longest side,
// D_A^2 = a^2 + k^2 bc cosA + 2 k sigma K, k = (3sqrt3 - sqrt7)/4.
#include <cstdio>
#include <cmath>
int main(){
  double k=(3*std::sqrt(3.0)-std::sqrt(7.0))/4, sg=std::sqrt(4-k*k);
  double g0=2*std::acos(k/2);
  double worst=1e9,wa=0,wb=0; int N=4000; double worstAll=1e9;
  for(int i=0;i<=N;i++)for(int j=0;j<=N;j++){
    double a=1.0*i/N, b=1.0*j/N, c=2-a-b; if(c<0||a>1||b>1||c>1) continue;
    if(a<b||a<c) continue; // a longest
    if(b+c<=a+1e-12) continue;
    double cosA=(b*b+c*c-a*a)/(2*b*c); double A=std::acos(std::fmax(-1.0,std::fmin(1.0,cosA)));
    double K=std::sqrt(std::fmax(0.0,1*(1-a)*(1-b)*(1-c)));
    double D2=a*a+k*k*b*c*cosA+2*k*sg*K;
    if(A<g0){ if(D2-1<worst){worst=D2-1;wa=a;wb=b;} }
    if(D2-1<worstAll) worstAll=D2-1;
  }
  printf("kappa=%.6f gamma0=%.4f deg; min D2-1 over angle<gamma0: %.3e at a=%.4f b=%.4f; over all: %.3e\n",k,g0*180/3.14159265358979,worst,wa,wb,worstAll);
}
