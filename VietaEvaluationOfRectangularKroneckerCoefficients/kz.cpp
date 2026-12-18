// Kronecker zeros with small side product. g = sum_rho chi chi chi / z_rho mod P (P~2^61), exact since g < P.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <algorithm>
typedef long long ll; typedef unsigned long long ull; typedef __int128 i128;
typedef std::vector<int> Part;
const ull P=2305843009213693951ULL; // 2^61-1
ull mulm(ull a,ull b){return (ull)((unsigned __int128)a*b%P);}
ull powm(ull a,ull e){ull r=1;while(e){if(e&1)r=mulm(r,a);a=mulm(a,a);e>>=1;}return r;}
std::vector<std::vector<Part>> parts; std::vector<std::map<Part,int>> idx;
void gen(int n,int mx,Part&cur,std::vector<Part>&out){ if(n==0){out.push_back(cur);return;} for(int k=std::min(n,mx);k>=1;k--){cur.push_back(k);gen(n-k,k,cur,out);cur.pop_back();}}
// chi tables: ch[m][a][b] as ll (exact; fits for m<=26)
std::vector<std::vector<std::vector<ll>>> ch;
// remove rim hooks of size r from lambda: use beta-numbers
int main(int argc,char**argv){ int N=atoi(argv[1]); double thr=atof(argv[2]);
 parts.resize(N+1); idx.resize(N+1);
 for(int m=0;m<=N;m++){Part c; gen(m,m,c,parts[m]); for(size_t i=0;i<parts[m].size();i++) idx[m][parts[m][i]]=i;}
 ch.resize(N+1); ch[0]={{1}};
 for(int m=1;m<=N;m++){ int pm=parts[m].size(); ch[m].assign(pm,std::vector<ll>(pm,0));
  for(int a=0;a<pm;a++){ const Part&la=parts[m][a]; int L=la.size();
   // beta numbers b_i = la_i + (L-1-i)
   std::vector<int> beta(L); for(int i=0;i<L;i++) beta[i]=la[i]+(L-1-i);
   for(int b=0;b<pm;b++){ const Part&rho=parts[m][b]; int r=rho[0]; Part rest(rho.begin()+1,rho.end()); int restIdx=idx[m-r][rest];
     ll s=0;
     for(int i=0;i<L;i++){ int nb=beta[i]-r; if(nb<0) continue; bool ok=true; int cnt=0; for(int j=0;j<L;j++){ if(j==i)continue; if(beta[j]==nb){ok=false;break;} if(beta[j]>nb && beta[j]<beta[i]) cnt++;} if(!ok)continue;
       std::vector<int> nbeta=beta; nbeta[i]=nb; std::sort(nbeta.rbegin(),nbeta.rend());
       Part mu; for(int j=0;j<L;j++){int v=nbeta[j]-(L-1-j); if(v>0) mu.push_back(v);} 
       ll c=ch[m-r][idx[m-r][mu]][restIdx]; s+= (cnt%2?-c:c);}
     ch[m][a][b]=s; }}
 }
 int n=N, pn=parts[n].size();
 // 1/z mod P
 std::vector<ull> iz(pn); for(int b=0;b<pn;b++){ const Part&r=parts[n][b]; std::map<int,int> mult; for(int x:r)mult[x]++; ull z=1; for(auto&kv:mult){ for(int t=0;t<kv.second;t++) z=mulm(z,kv.first); for(int t=1;t<=kv.second;t++) z=mulm(z,t);} iz[b]=powm(z,P-2);}
 std::vector<std::vector<ull>> cm(pn,std::vector<ull>(pn)); for(int a=0;a<pn;a++)for(int b=0;b<pn;b++){ll v=ch[n][a][b]; cm[a][b]= v>=0? (ull)v%P : (P-((ull)(-v)%P))%P;}
 std::vector<int> Ls(pn); for(int a=0;a<pn;a++){ Ls[a]=std::max(parts[n][a][0],(int)parts[n][a].size()); }
 double best=1e9; long zeros=0,tested=0;
 for(int a=0;a<pn;a++)for(int b=a;b<pn;b++){ double pr=(double)Ls[a]*Ls[b]; if(pr*Ls[b] > thr*n*n) continue;
   for(int c=b;c<pn;c++){ double p3=pr*Ls[c]; if(p3>thr*n*n) continue; tested++;
     ull s=0; for(int r=0;r<pn;r++){ s=(s+mulm(mulm(mulm(cm[a][r],cm[b][r]),cm[c][r]),iz[r]))%P; }
     if(s==0){ zeros++; double rat=p3/((double)n*n); if(rat<best)best=rat;
       printf("ZERO ratio=%.4f ",rat); for(int t:{a,b,c}){printf("(");for(int x:parts[n][t])printf("%d,",x);printf(") ");} printf("\n"); }
   }}
 printf("n=%d tested=%ld zeros=%ld minratio=%.4f\n",n,tested,zeros,best);
}
