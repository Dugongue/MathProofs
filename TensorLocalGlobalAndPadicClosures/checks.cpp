// Sanity checks for the 4x4x8 Lind-Reichardt tensor. Exact integer / modular arithmetic only.
#include <cstdio>
#include <vector>
#include <array>
#include <random>
#include <numeric>
#include <cstdlib>
using namespace std;
typedef long long ll; typedef __int128 LL;
// W coordinates of a symmetric 4x4 matrix M (indices 0..3 = a,b,c,d):
// (M01,M03,M12,M13,M23,M02,M22,M33); W: M02=M11, M00=17*M22+2*M33.
// L coordinates (L: M02=M11): (M00,M01,M03,M12,M13,M23,M02,M22,M33)
ll md(ll x, ll p){x%=p; if(x<0)x+=p; return x;}
ll pw(ll b,ll e,ll p){ll r=1;b=md(b,p);while(e){if(e&1)r=(LL)r*b%p;b=(LL)b*b%p;e>>=1;}return r;}
int rankmod(vector<vector<ll>> A, ll p){
  int n=A.size(), m=A[0].size(), r=0;
  for(auto&row:A) for(auto&x:row) x=md(x,p);
  for(int c=0;c<m&&r<n;c++){int piv=-1;for(int i=r;i<n;i++)if(A[i][c]){piv=i;break;}
    if(piv<0)continue; swap(A[piv],A[r]); ll inv=pw(A[r][c],p-2,p);
    for(int i=0;i<n;i++) if(i!=r&&A[i][c]){ll f=(LL)A[i][c]*inv%p; for(int j=0;j<m;j++) A[i][j]=md(A[i][j]-(LL)f*A[r][j],p);} r++;}
  return r;
}
// exact integer determinant by Bareiss
LL bareiss(vector<vector<LL>> A){int n=A.size(); LL prev=1; int sign=1;
  for(int k=0;k<n-1;k++){ if(A[k][k]==0){int s=-1;for(int i=k+1;i<n;i++)if(A[i][k]){s=i;break;} if(s<0)return 0; swap(A[s],A[k]); sign=-sign;}
    for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++) A[i][j]=(A[i][j]*A[k][k]-A[i][k]*A[k][j])/prev; prev=A[k][k];}
  return sign*A[n-1][n-1];}
vector<ll> Lcoord(array<ll,4> z){ll a=z[0],b=z[1],c=z[2],d=z[3];
  return {a*a,a*b,a*d,b*c,b*d,c*d,a*c,c*c,d*d};}
