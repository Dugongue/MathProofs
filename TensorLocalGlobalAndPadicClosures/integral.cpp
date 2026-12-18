// Search for an integral rank-9 decomposition: 9 integral symmetric rank-one matrices t*zz^T (z on the cone ac=b^2,
// t=+-1) whose Z-span contains the 8 integral slices of T. Exact arithmetic (Bareiss / Cramer).
#include <cstdio>
#include <vector>
#include <array>
#include <random>
#include <numeric>
#include <cstdlib>
using namespace std; typedef long long ll; typedef __int128 LL;
LL bareiss(vector<vector<LL>> A){int n=A.size(); LL prev=1; int sign=1;
  for(int k=0;k<n-1;k++){ if(A[k][k]==0){int s=-1;for(int i=k+1;i<n;i++)if(A[i][k]){s=i;break;} if(s<0)return 0; swap(A[s],A[k]); sign=-sign;}
    for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++) A[i][j]=(A[i][j]*A[k][k]-A[i][k]*A[k][j])/prev; prev=A[k][k];}
  return sign*A[n-1][n-1];}
vector<LL> Lc(array<ll,4> z){ll a=z[0],b=z[1],c=z[2],d=z[3]; return {a*a,a*b,a*d,b*c,b*d,c*d,a*c,c*c,d*d};}
int main(){
  vector<vector<LL>> S={ {0,1,0,0,0,0,0,0,0},{0,0,1,0,0,0,0,0,0},{0,0,0,1,0,0,0,0,0},{0,0,0,0,1,0,0,0,0},
    {0,0,0,0,0,1,0,0,0},{0,0,0,0,0,0,1,0,0},{17,0,0,0,0,0,0,1,0},{2,0,0,0,0,0,0,0,1}};
  vector<array<ll,4>> pool;
  for(ll x=-4;x<=4;x++)for(ll w=-4;w<=4;w++)for(ll t=-3;t<=3;t++)for(ll d=-4;d<=4;d++){
    if(t==0){ if(x||w) continue; } else { if(x==0&&w==0) continue; if(std::gcd(llabs(x),llabs(w))!=1) continue; if(x<0||(x==0&&w<0)) continue; }
    array<ll,4> z={t*x*x,t*x*w,t*w*w,d}; if(!z[0]&&!z[1]&&!z[2]&&!z[3]) continue; pool.push_back(z);}
  printf("pool %zu\n",pool.size());
  mt19937 rng(7); long tested=0;
  for(long it=0;it<3000000;it++){
    vector<array<ll,4>> pick; for(int k=0;k<9;k++) pick.push_back(pool[rng()%pool.size()]);
    vector<vector<LL>> M; for(auto z:pick) M.push_back(Lc(z)); // rows = vectors
    LL D=bareiss(M); if(D==0) continue; LL aD=D<0?-D:D; if(aD>40) continue; tested++;
    // columns-as-vectors system: sum_j c_j M[j] = s. Cramer on transpose.
    vector<vector<LL>> MT(9,vector<LL>(9)); for(int i=0;i<9;i++)for(int j=0;j<9;j++) MT[i][j]=M[j][i];
    bool ok=true;
    for(auto&s:S){ for(int j=0;j<9&&ok;j++){ auto C=MT; for(int i=0;i<9;i++) C[i][j]=s[i]; LL n=bareiss(C); if(n%D) ok=false; } if(!ok) break; }
    if(ok){ printf("FOUND (det %lld) after %ld tests:\n",(ll)D,tested); for(auto z:pick) printf("  (%lld,%lld,%lld,%lld)\n",z[0],z[1],z[2],z[3]); return 0;}
  }
  printf("none found; tested %ld small-det sets\n",tested);
}
