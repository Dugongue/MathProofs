// Sanity checks for the Krylov-frame canonical form of alternating spaces over F_2.
// g++ -O2 -std=c++17 cfcheck.cpp -o cfcheck
// Extension field F_8 = F_2[x]/(x^3+x+1) plays the role of F_Q (Q = 8 > n/2 for n <= 8).
#include <bits/stdc++.h>
using namespace std;
typedef uint8_t g8;
static g8 MUL[8][8], INV[8];
static g8 gm(g8 a, g8 b){ g8 r=0; while(b){ if(b&1) r^=a; b>>=1; a<<=1; if(a&8) a^=0xB; } return r; }
int n, m;
mt19937_64 rng(12345);
struct Alt { uint16_t r[8]; };           // F_2 alternating matrix, row bitmasks
Alt randAlt(){ Alt A; memset(A.r,0,sizeof A.r); for(int i=0;i<n;i++) for(int j=i+1;j<n;j++) if(rng()&1){ A.r[i]|=1<<j; A.r[j]|=1<<i; } return A; }
Alt addA(const Alt&a,const Alt&b){ Alt c; for(int i=0;i<8;i++) c.r[i]=a.r[i]^b.r[i]; return c; }
static int par(unsigned x){ return __builtin_parity(x); }
// P given by columns p[j]; returns P^T A P
Alt congr(const Alt&A, const vector<uint16_t>&p){ Alt C; memset(C.r,0,sizeof C.r);
  for(int j=0;j<n;j++){ uint16_t Ap=0; for(int r=0;r<n;r++) if(par(A.r[r]&p[j])) Ap|=1<<r;
    for(int i=0;i<n;i++) if(par(p[i]&Ap)) C.r[i]|=1<<j; } return C; }
int rankF2(vector<uint64_t> v){ int rk=0; for(int b=63;b>=0;b--){ int piv=-1; for(int i=rk;i<(int)v.size();i++) if(v[i]>>b&1){piv=i;break;} if(piv<0) continue; swap(v[rk],v[piv]); for(int i=0;i<(int)v.size();i++) if(i!=rk && (v[i]>>b&1)) v[i]^=v[rk]; rk++; } return rk; }
vector<uint64_t> rref(vector<uint64_t> v){ int rk=0; for(int b=63;b>=0;b--){ int piv=-1; for(int i=rk;i<(int)v.size();i++) if(v[i]>>b&1){piv=i;break;} if(piv<0) continue; swap(v[rk],v[piv]); for(int i=0;i<(int)v.size();i++) if(i!=rk && (v[i]>>b&1)) v[i]^=v[rk]; rk++; } v.resize(rk); return v; }
uint64_t vecA(const Alt&A){ uint64_t x=0; int k=0; for(int i=0;i<n;i++) for(int j=i+1;j<n;j++,k++) if(A.r[i]>>j&1) x|=1ULL<<k; return x; }
typedef array<g8,8> GV; typedef array<GV,8> GMat; // over F_8
bool invert(GMat M, GMat&R){ for(int i=0;i<n;i++) for(int j=0;j<n;j++) R[i][j]=(i==j);
  for(int c=0;c<n;c++){ int piv=-1; for(int r=c;r<n;r++) if(M[r][c]){piv=r;break;} if(piv<0) return false;
    swap(M[c],M[piv]); swap(R[c],R[piv]); g8 iv=INV[M[c][c]];
    for(int j=0;j<n;j++){ M[c][j]=MUL[M[c][j]][iv]; R[c][j]=MUL[R[c][j]][iv]; }
    for(int r=0;r<n;r++) if(r!=c && M[r][c]){ g8 f=M[r][c]; for(int j=0;j<n;j++){ M[r][j]^=MUL[f][M[c][j]]; R[r][j]^=MUL[f][R[c][j]]; } } }
  return true; }
