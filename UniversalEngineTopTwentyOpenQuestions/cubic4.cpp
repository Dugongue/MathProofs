// Sanity check for the rank-4 / elliptic-curve theorem on 3x3x3 tensors.
// T_{a,b} has mode-3 slice pencil M(X,Y,Z) = [[-X,0,Y],[0,Z,X],[Y,X,-aX-bZ]],
// det M = X^3 + aX^2Z + bXZ^2 - Y^2Z  (the curve E: y^2 = x^3+ax^2+bx).
// For points q1,q2 on E and a 2-torsion point t, the four lines
//   l1=(p,q1,q2) l2=(p,r1,r2) l3=(q1,r1,s) l4=(q2,r2,s),
//   p=-(q1+q2), r1=q2+t, r2=q1+t, s=-(q1+q2+t)
// should carry a rank-4 decomposition T = sum lambda_i a_i (x) b_i (x) c_i
// exactly when t = (0,0) (the class N of the representation).  a_i, b_i are
// read off from kernels at the vertices, lambda_i from a linear solve.
// Everything mod a prime p; prints whether the 27 equations are consistent.
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
ll P;
ll md(ll a){a%=P;return a<0?a+P:a;}
ll pw(ll a,ll e){ll r=1;a=md(a);while(e){if(e&1)r=r*a%P;a=a*a%P;e>>=1;}return r;}
ll inv(ll a){return pw(a,P-2);}
ll A_,B_;
struct Pt{ll x,y;bool inf;};
Pt add(Pt p,Pt q){ if(p.inf) return q; if(q.inf) return p;
  if(p.x==q.x && md(p.y+q.y)==0) return {0,0,true};
  ll l; if(p.x==q.x) l=md((3*p.x%P*p.x + 2*A_*p.x + B_)%P*inv(2*p.y));
  else l=md((q.y-p.y)*inv(q.x-p.x));
  ll x=md(l*l - A_ - p.x - q.x); ll y=md(l*(p.x-x)-p.y); return {x,y,false}; }
Pt neg(Pt p){ if(p.inf) return p; return {p.x,md(-p.y),false}; }
typedef array<ll,3> V3;
V3 proj(Pt p){ if(p.inf) return {0,1,0}; return {p.x,p.y,1}; }
V3 cross(V3 u,V3 v){ return {md(u[1]*v[2]-u[2]*v[1]),md(u[2]*v[0]-u[0]*v[2]),md(u[0]*v[1]-u[1]*v[0])}; }
ll T[3][3][3];
void buildT(){ memset(T,0,sizeof T);
  // M = -X E11 + Y E13 + Z E22 + X E23 + Y E31 + X E32 + (-aX - bZ) E33 ; index k: X=0,Y=1,Z=2
  T[0][0][0]=md(-1); T[0][2][1]=1; T[1][1][2]=1; T[1][2][0]=1; T[2][0][1]=1; T[2][1][0]=1; T[2][2][0]=md(-A_); T[2][2][2]=md(-B_); }
array<V3,3> Mat(V3 z){ array<V3,3> m; for(int i=0;i<3;i++)for(int j=0;j<3;j++){ ll s=0; for(int k=0;k<3;k++) s+=T[i][j][k]*z[k]%P; m[i][j]=md(s);} return m; }
V3 rightKer(array<V3,3> m){ // rank-2 matrix: kernel = cross of two independent rows
  V3 best{0,0,0}; for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){ V3 c=cross(m[i],m[j]); if(c[0]||c[1]||c[2]) return c; } return best; }
