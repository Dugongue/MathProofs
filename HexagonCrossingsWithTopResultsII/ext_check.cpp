// Sanity check (enumeration only) of the Ext formula for twisted dual numbers
//   Lambda = C[x; sigma]/(x^2),  C = path algebra of the d-Kronecker quiver,
//   sigma(alpha) = B alpha with B = A^{-1},
//   M = inflation of H_c, N = inflation of E_w,
// predicted: dim Ext^n(M,N) = [u_n = 0] + [u_{n-1} = 0]  (n >= 1),  dim Hom = [u_0 = 0],
// where u_m = w A^m c.  Arithmetic over F_P.  Projective resolutions are computed
// from projective covers built from the two vertex idempotents.
// Build: g++ -O2 -std=c++17 ext_check.cpp -o ext_check
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
static const ll P = 1000003;
ll md(ll a){ a%=P; if(a<0)a+=P; return a; }
ll pw(ll a, ll e){ ll r=1; a=md(a); while(e){ if(e&1) r=r*a%P; a=a*a%P; e>>=1;} return r; }
ll inv(ll a){ return pw(a,P-2); }
typedef vector<vector<ll>> Mat;
Mat zeros(int r,int c){ return Mat(r, vector<ll>(c,0)); }
Mat mul(const Mat&A,const Mat&B){ int r=A.size(), k=B.size(), c=k?B[0].size():0; Mat C=zeros(r,c);
  for(int i=0;i<r;i++) for(int t=0;t<k;t++){ ll a=A[i][t]; if(!a) continue; for(int j=0;j<c;j++) C[i][j]=(C[i][j]+a*B[t][j])%P; } return C; }
// row-reduce; returns rank, transforms in place to RREF
int rref(Mat &A, vector<int>*piv=nullptr){ int r=A.size(); if(!r) return 0; int c=A[0].size(); int row=0; if(piv) piv->clear();
  for(int col=0; col<c && row<r; col++){ int s=-1; for(int i=row;i<r;i++) if(A[i][col]){s=i;break;} if(s<0) continue; swap(A[s],A[row]);
    ll iv=inv(A[row][col]); for(int j=0;j<c;j++) A[row][j]=A[row][j]*iv%P;
    for(int i=0;i<r;i++) if(i!=row && A[i][col]){ ll f=A[i][col]; for(int j=0;j<c;j++) A[i][j]=md(A[i][j]-f*A[row][j]); }
    if(piv) piv->push_back(col); row++; }
  return row; }
int rnk(Mat A){ return rref(A); }
// null space of A (rows = equations, cols = unknowns): basis vectors as rows
Mat nullspace(Mat A, int ncols){ if(A.empty()){ Mat N=zeros(ncols,ncols); for(int i=0;i<ncols;i++) N[i][i]=1; return N; }
  vector<int> piv; int r=rref(A,&piv); vector<int> isp(ncols,-1); for(int i=0;i<r;i++) isp[piv[i]]=i; Mat N;
  for(int f=0; f<ncols; f++) if(isp[f]<0){ vector<ll> v(ncols,0); v[f]=1; for(int i=0;i<r;i++) v[piv[i]]=md(-A[i][f]); N.push_back(v);} return N; }

int d, dimC, dimL;
vector<vector<vector<ll>>> mulC; // mulC[a][b] = coefficient vector (dimC)
Mat sig; // sigma on C: sig[b] = coefficient row vector of sigma(basis b)
vector<vector<ll>> mulL(int a,int b){ return {}; }
// Lambda basis index: b + s*dimC, s in {0,1}
vector<ll> prodL(int a, int b){ // basis a * basis b
  int ca=a%dimC, sa=a/dimC, cb=b%dimC, sb=b/dimC; vector<ll> out(dimL,0);
  if(sa==1 && sb==1) return out;
  if(sa==0 && sb==0){ for(int t=0;t<dimC;t++) out[t]=mulC[ca][cb][t]; return out; }
  if(sa==0 && sb==1){ for(int t=0;t<dimC;t++) out[t+dimC]=mulC[ca][cb][t]; return out; }
  // sa==1, sb==0 : (ca x)(cb) = ca sigma(cb) x
  for(int u=0;u<dimC;u++){ ll s=sig[cb][u]; if(!s) continue; for(int t=0;t<dimC;t++) out[t+dimC]=(out[t+dimC]+s*mulC[ca][u][t])%P; }
  return out; }