int main(){
  const ll P=1000000007LL;
  // 1. The 8 slices of T in L-coordinates; check they are independent and satisfy the W equations.
  vector<vector<ll>> S={ {0,1,0,0,0,0,0,0,0},{0,0,1,0,0,0,0,0,0},{0,0,0,1,0,0,0,0,0},{0,0,0,0,1,0,0,0,0},
    {0,0,0,0,0,1,0,0,0},{0,0,0,0,0,0,1,0,0},{17,0,0,0,0,0,0,1,0},{2,0,0,0,0,0,0,0,1}};
  printf("rank of slices = %d (expect 8)\n",rankmod(S,P));
  // 2. Nine rational rank-one points on the cone ac=b^2, spanning L (dim 9).
  vector<array<ll,4>> Z={{1,0,0,0},{0,0,1,0},{1,1,1,0},{1,-1,1,0},{4,2,1,0},{1,0,0,1},{0,0,1,1},{1,1,1,1},{0,0,0,1}};
  vector<vector<LL>> A; for(auto z:Z){auto v=Lcoord(z); vector<LL> r(v.begin(),v.end()); A.push_back(r);}
  printf("det of 9 cone points in L-coords = %lld (nonzero => R_Q(T)<=9)\n",(ll)bareiss(A));
  // 3. Q(sqrt2): rational and sqrt2 parts of v(P) for x^4-17z^4=s^2 points; W-coords (M01,M03,M12,M13,M23,M02,M22,M33)
  ll pts[5][3]={{1,0,1},{3,1,8},{-3,1,8},{7,3,32},{-7,3,32}};
  vector<vector<ll>> B;
  for(auto&q:pts){ll x=q[0],z=q[1],s=q[2];
    // y = s/sqrt2 ; rational part (times 2 to clear 1/2), sqrt2 part (times 2)
    B.push_back({2*x*x*x*z,0,2*x*z*z*z,0,0,2*x*x*z*z,2*z*z*z*z,x*x*x*x-17*z*z*z*z});
    B.push_back({0,s*x*x,0,s*x*z,s*z*z,0,0,0});}
  printf("rank over Q of rational/sqrt2 parts = %d (expect 8 => R_{Q(sqrt2)}(T)=8)\n",rankmod(B,P));
  // 4. F_p: count points of C and rank of their Veronese images in W, small good primes.
  for(ll p: {3LL,5LL,7LL,11LL,13LL,19LL,23LL}){
    vector<vector<ll>> R; int cnt=0;
    for(ll a=0;a<p;a++)for(ll b=0;b<p;b++)for(ll c=0;c<p;c++)for(ll d=0;d<p;d++){
      // projective normalisation: first nonzero coordinate = 1
      ll z[4]={a,b,c,d}; int f=-1; for(int i=0;i<4;i++) if(z[i]){f=i;break;} if(f<0||z[f]!=1) continue;
      if(md(a*c-b*b,p)) continue; if(md(a*a-17*c*c-2*d*d,p)) continue; cnt++;
      R.push_back({a*b,a*d,b*c,b*d,c*d,a*c,c*c,d*d}); }
    printf("p=%lld  #C(F_p)=%d  rank of Veronese images in W = %d\n",p,cnt,R.empty()?0:rankmod(R,p));
  }
  // 5. Rational points: brute search of 2y^2=x^4-17z^4 with small coprime x,z (expect none).
  int found=0; for(ll x=-300;x<=300;x++)for(ll z=0;z<=300;z++){ if(std::gcd(llabs(x),z)!=1) continue; LL v=(LL)x*x*x*x-(LL)17*z*z*z*z; if(v<0||v%2) continue; v/=2; ll s=(ll)sqrtl((long double)v); while((LL)s*s>v)s--; while((LL)(s+1)*(s+1)<=v)s++; if((LL)s*s==v){found++;}}
  printf("rational points with |x|,z<=300: %d (expect 0)\n",found);
  // 6. Integral search: 9 integral points z (ac=b^2) whose zz^T generate a lattice containing W_Z.
  vector<array<ll,4>> pool;
  for(ll x=-3;x<=3;x++)for(ll w=-3;w<=3;w++)for(ll t=-2;t<=2;t++)for(ll d=-3;d<=3;d++){
    if(t==0) { if(x||w) continue; }
    if(std::gcd(llabs(x),llabs(w))!=1 && !(x==0&&w==0)) continue;
    array<ll,4> z={t*x*x,t*x*w,t*w*w,d}; if(z[0]==0&&z[1]==0&&z[2]==0&&z[3]==0) continue; pool.push_back(z);}
  mt19937 rng(12345); int best=0; ll bestdet=0;
  for(int it=0;it<200000;it++){
    vector<array<ll,4>> pick; for(int k=0;k<9;k++) pick.push_back(pool[rng()%pool.size()]);
    vector<vector<LL>> M; for(auto z:pick){auto v=Lcoord(z); M.push_back(vector<LL>(v.begin(),v.end()));}
    LL D=bareiss(M); if(D==1||D==-1){ printf("unimodular 9-set found at it=%d:\n",it); for(auto z:pick) printf("  (%lld,%lld,%lld,%lld)\n",z[0],z[1],z[2],z[3]); best=1; break;}
  }
  if(!best) printf("no unimodular 9-set in random search\n");
}
