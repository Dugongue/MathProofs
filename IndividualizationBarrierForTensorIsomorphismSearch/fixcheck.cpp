// Sanity check (enumeration only) of Lemma 3: for g=(g1,g2,g3) acting on F_p^{n1} x F_p^{n2} x F_p^{n3},
//   dim Fix(g) <= s(g_i) * (product of the other two dimensions)   for each i,
// where s(h) = minimal number of generators of F_p^n as an F_p[x]-module via h
//            = max over monic irreducible P of dim ker P(h) / deg P.
// Random triples, biased toward near-scalar matrices (the extremal cases).
// Build: g++ -O2 -std=c++17 fixcheck.cpp -o fixcheck ; run: ./fixcheck
#include <cstdio>
#include <vector>
#include <random>
using namespace std;
typedef vector<vector<int>> Mat;
static int P;
int md(long long a){ a%=P; if(a<0)a+=P; return (int)a; }
int inv(int a){ for(int b=1;b<P;b++) if(md((long long)a*b)==1) return b; return 0; }
int rankOf(Mat A){
  int r=0, R=A.size(), C=R?A[0].size():0;
  for(int c=0;c<C && r<R;c++){
    int piv=-1; for(int i=r;i<R;i++) if(A[i][c]){piv=i;break;}
    if(piv<0) continue; swap(A[piv],A[r]);
    int iv=inv(A[r][c]);
    for(int j=0;j<C;j++) A[r][j]=md((long long)A[r][j]*iv);
    for(int i=0;i<R;i++) if(i!=r && A[i][c]){ int f=A[i][c]; for(int j=0;j<C;j++) A[i][j]=md(A[i][j]-(long long)f*A[r][j]); }
    r++;
  }
  return r;
}
Mat mul(const Mat&A,const Mat&B){ int n=A.size(); Mat C(n,vector<int>(n,0));
  for(int i=0;i<n;i++)for(int k=0;k<n;k++) if(A[i][k]) for(int j=0;j<n;j++) C[i][j]=md(C[i][j]+(long long)A[i][k]*B[k][j]); return C; }
Mat ident(int n){ Mat I(n,vector<int>(n,0)); for(int i=0;i<n;i++) I[i][i]=1; return I; }
// evaluate polynomial (coeffs low->high) at matrix
Mat polyAt(const vector<int>&c,const Mat&A){ int n=A.size(); Mat R(n,vector<int>(n,0)), Pw=ident(n);
  for(size_t d=0; d<c.size(); d++){ for(int i=0;i<n;i++)for(int j=0;j<n;j++) R[i][j]=md(R[i][j]+(long long)c[d]*Pw[i][j]); Pw=mul(Pw,A);} return R; }
bool irreducible(const vector<int>&c){ // monic, degree<=3: irreducible iff no root (deg 1 always)
  int d=c.size()-1; if(d==1) return true;
  for(int x=0;x<P;x++){ long long v=0,pw=1; for(int k=0;k<=d;k++){ v+=c[k]*pw; pw=pw*x%P; } if(v%P==0) return false; }
  return true; }
int sOf(const Mat&h){ int n=h.size(); int best=0; // max over irreducible P of dimker/deg
  for(int d=1; d<=n; d++){
    int total=1; for(int k=0;k<d;k++) total*=P;
    for(int t=0;t<total;t++){ vector<int> c(d+1); int u=t; for(int k=0;k<d;k++){c[k]=u%P;u/=P;} c[d]=1;
      if(!irreducible(c)) continue;
      int dk = n - rankOf(polyAt(c,h)); int val = dk/d; if(val>best) best=val; }
  }
  return best; }
int main(){
  mt19937 rng(12345);
  int primes[3]={2,3,5}; long long checked=0, viol=0, tight=0;
  for(int pi=0;pi<3;pi++){ P=primes[pi];
    for(int n1=1;n1<=3;n1++)for(int n2=1;n2<=3;n2++)for(int n3=1;n3<=3;n3++){
      int dims[3]={n1,n2,n3};
      for(int trial=0; trial<300; trial++){
        Mat g[3];
        for(int a=0;a<3;a++){ int n=dims[a];
          while(true){ Mat M(n,vector<int>(n,0));
            int mode=rng()%3; int lam=1+rng()%(P-1);
            if(mode==0){ for(auto&r:M)for(auto&x:r) x=rng()%P; }
            else { for(int i=0;i<n;i++) M[i][i]=lam; if(mode==2){ int i=rng()%n,j=rng()%n; M[i][j]=md(M[i][j]+1+rng()%(P-1)); } }
            if(rankOf(M)==n){ g[a]=M; break; } } }
        int N=n1*n2*n3; Mat K(N,vector<int>(N,0));
        for(int i=0;i<n1;i++)for(int j=0;j<n2;j++)for(int k=0;k<n3;k++)
          for(int i2=0;i2<n1;i2++)for(int j2=0;j2<n2;j2++)for(int k2=0;k2<n3;k2++){
            int row=(i*n2+j)*n3+k, col=(i2*n2+j2)*n3+k2;
            K[row][col]=md((long long)g[0][i][i2]*g[1][j][j2]%P*g[2][k][k2]);
          }
        for(int t=0;t<N;t++) K[t][t]=md(K[t][t]-1);
        int fixdim = N - rankOf(K);
        int s[3]; for(int a=0;a<3;a++) s[a]=sOf(g[a]);
        int bound = min(min(s[0]*n2*n3, s[1]*n1*n3), s[2]*n1*n2);
        checked++; if(fixdim>bound){ viol++; printf("VIOLATION p=%d dims %d%d%d fix=%d bound=%d\n",P,n1,n2,n3,fixdim,bound);} if(fixdim==bound) tight++;
      }
    }
  }
  printf("checked=%lld violations=%lld equality_cases=%lld\n",checked,viol,tight);
  return 0;
}
