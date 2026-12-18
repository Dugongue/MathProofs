// Search for a graph homomorphism G^n (+) K_1 -> M(G)^n, OR (co-normal) powers,
// distinguishability convention (edge = distinguishable). Tries every apex vertex of
// M(G)^n up to a cheap symmetry cut and searches G^n -> N(apex). Enumeration only.
// Usage: homsearch <graph> <n> [nodeLimit]
#include <bits/stdc++.h>
using namespace std;
int m,n; vector<vector<int>> A; // G adjacency
int M; vector<vector<int>> B; // M(G) adjacency, M=2m+1, vertices: a (layer0), m+a (layer1), 2m (z)
long long limit=20000000, nodes;
int NG, NW; vector<vector<int>> dg, dw; vector<vector<char>> adjG; // G^n adjacency
vector<int> cand; // candidate image vertices (neighbours of apex)
vector<vector<char>> adjW; // adjacency among candidates
vector<int> img; vector<vector<int>> nbrG;
bool advOK(int v,int c){ for(int u:nbrG[v]) if(img[u]>=0 && !adjW[c][img[u]]) return false; return true; }
bool rec(int k, vector<int>& order){
  if(k==NG) return true; if(++nodes>limit) return false;
  int v=order[k];
  for(int c=0;c<NW;c++) if(advOK(v,c)){ img[v]=c; if(rec(k+1,order)) return true; img[v]=-1; if(nodes>limit) return false;}
  return false;
}
int main(int argc,char**argv){
  string g=argv[1]; n=atoi(argv[2]); if(argc>3) limit=atoll(argv[3]);
  vector<pair<int,int>> E;
  if(g=="C5"){m=5;for(int i=0;i<5;i++)E.push_back({i,(i+1)%5});}
  else if(g=="P4"){m=4;E={{0,1},{1,2},{2,3}};}
  else if(g=="K2"){m=2;E={{0,1}};}
  else if(g=="K3"){m=3;E={{0,1},{1,2},{0,2}};}
  else if(g=="C7"){m=7;for(int i=0;i<7;i++)E.push_back({i,(i+1)%7});}
  A.assign(m,vector<int>(m,0)); for(auto e:E)A[e.first][e.second]=A[e.second][e.first]=1;
  M=2*m+1; B.assign(M,vector<int>(M,0));
  for(int a=0;a<m;a++)for(int b=0;b<m;b++) if(A[a][b]){B[a][b]=1;B[a][m+b]=B[m+b][a]=1;}
  for(int a=0;a<m;a++) B[2*m][m+a]=B[m+a][2*m]=1;
  NG=1; for(int i=0;i<n;i++) NG*=m; int NM=1; for(int i=0;i<n;i++) NM*=M;
  auto digs=[&](int x,int base){vector<int> d(n);for(int i=0;i<n;i++){d[i]=x%base;x/=base;}return d;};
  dg.resize(NG); for(int v=0;v<NG;v++) dg[v]=digs(v,m);
  vector<vector<int>> dm(NM); for(int v=0;v<NM;v++) dm[v]=digs(v,M);
  auto adjOR=[&](const vector<int>&x,const vector<int>&y,const vector<vector<int>>&Adj){for(int i=0;i<n;i++) if(Adj[x[i]][y[i]]) return true; return false;};
  nbrG.assign(NG,{});
  for(int v=0;v<NG;v++)for(int w=0;w<NG;w++) if(v!=w && adjOR(dg[v],dg[w],A)) nbrG[v].push_back(w);
  // order: BFS-ish by degree
  vector<int> order(NG); iota(order.begin(),order.end(),0);
  // greedy order: next vertex with most already-placed neighbours
  { vector<int> placed(NG,0),o; vector<int> sc(NG,0); for(int k=0;k<NG;k++){int b=-1;for(int v=0;v<NG;v++) if(!placed[v] && (b<0||sc[v]>sc[b])) b=v; placed[b]=1;o.push_back(b); for(int u:nbrG[b]) sc[u]++;} order=o; }
  // apex candidates: canonical by sorting digit multiset (cheap cut, coordinates symmetric)
  set<vector<int>> seen; int tried=0;
  vector<pair<int,int>> apexes; // (neighbourhood size, apex)
  for(int a=0;a<NM;a++){ vector<int> d=dm[a]; sort(d.begin(),d.end()); if(seen.count(d)) continue; seen.insert(d);
    int deg=0; for(int w=0;w<NM;w++) if(adjOR(dm[a],dm[w],B)) deg++; apexes.push_back({-deg,a}); }
  sort(apexes.begin(),apexes.end());
  for(auto [nd,a]:apexes){
    cand.clear(); for(int w=0;w<NM;w++) if(adjOR(dm[a],dm[w],B)) cand.push_back(w);
    NW=cand.size(); if(NW< (int)1) continue;
    adjW.assign(NW,vector<char>(NW,0)); for(int i=0;i<NW;i++)for(int j=0;j<NW;j++) adjW[i][j]=adjOR(dm[cand[i]],dm[cand[j]],B);
    img.assign(NG,-1); nodes=0; bool ok=rec(0,order); tried++;
    printf("apex digits:");for(int x:dm[a])printf(" %d",x);printf(" |N|=%d result=%s nodes=%lld\n",NW,ok?"FOUND":(nodes>limit?"ABORT":"NONE"),nodes);
    if(ok){ for(int v=0;v<NG;v++){for(int x:dg[v])printf("%d",x);printf("->");for(int x:dm[cand[img[v]]])printf("%d,",x);printf("  ");} printf("\n"); return 0;}
  }
}
