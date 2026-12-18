// Sanity check: v^{(d-1)/2} |J^{(j)}(v)| stays bounded for non-integer d,
// J(v)= int_{-1}^1 e^{-2 pi i v u}(1-u^2)^{(d-3)/2} du / int (1-u^2)^{(d-3)/2} du.
#include <cstdio>
#include <cmath>
const double M_PI=3.14159265358979323846;
double Jd(double d,double v,int j){ // real part of j-th derivative (even/odd handled via cos/sin)
  // substitute u=sin(phi) to tame endpoints
  int M=60000; double a=(d-3)/2, num=0, den=0;
  for(int i=0;i<M;i++){
    double ph=-M_PI/2+(i+0.5)*M_PI/M, u=sin(ph), w=pow(cos(ph),2*a+1);
    double arg=2*M_PI*v*u, pw=pow(2*M_PI*u,j);
    double f = (j%2==0)? cos(arg) : sin(arg);
    num+=w*pw*f; den+=w;
  }
  return num/den;
}
int main(){
  double ds[]={9.5,10.0,12.7};
  for(double d: ds) for(int j=0;j<=3;j++){
    double mx=0;
    for(double v=1; v<=120; v+=1.37){ double t=fabs(Jd(d,v,j))*pow(v,(d-1)/2); if(t>mx) mx=t; }
    printf("d=%.1f j=%d  max_{1<=v<=120} v^{(d-1)/2}|J^(j)(v)| = %.4f\n",d,j,mx);
  }
}
