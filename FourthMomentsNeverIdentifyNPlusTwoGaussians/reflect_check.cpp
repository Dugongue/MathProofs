// Sanity checks (enumeration only) for the covariance reflection of Gaussian mixtures.
// (1) For random parameters mod p with k >= n+2, the reflected mixture has the same
//     moment polynomials through degree four and differs from the original.
// (2) Rank of the Jacobian of the unnormalized moment map through degree four at a
//     random point mod p, to compare with the expected dimension k*m and the defect
//     binom(k-n-1,2).
// Build: g++ -O2 -std=c++17 reflect_check.cpp -o reflect_check
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <map>
#include <random>
using namespace std;
typedef long long ll;
static const ll P = 2147483629LL; // prime < 2^31
ll md(ll a){a%=P; if(a<0)a+=P; return a;}
ll mul(ll a,ll b){return (ll)((__int128)a*b%P);}
ll pw(ll a,ll e){ll r=1;a=md(a);while(e){if(e&1)r=mul(r,a);a=mul(a,a);e>>=1;}return r;}
ll inv(ll a){return pw(a,P-2);}

int n;
vector<vector<int>> mons; map<vector<int>,int> idx;
void gen(vector<int>&e,int i,int left){
  if(i==n){mons.push_back(e);return;}
  for(int a=0;a<=left;a++){e[i]=a;gen(e,i+1,left-a);} e[i]=0;}
typedef vector<ll> Poly;
Poly zero(){return Poly(mons.size(),0);}
int deg(const vector<int>&e){int s=0;for(int a:e)s+=a;return s;}
Poly pmul(const Poly&A,const Poly&B){
  Poly C=zero();
  for(size_t i=0;i<A.size();i++) if(A[i]) for(size_t j=0;j<B.size();j++) if(B[j]){
    if(deg(mons[i])+deg(mons[j])>4) continue;
    vector<int> e(n); for(int t=0;t<n;t++) e[t]=mons[i][t]+mons[j][t];
    int k=idx[e]; C[k]=md(C[k]+mul(A[i],B[j]));}
  return C;}
Poly padd(const Poly&A,const Poly&B,ll c=1){Poly C=A;for(size_t i=0;i<A.size();i++)C[i]=md(C[i]+mul(c,B[i]));return C;}
Poly lin(const vector<ll>&mu){Poly L=zero();for(int i=0;i<n;i++){vector<int>e(n,0);e[i]=1;L[idx[e]]=md(mu[i]);}return L;}
Poly quad(const vector<vector<ll>>&S){Poly Q=zero();for(int a=0;a<n;a++)for(int b=0;b<n;b++){vector<int>e(n,0);e[a]++;e[b]++;int k=idx[e];Q[k]=md(Q[k]+S[a][b]);}return Q;}
Poly one(){Poly O=zero();O[idx[vector<int>(n,0)]]=1;return O;}
// m = 1 + mu + (mu^2+S) + (mu^3+3 mu S) + (mu^4 + 6 mu^2 S + 3 S^2)
Poly gm(const Poly&mu,const Poly&S){
  Poly m2=pmul(mu,mu), m3=pmul(m2,mu), m4=pmul(m3,mu);
  Poly r=one(); r=padd(r,mu); r=padd(r,m2); r=padd(r,S); r=padd(r,m3); r=padd(r,pmul(mu,S),3);
  r=padd(r,m4); r=padd(r,pmul(m2,S),6); r=padd(r,pmul(S,S),3); return r;}

int rankmod(vector<vector<ll>> A){ // rows
  int R=A.size(), C=A[0].size(), r=0;
  for(int c=0;c<C&&r<R;c++){int p=-1;for(int i=r;i<R;i++)if(A[i][c]){p=i;break;}
    if(p<0)continue; swap(A[p],A[r]); ll iv=inv(A[r][c]);
    for(int j=c;j<C;j++)A[r][j]=mul(A[r][j],iv);
    for(int i=0;i<R;i++) if(i!=r&&A[i][c]){ll f=A[i][c]; for(int j=c;j<C;j++) A[i][j]=md(A[i][j]-mul(f,A[r][j]));}
    r++;}
  return r;}

