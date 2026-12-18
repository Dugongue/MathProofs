// Sanity check: Kronecker law K_n(l,m,v) = g f f f/(n!)^2 vs Plancherel^3.
// Prints n, chi2 (exact identity vs sum), n*TV, n^2*chi2, and the 4-party TV scaled by n^2.
#include <bits/stdc++.h>
using namespace std;
typedef __int128 i128;
typedef long long ll;
vector<vector<int>> parts;
void gen(int n,int mx,vector<int>&cur){ if(n==0){parts.push_back(cur);return;} for(int k=min(n,mx);k>=1;k--){cur.push_back(k);gen(n-k,k,cur);cur.pop_back();}}
// MN character via beta-set recursion with memo
map<pair<vector<int>,int>,ll> memo;
vector<int> rho_g;
ll chi(vector<int> lam,int idx){ // lam partition, remove parts rho_g[idx..]
  if(idx==(int)rho_g.size()) return lam.empty()?1:0;
  auto key=make_pair(lam,idx); auto it=memo.find(key); if(it!=memo.end()) return it->second;
  int k=rho_g[idx]; int L=lam.size();
  // beta numbers
  vector<int> b(L); for(int i=0;i<L;i++) b[i]=lam[i]+(L-1-i);
  set<int> B(b.begin(),b.end()); ll res=0;
  for(int i=0;i<L;i++){ int x=b[i]; if(x-k<0||B.count(x-k)) continue;
    int sgn=0; for(int y:b) if(y<x&&y>x-k) sgn++;
    vector<int> nb=b; nb[i]=x-k; sort(nb.rbegin(),nb.rend());
    vector<int> nl; for(int j=0;j<L;j++){int v=nb[j]-(L-1-j); if(v>0) nl.push_back(v);}
    res+=((sgn&1)?-1:1)*chi(nl,idx+1);}
  memo[key]=res; return res;}
int main(){
  for(int n=2;n<=16;n++){
    parts.clear(); vector<int> cur; gen(n,n,cur); int P=parts.size();
    long double fact=1; for(int i=2;i<=n;i++) fact*=i;
    ll factl=1; for(int i=2;i<=n;i++) factl*=i;
    vector<vector<ll>> X(P,vector<ll>(P)); vector<ll> csz(P);
    for(int r=0;r<P;r++){ rho_g=parts[r]; memo.clear();
      map<int,int> mult; for(int v:parts[r]) mult[v]++; ll z=1; for(auto&pr:mult){for(int t=0;t<pr.second;t++) z*=pr.first; for(int t=2;t<=pr.second;t++) z*=t;}
      csz[r]=factl/z;
      for(int l=0;l<P;l++) X[l][r]=chi(parts[l],0);}
    int id=P-1; // (1^n) is last in this ordering
    vector<ll> f(P); for(int l=0;l<P;l++) f[l]=X[l][id];
    long double tv=0, chi2=0, sumg2=0; long double tv4=0;
    vector<long double> pl(P); for(int l=0;l<P;l++) pl[l]=(long double)f[l]*f[l]/fact;
    for(int a=0;a<P;a++) for(int b=0;b<P;b++){
      vector<i128> A(P); for(int r=0;r<P;r++) A[r]=(i128)csz[r]*X[a][r]*X[b][r];
      for(int c=0;c<P;c++){ i128 s=0; for(int r=0;r<P;r++) s+=A[r]*X[c][r];
        ll g=(ll)(s/factl); if(s%factl!=0){printf("nonint\n");return 1;}
        sumg2+=(long double)g*g;
        long double R=fact*(long double)g/((long double)f[a]*f[b]*f[c]);
        long double w=pl[a]*pl[b]*pl[c];
        tv+=0.5L*w*fabsl(R-1); chi2+=w*(R-1)*(R-1);
      }}
    long double zs=0; for(int r=0;r<P;r++) zs+= fact/csz[r];
    printf("n=%2d p=%3d chi2=%.6Le exact=%.6Le n^2chi2=%.5Lf nTV=%.5Lf\n",n,P,chi2,zs/fact-1,(long double)n*n*chi2,(long double)n*tv);
    fflush(stdout);
  }
  printf("limit 2/pi^1.5=%.5f\n",2/pow(3.14159265358979,1.5));
}
