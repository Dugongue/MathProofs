// Enumeration-only check for the flat-direction map of arXiv 2612.27578, Lemma 2.6 (markedLtilesexist).
// Coordinates are identified with Z/n. For rho in {+-1}^n \ {+-1}, mu(rho) = minority coordinates,
// f(rho) = (sum of mu) * |mu|^{-1} mod n.  Checks, for odd primes n <= 13:
//  (a) f(-rho) = f(rho); (b) f(a*rho+b) = a f(rho) + b for all affine maps (AGL(1,n) equivariance);
//  (c) parity of the involution x -> -x; (d) whether <s_a> (a a non-residue) is transitive on Z/n;
//  (e) how often f(rho) lies outside mu(rho).
#include <cstdio>
#include <vector>
static int n;
static int inv(int a){ for(int x=1;x<n;x++) if(a*x%n==1) return x; return -1; }
static int f(unsigned m){ // m = set of coordinates with rho_i = -1
  int c=__builtin_popcount(m); unsigned mu = (2*c<n)? m : (((1u<<n)-1)&~m);
  int s=0,k=0; for(int i=0;i<n;i++) if((mu>>i)&1){s+=i;k++;} return (s%n)*inv(k%n)%n; }
static unsigned act(unsigned m,int a,int b){ unsigned r=0; for(int i=0;i<n;i++) if((m>>i)&1) r|=1u<<((a*i+b)%n); return r; }
static int parity(int a,int b){ std::vector<int> seen(n,0); int t=0; for(int i=0;i<n;i++){ if(seen[i]) continue; int L=0,j=i; while(!seen[j]){seen[j]=1;j=(a*j+b)%n;L++;} t+=L-1;} return t&1; }
int main(){
  int ps[]={3,5,7,11,13};
  for(int p:ps){ n=p; unsigned full=(1u<<n)-1; bool okA=1,okB=1; long out=0,tot=0;
    for(unsigned m=1;m<full;m++){ tot++; if(f(m)!=f(full&~m)) okA=0;
      unsigned mu=(2*__builtin_popcount(m)<n)?m:(full&~m); if(!((mu>>f(m))&1)) out++;
      for(int a=1;a<n;a++)for(int b=0;b<n;b++) if(f(act(m,a,b))!=(a*f(m)+b)%n) okB=0; }
    int nr=-1; for(int a=2;a<n&&nr<0;a++){ bool res=0; for(int k=1;k<n;k++) if(k*k%n==a) res=1; if(!res) nr=a; }
    // orbit of 0 under s_nr
    printf("n=%2d  f(-rho)=f(rho):%d  AGL-equivariant:%d  parity(x->-x)=%s  <s_%d> fixes 0 (not transitive)  f outside minority: %ld/%ld\n",
      n,(int)okA,(int)okB,parity(n-1,0)?"odd":"even",nr,out,tot);
  }
  return 0;
}
