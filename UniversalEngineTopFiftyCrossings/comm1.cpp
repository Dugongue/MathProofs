// Sanity check over F_p (commutative model, k=1): can dim(Y)+1 products of
// linear forms span a space containing Y?  Variables: 2m (z_a=(x_a,y_a)).
// mode s: Y = span{x_a y_b - x_b y_a}; mode d: Y = span{x_a x_b + y_a y_b}
// over pairs ab listed.  Usage: comm1 p m mode a1 b1 a2 b2 ...
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
using namespace std;
typedef long long ll; typedef unsigned long long u64;
int p, nv, M; vector<vector<int>> mon; // mon index
int inv(int a){ for(int b=1;b<p;b++) if(a*b%p==1) return b; return 0; }
vector<vector<int>> Ye; vector<int> piv;
void reduceY(vector<int>&v){ for(size_t r=0;r<Ye.size();r++){ int c=v[piv[r]]; if(c){ for(int t=0;t<M;t++) v[t]=((v[t]-c*Ye[r][t])%p+p)%p; } } }
int rankOf(vector<vector<int>> rows){ int r=0; for(int c=0;c<M && r<(int)rows.size();c++){ int s=-1; for(int i=r;i<(int)rows.size();i++) if(rows[i][c]){s=i;break;} if(s<0) continue; swap(rows[r],rows[s]); int iv=inv(rows[r][c]); for(int t=0;t<M;t++) rows[r][t]=rows[r][t]*iv%p; for(int i=0;i<(int)rows.size();i++) if(i!=r && rows[i][c]){ int f=rows[i][c]; for(int t=0;t<M;t++) rows[i][t]=((rows[i][t]-f*rows[r][t])%p+p)%p; } r++; } return r; }
int main(int argc,char**argv){
  p=atoi(argv[1]); int m=atoi(argv[2]); char mode=argv[3][0]; nv=2*m;
  mon.assign(nv,vector<int>(nv)); M=0; for(int i=0;i<nv;i++) for(int j=i;j<nv;j++){ mon[i][j]=mon[j][i]=M++; }
  vector<vector<int>> gens;
  for(int i=4;i+1<argc;i+=2){ int a=atoi(argv[i]),b=atoi(argv[i+1]); vector<int> v(M,0);
    if(mode=='s'){ v[mon[2*a][2*b+1]]=1; v[mon[2*b][2*a+1]]=p-1; } else if(mode>='0' && mode<='9'){ v[mon[2*a][2*b+1]]=1; v[mon[2*b][2*a+1]]=(mode-'0')%p; } else { v[mon[2*a][2*b]]=1; v[mon[2*a+1][2*b+1]]=1; }
    gens.push_back(v); }
  // reduced echelon of Y
  { vector<vector<int>> rows=gens; int r=0; for(int c=0;c<M && r<(int)rows.size();c++){ int s=-1; for(int i=r;i<(int)rows.size();i++) if(rows[i][c]){s=i;break;} if(s<0) continue; swap(rows[r],rows[s]); int iv=inv(rows[r][c]); for(int t=0;t<M;t++) rows[r][t]=rows[r][t]*iv%p; for(int i=0;i<(int)rows.size();i++) if(i!=r && rows[i][c]){ int f=rows[i][c]; for(int t=0;t<M;t++) rows[i][t]=((rows[i][t]-f*rows[r][t])%p+p)%p; } piv.push_back(c); r++; } rows.resize(r); Ye=rows; }
  int dY=Ye.size();
  // linear forms up to scalar: first nonzero coefficient 1
  vector<vector<int>> L; int tot=1; for(int i=0;i<nv;i++) tot*=p;
  for(int code=1;code<tot;code++){ vector<int> c(nv); int x=code; for(int i=0;i<nv;i++){ c[i]=x%p; x/=p; } int f=0; while(!c[f]) f++; if(c[f]!=1) continue; L.push_back(c); }
  int nl=L.size(); printf("p=%d vars=%d dimY=%d lines=%d\n",p,nv,dY,nl);
  struct E{ u64 key; int i,j; }; vector<E> es; es.reserve((size_t)nl*(nl+1)/2);
  long long inY=0;
  for(int i=0;i<nl;i++) for(int j=i;j<nl;j++){
    vector<int> v(M,0); for(int a=0;a<nv;a++) if(L[i][a]) for(int b=0;b<nv;b++) if(L[j][b]){ int t=mon[a][b]; v[t]=(v[t]+L[i][a]*L[j][b])%p; }
    reduceY(v); int f=-1; for(int t=0;t<M;t++) if(v[t]){f=t;break;}
    if(f<0){ inY++; continue; }
    int iv=inv(v[f]); u64 key=0; for(int t=M-1;t>=0;t--) key=key*p+(v[t]*iv%p);
    es.push_back({key,i,j});
  }
  printf("products=%zu products inside Y=%lld\n",es.size(),inY);
  sort(es.begin(),es.end(),[](const E&a,const E&b){return a.key<b.key;});
  int found=0;
  for(size_t s=0;s<es.size();){ size_t e=s; while(e<es.size() && es[e].key==es[s].key) e++;
    if((int)(e-s)>=dY+1){ vector<vector<int>> rows; for(size_t t=s;t<e;t++){ vector<int> v(M,0); int i=es[t].i,j=es[t].j; for(int a=0;a<nv;a++) if(L[i][a]) for(int b=0;b<nv;b++) if(L[j][b]){ int q=mon[a][b]; v[q]=(v[q]+L[i][a]*L[j][b])%p; } rows.push_back(v);} if(rankOf(rows)==dY+1){ found++; if(found==1){ printf("FOUND: %zu products in Y+<P>\n",e-s); } } }
    s=e; }
  printf(found? "k=1 achievable (%d lines)\n" : "k=1 impossible over F_%d\n", found?found:p);
}
