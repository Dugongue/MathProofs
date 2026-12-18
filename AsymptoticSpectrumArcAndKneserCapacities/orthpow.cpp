// Enumeration-only.  X = integer vectors in R^3 with entries in [-B,B] (projective representatives).
// O = orthogonality graph on X.  For every maximal triangle-free subset Y of X (enumerated by
// randomized greedy, many seeds), let G = complement of O on Y (independent sets of G = sets of
// pairwise orthogonal vectors).  Haemers (Gram rank 3) gives alpha(G^n) <= 3^n.
// We test whether alpha(G^3) = 27 (a perfect code) by branch and bound with target 27.
// Usage: orthpow B seeds
#include <bits/stdc++.h>
using namespace std;
typedef vector<uint64_t> BS;
int V,W; vector<BS> nonadj; int best; vector<int> cur; long nodes; int target; long nodeCap;
static inline int popc(const BS&b){int c=0; for(auto w:b) c+=__builtin_popcountll(w); return c;}
bool expand(BS P){
  if(++nodes>nodeCap) return false;
  vector<int> order, col; { BS U=P; int c=0; while(popc(U)){ c++; BS Q=U; while(popc(Q)){ int v=-1; for(int i=0;i<W;i++) if(Q[i]){ v=i*64+__builtin_ctzll(Q[i]); break;}
        U[v/64]&=~(1ULL<<(v%64)); Q[v/64]&=~(1ULL<<(v%64)); for(int i=0;i<W;i++) Q[i]&=~nonadj[v][i]; order.push_back(v); col.push_back(c);} } }
  for(int i=(int)order.size()-1;i>=0;i--){
    if((int)cur.size()+col[i]<=best) return false;
    int v=order[i]; cur.push_back(v); BS NP(W); for(int j=0;j<W;j++) NP[j]=P[j]&nonadj[v][j];
    if(popc(NP)==0){ if((int)cur.size()>best){best=cur.size(); if(best>=target) return true;} }
    else if(expand(NP)) return true;
    cur.pop_back(); P[v/64]&=~(1ULL<<(v%64));
  }
  return false; }
int alphaPow(const vector<vector<char>>& sep1, int k, int pw, int tgt, long cap){ // sep1[a][b]: distinct & orthogonal
  V=1; for(int i=0;i<pw;i++) V*=k; W=(V+63)/64; nonadj.assign(V,BS(W,0));
  for(int u=0;u<V;u++) for(int v=0;v<V;v++){ if(u==v) continue; int a=u,c=v; bool d=false; for(int i=0;i<pw;i++){ if(sep1[a%k][c%k]) d=true; a/=k;c/=k;} if(d) nonadj[u][v/64]|=1ULL<<(v%64); }
  BS P(W,0); for(int v=0;v<V;v++) P[v/64]|=1ULL<<(v%64);
  best=0; cur.clear(); nodes=0; target=tgt; nodeCap=cap; expand(P); return best; }
int main(int argc,char**argv){ int B=atoi(argv[1]); int seeds=atoi(argv[2]);
  vector<array<int,3>> X;
  for(int a=-B;a<=B;a++)for(int b=-B;b<=B;b++)for(int c=-B;c<=B;c++){ if(!a&&!b&&!c) continue; int g=__gcd(__gcd(abs(a),abs(b)),abs(c)); if(g!=1) continue; // projective rep: first nonzero positive
      int f = a?a:(b?b:c); if(f<0) continue; X.push_back({a,b,c}); }
  int n=X.size(); fprintf(stderr,"points %d\n",n);
  vector<vector<char>> orth(n,vector<char>(n,0)); for(int i=0;i<n;i++)for(int j=0;j<n;j++) orth[i][j]= i!=j && X[i][0]*X[j][0]+X[i][1]*X[j][1]+X[i][2]*X[j][2]==0;
  mt19937 rng(1); set<vector<int>> seen;
  for(int s=0;s<seeds;s++){
    vector<int> perm(n); iota(perm.begin(),perm.end(),0); shuffle(perm.begin(),perm.end(),rng);
    vector<int> Y; for(int v:perm){ bool ok=true; for(size_t i=0;i<Y.size()&&ok;i++) for(size_t j=i+1;j<Y.size();j++) if(orth[v][Y[i]]&&orth[v][Y[j]]&&orth[Y[i]][Y[j]]){ok=false;break;} if(ok) Y.push_back(v);}
    sort(Y.begin(),Y.end()); if(seen.count(Y)) continue; seen.insert(Y);
    int k=Y.size(); vector<vector<char>> sep(k,vector<char>(k,0)); int ne=0; for(int i=0;i<k;i++)for(int j=0;j<k;j++){ sep[i][j]=orth[Y[i]][Y[j]]; ne+=sep[i][j]; }
    int a1=alphaPow(sep,k,1,3,1000000); int a2=alphaPow(sep,k,2,9,3000000);
    int a3 = (k<=13)? alphaPow(sep,k,3,27,20000000) : -1;
    printf("Y size %d edges %d alpha1 %d alpha2 %d alpha3>= %d\n",k,ne/2,a1,a2,a3); fflush(stdout);
  }
}
