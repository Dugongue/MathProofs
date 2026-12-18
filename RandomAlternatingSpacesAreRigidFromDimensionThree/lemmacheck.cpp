// Sanity checks (enumeration only) for the fixed-space lemmas of the alternating rigidity theorem.
// All matrices are built as P J P^{-1} with J a Jordan form with eigenvalues in F_p,
// so geometric data over F_p equal those over the algebraic closure.
// Checks:
//  (U) unipotent u: dim Fix(Lambda^2 u) <= (c(u)+N)/2 - s(u)
//  (K) every mu: dim ker(Lambda^2 R - mu) <= (c(R)+n)/2 ; if rho <= n/4 also <= (c(R)+n)/2 - s(R)
//  (T) for (R,T): codim Fix(Lambda^2R (x) T) >= max(m*delta, tau*U0), and >= tau*U0+(m-2tau)*delta if tau<=m/2
#include <cstdio>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;
typedef vector<vector<int>> Mat;
int P;
mt19937 rng(12345);
int md(long long a){a%=P; if(a<0)a+=P; return (int)a;}
int inv(int a){int r=1,b=a,e=P-2; while(e){if(e&1)r=(long long)r*b%P; b=(long long)b*b%P; e>>=1;} return r;}
int rankOf(Mat A){int r=0,R=A.size(); if(!R)return 0; int C=A[0].size();
 for(int c=0;c<C&&r<R;c++){int piv=-1; for(int i=r;i<R;i++) if(A[i][c]){piv=i;break;} if(piv<0)continue; swap(A[piv],A[r]);
  int iv=inv(A[r][c]); for(int j=0;j<C;j++) A[r][j]=(long long)A[r][j]*iv%P;
  for(int i=0;i<R;i++) if(i!=r&&A[i][c]){int f=A[i][c]; for(int j=0;j<C;j++) A[i][j]=md(A[i][j]-(long long)f*A[r][j]);} r++;} return r;}
Mat mul(const Mat&A,const Mat&B){int n=A.size(),k=B.size(),m=B[0].size(); Mat C(n,vector<int>(m,0));
 for(int i=0;i<n;i++)for(int l=0;l<k;l++) if(A[i][l]) for(int j=0;j<m;j++) C[i][j]=(C[i][j]+(long long)A[i][l]*B[l][j])%P; return C;}
Mat ident(int n){Mat I(n,vector<int>(n,0)); for(int i=0;i<n;i++)I[i][i]=1; return I;}
bool invert(Mat A, Mat&Inv){int n=A.size(); Inv=ident(n);
 for(int c=0;c<n;c++){int piv=-1; for(int i=c;i<n;i++) if(A[i][c]){piv=i;break;} if(piv<0) return false; swap(A[piv],A[c]); swap(Inv[piv],Inv[c]);
  int iv=inv(A[c][c]); for(int j=0;j<n;j++){A[c][j]=(long long)A[c][j]*iv%P; Inv[c][j]=(long long)Inv[c][j]*iv%P;}
  for(int i=0;i<n;i++) if(i!=c&&A[i][c]){int f=A[i][c]; for(int j=0;j<n;j++){A[i][j]=md(A[i][j]-(long long)f*A[c][j]); Inv[i][j]=md(Inv[i][j]-(long long)f*Inv[c][j]);}}}
 return true;}
// random Jordan matrix with eigenvalues from a small random subset of F_p^*, then conjugate
Mat randMat(int n, bool unip){
 Mat J(n,vector<int>(n,0)); int nev = unip?1: 1+rng()%min(3,P-1); vector<int> evs; for(int i=0;i<nev;i++) evs.push_back(unip?1:1+rng()%(P-1));
 int i=0; int mode=rng()%3; while(i<n){int b; if(mode==0) b=1+rng()%2; else if(mode==1) b=1+rng()%(n-i); else b=1; if(rng()%4==0) b=1+rng()%(n-i); b=min(b,n-i);
  int ev=evs[rng()%nev]; for(int k=0;k<b;k++){J[i+k][i+k]=ev; if(k+1<b) J[i+k][i+k+1]=1;} i+=b;}
 Mat Pm,Pi; do{Pm.assign(n,vector<int>(n)); for(auto&r:Pm)for(auto&x:r)x=rng()%P;}while(!invert(Pm,Pi));
 return mul(mul(Pm,J),Pi);}
