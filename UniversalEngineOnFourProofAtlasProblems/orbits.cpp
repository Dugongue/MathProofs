// Sanity check of the orbit computations in Theorem 1. For each n <= NMAX builds the regular
// permutation groups used (Z_n; Z_2 x Z_{n/2} if 4|n; Z_{u/I} x D_I for prime powers I | u if n=2u, u odd),
// computes edge orbits by union-find over generators, their weights (degree of the orbit graph),
// and the signed sum S(r0) = sum over unions of orbits of total weight < r0 of (-1)^{#orbits}
// (exact, 128-bit DP), for every threshold r0 in [1, n-1] realizable by regular graphs.
// Reports thresholds where no group used by the theorem gives S != 0.
#include <bits/stdc++.h>
using namespace std; typedef __int128 L;
struct DSU{vector<int>p;DSU(int n):p(n){iota(p.begin(),p.end(),0);}int f(int x){return p[x]==x?x:p[x]=f(p[x]);}void u(int a,int b){p[f(a)]=f(b);}};
int n; int eid(int a,int b){if(a>b)swap(a,b);return a*n+b;}
vector<int> weights(const vector<vector<int>>& gens){ DSU d(n*n);
 for(auto&g:gens) for(int a=0;a<n;a++)for(int b=a+1;b<n;b++) d.u(eid(a,b),eid(g[a],g[b]));
 map<int,int> deg0; // weight = number of neighbours of vertex 0 in the orbit graph
 set<int> roots; for(int a=0;a<n;a++)for(int b=a+1;b<n;b++) roots.insert(d.f(eid(a,b)));
 for(int b=1;b<n;b++) deg0[d.f(eid(0,b))]++;
 vector<int> w; for(int r:roots) w.push_back(deg0[r]); return w; }
L signedSum(const vector<int>&w,int r0){ vector<L> c(r0,0); c[0]=1; for(int x:w) for(int s=r0-1;s>=x;s--) c[s]-=c[s-x]; L S=0; for(int s=0;s<r0;s++) S+=c[s]; return S;}
int main(int argc,char**argv){ int NMAX=atoi(argv[1]); int bad=0;
 for(n=3;n<=NMAX;n++){ vector<vector<vector<int>>> groups; // each group: generators as permutations of the group elements (regular action)
  { vector<int> g(n); for(int i=0;i<n;i++) g[i]=(i+1)%n; groups.push_back({g}); }
  if(n%4==0){ int h=n/2; // elements (a,b) -> a*h+b
    vector<int> g1(n),g2(n); for(int a=0;a<2;a++)for(int b=0;b<h;b++){g1[a*h+b]=((a+1)%2)*h+b; g2[a*h+b]=a*h+(b+1)%h;} groups.push_back({g1,g2}); }
  if(n%4==2){ int u=n/2; int t=u; for(int p=3;p<=t;p+=2) if(t%p==0){ int I=1; while(t%p==0){t/=p;I*=p; int up=u/I;
      // elements (z, r, s): z in Z_up, rotation r in Z_I, s in {0,1}; dihedral mult (r,s)*(r',s') = (r + (s? -r': r'), s^s'); left action by generators
      auto idx=[&](int z,int r,int s){return (z*I+r)*2+s;};
      vector<int> gz(n),gr(n),gs(n); for(int z=0;z<up;z++)for(int r=0;r<I;r++)for(int s=0;s<2;s++){
        gz[idx(z,r,s)]=idx((z+1)%up,r,s); gr[idx(z,r,s)]=idx(z,(r+1)%I,s); gs[idx(z,r,s)]=idx(z,(I-r)%I,1-s);} // rho*(r,s)=(r+1,s); sigma*(r,s)=(-r,1-s)
      groups.push_back({gz,gr,gs}); } } }
  for(int r0=1;r0<=n-1;r0++){ if(n%2==1 && r0%2==1) continue; bool ok=false; for(auto&G:groups){ if(signedSum(weights(G),r0)!=0){ok=true;break;} }
   if(!ok){bad++; printf("no group: n=%d r0=%d\n",n,r0);} } }
 printf("checked n<=%d, failures=%d\n",NMAX,bad);}
