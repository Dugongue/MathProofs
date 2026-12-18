// Sanity checks for the two-component Gaussian mixture criterion (enumeration only).
// g++ -O2 -std=c++17 gmix_check.cpp -o gmix_check
#include <cstdio>
#include <cmath>
#include <random>
#include <array>
using namespace std;
typedef array<array<double,3>,3> M3;
static mt19937_64 rng(12345);
static double U(double a,double b){return uniform_real_distribution<double>(a,b)(rng);}
static double quad(const M3&A,const double*x,int n){double s=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++)s+=A[i][j]*x[i]*x[j];return s;}
static bool pd(const M3&A,int n){ // Sylvester
  if(A[0][0]<=0)return false; if(n==1)return true;
  double d2=A[0][0]*A[1][1]-A[0][1]*A[1][0]; if(d2<=0)return false; if(n==2)return true;
  double d3=A[0][0]*(A[1][1]*A[2][2]-A[1][2]*A[2][1])-A[0][1]*(A[1][0]*A[2][2]-A[1][2]*A[2][0])+A[0][2]*(A[1][0]*A[2][1]-A[1][1]*A[2][0]);
  return d3>0;}
static M3 randpd(){M3 B{};for(auto&r:B)for(auto&x:r)x=U(-1,1);M3 A{};for(int i=0;i<3;i++)for(int j=0;j<3;j++){double s=0;for(int k=0;k<3;k++)s+=B[i][k]*B[j][k];A[i][j]=s+(i==j?0.1:0);}return A;}
// feasibility of X C + Q - XY(2X+Y)/27 vv^T >0 and Y C - Q - XY(X+2Y)/27 vv^T >0, C=I, v=e_f
static bool feas(const M3&Q,int n,int f,double X,double Y){
  M3 P1{},P2{};for(int i=0;i<n;i++)for(int j=0;j<n;j++){P1[i][j]=Q[i][j];P2[i][j]=-Q[i][j];}
  for(int i=0;i<n;i++){P1[i][i]+=X;P2[i][i]+=Y;}
  P1[f][f]-=X*Y*(2*X+Y)/27; P2[f][f]-=X*Y*(X+2*Y)/27; return pd(P1,n)&&pd(P2,n);}
static bool anyfeas(const M3&Q,int n,int f){
  for(int i=0;i<=500;i++)for(int j=0;j<=500;j++){double X=pow(10,-5+i*0.014),Y=pow(10,-3+j*0.01); if(feas(Q,n,f,X,Y))return true;} return false;}
int main(){
  // Part 1: identity check from raw parameters.
  double maxerr=0;
  for(int it=0;it<2000;it++){
    double a=U(0.05,0.95),b=1-a,t=U(-3,3); M3 A1=randpd(),A2=randpd();
    for(int s=0;s<5;s++){double x[3]={U(-1,1),U(-1,1),U(-1,1)};double v=x[0];
      double l1=b*t*v,l2=-a*t*v;
      double C=a*(l1*l1+quad(A1,x,3))+b*(l2*l2+quad(A2,x,3));
      double T=a*l1*(l1*l1+3*quad(A1,x,3))+b*l2*(l2*l2+3*quad(A2,x,3));
      double Q=T/v; if(t<0) continue; double X=3*a*t,Y=3*b*t;
      double lhs1=X*quad(A1,x,3), rhs1=X*C+Q-X*Y*(2*X+Y)/27*v*v;
      double lhs2=Y*quad(A2,x,3), rhs2=Y*C-Q-X*Y*(X+2*Y)/27*v*v;
      maxerr=fmax(maxerr,fabs(lhs1-rhs1)/(1+fabs(lhs1)));maxerr=fmax(maxerr,fabs(lhs2-rhs2)/(1+fabs(lhs2)));}
  }
  printf("identity max rel err %.3e\n",maxerr);
  // Part 2: T=c xyz, factor x: Q = c yz. Threshold predicted 6.
  for(double c: {5.8,5.95,6.05,6.2}){M3 Q{};Q[1][2]=Q[2][1]=c/2;printf("xyz c=%.2f feasible=%d\n",c,(int)anyfeas(Q,3,0));}
  // Part 3: T=c x y^2. factor x: Q=c y^2 (f=0). factor y: Q=c xy (f=1). Predicted: x-threshold 3sqrt3=5.196, y-threshold <=3.
  for(double c: {2.9,3.1,5.1,5.3}){M3 Qx{},Qy{};Qx[1][1]=c;Qy[0][1]=Qy[1][0]=c/2;
    printf("xy^2 c=%.2f factor x=%d factor y=%d\n",c,(int)anyfeas(Qx,2,0),(int)anyfeas(Qy,2,1));}
  // Part 4: T=lam x(x^2+y^2) feasible for large lam (Q=I-ish, v in range).
  for(double lam: {1.0,10.0,40.0}){M3 Q{};Q[0][0]=lam;Q[1][1]=lam;printf("x(x^2+y^2) lam=%.0f feasible=%d\n",lam,(int)anyfeas(Q,2,0));}
  return 0;}
