// Writes the five-triple gadget tensor P(H) for a tripartite hypergraph H (format of subrank_lm).
// stdin: n m then m edges a b c (each in 0..n-1). Per edge: mode1 v,h,q; mode2 u,z; mode3 p,g,w.
// Triples (a,u,p),(v,u,g),(v,b,w),(h,z,w),(q,z,c).
#include <bits/stdc++.h>
int main(){int n,m; if(scanf("%d %d",&n,&m)!=2)return 1; std::vector<std::array<int,3>> out; int c1=n,c2=n,c3=n;
 for(int e=0;e<m;e++){int a,b,c; if(scanf("%d %d %d",&a,&b,&c)!=3)return 1; int v=c1++,h=c1++,q=c1++,u=c2++,z=c2++,p=c3++,g=c3++,w=c3++;
  out.push_back({a,u,p});out.push_back({v,u,g});out.push_back({v,b,w});out.push_back({h,z,w});out.push_back({q,z,c});}
 printf("%d %d %d %d\n",c1,c2,c3,(int)out.size()); for(auto&t:out)printf("%d %d %d\n",t[0],t[1],t[2]);}
