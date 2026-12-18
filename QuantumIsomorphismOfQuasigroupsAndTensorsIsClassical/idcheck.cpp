// Sanity check of the identity  F^*F = -Q(E^2 - E),  E = PQ,  F = (1-Q)PQ,
// for random real orthogonal projections P, Q (identity holds for all projections).
#include <cstdio>
#include <random>
#include <vector>
#include <cmath>
typedef std::vector<std::vector<double>> M;
int n = 6;
M mul(const M& a, const M& b){ M c(n, std::vector<double>(n,0)); for(int i=0;i<n;i++)for(int k=0;k<n;k++)for(int j=0;j<n;j++)c[i][j]+=a[i][k]*b[k][j]; return c;}
M tr(const M& a){ M c(n, std::vector<double>(n)); for(int i=0;i<n;i++)for(int j=0;j<n;j++)c[i][j]=a[j][i]; return c;}
M add(const M& a, const M& b, double s){ M c=a; for(int i=0;i<n;i++)for(int j=0;j<n;j++)c[i][j]+=s*b[i][j]; return c;}
M eye(){ M c(n, std::vector<double>(n,0)); for(int i=0;i<n;i++)c[i][i]=1; return c;}
M proj(std::mt19937& g, int r){ // projection onto span of r random vectors (Gram-Schmidt)
  std::normal_distribution<double> N; std::vector<std::vector<double>> v;
  for(int k=0;k<r;k++){ std::vector<double> w(n); for(auto& x:w)x=N(g);
    for(auto& u:v){ double d=0; for(int i=0;i<n;i++)d+=u[i]*w[i]; for(int i=0;i<n;i++)w[i]-=d*u[i]; }
    double s=0; for(double x:w)s+=x*x; s=std::sqrt(s); for(auto& x:w)x/=s; v.push_back(w); }
  M p(n, std::vector<double>(n,0)); for(auto& u:v)for(int i=0;i<n;i++)for(int j=0;j<n;j++)p[i][j]+=u[i]*u[j]; return p; }
int main(){ std::mt19937 g(7); double worst=0;
  for(int t=0;t<1000;t++){ M P=proj(g,1+t%5), Q=proj(g,1+(t/5)%5);
    M E=mul(P,Q), F=mul(add(eye(),Q,-1),E);
    M lhs=mul(tr(F),F), rhs=mul(Q,add(mul(E,E),E,-1));
    M s=add(lhs,rhs,1); for(auto& r:s)for(double x:r)worst=std::fmax(worst,std::fabs(x)); }
  printf("max |F*F + Q(E^2-E)| over 1000 random pairs: %.3e\n", worst); }
