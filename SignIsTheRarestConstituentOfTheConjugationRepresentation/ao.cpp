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

typedef map<P,long double> PS; // power-sum poly, keys sorted desc
P mergep(const P&a,const P&b){P c=a; c.insert(c.end(),b.begin(),b.end()); sort(c.rbegin(),c.rend()); return c;}
PS mul(const PS&A,const PS&B){PS C; for(auto&x:A)for(auto&y:B) C[mergep(x.first,y.first)]+=x.second*y.second; return C;}
int phi(int d){int r=d; for(int p=2;p*p<=d;p++) if(d%p==0){while(d%p==0)d/=p; r-=r/p;} if(d>1) r-=r/d; return r;}
// p_r[B_j] = (1/j) sum_{d|j} phi(d) p_{rd}^{j/d}
PS prB(int r,int j){PS S; for(int d=1;d<=j;d++) if(j%d==0){P k(j/d,r*d); S[k]+=(long double)phi(d)/j;} return S;}
long double zf(const P& mu){ map<int,int> m; for(int x:mu) m[x]++; long double z=1; for(auto&p:m){ for(int i=0;i<p.second;i++) z*=p.first; for(int i=2;i<=p.second;i++) z*=i;} return z;}
map<pair<int,int>,PS> hmB;
PS hm_Bj(int m,int j){ auto key=make_pair(m,j); if(hmB.count(key)) return hmB[key]; PS tot; for(auto&rho:parts(m)){ PS t; t[P()]=1.0L/zf(rho); for(int r:rho) t=mul(t,prB(r,j)); for(auto&x:t) tot[x.first]+=x.second;} if(m==0) tot[P()]=1; return hmB[key]=tot;}
bool oddp(const P&m){for(int x:m) if(x%2==0) return false; return true;}
bool dop(const P&m){ if(!oddp(m)) return false; for(size_t i=1;i<m.size();i++) if(m[i]==m[i-1]) return false; return true;}
int main(int argc,char**argv){ int NMAX=atoi(argv[1]);
 for(int n=2;n<=NMAX;n++){ auto Pn=parts(n); size_t N=Pn.size(); map<P,int> idx; for(size_t i=0;i<N;i++) idx[Pn[i]]=i;
  vector<vector<ll>> X(N,vector<ll>(N)); for(size_t b=0;b<N;b++){ curmu=Pn[b]; memo.clear(); for(size_t a=0;a<N;a++) X[a][b]=chi_rec(Pn[a],0);} 
  vector<ll> R(N,0),AO(N,0),AD(N,0); ll q=0;
  for(auto&mu:Pn){ map<int,int> m; for(int x:mu) m[x]++; PS ch; ch[P()]=1; for(auto&pr:m) ch=mul(ch,hm_Bj(pr.second,pr.first));
    bool o=oddp(mu),d=dop(mu); if(d) q++;
    for(size_t a=0;a<N;a++){ long double s=0; for(auto&x:ch) s+=x.second*X[a][idx[x.first]]; ll v=llround(s); R[a]+=v; if(o) AO[a]+=v; if(d) AD[a]+=v; }}
  ll mO=LLONG_MAX,mD=LLONG_MAX; size_t aO=0; int eq=0;
  for(size_t a=0;a<N;a++){ if(AO[a]<mO){mO=AO[a];aO=a;} mD=min(mD,AD[a]); }
  for(size_t a=0;a<N;a++) if(AO[a]==mO) eq++;
  printf("n=%d q=%lld minAO=%lld (#attain %d) at ",n,q,mO,eq); for(int x:Pn[aO])printf("%d.",x); printf(" minAD=%lld\n",mD); fflush(stdout);} }
