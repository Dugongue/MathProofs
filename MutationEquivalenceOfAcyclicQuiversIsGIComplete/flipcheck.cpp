// Sanity check (enumeration only): for small graphs, two acyclic orientations are
// connected by source flips  <=>  (eps1 - eps2)/2 is a coboundary (equal circulation
// on every cycle).  Also checks that the Z/M-cover digraph criterion with M = 2n+1
// agrees, by testing the potential condition modulo M.
// g++ -O2 -std=c++17 flipcheck.cpp -o flipcheck
#include <bits/stdc++.h>
using namespace std;
int n; vector<pair<int,int>> E;
bool acyclic(unsigned o){ // bit e set: E[e].first -> E[e].second, else reversed
  vector<int> indeg(n,0); vector<vector<int>> adj(n);
  for(size_t e=0;e<E.size();e++){int a=E[e].first,b=E[e].second; if(!(o>>e&1)) swap(a,b); adj[a].push_back(b); indeg[b]++;}
  queue<int> q; for(int i=0;i<n;i++) if(!indeg[i]) q.push(i); int c=0;
  while(!q.empty()){int v=q.front();q.pop();c++; for(int w:adj[v]) if(--indeg[w]==0) q.push(w);} return c==n;}
// potential test: exists f: V->Z (or Z/M) with d(x,y)=(eps1-eps2)(x,y)/2 = f(y)-f(x)
bool coboundary(unsigned o1,unsigned o2,int M){
  vector<vector<pair<int,int>>> adj(n);
  for(size_t e=0;e<E.size();e++){int a=E[e].first,b=E[e].second; int e1=(o1>>e&1)?1:-1, e2=(o2>>e&1)?1:-1; int d=(e1-e2)/2; adj[a].push_back({b,d}); adj[b].push_back({a,-d});}
  vector<long long> f(n,LLONG_MIN);
  for(int s=0;s<n;s++) if(f[s]==LLONG_MIN){ f[s]=0; queue<int> q; q.push(s);
    while(!q.empty()){int v=q.front();q.pop(); for(auto [w,d]:adj[v]){ long long t=f[v]+d; if(M) t=((t%M)+M)%M; if(f[w]==LLONG_MIN){f[w]=t;q.push(w);} else if(f[w]!=t) return false;}}}
  return true;}
int main(){
  vector<pair<string,vector<pair<int,int>>>> graphs;
  auto cyc=[&](int k){vector<pair<int,int>> e; for(int i=0;i<k;i++) e.push_back({i,(i+1)%k}); return e;};
  graphs.push_back({"C5",cyc(5)}); graphs.push_back({"C6",cyc(6)});
  {vector<pair<int,int>> e; for(int i=0;i<4;i++) for(int j=i+1;j<4;j++) e.push_back({i,j}); graphs.push_back({"K4",e});}
  {vector<pair<int,int>> e; for(int i=0;i<5;i++) for(int j=i+1;j<5;j++) e.push_back({i,j}); graphs.push_back({"K5",e});}
  {vector<pair<int,int>> e; for(int i=0;i<3;i++) for(int j=3;j<6;j++) e.push_back({i,j}); graphs.push_back({"K33",e});}
  {vector<pair<int,int>> e={{0,1},{1,2},{2,0},{3,4},{4,5},{5,3},{0,3},{1,4},{2,5}}; graphs.push_back({"prism",e});}
  {vector<pair<int,int>> e={{0,1},{1,2},{2,0},{3,4},{4,5}}; graphs.push_back({"C3+P3(disc)",e});}
  bool allok=true;
  for(auto& [name,ed]:graphs){
    E=ed; n=0; for(auto [a,b]:E) n=max(n,max(a,b)+1); int m=E.size(); int M=2*n+1;
    vector<unsigned> ac; for(unsigned o=0;o<(1u<<m);o++) if(acyclic(o)) ac.push_back(o);
    map<unsigned,int> cls; int nc=0;
    for(unsigned o:ac) if(!cls.count(o)){ queue<unsigned> q; q.push(o); cls[o]=nc;
      while(!q.empty()){unsigned u=q.front();q.pop();
        for(int v=0;v<n;v++){ bool src=true; unsigned w=u;
          for(int e=0;e<m;e++){int a=E[e].first,b=E[e].second; bool fw=u>>e&1; int from=fw?a:b; int to=fw?b:a;
            if(to==v) src=false; if(from==v||to==v) w^=(1u<<e);}
          if(src && !cls.count(w)){cls[w]=nc;q.push(w);} } }
      nc++; }
    long long bad=0;
    for(unsigned a:ac) for(unsigned b:ac){ bool same=cls[a]==cls[b]; bool z=coboundary(a,b,0), zm=coboundary(a,b,M); if(same!=z||z!=zm) bad++; }
    printf("%-12s n=%d m=%d acyclic=%zu classes=%d mismatches=%lld\n",name.c_str(),n,m,ac.size(),nc,bad);
    if(bad) allok=false; }
  printf(allok?"ALL OK\n":"FAIL\n"); }
