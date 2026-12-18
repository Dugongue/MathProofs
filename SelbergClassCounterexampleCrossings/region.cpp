// Sanity check: admissible zero locations R_d for the parameter system
// gamma = beta*d-(d+1)/2 > 0, gamma*(d*(1-max(beta,7/12))-2) > 1.
#include <cstdio>
#include <algorithm>
int main(){
  double ds[]={8.9,9.0,9.001,9.05,9.5,10,11,12,15,20,25,50,100,1000};
  for(double d: ds){
    double lo=-1,hi=-1; long N=2000000;
    for(long i=1;i<N;i++){
      double b=0.5+0.5*i/(double)N;
      double g=b*d-(d+1)/2, th=std::max(b,7.0/12);
      if(g>0 && g*(d*(1-th)-2)>1){ if(lo<0) lo=b; hi=b; }
    }
    if(lo<0) printf("d=%8.3f  R_d empty\n",d);
    else printf("d=%8.3f  R_d=(%.5f, %.5f)  1-2/d=%.5f\n",d,lo,hi,1-2/d);
  }
}
