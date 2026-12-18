// Sanity check: alpha of strong powers of K = complement of Mycielskian of complement of H.
#include <bits/stdc++.h>
using namespace std;
typedef vector<vector<int>> G;
int best; vector<int> order;
// simple branch and bound max independent set on adjacency bitsets
typedef bitset<512> B;
vector<B> adj; int N;
void rec(B cand,int sz){
  if(cand.none()){best=max(best,sz);return;}
  if(sz+(int)cand.count()<=best)return;
  // greedy coloring bound on complement: skip, simple
  int v=cand._Find_first();
  B c2=cand&~adj[v]; c2.reset(v);
  rec(c2,sz+1);
  B c3=cand; c3.reset(v);
  rec(c3,sz);
}
int main(int argc,char**argv){
  // H: given as n and edge list in argv: n e u v u v ...
  int n=atoi(argv[1]); int m=atoi(argv[2]); // m = power
  vector<vector<int>> h(n,vector<int>(n,0));
  for(int i=3;i+1<argc;i+=2){int a=atoi(argv[i]),b=atoi(argv[i+1]);h[a][b]=h[b][a]=1;}
  int k=2*n+1; vector<vector<int>> K(k,vector<int>(k,0));
  for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(h[a][b])K[a][b]=1;
  for(int a=0;a<n;a++)for(int b=0;b<n;b++){ if(a==b||h[a][b]){K[n+a][b]=K[b][n+a]=1;} if(a!=b)K[n+a][n+b]=1;}
  for(int a=0;a<n;a++){K[2*n][a]=K[a][2*n]=1;}
  // power m
  N=1;for(int i=0;i<m;i++)N*=k; if(N>512){printf("too big\n");return 0;}
  adj.assign(N,B());
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)if(x!=y){
    int a=x,b=y; bool conf=true;
    for(int i=0;i<m;i++){int p=a%k,q=b%k;a/=k;b/=k; if(!(p==q||K[p][q])){conf=false;break;}}
    if(conf)adj[x].set(y);
  }
  B all; for(int i=0;i<N;i++)all.set(i);
  best=0; rec(all,0); printf("alpha(K^%d)=%d\n",m,best);
}
