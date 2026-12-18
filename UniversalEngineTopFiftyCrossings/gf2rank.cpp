// Sanity check (enumeration only): tensor rank over GF(2) of the graph tensor
//   T_G = sum_i ((e_a+e_b) (x) f_i + e_b (x) z) (x) c_i
// for small graphs, compared with m + tau(G). Also expands the cover
// decomposition over the integers for random graphs and checks it is exact.
// Build: g++ -O2 -std=c++17 gf2rank.cpp -o gf2rank
#include <cstdio>
#include <cstdint>
#include <vector>
#include <random>
#include <string>
using namespace std;

struct G { string name; int N; vector<pair<int,int>> E; };

static int tauOf(const G& g){
  int best=g.N;
  for(int S=0;S<(1<<g.N);S++){
    bool ok=true; for(auto&e:g.E) if(!((S>>e.first)&1)&&!((S>>e.second)&1)){ok=false;break;}
    if(ok) best=min(best,__builtin_popcount(S));
  }
  return best;
}

// matrices N x (m+1) as bitmask, bit index v*(m+1)+col ; col m = z
static vector<uint32_t> R1; static vector<uint32_t> slices; static int target;
static bool reduces(const uint32_t* basis, uint32_t x){
  for(int b=31;b>=0;b--) if((x>>b)&1){ if(!basis[b]) return false; x^=basis[b]; }
  return x==0;
}
static bool dfs(int start,int left,uint32_t* basis){
  if(left==0){ for(uint32_t s:slices) if(!reduces(basis,s)) return false; return true; }
  for(size_t i=start;i<R1.size();i++){
    uint32_t nb[32]; for(int k=0;k<32;k++) nb[k]=basis[k];
    uint32_t x=R1[i]; bool indep=false;
    for(int b=31;b>=0;b--) if((x>>b)&1){ if(!nb[b]){nb[b]=x;indep=true;break;} x^=nb[b]; }
    if(!indep) continue; // a dependent element never helps a minimal spanning set
    if(dfs(i+1,left-1,nb)) return true;
  }
  return false;
}
static int gf2rank(const G& g){
  int m=g.E.size(), C=m+1;
  slices.clear(); R1.clear();
  for(int i=0;i<m;i++){
    int a=g.E[i].first,b=g.E[i].second; uint32_t M=0;
    M|=1u<<(a*C+i); M|=1u<<(b*C+i); M|=1u<<(b*C+m);
    slices.push_back(M);
  }
  for(int x=1;x<(1<<g.N);x++) for(int y=1;y<(1<<C);y++){
    uint32_t M=0; for(int v=0;v<g.N;v++) if((x>>v)&1) M|=(uint32_t)y<<(v*C);
    R1.push_back(M);
  }
  for(int r=m;;r++){ uint32_t basis[32]={0}; if(dfs(0,r,basis)) return r; }
}

// integer check of the cover decomposition
static bool coverDecompositionExact(const G& g, unsigned cover){
  int N=g.N,m=g.E.size(),C=m+1;
  vector<long long> T(N*C*m,0),S(N*C*m,0);
  auto id=[&](int v,int c,int k){return (v*C+c)*m+k;};
  for(int i=0;i<m;i++){int a=g.E[i].first,b=g.E[i].second;
    T[id(a,i,i)]++; T[id(b,i,i)]++; T[id(b,m,i)]++;}
  vector<vector<long long>> corr(N,vector<long long>(m,0)); int terms=0;
  for(int i=0;i<m;i++){int a=g.E[i].first,b=g.E[i].second;
    if((cover>>b)&1){ S[id(a,i,i)]++; S[id(b,i,i)]++; corr[b][i]+=1; }
    else { // (e_a+e_b)(f_i+z) c_i  - e_a z c_i
      for(int v:{a,b}) for(int c:{i,m}) S[id(v,c,i)]++;
      corr[a][i]-=1; }
    terms++;
  }
  for(int v=0;v<N;v++){ bool nz=false; for(int i=0;i<m;i++) if(corr[v][i]) nz=true;
    if(nz){ terms++; for(int i=0;i<m;i++) S[id(v,m,i)]+=corr[v][i]; } }
  return S==T && terms<=m+__builtin_popcount(cover);
}

int main(){
  vector<G> gs={
    {"P3",3,{{0,1},{1,2}}},
    {"triangle",3,{{0,1},{1,2},{2,0}}},
    {"star K13",4,{{0,1},{0,2},{0,3}}},
    {"P4",4,{{0,1},{1,2},{2,3}}},
    {"2K2",4,{{0,1},{2,3}}},
  };
  for(auto&g:gs){
    int t=tauOf(g), r=gf2rank(g);
    printf("%-10s N=%d m=%zu tau=%d  rank_GF2=%d  m+tau=%zu  %s\n",g.name.c_str(),g.N,g.E.size(),t,r,g.E.size()+t,(r==(int)g.E.size()+t)?"OK":"MISMATCH");
  }
  mt19937 rng(12345); int bad=0,tests=0;
  for(int it=0;it<2000;it++){
    G g; g.N=2+rng()%8; for(int a=0;a<g.N;a++) for(int b=a+1;b<g.N;b++) if(rng()%3==0){ if(rng()%2) g.E.push_back({a,b}); else g.E.push_back({b,a}); }
    if(g.E.empty()) continue;
    for(unsigned S=0;S<(1u<<g.N);S++){ bool ok=true; for(auto&e:g.E) if(!((S>>e.first)&1)&&!((S>>e.second)&1)) ok=false;
      if(ok){ tests++; if(!coverDecompositionExact(g,S)) bad++; } }
  }
  printf("cover decompositions checked: %d, failures: %d\n",tests,bad);
}
