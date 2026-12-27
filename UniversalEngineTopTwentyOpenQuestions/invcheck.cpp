// Sanity check for the W+W argument.
// Builds SL3^3 invariants of 3x3x3 tensors by epsilon contractions
// (degree 6: two epsilons per mode; degree 12: four per mode), evaluates
// them mod p at U_3, at Z0 = e113+e131+e311+e223+e232+e322 and at random
// sums of two tangent vectors Theta_1+Theta_2, and compares the projective
// invariant points (I6^2 : J12).  Prediction of the proof: every
// Theta_1+Theta_2 has the same point as Z0, and U_3 has a different one.
#include <bits/stdc++.h>
using namespace std;
typedef long long ll; typedef unsigned long long u64;
const ll P=1000000007LL;
ll md(ll a){a%=P; return a<0?a+P:a;}
mt19937_64 rng(7);
typedef array<ll,27> Ten;
ll X(const Ten&T,int i,int j,int k){return T[i*9+j*3+k];}
// all ways to fill a mode: partition of copies into triples (given), each
// triple gets a permutation of {0,1,2}; returns list of (assignment,sign)
struct Asg{vector<int> v; int sg;};
vector<Asg> modeAsg(const vector<array<int,3>>&parts,int ncopies){
  int perm[6][3]={{0,1,2},{1,2,0},{2,0,1},{0,2,1},{2,1,0},{1,0,2}}; int sgn[6]={1,1,1,-1,-1,-1};
  int np=parts.size(); vector<Asg> out; int tot=1; for(int i=0;i<np;i++) tot*=6;
  for(int c=0;c<tot;c++){ Asg a; a.v.assign(ncopies,0); a.sg=1; int cc=c; for(int t=0;t<np;t++){int p=cc%6;cc/=6; for(int u=0;u<3;u++) a.v[parts[t][u]]=perm[p][u]; a.sg*=sgn[p];} out.push_back(a);}
  return out;
}
ll det3(ll a[3],ll b[3],ll c[3]){ ll r=a[0]*md(b[1]*c[2]-b[2]*c[1])%P - a[1]*md(b[0]*c[2]-b[2]*c[0])%P + a[2]*md(b[0]*c[1]-b[1]*c[0])%P; return md(r);}
ll contract(const Ten&T,const vector<array<int,3>>&p1,const vector<array<int,3>>&p2,const vector<array<int,3>>&p3,int n){
  auto A1=modeAsg(p1,n), A2=modeAsg(p2,n); ll s=0;
  for(auto&a:A1) for(auto&b:A2){
    ll prod=a.sg*b.sg; prod=md(prod);
    for(auto&tr:p3){ ll v[3][3]; for(int u=0;u<3;u++){int m=tr[u]; for(int k=0;k<3;k++) v[u][k]=X(T,a.v[m],b.v[m],k);} prod=prod*det3(v[0],v[1],v[2])%P; if(!prod)break; }
    s=(s+prod)%P;
  }
  return s;
}
Ten U3(){Ten T{}; for(int i=0;i<3;i++) T[i*9+i*3+i]=1; return T;}
Ten Z0(){Ten T{}; int s[6][3]={{0,0,2},{0,2,0},{2,0,0},{1,1,2},{1,2,1},{2,1,1}}; for(auto&e:s) T[e[0]*9+e[1]*3+e[2]]=1; return T;}
Ten tangentSum(){ Ten T{}; for(int t=0;t<2;t++){ ll p[3],pp[3],q[3],qp[3],s[3],sp[3]; for(int i=0;i<3;i++){p[i]=rng()%P;pp[i]=rng()%P;q[i]=rng()%P;qp[i]=rng()%P;s[i]=rng()%P;sp[i]=rng()%P;}
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){ ll v=(p[i]*q[j]%P*sp[k] + p[i]*qp[j]%P*s[k] + pp[i]*q[j]%P*s[k])%P; T[i*9+j*3+k]=(T[i*9+j*3+k]+v)%P; } } return T; }
Ten randomT(){Ten T; for(auto&x:T) x=rng()%P; return T;}
vector<array<int,3>> randParts(int n){ vector<int> v(n); iota(v.begin(),v.end(),0); shuffle(v.begin(),v.end(),rng); vector<array<int,3>> r; for(int i=0;i<n;i+=3) r.push_back({v[i],v[i+1],v[i+2]}); return r;}
int main(){
  // degree 6
  vector<array<int,3>> a1={{0,1,2},{3,4,5}};
  vector<array<int,3>> b1,c1; ll i6r=0; Ten R=randomT();
  for(int tries=0;tries<200;tries++){ b1=randParts(6); c1=randParts(6); i6r=contract(R,a1,b1,c1,6); if(i6r) break; }
  printf("I6 random = %lld\n",i6r);
  // degree 12: find two contraction invariants J1,J2
  vector<array<int,3>> a2={{0,1,2},{3,4,5},{6,7,8},{9,10,11}};
  vector<vector<array<int,3>>> B,C; vector<Ten> pts={randomT(),randomT(),randomT()};
  auto I6=[&](const Ten&T){return contract(T,a1,b1,c1,6);};
  for(int tries=0;tries<40 && B.size()<2;tries++){
    auto b=randParts(12), c=randParts(12);
    ll v0=contract(pts[0],a2,b,c,12); if(!v0) continue;
    // independence from I6^2 and from the first J
    ll v1=contract(pts[1],a2,b,c,12);
    ll s0=I6(pts[0])*I6(pts[0])%P, s1=I6(pts[1])*I6(pts[1])%P;
    if(md(v0*s1-v1*s0)==0){ continue; }
    B.push_back(b); C.push_back(c);
  }
  printf("found %zu degree-12 invariants independent of I6^2\n",B.size());
  auto J=[&](const Ten&T){return contract(T,a2,B[0],C[0],12);};
  auto rep=[&](const char*nm,const Ten&T){ ll i6=I6(T), j=J(T); printf("%-10s I6=%lld J=%lld\n",nm,i6,j); return make_pair(i6*i6%P,j); };
  auto u=rep("U3",U3()); auto z=rep("Z0",Z0());
  printf("cross(U3,Z0) = %lld (nonzero => different invariant points)\n", md(u.first*z.second-u.second*z.first));
  for(int r=0;r<3;r++){ auto x=rep("tangent2",tangentSum()); printf("  cross(T,Z0) = %lld   cross(T,U3) = %lld\n", md(x.first*z.second-x.second*z.first), md(x.first*u.second-x.second*u.first)); }
}
