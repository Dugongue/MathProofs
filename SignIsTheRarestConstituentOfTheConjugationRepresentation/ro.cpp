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

bool oddp(const P&m){for(int x:m) if(x%2==0) return false; return true;}
bool dop(const P&m){ if(!oddp(m)) return false; for(size_t i=1;i<m.size();i++) if(m[i]==m[i-1]) return false; return true;}
int main(int argc,char**argv){ int NMAX=atoi(argv[1]);
 for(int n=2;n<=NMAX;n++){ auto Pn=parts(n); size_t N=Pn.size(); vector<ll> R(N,0),RO(N,0),RD(N,0); ll q=0;
  for(auto&mu:Pn){ bool o=oddp(mu), d=dop(mu); if(d) q++; curmu=mu; memo.clear(); for(size_t i=0;i<N;i++){ ll c=chi_rec(Pn[i],0); R[i]+=c; if(o) RO[i]+=c; if(d) RD[i]+=c;}}
  ll mR=LLONG_MAX,mO=LLONG_MAX,mD=LLONG_MAX; size_t aO=0,aD=0; int cntO=0;
  for(size_t i=0;i<N;i++){ mR=min(mR,R[i]); if(RO[i]<mO){mO=RO[i];aO=i;} if(RD[i]<mD){mD=RD[i];aD=i;} if(RO[i]==q) cntO++; }
  printf("n=%d q=%lld minR=%lld minRO=%lld (#RO==q: %d) minRD=%lld at ",n,q,mR,mO,cntO,mD); for(int x:Pn[aD])printf("%d.",x);
  printf(" RO-min at "); for(int x:Pn[aO]) printf("%d.",x); printf("\n"); fflush(stdout);} }
