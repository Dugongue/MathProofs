// Exact rational coefficients gamma_{j,k}: slice S_k = sum_j gamma_{jk} z_j z_j^T for the nine cone points z_j.
// Then T = sum_j z_j (x) z_j (x) gamma_j is a rational decomposition of length 9. Verified by recomputation.
#include <cstdio>
#include <vector>
#include <array>
#include <numeric>
#include <cstdlib>
using namespace std; typedef long long ll;
struct F{ll n,d; F(ll a=0,ll b=1){if(b<0){a=-a;b=-b;} ll g=std::gcd(llabs(a),b); if(!g)g=1; n=a/g;d=b/g;} };
F operator+(F a,F b){return F(a.n*b.d+b.n*a.d,a.d*b.d);} F operator-(F a,F b){return F(a.n*b.d-b.n*a.d,a.d*b.d);}
F operator*(F a,F b){return F(a.n*b.n,a.d*b.d);} F operator/(F a,F b){return F(a.n*b.d,a.d*b.n);}
int main(){
  vector<array<ll,4>> Z={{1,0,0,0},{0,0,1,0},{1,1,1,0},{1,-1,1,0},{4,2,1,0},{1,0,0,1},{0,0,1,1},{1,1,1,1},{0,0,0,1}};
  // symmetric matrix entries (i<=j) as 10-vector
  auto vec=[&](array<ll,4> z){vector<F> v; for(int i=0;i<4;i++)for(int j=i;j<4;j++) v.push_back(F(z[i]*z[j])); return v;};
  // slices S_k as 10-vectors in order (11,12,13,14,22,23,24,33,34,44)
  int idx[4][4]; {int t=0; for(int i=0;i<4;i++)for(int j=i;j<4;j++){idx[i][j]=idx[j][i]=t++;}}
  vector<vector<F>> S(8,vector<F>(10,F(0)));
  auto set=[&](int k,int i,int j,ll v){S[k][idx[i][j]]=F(v);};
  set(0,0,1,1); set(1,0,3,1); set(2,1,2,1); set(3,1,3,1); set(4,2,3,1); set(5,0,2,1); set(5,1,1,1); set(6,0,0,17); set(6,2,2,1); set(7,0,0,2); set(7,3,3,1);
  // Solve sum_j g_j vec(z_j) = S_k (10 equations, 9 unknowns) by elimination on augmented system.
  for(int k=0;k<8;k++){
    vector<vector<F>> A(10,vector<F>(10)); for(int r=0;r<10;r++){ for(int j=0;j<9;j++) A[r][j]=vec(Z[j])[r]; A[r][9]=S[k][r]; }
    int row=0; vector<int> pc;
    for(int c=0;c<9;c++){int p=-1; for(int r=row;r<10;r++) if(A[r][c].n){p=r;break;} if(p<0) continue; swap(A[p],A[row]);
      for(int r=0;r<10;r++) if(r!=row&&A[r][c].n){F f=A[r][c]/A[row][c]; for(int cc=0;cc<10;cc++) A[r][cc]=A[r][cc]-f*A[row][cc];}
      pc.push_back(c); row++;}
    bool cons = (row==9) && A[9][9].n==0;
    printf("S%d: consistent=%d  gamma =",k+1,cons);
    for(int r=0;r<9;r++){F g=A[r][9]/A[r][pc[r]]; printf(" %lld/%lld",g.n,g.d);} printf("\n");
  }
}