vector<vector<vector<ll>>> tabL; // tabL[a][b]
struct Mod { int n; vector<Mat> act; }; // act[g]: n x n, row vector v -> v*act[g]

// right regular action matrix of basis g on Lambda (dimL x dimL): row a = a*g
Mat regact(int g){ Mat R=zeros(dimL,dimL); for(int a=0;a<dimL;a++) R[a]=tabL[a][g]; return R; }
vector<Mat> REG;

// submodule of free module Lambda^m given by basis rows W (each of length m*dimL): compute action
Mod submod(const Mat &W, int m){ Mod K; K.n=W.size(); K.act.assign(dimL, zeros(K.n,K.n)); if(K.n==0) return K;
  int D=m*dimL; // solve coefficients: for target vector t, find coeffs c with c*W=t. Use RREF of [W^T | I]? do via augmented system per vector
  // build matrix to express: we row reduce W with tracking
  Mat Aug=zeros(K.n, D+K.n); for(int i=0;i<K.n;i++){ for(int j=0;j<D;j++) Aug[i][j]=W[i][j]; Aug[i][D+i]=1; }
  vector<int> piv; // reduce only on first D columns
  int r=0; vector<int> pcols; for(int col=0; col<D && r<K.n; col++){ int s=-1; for(int i=r;i<K.n;i++) if(Aug[i][col]){s=i;break;} if(s<0) continue; swap(Aug[s],Aug[r]); ll iv=inv(Aug[r][col]); for(auto &x:Aug[r]) x=x*iv%P; for(int i=0;i<K.n;i++) if(i!=r&&Aug[i][col]){ ll f=Aug[i][col]; for(int j=0;j<D+K.n;j++) Aug[i][j]=md(Aug[i][j]-f*Aug[r][j]); } pcols.push_back(col); r++; }
  assert(r==K.n);
  for(int g=0; g<dimL; g++){
    for(int i=0;i<K.n;i++){ // t = W[i] * g
      vector<ll> t(D,0); for(int blk=0; blk<m; blk++) for(int a=0;a<dimL;a++){ ll v=W[i][blk*dimL+a]; if(!v) continue; for(int b=0;b<dimL;b++) if(REG[g][a][b]) t[blk*dimL+b]=(t[blk*dimL+b]+v*REG[g][a][b])%P; }
      // coefficients in RREF basis: coef_j = t[pcols[j]]; then convert back with Aug right block
      vector<ll> c(K.n,0); for(int j=0;j<K.n;j++){ ll cj=t[pcols[j]]; if(!cj) continue; for(int q=0;q<K.n;q++) c[q]=(c[q]+cj*Aug[j][D+q])%P; }
      // verify
      vector<ll> chk(D,0); for(int q=0;q<K.n;q++) if(c[q]) for(int j=0;j<D;j++) chk[j]=(chk[j]+c[q]*W[q][j])%P; if(chk!=t){ fprintf(stderr,"not a submodule\n"); exit(1);}
      K.act[g][i]=c; } }
  return K; }

// Hom_Lambda(X,Y): basis of matrices F (X.n x Y.n) flattened
Mat homspace(const Mod&X,const Mod&Y){ int U=X.n*Y.n; Mat E; for(int g=0; g<dimL; g++){ // X.act[g]*F - F*Y.act[g] = 0
    for(int i=0;i<X.n;i++) for(int j=0;j<Y.n;j++){ vector<ll> row(U,0); for(int k=0;k<X.n;k++) if(X.act[g][i][k]) row[k*Y.n+j]=(row[k*Y.n+j]+X.act[g][i][k])%P; for(int k=0;k<Y.n;k++) if(Y.act[g][k][j]) row[i*Y.n+k]=md(row[i*Y.n+k]-Y.act[g][k][j]); bool nz=false; for(ll v:row) if(v){nz=true;break;} if(nz) E.push_back(row);} }
  return nullspace(E,U); }

