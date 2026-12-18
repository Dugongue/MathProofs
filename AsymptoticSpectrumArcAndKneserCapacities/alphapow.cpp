// Enumeration-only: independence number of strong powers of the complement of a Kneser graph K(n,k)
// (vertices k-subsets of [n], adjacent iff they intersect).  Usage: alphapow n k power [target]
// Simple branch and bound (greedy colouring bound, bitsets).
#include <bits/stdc++.h>
using namespace std;
typedef vector<uint64_t> BS;
int V,W; vector<BS> nonadj; // independent set in G = clique in complement
int best=0; vector<int> bestSet, cur;
static inline int popc(const BS&b){int c=0; for(auto w:b) c+=__builtin_popcountll(w); return c;}
long nodes=0; int target;
void expand(BS P){
  nodes++;
  // greedy colouring bound
  vector<int> order, col; {
    BS U=P; int c=0; while(popc(U)){ c++; BS Q=U; while(popc(Q)){ int v=-1; for(int i=0;i<W;i++) if(Q[i]){ v=i*64+__builtin_ctzll(Q[i]); break;}
        U[v/64]&=~(1ULL<<(v%64)); Q[v/64]&=~(1ULL<<(v%64)); for(int i=0;i<W;i++) Q[i]&=~nonadj[v][i]; order.push_back(v); col.push_back(c);} }
  }
  for(int i=(int)order.size()-1;i>=0;i--){
    if((int)cur.size()+col[i]<=best) return;
    int v=order[i]; cur.push_back(v); BS NP(W); for(int j=0;j<W;j++) NP[j]=P[j]&nonadj[v][j];
    if(popc(NP)==0){ if((int)cur.size()>best){best=cur.size(); bestSet=cur; fprintf(stderr,"best %d nodes %ld\n",best,nodes); if(best>=target) {exit(0);} } }
    else expand(NP);
    cur.pop_back(); P[v/64]&=~(1ULL<<(v%64));
  }
}
int main(int argc,char**argv){ int n=atoi(argv[1]),k=atoi(argv[2]),pw=atoi(argv[3]); target = argc>4?atoi(argv[4]):1<<30;
  vector<int> sets; for(int s=0;s<(1<<n);s++) if(__builtin_popcount(s)==k) sets.push_back(s);
  int b=sets.size(); V=1; for(int i=0;i<pw;i++) V*=b; W=(V+63)/64; nonadj.assign(V,BS(W,0));
  // u,v "distinguishable" (nonadjacent in strong power): some coordinate with disjoint sets
  for(int u=0;u<V;u++) for(int v=0;v<V;v++){ if(u==v) continue; int a=u,c=v; bool d=false; for(int i=0;i<pw;i++){ if((sets[a%b]&sets[c%b])==0){d=true;} a/=b;c/=b; } if(d) nonadj[u][v/64]|=1ULL<<(v%64); }
  BS P(W,0); for(int v=0;v<V;v++) P[v/64]|=1ULL<<(v%64);
  expand(P); printf("alpha = %d (nodes %ld)\n",best,nodes);
}