Mat wedge2(const Mat&R){int n=R.size(); vector<pair<int,int>> b; for(int i=0;i<n;i++)for(int j=i+1;j<n;j++) b.push_back({i,j}); int U=b.size(); Mat X(U,vector<int>(U,0));
 for(int c=0;c<U;c++){int i=b[c].first,j=b[c].second; for(int r=0;r<U;r++){int k=b[r].first,l=b[r].second; X[r][c]=md((long long)R[k][i]*R[l][j]-(long long)R[l][i]*R[k][j]);}} return X;}
int centDim(const Mat&R){int n=R.size(); Mat L(n*n,vector<int>(n*n,0)); // X -> RX - XR
 for(int a=0;a<n;a++)for(int b=0;b<n;b++){int col=a*n+b; for(int i=0;i<n;i++){ L[i*n+b][col]=md(L[i*n+b][col]+R[i][a]); L[a*n+i][col]=md(L[a*n+i][col]-R[b][i]);}}
 return n*n-rankOf(L);}
int kerDim(const Mat&X,int mu){Mat Y=X; for(int i=0;i<(int)Y.size();i++) Y[i][i]=md(Y[i][i]-mu); return X.size()-rankOf(Y);}
int sOf(const Mat&R){int s=0; for(int l=1;l<P;l++) s=max(s,kerDim(R,l)); return s;}
int main(){
 long long fails=0,tests=0,eqU=0;
 for(int p: {2,3,5}){P=p;
  for(int it=0;it<1500;it++){int N=1+rng()%7; Mat u=randMat(N,true); int c=centDim(u), s=sOf(u); int f=kerDim(wedge2(u),1); tests++; if(2*f>c+N-2*s){fails++; printf("U fail p=%d N=%d\n",p,N);} if(2*f==c+N-2*s) eqU++;}
  for(int it=0;it<1500;it++){int n=2+rng()%6; Mat R=randMat(n,false); int c=centDim(R), s=sOf(R), rho=n-s; Mat X=wedge2(R);
   for(int mu=1;mu<P;mu++){int K=kerDim(X,mu); tests++; if(2*K>c+n){fails++;printf("K1 fail\n");} if(4*rho<=n && n>=16 && 2*K>c+n-2*s){fails++;printf("K2 fail\n");} if(4*rho<=n && 2*K>c+n-2*s) printf("note: K2 violated at small n=%d (lemma needs n>=16)\n",n);}}
  for(int it=0;it<600;it++){int n=2+rng()%4, m=1+rng()%4; Mat R=randMat(n,false), T=randMat(m,false); Mat X=wedge2(R); int U=X.size();
   int Ks=0; for(int mu=1;mu<P;mu++) Ks=max(Ks,kerDim(X,mu)); int delta=U-Ks; int tau=m-sOf(T);
   // Kronecker X (x) T
   Mat Kr(U*m,vector<int>(U*m)); for(int a=0;a<U;a++)for(int b=0;b<U;b++)for(int i=0;i<m;i++)for(int j=0;j<m;j++) Kr[a*m+i][b*m+j]=(long long)X[a][b]*T[i][j]%P;
   int fix=kerDim(Kr,1); int codim=U*m-fix; tests++;
   int lb=max(m*delta,tau*U); if(2*tau<=m) lb=max(lb,tau*U+(m-2*tau)*delta);
   if(codim<lb){fails++; printf("T fail p=%d n=%d m=%d codim=%d lb=%d\n",p,n,m,codim,lb);} }
 }
 printf("tests=%lld fails=%lld unipotent-equality-cases=%lld\n",tests,fails,eqU);
}