int rankG(GMat M){ int rk=0; for(int c=0;c<n;c++){ int piv=-1; for(int r=rk;r<n;r++) if(M[r][c]){piv=r;break;} if(piv<0) continue; swap(M[rk],M[piv]); g8 iv=INV[M[rk][c]]; for(int j=0;j<n;j++) M[rk][j]=MUL[M[rk][j]][iv]; for(int r=0;r<n;r++) if(r!=rk&&M[r][c]){ g8 f=M[r][c]; for(int j=0;j<n;j++) M[r][j]^=MUL[f][M[rk][j]]; } rk++; } return rk; }
GMat fromAlt(const Alt&A){ GMat M{}; for(int i=0;i<n;i++) for(int j=0;j<n;j++) M[i][j]=(A.r[i]>>j)&1; return M; }
GMat mulMA(const GMat&X,const GMat&Y){ GMat Z{}; for(int i=0;i<n;i++) for(int k=0;k<n;k++) if(X[i][k]) for(int j=0;j<n;j++) Z[i][j]^=MUL[X[i][k]][Y[k][j]]; return Z; }
GV mv(const GMat&X,const GV&v){ GV w{}; for(int i=0;i<n;i++){ g8 s=0; for(int j=0;j<n;j++) s^=MUL[X[i][j]][v[j]]; w[i]=s; } return w; }
// Krylov frame: returns false if the F_Q-span is not everything
bool krylovFrame(const vector<GMat>&X, uint16_t v, vector<uint16_t>&F){
  vector<GV> L; vector<GV> ech; vector<int> pc; // echelon for membership
  deque<GV> q; GV v0{}; for(int i=0;i<n;i++) v0[i]=(v>>i)&1; q.push_back(v0);
  while(!q.empty() && (int)L.size()<n){ GV w=q.front(); q.pop_front(); GV r=w;
    for(size_t k=0;k<ech.size();k++) if(r[pc[k]]){ g8 f=r[pc[k]]; for(int j=0;j<n;j++) r[j]^=MUL[f][ech[k][j]]; }
    int p=-1; for(int j=0;j<n;j++) if(r[j]){p=j;break;} if(p<0) continue;
    g8 iv=INV[r[p]]; for(int j=0;j<n;j++) r[j]=MUL[r[j]][iv];
    for(size_t k=0;k<ech.size();k++) if(ech[k][p]){ g8 f=ech[k][p]; for(int j=0;j<n;j++) ech[k][j]^=MUL[f][r[j]]; }
    ech.push_back(r); pc.push_back(p); L.push_back(w);
    for(auto&Xj:X) q.push_back(mv(Xj,w)); }
  if((int)L.size()<n) return false;
  F.clear(); vector<uint64_t> e; // greedy F_2 components
  for(auto&w:L) for(int b=0;b<3;b++){ uint16_t c=0; for(int i=0;i<n;i++) if(w[i]>>b&1) c|=1<<i;
      vector<uint64_t> t=e; t.push_back(c); if(rankF2(t)>(int)e.size()){ e.push_back(c); F.push_back(c); if((int)F.size()==n) return true; } }
  return false; }
// canonical form; returns empty if Ind(S) empty
vector<uint64_t> CF(const vector<Alt>&S, long long&nframes){
  int dim=S.size(); vector<Alt> el; for(int c=1;c<(1<<dim);c++){ Alt A; memset(A.r,0,sizeof A.r); for(int i=0;i<dim;i++) if(c>>i&1) A=addA(A,S[i]); el.push_back(A); }
  vector<int> code; for(int c=1;c<(1<<dim);c++) code.push_back(c);
  vector<uint64_t> best; nframes=0; bool odd=n&1;
  for(int a=0;a<(int)el.size();a++) for(int b=0;b<(int)el.size();b++) for(int c=0;c<(int)el.size();c++){
    int ca=code[a],cb=code[b],cc=code[c]; if(ca==cb||(ca^cb)==0||cc==ca||cc==cb||cc==(ca^cb)) continue;
    const Alt&B1=el[a],&B2=el[b],&B3=el[c];
    for(int t=0;t<8;t++) for(int phi=(odd?1:0); phi<(odd?(1<<n):1); phi++){
      GMat M=fromAlt(B1); for(int i=0;i<n;i++) for(int j=0;j<n;j++){ if(B2.r[i]>>j&1) M[i][j]^=t; if(odd && (phi>>i&1)&&(phi>>j&1)) M[i][j]^=1; }
      GMat Mi; if(!invert(M,Mi)) continue;
      vector<GMat> X={mulMA(Mi,fromAlt(B1)),mulMA(Mi,fromAlt(B2)),mulMA(Mi,fromAlt(B3))};
      if(odd){ GMat R{}; for(int i=0;i<n;i++) for(int j=0;j<n;j++) R[i][j]=((phi>>i)&1)&((phi>>j)&1); X.insert(X.begin(),mulMA(Mi,R)); }
      for(int v=1;v<(1<<n);v++){ vector<uint16_t> F; if(!krylovFrame(X,v,F)) continue; nframes++;
        vector<uint64_t> w; for(auto&A:S) w.push_back(vecA(congr(A,F))); w=rref(w);
        if(best.empty()||w<best) best=w; } } }
  return best; }
