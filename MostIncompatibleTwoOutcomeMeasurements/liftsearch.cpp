// Search for a lift assignment j: V(G)^n -> {0..n-1} such that
// whenever v != w, j(v)=j(w)=j, v_j ~ w_j and v_i ~= w_i (equal or nonadjacent) for all i != j,
// we have a contradiction (forbidden). Existence gives a homomorphism G^n (+) K_1 -> M(G)^n
// (OR power, distinguishability convention). Enumeration only.
// Usage: liftsearch <graphname> <n>
#include <bits/stdc++.h>
using namespace std;
int m, n; vector<vector<int>> adj; // adjacency (distinguishability)
long long N;
vector<vector<int>> dig; // digits
vector<vector<pair<int,int>>> conf; // conf[v] = list of (w, color) forbidden pairs
vector<int> col;
vector<vector<int>> cnt; // cnt[v][c] = number of neighbours w with col[w]==c conflicting on colour c
long long nodes=0;
bool solve(int assigned){
  if(assigned==N) return true;
  if(++nodes>50000000) return false;
  // pick unassigned vertex with fewest options
  int best=-1,bo=INT_MAX;
  for(int v=0;v<N;v++) if(col[v]<0){int o=0;for(int c=0;c<n;c++) if(!cnt[v][c]) o++; if(o<bo){bo=o;best=v; if(o==0) return false;}}
  int v=best;
  for(int c=0;c<n;c++) if(!cnt[v][c]){
    col[v]=c; for(auto&e:conf[v]) if(e.second==c) cnt[e.first][c]++;
    if(solve(assigned+1)) return true;
    for(auto&e:conf[v]) if(e.second==c) cnt[e.first][c]--; col[v]=-1;
  }
  return false;
}
int main(int argc,char**argv){
  string g=argv[1]; n=atoi(argv[2]);
  vector<pair<int,int>> E;
  if(g=="P3"){m=3;E={{0,1},{1,2}};}
  else if(g=="C5"){m=5;for(int i=0;i<5;i++)E.push_back({i,(i+1)%5});}
  else if(g=="K3"){m=3;E={{0,1},{1,2},{0,2}};}
  else if(g=="K2K1"){m=3;E={{0,1}};}
  else if(g=="P4"){m=4;E={{0,1},{1,2},{2,3}};}
  else if(g=="C4"){m=4;E={{0,1},{1,2},{2,3},{3,0}};}
  else if(g=="C7"){m=7;for(int i=0;i<7;i++)E.push_back({i,(i+1)%7});}
  else if(g=="C5c"){m=5;for(int i=0;i<5;i++)E.push_back({i,(i+2)%5});}
  adj.assign(m,vector<int>(m,0)); for(auto e:E){adj[e.first][e.second]=adj[e.second][e.first]=1;}
  N=1; for(int i=0;i<n;i++) N*=m;
  dig.assign(N,vector<int>(n)); for(long long v=0;v<N;v++){long long x=v;for(int i=0;i<n;i++){dig[v][i]=x%m;x/=m;}}
  conf.assign(N,{});
  long long nc=0;
  for(long long v=0;v<N;v++) for(long long w=v+1;w<N;w++){
    int adjc=-1, nadj=0;
    for(int i=0;i<n;i++) if(adj[dig[v][i]][dig[w][i]]){nadj++;adjc=i;}
    if(nadj==1){conf[v].push_back({(int)w,adjc});conf[w].push_back({(int)v,adjc});nc++;}
  }
  col.assign(N,-1); cnt.assign(N,vector<int>(n,0));
  bool ok=solve(0);
  printf("%s n=%d words=%lld conflicts=%lld result=%s nodes=%lld\n",g.c_str(),n,N,nc,ok?"FOUND":(nodes>50000000?"ABORT":"NONE"),nodes);
}
