// For given la, nu: print all mu with <= K rows (or with <= K columns if K<0) having g != 0, plus count of zeros.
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
void gen(int n,int mx,Part&cur,std::vector<Part>&out,int maxlen){ if(n==0){out.push_back(cur);return;} if((int)cur.size()>=maxlen) return; for(int k=std::min(n,mx);k>=1;k--){cur.push_back(k);gen(n-k,k,cur,out,maxlen);cur.pop_back();}}
std::unordered_map<std::string,ull> memo;
ull chi(const Part&sh,const Part&rho,int pos){
  if(pos==(int)rho.size()) return 1;
  std::string key; for(int x:sh){key.push_back((char)x);} key.push_back((char)255); for(int i=pos;i<(int)rho.size();i++) key.push_back((char)rho[i]);
  auto it=memo.find(key); if(it!=memo.end()) return it->second;
  int r=rho[pos]; int L=sh.size(); std::vector<int> beta(L); for(int i=0;i<L;i++) beta[i]=sh[i]+(L-1-i);
  ull s=0;
  for(int i=0;i<L;i++){ int nb=beta[i]-r; if(nb<0) continue; bool ok=true; int cnt=0; for(int j=0;j<L;j++){ if(j==i)continue; if(beta[j]==nb){ok=false;break;} if(beta[j]>nb&&beta[j]<beta[i])cnt++;} if(!ok)continue;
    std::vector<int> nbeta=beta; nbeta[i]=nb; std::sort(nbeta.rbegin(),nbeta.rend()); Part mu; for(int j=0;j<L;j++){int v=nbeta[j]-(L-1-j); if(v>0)mu.push_back(v);}
    ull c=chi(mu,rho,pos+1); s= (cnt&1)? (s+P-c)%P : (s+c)%P; }
  if(memo.size()<20000000) memo[key]=s; return s; }
Part parse(const char*s){ Part p; int v=0; bool in=false; for(;;s++){ if(*s>='0'&&*s<='9'){v=v*10+(*s-'0');in=true;} else { if(in){p.push_back(v);v=0;in=false;} if(!*s)break; } } return p; }
Part conj(const Part&p){ Part c; if(p.empty())return c; for(int j=1;j<=p[0];j++){int cnt=0; for(int x:p) if(x>=j)cnt++; c.push_back(cnt);} return c; }
int main(int argc,char**argv){
  Part la=parse(argv[1]),nu=parse(argv[2]); int K=atoi(argv[3]); int n=0; for(int x:la)n+=x;
  Part c; gen(n,n,c,classes,1<<30);
  std::vector<ull> w; std::vector<int> idx;
  for(size_t i=0;i<classes.size();i++){ auto&rho=classes[i]; ull a=chi(la,rho,0); if(!a)continue; ull b=chi(nu,rho,0); if(!b)continue;
    std::map<int,int> m; for(int x:rho)m[x]++; ull z=1; for(auto&kv:m){ for(int t=0;t<kv.second;t++) z=mulm(z,kv.first); for(int t=1;t<=kv.second;t++) z=mulm(z,t);} 
    w.push_back(mulm(mulm(a,b),powm(z,P-2))); idx.push_back(i);} 
  std::vector<Part> mus; Part cur; gen(n,n,cur,mus,abs(K));
  int zeros=0;
  for(auto mu:mus){ Part m2 = K<0? conj(mu):mu; ull s=0; for(size_t j=0;j<w.size();j++){ ull d=chi(m2,classes[idx[j]],0); if(d) s=(s+mulm(w[j],d))%P; }
    ll g = s> P/2 ? -(ll)(P-s) : (ll)s; if(g){ printf("("); for(size_t i=0;i<m2.size();i++)printf("%d%s",m2[i],i+1<m2.size()?",":""); printf(") %lld\n",g);} else zeros++; }
  printf("n=%d shapes=%zu zeros=%d\n",n,mus.size(),zeros);
}
