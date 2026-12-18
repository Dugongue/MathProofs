// Check of the sharpened Smith-factor adelic inequality (Theorem 4 of REPORT.md) over Q:
//   sum_p log2( r / sum_j |d_j|_p^lambda ) <= lambda * ( log2 ||T||_F - (1/2) log2 r ),
// with equality for T = delta * (signed permutation). Smith factors from determinantal divisors.
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
ll gcdll(ll a,ll b){a=llabs(a);b=llabs(b);while(b){ll t=a%b;a=b;b=t;}return a;}
ll det(vector<vector<ll>> M){ // Bareiss, small sizes
  int n=M.size(); ll prev=1, sign=1;
  for(int k=0;k<n-1;k++){ if(M[k][k]==0){int s=-1;for(int i=k+1;i<n;i++)if(M[i][k]){s=i;break;} if(s<0)return 0; swap(M[k],M[s]); sign=-sign;}
    for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++) M[i][j]=(M[i][j]*M[k][k]-M[i][k]*M[k][j])/prev; prev=M[k][k];}
  return sign*M[n-1][n-1];}
int main(){ mt19937 rng(12345); int bad=0, tests=0; long double maxratio=-1e9;
  for(int it=0;it<20000;it++){
    int m=2+rng()%3, n=2+rng()%3; int B=1+rng()%12; vector<vector<ll>> T(m,vector<ll>(n));
    for(auto&r:T)for(auto&x:r) x=(ll)(rng()%(2*B+1))-B;
    if(it%5==0){ // scaled signed permutation padded
      for(auto&r:T)for(auto&x:r)x=0; int r0=min(m,n); ll del=1+rng()%30; vector<int> perm(r0); iota(perm.begin(),perm.end(),0); shuffle(perm.begin(),perm.end(),rng);
      for(int i=0;i<r0;i++) T[i][perm[i]]=(rng()%2?del:-del);}
    // determinantal divisors
    vector<ll> Dk(1,1); int rank=0;
    for(int k=1;k<=min(m,n);k++){ ll g=0;
      vector<int> rs(m),cs(n); // enumerate subsets via bitmasks
      for(int a=0;a<(1<<m);a++) if(__builtin_popcount(a)==k) for(int c=0;c<(1<<n);c++) if(__builtin_popcount(c)==k){
        vector<int> R,C; for(int i=0;i<m;i++)if(a>>i&1)R.push_back(i); for(int j=0;j<n;j++)if(c>>j&1)C.push_back(j);
        vector<vector<ll>> M(k,vector<ll>(k)); for(int i=0;i<k;i++)for(int j=0;j<k;j++)M[i][j]=T[R[i]][C[j]]; g=gcdll(g,det(M));}
      if(g==0)break; Dk.push_back(g); rank=k;}
    if(rank==0)continue; vector<ll> d(rank); for(int j=1;j<=rank;j++) d[j-1]=Dk[j]/Dk[j-1];
    long double fro=0; for(auto&r:T)for(auto x:r)fro+=(long double)x*x; fro=sqrtl(fro);
    for(long double lam: {0.25L,1.0L,3.0L}){
      // primes dividing some d_j
      set<ll> P; for(ll x:d){ll y=x; for(ll p=2;p*p<=y;p++) while(y%p==0){P.insert(p);y/=p;} if(y>1)P.insert(y);}
      long double lhs=0; for(ll p:P){ long double s=0; for(ll x:d){int v=0; ll y=x; while(y%p==0){y/=p;v++;} s+=powl((long double)p,-lam*v);} lhs+=log2l(rank/s);}
      long double rhs=lam*(log2l(fro)-0.5L*log2l(rank)); tests++;
      if(lhs>rhs+1e-9L) bad++; if(rhs-lhs<1e-9L && it%5!=0){ int nz=0; ll a0=0; bool same=true; for(auto&r:T)for(auto x:r) if(x){nz++; if(!a0)a0=llabs(x); else if(llabs(x)!=a0) same=false;} if(nz!=rank||!same) printf("equality at non-perm example nz=%d rank=%d\n",nz,rank);}
      if(it%5==0 && fabsl(lhs-rhs)>1e-9L) printf("perm example not equality %Lf %Lf\n",lhs,rhs);
    }
  }
  printf("tests=%d violations=%d\n",tests,bad);
}
