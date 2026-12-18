#include <cstdio>
#include <vector>
#include <map>
#include <cmath>
#include <algorithm>
typedef long long ll; typedef std::vector<int> Part;
std::vector<std::vector<Part>> parts; std::vector<std::map<Part,int>> idx; std::vector<std::vector<std::vector<ll>>> ch;
void gen(int n,int mx,Part&cur,std::vector<Part>&out){ if(n==0){out.push_back(cur);return;} for(int k=std::min(n,mx);k>=1;k--){cur.push_back(k);gen(n-k,k,cur,out);cur.pop_back();}}
Part conj(const Part&p){ Part q; if(p.empty())return q; for(int j=1;j<=p[0];j++){int c=0; for(int x:p) if(x>=j)c++; q.push_back(c);} return q;}
int inter(const Part&a,const Part&b){ int s=0; for(size_t i=0;i<std::min(a.size(),b.size());i++) s+=std::min(a[i],b[i]); return s;}
int main(){ int N=12; parts.resize(N+1); idx.resize(N+1);
 for(int m=0;m<=N;m++){Part c; gen(m,m,c,parts[m]); for(size_t i=0;i<parts[m].size();i++) idx[m][parts[m][i]]=i;}
 ch.resize(N+1); ch[0]={{1}};
 for(int m=1;m<=N;m++){ int pm=parts[m].size(); ch[m].assign(pm,std::vector<ll>(pm,0));
  for(int a=0;a<pm;a++){ const Part&la=parts[m][a]; int L=la.size(); std::vector<int> beta(L); for(int i=0;i<L;i++) beta[i]=la[i]+(L-1-i);
   for(int b=0;b<pm;b++){ const Part&rho=parts[m][b]; int r=rho[0]; Part rest(rho.begin()+1,rho.end()); int ri=idx[m-r][rest]; ll s=0;
     for(int i=0;i<L;i++){ int nb=beta[i]-r; if(nb<0)continue; bool ok=true; int cnt=0; for(int j=0;j<L;j++){ if(j==i)continue; if(beta[j]==nb){ok=false;break;} if(beta[j]>nb&&beta[j]<beta[i])cnt++;} if(!ok)continue;
       std::vector<int> nbeta=beta; nbeta[i]=nb; std::sort(nbeta.rbegin(),nbeta.rend()); Part mu; for(int j=0;j<L;j++){int v=nbeta[j]-(L-1-j); if(v>0)mu.push_back(v);} ll c=ch[m-r][idx[m-r][mu]][ri]; s+=(cnt&1)?-c:c;}
     ch[m][a][b]=s; }}}
 int pn=parts[N].size(); std::vector<long double> iz(pn); for(int b=0;b<pn;b++){ std::map<int,int> mm; for(int x:parts[N][b])mm[x]++; long double z=1; for(auto&kv:mm){ for(int t=0;t<kv.second;t++) z*=kv.first; for(int t=1;t<=kv.second;t++) z*=t;} iz[b]=1/z; }
 Part MU={4,3,2,2,1}; int mi=idx[N][MU];
 int pos=0,dv=0,cap=0,other=0;
 for(int a=0;a<pn;a++)for(int c=0;c<pn;c++){ long double s=0; for(int r=0;r<pn;r++) s+=(long double)ch[N][a][r]*ch[N][mi][r]*ch[N][c][r]*iz[r]; ll g=(ll)floorl(s+0.5L);
   if(g>0){pos++;continue;}
   const Part&la=parts[N][a],&nu=parts[N][c];
   // caps for the pair (la,mu): nu_1 > |la∩mu| or l(nu) > |la∩mu'|
   bool isCap = nu[0]>inter(la,MU) || (int)nu.size()>inter(la,conj(MU));
   // all Dvir: for each label X as "third", X_1 <= |Y∩Z| with conjugating two of three
   std::vector<Part> T={la,MU,nu}; bool D=false;
   for(int t=0;t<3;t++){ Part X=T[t],Y=T[(t+1)%3],Z=T[(t+2)%3];
     // variants: (X,Y,Z),(X',Y',Z),(X',Y,Z'),(X,Y',Z')
     Part Xc=conj(X),Yc=conj(Y),Zc=conj(Z);
     if(X[0]>inter(Y,Z)||Xc[0]>inter(Yc,Z)||Xc[0]>inter(Y,Zc)||X[0]>inter(Yc,Zc)) D=true; }
   if(isCap)cap++; if(D)dv++; else other++;
   if(!D && other<=3){ printf("other zero: la=");for(int x:la)printf("%d,",x);printf(" nu=");for(int x:nu)printf("%d,",x);printf("\n");}
 }
 printf("pos=%d zeros=%d dvir=%d (caps %d, remaining dvir %d) other=%d total=%d\n",pos,pn*pn-pos,dv,cap,dv-cap,other,pn*pn);
}
