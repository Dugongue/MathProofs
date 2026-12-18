#include <cstdio>
#include <cmath>
#include <vector>
#include <algorithm>
const double PI=3.14159265358979323846;
std::vector<double> FT; const double H=1e-3; const int NT=200000;
double F(double x){ if(x>=NT*H) return PI*PI/6; double t=x/H; int i=(int)t; double fr=t-i; return FT[i]+(FT[i+1]-FT[i])*fr;}
// unit-area shape with width<=a: beta solves F(beta a)/beta^2=1 ; entropy sigma=beta+F(a beta)/beta = 2 beta
double betaOf(double a){ double lo=1e-6,hi=50; for(int it=0;it<100;it++){double m=(lo+hi)/2; if(F(m*a)/(m*m)>1) lo=m; else hi=m;} return (lo+hi)/2;}
// column height at x of unit shape width<=a
double hcol(double a,double be,double x){ if(x>=a) return 0; return (log(1-exp(-be*a))-log(1-exp(-be*x)))/be; }
struct Sh{double area,a,be;}; // shape of area 'area', width<= a*sqrt(area) ; scaled by s=sqrt(area)
double colh(const Sh&s,double x){ double sc=sqrt(s.area); return sc*hcol(s.a,s.be,x/sc);}
double ent(const Sh&s){ return sqrt(s.area)*2*s.be; }
double overlap(const Sh&psi,const Sh&phiT){ // psi: column heights; phi: transpose shape (row lengths = colh(phiT, y))
  // overlap = int_0^inf dx min(psi col(x), phi col(x)); phi col(x) = #{y: rowlen(y)>x} = inverse
  // compute via grid over y: area of {(x,y): x<rowlen(y), y<psicol(x)} = int_y min(rowlen(y), psicolinv(y))... do 2D-free: int_y dy  measure{x< rowlen(y): psicol(x)>y}= min(rowlen(y), xpsi(y)) where xpsi(y)=sup{x: psicol(x)>y}
  // psicol decreasing: xpsi(y) by bisection
  double tot=0; double dy=1e-3; double sc=sqrt(psi.area);
  for(double y=dy/2;y<60;y+=dy){ double r=colh(phiT,y); if(r<=0) break;
    // xpsi
    double lo=0,hi=psi.a*sc; if(colh(psi,1e-12)<=y){continue;}
    for(int it=0;it<50;it++){double m=(lo+hi)/2; if(colh(psi,m)>y) lo=m; else hi=m;}
    tot+=std::min(r,lo)*dy; }
  return tot; }
int main(){ double C=PI*sqrt(2.0/3);
 FT.resize(NT+2); FT[0]=0; for(int i=0;i<=NT;i++){double u=(i+0.5)*H; FT[i+1]=FT[i]-log(1-exp(-u))*H;}
 double best=0; double Bal=0,Ba=0,Bbe=0,Bb=0;
 std::vector<double> as={0.3,0.4,0.5,0.6,0.7,0.8,1.0,1.2,1.5,2,3,5,10,40};
 std::vector<double> ar={0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1.0};
 for(double al:ar)for(double a:as)for(double bt:ar)for(double b:as){
   Sh psi{al,a,betaOf(a)}, phi{bt,b,betaOf(b)};
   double I=overlap(psi,phi); if(I>=1) continue;
   double v=(ent(psi)+ent(phi)+C*sqrt(1-I))/C;
   if(v>best){best=v;Bal=al;Ba=a;Bbe=bt;Bb=b; printf("%.4f al=%.2f a=%.2f bt=%.2f b=%.2f I=%.4f\n",v,al,a,bt,b,I); fflush(stdout);} }
}
