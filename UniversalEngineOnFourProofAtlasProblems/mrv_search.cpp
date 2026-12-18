// Forward-checking + MRV search for a proper non-clashing map psi on independent
// subsets of F_2^k \ {0} (|W| <= k-1 searched; |W| = k filled by the leftover).
// Requirement: for every independent B, W subset B -> psi(W)|_B injective.
// Usage: mrv_search k seed maxnodes
#include <bits/stdc++.h>
using namespace std;
int k, N, F;
vector<vector<int>> sets; unordered_map<long long,int> idOf;
vector<vector<int>> supers, subsOf;
vector<int> val; vector<unsigned> dom;
static inline int par(int x){return __builtin_parity(x);}
long long enc(const vector<int>& s){ long long e=0; for(int x: s) e=e*64+x; return e*8+s.size(); }
bool indep(const vector<int>& s){ vector<int> b; for(int v: s){int x=v; for(int y: b) x=min(x,x^y); if(!x) return false; b.push_back(x);} return true; }
void gen(vector<int>& cur,int st){ idOf[enc(cur)]=sets.size(); sets.push_back(cur); if((int)cur.size()==k) return;
  for(int p=st;p<=N;p++){cur.push_back(p); if(indep(cur)) gen(cur,p+1); cur.pop_back();}}
int pat(int f,const vector<int>& B){int m=0; for(size_t i=0;i<B.size();i++) if(par(f&B[i])) m|=1<<i; return m;}
vector<pair<int,unsigned>> trail;
long long nodes=0,maxNodes; mt19937 rng; int M;
bool searchable(int s){ return (int)sets[s].size()<k; }
// assign w=f; forward check. returns false on wipeout
bool assign(int w,int f){
  val[w]=f;
  for(int b: supers[w]){ const auto& B=sets[b]; int mine=pat(f,B);
    for(int s: subsOf[b]) if(s!=w){
      if(val[s]>=0){ if(pat(val[s],B)==mine) return false; continue; }
      if(!searchable(s)) continue;
      unsigned d=dom[s], nd=d;
      for(int g=0; g<F; g++) if((d>>g&1) && pat(g,B)==mine) nd&=~(1u<<g);
      if(nd!=d){ trail.push_back({s,d}); dom[s]=nd; if(!nd) return false; }
    }
    // top-level B (size k): proper subsets must leave a value; checked implicitly by injectivity of the 2^k-1 proper ones
  }
  return true;
}
bool dfs(){
  if(++nodes>maxNodes) return false;
  int best=-1,bc=99;
  for(int s=1;s<M;s++) if(searchable(s) && val[s]<0){ int c=__builtin_popcount(dom[s]); if(c<bc){bc=c;best=s; if(c<=1) break;} }
  if(best<0) return true;
  vector<int> vals; for(int g=0;g<F;g++) if(dom[best]>>g&1) vals.push_back(g); shuffle(vals.begin(),vals.end(),rng);
  for(int g: vals){ size_t tr=trail.size(); bool ok=assign(best,g); if(ok && dfs()) return true;
    while(trail.size()>tr){ dom[trail.back().first]=trail.back().second; trail.pop_back(); } val[best]=-1; if(nodes>maxNodes) return false; }
  return false;
}
int main(int argc,char**argv){ k=atoi(argv[1]); rng.seed(atoi(argv[2])); maxNodes=atoll(argv[3]); N=(1<<k)-1; F=1<<k;
  vector<int> cur; gen(cur,1); M=sets.size(); supers.assign(M,{}); subsOf.assign(M,{});
  for(int b=0;b<M;b++){ const auto& B=sets[b]; int m=B.size(); for(int mask=0;mask<(1<<m);mask++){ vector<int> s; for(int i=0;i<m;i++) if(mask>>i&1) s.push_back(B[i]); int id=idOf[enc(s)]; subsOf[b].push_back(id); supers[id].push_back(b);} }
  val.assign(M,-1); dom.assign(M,(F==32?0xFFFFFFFFu:((1u<<F)-1)));
  // empty set has value 0; singletons must have psi(p)(p)=1 (forced by B={p})
  if(!assign(0,0)){ puts("init fail"); return 0; }
  bool r=dfs();
  if(!r){ printf("k=%d seed=%s: no solution within %lld nodes\n",k,argv[2],nodes); return 0; }
  for(int s=1;s<M;s++) if((int)sets[s].size()==k){ set<int> used; for(int t: subsOf[s]) if(t!=s) used.insert(pat(val[t],sets[s])); for(int g=0;g<F;g++) if(!used.count(pat(g,sets[s]))){ val[s]=g; break; } }
  bool good=true; for(int b=0;b<M;b++){ set<int> seen; for(int t: subsOf[b]) seen.insert(pat(val[t],sets[b])); if((int)seen.size()!=(1<<sets[b].size())) good=false; }
  printf("k=%d seed=%s FOUND, full verification over all %d independent sets: %s, nodes=%lld\n",k,argv[2],M,good?"PASS":"FAIL",nodes);
  FILE* out=fopen(("psi_k"+to_string(k)+".txt").c_str(),"w");
  for(int s=0;s<M;s++){ fprintf(out,"{"); for(int x: sets[s]) fprintf(out," %d",x); fprintf(out," } -> %d\n",val[s]); } fclose(out);
}
