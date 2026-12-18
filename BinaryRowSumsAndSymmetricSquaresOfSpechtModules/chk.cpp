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
P sq(const P& mu){ P r; for(int x:mu){ if(x%2) r.push_back(x); else {r.push_back(x/2); r.push_back(x/2);} } sort(r.rbegin(),r.rend()); return r;}
P uni(P a,const P& b){ for(int x:b) a.push_back(x); sort(a.rbegin(),a.rend()); return a;}

int main(int argc,char**argv){
  int NMAX=atoi(argv[1]);
  // character tables by size
  vector<vector<P>> PS(NMAX+1); for(int n=0;n<=NMAX;n++) PS[n]= n? parts(n): vector<P>{P{}};
  map<pair<string,string>,ll> CH;
  auto ch=[&](const P&l,const P&m)->ll{ auto k=make_pair(key(l),key(m)); auto it=CH.find(k); if(it!=CH.end())return it->second; ll v=chi(l,m); CH[k]=v; return v;};
  int bad=0, checked=0;
  for(int n=2;n<=NMAX;n++){
    auto&Pn=PS[n];
    for(auto&lam:Pn){
      // g^+-(lam, mu) for all mu
      map<string,pair<ll,ll>> G;
      for(auto&mu:Pn){ long double g=0,t=0;
        for(auto&rho:Pn){ long double z=zf(rho); ll a=ch(lam,rho); g+= (long double)a*a*ch(mu,rho)/z; t+=(long double)ch(lam,sq(rho))*ch(mu,rho)/z; }
        ll gp=llroundl((g+t)/2), gm=llroundl((g-t)/2); G[key(mu)]={gp,gm}; }
      // cumulative two-row check: for k<=n/2: sum_{j<=k} g^pm(lam,(n-j,j)) vs sum binom
      for(int k=0;k<=n/2;k++){
        ll sp=0,sm=0; for(int j=0;j<=k;j++){ P mu={n-j}; if(j) mu.push_back(j); sp+=G[key(mu)].first; sm+=G[key(mu)].second; }
        ll rp=0,rm=0;
        for(auto&ka:PS[n-k]) for(auto&th:PS[k]){ long double c=0;
          for(auto&a:PS[n-k]) for(auto&b:PS[k]) c+=(long double)ch(lam,uni(a,b))*ch(ka,a)*ch(th,b)/(zf(a)*zf(b));
          ll ci=llroundl(c); rp+=ci*(ci+1)/2; rm+=ci*(ci-1)/2; }
        checked++; if(sp!=rp||sm!=rm){bad++; printf("CUM FAIL n=%d k=%d lam=",n,k); for(int x:lam)printf("%d,",x); printf(" %lld/%lld vs %lld/%lld\n",sp,sm,rp,rm);} }
      // closed forms (n>=6)
      if(n>=6){
        int L=lam.size(); auto len=[&](int i){return i<L?lam[i]:0;};
        int c=0; for(int i=0;i<L;i++) if(len(i)>len(i+1)) c++;
        int H=0,V=0; for(int i=0;i<L;i++){ if(len(i)-2>=len(i+1)) H++; if(len(i)>len(i+1) && i+1<L && len(i+1)==len(i)) {} }
        // vertical domino: rows i,i+1 equal length, and len(i+2)<len(i+1)
        for(int i=0;i+1<L;i++) if(len(i)==len(i+1) && len(i+2)<len(i+1) && (i==0||len(i-1)>len(i))) V++;
        // fix: vertical domino removal needs boxes (i,len), (i+1,len) removable: len(i)==len(i+1), len(i+2)<len(i+1), and row i-1 irrelevant
        V=0; for(int i=0;i+1<L;i++) if(len(i)==len(i+1) && len(i+2)<len(i+1)) V++;
        ll D=(ll)c*(c-1)/2, T3=(ll)c*(c-1)*(c-2)/6;
        // 3-box types via enumeration of kappa
        ll Nc=0,Nd=0,Ne=0,Nf=0,Na=0,Nb=0;
        for(auto&ka:PS[n-3]){ bool ok=(int)ka.size()<=L; for(int i=0;ok&&i<(int)ka.size();i++) if(ka[i]>lam[i]) ok=false; if(!ok) continue;
          vector<pair<int,int>> bx; for(int i=0;i<L;i++) for(int j=(i<(int)ka.size()?ka[i]:0);j<lam[i];j++) bx.push_back({i,j});
          // components
          int adj=0; bool rowc=false,colc=false; for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){ int di=abs(bx[a].first-bx[b].first), dj=abs(bx[a].second-bx[b].second); if(di+dj==1){adj++;} }
          set<int> rows,cols; for(auto&p:bx){rows.insert(p.first);cols.insert(p.second);}
          if(adj==0) Nf++;
          else if(adj==2){ if(rows.size()==1) Na++; else if(cols.size()==1) Nb++; else Nc++; }
          else if(adj==1){ // domino + box
            int a0=-1,b0=-1; for(int a=0;a<3;a++)for(int b=a+1;b<3;b++){int di=abs(bx[a].first-bx[b].first), dj=abs(bx[a].second-bx[b].second); if(di+dj==1){a0=a;b0=b;}}
            if(bx[a0].first==bx[b0].first) Nd++; else Ne++; }
          else { printf("adj=%d?\n",adj); }
        }
        auto g=[&](P mu){return G[key(mu)];};
        vector<pair<string,pair<ll,ll>>> tests={
          {"n-1,1", { (ll)c-1, 0}}, {"n-2,2",{H+V+2*D-c,0}}, {"n-2,1,1",{(ll)(c-1)*(c-2)/2, D}},
          {"n-3,3",{Na+Nb+Nc+2*Nd+2*Ne+5*T3-H-V-2*D,T3}}, {"n-3,2,1",{Nc+2*Nd+2*Ne+7*T3-H-V-2*D+1-(ll)(c-1)*(c-2)/2,Nd+Ne+5*T3-D}}, {"n-3,1,1,1",{2*T3-(ll)(c-1)*(c-2)/2,Nc+Nd+Ne+4*T3-D}} };
        vector<P> mus={{n-1,1},{n-2,2},{n-2,1,1},{n-3,3},{n-3,2,1},{n-3,1,1,1}};
        for(int i=0;i<6;i++){ auto v=g(mus[i]); checked++;
          bool okp = tests[i].second.first<0 || v.first==tests[i].second.first; bool okm = v.second==tests[i].second.second;
          if(!okp||!okm){bad++; printf("CF FAIL n=%d mu=%s lam=",n,tests[i].first.c_str()); for(int x:lam)printf("%d,",x); printf(" got %lld/%lld want %lld/%lld\n",v.first,v.second,tests[i].second.first,tests[i].second.second);} }
        if(n==NMAX && Nf==0 && L>2) {}
      }
    }
    printf("n=%d done checked=%d bad=%d\n",n,checked,bad); fflush(stdout);
  }
  // row sums min
  for(int n=1;n<=NMAX;n++){ ll mn=LLONG_MAX; P arg; for(auto&lam:PS[n]){ ll R=0; for(auto&mu:PS[n]) R+=ch(lam,mu); if(R<mn){mn=R;arg=lam;} }
    ll sc=0; for(auto&lam:PS[n]){ P t(lam[0],0); for(int x:lam) for(int j=0;j<x;j++) t[j]++; if(t==lam) sc++; }
    printf("n=%d minR=%lld at ",n,mn); for(int x:arg)printf("%d,",x); printf(" selfconj=%lld\n",sc);}
}
