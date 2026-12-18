// Single Kronecker coefficients g(l,l,l) for l=(6,3) and (12,6), via Murnaghan-Nakayama.
#include <bits/stdc++.h>
using namespace std;
typedef __int128 i128; typedef long long ll;
vector<vector<int>> parts;
void gen(int n,int mx,vector<int>&cur){ if(n==0){parts.push_back(cur);return;} for(int k=min(n,mx);k>=1;k--){cur.push_back(k);gen(n-k,k,cur);cur.pop_back();}}
map<pair<vector<int>,int>,ll> memo; vector<int> rho_g;
ll chi(vector<int> lam,int idx){
  if(idx==(int)rho_g.size()) return lam.empty()?1:0;
  auto key=make_pair(lam,idx); auto it=memo.find(key); if(it!=memo.end()) return it->second;
  int k=rho_g[idx]; int L=lam.size(); vector<int> b(L); for(int i=0;i<L;i++) b[i]=lam[i]+(L-1-i);
  set<int> B(b.begin(),b.end()); ll res=0;
  for(int i=0;i<L;i++){ int x=b[i]; if(x-k<0||B.count(x-k)) continue; int sgn=0; for(int y:b) if(y<x&&y>x-k) sgn++;
    vector<int> nb=b; nb[i]=x-k; sort(nb.rbegin(),nb.rend()); vector<int> nl; for(int j=0;j<L;j++){int v=nb[j]-(L-1-j); if(v>0) nl.push_back(v);}
    res+=((sgn&1)?-1:1)*chi(nl,idx+1);}
  memo[key]=res; return res;}
i128 g3(vector<int> a,vector<int> b,vector<int> c,int n){
  parts.clear(); vector<int> cur; gen(n,n,cur); ll fact=1; for(int i=2;i<=n;i++) fact*=i; i128 s=0;
  for(auto&r:parts){ rho_g=r; memo.clear(); map<int,int> m; for(int v:r) m[v]++; ll z=1; for(auto&p:m){for(int t=0;t<p.second;t++) z*=p.first; for(int t=2;t<=p.second;t++) z*=t;}
    s+=(i128)(fact/z)*chi(a,0)*chi(b,0)*chi(c,0);}
  return s/fact;}
int main(){ printf("g((6,3)^3)=%lld\n",(ll)g3({6,3},{6,3},{6,3},9)); printf("g((12,6)^3)=%lld\n",(ll)g3({12,6},{12,6},{12,6},18)); }
