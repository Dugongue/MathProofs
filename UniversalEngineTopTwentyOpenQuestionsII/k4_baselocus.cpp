// Sanity check (not a proof) for the equality case m = 4 of Theorem Q17-B.
// Over F_9 = F_3(i), restrict the nine products of the K_4 formula
// (UniversalEngineTopTwentyOpenQuestions, Theorem Q17-A) to
// Omega = { z_a = t_a (1, i) }, and check:
//   * the restrictions span a space U of dimension 3 = m - 1;
//   * the base locus of U in P^3(F_9) has exactly 8 = 2^{m-1} points;
//   * every base point is reduced (gradients of U span a 3-dim space);
//   * every base point has support of size <= 2;
//   * every coordinate plane contains exactly 4 base points.
// g++ -O2 -std=c++17 k4_baselocus.cpp -o k4_baselocus
#include <cstdio>
#include <vector>
#include <array>
using namespace std;
struct F9 { int a, b; }; // a + b i, i^2 = -1, mod 3
static int md(int x){ x%=3; if(x<0) x+=3; return x; }
F9 mk(int a,int b){ return {md(a),md(b)}; }
F9 add(F9 x,F9 y){ return mk(x.a+y.a,x.b+y.b); }
F9 sub(F9 x,F9 y){ return mk(x.a-y.a,x.b-y.b); }
F9 mul(F9 x,F9 y){ return mk(x.a*y.a-x.b*y.b, x.a*y.b+x.b*y.a); }
bool isz(F9 x){ return x.a==0&&x.b==0; }
F9 inv(F9 x){ for(int a=0;a<3;a++)for(int b=0;b<3;b++){F9 y=mk(a,b); F9 p=mul(x,y); if(p.a==1&&p.b==0) return y;} return mk(0,0); }
const int m=4;
// quadric in t: symmetric matrix Q[a][b], value = sum_{a,b} Q[a][b] t_a t_b
typedef array<array<F9,m>,m> Quad;
Quad prodq(const array<F9,m>& l, const array<F9,m>& r){
  Quad q; F9 h=inv(mk(2,0));
  for(int a=0;a<m;a++)for(int b=0;b<m;b++) q[a][b]=mul(h,add(mul(l[a],r[b]),mul(l[b],r[a])));
  return q;
}
// restrict linear form with integer x-coeffs cx and y-coeffs cy: x_a = t_a, y_a = i t_a
array<F9,m> restr(const int* cx,const int* cy){ array<F9,m> l; for(int a=0;a<m;a++) l[a]=mk(cx[a],cy[a]); return l; }
int rankrows(vector<vector<F9>> M){
  int r=0, cols=M.empty()?0:M[0].size();
  for(int c=0;c<cols&&r<(int)M.size();c++){
    int piv=-1; for(int i=r;i<(int)M.size();i++) if(!isz(M[i][c])){piv=i;break;}
    if(piv<0) continue; swap(M[piv],M[r]); F9 iv=inv(M[r][c]);
    for(int i=0;i<(int)M.size();i++) if(i!=r && !isz(M[i][c])){ F9 f=mul(M[i][c],iv); for(int j=0;j<cols;j++) M[i][j]=sub(M[i][j],mul(f,M[r][j])); }
    r++;
  }
  return r;
}
int main(){
  vector<Quad> Q;
  int z[4]={0,0,0,0};
  auto e=[&](int a){ static int v[4]; for(int k=0;k<4;k++) v[k]=(k==a); return v; };
  // monomial products x1x2, y1y2, x3x4, y3y4
  { int a1[4]={1,0,0,0}, a2[4]={0,1,0,0}; Q.push_back(prodq(restr(a1,z),restr(a2,z))); Q.push_back(prodq(restr(z,a1),restr(z,a2))); }
  { int a3[4]={0,0,1,0}, a4[4]={0,0,0,1}; Q.push_back(prodq(restr(a3,z),restr(a4,z))); Q.push_back(prodq(restr(z,a3),restr(z,a4))); }
  (void)e;
  int eta[4]={1,1,-1,-1};
  int E[5][3]={{1,1,1},{1,1,-1},{1,-1,1},{-1,1,1},{-1,1,-1}};
  for(int k=0;k<5;k++){
    int eps[4]={1,E[k][0],E[k][1],E[k][2]};
    int cx[4],cy[4],my[4];
    for(int a=0;a<4;a++){ cx[a]=eps[a]; cy[a]=eps[a]*eta[a]; my[a]=-cy[a]; }
    Q.push_back(prodq(restr(cx,cy),restr(cx,my))); // (X+Y)(X-Y)
  }
  vector<vector<F9>> rows;
  for(auto&q:Q){ vector<F9> v; for(int a=0;a<m;a++)for(int b=a;b<m;b++) v.push_back(q[a][b]); rows.push_back(v); }
  printf("dim U = %d (expect 3)\n", rankrows(rows));
  // enumerate projective points of P^3(F_9): first nonzero coordinate = 1
  vector<array<F9,m>> pts;
  int total=1; for(int k=0;k<m;k++) total*=9;
  for(int code=1; code<total; code++){
    array<F9,m> p; int c=code; for(int k=0;k<m;k++){ p[k]=mk((c%9)%3,(c%9)/3); c/=9; }
    int f=0; while(isz(p[f])) f++;
    if(!(p[f].a==1&&p[f].b==0)) continue;
    bool ok=true;
    for(auto&q:Q){ F9 s=mk(0,0); for(int a=0;a<m;a++)for(int b=0;b<m;b++) s=add(s,mul(q[a][b],mul(p[a],p[b]))); if(!isz(s)){ok=false;break;} }
    if(ok) pts.push_back(p);
  }
  printf("base points over F_9: %zu (expect 8)\n", pts.size());
  bool allred=true, allsupp=true;
  for(auto&p:pts){
    vector<vector<F9>> g; int supp=0; for(int a=0;a<m;a++) if(!isz(p[a])) supp++;
    if(supp>2) allsupp=false;
    for(auto&q:Q){ vector<F9> v(m); for(int a=0;a<m;a++){ F9 s=mk(0,0); for(int b=0;b<m;b++) s=add(s,mul(q[a][b],p[b])); v[a]=s; } g.push_back(v); }
    int r=rankrows(g); if(r!=m-1) allred=false;
    printf("  point (");
    for(int a=0;a<m;a++) printf("%d%+di%s", p[a].a, p[a].b, a<m-1?", ":"");
    printf(")  support %d  gradient rank %d\n", supp, r);
  }
  printf("all reduced: %s; all support <= 2: %s\n", allred?"yes":"NO", allsupp?"yes":"NO");
  for(int c=0;c<m;c++){ int cnt=0; for(auto&p:pts) if(isz(p[c])) cnt++; printf("coordinate plane t_%d = 0 contains %d base points (expect 4)\n", c+1, cnt); }
  return 0;
}
