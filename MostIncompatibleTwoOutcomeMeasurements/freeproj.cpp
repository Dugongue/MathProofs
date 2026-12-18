// Sanity check for the free-projection upper bound: k Haar-random PVMs with n outcomes of
// rank D/n each; computes max over all n^k selected sums of the largest eigenvalue (power
// iteration) and compares with the free edge x+ = 1+(k-2)p+2 sqrt((k-1)p(1-p)), p=1/n.
// Enumeration only.
#include <bits/stdc++.h>
using namespace std; typedef complex<double> cd; typedef vector<cd> Vec;
int main(int argc,char**argv){
  int k=atoi(argv[1]), n=atoi(argv[2]), D=atoi(argv[3]);
  mt19937 rng(7); normal_distribution<double> g(0,1);
  // store for each x and a an orthonormal basis (D/n vectors) of the range
  vector<vector<vector<Vec>>> B(k,vector<vector<Vec>>(n));
  for(int x=0;x<k;x++){ vector<Vec> U(D,Vec(D)); for(auto&r:U)for(auto&v:r)v=cd(g(rng),g(rng));
    for(int i=0;i<D;i++){ for(int j=0;j<i;j++){cd ip=0;for(int t=0;t<D;t++) ip+=conj(U[j][t])*U[i][t]; for(int t=0;t<D;t++) U[i][t]-=ip*U[j][t];} double nr=0;for(int t=0;t<D;t++) nr+=norm(U[i][t]); nr=sqrt(nr); for(int t=0;t<D;t++) U[i][t]/=nr;}
    for(int i=0;i<D;i++) B[x][i%n].push_back(U[i]); }
  auto applyP=[&](int x,int a,const Vec&v){ Vec r(D,0); for(auto&b:B[x][a]){cd ip=0;for(int t=0;t<D;t++) ip+=conj(b[t])*v[t]; for(int t=0;t<D;t++) r[t]+=ip*b[t];} return r;};
  long long NJ=1; for(int x=0;x<k;x++) NJ*=n; double best=0;
  for(long long J=0;J<NJ;J++){ long long t=J; vector<int> j(k); for(int x=0;x<k;x++){j[x]=t%n;t/=n;}
    Vec v(D); for(auto&z:v) z=cd(g(rng),g(rng)); double lam=0;
    for(int it=0;it<300;it++){ Vec w(D,0); for(int x=0;x<k;x++){ Vec r=applyP(x,j[x],v); for(int q=0;q<D;q++) w[q]+=r[q]; }
      double nr=0; for(auto&z:w) nr+=norm(z); nr=sqrt(nr); double nv=0; for(auto&z:v) nv+=norm(z); lam=nr/sqrt(nv); for(int q=0;q<D;q++) v[q]=w[q]/nr; }
    best=max(best,lam); }
  double p=1.0/n, xp=1+(k-2)*p+2*sqrt((k-1)*p*(1-p));
  double low=1.0/n+(n-2+sqrt((double)(n-2)*(n-2)+4.0*k*(n-1)))/(2.0*k*n);
  printf("k=%d n=%d D=%d: max selected-sum eigenvalue %.4f, free edge %.4f; eta upper %.4f vs free %.4f; universal lower %.4f\n",k,n,D,best,xp,best/k,xp/k,low);
}
