// Enumeration-only: feasibility of the exponent inequalities of Theorem 1 (REPORT.md).
#include <cstdio>
#include <algorithm>
int main(){
  double ds[]={4.22,4.5,5,6,7,8,9,9.5,12,25};
  for(double d: ds){
    int ok=0,tot=0; double worst=1e9;
    for(int ib=1;ib<40;ib++){
      double beta=0.5+(1.0/d)*ib/40.0; tot++;
      bool found=false; double bestm=-1e9;
      for(int ia=1;ia<40 && !found;ia++){
        double a=1/(2*d)+(1/(2*d))*ia/40.0; if(!(beta<0.5+a)) continue;
        double rho=0.5*(2/d+19.0/40); if(!(rho>2/d)) continue; double h=1-rho; if(!(a<h/2)) continue;
        double eta=std::min((0.5+a-beta)/3,(beta-0.5)/3);
        for(int ik=1;ik<20 && !found;ik++){
          double k=(beta-2*a)+((1-beta)-(beta-2*a))*ik/20.0;
          for(int iq=1;iq<10 && !found;iq++){
            double kp=0.25+0.25*iq/10.0;
            double m=1e9; // min over constraints of -(exponent); need >0
            for(int is=-1;is<=1;is++){ double s=beta+is*eta;
              double sv=kp*((beta-k)/2+a)-2*a;
              double e[]={ sv, sv+(a+0.5-s)/2, kp*(beta+2*a-s)-2*a,
                1-2*s+(a+s-0.5)/2+sv+2*a-2*a, (a+0.5-s-rho)/2, 1-2*s+(a+s-0.5-rho)/2,
                1-2*s+kp*(beta+s-1), -2*a+(a+0.5-s)/2, s-0.5-a /*need <0*/ };
              for(double x: e) m=std::min(m,-x);
            }
            bestm=std::max(bestm,m); if(m>0) found=true;
          }}
      }
      if(found) ok++; worst=std::min(worst,bestm);
    }
    printf("d=%.3f feasible beta grid points %d/%d\n",d,ok,tot);
  }
}
