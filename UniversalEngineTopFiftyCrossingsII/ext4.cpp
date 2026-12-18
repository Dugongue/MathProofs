// Sanity check over F_3: does some optimal 5-product algorithm W3 for the three
// pairwise dot products of z0,z1,z2 extend, by 4 further products, to an
// algorithm for all six dot products of z0..z3 (9 = C(4,2)+4-1 products)?
// Step 1 recomputes all triangle algorithms up to symmetry (as in comm2.cpp).
// Step 2: for each W3, bucket all products in 8 variables by their image in
// Q/(W3+D), D = span of the three new dot products, and test each bucket.
#include <cstdio>
#include <vector>
#include <algorithm>
#include <unordered_map>
#include <set>
using namespace std;
typedef unsigned long long u64;
const int p=3;
int md(int a){ return ((a%p)+p)%p; }
int inv(int a){ return a==1?1:2; }
struct Lin{ int nv,M; vector<vector<int>> mon; Lin(int n):nv(n){ mon.assign(n,vector<int>(n)); M=0; for(int i=0;i<n;i++) for(int j=i;j<n;j++){ mon[i][j]=mon[j][i]=M++; } } };
// echelon basis with pivots; reduce vector
struct Ech{ int M; vector<vector<int>> rows; vector<int> piv;
  void reduce(vector<int>&v) const { for(size_t r=0;r<rows.size();r++){ int c=v[piv[r]]; if(c) for(int t=0;t<M;t++) v[t]=md(v[t]-c*rows[r][t]); } }
  bool add(vector<int> v){ reduce(v); int f=-1; for(int t=0;t<M;t++) if(v[t]){f=t;break;} if(f<0) return false; int iv=inv(v[f]); for(auto&x:v) x=x*iv%p; for(auto&r:rows){ int c=r[f]; if(c) for(int t=0;t<M;t++) r[t]=md(r[t]-c*v[t]); } rows.push_back(v); piv.push_back(f); return true; } };
