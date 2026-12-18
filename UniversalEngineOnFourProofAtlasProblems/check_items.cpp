// Sanity checks (not proofs) for the report.
//  (1) random f on n bits: sum_m D_m <= H + 4 I ;  min_m D_m/I_m <= H/I + 4 ;
//      D_m <= 4 I_m + 2 E_m for every m ;  JS_m <= 4 I_m ;  E_m <= I_m * L1.
//  (2) g = path function bc v cd v da on 4 bits (true = -1), g o g on 16 bits:
//      print K_m = E_m / I_m for every m (expected 1, 1.5, 2 by Theorem 3),
//      and H, I (expected H(g o g) = 3 + 1.5*3 = 7.5, I = 2.25).
#include <cstdio>
#include <cmath>
#include <vector>
#include <random>
using namespace std;
typedef vector<double> V;
static void fwht(V& a){ int N=a.size(); for(int h=1;h<N;h<<=1) for(int i=0;i<N;i+=2*h) for(int j=i;j<i+h;j++){double x=a[j],y=a[j+h];a[j]=x+y;a[j+h]=x-y;} for(auto&v:a) v/=N; }
static double entw(const V& c){ double H=0; for(double x:c){double w=x*x; if(w>1e-18) H-=w*log2(w);} return H; }
struct Stats{ double H,I,maxviolA,maxviolB,maxviolC,maxviolD,sumD; double minratio; };
static Stats analyse(const vector<int>& f,int n,bool printK){
  int N=1<<n; V c(f.begin(),f.end()); fwht(c); Stats s{}; s.H=entw(c); double L1=0; for(double x:c) L1+=fabs(x);
  s.minratio=1e300; s.maxviolA=s.maxviolB=s.maxviolC=s.maxviolD=-1e300;
  for(int m=0;m<n;m++){
    double Im=0,Em=0,JS=0,Hb=0; V p,q; // spectra of restrictions
    for(int S=0;S<N;S++) if(!(S>>m&1)){ double a0=c[S],a1=c[S|1<<m]; Im+=a1*a1; Em+=fabs(a0*a1);
        double A=a0+a1,B=a0-a1; // hat f+(S), hat f-(S)
        p.push_back(A); q.push_back(B);
        double w=a0*a0+a1*a1; if(w>1e-18){ double be=a1*a1/w; if(be>1e-18&&be<1-1e-18) Hb+=w*(-be*log2(be)-(1-be)*log2(1-be)); }
        double mm=(A*A+B*B)/2; if(A*A>1e-18) JS+=0.5*A*A*log2(A*A/mm); if(B*B>1e-18) JS+=0.5*B*B*log2(B*B/mm); }
    double D=s.H-0.5*(entw(p)+entw(q));
    s.I+=Im; s.sumD+=D;
    if(Im>1e-12){ s.minratio=min(s.minratio,D/Im); }
    s.maxviolB=max(s.maxviolB, D-(4*Im+2*Em));
    s.maxviolC=max(s.maxviolC, JS-4*Im);
    s.maxviolD=max(s.maxviolD, Em-Im*L1);
    if(fabs(D-(JS+Hb))>1e-9) printf("decomposition mismatch m=%d %g %g\n",m,D,JS+Hb);
    if(printK) printf("  m=%2d I_m=%.6f E_m=%.6f K_m=%.6f D_m=%.6f\n",m,Im,Em,Im>0?Em/Im:0,D);
  }
  s.maxviolA=s.sumD-(s.H+4*s.I);
  return s;
}
int main(){
  mt19937_64 rng(12345); double wA=-1e9,wB=-1e9,wC=-1e9,wD=-1e9,wR=-1e9;
  for(int n=2;n<=10;n++) for(int trial=0;trial<300;trial++){
    int N=1<<n; vector<int> f(N); int mode=trial%3;
    for(int x=0;x<N;x++){ if(mode==0) f[x]=(rng()&1)?1:-1; else if(mode==1) f[x]=(rng()%16==0)?-1:1; else { int w=__builtin_popcount(x)+ (int)(rng()%3); f[x]=(w*2>n)?-1:1; } }
    Stats s=analyse(f,n,false); if(s.I<1e-12) continue;
    wA=max(wA,s.maxviolA); wB=max(wB,s.maxviolB); wC=max(wC,s.maxviolC); wD=max(wD,s.maxviolD); wR=max(wR,s.minratio-(s.H/s.I+4));
  }
  printf("max violations (should be <= 0): sumD-(H+4I)=%.3g  D-(4I+2E)=%.3g  JS-4I=%.3g  E-I*L1=%.3g  minratio-(H/I+4)=%.3g\n",wA,wB,wC,wD,wR);
  // g: coordinates 0=a,1=b,2=c,3=d ; true (-1) iff bc or cd or da
  auto g=[](int x){ int a=x&1,b=x>>1&1,c=x>>2&1,d=x>>3&1; return (b&&c)||(c&&d)||(d&&a); };
  vector<int> gg(1<<16);
  for(int x=0;x<(1<<16);x++){ int z=0; for(int j=0;j<4;j++) if(g((x>>(4*j))&15)) z|=1<<j; gg[x]=g(z)?-1:1; }
  vector<int> g1(16); for(int x=0;x<16;x++) g1[x]=g(x)?-1:1;
  printf("g:\n"); Stats s1=analyse(g1,4,true); printf(" H=%.6f I=%.6f\n",s1.H,s1.I);
  printf("g o g:\n"); Stats s2=analyse(gg,16,true); printf(" H=%.6f I=%.6f\n",s2.H,s2.I);
}
