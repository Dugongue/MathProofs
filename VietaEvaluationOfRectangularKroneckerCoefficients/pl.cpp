// [s_la] h_8[h_3] for la |- 24 with L<=9, l(la)<=8 ; fraction zero
#include <cstdio>
#include <vector>
#include <unordered_map>
#include <string>
#include <algorithm>
#include <map>
typedef long long ll; typedef unsigned long long ull; typedef std::vector<int> Part;
const ull P=2305843009213693951ULL;
ull mulm(ull a,ull b){return (ull)((unsigned __int128)a*b%P);} ull powm(ull a,ull e){ull r=1;while(e){if(e&1)r=mulm(r,a);a=mulm(a,a);e>>=1;}return r;}
ull inv(ull a){return powm(a,P-2);} ull tom(ll v){ return v>=0? (ull)v%P : (P-((ull)(-v))%P)%P; }
std::unordered_map<std::string,ll> memo;
ll chi(const Part&sh,const Part&rho,int pos){ if(pos==(int)rho.size()) return 1;
  std::string key; for(int x:sh)key.push_back((char)x); key.push_back((char)255); for(int i=pos;i<(int)rho.size();i++) key.push_back((char)rho[i]);
  auto it=memo.find(key); if(it!=memo.end()) return it->second; int r=rho[pos]; int L=sh.size(); std::vector<int> beta(L); for(int i=0;i<L;i++) beta[i]=sh[i]+(L-1-i); ll s=0;
  for(int i=0;i<L;i++){ int nb=beta[i]-r; if(nb<0)continue; bool ok=true; int cnt=0; for(int j=0;j<L;j++){ if(j==i)continue; if(beta[j]==nb){ok=false;break;} if(beta[j]>nb&&beta[j]<beta[i])cnt++;} if(!ok)continue;
    std::vector<int> nbeta=beta; nbeta[i]=nb; std::sort(nbeta.rbegin(),nbeta.rend()); Part mu; for(int j=0;j<L;j++){int v=nbeta[j]-(L-1-j); if(v>0)mu.push_back(v);} ll c=chi(mu,rho,pos+1); s+=(cnt&1)?-c:c; }
  memo[key]=s; return s; }
void gen(int n,int mx,Part&cur,std::vector<Part>&out){ if(n==0){out.push_back(cur);return;} for(int k=std::min(n,mx);k>=1;k--){cur.push_back(k);gen(n-k,k,cur,out);cur.pop_back();}}
ull zinv(const Part&r){ std::map<int,int> m; for(int x:r)m[x]++; ull z=1; for(auto&kv:m){ for(int t=0;t<kv.second;t++) z=mulm(z,kv.first); for(int t=1;t<=kv.second;t++) z=mulm(z,t);} return inv(z);}
int main(int argc,char**argv){ int M=8,K=3,N=24, Lmax=9, lmax=8; if(argc>1){M=atoi(argv[1]);K=atoi(argv[2]);N=M*K;Lmax=atoi(argv[3]);lmax=atoi(argv[4]);}
  std::vector<Part> PM,PK,PN; Part c; gen(M,M,c,PM); gen(K,K,c,PK); gen(N,N,c,PN);
  // class weights: map class -> coefficient
  std::map<Part,ull> W;
  for(auto&rho:PM){ ull zr=zinv(rho); int m=rho.size(); std::vector<int> idx(m,0);
    while(true){ Part cls; ull w=zr; for(int i=0;i<m;i++){ const Part&t=PK[idx[i]]; w=mulm(w,zinv(t)); for(int x:t) cls.push_back(rho[i]*x);} std::sort(cls.rbegin(),cls.rend()); W[cls]=(W[cls]+w)%P;
      int i=0; while(i<m && ++idx[i]==(int)PK.size()){idx[i]=0;i++;} if(i==m)break; } }
  int tot=0,zer=0;
  for(auto&la:PN){ int L=std::max(la[0],(int)la.size()); if(L>Lmax||(int)la.size()>lmax) continue; ull s=0; for(auto&kv:W){ s=(s+mulm(tom(chi(la,kv.first,0)),kv.second))%P;} ll a= s>P/2? -(ll)(P-s):(ll)s; tot++; if(a==0)zer++; if(a<0)printf("NEG!\n"); }
  printf("M=%d K=%d N=%d shapes(L<=%d,l<=%d)=%d zero=%d frac=%.4f\n",M,K,N,Lmax,lmax,tot,zer,(double)zer/tot);
}
