// Enumeration-only random search over A = (Z_p)^m with random invertible linear maps L,M,P,R.
// Find symmetric T (T=-T) in A\{0} with
//  (P) for all x != 0: T meets {x, Lx, Mx};
//  (N) no nonzero (x,y,z) with x + Py + Rz = 0 and every nonzero coordinate in T.
// Usage: glp p m trials seed
#include <bits/stdc++.h>
using namespace std;
int p,m,q; mt19937_64 rng;
typedef vector<vector<int>> Mat;
vector<int> dig(int x){ vector<int> d(m); for(int i=0;i<m;i++){ d[i]=x%p; x/=p;} return d; }
int und(const vector<int>&d){ int x=0; for(int i=m-1;i>=0;i--) x=x*p+d[i]; return x; }
int app(const Mat&A,int x){ auto d=dig(x); vector<int> r(m,0); for(int i=0;i<m;i++){ long s=0; for(int j=0;j<m;j++) s+=A[i][j]*d[j]; r[i]=s%p; } return und(r); }
int addv(int x,int y){ auto a=dig(x),b=dig(y); for(int i=0;i<m;i++) a[i]=(a[i]+b[i])%p; return und(a); }
int negv(int x){ auto a=dig(x); for(int i=0;i<m;i++) a[i]=(p-a[i])%p; return und(a); }
int pw(long b,int e){ long r=1; b%=p; while(e){ if(e&1) r=r*b%p; b=b*b%p; e>>=1;} return r; }
bool inv(Mat A){ int r=0; for(int c=0;c<m;c++){ int piv=-1; for(int i=r;i<m;i++) if(A[i][c]){piv=i;break;} if(piv<0) return false; swap(A[r],A[piv]); int iv=pw(A[r][c],p-2); for(int i=0;i<m;i++) if(i!=r&&A[i][c]){ int f=(long)A[i][c]*iv%p; for(int j=0;j<m;j++) A[i][j]=((A[i][j]-(long)f*A[r][j])%p+p)%p; } r++; } return true; }
Mat rnd(){ while(true){ Mat A(m,vector<int>(m)); for(auto&r:A) for(auto&x:r) x=rng()%p; if(inv(A)) return A; } }
vector<int> rep; vector<vector<int>> posC,negC; vector<int> val; long nodes;
bool prop(vector<int>&tr){ bool ch=true; while(ch){ch=false;
  for(auto&c:posC){int cnt=0,l=-1;bool s=false;for(int v:c){if(val[v]==1){s=true;break;}if(val[v]<0){cnt++;l=v;}} if(s)continue; if(!cnt)return false; if(cnt==1){val[l]=1;tr.push_back(l);ch=true;}}
  for(auto&c:negC){int cnt=0,l=-1;bool s=false;for(int v:c){if(val[v]==0){s=true;break;}if(val[v]<0){cnt++;l=v;}} if(s)continue; if(!cnt)return false; if(cnt==1){val[l]=0;tr.push_back(l);ch=true;}}
 } return true; }
vector<int> vars;
bool dpll(){ if(++nodes>200000) return false; vector<int> tr; if(!prop(tr)){for(int v:tr)val[v]=-1;return false;}
  int pk=-1; for(int v:vars) if(val[v]<0){pk=v;break;} if(pk<0) return true;
  for(int b=1;b>=0;b--){ val[pk]=b; if(dpll()) return true; val[pk]=-1; }
  for(int v:tr) val[v]=-1; return false; }
int main(int argc,char**argv){ p=atoi(argv[1]); m=atoi(argv[2]); long trials=atol(argv[3]); rng.seed(atol(argv[4]));
  q=1; for(int i=0;i<m;i++) q*=p;
  rep.assign(q,0); for(int x=1;x<q;x++) rep[x]=min(x,negv(x)); for(int x=1;x<q;x++) if(rep[x]==x) vars.push_back(x);
  for(long t=0;t<trials;t++){
    Mat L=rnd(),M=rnd(),P=rnd(),R=rnd();
    posC.clear(); negC.clear(); bool bad=false;
    for(int x=1;x<q;x++){ vector<int> c={rep[x],rep[app(L,x)],rep[app(M,x)]}; sort(c.begin(),c.end()); c.erase(unique(c.begin(),c.end()),c.end()); posC.push_back(c);}
    for(int y=0;y<q&&!bad;y++)for(int z=0;z<q;z++){ if(!y&&!z) continue; int x=negv(addv(app(P,y),app(R,z))); vector<int> c; for(int w:{x,y,z}) if(w) c.push_back(rep[w]); sort(c.begin(),c.end()); c.erase(unique(c.begin(),c.end()),c.end()); negC.push_back(c);}
    val.assign(q,-1); nodes=0;
    if(dpll()){ printf("FOUND p=%d m=%d trial %ld T=",p,m,t); for(int x=1;x<q;x++) if(val[rep[x]]==1) printf(" %d",x); printf("\n"); return 0; }
  }
  printf("p=%d m=%d trials %ld none\n",p,m,trials);
}
