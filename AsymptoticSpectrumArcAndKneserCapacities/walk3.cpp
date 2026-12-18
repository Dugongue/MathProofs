// Enumeration-only WalkSAT search.
// Vertex set V=[c]^3, part(v)=v_1. H = graph with edges only between different parts.
// Want: H has no c-clique (so G = complement of H has alpha(G) < c, and G is covered by c cliques),
// and the code { (x, phi2(x), phi3(x)) : x in [c]^3 } is independent in G^3, i.e. for every pair x != y
// some coordinate i has (phi_i x, phi_i y) an edge of H.  phi2, phi3: rotations (default) or random
// part-preserving bijections (mode 1).  Usage: walk3 c mode seed maxflips
#include <bits/stdc++.h>
using namespace std;
int c, n; mt19937_64 rng;
int main(int argc,char**argv){ c=atoi(argv[1]); int mode=atoi(argv[2]); rng.seed(atol(argv[3])); long maxflips=atol(argv[4]);
  n=c*c*c; auto coord=[&](int v,int i){ for(int k=0;k<2-i;k++) v/=c; return v%c; }; // i=0 most significant
  auto mk=[&](int a,int b,int d){ return (a*c+b)*c+d; };
  vector<int> phi[3]; for(int i=0;i<3;i++) phi[i].resize(n);
  for(int x=0;x<n;x++){ int a=coord(x,0),b=coord(x,1),d=coord(x,2); phi[0][x]=x; phi[1][x]=mk(b,d,a); phi[2][x]=mk(d,a,b); }
  if(mode==1){ // random part-preserving relabelling of phi2,phi3
    for(int i=1;i<3;i++){ vector<vector<int>> parts(c); for(int v=0;v<n;v++) parts[coord(v,0)].push_back(v); vector<int> perm(n); for(auto&P:parts){ vector<int> Q=P; shuffle(Q.begin(),Q.end(),rng); for(size_t k=0;k<P.size();k++) perm[P[k]]=Q[k]; } for(int x=0;x<n;x++) phi[i][x]=perm[phi[i][x]]; } }
  // variables: pairs u<v with different parts
  map<pair<int,int>,int> id; vector<pair<int,int>> var;
  for(int u=0;u<n;u++)for(int v=u+1;v<n;v++) if(coord(u,0)!=coord(v,0)){ id[{u,v}]=var.size(); var.push_back({u,v}); }
  auto vid=[&](int u,int v){ if(u>v) swap(u,v); auto it=id.find({u,v}); return it==id.end()?-1:it->second; };
  // clauses: literals +(v+1) / -(v+1)
  vector<vector<int>> cl;
  for(int x=0;x<n;x++)for(int y=x+1;y<n;y++){ vector<int> C; for(int i=0;i<3;i++){ int k=vid(phi[i][x],phi[i][y]); if(k>=0) C.push_back(k+1);} sort(C.begin(),C.end()); C.erase(unique(C.begin(),C.end()),C.end()); if(C.empty()){ printf("empty clause\n"); return 0;} cl.push_back(C);}
  // no c-clique transversal: only c=3 implemented (triangles), c=4 (K4)
  vector<vector<int>> parts(c); for(int v=0;v<n;v++) parts[coord(v,0)].push_back(v);
  if(c==3){ for(int a:parts[0])for(int b:parts[1])for(int d:parts[2]) cl.push_back({-(vid(a,b)+1),-(vid(a,d)+1),-(vid(b,d)+1)}); }
  else if(c==4){ for(int a:parts[0])for(int b:parts[1])for(int d:parts[2])for(int e:parts[3]) cl.push_back({-(vid(a,b)+1),-(vid(a,d)+1),-(vid(a,e)+1),-(vid(b,d)+1),-(vid(b,e)+1),-(vid(d,e)+1)}); }
  int NV=var.size(), NC=cl.size(); fprintf(stderr,"vars %d clauses %d\n",NV,NC);
  vector<vector<int>> occ(NV); for(int j=0;j<NC;j++) for(int l:cl[j]) occ[abs(l)-1].push_back(j);
  vector<char> val(NV); for(auto&v:val) v=rng()&1;
  vector<int> nt(NC,0); auto lit=[&](int l){ return l>0? val[l-1]==1 : val[-l-1]==0; };
  vector<int> unsat; vector<int> pos(NC,-1);
  for(int j=0;j<NC;j++){ for(int l:cl[j]) nt[j]+=lit(l); if(!nt[j]){ pos[j]=unsat.size(); unsat.push_back(j);} }
  auto flip=[&](int v){ val[v]^=1; for(int j:occ[v]){ int before=nt[j]; int l=0; for(int x:cl[j]) if(abs(x)-1==v) l=x; if(lit(l)) nt[j]++; else nt[j]--; if(before==0&&nt[j]>0){ int p=pos[j]; int last=unsat.back(); unsat[p]=last; pos[last]=p; unsat.pop_back(); pos[j]=-1; } else if(before>0&&nt[j]==0){ pos[j]=unsat.size(); unsat.push_back(j);} } };
  long best=NC;
  for(long f=0;f<maxflips;f++){
    if(unsat.empty()){ printf("SAT after %ld flips\n",f);
      FILE*fo=fopen("walk3_solution.txt","w"); fprintf(fo,"c=%d mode=%d seed=%s\n",c,mode,argv[3]); for(int i=0;i<3;i++){ for(int x=0;x<n;x++) fprintf(fo,"%d ",phi[i][x]); fprintf(fo,"\n"); } for(int k=0;k<NV;k++) if(val[k]) fprintf(fo,"%d %d\n",var[k].first,var[k].second); fclose(fo); return 0; }
    if((long)unsat.size()<best){ best=unsat.size(); }
    int j=unsat[rng()%unsat.size()];
    int pick=-1;
    if(rng()%100<40){ pick=abs(cl[j][rng()%cl[j].size()])-1; }
    else { int bb=1<<30; for(int l:cl[j]){ int v=abs(l)-1; int brk=0; for(int k:occ[v]){ if(nt[k]==1){ int ll=0; for(int x:cl[k]) if(abs(x)-1==v) ll=x; if(lit(ll)) brk++; } } if(brk<bb){bb=brk;pick=v;} } }
    flip(pick);
  }
  printf("UNSAT-ish best %ld\n",best);
}