vector<vector<int>> forms(int nv){ vector<vector<int>> L; int tot=1; for(int i=0;i<nv;i++) tot*=p; for(int cd=1;cd<tot;cd++){ vector<int> c(nv); int x=cd; for(int i=0;i<nv;i++){ c[i]=x%p; x/=p; } int f=0; while(!c[f]) f++; if(c[f]!=1) continue; L.push_back(c);} return L; }
vector<int> prodv(const Lin&S,const vector<int>&a,const vector<int>&b){ vector<int> v(S.M,0); for(int i=0;i<S.nv;i++) if(a[i]) for(int j=0;j<S.nv;j++) if(b[j]){ int t=S.mon[i][j]; v[t]=(v[t]+a[i]*b[j])%p; } return v; }
char MODE;
vector<int> dotv(const Lin&S,int a,int b){ vector<int> v(S.M,0); if(MODE=='s'){ v[S.mon[2*a][2*b+1]]=1; v[S.mon[2*b][2*a+1]]=2; } else { v[S.mon[2*a][2*b]]=1; v[S.mon[2*a+1][2*b+1]]=1; } return v; }
char MODE_DEFAULT;
int main(int argc,char**argv){ MODE='d'; if(argc>1) MODE=argv[1][0];
  // ---- step 1: triangle algorithms (all, deduplicated by span) ----
  Lin S3(6); auto L3=forms(6); int n3=L3.size();
  Ech Y3; Y3.M=S3.M; Y3.add(dotv(S3,0,1)); Y3.add(dotv(S3,0,2)); Y3.add(dotv(S3,1,2));
  struct P{ int i,j; vector<int> cl; }; vector<P> pr;
  for(int i=0;i<n3;i++) for(int j=i;j<n3;j++){ auto v=prodv(S3,L3[i],L3[j]); Y3.reduce(v); pr.push_back({i,j,v}); }
  // symmetry group for the triangle: z_a -> eps_a h z_{pi(a)}, h in GO(2,F_3)
  vector<vector<int>> hs; for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++){ if(md(a*d-b*c)==0) continue; if(MODE=='d'){ int g11=md(a*a+c*c),g12=md(a*b+c*d),g22=md(b*b+d*d); if(g12||g11!=g22) continue; } hs.push_back({a,b,c,d}); }
  vector<int> pm={0,1,2}; vector<vector<int>> perms; do perms.push_back(pm); while(next_permutation(pm.begin(),pm.end()));
  auto code6=[&](const vector<int>&c){ int x=0; for(int i=5;i>=0;i--) x=x*p+c[i]; return x; };
  vector<int> idx6(729,-1); for(int l=0;l<n3;l++) idx6[code6(L3[l])]=l;
  vector<vector<int>> act; for(auto&h:hs) for(auto&q:perms) for(int s=0;s<8;s++){ vector<int> g(36,0); for(int a=0;a<3;a++){ int e=(s>>a&1)?2:1; int b=q[a]; g[(2*a)*6+2*b]=e*h[0]%p; g[(2*a)*6+2*b+1]=e*h[1]%p; g[(2*a+1)*6+2*b]=e*h[2]%p; g[(2*a+1)*6+2*b+1]=e*h[3]%p; } vector<int> ac(n3); for(int l=0;l<n3;l++){ vector<int> c(6,0); for(int j=0;j<6;j++){ int sm=0; for(int i=0;i<6;i++) sm+=L3[l][i]*g[i*6+j]; c[j]=sm%p; } int f=0; while(!c[f]) f++; int iv=inv(c[f]); for(auto&t:c) t=t*iv%p; ac[l]=idx6[code6(c)]; } act.push_back(ac); }
  set<vector<vector<int>>> sols; vector<vector<vector<int>>> W3s; // product lists
  int M3=S3.M;
  for(size_t q=0;q<pr.size();q++){
    { int i=pr[q].i,j=pr[q].j; bool mn=true; for(auto&ac:act){ int a=ac[i],b=ac[j]; if(a>b) swap(a,b); if(a<i||(a==i&&b<j)){mn=false;break;} } if(!mn) continue; }
    const auto&c1=pr[q].cl; int f1=0; while(!c1[f1]) f1++; vector<int> c1n(M3); for(int t=0;t<M3;t++) c1n[t]=c1[t]*inv(c1[f1])%p;
    unordered_map<u64,vector<int>> buck; vector<int> zero;
    for(size_t r=0;r<pr.size();r++){ const auto&v=pr[r].cl; int c=v[f1]; vector<int> w(M3); for(int t=0;t<M3;t++) w[t]=md(v[t]-c*c1n[t]); int f=-1; for(int t=0;t<M3;t++) if(w[t]){f=t;break;} if(f<0){zero.push_back(r);continue;} u64 key=0; for(int t=M3-1;t>=0;t--) key=key*p+(w[t]*inv(w[f])%p); buck[key].push_back(r); }
    for(auto&kv:buck){ Ech E; E.M=M3; vector<int> used; for(int r:kv.second) if(E.add(prodv(S3,L3[pr[r].i],L3[pr[r].j]))) used.push_back(r); for(int r:zero) if(E.add(prodv(S3,L3[pr[r].i],L3[pr[r].j]))) used.push_back(r);
      if((int)E.rows.size()!=5) continue; // must contain Y3 automatically? check
      bool ok=true; for(auto&y:Y3.rows){ auto v=y; E.reduce(v); for(int t:v) if(t) ok=false; } if(!ok) continue;
      if(sols.insert(E.rows).second){ vector<vector<int>> prods; for(int r:used) prods.push_back(prodv(S3,L3[pr[r].i],L3[pr[r].j])); W3s.push_back(E.rows); }
    }
    if(q%5000==0) fprintf(stderr,"q=%zu sols=%zu\n",q,sols.size());
    if(sols.size()>4000) break;
  }
  printf("distinct triangle algorithm spans found: %zu\n",W3s.size());
  // ---- step 2 ----
  Lin S4(8); auto L4=forms(8); int n4=L4.size(); int M4=S4.M;
  // map 6-var quadratic vector to 8-var
  vector<int> emb(M3); for(int i=0;i<6;i++) for(int j=i;j<6;j++) emb[S3.mon[i][j]]=S4.mon[i][j];
  long long hits=0;
  for(size_t w=0; w<W3s.size(); w++){
    Ech B; B.M=M4; for(auto&r:W3s[w]){ vector<int> v(M4,0); for(int t=0;t<M3;t++) v[emb[t]]=r[t]; B.add(v); }
    Ech BD=B; BD.add(dotv(S4,0,3)); BD.add(dotv(S4,1,3)); BD.add(dotv(S4,2,3));
    // bit-sliced GF(3) vectors: (o,t) = masks of coordinates equal to 1 and to 2
    struct G3{ u64 o,t; };
    auto add3=[](G3 x,G3 y){ G3 z; z.o=(x.o&~y.o&~y.t)|(~x.o&~x.t&y.o)|(x.t&y.t); z.t=(x.t&~y.o&~y.t)|(~x.o&~x.t&y.t)|(x.o&y.o); return z; };
    auto neg3=[](G3 x){ G3 z; z.o=x.t; z.t=x.o; return z; };
    vector<G3> red(M4); for(int m=0;m<M4;m++){ vector<int> v(M4,0); v[m]=1; BD.reduce(v); G3 g{0,0}; for(int t=0;t<M4;t++){ if(v[t]==1) g.o|=1ULL<<t; if(v[t]==2) g.t|=1ULL<<t; } red[m]=g; }
    // R_i[b] = sum_a L_i[a] red(mon[a][b])
    vector<G3> R((size_t)n4*8);
    for(int i=0;i<n4;i++) for(int b=0;b<8;b++){ G3 s{0,0}; for(int a=0;a<8;a++){ int c=L4[i][a]; if(!c) continue; G3 r=red[S4.mon[a][b]]; s=add3(s,c==1?r:neg3(r)); } R[(size_t)i*8+b]=s; }
    struct KE{ u64 o,t; int i,j; }; vector<KE> ke; ke.reserve((size_t)n4*(n4+1)/2); vector<pair<int,int>> zero;
    for(int i=0;i<n4;i++) for(int j=i;j<n4;j++){ G3 s{0,0}; for(int b=0;b<8;b++){ int c=L4[j][b]; if(!c) continue; G3 r=R[(size_t)i*8+b]; s=add3(s,c==1?r:neg3(r)); }
      if(!(s.o|s.t)){ zero.push_back({i,j}); continue; }
      u64 lo=(s.o|s.t)&(~(s.o|s.t)+1); if(s.t&lo) s=neg3(s); ke.push_back({s.o,s.t,i,j}); }
    sort(ke.begin(),ke.end(),[](const KE&a,const KE&b){ return a.o<b.o||(a.o==b.o&&a.t<b.t); });
    // d0 = dim of span of zero-bucket images modulo W3
    int d0; { Ech E=B; int c=0; for(auto&z:zero) if(E.add(prodv(S4,L4[z.first],L4[z.second]))) c++; d0=c; }
    fprintf(stderr,"W3 %zu: zero-bucket %zu products, d0=%d, buckets entries %zu\n",w,zero.size(),d0,ke.size());
    auto test=[&](const vector<pair<int,int>>&cand)->bool{ Ech E=B; int added=0; for(auto&c:cand){ if(E.add(prodv(S4,L4[c.first],L4[c.second]))) added++; } if(added<4) return false; for(int a=0;a<3;a++){ auto v=dotv(S4,a,3); E.reduce(v); for(int t:v) if(t) return false; } return (int)E.rows.size()==9; };
    long long tested=0;
    for(size_t s=0;s<ke.size();){ size_t e=s; while(e<ke.size()&&ke[e].o==ke[s].o&&ke[e].t==ke[s].t) e++;
      if((int)(e-s)>=4-d0){ vector<pair<int,int>> cand; for(size_t q=s;q<e;q++) cand.push_back({ke[q].i,ke[q].j}); cand.insert(cand.end(),zero.begin(),zero.end()); tested++; if(test(cand)){ hits++; if(hits<=2){ printf("EXTENSION FOUND for W3 #%zu:\n",w); for(auto&c:cand){ printf("  ["); for(int a=0;a<8;a++) printf("%d",L4[c.first][a]); printf("]*["); for(int a=0;a<8;a++) printf("%d",L4[c.second][a]); printf("]\n"); } } } }
      s=e; }
    if(test(zero)){ hits++; printf("EXTENSION (zero bucket) for W3 #%zu\n",w); }
    fprintf(stderr,"W3 %zu/%zu tested=%lld hits=%lld\n",w,W3s.size(),tested,hits);
  }
  printf("K_4 extensions found: %lld\n",hits);
}
