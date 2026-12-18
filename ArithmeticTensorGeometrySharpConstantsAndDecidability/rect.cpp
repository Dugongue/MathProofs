// Enumeration-only: compare lambda* (root of sum sqrt(1-w_i/l)=1, w = pairwise sums of exponents)
// with the closed form (a+b+c)/2+(ab/c+ac/b+bc/a)/4 of Amanov-van den Berg-Zuiddam.
#include <cstdio>
#include <cmath>
#include <algorithm>
int main(){
  double T[][3]={{1,1,1},{1,1,0.75},{2,1,0.9},{3,2,1.5},{1,0.8,0.7},{5,4,3}};
  for(auto&t:T){double a=t[0],b=t[1],c=t[2];double w[3]={a+b,b+c,c+a};double wm=*std::max_element(w,w+3);
    auto S=[&](double l){double s=0;for(double x:w)s+=std::sqrt(std::max(0.0,1-x/l));return s;};
    double lam; if(S(wm)>=1) lam=wm; else {double lo=wm,hi=10*wm;for(int i=0;i<200;i++){double m=(lo+hi)/2;if(S(m)<1)lo=m;else hi=m;}lam=lo;}
    double cf=(c*(a+b)<=a*b)?a+b:(a+b+c)/2+(a*b/c+a*c/b+b*c/a)/4;
    printf("(%g,%g,%g): lambda*=%.9f closed=%.9f\n",a,b,c,lam,cf);}
}
