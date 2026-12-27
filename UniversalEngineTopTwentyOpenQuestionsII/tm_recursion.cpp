// Sanity check only (not part of any proof).
// For tight supports Phi in [n]^3 (n = 3, 4), compare
//   nu(Phi)  = max set of triples pairwise distinct in all coordinates
//   R(Phi)   = 1 + max_{phi in Phi} min_{pair of modes} R(Phi minus triples sharing phi's
//              coordinate in either mode of the pair),  R(empty) = 0.
// Also test the one-step lemma: for every phi some pair drops nu.
#include <bits/stdc++.h>
using namespace std;
int n;
vector<array<int,3>> cells;
unordered_map<unsigned long long,int> memoNu, memoR;
int nu(unsigned long long m){
  if(!m) return 0;
  auto it=memoNu.find(m); if(it!=memoNu.end()) return it->second;
  int f=__builtin_ctzll(m);
  unsigned long long rest=m&~(1ULL<<f);
  int best=nu(rest);
  unsigned long long keep=0;
  for(unsigned long long r=rest;r;r&=r-1){int g=__builtin_ctzll(r);
    if(cells[g][0]!=cells[f][0]&&cells[g][1]!=cells[f][1]&&cells[g][2]!=cells[f][2]) keep|=1ULL<<g;}
  best=max(best,1+nu(keep));
  return memoNu[m]=best;
}
unsigned long long killpair(unsigned long long m,int f,int a,int b){
  unsigned long long out=0;
  for(unsigned long long r=m;r;r&=r-1){int g=__builtin_ctzll(r);
    if(cells[g][a]!=cells[f][a]&&cells[g][b]!=cells[f][b]) out|=1ULL<<g;}
  return out;
}
int R(unsigned long long m){
  if(!m) return 0;
  auto it=memoR.find(m); if(it!=memoR.end()) return it->second;
  int best=0;
  for(unsigned long long r=m;r;r&=r-1){int f=__builtin_ctzll(r);
    int mn=INT_MAX; int pr[3][2]={{0,1},{0,2},{1,2}};
    for(auto&p:pr) mn=min(mn,R(killpair(m,f,p[0],p[1])));
    best=max(best,1+mn);}
  return memoR[m]=best;
}
int main(int argc,char**argv){
  n=atoi(argv[1]); int W=atoi(argv[2]);
  for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++)cells.push_back({x,y,z});
  set<unsigned long long> S;
  vector<int> vals; for(int v=-W;v<=W;v++) vals.push_back(v);
  // injective alpha,beta,gamma with alpha(0)=beta(0)=0 (shift invariance)
  vector<vector<int>> inj;
  function<void(vector<int>&)> gen=[&](vector<int>&cur){
    if((int)cur.size()==n){inj.push_back(cur);return;}
    for(int v:vals){ if(find(cur.begin(),cur.end(),v)!=cur.end()) continue; cur.push_back(v); gen(cur); cur.pop_back();}
  };
  vector<int> c; gen(c);
  for(auto&a:inj) if(a[0]==0) for(auto&b:inj) if(b[0]==0) for(auto&g:inj){
    unsigned long long m=0;
    for(int i=0;i<(int)cells.size();i++) if(a[cells[i][0]]+b[cells[i][1]]+g[cells[i][2]]==0) m|=1ULL<<i;
    if(m) S.insert(m);
  }
  // keep maximal ones
  vector<unsigned long long> maxi;
  for(auto m:S){bool ok=true; for(auto m2:S) if(m2!=m && (m&m2)==m){ok=false;break;} if(ok) maxi.push_back(m);}
  printf("n=%d W=%d tight-maximal sets: %zu\n",n,W,maxi.size());
  long long tested=0,lemmaFail=0,recFail=0;
  for(auto M:maxi){
    vector<int> bits; for(int i=0;i<64;i++) if(M>>i&1) bits.push_back(i);
    int k=bits.size();
    for(unsigned long long s=1;s<(1ULL<<k);s++){
      unsigned long long m=0; for(int j=0;j<k;j++) if(s>>j&1) m|=1ULL<<bits[j];
      tested++;
      int v=nu(m);
      // lemma
      bool lem=true;
      for(unsigned long long r=m;r;r&=r-1){int f=__builtin_ctzll(r);
        bool some=false; int pr[3][2]={{0,1},{0,2},{1,2}};
        for(auto&p:pr) if(nu(killpair(m,f,p[0],p[1]))<v) some=true;
        if(!some){lem=false;break;}}
      if(!lem) lemmaFail++;
      if(n==3){ if(R(m)>v){ recFail++; if(recFail<5){printf("rec fail mask %llx nu %d R %d\n",m,v,R(m));}}}
    }
    if(memoR.size()>4000000){memoR.clear();}
    if(memoNu.size()>8000000){memoNu.clear();}
  }
  printf("tested %lld lemmaFail %lld recFail %lld\n",tested,lemmaFail,recFail);
}