vector<uint16_t> randGL(){ while(true){ vector<uint16_t> p(n); vector<uint64_t> t; for(int i=0;i<n;i++){ p[i]=rng()&((1<<n)-1); t.push_back(p[i]); } if(rankF2(t)==n) return p; } }
// stability by brute force over subspaces (n<=7)
bool stableBF(const vector<Alt>&S){ int V=1<<n; set<vector<uint64_t>> seen; vector<vector<int>> bases; // BFS over subspaces via rref basis
  deque<vector<uint64_t>> q; q.push_back({}); seen.insert({});
  while(!q.empty()){ auto U=q.front(); q.pop_front(); int d=U.size();
    if(d>0 && d<n){ vector<uint64_t> img; for(auto u:U) for(auto&A:S){ uint64_t w=0; for(int r=0;r<n;r++) if(par(A.r[r]&(unsigned)u)) w|=1ULL<<r; img.push_back(w);} if(rankF2(img)<=d) return false; }
    if(d>=n-1) continue;
    for(int x=1;x<V;x++){ auto W=U; W.push_back(x); if(rankF2(W)==d) continue; W=rref(W); if(seen.insert(W).second) q.push_back(W);} }
  return true; }
int main(int argc,char**argv){ for(int a=0;a<8;a++) for(int b=0;b<8;b++) MUL[a][b]=gm(a,b); for(int a=1;a<8;a++) for(int x=1;x<8;x++) if(MUL[a][x]==1) INV[a]=x;
  if(argc>1){ // Part 4: larger m (including m = N-1, where rigidity fails)
    vector<pair<int,int>> cases={{4,4},{4,5},{6,4}};
    for(auto [nn,mm]:cases){ n=nn; m=mm; int ok=0,good=0; long long nf;
      for(int it=0;it<2;it++){ vector<Alt> S; while(true){ S.clear(); for(int i=0;i<m;i++) S.push_back(randAlt()); vector<uint64_t> t; for(auto&A:S) t.push_back(vecA(A)); if(rankF2(t)==m) break; }
        auto c1=CF(S,nf); if(c1.empty()) continue; good++; long long f1=nf;
        auto p=randGL(); vector<Alt> S2; for(auto&A:S) S2.push_back(congr(A,p)); swap(S2[0],S2[m-1]); S2[1]=addA(S2[1],S2[0]);
        auto c2=CF(S2,nf); if(c1==c2) ok++; printf("n=%d m=%d frames=%lld/%lld %s\n",n,m,f1,nf,c1==c2?"equal":"MISMATCH"); fflush(stdout); }
      printf("n=%d m=%d good %d/2 invariant %d\n",n,m,good,ok); }
    return 0; }
  // Part 1: canonical form invariance
  for(int nn: {4,5,6}){ n=nn; m=3; int good=0, ok=0, T=(nn==5?3:10); long long nf;
    for(int it=0;it<T;it++){ vector<Alt> S; while(true){ S={randAlt(),randAlt(),randAlt()}; vector<uint64_t> t; for(auto&A:S) t.push_back(vecA(A)); if(rankF2(t)==3) break; }
      auto c1=CF(S,nf); long long nf1=nf; if(c1.empty()){ printf("n=%d it=%d Ind empty\n",n,it); continue; } good++;
      auto p=randGL(); vector<Alt> S2; for(auto&A:S) S2.push_back(congr(A,p));
      // random basis change of the space
      vector<Alt> S3={addA(S2[0],S2[1]),S2[1],addA(addA(S2[2],S2[0]),S2[1])};
      auto c2=CF(S3,nf); if(c1==c2) ok++; else printf("MISMATCH n=%d it=%d\n",n,it);
      if(it<2) printf("n=%d it=%d frames=%lld\n",n,it,nf1); }
    printf("n=%d m=3: good %d/%d, invariant %d/%d\n",n,good,T,ok,good); fflush(stdout); }
  // Part 2: stability frequency, triples vs pairs (brute force over subspaces)
  for(int nn: {5,6}){ n=nn; int st3=0, st2=0, T=200;
    for(int it=0;it<T;it++){ vector<Alt> S={randAlt(),randAlt(),randAlt()}; if(stableBF(S)) st3++; vector<Alt> P={randAlt(),randAlt()}; if(stableBF(P)) st2++; }
    printf("n=%d stable triples %d/%d, stable pairs %d/%d\n",n,st3,T,st2,T); fflush(stdout); }
  // Part 3: pencil crank deficiency
  for(int nn: {4,5,6,7,8}){ n=nn; int bad=0, T=20000;
    for(int it=0;it<T;it++){ Alt A=randAlt(),B=randAlt(); int mx=0; for(int t=0;t<8;t++){ GMat M=fromAlt(A); for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(B.r[i]>>j&1) M[i][j]^=t; mx=max(mx,rankG(M)); }
      if(mx < n-(n&1)) bad++; }
    printf("n=%d pencils with generic rank < %d: %d/%d\n",n,n-(n&1),bad,T); }
  return 0; }
