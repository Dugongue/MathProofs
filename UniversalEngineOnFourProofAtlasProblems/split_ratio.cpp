// Sanity-check tool (not a proof): for Boolean f on n bits compute
// H(f), I(f), and for each coordinate m the split drop
//   D_m = H(f) - (H(f+)+H(f-))/2  and  I_m(f),
// and report Q(f) = min over relevant m of D_m / I_m.
// Mode "exh n": exhaustive over all f on n<=4 bits.
// Mode "search n iters seed": random local search maximizing Q on n bits.
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <random>
#include <string>
using namespace std;
typedef vector<double> V;

static void fwht(V& a){ int N=a.size(); for(int h=1;h<N;h<<=1) for(int i=0;i<N;i+=2*h) for(int j=i;j<i+h;j++){double x=a[j],y=a[j+h];a[j]=x+y;a[j+h]=x-y;} for(auto&v:a) v/=N; }
static double ent(const V& f){ V a=f; fwht(a); double H=0; for(double c:a){double w=c*c; if(w>1e-15) H-=w*log2(w);} return H; }
static double infl(const vector<int>& f,int n,int m){ int N=1<<n,c=0; for(int x=0;x<N;x++) if(f[x]!=f[x^(1<<m)]) c++; return (double)c/N; }
static V restr(const vector<int>& f,int n,int m,int b){ V r; r.reserve(1<<(n-1)); for(int x=0;x<(1<<n);x++) if(((x>>m)&1)==b) r.push_back(f[x]); return r; }
struct Res{double Q; int arg; double H,I;};
static Res eval(const vector<int>& f,int n){ V fv(f.begin(),f.end()); double H=ent(fv),I=0; double Q=1e300; int arg=-1;
  for(int m=0;m<n;m++){ double Im=infl(f,n,m); I+=Im; if(Im==0) continue; double D=H-0.5*(ent(restr(f,n,m,0))+ent(restr(f,n,m,1))); double q=D/Im; if(q<Q){Q=q;arg=m;} }
  if(arg<0) Q=-1; return {Q,arg,H,I}; }
static bool allrel(const vector<int>& f,int n){ for(int m=0;m<n;m++) if(infl(f,n,m)==0) return false; return true; }
static void print(const vector<int>& f){ for(int v:f) putchar(v>0?'0':'1'); }
int main(int argc,char**argv){
  string mode=argv[1]; int n=atoi(argv[2]); int N=1<<n;
  if(mode=="exh"){ double best=-1; vector<int> bf; long long tot=1LL<<N;
    for(long long t=0;t<tot;t++){ vector<int> f(N); for(int x=0;x<N;x++) f[x]=((t>>x)&1)?-1:1; if(!allrel(f,n)) continue; Res r=eval(f,n); if(r.Q>best){best=r.Q;bf=f;} }
    Res r=eval(bf,n); printf("n=%d maxQ=%.6f H=%.6f I=%.6f truth=",n,best,r.H,r.I); print(bf); puts(""); return 0; }
  if(mode=="eval"){ string s=argv[3]; vector<int> f(N); for(int x=0;x<N;x++) f[x]=s[x]=='0'?1:-1; Res r=eval(f,n);
    printf("Q=%.6f H=%.6f I=%.6f H/I=%.6f\n",r.Q,r.H,r.I,r.H/r.I);
    V fv(f.begin(),f.end()); double H=r.H; for(int m=0;m<n;m++){double Im=infl(f,n,m); double D=H-0.5*(ent(restr(f,n,m,0))+ent(restr(f,n,m,1))); printf(" m=%d Im=%.6f D=%.6f ratio=%.4f\n",m,Im,D,Im>0?D/Im:0);} return 0; }
  int iters=atoi(argv[3]); mt19937_64 rng(atoi(argv[4]));
  vector<int> f(N), best; double bq=-1;
  for(int restart=0;restart<20;restart++){
    for(int x=0;x<N;x++) f[x]=(rng()&1)?1:-1; if(!allrel(f,n)) continue; double cur=eval(f,n).Q;
    for(int it=0;it<iters;it++){ int x=rng()%N; f[x]=-f[x]; if(!allrel(f,n)){f[x]=-f[x];continue;} double q=eval(f,n).Q;
      double T=0.05*(1.0-(double)it/iters)+1e-4; if(q>=cur || exp((q-cur)/T)> (rng()%1000000)/1e6){cur=q;} else f[x]=-f[x];
      if(cur>bq){bq=cur;best=f;} }
  }
  Res r=eval(best,n); printf("n=%d bestQ=%.6f H=%.6f I=%.6f truth=",n,bq,r.H,r.I); print(best); puts("");
}
