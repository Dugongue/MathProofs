// General n x n matrix spaces over F_2: m=1 invertible frequency, m=2 singular-pencil frequency
// (semi-stability fails iff the pencil is singular), and m=2 / m=3 stability frequency via Krylov.
// g++ -O2 -std=c++17 semistable.cpp -o semistable
#include <bits/stdc++.h>
using namespace std;
typedef uint8_t g; const int POLY=0x13; g MUL[16][16], INV[16];
g gm(g a,g b){ g r=0; while(b){ if(b&1) r^=a; b>>=1; a<<=1; if(a&16) a^=POLY; } return r; }
int n; mt19937_64 rng(99); typedef vector<vector<g>> M;
M rnd(){ M A(n,vector<g>(n)); for(auto&r:A) for(auto&x:r) x=rng()&1; return A; }
int rk(M A){ int r=0; for(int c=0;c<n;c++){ int p=-1; for(int i=r;i<n;i++) if(A[i][c]){p=i;break;} if(p<0) continue; swap(A[r],A[p]); g iv=INV[A[r][c]]; for(auto&x:A[r]) x=MUL[x][iv]; for(int i=0;i<n;i++) if(i!=r&&A[i][c]){ g f=A[i][c]; for(int j=0;j<n;j++) A[i][j]^=MUL[f][A[r][j]]; } r++; } return r; }
bool inv(M A,M&R){ R.assign(n,vector<g>(n,0)); for(int i=0;i<n;i++) R[i][i]=1; for(int c=0;c<n;c++){ int p=-1; for(int r=c;r<n;r++) if(A[r][c]){p=r;break;} if(p<0) return false; swap(A[c],A[p]); swap(R[c],R[p]); g iv=INV[A[c][c]]; for(int j=0;j<n;j++){A[c][j]=MUL[A[c][j]][iv]; R[c][j]=MUL[R[c][j]][iv];} for(int r=0;r<n;r++) if(r!=c&&A[r][c]){ g f=A[r][c]; for(int j=0;j<n;j++){A[r][j]^=MUL[f][A[c][j]]; R[r][j]^=MUL[f][R[c][j]];}}} return true; }
M mul(const M&X,const M&Y){ M Z(n,vector<g>(n,0)); for(int i=0;i<n;i++) for(int k=0;k<n;k++) if(X[i][k]) for(int j=0;j<n;j++) Z[i][j]^=MUL[X[i][k]][Y[k][j]]; return Z; }
int kdim(const vector<M>&X,int v){ vector<vector<g>> e; vector<int> pc; deque<vector<g>> q; vector<g> v0(n); for(int i=0;i<n;i++) v0[i]=(v>>i)&1; q.push_back(v0);
  while(!q.empty()&&(int)e.size()<n){ auto w=q.front(); q.pop_front(); auto r=w; for(size_t k=0;k<e.size();k++) if(r[pc[k]]){ g f=r[pc[k]]; for(int j=0;j<n;j++) r[j]^=MUL[f][e[k][j]]; }
    int p=-1; for(int j=0;j<n;j++) if(r[j]){p=j;break;} if(p<0) continue; g iv=INV[r[p]]; for(auto&x:r) x=MUL[x][iv]; for(size_t k=0;k<e.size();k++) if(e[k][p]){ g f=e[k][p]; for(int j=0;j<n;j++) e[k][j]^=MUL[f][r[j]]; }
    e.push_back(r); pc.push_back(p); for(auto&Xj:X){ vector<g> y(n,0); for(int i=0;i<n;i++){ g s=0; for(int j=0;j<n;j++) s^=MUL[Xj[i][j]][w[j]]; y[i]=s;} q.push_back(y);} } return e.size(); }
int main(){ for(int a=0;a<16;a++) for(int b=0;b<16;b++) MUL[a][b]=gm(a,b); for(int a=1;a<16;a++) for(int x=1;x<16;x++) if(MUL[a][x]==1) INV[a]=x;
  for(int nn:{4,6,8,10}){ n=nn; int T=20000, inv1=0, sing2=0;
    for(int it=0;it<T;it++){ M A=rnd(),B=rnd(); if(rk(A)==n) inv1++; int mx=0; for(int t=0;t<16&&mx<n;t++){ M C=A; for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(B[i][j]) C[i][j]^=t; mx=max(mx,rk(C)); } if(mx<n) sing2++; }
    int T2=(n<=8?2000:300), st2=0, st3=0;
    for(int it=0;it<T2;it++){ for(int c=2;c<=3;c++){ vector<M> S; for(int i=0;i<c;i++) S.push_back(rnd()); M Mi; bool f=false; for(int t=0;t<16&&!f;t++){ M C=S[0]; for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(S[1][i][j]) C[i][j]^=t; if(inv(C,Mi)) f=true; }
        if(!f) continue; vector<M> X; for(auto&B:S) X.push_back(mul(Mi,B)); bool ok=true; for(int v=1;v<(1<<n)&&ok;v++) if(kdim(X,v)<n) ok=false; if(ok) (c==2?st2:st3)++; } }
    printf("n=%2d: m=1 invertible %.4f | m=2 singular pencil %.5f (bound n2^-n=%.5f) | stable m=2 %.4f (bound 2/n=%.3f) m=3 %.4f\n", n, inv1/(double)T, sing2/(double)T, n*pow(2,-n), st2/(double)T2, 2.0/n, st3/(double)T2); fflush(stdout); }
}