int idx_e1=0, idx_e2=1;
// projective cover data: returns (P as submodule of Lambda^m basis rows, m, map P->Y matrix rows), and kernel
struct Step { Mat Pbasis; int m; Mod Pm; Mod K; Mat Kin; };
Step cover(const Mod &Y){
  // rad basis: alpha_i (s=0) and all s=1
  vector<int> rad; for(int i=2;i<dimC;i++) rad.push_back(i); for(int b=0;b<dimC;b++) rad.push_back(b+dimC);
  Mat YR; for(int k=0;k<Y.n;k++) for(int r: rad){ vector<ll> v(Y.n,0); for(int j=0;j<Y.n;j++) v[j]=(k<Y.n? Y.act[r][k][j]:0); YR.push_back(v);}
  // generators
  vector<pair<int,vector<ll>>> gens; Mat span=YR; int base=rnk(span);
  for(int vtx=0; vtx<2; vtx++){ int e = vtx==0?idx_e1:idx_e2; for(int k=0;k<Y.n;k++){ vector<ll> v=Y.act[e][k]; Mat t=span; t.push_back(v); int rr=rnk(t); if(rr>base){ span=t; base=rr; gens.push_back({e,v}); } } }
  int m=gens.size(); int D=m*dimL;
  // P = sum e_i Lambda in block
  Mat Pb; for(int q=0;q<m;q++){ int e=gens[q].first; Mat blk; for(int b=0;b<dimL;b++){ vector<ll> v(D,0); for(int t=0;t<dimL;t++) v[q*dimL+t]=tabL[e][b][t]; blk.push_back(v);} rref(blk); for(auto&r:blk){ bool nz=false; for(ll x:r) if(x){nz=true;break;} if(nz) Pb.push_back(r);} }
  // map Lambda^m -> Y: (q, basis t) -> gens[q].v * act[t]
  auto img=[&](const vector<ll>&v){ vector<ll> o(Y.n,0); for(int q=0;q<m;q++) for(int t=0;t<dimL;t++){ ll c=v[q*dimL+t]; if(!c) continue; vector<ll> gv=gens[q].second; for(int j=0;j<Y.n;j++){ ll s=0; for(int k=0;k<Y.n;k++) s=(s+gv[k]*Y.act[t][k][j])%P; o[j]=(o[j]+c*s)%P; } } return o; };
  int np=Pb.size(); Mat Mp=zeros(Y.n, np); for(int i=0;i<np;i++){ auto o=img(Pb[i]); for(int j=0;j<Y.n;j++) Mp[j][i]=o[j]; }
  if(rnk(Mp)!=Y.n){ fprintf(stderr,"cover not surjective\n"); exit(1);}
  Mat ker=nullspace(Mp,np); // coefficient vectors over Pb
  Mat Kb; for(auto&c:ker){ vector<ll> v(D,0); for(int i=0;i<np;i++) if(c[i]) for(int j=0;j<D;j++) v[j]=(v[j]+c[i]*Pb[i][j])%P; Kb.push_back(v);}
  Step S; S.Pbasis=Pb; S.m=m; S.Pm=submod(Pb,m); S.K=submod(Kb,m); S.Kin=ker; return S; }

Mod repmod(int n1,int n2,const vector<Mat>&phi){ // C-module rows: first n1 coords vertex1, then n2 vertex2; phi[i]: n1 x n2
  Mod Y; Y.n=n1+n2; Y.act.assign(dimL, zeros(Y.n,Y.n));
  for(int k=0;k<n1;k++) Y.act[idx_e1][k][k]=1; for(int k=0;k<n2;k++) Y.act[idx_e2][n1+k][n1+k]=1;
  for(int i=0;i<d;i++) for(int a=0;a<n1;a++) for(int b=0;b<n2;b++) Y.act[2+i][a][n1+b]=phi[i][a][b];
  return Y; }

