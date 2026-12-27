// Control run for k4_f3.cpp: the same two-stage method for the triangle (m = 3), where a
// 5-product algorithm over F_3 is known (explicit formula over Z). The method must find one.
// Reduction: R = W|_Omega is a pencil (dim 2) of conics spanned by restricted products; its
// base locus is finite and inside Acal_3 = {e_a} u {e_a +- i e_b}. So R has a basis of two
// products (pairs of lines) whose 4 cross intersections are points of Acal_3.
#include <bits/stdc++.h>
using namespace std;
int MUL[9][9], ADD[9][9], NEG[9], INV[9], CONJ[9];
int f3(int x){ return ((x%3)+3)%3; }
void initF9(){ for(int u=0;u<9;++u) for(int v=0;v<9;++v){ int a=u%3,b=u/3,c=v%3,d=v/3; ADD[u][v]=f3(a+c)+3*f3(b+d); MUL[u][v]=f3(a*c-b*d)+3*f3(a*d+b*c); }
  for(int u=0;u<9;++u){ NEG[u]=f3(-(u%3))+3*f3(-(u/3)); CONJ[u]=(u%3)+3*f3(-(u/3)); INV[u]=-1; for(int v=0;v<9;++v) if(MUL[u][v]==1) INV[u]=v; } }
const int I9=3, m=3;
typedef array<int,3> V;
V normalize(V v){ int k=0; while(k<m && v[k]==0) ++k; if(k==m) return v; int s=INV[v[k]]; for(int&x:v) x=MUL[x][s]; return v; }
int dot(const V&a,const V&b){ int s=0; for(int k=0;k<m;++k) s=ADD[s][MUL[a[k]][b[k]]]; return s; }
bool indep2(const V&a,const V&b){ return normalize(a)!=normalize(b); }
int QI[3][3]; typedef array<int,6> Q;
Q prodq(const V&a,const V&b){ Q q{}; for(int x=0;x<m;++x) for(int y=x;y<m;++y) q[QI[x][y]]=(x==y)?MUL[a[x]][b[x]]:ADD[MUL[a[x]][b[y]]][MUL[a[y]][b[x]]]; return q; }
struct Sub9 { vector<Q> rows; vector<int> piv;
  bool reduce(Q& v) const { for(size_t r=0;r<rows.size();++r){ int c=piv[r]; if(v[c]){ int f=v[c]; for(int k=0;k<6;++k) v[k]=ADD[v[k]][NEG[MUL[f][rows[r][k]]]]; } } for(int x:v) if(x) return false; return true; }
  bool add(Q v){ if(reduce(v)) return false; int c=0; while(!v[c]) ++c; int iv=INV[v[c]]; for(int&x:v) x=MUL[x][iv];
    for(size_t r=0;r<rows.size();++r) if(rows[r][c]){ int f=rows[r][c]; for(int k=0;k<6;++k) rows[r][k]=ADD[rows[r][k]][NEG[MUL[f][v[k]]]]; }
    rows.push_back(v); piv.push_back(c); vector<int> idx(rows.size()); iota(idx.begin(),idx.end(),0); sort(idx.begin(),idx.end(),[&](int a,int b){return piv[a]<piv[b];});
    vector<Q> r2; vector<int> p2; for(int i:idx){ r2.push_back(rows[i]); p2.push_back(piv[i]); } rows=r2; piv=p2; return true; }
  string key() const { string s; for(auto&r:rows) for(int x:r) s.push_back('0'+x); return s; } };
typedef array<int,6> R6; int RI[6][6]; typedef array<int,21> P;
R6 realForm(const V& al){ R6 L{}; for(int a=0;a<m;++a){ L[a]=al[a]%3; L[m+a]=al[a]/3; } return L; }
P prodr(const R6&L,const R6&M){ P p{}; for(int x=0;x<6;++x) for(int y=x;y<6;++y) p[RI[x][y]]=(x==y)?f3(L[x]*M[x]):f3(L[x]*M[y]+L[y]*M[x]); return p; }
struct Sub3 { vector<P> rows; vector<int> piv;
  bool reduce(P& v) const { for(size_t r=0;r<rows.size();++r){ int c=piv[r]; if(v[c]){ int f=v[c]; for(int k=0;k<21;++k) v[k]=f3(v[k]-f*rows[r][k]); } } for(int x:v) if(x) return false; return true; }
  bool add(P v){ if(reduce(v)) return false; int c=0; while(!v[c]) ++c; int iv=(v[c]==1)?1:2; for(int&x:v) x=f3(x*iv); rows.push_back(v); piv.push_back(c); return true; }
  int dim() const { return rows.size(); } };
