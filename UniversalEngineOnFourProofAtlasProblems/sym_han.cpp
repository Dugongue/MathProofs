// Sanity-check tool (not a proof). Symmetric threshold f(x) = -1 iff
// #{i : x_i = -1} >= t on n bits. Level coefficients:
//   c_0 = 1 - 2 Pr[weight >= t],
//   |c_{j+1}| = |s_j| / 2^{n-1},  s_j = [z^{t-1}] (1-z)^j (1+z)^{n-1-j},
// computed EXACTLY with fixed-width two's-complement integers (n <= 440).
// Reports Parseval, I, I_m and
//   K(n,t) = sum_k C(n-1,k)|c_k c_{k+1}| / sum_k C(n-1,k) c_{k+1}^2,
// the least constant in inequality (3) for every splitting variable.
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <cstdint>
using namespace std;
typedef long double LD;
const int W=16; // 512 bits
struct B{ uint32_t w[W]; };
static B zero(){B b; for(int i=0;i<W;i++) b.w[i]=0; return b;}
static B one(){B b=zero(); b.w[0]=1; return b;}
static B add(const B&a,const B&b){B r; uint64_t c=0; for(int i=0;i<W;i++){uint64_t s=(uint64_t)a.w[i]+b.w[i]+c; r.w[i]=(uint32_t)s; c=s>>32;} return r;}
static B neg(const B&a){B r; for(int i=0;i<W;i++) r.w[i]=~a.w[i]; return add(r,one());}
static B sub(const B&a,const B&b){return add(a,neg(b));}
static bool isneg(const B&a){return a.w[W-1]>>31;}
static LD told(const B&a0){ B a=isneg(a0)?neg(a0):a0; LD v=0; for(int i=W-1;i>=0;i--) v=v*4294967296.0L+a.w[i]; return isneg(a0)?-v:v; }
int main(int argc,char**argv){
  int n=atoi(argv[1]), t=atoi(argv[2]); int N=n-1, w=t-1;
  // P = (1+z)^N
  vector<B> P(N+1,zero()); P[0]=one();
  for(int k=1;k<=N;k++){ for(int i=k;i>=1;i--) P[i]=add(P[i],P[i-1]); }
  vector<B> row=P; // binomials C(N,i)
  // binomials of n for c_0
  vector<B> Cn(n+1,zero()); Cn[0]=one(); for(int k=1;k<=n;k++) for(int i=k;i>=1;i--) Cn[i]=add(Cn[i],Cn[i-1]);
  B cnt=zero(); for(int v=t;v<=n;v++) cnt=add(cnt,Cn[v]);
  LD two_n=powl(2.0L,n), two_N=powl(2.0L,N);
  vector<LD> c(n+1); c[0]=1-2*told(cnt)/two_n;
  for(int j=0;j<=N;j++){
    c[j+1]= (w>=0&&w<=N)? told(P[w])/two_N : 0;
    if(j==N) break;
    // P <- P*(1-z)/(1+z)
    vector<B> Q(N+1); Q[0]=P[0]; for(int k=1;k<=N;k++) Q[k]=sub(P[k],Q[k-1]);
    vector<B> R(N+1); R[0]=Q[0]; for(int k=1;k<=N;k++) R[k]=sub(Q[k],Q[k-1]);
    P=R;
  }
  LD pars=0,num=0,den=0,I=0;
  for(int k=0;k<=n;k++){ LD b=told(Cn[k]); pars+=b*c[k]*c[k]; I+=k*b*c[k]*c[k]; }
  for(int k=0;k<=N;k++){ LD b=told(row[k]); num+=b*fabsl(c[k]*c[k+1]); den+=b*c[k+1]*c[k+1]; }
  printf("n=%d t=%d parseval=%.12Lf c0=%.6Lf I=%.6Lf I_m=%.6Le K=%.6Lf\n",n,t,pars,c[0],I,den,num/den);
}
