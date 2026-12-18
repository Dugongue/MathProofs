// Sanity search: map x in V(H)^n to a word in K(H)^n where coordinate i is x_i, x_i' or w,
// at least one prime, such that H^n-distinguishable words map to K^n-distinguishable words.
// Then w^n can be added: H^n + K1 <= K(H)^n.  Forward checking + MRV.
#include <bits/stdc++.h>
using namespace std;
int V,n,W,P; vector<vector<int>> A; // A[u][v]=1 adjacent in H
vector<int> pats; // pattern codes base 3: 0=v,1=p,2=w
// letter distinguishability in K: (u,type) vs (v,type)
bool distK(int u,int s,int v,int t){
  if(s==2&&t==2) return false;
  if(s==2) return t==1; if(t==2) return s==1;
  if(s==1&&t==1) return false;
  return u!=v && !A[u][v];
}
vector<vector<int>> dw; // digits
vector<vector<int>> nbr; // H^n-distinguishable pairs
vector<vector<char>> dom; vector<int> asg; long long nodes=0;
bool ok(int x,int px,int y,int py){
  for(int i=0;i<n;i++){int s=dw[px+0][i],t=dw[py][i]; if(distK(dw[W+x][i],s,dw[W+y][i],t))return true;}
  return false;
}
bool dfs(int depth){
  if(depth==W) return true;
  if(++nodes>200000000) return false;
  int best=-1,bc=1e9;
  for(int x=0;x<W;x++) if(asg[x]<0){int c=0;for(int p=0;p<P;p++)c+=dom[x][p]; if(c<bc){bc=c;best=x;}}
  if(bc==0) return false;
  int x=best;
  for(int p=0;p<P;p++) if(dom[x][p]){
    asg[x]=p; vector<pair<int,int>> removed; bool dead=false;
    for(int y:nbr[x]) if(asg[y]<0){ int c=0;
      for(int q=0;q<P;q++) if(dom[y][q]){ if(!ok(x,p,y,q)){dom[y][q]=0;removed.push_back({y,q});} else c++; }
      if(c==0){dead=true;break;} }
    if(!dead && dfs(depth+1)) return true;
    for(auto&r:removed)dom[r.first][r.second]=1; asg[x]=-1;
  }
  return false;
}
int main(int argc,char**argv){
  V=atoi(argv[1]); n=atoi(argv[2]); A.assign(V,vector<int>(V,0));
  for(int i=3;i+1<argc;i+=2){int a=atoi(argv[i]),b=atoi(argv[i+1]);A[a][b]=A[b][a]=1;}
  W=1;for(int i=0;i<n;i++)W*=V;
  int T=1;for(int i=0;i<n;i++)T*=3;
  for(int c=0;c<T;c++){int z=c;bool hasp=false;for(int i=0;i<n;i++){if(z%3==1)hasp=true;z/=3;} if(hasp)pats.push_back(c);}
  P=pats.size();
  dw.assign(T+W,vector<int>(n));
  // rows 0..T-1 hold pattern digits indexed by pattern list index; rows W.. hold word digits (offset W) -- use separate arrays
  vector<vector<int>> pd(P,vector<int>(n)); for(int k=0;k<P;k++){int z=pats[k];for(int i=0;i<n;i++){pd[k][i]=z%3;z/=3;}}
  dw.assign(P+W+W,vector<int>(n));
  for(int k=0;k<P;k++)dw[k]=pd[k];
  // hack: ok() uses dw[px] for pattern and dw[W+x] for word; ensure P<=W
  for(int x=0;x<W;x++){int z=x;for(int i=0;i<n;i++){dw[W+x][i]=z%V;z/=V;}}
  nbr.assign(W,{});
  for(int x=0;x<W;x++)for(int y=0;y<W;y++)if(x!=y){bool d=false;for(int i=0;i<n;i++){int p=dw[W+x][i],q=dw[W+y][i];if(p!=q&&!A[p][q])d=true;} if(d)nbr[x].push_back(y);}
  dom.assign(W,vector<char>(P,1)); asg.assign(W,-1);
  bool r=dfs(0); printf("V=%d n=%d P=%d solvable=%d nodes=%lld\n",V,n,P,(int)r,nodes);
  if(r){ for(int x=0;x<W && x<30;x++){printf("x=");for(int i=0;i<n;i++)printf("%d",dw[W+x][i]);printf(" pat=");for(int i=0;i<n;i++)printf("%c","vpw"[dw[asg[x]][i]]);printf("\n");} }
}
