// Sanity check only. Random tight supports in [n]^3: pick injective integer weights
// alpha, beta, gamma (values in [-W, W]), take S = {alpha+beta+gamma = 0}, take random
// subsets Phi of S, and test Lemma L:
//   for every phi in Phi there is a pair of modes {j, j'} with
//   nu(Phi minus triples sharing phi's coordinate in mode j or j') < nu(Phi).
#include <bits/stdc++.h>
using namespace std;
struct Cell{int c[3];};
int nuRec(const vector<Cell>& v, vector<int>& used, int start, int nlab){
  int best=0;
  for(int i=start;i<(int)v.size();i++){
    bool ok=true;
    for(int j=0;j<3;j++) if(used[j*nlab+v[i].c[j]]) ok=false;
    if(!ok) continue;
    for(int j=0;j<3;j++) used[j*nlab+v[i].c[j]]=1;
    best=max(best,1+nuRec(v,used,i+1,nlab));
    for(int j=0;j<3;j++) used[j*nlab+v[i].c[j]]=0;
  }
  return best;
}
int nu(const vector<Cell>& v,int nlab){ vector<int> used(3*nlab,0); return nuRec(v,used,0,nlab);}
int main(int argc,char**argv){
  int n=atoi(argv[1]), W=atoi(argv[2]); long long trials=atoll(argv[3]); int maxsz=atoi(argv[4]);
  mt19937_64 rng(12345+n*7+W);
  long long fails=0,tested=0; map<int,long long> byNu;
  for(long long t=0;t<trials;t++){
    vector<int> a(n),b(n),g(n);
    auto pick=[&](vector<int>&x){ set<int> s; for(int i=0;i<n;i++){int v; do{v=(int)(rng()%(2*W+1))-W;}while(s.count(v)); s.insert(v); x[i]=v;} };
    pick(a);pick(b);pick(g);
    vector<Cell> S;
    for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++) if(a[x]+b[y]+g[z]==0) S.push_back({{x,y,z}});
    if(S.size()<3) continue;
    shuffle(S.begin(),S.end(),rng);
    int sz=min((int)S.size(), 3+(int)(rng()%(maxsz-2)));
    vector<Cell> P(S.begin(),S.begin()+sz);
    int v=nu(P,n); tested++; byNu[v]++;
    for(auto& f:P){
      bool some=false; int pr[3][2]={{0,1},{0,2},{1,2}};
      for(auto&p:pr){
        vector<Cell> Q; for(auto&h:P) if(h.c[p[0]]!=f.c[p[0]]&&h.c[p[1]]!=f.c[p[1]]) Q.push_back(h);
        if(nu(Q,n)<v){some=true;break;}
      }
      if(!some){fails++; if(fails<=3){printf("FAIL nu=%d:",v); for(auto&h:P) printf(" %d%d%d",h.c[0],h.c[1],h.c[2]); printf(" phi=%d%d%d\n",f.c[0],f.c[1],f.c[2]);} break;}
    }
  }
  printf("n=%d W=%d tested %lld fails %lld\n",n,W,tested,fails);
  for(auto&kv:byNu) printf(" nu=%d: %lld\n",kv.first,kv.second);
}