V3 leftKer(array<V3,3> m){ array<V3,3> t; for(int i=0;i<3;i++)for(int j=0;j<3;j++) t[i][j]=m[j][i]; return rightKer(t); }
int trial(Pt q1,Pt q2,Pt t){
  Pt p=neg(add(q1,q2)), r1=add(q2,t), r2=add(q1,t), s=neg(add(add(q1,q2),t));
  // vertices v[i][j]
  map<pair<int,int>,Pt> v; v[{1,2}]=p; v[{1,3}]=q1; v[{1,4}]=q2; v[{2,3}]=r1; v[{2,4}]=r2; v[{3,4}]=s;
  for(auto&kv:v) if(kv.second.inf) return -1;
  V3 c[5]; c[1]=cross(proj(q1),proj(q2)); c[2]=cross(proj(r1),proj(r2)); c[3]=cross(proj(q1),proj(r1)); c[4]=cross(proj(q2),proj(r2));
  // sanity: s on l3 and l4, p on l2
  auto dot=[&](V3 a,V3 b){return md(a[0]*b[0]+a[1]*b[1]+a[2]*b[2]);};
  if(dot(c[3],proj(s))||dot(c[4],proj(s))||dot(c[2],proj(p))||dot(c[1],proj(p))) return -2;
  V3 a[5],b[5];
  for(int i=1;i<=4;i++){ vector<V3> R,L; for(auto&kv:v){ if(kv.first.first==i||kv.first.second==i) continue; auto m=Mat(proj(kv.second)); R.push_back(rightKer(m)); L.push_back(leftKer(m)); }
    b[i]=cross(R[0],R[1]); a[i]=cross(L[0],L[1]); if(!(b[i][0]||b[i][1]||b[i][2])) return -3; }
  // solve sum lambda_i a_i b_i c_i = T  (27 x 4)
  vector<vector<ll>> E; for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++){ vector<ll> row(5); for(int i=1;i<=4;i++) row[i-1]=a[i][x]*b[i][y]%P*c[i][z]%P; row[4]=T[x][y][z]; E.push_back(row);}
  int r=0; for(int col=0;col<4;col++){ int pv=-1; for(int i=r;i<27;i++) if(E[i][col]){pv=i;break;} if(pv<0) continue; swap(E[pv],E[r]); ll iv=inv(E[r][col]); for(int i=0;i<27;i++) if(i!=r&&E[i][col]){ ll f=E[i][col]*iv%P; for(int k=0;k<5;k++) E[i][k]=md(E[i][k]-f*E[r][k]); } r++; }
  for(int i=r;i<27;i++) if(E[i][4]) return 0; // inconsistent
  return 1;
}
int main(){
  mt19937_64 rng(3); int ok=0,bad=0,okWrong=0,badWrong=0;
  vector<ll> primes={10007,10009,100003,1000003};
  for(ll pr:primes){ P=pr;
    for(int rep=0;rep<40;rep++){
      A_=rng()%P; B_=rng()%P; if(md(B_*(A_*A_-4*B_))==0) continue;
      buildT();
      // random points on E
      auto rpt=[&](){ while(true){ ll x=rng()%P; ll rhs=md(x*x%P*x + A_*x%P*x + B_*x); if(rhs==0) continue; if(pw(rhs,(P-1)/2)!=1) continue; // sqrt via Tonelli-lite: brute for small P
          ll y=-1; if(P%4==3) y=pw(rhs,(P+1)/4); else { for(ll yy=1;yy<P;yy++) if(yy*yy%P==rhs){y=yy;break;} }
          if(y<0||md(y*y)!=rhs) continue; return Pt{x,y,false}; } };
      Pt t{0,0,false};
      int res=trial(rpt(),rpt(),t); if(res==1) ok++; else if(res==0) bad++;
      // other 2-torsion points if rational: roots of x^2+ax+b
      ll disc=md(A_*A_-4*B_);
      if(pw(disc,(P-1)/2)==1){ ll sq=-1; if(P%4==3) sq=pw(disc,(P+1)/4); else for(ll yy=1;yy<P;yy++) if(yy*yy%P==disc){sq=yy;break;}
        ll x1=md((-A_+sq)*inv(2)); Pt t2{x1,0,false}; int r2=trial(rpt(),rpt(),t2); if(r2==1) okWrong++; else if(r2==0) badWrong++; }
    }
  }
  printf("t=(0,0): consistent %d, inconsistent %d\n",ok,bad);
  printf("t=other 2-torsion: consistent %d, inconsistent %d\n",okWrong,badWrong);
}