int main(int argc,char**argv){
  mt19937_64 rng(12345); int fails=0, tests=0;
  for(int D=2; D<=4; D++){
    d=D; dimC=d+2; dimL=2*dimC;
    mulC.assign(dimC, vector<vector<ll>>(dimC, vector<ll>(dimC,0)));
    mulC[0][0][0]=1; mulC[1][1][1]=1; for(int i=2;i<dimC;i++){ mulC[0][i][i]=1; mulC[i][1][i]=1; }
    for(int trial=0; trial<6; trial++){
      // random invertible A
      Mat A; do{ A=zeros(d,d); for(auto&r:A) for(auto&x:r) x=rng()%P; } while(rnk(A)<d);
      // B = A^{-1}
      Mat Aug=zeros(d,2*d); for(int i=0;i<d;i++){ for(int j=0;j<d;j++) Aug[i][j]=A[i][j]; Aug[i][d+i]=1; } rref(Aug); Mat Bm=zeros(d,d); for(int i=0;i<d;i++) for(int j=0;j<d;j++) Bm[i][j]=Aug[i][d+j];
      // sigma(alpha_i) = sum_j Bm[j][i] alpha_j
      sig=zeros(dimC,dimC); sig[0][0]=1; sig[1][1]=1; for(int i=0;i<d;i++) for(int j=0;j<d;j++) sig[2+i][2+j]=Bm[j][i];
      tabL.assign(dimL, vector<vector<ll>>(dimL)); for(int a=0;a<dimL;a++) for(int b=0;b<dimL;b++) tabL[a][b]=prodL(a,b);
      // associativity check
      for(int a=0;a<dimL;a++) for(int b=0;b<dimL;b++) for(int c=0;c<dimL;c++){ vector<ll> l(dimL,0), r(dimL,0); for(int t=0;t<dimL;t++){ if(tabL[a][b][t]) for(int s=0;s<dimL;s++) l[s]=(l[s]+tabL[a][b][t]*tabL[t][c][s])%P; if(tabL[b][c][t]) for(int s=0;s<dimL;s++) r[s]=(r[s]+tabL[b][c][t]*tabL[a][t][s])%P; } if(l!=r){ printf("assoc fail\n"); return 1;} }
      REG.clear(); for(int g=0; g<dimL; g++) REG.push_back(regact(g));
      vector<ll> c(d); for(auto&x:c) x=rng()%P; if(!c[0]) c[0]=1;
      int target = trial<5 ? trial : -1; // u_target = 0, or none
      // A^m c
      vector<vector<ll>> Amc(12, vector<ll>(d)); Amc[0]=c; for(int m=1;m<12;m++) for(int i=0;i<d;i++){ ll s=0; for(int j=0;j<d;j++) s=(s+A[i][j]*Amc[m-1][j])%P; Amc[m][i]=s; }
      vector<ll> w(d); for(auto&x:w) x=rng()%P;
      if(target>=0){ // make w . A^target c = 0
        ll s=0; for(int i=0;i<d;i++) s=(s+w[i]*Amc[target][i])%P; int j=0; while(!Amc[target][j]) j++; w[j]=md(w[j]-s*inv(Amc[target][j])); }
      vector<ll> u(12); for(int m=0;m<12;m++){ ll s=0; for(int i=0;i<d;i++) s=(s+w[i]*Amc[m][i])%P; u[m]=s; }
      // H_c : vertex1 dim 1, vertex2 = V/kc dim d-1
      int j0=0; while(!c[j0]) j0++; vector<int> keep; for(int j=0;j<d;j++) if(j!=j0) keep.push_back(j);
      vector<Mat> phiH(d, zeros(1,d-1)); for(int i=0;i<d;i++){ if(i!=j0){ int pos=find(keep.begin(),keep.end(),i)-keep.begin(); phiH[i][0][pos]=1; } else { for(int t=0;t<(int)keep.size();t++) phiH[i][0][t]=md(-c[keep[t]]*inv(c[j0])); } }
      Mod M=repmod(1,d-1,phiH);
      vector<Mat> phiE(d, zeros(1,1)); for(int i=0;i<d;i++) phiE[i][0][0]=w[i];
      Mod N=repmod(1,1,phiE);
      int NMAX = (d==4?5:6);
      printf("d=%d trial=%d zero of u at m=%d :", d, trial, target);
      int h0=homspace(M,N).size(); int pred0=(u[0]==0); tests++; if(h0!=pred0) fails++;
      printf(" Hom %d(%d)", h0, pred0);
      Mod cur=M;
      for(int n=1;n<=NMAX;n++){
        Step S=cover(cur); // 0 -> K -> P -> cur -> 0
        Mat HK=homspace(S.K,N); Mat HP=homspace(S.Pm,N);
        // restriction: F_K = Kin * F_P   (Kin: coefficients of K basis over P basis)
        Mat R; for(auto&fp:HP){ Mat F=zeros(S.Pm.n,N.n); for(int i=0;i<S.Pm.n;i++) for(int j=0;j<N.n;j++) F[i][j]=fp[i*N.n+j]; Mat G=mul(S.Kin,F); vector<ll> v; for(auto&r:G) for(ll x:r) v.push_back(x); R.push_back(v);}
        int ext = (int)HK.size() - (R.empty()?0:rnk(R));
        int pred=(u[n]==0)+(u[n-1]==0); tests++; if(ext!=pred) fails++;
        printf(" Ext%d=%d(%d)[dimOmega=%d]", n, ext, pred, S.K.n);
        cur=S.K; }
      printf("\n"); fflush(stdout);
    }
  }
  printf("tests=%d fails=%d\n", tests, fails);
  return fails?1:0; }
