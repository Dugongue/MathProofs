// Closed-form universal lower bound eta1(k,n) = 1/n + (n-2+sqrt((n-2)^2+4k(n-1)))/(2kn)
// from the Fourier-square parent; compared with Designolle-Farkas Table III(a) (level one)
// and with lambda_{k,n}/k, the largest zero of psi_{k,n}(t) = (1 - n^{-1} d/dt)^k t^n.
// Also checks the parent identities numerically on random PVMs (sanity only).
#include <bits/stdc++.h>
using namespace std;
typedef complex<double> cd;
double eta1(int k,int n){ return 1.0/n + (n-2+sqrt((double)(n-2)*(n-2)+4.0*k*(n-1)))/(2.0*k*n); }
double lam(int k,int n){ // largest real root of psi_{k,n}
  // psi = sum_j C(k,j) (-1/n)^j n!/(n-j)! t^{n-j}
  vector<long double> c(n+1,0); // c[i] coefficient of t^i
  for(int j=0;j<=min(k,n);j++){ long double b=1; for(int i=0;i<j;i++) b=b*(k-i)/(i+1); long double f=1; for(int i=0;i<j;i++) f*= (n-i); c[n-j]= b*f*powl(-1.0L/n,j); }
  auto ev=[&](long double t){long double s=0;for(int i=n;i>=0;i--) s=s*t+c[i];return s;};
  long double hi=k+1, lo=0; // largest root < k; scan
  long double best=0; int N=200000; long double prev=ev(hi);
  for(int i=N;i>=0;i--){ long double t=hi*i/N; long double v=ev(t); if((v>0)!=(prev>0)){ long double a=t,b=t+hi/N; for(int it=0;it<200;it++){long double m=(a+b)/2; if((ev(m)>0)==(ev(a)>0)) a=m; else b=m;} best=(a+b)/2; break;} prev=v; }
  return (double)(best/k);
}
int main(){
  double T[7][7]={{0.85355,0.76026,0.70572,0.67016,0.64514,0.62657,0.61224},
                  {0.78868,0.66667,0.59686,0.55166,0.51994,0.49640,0.47822},
                  {0.75000,0.61436,0.53785,0.48860,0.45412,0.42857,0.40884},
                  {0.72361,0.58010,0.50000,0.44868,0.41284,0.38631,0.36583},
                  {0.70412,0.55556,0.47329,0.42078,0.38419,0.35714,0.33628},
                  {0.68898,0.53690,0.45323,0.40000,0.36298,0.33564,0.31457},
                  {0.67678,0.52213,0.43750,0.38381,0.34653,0.31903,0.29785}};
  double maxd=0;
  for(int k=2;k<=8;k++) for(int n=2;n<=8;n++){ double d=fabs(eta1(k,n)-T[k-2][n-2]); maxd=max(maxd,d);}
  printf("max |eta1 - DF level-one table| over k,n in [2,8]: %.2e\n",maxd);
  printf("k n eta1 lambda/k\n");
  for(int k:{2,3,4,8,32,128,512}) for(int n:{2,3,4,8}) printf("%d %d %.6f %.6f  sqrt(k)*(eta1-1/n)=%.4f sqrt(k)*(lam/k-1/n)=%.4f\n",k,n,eta1(k,n),lam(k,n),sqrt(k)*(eta1(k,n)-1.0/n),sqrt(k)*(lam(k,n)-1.0/n));
  // numeric sanity of the parent identities on random PVMs (projections from random unitaries)
  mt19937 rng(1); normal_distribution<double> g(0,1);
  int d=6,k=3,n=3; double alpha=1.3;
  auto randU=[&](){ vector<vector<cd>> U(d,vector<cd>(d)); for(auto&r:U)for(auto&x:r)x=cd(g(rng),g(rng));
    for(int i=0;i<d;i++){ for(int j=0;j<i;j++){cd ip=0;for(int t=0;t<d;t++) ip+=conj(U[j][t])*U[i][t]; for(int t=0;t<d;t++) U[i][t]-=ip*U[j][t];} double nr=0;for(int t=0;t<d;t++) nr+=norm(U[i][t]); nr=sqrt(nr); for(int t=0;t<d;t++) U[i][t]/=nr;} return U;};
  typedef vector<vector<cd>> Mat; auto zero=[&](){return Mat(d,vector<cd>(d,0));};
  vector<vector<Mat>> P(k,vector<Mat>(n));
  for(int x=0;x<k;x++){ auto U=randU(); for(int a=0;a<n;a++){ P[x][a]=zero(); for(int r=0;r<d;r++) if(r%n==a) for(int i=0;i<d;i++)for(int j=0;j<d;j++) P[x][a][i][j]+=U[r][i]*conj(U[r][j]); } }
  auto mul=[&](const Mat&A,const Mat&B){Mat C=zero();for(int i=0;i<d;i++)for(int t=0;t<d;t++) if(A[i][t]!=cd(0)) for(int j=0;j<d;j++) C[i][j]+=A[i][t]*B[t][j];return C;};
  Mat sum=zero(); vector<vector<Mat>> marg(k,vector<Mat>(n,zero()));
  int NJ=1; for(int x=0;x<k;x++) NJ*=n; double D=alpha*alpha+k*(n-1);
  for(int J=0;J<NJ;J++){ int t=J; vector<int> j(k); for(int x=0;x<k;x++){j[x]=t%n;t/=n;}
    Mat Tm=zero(); for(int i=0;i<d;i++) Tm[i][i]=alpha; for(int x=0;x<k;x++) for(int i=0;i<d;i++)for(int q=0;q<d;q++) Tm[i][q]+= (double)n*P[x][j[x]][i][q]-(i==q?1.0:0.0);
    Mat G=mul(Tm,Tm); for(auto&r:G)for(auto&v:r) v/= (pow(n,k)*D);
    for(int i=0;i<d;i++)for(int q=0;q<d;q++){ sum[i][q]+=G[i][q]; for(int x=0;x<k;x++) marg[x][j[x]][i][q]+=G[i][q]; } }
  double e1=0; for(int i=0;i<d;i++)for(int q=0;q<d;q++) e1=max(e1,abs(sum[i][q]-(i==q?1.0:0.0)));
  double c0=((alpha-1)*(alpha-1)+(k-1)*(n-1))/(n*D), c1=(2*n*(alpha-1)+n*n)/(n*D), e2=0;
  for(int x=0;x<k;x++)for(int a=0;a<n;a++)for(int i=0;i<d;i++)for(int q=0;q<d;q++) e2=max(e2,abs(marg[x][a][i][q]-(c0*(i==q?1.0:0.0)+c1*P[x][a][i][q])));
  printf("random PVM check d=%d k=%d n=%d: normalization err %.2e, marginal-formula err %.2e\n",d,k,n,e1,e2);
}
