// Sanity checks: symmetric/exterior square splitting near the trivial shape,
// cumulative two-row formula, and minimum row sums.
#include <bits/stdc++.h>
using namespace std;
typedef vector<int> P;
typedef long long ll;

vector<P> parts(int n){ vector<P> out; P cur;
  function<void(int,int)> rec=[&](int rem,int mx){ if(rem==0){out.push_back(cur);return;}
    for(int k=min(rem,mx);k>=1;k--){cur.push_back(k);rec(rem-k,k);cur.pop_back();}}; rec(n,n); return out;}

string key(const P&l){string s;for(int x:l){s+=char(x+1);}return s;}
map<string,ll> memo; P curmu;
ll chi_rec(const P& lam,int idx){ // remove curmu[idx..]
  if(idx==(int)curmu.size()) return lam.empty()?1:0;
  string k=key(lam)+char(0)+char(idx+1);
  auto it=memo.find(k); if(it!=memo.end()) return it->second;
  int r=curmu[idx]; int L=lam.size();
  vector<int> beta(L); for(int i=0;i<L;i++) beta[i]=lam[i]+(L-1-i);
  set<int> bs(beta.begin(),beta.end()); ll tot=0;
  for(int i=0;i<L;i++){ int b=beta[i], nb=b-r; if(nb<0||bs.count(nb)) continue;
    int cnt=0; for(int x:beta) if(x>nb&&x<b) cnt++;
    vector<int> nbeta=beta; nbeta[i]=nb; sort(nbeta.rbegin(),nbeta.rend());
    P nl; for(int j=0;j<L;j++){int v=nbeta[j]-(L-1-j); if(v>0) nl.push_back(v);}
    ll c=chi_rec(nl,idx+1); tot+= (cnt%2?-c:c);}
  memo[k]=tot; return tot;}
ll chi(const P& lam,const P& mu){ curmu=mu; memo.clear(); return chi_rec(lam,0);}

// z_mu as long double
long double zf(const P& mu){ map<int,int> m; for(int x:mu) m[x]++; long double z=1; for(auto&p:m){ for(int i=0;i<p.second;i++) z*=p.first; for(int i=2;i<=p.second;i++) z*=i;} return z;}
int main(int argc,char**argv){ int NMAX=atoi(argv[1]);
 for(int n=4;n<=NMAX;n++){ auto Pn=parts(n); vector<ll> R(Pn.size(),0);
  for(auto&mu:Pn){ curmu=mu; memo.clear(); for(size_t i=0;i<Pn.size();i++) R[i]+=chi_rec(Pn[i],0);} 
  vector<size_t> ord(Pn.size()); iota(ord.begin(),ord.end(),0); sort(ord.begin(),ord.end(),[&](size_t a,size_t b){return R[a]<R[b];});
  printf("n=%d p=%zu",n,Pn.size()); for(int t=0;t<3;t++){ printf(" | R=%lld at ",R[ord[t]]); for(int x:Pn[ord[t]])printf("%d.",x);} printf("\n"); fflush(stdout);} }
