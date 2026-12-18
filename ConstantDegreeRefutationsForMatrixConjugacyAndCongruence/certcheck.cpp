// Sanity check of the exact degree-4 trace certificate (Lemma 2 in REPORT.md).
// Over F_P, P = 1000003: random G, G', H, H' (NOT inverse to each other), random L, L'
// of prescribed ranks r, r' with generalized inverses K, K'. Define
//   R0 = L'G - H L, A = G G' - I, B' = H'H - I, D1 = -L'A + R0 G'.
// Check the polynomial identity
//   r' - r = [tr(R0 K H') + tr(L K B')]
//          - [tr(L'G K H' D1 K') + tr(L'G K B' L G' K') + tr(R0 K L G' K') - tr(D1 K')].
// Also checks the onto-FPHP substitution identities for 0/1 data that is a perfect matching.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstdint>
using namespace std;
typedef long long ll;
const ll P = 1000003;
typedef vector<vector<ll>> Mat;
ll md(ll a){a%=P; if(a<0)a+=P; return a;}
Mat zero(int r,int c){return Mat(r,vector<ll>(c,0));}
Mat id(int n){Mat I=zero(n,n);for(int i=0;i<n;i++)I[i][i]=1;return I;}
Mat mul(const Mat&a,const Mat&b){int r=a.size(),k=b.size(),c=b[0].size();Mat m=zero(r,c);
 for(int i=0;i<r;i++)for(int l=0;l<k;l++)if(a[i][l])for(int j=0;j<c;j++)m[i][j]=(m[i][j]+a[i][l]*b[l][j])%P;return m;}
Mat add(const Mat&a,const Mat&b,ll s=1){Mat m=a;for(size_t i=0;i<a.size();i++)for(size_t j=0;j<a[0].size();j++)m[i][j]=md(a[i][j]+s*b[i][j]);return m;}
ll tr(const Mat&a){ll t=0;for(size_t i=0;i<a.size();i++)t=(t+a[i][i])%P;return t;}
Mat rnd(int r,int c){Mat m=zero(r,c);for(auto&row:m)for(auto&x:row)x=rand()%P;return m;}
// L = U * diag(I_r,0) * V with U (s x s), V (t x t) random invertible (w.h.p.);
// generalized inverse K = V^{-1} diag(I_r,0)^T U^{-1}. To avoid inverses, build U,V as products of
// unit triangular matrices whose inverses are easy: use U = Lo*Up with explicit inverses.
Mat unitLower(int n,Mat&inv){Mat a=id(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++)a[i][j]=rand()%P;
 // inverse by forward substitution
 inv=id(n);for(int i=0;i<n;i++)for(int j=0;j<i;j++){ll s=0;for(int k=j;k<i;k++)s=(s+a[i][k]*inv[k][j])%P;inv[i][j]=md(-s);}return a;}
Mat transp(const Mat&a){Mat m=zero(a[0].size(),a.size());for(size_t i=0;i<a.size();i++)for(size_t j=0;j<a[0].size();j++)m[j][i]=a[i][j];return m;}
void mk(int s,int t,int r,Mat&L,Mat&K){Mat i1,i2,i3,i4;Mat l1=unitLower(s,i1),u1=transp(unitLower(s,i2));
 Mat l2=unitLower(t,i3),u2=transp(unitLower(t,i4));Mat U=mul(l1,u1),Ui=mul(transp(i2),i1);
 Mat V=mul(l2,u2),Vi=mul(transp(i4),i3);Mat D=zero(s,t),Dt=zero(t,s);for(int i=0;i<r;i++){D[i][i]=1;Dt[i][i]=1;}
 L=mul(mul(U,D),V);K=mul(mul(Vi,Dt),Ui);}
int main(){srand(12345);int bad=0,tests=0;
 for(int trial=0;trial<200;trial++){int s=2+rand()%6,t=2+rand()%6;int mn=s<t?s:t;int r=rand()%(mn+1),rp=rand()%(mn+1);
  Mat L,K,Lp,Kp;mk(s,t,r,L,K);mk(s,t,rp,Lp,Kp);
  // check generalized inverses
  if(add(mul(mul(L,K),L),L,-1)!=zero(s,t)||add(mul(mul(Lp,Kp),Lp),Lp,-1)!=zero(s,t)){printf("ginv fail\n");return 1;}
  Mat G=rnd(t,t),Gp=rnd(t,t),H=rnd(s,s),Hp=rnd(s,s);
  Mat R0=add(mul(Lp,G),mul(H,L),-1),A=add(mul(G,Gp),id(t),-1),Bp=add(mul(Hp,H),id(s),-1);
  Mat D1=add(mul(Lp,A),mul(R0,Gp),-1);D1=add(zero(s,t),D1,-1);// D1 = -L'A + R0 G'
  D1=add(mul(R0,Gp),mul(Lp,A),-1);
  ll first=md(tr(mul(mul(R0,K),Hp))+tr(mul(mul(L,K),Bp)));
  Mat LG=mul(Lp,G);
  ll second=md(tr(mul(mul(mul(mul(LG,K),Hp),D1),Kp))+tr(mul(mul(mul(mul(mul(LG,K),Bp),L),Gp),Kp))
     +tr(mul(mul(mul(mul(R0,K),L),Gp),Kp))-tr(mul(D1,Kp)));
  tests++; if(md(first-second)!=md(rp-r)){bad++;printf("mismatch s=%d t=%d r=%d r'=%d\n",s,t,r,rp);}
 }
 printf("certificate identity: %d/%d trials OK\n",tests-bad,tests);
 // onto-FPHP substitution: for a perfect matching x (m=n) check X X^T = I and X N = N' X.
 int okp=0;for(int trial=0;trial<50;trial++){int m=1+rand()%6,n=m;vector<int>perm(m);for(int i=0;i<m;i++)perm[i]=i;
  for(int i=m-1;i>0;i--){int j=rand()%(i+1);int tmp=perm[i];perm[i]=perm[j];perm[j]=tmp;}
  int D=m+n;Mat X=zero(D,D);for(int i=0;i<m;i++){int j=perm[i];X[i][m+j]=1;/*B_{ij}*/X[m+j][i]=1;/*A_{ji}*/}
  Mat N=zero(D,D),Np=zero(D,D);for(int i=0;i<m;i++)N[i][i]=1;for(int j=0;j<n;j++)Np[m+j][m+j]=1;
  bool ok=(mul(X,transp(X))==id(D))&&(mul(transp(X),X)==id(D))&&(mul(X,N)==mul(Np,X))&&(mul(mul(X,N),transp(X))==Np);
  okp+=ok;}
 printf("onto-FPHP substitution: %d/50 OK\n",okp);
 return bad!=0;}
