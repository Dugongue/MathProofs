// Rank of the quadratic equivariant map M_T : L2(B*) (x) C* -> L2(A) (x) C over F_p, random T.
// M(b^b' (x) g) = (T(b)_g) ^ T(b') - (T(b')_g) ^ T(b), where T(b) in A(x)C, T(b)_g in A (contract C with g).
#include <bits/stdc++.h>
using namespace std; typedef long long ll; const ll P=1000003;
ll pw(ll a,ll e){ll r=1;a%=P;if(a<0)a+=P;while(e){if(e&1)r=r*a%P;a=a*a%P;e>>=1;}return r;}
int rk(vector<vector<ll>> M){int r=0,R=M.size(),C=M[0].size();for(int c=0;c<C&&r<R;c++){int piv=-1;for(int i=r;i<R;i++)if(M[i][c]){piv=i;break;}if(piv<0)continue;swap(M[r],M[piv]);ll inv=pw(M[r][c],P-2);for(int i=0;i<R;i++)if(i!=r&&M[i][c]){ll f=M[i][c]*inv%P;for(int j=c;j<C;j++)M[i][j]=((M[i][j]-f*M[r][j])%P+P)%P;}r++;}return r;}
int main(){mt19937_64 g(12345);for(int n=3;n<=7;n++){vector<ll>T(n*n*n);for(auto&x:T)x=g()%P;
 auto t=[&](int i,int j,int k){return T[(i*n+j)*n+k];};
 vector<pair<int,int>> pr; for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)pr.push_back({a,b});
 int D=pr.size()*n; map<pair<int,int>,int> pidx; for(int i=0;i<(int)pr.size();i++)pidx[pr[i]]=i;
 vector<vector<ll>> M(D,vector<ll>(D,0)); // rows: output (pair in A, k in C); cols: input (pair j,j' in B, gamma index l in C)
 for(int pi=0;pi<(int)pr.size();pi++)for(int l=0;l<n;l++){int col=pi*n+l;int j=pr[pi].first,jp=pr[pi].second;
  // term1: (T(e_j)_l) ^ T(e_jp): vector u_i = t(i,j,l); Y = sum_{i2,k} t(i2,jp,k) a_i2 (x) c_k ; u^Y = sum_{i,i2,k} u_i t(i2,jp,k) a_i^a_i2 (x) c_k
  for(int s=0;s<2;s++){int jj=s?jp:j, jo=s?j:jp; ll sg=s?P-1:1;
   for(int i=0;i<n;i++)for(int i2=0;i2<n;i2++)if(i!=i2)for(int k=0;k<n;k++){ll v=t(i,jj,l)*t(i2,jo,k)%P*sg%P; int a=min(i,i2),b=max(i,i2); ll sgn=(i<i2)?1:P-1; int row=pidx[{a,b}]*n+k; M[row][col]=(M[row][col]+v*sgn)%P;}}
 }
 printf("n=%d size=%d rank=%d\n",n,D,rk(M));}}
