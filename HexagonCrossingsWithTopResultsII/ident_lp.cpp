// Enumerate all three-term identities  a*U + b*V = c*W  among products of shifts (y+i)^e,
// i in a set of allowed positions (window [0,K) by default), pairwise disjoint supports,
// W allowed to be the constant 1. By Mason-Stothers, degree <= (#distinct finite roots) - 1,
// so exponents and degrees up to K-1 make the list complete for the window.
// Then solve the fractional packing LP: maximise sum w_t d_t subject to, for every position i,
// sum over identities t containing i of w_t <= 1.  (d_t = max degree.)
// Usage: ident_lp K [print]
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <set>
#include <algorithm>
#include <cmath>
#include <string>
typedef __int128 i128; typedef long long ll;
using namespace std;
static vector<i128> polyOf(const int* as,const int* ex,int K,int w){
  vector<i128> p(1,1);
  for(int i=0;i<K;i++) if(as[i]==w) for(int t=0;t<ex[i];t++){
    vector<i128> q(p.size()+1,0);
    for(size_t j=0;j<p.size();j++){ q[j+1]+=p[j]; q[j]+=p[j]*(i128)i; }
    p=q; }
  return p;
}
static int rank3(vector<i128> a, vector<i128> b, vector<i128> c){
  size_t n=max(a.size(),max(b.size(),c.size())); a.resize(n,0);b.resize(n,0);c.resize(n,0);
  for(size_t i=0;i<n;i++)for(size_t j=i+1;j<n;j++)for(size_t k=j+1;k<n;k++){
    i128 d=a[i]*(b[j]*c[k]-b[k]*c[j])-a[j]*(b[i]*c[k]-b[k]*c[i])+a[k]*(b[i]*c[j]-b[j]*c[i]);
    if(d!=0) return 3; }
  return 2;
}
struct Id{ int mask; int deg; string s; };
// simple simplex: maximise c^T w, A w <= 1, w >= 0
static double simplex(vector<vector<double>> A, vector<double> c, vector<double>& sol){
  int m=A.size(), n=c.size();
  vector<vector<double>> T(m+1, vector<double>(n+m+1,0));
  for(int i=0;i<m;i++){ for(int j=0;j<n;j++) T[i][j]=A[i][j]; T[i][n+i]=1; T[i][n+m]=1; }
  for(int j=0;j<n;j++) T[m][j]=-c[j];
  vector<int> basis(m); for(int i=0;i<m;i++) basis[i]=n+i;
  while(true){
    int pc=-1; double best=-1e-12;
    for(int j=0;j<n+m;j++) if(T[m][j]<best){best=T[m][j];pc=j;}
    if(pc<0) break;
    int pr=-1; double br=1e300;
    for(int i=0;i<m;i++) if(T[i][pc]>1e-12){ double r=T[i][n+m]/T[i][pc]; if(r<br-1e-12){br=r;pr=i;} }
    if(pr<0) return 1e300;
    double pv=T[pr][pc]; for(auto&x:T[pr]) x/=pv;
    for(int i=0;i<=m;i++) if(i!=pr && fabs(T[i][pc])>0){ double f=T[i][pc]; for(int j=0;j<=n+m;j++) T[i][j]-=f*T[pr][j]; }
    basis[pr]=pc;
  }
  sol.assign(n,0); for(int i=0;i<m;i++) if(basis[i]<n) sol[basis[i]]=T[i][n+m];
  return T[m][n+m];
}
int main(int argc,char**argv){
  int K=argc>1?atoi(argv[1]):5; int pr=argc>2?atoi(argv[2]):1;
  int Emax=K-1; int S=1+3*Emax;
  long total=1; for(int i=0;i<K;i++) total*=S;
  set<string> seen; vector<Id> ids;
  int as[16],ex[16];
  for(long code=0;code<total;code++){
    long cc=code; int dg[4]={0,0,0,0};
    for(int i=0;i<K;i++){int st=cc%S;cc/=S; if(st==0){as[i]=0;ex[i]=0;} else {as[i]=1+(st-1)/Emax; ex[i]=1+(st-1)%Emax;} dg[as[i]]+=ex[i];}
    // canonical: U,V nonempty; W may be empty (constant)
    if(dg[1]==0||dg[2]==0) continue;
    int D=max(dg[1],max(dg[2],dg[3])); if(D>K-1) continue;
    auto U=polyOf(as,ex,K,1),V=polyOf(as,ex,K,2),W=polyOf(as,ex,K,3);
    if(rank3(U,V,W)!=2) continue;
    // canonical string: sorted list of the three factor strings
    vector<string> parts(3);
    for(int w=1;w<=3;w++){ string s; for(int i=0;i<K;i++) if(as[i]==w){ char b[32]; sprintf(b,"(y+%d)^%d",i,ex[i]); s+=b;} if(s.empty()) s="1"; parts[w-1]=s; }
    sort(parts.begin(),parts.end()); string key=parts[0]+" | "+parts[1]+" | "+parts[2];
    if(seen.count(key)) continue; seen.insert(key);
    int mask=0; for(int i=0;i<K;i++) if(as[i]) mask|=1<<i;
    ids.push_back({mask,D,key});
  }
  if(pr) for(auto&t:ids) printf("deg %d  mask %2x  %s\n",t.deg,t.mask,t.s.c_str());
  printf("K=%d: %zu identities\n",K,ids.size());
  // LP over all identities whose support lies in [0,K)
  vector<vector<double>> A(K, vector<double>(ids.size(),0)); vector<double> c(ids.size());
  for(size_t t=0;t<ids.size();t++){ c[t]=ids[t].deg; for(int i=0;i<K;i++) if(ids[t].mask>>i&1) A[i][t]=1; }
  vector<double> sol; double v=simplex(A,c,sol);
  printf("LP value v(%d) = %.6f\n",K,v);
  for(size_t t=0;t<ids.size();t++) if(sol[t]>1e-9) printf("  w=%.6f  deg %d  %s\n",sol[t],ids[t].deg,ids[t].s.c_str());
}
