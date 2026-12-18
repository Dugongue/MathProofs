#include <cstdio>
#include <cmath>
#include <vector>
const double PI=3.14159265358979323846;
std::vector<double> FT; const double H=1e-3; const int NT=200000;
double F(double x){ if(x>=NT*H) return PI*PI/6; double t=x/H; int i=(int)t; double fr=t-i; return FT[i]+(FT[i+1]-FT[i])*fr;}
double sigma(double a){ double best=1e9; for(double b=0.01;b<30;b*=1.002){double v=b+F(a*b)/b; if(v<best)best=v;} return best;}
int main(){ double C=PI*sqrt(2.0/3);
 FT.resize(NT+2); FT[0]=0; for(int i=0;i<=NT;i++){double u=(i+0.5)*H; FT[i+1]=FT[i]-log(1-exp(-u))*H;}
 printf("C=%f sigma(50)=%f F(inf)=%f\n",C,sigma(50),FT[NT]);
 std::vector<double> A,S; for(double a=0.05;a<4;a+=0.005){A.push_back(a);S.push_back(sigma(a));}
 double best=0,ba=0,bb=0;
 for(size_t i=0;i<A.size();i++)for(size_t j=0;j<A.size();j++){double a=A[i],b=A[j]; if(a*b>=1)continue; double v=(S[i]+S[j]+C*sqrt(1-a*b))/C; if(v>best){best=v;ba=a;bb=b;}}
 printf("kappa box=%f at a=%f b=%f ; 1+sqrt2=%f 2+1/sqrt2=%f\n",best,ba,bb,1+sqrt(2.),2+1/sqrt(2.));
 for(size_t i=0;i<A.size();i+=40) printf("a=%.2f sigma/C=%.4f\n",A[i],S[i]/C);
}
