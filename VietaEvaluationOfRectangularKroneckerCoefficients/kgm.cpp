// g(la,mu,nu) for specific partitions via MN with memo; mod P=2^61-1 (g < P assumed; also prints as signed check with second prime)
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <unordered_map>
#include <string>
#include <algorithm>
#include <map>
typedef long long ll; typedef unsigned long long ull;
typedef std::vector<int> Part;
const ull P=2305843009213693951ULL;
ull mulm(ull a,ull b){return (ull)((unsigned __int128)a*b%P);}
ull powm(ull a,ull e){ull r=1;while(e){if(e&1)r=mulm(r,a);a=mulm(a,a);e>>=1;}return r;}
std::vector<Part> classes;
void gen(int n,int mx,Part&cur){ if(n==0){classes.push_back(cur);return;} for(int k=std::min(n,mx);k>=1;k--){cur.push_back(k);gen(n-k,k,cur);cur.pop_back();}}
std::unordered_map<std::string,ull> memo;
// chi^shape(parts from position pos of rho), rho sorted increasing removal? remove largest-first
ull chi(const Part&sh,const Part&rho,int pos){
  if(pos==(int)rho.size()) return 1; // shape must be empty
  std::string key; key.reserve(64); for(int x:sh){key.push_back((char)x);} key.push_back((char)255); for(int i=pos;i<(int)rho.size();i++) key.push_back((char)rho[i]);
  auto it=memo.find(key); if(it!=memo.end()) return it->second;
  int r=rho[pos]; int L=sh.size(); std::vector<int> beta(L); for(int i=0;i<L;i++) beta[i]=sh[i]+(L-1-i);
  ull s=0;
  for(int i=0;i<L;i++){ int nb=beta[i]-r; if(nb<0) continue; bool ok=true; int cnt=0; for(int j=0;j<L;j++){ if(j==i)continue; if(beta[j]==nb){ok=false;break;} if(beta[j]>nb&&beta[j]<beta[i])cnt++;} if(!ok)continue;
    std::vector<int> nbeta=beta; nbeta[i]=nb; std::sort(nbeta.rbegin(),nbeta.rend()); Part mu; for(int j=0;j<L;j++){int v=nbeta[j]-(L-1-j); if(v>0)mu.push_back(v);} 
    ull c=chi(mu,rho,pos+1); s= (cnt&1)? (s+P-c)%P : (s+c)%P; }
  memo[key]=s; return s; }
ull tom(ll v){ return v>=0? (ull)v%P : (P-((ull)(-v))%P)%P; }
Part parse(const char*s){ Part p; int v=0; bool in=false; for(;;s++){ if(*s>='0'&&*s<='9'){v=v*10+(*s-'0');in=true;} else { if(in){p.push_back(v);v=0;in=false;} if(!*s)break; } } return p; }
int main(int argc,char**argv){
  Part la=parse(argv[1]),mu=parse(argv[2]),nu=parse(argv[3]); int n=0; for(int x:la)n+=x;
  Part c; gen(n,n,c);
  ull s=0;
  for(auto&rho:classes){ ull a=chi(la,rho,0); if(!a)continue; ull b=chi(mu,rho,0); if(!b)continue; ull d=chi(nu,rho,0); if(!d)continue;
    std::map<int,int> m; for(int x:rho)m[x]++; ull z=1; for(auto&kv:m){ for(int t=0;t<kv.second;t++) z=mulm(z,kv.first); for(int t=1;t<=kv.second;t++) z=mulm(z,t);} 
    s=(s+mulm(mulm(mulm(a,b),d),powm(z,P-2)))%P; }
  ll g = s> P/2 ? -(ll)(P-s) : (ll)s;
  printf("g=%lld n=%d memo=%zu\n",g,n,memo.size());
}
