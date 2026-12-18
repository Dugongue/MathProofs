// For every 5-element pattern I = {0 < a < b < c < d <= N-1}, enumerate all three-term identities
// alpha*U + beta*V = gamma*W among products of shifts (y+i)^e, i in I, pairwise disjoint supports
// (W may be the constant 1), exponents and degrees <= |I|-1 (complete by Mason-Stothers),
// and solve the packing LP  v(I) = max sum w_t deg_t,  sum_{t contains i} w_t <= 1.
// Prints the patterns with v(I) > 3 (these are rigid under c < rad(abc)^3 by Theorem B).
// Usage: pattern_lp N [m]   (m = pattern size, default 5)
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <cmath>
#include <string>
typedef __int128 i128;
using namespace std;
static vector<i128> polyOf(const int* as,const int* ex,const int* pos,int m,int w){
  vector<i128> p(1,1);
  for(int i=0;i<m;i++) if(as[i]==w) for(int t=0;t<ex[i];t++){
    vector<i128> q(p.size()+1,0);
    for(size_t j=0;j<p.size();j++){ q[j+1]+=p[j]; q[j]+=p[j]*(i128)pos[i]; }
    p=q; }
  return p;
}
static bool dep(vector<i128> a, vector<i128> b, vector<i128> c){
  size_t n=max(a.size(),max(b.size(),c.size())); a.resize(n,0);b.resize(n,0);c.resize(n,0);
  for(size_t i=0;i<n;i++)for(size_t j=i+1;j<n;j++)for(size_t k=j+1;k<n;k++){
    i128 d=a[i]*(b[j]*c[k]-b[k]*c[j])-a[j]*(b[i]*c[k]-b[k]*c[i])+a[k]*(b[i]*c[j]-b[j]*c[i]);
    if(d!=0) return false; }
  return true;
}
static double simplex(vector<vector<double>> A, vector<double> c){
  int m=A.size(), n=c.size();
  vector<vector<double>> T(m+1, vector<double>(n+m+1,0));
  for(int i=0;i<m;i++){ for(int j=0;j<n;j++) T[i][j]=A[i][j]; T[i][n+i]=1; T[i][n+m]=1; }
  for(int j=0;j<n;j++) T[m][j]=-c[j];
  while(true){
    int pc=-1; double best=-1e-12;
    for(int j=0;j<n+m;j++) if(T[m][j]<best){best=T[m][j];pc=j;}
    if(pc<0) break;
    int pr=-1; double br=1e300;
    for(int i=0;i<m;i++) if(T[i][pc]>1e-12){ double r=T[i][n+m]/T[i][pc]; if(r<br-1e-12){br=r;pr=i;} }
    if(pr<0) return 1e300;
    double pv=T[pr][pc]; for(auto&x:T[pr]) x/=pv;
    for(int i=0;i<=m;i++) if(i!=pr && fabs(T[i][pc])>0){ double f=T[i][pc]; for(int j=0;j<=n+m;j++) T[i][j]-=f*T[pr][j]; }
  }
  return T[m][n+m];
}
int main(int argc,char**argv){
  int N=argc>1?atoi(argv[1]):10; int m=argc>2?atoi(argv[2]):5;
  int Emax=m-1, S=1+3*Emax; long total=1; for(int i=0;i<m;i++) total*=S;
  vector<int> pos(m);
  // iterate subsets of {1..N-1} of size m-1, with 0 included; require gcd of elements = 1 (primitive)
  vector<int> sel(N-1,0); fill(sel.end()-(m-1),sel.end(),1);
  int cnt=0, rigid=0;
  do{
    pos[0]=0; int k=1; for(int i=0;i<N-1;i++) if(sel[i]) pos[k++]=i+1;
    int g=0; for(int i=1;i<m;i++){ int a=pos[i],b=g; while(b){int t=a%b;a=b;b=t;} g=a; }
    if(g!=1) continue;
    // reflection symmetry: keep pattern lexicographically <= its mirror
    vector<int> mir(m); for(int i=0;i<m;i++) mir[i]=pos[m-1]-pos[m-1-i];
    if(mir<pos) continue;
    cnt++;
    vector<int> masks, degs;
    int as[8],ex[8];
    for(long code=0;code<total;code++){
      long cc=code; int dg[4]={0,0,0,0};
      for(int i=0;i<m;i++){int st=cc%S;cc/=S; if(st==0){as[i]=0;ex[i]=0;} else {as[i]=1+(st-1)/Emax; ex[i]=1+(st-1)%Emax;} dg[as[i]]+=ex[i];}
      if(dg[1]==0||dg[2]==0) continue;
      int D=max(dg[1],max(dg[2],dg[3])); if(D>m-1) continue;
      if(!dep(polyOf(as,ex,pos.data(),m,1),polyOf(as,ex,pos.data(),m,2),polyOf(as,ex,pos.data(),m,3))) continue;
      int mask=0; for(int i=0;i<m;i++) if(as[i]) mask|=1<<i;
      masks.push_back(mask); degs.push_back(D);
    }
    vector<vector<double>> A(m, vector<double>(masks.size(),0)); vector<double> c(masks.size());
    for(size_t t=0;t<masks.size();t++){ c[t]=degs[t]; for(int i=0;i<m;i++) if(masks[t]>>i&1) A[i][t]=1; }
    double v=simplex(A,c);
    int maxd=0; for(int d:degs) maxd=max(maxd,d);
    if(v>3+1e-9){ rigid++; printf("I={"); for(int i=0;i<m;i++) printf("%d%s",pos[i],i<m-1?",":""); printf("}  v=%.4f  maxdeg=%d\n",v,maxd); }
  }while(next_permutation(sel.begin(),sel.end()));
  printf("N=%d m=%d: %d primitive patterns up to reflection, %d with v>3\n",N,m,cnt,rigid);
}
