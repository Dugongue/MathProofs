// Sanity check (enumeration only) for the analytic-rank profile results.
// Builds F_2-structure tensors of
//   A_n : B((lam,g_1..g_{n-1}),(u,v)) = (lam v, lam u + sum_j g_j sigma^j(v)),  K = F_{2^n}
//   T_k : B((lam,g),(u,v)) = (lam v, lam u + g sigma(v)),                       K = F_{2^k}
// as explicit F_2 tensors, then counts #Z(F_{2^m}) = sum_x e^{b - rank M(x)} by brute force.
// g++ -O2 -std=c++17 arcount.cpp -o arcount
#include <cstdio>
#include <cstdint>
#include <vector>
#include <cstdlib>
#include <cstring>
using namespace std;
typedef unsigned long long u64;

// GF(2^w) arithmetic with given modulus (polynomial including top bit)
struct GF { int w; unsigned mod; vector<unsigned> exp_, log_;
  void init(int w_, unsigned m_) { w=w_; mod=m_; int n=(1<<w)-1; exp_.assign(2*n+2,0); log_.assign(n+1,0);
    unsigned x=1; for(int i=0;i<n;i++){exp_[i]=x; log_[x]=i; x<<=1; if(x>>w) x^=mod;} for(int i=n;i<2*n+2;i++) exp_[i]=exp_[i-n]; }
  unsigned mul(unsigned a,unsigned b) const { if(!a||!b) return 0; return exp_[log_[a]+log_[b]]; }
  unsigned inv(unsigned a) const { int n=(1<<w)-1; return exp_[(n-log_[a])%n]; }
};
unsigned primmod(int w){ switch(w){case 1:return 0x3; case 2:return 0x7; case 3:return 0xB; case 4:return 0x13; case 5:return 0x25; case 6:return 0x43; case 8:return 0x11D; case 9:return 0x211; case 12:return 0x1053;} fprintf(stderr,"no mod\n"); exit(1);}

// tensor t[i][j][l] over F_2 : a x b x c ; M(x)_{l,j} = sum_i x_i t[i][j][l]
struct Ten { int a,b,c; vector<unsigned char> t; unsigned char& at(int i,int j,int l){return t[(i*b+j)*c+l];} };

// Build structure tensor. K = F_{2^n} with polynomial basis; sigma = squaring.
// kind 0: A_n, kind 1: T_k
Ten build(int kind,int n){
  GF K; K.init(n,primmod(n));
  auto sig=[&](unsigned v,int j){ for(int r=0;r<j;r++) v=K.mul(v,v); return v; };
  int nx = (kind==0)? n : 2; // number of K-blocks in x
  Ten T; T.a=nx*n; T.b=2*n; T.c=2*n; T.t.assign(T.a*T.b*T.c,0);
  for(int i=0;i<T.a;i++) for(int j=0;j<T.b;j++){
    int xb=i/n, xi=i%n, yb=j/n, yj=j%n; unsigned xe=1u<<xi, ye=1u<<yj;
    unsigned out0=0,out1=0; // output blocks
    // x = (lam, g_1..): block xb ; y=(u,v): block yb
    if(xb==0){ // lam
      if(yb==1) out0=K.mul(xe,ye);      // lam v
      if(yb==0) out1=K.mul(xe,ye);      // lam u
    } else { // g_xb
      if(yb==1) out1=K.mul(xe, sig(ye, (kind==0)? xb : 1));
    }
    for(int l=0;l<n;l++){ T.at(i,j,l)=(out0>>l)&1; T.at(i,j,n+l)=(out1>>l)&1; }
  }
  return T;
}

// count sum_x e^{b-rank} over E=F_{2^m}
long double countZ(Ten&T,int m, u64 &exact, bool &ok){
  GF E; E.init(m,primmod(m)); unsigned q=1u<<m;
  int a=T.a,b=T.b,c=T.c; vector<unsigned> x(a,0); vector<u64> hist(b+1,0);
  u64 total=1; for(int i=0;i<a;i++) total*=q;
  vector<unsigned> Mx(c*b);
  for(u64 idx=0; idx<total; idx++){
    u64 r=idx; for(int i=0;i<a;i++){ x[i]=r%q; r/=q; }
    for(int l=0;l<c;l++) for(int j=0;j<b;j++){ unsigned s=0; for(int i=0;i<a;i++) if(x[i]&&T.at(i,j,l)) s^=x[i]; Mx[l*b+j]=s; }
    int rk=0; for(int col=0; col<b && rk<c; col++){ int p=-1; for(int rr=rk;rr<c;rr++) if(Mx[rr*b+col]){p=rr;break;} if(p<0) continue;
      if(p!=rk) for(int j=0;j<b;j++) swap(Mx[p*b+j],Mx[rk*b+j]);
      unsigned iv=E.inv(Mx[rk*b+col]);
      for(int rr=rk+1; rr<c; rr++) if(Mx[rr*b+col]){ unsigned f=E.mul(Mx[rr*b+col],iv); for(int j=col;j<b;j++) Mx[rr*b+j]^=E.mul(f,Mx[rk*b+j]); }
      rk++; }
    hist[b-rk]++;
  }
  // exact sum in u64 if fits
  ok=true; exact=0; for(int k=0;k<=b;k++){ u64 p=1; for(int t=0;t<k*m;t++){ if(p>>62) ok=false; p<<=1; } exact+=hist[k]*p; }
  long double s=0; for(int k=0;k<=b;k++){ long double p=1; for(int t=0;t<k;t++) p*=q; s+=hist[k]*p; } return s;
}

int main(int argc,char**argv){
  int kind=atoi(argv[1]), n=atoi(argv[2]), m=atoi(argv[3]);
  Ten T=build(kind,n); u64 ex; bool ok; long double s=countZ(T,m,ex,ok);
  printf("kind=%d n=%d m=%d a=%d b=%d #Z=%llu (exact=%d) approx=%.6Le\n",kind,n,m,T.a,T.b,ex,(int)ok,s);
}
