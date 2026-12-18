#include <cstdio>
#include <vector>
typedef long long ll;
// p_k(a,c): partitions of k in a x c box, via q-binomial recursion
std::vector<ll> box(int a,int c){ // coefficients of [a+c choose a]_q
  std::vector<std::vector<std::vector<ll>>> T; // T[i][j] poly for [i+j choose i]
  T.assign(a+1,std::vector<std::vector<ll>>(c+1));
  for(int i=0;i<=a;i++)for(int j=0;j<=c;j++){ if(i==0||j==0){T[i][j]={1};continue;}
    // [i+j,i] = [i+j-1,i-1] + q^i [i+j-1,i]  i.e. T[i-1][j] + q^i T[i][j-1]
    std::vector<ll> r(i*j+1,0); auto&A=T[i-1][j]; auto&B=T[i][j-1]; for(size_t k=0;k<A.size();k++) r[k]+=A[k]; for(size_t k=0;k<B.size();k++) r[k+i]+=B[k]; T[i][j]=r; }
  return T[a][c]; }
int main(){ for(int a=1;a<=14;a++)for(int c=a;c<=20;c++){ int n=a*c; if(n%2) continue; auto p=box(a,c); ll D=p[n/2]-p[n/2-1]; if((n%4==2) != (D==0)) printf("a=%d c=%d n=%d D=%lld\n",a,c,n,D);} printf("done\n"); }
