// Finds and prints an independent set in the m-th strong power of the complement of Kneser K(n,k)
// (k-subsets of [n], confusable iff intersecting), then re-verifies it. Sanity/certificate only.
#include <bits/stdc++.h>
using namespace std;
const int MX=1024; typedef bitset<MX> B;
int N,v,m,target; vector<B> g; vector<int> path,bestp; long long nodes=0;
vector<int> sets;
bool expand(B P){
  if((int)path.size()>=target){bestp=path;return true;}
  if(++nodes>400000000) return false;
  vector<int> order,col; B U=P; int c=0;
  while(U.any()){ c++; B Q=U; while(Q.any()){int x=Q._Find_first(); Q.reset(x); Q&=~g[x]; U.reset(x); order.push_back(x); col.push_back(c);} }
  for(int i=(int)order.size()-1;i>=0;i--){
    if((int)path.size()+col[i]<target) return false;
    int x=order[i]; path.push_back(x); if(expand(P&g[x]))return true; path.pop_back(); P.reset(x);
  }
  return false;
}
int main(int argc,char**argv){
  int n=atoi(argv[1]),k=atoi(argv[2]); m=atoi(argv[3]); target=atoi(argv[4]);
  for(int s=0;s<(1<<n);s++) if(__builtin_popcount(s)==k) sets.push_back(s);
  v=sets.size(); N=1; for(int i=0;i<m;i++)N*=v;
  g.assign(N,B());
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(x!=y){int a=x,b=y;bool d=false;for(int i=0;i<m;i++){if((sets[a%v]&sets[b%v])==0)d=true;a/=v;b/=v;} if(d)g[x].set(y);}
  // start from the vertex 0 (symmetry)
  B all; for(int i=0;i<N;i++)all.set(i);
  path.push_back(0); bool ok=expand(all&g[0]);
  if(!ok){printf("not found (nodes=%lld)\n",nodes);return 0;}
  printf("found %d words:\n",(int)bestp.size());
  for(int x:bestp){int a=x; for(int i=0;i<m;i++){int s=sets[a%v];a/=v; printf("{"); for(int j=0;j<n;j++) if(s>>j&1) printf("%d",j+1); printf("} ");} printf("\n");}
  // verify
  bool good=true; for(size_t i=0;i<bestp.size();i++)for(size_t j=i+1;j<bestp.size();j++) if(!g[bestp[i]][bestp[j]]) good=false;
  printf("verified=%d\n",(int)good);
}
