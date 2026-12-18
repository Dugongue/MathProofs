// dim of degree-zero derivation algebra of R_delta, mod prime P, random integer delta
#include <bits/stdc++.h>
using namespace std; typedef long long ll; const ll P=1000000007LL;
ll pw(ll b,ll e){ll r=1;b%=P;if(b<0)b+=P;while(e){if(e&1)r=r*b%P;b=b*b%P;e>>=1;}return r;}
int rankmod(vector<vector<ll>> M){int r=0,R=M.size(),C=R?M[0].size():0;for(int c=0;c<C&&r<R;c++){int p=-1;for(int i=r;i<R;i++)if(M[i][c]){p=i;break;}if(p<0)continue;swap(M[p],M[r]);ll inv=pw(M[r][c],P-2);for(int i=0;i<R;i++)if(i!=r&&M[i][c]){ll f=M[i][c]*inv%P;for(int j=c;j<C;j++){M[i][j]=(M[i][j]-f*M[r][j])%P;if(M[i][j]<0)M[i][j]+=P;}}r++;}return r;}
int main(){mt19937 rng(12345);
 for(int n=3;n<=9;n++)for(int m=1;m<=5;m++){int N=n*(n-1)/2; if(m>N)continue;
  int best=1<<30,worst=0;
  for(int trial=0;trial<3;trial++){
   vector<vector<vector<ll>>> A(m,vector<vector<ll>>(n,vector<ll>(n,0)));
   for(int k=0;k<m;k++)for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){ll v=(ll)(rng()%21)-10;A[k][i][j]=v;A[k][j][i]=-v;}
   int U=n*n+m*m; // a_{pi} index p*n+i ; b_{lk} index n*n+l*m+k
   vector<vector<ll>> M;
   for(int k=0;k<m;k++)for(int p=0;p<n;p++)for(int q=p+1;q<n;q++){
     vector<ll> row(U,0);
     // coefficient of x_p x_q (p<q) in sum_l b_lk A_l  minus a.A_k
     for(int l=0;l<m;l++){row[n*n+l*m+k]=(row[n*n+l*m+k]+A[l][p][q])%P;}
     // a.A_k: sum_{i<j} A_k[i][j] (a x_i) x_j + x_i (a x_j); as alternating matrix: (aA)_{pq}= sum_i a_{p i}A[i][q] + sum_j A[p][j] a_{q j}
     for(int i=0;i<n;i++){ row[p*n+i]=(row[p*n+i]-A[k][i][q])%P; row[q*n+i]=(row[q*n+i]-A[k][p][i])%P; }
     for(auto&x:row) if(x<0)x+=P;
     M.push_back(row);}
   int nul=U-(M.empty()?0:rankmod(M)); best=min(best,nul); worst=max(worst,nul);}
  printf("n=%d m=%d dimDer0 min=%d max=%d\n",n,m,best,worst);}
}
