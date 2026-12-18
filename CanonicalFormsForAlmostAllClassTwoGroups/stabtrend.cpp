// Frequency of F_2-stable alternating triples (even n) via Krylov criterion, n = 6..12.
// Stable & crank-full  <=>  some M = B1 + t B2 (t in F_{2^k}) invertible and every nonzero v in F_2^n is cyclic.
// g++ -O2 -std=c++17 stabtrend.cpp -o stabtrend
#include <bits/stdc++.h>
using namespace std;
typedef uint8_t g; const int K=4; const int POLY=0x13; // F_16 = F_2[x]/(x^4+x+1), Q=16 > n/2 for n<=12
g MUL[16][16], INV[16];
g gm(g a,g b){ g r=0; while(b){ if(b&1) r^=a; b>>=1; a<<=1; if(a&16) a^=POLY; } return r; }
int n; mt19937_64 rng(7);
typedef vector<vector<g>> M;
M randAlt(){ M A(n,vector<g>(n,0)); for(int i=0;i<n;i++) for(int j=i+1;j<n;j++) if(rng()&1) A[i][j]=A[j][i]=1; return A; }
bool inv(M A, M&R){ R.assign(n,vector<g>(n,0)); for(int i=0;i<n;i++) R[i][i]=1;
  for(int c=0;c<n;c++){ int p=-1; for(int r=c;r<n;r++) if(A[r][c]){p=r;break;} if(p<0) return false; swap(A[c],A[p]); swap(R[c],R[p]); g iv=INV[A[c][c]];
    for(int j=0;j<n;j++){A[c][j]=MUL[A[c][j]][iv]; R[c][j]=MUL[R[c][j]][iv];}
    for(int r=0;r<n;r++) if(r!=c&&A[r][c]){ g f=A[r][c]; for(int j=0;j<n;j++){A[r][j]^=MUL[f][A[c][j]]; R[r][j]^=MUL[f][R[c][j]];}}} return true; }
M mul(const M&X,const M&Y){ M Z(n,vector<g>(n,0)); for(int i=0;i<n;i++) for(int k=0;k<n;k++) if(X[i][k]) for(int j=0;j<n;j++) Z[i][j]^=MUL[X[i][k]][Y[k][j]]; return Z; }
int krylovDim(const vector<M>&X, int v){ vector<vector<g>> ech; vector<int> pc; deque<vector<g>> q; vector<g> v0(n); for(int i=0;i<n;i++) v0[i]=(v>>i)&1; q.push_back(v0);
  while(!q.empty() && (int)ech.size()<n){ auto w=q.front(); q.pop_front(); auto r=w; for(size_t k=0;k<ech.size();k++) if(r[pc[k]]){ g f=r[pc[k]]; for(int j=0;j<n;j++) r[j]^=MUL[f][ech[k][j]]; }
    int p=-1; for(int j=0;j<n;j++) if(r[j]){p=j;break;} if(p<0) continue; g iv=INV[r[p]]; for(int j=0;j<n;j++) r[j]=MUL[r[j]][iv];
    for(size_t k=0;k<ech.size();k++) if(ech[k][p]){ g f=ech[k][p]; for(int j=0;j<n;j++) ech[k][j]^=MUL[f][r[j]]; }
    ech.push_back(r); pc.push_back(p);
    for(auto&Xj:X){ vector<g> y(n,0); for(int i=0;i<n;i++){ g s=0; for(int j=0;j<n;j++) s^=MUL[Xj[i][j]][w[j]]; y[i]=s;} q.push_back(y);} }
  return ech.size(); }
int main(){ for(int a=0;a<16;a++) for(int b=0;b<16;b++) MUL[a][b]=gm(a,b); for(int a=1;a<16;a++) for(int x=1;x<16;x++) if(MUL[a][x]==1) INV[a]=x;
  for(int nn: {6,8,10,12}){ n=nn; int T = (n<=8?400:(n==10?150:60)); int stab=0, nocrank=0;
    for(int it=0;it<T;it++){ M B1=randAlt(),B2=randAlt(),B3=randAlt(); M Mi; bool f=false;
      for(int t=0;t<16&&!f;t++){ M A=B1; for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(B2[i][j]) A[i][j]^=t; if(inv(A,Mi)) f=true; }
      if(!f){ nocrank++; continue; }
      vector<M> X={mul(Mi,B1),mul(Mi,B2),mul(Mi,B3)}; bool ok=true; for(int v=1;v<(1<<n)&&ok;v++) if(krylovDim(X,v)<n) ok=false; if(ok) stab++; }
    printf("n=%d q=2: stable&crank-full triples %d/%d (crank-deficient pencils %d)\n",n,stab,T,nocrank); fflush(stdout);
    // pairs: never stable
    int st2=0; for(int it=0;it<50;it++){ M B1=randAlt(),B2=randAlt(); M Mi; bool f=false; for(int t=0;t<16&&!f;t++){ M A=B1; for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(B2[i][j]) A[i][j]^=t; if(inv(A,Mi)) f=true; }
      if(!f) continue; vector<M> X={mul(Mi,B1),mul(Mi,B2)}; bool ok=true; for(int v=1;v<(1<<n)&&ok;v++) if(krylovDim(X,v)<n) ok=false; if(ok) st2++; }
    printf("n=%d pairs stable %d/50\n",n,st2); fflush(stdout); }
}
