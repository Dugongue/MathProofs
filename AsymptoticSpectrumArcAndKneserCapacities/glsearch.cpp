// Enumeration-only random search over A = F_2^m with GF(2)-linear maps.
// Find T subset of A\{0} and invertible L,M,P,R with
//  (P) for all x != 0: T meets {x, Lx, Mx};
//  (N) no nonzero (x,y,z) with x + Py + Rz = 0 and every nonzero coordinate in T.
// Usage: glsearch m trials seed
#include <bits/stdc++.h>
using namespace std;
int m,q; mt19937_64 rng;
typedef vector<int> Mat; // columns as bitmasks
int app(const Mat&A,int x){ int r=0; for(int i=0;i<m;i++) if(x>>i&1) r^=A[i]; return r; }
bool inv(const Mat&A){ vector<int> r(A); int rank=0; for(int b=0;b<m;b++){ int piv=-1; for(int i=rank;i<m;i++) if(r[i]>>b&1){piv=i;break;} if(piv<0) continue; swap(r[rank],r[piv]); for(int i=0;i<m;i++) if(i!=rank && (r[i]>>b&1)) r[i]^=r[rank]; rank++; } return rank==m; }
Mat rnd(){ while(true){ Mat A(m); for(auto&c:A) c=rng()%q; if(inv(A)) return A; } }
vector<vector<int>> posC,negC; vector<int> val; long nodes;
bool prop(vector<int>&tr){ bool ch=true; while(ch){ch=false;
  for(auto&c:posC){int cnt=0,l=-1;bool s=false;for(int v:c){if(val[v]==1){s=true;break;}if(val[v]<0){cnt++;l=v;}} if(s)continue; if(!cnt)return false; if(cnt==1){val[l]=1;tr.push_back(l);ch=true;}}
  for(auto&c:negC){int cnt=0,l=-1;bool s=false;for(int v:c){if(val[v]==0){s=true;break;}if(val[v]<0){cnt++;l=v;}} if(s)continue; if(!cnt)return false; if(cnt==1){val[l]=0;tr.push_back(l);ch=true;}}
 } return true; }
bool dpll(){ if(++nodes>200000) return false; vector<int> tr; if(!prop(tr)){for(int v:tr)val[v]=-1;return false;}
  int pk=-1; for(int v=1;v<q;v++) if(val[v]<0){pk=v;break;} if(pk<0) return true;
  for(int b=1;b>=0;b--){ val[pk]=b; if(dpll()) return true; val[pk]=-1; }
  for(int v:tr) val[v]=-1; return false; }
int main(int argc,char**argv){ m=atoi(argv[1]); q=1<<m; long trials=atol(argv[2]); rng.seed(atol(argv[3]));
  long passPre=0;
  for(long t=0;t<trials;t++){
    Mat L=rnd(),M=rnd(),P=rnd(),R=rnd();
    posC.clear(); negC.clear(); bool bad=false;
    for(int x=1;x<q;x++){ vector<int> c={x,app(L,x),app(M,x)}; sort(c.begin(),c.end()); c.erase(unique(c.begin(),c.end()),c.end()); posC.push_back(c);}
    for(int y=0;y<q&&!bad;y++)for(int z=0;z<q;z++){ if(!y&&!z) continue; int x=app(P,y)^app(R,z); vector<int> c; for(int w:{x,y,z}) if(w) c.push_back(w); sort(c.begin(),c.end()); c.erase(unique(c.begin(),c.end()),c.end()); if(c.empty()){bad=true;break;} negC.push_back(c);}
    if(bad) continue; passPre++;
    val.assign(q,-1); nodes=0;
    if(dpll()){ printf("FOUND m=%d\nL=",m); for(int c:L)printf(" %d",c); printf("\nM="); for(int c:M)printf(" %d",c); printf("\nP="); for(int c:P)printf(" %d",c); printf("\nR="); for(int c:R)printf(" %d",c); printf("\nT="); for(int x=1;x<q;x++) if(val[x]==1) printf(" %d",x); printf("\n"); return 0; }
  }
  printf("m=%d trials %ld nondegenerate %ld none\n",m,trials,passPre);
}
