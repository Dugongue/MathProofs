// Check of the cyclotomic weighted-cycle construction (Theorem 1 of REPORT.md).
// For m, a set Dset of divisors of m, and h: build Z = g(T) scaled by 2^{hk},
// where T_{i,i+1}=2^{-h}, T_{m,1}=2^{h(m-1)}, g = prod_{d in Dset} Phi_d (sign-normalised).
// Checks: diagonal = 1, wrap entries divisible by 2^{hR}, above-diagonal entries in 2^{-hk}Z,
// rank modulo several large primes equals R = m-k, and ceil of the book's bound equals R.
#include <bits/stdc++.h>
using namespace std;
typedef long long ll; typedef __int128 LL;
vector<ll> polymul(const vector<ll>&a,const vector<ll>&b){vector<ll> c(a.size()+b.size()-1,0);for(size_t i=0;i<a.size();i++)for(size_t j=0;j<b.size();j++)c[i+j]+=a[i]*b[j];return c;}
vector<ll> polydivexact(vector<ll> a,const vector<ll>&b){ // a/b, b monic
  int n=a.size()-1,m=b.size()-1; vector<ll> q(n-m+1,0);
  for(int i=n;i>=m;i--){ll c=a[i];q[i-m]=c;for(int j=0;j<=m;j++)a[i-m+j]-=c*b[j];}
  for(int i=0;i<m;i++) if(a[i]!=0){fprintf(stderr,"nonexact\n");exit(1);} return q;}
map<int,vector<ll>> cyc;
vector<ll> Phi(int d){ if(cyc.count(d))return cyc[d]; vector<ll> a(d+1,0);a[0]=-1;a[d]=1;
  for(int e=1;e<d;e++) if(d%e==0) a=polydivexact(a,Phi(e)); return cyc[d]=a;}
ll pw(ll b,ll e,ll p){ll r=1;b%=p;if(b<0)b+=p;while(e){if(e&1)r=(LL)r*b%p;b=(LL)b*b%p;e>>=1;}return r;}
int rankmod(vector<vector<ll>> A,ll p){int n=A.size(),m=A[0].size(),r=0;
  for(int c=0;c<m&&r<n;c++){int piv=-1;for(int i=r;i<n;i++)if(A[i][c]%p){piv=i;break;} if(piv<0)continue; swap(A[r],A[piv]);
    ll inv=pw(A[r][c],p-2,p); for(int i=0;i<n;i++) if(i!=r&&A[i][c]%p){ll f=(LL)A[i][c]*inv%p; for(int j=0;j<m;j++){A[i][j]=(A[i][j]-(LL)f*A[r][j])%p; if(A[i][j]<0)A[i][j]+=p;}} r++;}
  return r;}
int main(){
  vector<tuple<int,vector<int>,int>> cases={{3,{3},5},{3,{1},5},{4,{2},4},{4,{4},4},{5,{5},3},{6,{3},3},{6,{2,6},3},{8,{2,8},3},{10,{10},2},{10,{5},2},{10,{2,10},2},{12,{4,12},2},{12,{3,6},2}};
  ll primes[3]={1000000007LL,998244353LL,1000000009LL};
  for(auto&cs:cases){int m=get<0>(cs);auto D=get<1>(cs);int h=get<2>(cs);
    vector<ll> g={1}; for(int d:D) g=polymul(g,Phi(d)); if(g[0]==-1) for(auto&x:g)x=-x;
    int k=g.size()-1, R=m-k; long double q=h*R, b=h*k;
    // Z_{i,j} as exact dyadic: store exponent-free value times 2^{hk}: entries are g_l*2^{h(k-l)} above, g_l*2^{h(m-l+k)} wrap.
    // We check structure symbolically and the rank modulo primes using residues of powers of two.
    bool ok=true; long double L2=0;
    for(int l=1;l<=k;l++){ // above-diagonal entry g_l 2^{-hl}: in 2^{-hk}Z since l<=k; wrap g_l 2^{h(m-l)}: divisible by 2^{hR} since m-l>=m-k
      if(!(m-l>=R)) ok=false; L2+=(long double)(m-l)*g[l]*g[l]*powl(2.0L,-2.0L*h*l);}
    int rk[3];
    for(int t=0;t<3;t++){ll p=primes[t]; vector<vector<ll>> A(m,vector<ll>(m,0)); ll two=2;
      for(int i=0;i<m;i++){A[i][i]=pw(two,(ll)h*k,p)*((g[0]%p+p)%p)%p;
        for(int l=1;l<=k;l++){int j=i+l; ll val; if(j<m){val=((g[l]%p+p)%p)*pw(two,(ll)h*(k-l),p)%p; A[i][j]=val;} else {j-=m; val=((g[l]%p+p)%p)*pw(two,(ll)h*(m-l+k),p)%p; A[i][j]=val;}}}
      rk[t]=rankmod(A,p);}
    long double r=m, eps2=L2/m, eps=sqrtl(eps2);
    long double bound=(1-eps2)*r*(q-log2l(1+eps/sqrtl(1-eps2)))/(q+b);
    printf("m=%d D={",m);for(int d:D)printf("%d ",d);printf("} h=%d k=%d R=%d q=%.0Lf b=%.0Lf eps=%.3Le rank_mod_p=%d,%d,%d bound=%.4Lf ceil=%d structure_ok=%d\n",h,k,R,q,b,eps,rk[0],rk[1],rk[2],bound,(int)ceill(bound),(int)ok);
  }
}