int main(){
  initF9(); { int k=0; for(int a=0;a<m;++a) for(int b=a;b<m;++b) QI[a][b]=QI[b][a]=k++; } { int k=0; for(int a=0;a<6;++a) for(int b=a;b<6;++b) RI[a][b]=RI[b][a]=k++; }
  vector<V> A; for(int a=0;a<m;++a){ V e{}; e[a]=1; A.push_back(e); }
  for(int a=0;a<m;++a) for(int b=a+1;b<m;++b) for(int s=0;s<2;++s){ V e{}; e[a]=1; e[b]=s?NEG[I9]:I9; A.push_back(e); }
  vector<V> lines; for(int t=1;t<729;++t){ V v; int x=t; for(int k=0;k<m;++k){ v[k]=x%9; x/=9; } if(normalize(v)==v) lines.push_back(v); }
  int NL=lines.size(); vector<int> mask(NL,0); for(int p=0;p<NL;++p) for(size_t j=0;j<A.size();++j) if(dot(lines[p],A[j])==0) mask[p]|=1<<j;
  vector<pair<int,int>> prods; for(int p=0;p<NL;++p) for(int q=p;q<NL;++q) if(mask[p]&&mask[q]) prods.push_back({p,q});
  set<string> nets; vector<Sub9> netList;
  for(auto p1:prods) for(auto p2:prods){ int h[2]={p1.first,p1.second}, g[2]={p2.first,p2.second}; bool ok=true;
    for(int x=0;x<2&&ok;++x) for(int y=0;y<2&&ok;++y){ if(!indep2(lines[h[x]],lines[g[y]])) ok=false; else if(!(mask[h[x]]&mask[g[y]])) ok=false; }
    if(!ok) continue; Sub9 S; S.add(prodq(lines[h[0]],lines[h[1]])); if(!S.add(prodq(lines[g[0]],lines[g[1]]))) continue;
    string k=S.key(); if(!nets.count(k)){ nets.insert(k); netList.push_back(S);} }
  printf("m=3: |lines|=%d, products=%zu, distinct pencils R=%zu\n", NL, prods.size(), netList.size());
  Sub3 Ysp; vector<P> Yv; for(int a=0;a<m;++a) for(int b=a+1;b<m;++b){ P p{}; p[RI[a][b]]=1; p[RI[m+a][m+b]]=1; Yv.push_back(p); Ysp.add(p); }
  int found=0, withY=0;
  for(auto&R:netList){ vector<P> T; set<P> Ts;
    for(int p=0;p<NL;++p) for(int q=p;q<NL;++q){ Q v=prodq(lines[p],lines[q]); if(!R.reduce(v)) continue;
      vector<R6> Ls,Ms; for(int c:{1,I9,ADD[1][I9],ADD[1][NEG[I9]]}){ V a=lines[p],b=lines[q]; for(int&x:a) x=MUL[x][c]; for(int&x:b) x=MUL[x][c]; Ls.push_back(realForm(a)); Ms.push_back(realForm(b)); }
      for(auto&L:Ls) for(auto&M:Ms){ P Pn=prodr(L,M); int k=0; while(k<21&&!Pn[k]) ++k; if(k<21&&Pn[k]==2) for(int&x:Pn) x=f3(2*x); if(!Ts.count(Pn)){Ts.insert(Pn); T.push_back(Pn);} } }
    Sub3 S; for(auto&p:T) S.add(p); bool hasY=true; for(auto y:Yv){ P t=y; if(!S.reduce(t)) hasY=false; } if(!hasY) continue; ++withY;
    int n=T.size(); bool here=false;
    for(int a=0;a<n&&!here;++a) for(int b=a+1;b<n&&!here;++b){ Sub3 Wb=Ysp; if(!Wb.add(T[a])||!Wb.add(T[b])) continue; Sub3 Sp; for(auto&p:T){ P t=p; if(Wb.reduce(t)) Sp.add(p);} if(Sp.dim()==5) here=true; }
    if(here) ++found; }
  printf("pencils with Y in span: %d; pencils carrying a 5-product algorithm: %d\n", withY, found);
  printf("RESULT (control): %s\n", found? "5-product triangle algorithm found, as expected" : "NOT FOUND: method is broken");
}
