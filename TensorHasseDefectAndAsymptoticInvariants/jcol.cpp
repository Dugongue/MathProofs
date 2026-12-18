// Sanity search: lift-coordinate assignment J for H^n (H given by edges); conflict pairs R_j.
#include <bits/stdc++.h>
using namespace std;
int V,n,W; vector<vector<int>> adjH; // adjH[u][v]=1 if adjacent
vector<vector<pair<int,int>>> nb; // nb[x] = list (y,j) with R_j(x,y)
vector<int> J; vector<vector<int>> dom; long long nodes=0;
bool dfs(int idx, vector<int>& ord){
  if(idx==(int)ord.size()) return true;
  if(++nodes>50000000) return false;
  int x=ord[idx];
  for(int j=0;j<n;j++){
    bool ok=true;
    for(auto&p:nb[x]) if(p.second==j && J[p.first]==j){ok=false;break;}
    if(!ok)continue;
    J[x]=j; if(dfs(idx+1,ord))return true; J[x]=-1;
  }
  return false;
}
int main(int argc,char**argv){
  V=atoi(argv[1]); n=atoi(argv[2]); adjH.assign(V,vector<int>(V,0));
  for(int i=3;i+1<argc;i+=2){int a=atoi(argv[i]),b=atoi(argv[i+1]);adjH[a][b]=adjH[b][a]=1;}
  W=1;for(int i=0;i<n;i++)W*=V;
  nb.assign(W,{});
  for(int x=0;x<W;x++)for(int y=0;y<W;y++)if(x!=y){
    int a=x,b=y,cnt=0,jj=-1;bool bad=false;
    for(int i=0;i<n;i++){int p=a%V,q=b%V;a/=V;b/=V; if(p!=q&&!adjH[p][q]){cnt++;jj=i;}}
    if(cnt==1) nb[x].push_back({y,jj});
  }
  J.assign(W,-1); vector<int> ord(W); iota(ord.begin(),ord.end(),0);
  bool r=dfs(0,ord); printf("V=%d n=%d solvable=%d nodes=%lld\n",V,n,(int)r,nodes);
}
