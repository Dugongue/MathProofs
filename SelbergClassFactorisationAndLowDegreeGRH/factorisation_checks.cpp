// Sanity checks for REPORT.md (enumeration only, not proofs).
// (1) Gu's exponent conditions for the weight parameter a in (0, 1/1000].
// (2) Gaussian Mellin formula: int_0^inf x^{-rho} exp(-pi y x^{2/d}/L^2) dx
//       = (d/2) Gamma(d(1-rho)/2) (L^2/(pi y))^{d(1-rho)/2}, complex rho.
// (3) Polar part P(s) = (2/d)[k/(s-s0) - conj(k)/(s-s0')] satisfies conj P(1-conj s) = P(s).
#define _USE_MATH_DEFINES
#include <cstdio>
#include <complex>
#include <cmath>
using namespace std;
typedef complex<double> C;

C cgamma(C z){ // Lanczos, Re z > 0.5 enough here
  static const double g=7, p[9]={0.99999999999980993,676.5203681218851,-1259.1392167224028,
   771.32342877765313,-176.61502916214059,12.507343278686905,-0.13857109526572012,
   9.9843695780195716e-6,1.5056327351493116e-7};
  if(real(z)<0.5) return M_PI/(sin(M_PI*z)*cgamma(1.0-z));
  z-=1.0; C x=p[0]; for(int i=1;i<9;i++) x+=p[i]/(z+double(i));
  C t=z+g+0.5; return sqrt(2*M_PI)*pow(t,z+0.5)*exp(-t)*x;
}

int main(){
  // (1)
  double rho=17.0/40, al=0.501, eps0=0.001, gam=1.0/40, qs=149.0/50;
  int bad=0;
  for(int k=1;k<=1000;k++){
    double a=k*1e-6; // a in (0, 0.001]
    double e1=a+qs*rho-rho*(al-a), e2=1-a+rho*(gam/2-a-eps0), e3=a+rho*(qs*(1-gam)+a-al);
    double e4=al+rho-1+(1-al-a)/20; // exponent in Prop. recover, must be < 0
    if(!(e1>1+a && e2>1+a && e3>1+a && e4<0)) bad++;
    if(k==1||k==1000) printf("a=%.6f  e1=%.6f e2=%.6f e3=%.6f (need >%.6f)  e4=%.6f (need <0)\n",a,e1,e2,e3,1+a,e4);
  }
  printf("(1) violations over grid: %d\n",bad);
  // (2)
  double maxrel=0;
  int ds[3]={7,8,11}; double Ls[2]={2,3}, ys[3]={0.3,1,2.5};
  C rhos[3]={C(0.5,0.8),C(0.7,-1.1),C(0.6,0.3)}; // small Im: large Im is ill-conditioned (Gamma decays like exp(-pi|Im|/2))
  for(int id=0;id<3;id++)for(int il=0;il<2;il++)for(int iy=0;iy<3;iy++)for(int ir=0;ir<3;ir++){
    int d=ds[id]; double L=Ls[il], y=ys[iy]; C r=rhos[ir];
    // substitute x=e^u, integrate over u in [-60, 60]
    C sum=0; int N=2000000; double lo=-60, hi=60, h=(hi-lo)/N;
    for(int i=0;i<=N;i++){ double u=lo+i*h; double w=(i==0||i==N)?0.5:1.0;
      double x=exp(u); double g=exp(-M_PI*y*exp(2*u/d)/(L*L));
      if(g<1e-300) continue;
      sum+=w*exp((1.0-r)*u)*g; }
    sum*=h;
    C exact=(d/2.0)*cgamma(double(d)*(1.0-r)/2.0)*pow(C(L*L/(M_PI*y)),double(d)*(1.0-r)/2.0);
    double rel=abs(sum-exact)/abs(exact); if(rel>maxrel) maxrel=rel;
  }
  printf("(2) max relative error of Gaussian Mellin formula: %.3e\n",maxrel);
  // (3)
  double maxerr=0; int d=7;
  C s0s[2]={C(0.5,6.0209),C(0.3,9.0)};
  for(int j=0;j<2;j++){ C s0=s0s[j], s0p=1.0-conj(s0); C k(0.37,-1.2);
    for(int t=0;t<50;t++){ C s(0.1+0.03*t, -5+0.4*t);
      auto P=[&](C z){ return (2.0/d)*(k/(z-s0)-conj(k)/(z-s0p)); };
      double e=abs(conj(P(1.0-conj(s)))-P(s)); if(e>maxerr) maxerr=e; } }
  printf("(3) max |conj P(1-conj s) - P(s)|: %.3e\n",maxerr);
  return 0;
}
