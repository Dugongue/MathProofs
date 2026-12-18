// Sanity check over F_p (commutative span model, k=2): do dim(Y)+2 products of
// linear forms span a space containing Y?  z_a=(x_a,y_a), a<m.
// mode d: Y=span{x_a x_b + y_a y_b}; mode s: Y=span{x_a y_b - x_b y_a}.
// Symmetry used to pick the first product: global 2x2 similitudes of the form,
// vertex permutations preserving the edge set, per-vertex signs.
// Usage: comm2 p m mode a1 b1 a2 b2 ...
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <unordered_map>
using namespace std;
typedef unsigned long long u64;
int p,nv,M; vector<vector<int>> mon;
int inv(int a){ for(int b=1;b<p;b++) if(a*b%p==1) return b; return 0; }
int md(int a){ return ((a%p)+p)%p; }
int rankOf(vector<vector<int>> rows){ int r=0; for(int c=0;c<M && r<(int)rows.size();c++){ int s=-1; for(int i=r;i<(int)rows.size();i++) if(rows[i][c]){s=i;break;} if(s<0) continue; swap(rows[r],rows[s]); int iv=inv(rows[r][c]); for(int t=0;t<M;t++) rows[r][t]=rows[r][t]*iv%p; for(int i=0;i<(int)rows.size();i++) if(i!=r && rows[i][c]){ int f=rows[i][c]; for(int t=0;t<M;t++) rows[i][t]=md(rows[i][t]-f*rows[r][t]); } r++; } return r; }
int main(int argc,char**argv){
  p=atoi(argv[1]); int m=atoi(argv[2]); char mode=argv[3][0]; nv=2*m;
  mon.assign(nv,vector<int>(nv)); M=0; for(int i=0;i<nv;i++) for(int j=i;j<nv;j++){ mon[i][j]=mon[j][i]=M++; }
  vector<pair<int,int>> edges; vector<vector<int>> gens;
  for(int i=4;i+1<argc;i+=2){ int a=atoi(argv[i]),b=atoi(argv[i+1]); edges.push_back({min(a,b),max(a,b)}); vector<int> v(M,0);
    if(mode=='s'){ v[mon[2*a][2*b+1]]=1; v[mon[2*b][2*a+1]]=p-1; } else { v[mon[2*a][2*b]]=1; v[mon[2*a+1][2*b+1]]=1; }
    gens.push_back(v); }
  vector<vector<int>> Ye; vector<int> piv;
  { vector<vector<int>> rows=gens; int r=0; for(int c=0;c<M && r<(int)rows.size();c++){ int s=-1; for(int i=r;i<(int)rows.size();i++) if(rows[i][c]){s=i;break;} if(s<0) continue; swap(rows[r],rows[s]); int iv=inv(rows[r][c]); for(int t=0;t<M;t++) rows[r][t]=rows[r][t]*iv%p; for(int i=0;i<(int)rows.size();i++) if(i!=r && rows[i][c]){ int f=rows[i][c]; for(int t=0;t<M;t++) rows[i][t]=md(rows[i][t]-f*rows[r][t]); } piv.push_back(c); r++; } rows.resize(r); Ye=rows; }
  int dY=Ye.size();
  auto reduceY=[&](vector<int>&v){ for(size_t r=0;r<Ye.size();r++){ int c=v[piv[r]]; if(c) for(int t=0;t<M;t++) v[t]=md(v[t]-c*Ye[r][t]); } };
  int tot=1; for(int i=0;i<nv;i++) tot*=p;
  vector<vector<int>> L; vector<int> idx(tot,-1);
  auto code=[&](const vector<int>&c){ int x=0; for(int i=nv-1;i>=0;i--) x=x*p+c[i]; return x; };
  for(int cd=1;cd<tot;cd++){ vector<int> c(nv); int x=cd; for(int i=0;i<nv;i++){ c[i]=x%p; x/=p; } int f=0; while(!c[f]) f++; if(c[f]!=1) continue; idx[cd]=L.size(); L.push_back(c); }
  auto normIdx=[&](vector<int> c){ int f=0; while(f<nv && !c[f]) f++; int iv=inv(c[f]); for(auto&t:c) t=t*iv%p; return idx[code(c)]; };
  int nl=L.size();
  // group: z'_a = eps_a h z_{pi(a)}; form c -> c∘g
  vector<vector<int>> hs; for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++){ if(md(a*d-b*c)==0) continue; // h=[[a,b],[c,d]]
      if(mode=='d'){ int g11=md(a*a+c*c),g12=md(a*b+c*d),g22=md(b*b+d*d); if(g12||g11!=g22) continue; }
      hs.push_back({a,b,c,d}); }
  vector<int> perm(m); for(int i=0;i<m;i++) perm[i]=i; vector<vector<int>> perms;
  vector<pair<int,int>> se=edges; sort(se.begin(),se.end());
  do{ vector<pair<int,int>> e2; for(auto e:edges){ int a=perm[e.first],b=perm[e.second]; e2.push_back({min(a,b),max(a,b)}); } sort(e2.begin(),e2.end()); if(e2==se) perms.push_back(perm);}while(next_permutation(perm.begin(),perm.end()));
  vector<vector<int>> G; // each as nv x nv matrix flattened: new var i = sum G[i][j] old var j
  for(auto&h:hs) for(auto&pm:perms) for(int s=0;s<(1<<m);s++){ vector<int> g(nv*nv,0); for(int a=0;a<m;a++){ int e=(s>>a&1)?p-1:1; int b=pm[a]; g[(2*a)*nv+2*b]=e*h[0]%p; g[(2*a)*nv+2*b+1]=e*h[1]%p; g[(2*a+1)*nv+2*b]=e*h[2]%p; g[(2*a+1)*nv+2*b+1]=e*h[3]%p; } G.push_back(g); }
  // action on forms: L(z) -> L(g z): c'_j = sum_i c_i g[i][j]
  vector<vector<int>> act(G.size(),vector<int>(nl));
  for(size_t gi=0;gi<G.size();gi++) for(int l=0;l<nl;l++){ vector<int> c(nv,0); for(int j=0;j<nv;j++){ int s=0; for(int i=0;i<nv;i++) s+=L[l][i]*G[gi][i*nv+j]; c[j]=s%p; } act[gi][l]=normIdx(c); }
  printf("p=%d vars=%d dimY=%d forms=%d group=%zu\n",p,nv,dY,nl,G.size());
  // products and classes
  struct Pr{ int i,j; vector<int> cl; }; vector<Pr> pr;
  auto prodVec=[&](int i,int j){ vector<int> v(M,0); for(int a=0;a<nv;a++) if(L[i][a]) for(int b=0;b<nv;b++) if(L[j][b]){ int t=mon[a][b]; v[t]=(v[t]+L[i][a]*L[j][b])%p; } return v; };
  for(int i=0;i<nl;i++) for(int j=i;j<nl;j++){ vector<int> v=prodVec(i,j); reduceY(v); pr.push_back({i,j,v}); }
  printf("products=%zu\n",pr.size());
  long long found=0, reps=0;
  for(size_t q=0;q<pr.size();q++){
    int i=pr[q].i,j=pr[q].j; bool minimal=true;
    for(size_t gi=0;gi<G.size() && minimal;gi++){ int a=act[gi][i],b=act[gi][j]; if(a>b) swap(a,b); if(a<i || (a==i && b<j)) minimal=false; }
    if(!minimal) continue; reps++;
    const vector<int>& c1=pr[q].cl; int f1=0; while(c1[f1]==0) f1++; int iv1=inv(c1[f1]);
    vector<int> c1n(M); for(int t=0;t<M;t++) c1n[t]=c1[t]*iv1%p;
    unordered_map<u64,vector<int>> buck; vector<int> zero;
    for(size_t r=0;r<pr.size();r++){ const vector<int>& v=pr[r].cl; int c=v[f1]; vector<int> w(M); for(int t=0;t<M;t++) w[t]=md(v[t]-c*c1n[t]);
      int f=-1; for(int t=0;t<M;t++) if(w[t]){f=t;break;} if(f<0){ zero.push_back(r); continue; }
      int iv=inv(w[f]); u64 key=0; for(int t=M-1;t>=0;t--) key=key*p+(w[t]*iv%p); buck[key].push_back(r); }
    for(auto& kv: buck){ if((int)(kv.second.size()+zero.size())<dY+2) continue;
      vector<vector<int>> rows; for(int r:kv.second) rows.push_back(prodVec(pr[r].i,pr[r].j)); for(int r:zero) rows.push_back(prodVec(pr[r].i,pr[r].j));
      int rk=rankOf(rows); if(rk==dY+2){ found++; if(found<=3){ printf("FOUND with first product (%d,%d):\n",i,j); for(int r:kv.second){ printf("  ["); for(int a=0;a<nv;a++) printf("%d",L[pr[r].i][a]); printf("]*["); for(int a=0;a<nv;a++) printf("%d",L[pr[r].j][a]); printf("]\n"); } for(int r:zero){ printf("  z["); for(int a=0;a<nv;a++) printf("%d",L[pr[r].i][a]); printf("]*["); for(int a=0;a<nv;a++) printf("%d",L[pr[r].j][a]); printf("]\n"); } } } }
  }
  printf("first-product orbit reps=%lld, solutions found=%lld => k=2 %s\n",reps,found,found?"ACHIEVABLE":"IMPOSSIBLE");
}
