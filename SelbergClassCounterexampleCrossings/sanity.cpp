// Sanity checks only (not proofs).
// (1) 1 - sum_{n>=2} n^{-13.75}: lower bound for |zeta(25 s)| when Re s >= 11/20.
// (2) min |L(s,chi_{-4})| on the box 9/16<=Re s<=2, |Im s|<=0.2, via
//     L(s) = 4^{-s}(zeta(s,1/4)-zeta(s,3/4)) computed by Euler-Maclaurin on the Hurwitz zeta.
#include <cstdio>
#include <complex>
#include <cmath>
typedef std::complex<double> C;
C hurwitz(C s, double a){
  int M=40; C sum=0;
  for(int k=0;k<M;k++) sum+=std::pow(C(k+a),-s);
  double x=M+a; C xs=std::pow(C(x),-s);
  sum+= xs*x/(s-1.0) + 0.5*xs;
  // Bernoulli corrections B2,B4,B6,B8
  double B[4]={1.0/6,-1.0/30,1.0/42,-1.0/30}; C term=s*xs/x; // s x^{-s-1}
  double fact=2; C poch=s; 
  for(int j=1;j<=4;j++){
    sum+= B[j-1]/fact*poch*xs/std::pow(x,2*j-1);
    poch*= (s+double(2*j-1))*(s+double(2*j)); fact*=(2*j+1)*(2*j+2);
  }
  return sum;
}
int main(){
  double t=0; for(int n=2;n<2000000;n++) t+=std::pow(n,-13.75);
  printf("sum_{n>=2} n^-13.75 = %.3e ; lower bound 1-sum = %.8f\n",t,1-t);
  double mn=1e9; double ms=0,mt=0;
  for(int i=0;i<=200;i++) for(int j=-20;j<=20;j++){
    double s0=9.0/16+(2.0-9.0/16)*i/200.0, t0=0.2*j/20.0; C s(s0,t0);
    C L=std::pow(C(4.0),-s)*(hurwitz(s,0.25)-hurwitz(s,0.75));
    if(std::abs(L)<mn){mn=std::abs(L);ms=s0;mt=t0;}
  }
  printf("min |L(s,chi_-4)| on box = %.6f at s=%.4f%+.4fi\n",mn,ms,mt);
  C s(0.5625,0); C L=std::pow(C(4.0),-s)*(hurwitz(s,0.25)-hurwitz(s,0.75));
  printf("L(9/16,chi_-4) = %.8f\n",L.real());
  C s1(1,0.0001); C L1=std::pow(C(4.0),-s1)*(hurwitz(s1,0.25)-hurwitz(s1,0.75));
  printf("L(1,chi_-4) approx %.8f (pi/4 = %.8f)\n",L1.real(),std::atan(1.0));
}