int main(int argc,char**argv){
  n=atoi(argv[1]); int k=atoi(argv[2]); int mode=atoi(argv[3]); unsigned seed=argc>4?atoi(argv[4]):1;
  vector<int>e(n,0); gen(e,0,4); for(size_t i=0;i<mons.size();i++) idx[mons[i]]=i;
  mt19937_64 rng(seed); auto rnd=[&](){return (ll)(rng()%P);};
  vector<ll> w(k); vector<vector<ll>> mu(k,vector<ll>(n)); vector<vector<vector<ll>>> S(k,vector<vector<ll>>(n,vector<ll>(n)));
  for(int j=0;j<k;j++){w[j]=rnd(); for(int i=0;i<n;i++)mu[j][i]=rnd();
    for(int a=0;a<n;a++)for(int b=a;b<n;b++){S[j][a][b]=S[j][b][a]=rnd();}}
  if(mode==1){
    // f in kernel of the (n+1) x k matrix with columns w_j(1,mu_j): solve by elimination
    vector<vector<ll>> A(n+1,vector<ll>(k));
    for(int j=0;j<k;j++){A[0][j]=w[j]; for(int i=0;i<n;i++)A[i+1][j]=mul(w[j],mu[j][i]);}
    // row reduce, find kernel vector with free variable = last column
    int R=n+1; vector<int> piv; int r=0;
    for(int c=0;c<k&&r<R;c++){int p=-1;for(int i=r;i<R;i++)if(A[i][c]){p=i;break;} if(p<0)continue; swap(A[p],A[r]); ll iv=inv(A[r][c]);
      for(int j=0;j<k;j++)A[r][j]=mul(A[r][j],iv); for(int i=0;i<R;i++)if(i!=r&&A[i][c]){ll f=A[i][c];for(int j=0;j<k;j++)A[i][j]=md(A[i][j]-mul(f,A[r][j]));} piv.push_back(c); r++;}
    vector<ll> f(k,0); int freec=-1; for(int c=0;c<k;c++){bool isp=false;for(int q:piv)if(q==c)isp=true; if(!isp){freec=c;break;}}
    f[freec]=1; for(int i=0;i<r;i++) f[piv[i]]=md(-A[i][freec]);
    // check kernel
    ll s0=0; for(int j=0;j<k;j++) s0=md(s0+mul(w[j],f[j]));
    // G = -2 sum w f (Sigma + mu mu^T) / sum w f^2
    ll den=0; for(int j=0;j<k;j++) den=md(den+mul(w[j],mul(f[j],f[j])));
    vector<vector<ll>> G(n,vector<ll>(n,0));
    for(int j=0;j<k;j++) for(int a=0;a<n;a++)for(int b=0;b<n;b++) G[a][b]=md(G[a][b]+mul(mul(w[j],f[j]),md(S[j][a][b]+mul(mu[j][a],mu[j][b]))));
    ll c=md(mul(P-2,inv(den))); for(int a=0;a<n;a++)for(int b=0;b<n;b++)G[a][b]=mul(G[a][b],c);
    Poly T1=zero(),T2=zero(); int changed=0;
    for(int j=0;j<k;j++){
      vector<vector<ll>> S2=S[j]; for(int a=0;a<n;a++)for(int b=0;b<n;b++){S2[a][b]=md(S[j][a][b]+mul(f[j],G[a][b])); if(S2[a][b]!=S[j][a][b])changed=1;}
      Poly L=lin(mu[j]); T1=padd(T1,gm(L,quad(S[j])),w[j]); T2=padd(T2,gm(L,quad(S2)),w[j]);}
    int same=1; for(size_t i=0;i<T1.size();i++) if(T1[i]!=T2[i]) same=0;
    printf("n=%d k=%d kernel_ok=%d moments_equal_through_4=%d covariances_changed=%d\n",n,k,s0==0,same,changed);
  } else {
    // Jacobian columns of Phi = sum_j w_j gm(mu_j, Sigma_j), all k weights free
    vector<vector<ll>> cols;
    for(int j=0;j<k;j++){
      Poly L=lin(mu[j]), Q=quad(S[j]); Poly L2=pmul(L,L), L3=pmul(L2,L);
      cols.push_back(gm(L,Q));
      for(int i=0;i<n;i++){ vector<ll> ei(n,0); ei[i]=1; Poly X=lin(ei);
        Poly d=X; d=padd(d,pmul(L,X),2); d=padd(d,pmul(L2,X),3); d=padd(d,pmul(X,Q),3);
        d=padd(d,pmul(L3,X),4); d=padd(d,pmul(pmul(L,X),Q),12);
        for(auto&v:d)v=mul(v,w[j]); cols.push_back(d);}
      for(int a=0;a<n;a++)for(int b=a;b<n;b++){ vector<vector<ll>> E(n,vector<ll>(n,0)); E[a][b]=1; E[b][a]=1; if(a==b)E[a][a]=1; Poly Eq=quad(E);
        Poly d=Eq; d=padd(d,pmul(L,Eq),3); d=padd(d,pmul(L2,Eq),6); d=padd(d,pmul(Q,Eq),6);
        for(auto&v:d)v=mul(v,w[j]); cols.push_back(d);} }
    int m=(n+1)*(n+2)/2; int r=rankmod(cols);
    int N1=mons.size(); int t=k-n-1; int b= t>=2? t*(t-1)/2:0;
    printf("n=%d k=%d params(unnormalized)=k*m=%d ambient=%d rank=%d expected_min=%d graham_pred=%d\n",n,k,k*m,N1,r,min(k*m,N1),min(k*m-b,N1));
  }
}
