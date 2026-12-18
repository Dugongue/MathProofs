// Sanity check: alpha of strong powers of the complement of the Kneser graph K(n,k)
// (k-subsets, adjacent iff intersecting). Max clique in the distinguishability graph, Tomita-style coloring bound.
#include <bits/stdc++.h>
using namespace std;
const int MX=1024; typedef bitset<MX> B;
int N; vector<B> g; int best=0; long long nodes=0,LIM;
void expand(B P,int sz){
  if(++nodes>LIM) return;
  // greedy coloring
  vector<int> order,col; B U=P; int c=0;
  while(U.any()){ c++; B Q=U; while(Q.any()){int v=Q._Find_first(); Q.reset(v); Q&=~g[v]; U.reset(v); order.push_back(v); col.push_back(c);} }
  for(int i=(int)order.size()-1;i>=0;i--){
    if(sz+col[i]<=best) return;
    int v=order[i]; B NP=P&g[v];
    if(NP.none()){ if(sz+1>best){best=sz+1;fprintf(stderr,"best=%d\n",best);} }
    else expand(NP,sz+1);
    P.reset(v);
  }
}
int main(int argc,char**argv){
  int n=atoi(argv[1]),k=atoi(argv[2]),m=atoi(argv[3]); LIM=atoll(argv[4]);
  vector<int> sets; for(int s=0;s<(1<<n);s++) if(__builtin_popcount(s)==k) sets.push_back(s);
  int v=sets.size(); N=1; for(int i=0;i<m;i++)N*=v; if(N>MX){printf("too big %d\n",N);return 0;}
  g.assign(N,B());
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(x!=y){int a=x,b=y;bool d=false;for(int i=0;i<m;i++){if((sets[a%v]&sets[b%v])==0)d=true;a/=v;b/=v;} if(d)g[x].set(y);}
  B all; for(int i=0;i<N;i++)all.set(i);
  expand(all,0); printf("n=%d k=%d m=%d alpha>=%d nodes=%lld %s\n",n,k,m,best,nodes,nodes>LIM?"(incomplete)":"(exact)");
}
