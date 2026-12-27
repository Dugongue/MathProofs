// Search for a polynomial f on C^3 x C^3 x C^3 that vanishes on the
// closure X of {Theta_1 + Theta_2} (sums of two tangent vectors to the
// Segre variety) but not at the unit tensor U_3.
// f is sought in one torus-weight space: mode-i index counts (a,b,c) in
// every mode.  The only monomial of that weight that is nonzero at U_3 is
// m0 = x111^a x222^b x333^c.  Some f in the weight space vanishes on the
// sampled points with f(U_3) != 0  iff  m0's column is NOT in the span ...
// precisely iff rank(E) == rank(E without column m0) where E is the
// evaluation matrix (rows = sample points, columns = monomials).
// Arithmetic mod a prime.  Heuristic (random sample points): a "found"
// answer still has to be certified separately.
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
static const u64 P = 2305843009213693951ULL; // 2^61-1
u64 mulm(u64 a,u64 b){ __uint128_t r=( __uint128_t)a*b; u64 lo=(u64)(r&P)+(u64)(r>>61); lo=(lo&P)+(lo>>61); return lo>=P?lo-P:lo; }
u64 addm(u64 a,u64 b){ u64 r=a+b; return r>=P?r-P:r; }
u64 subm(u64 a,u64 b){ return a>=b?a-b:a+P-b; }
u64 powm(u64 a,u64 e){ u64 r=1; while(e){ if(e&1) r=mulm(r,a); a=mulm(a,a); e>>=1;} return r; }
u64 inv(u64 a){ return powm(a,P-2); }
mt19937_64 rng(12345);
u64 rnd(){ return rng()%P; }

int A[3];
vector<array<int,27>> mons;
array<int,27> cur;
int rem1[3],rem2[3],rem3[3];
void rec(int pos){
  if(pos==27){ for(int i=0;i<3;i++) if(rem1[i]||rem2[i]||rem3[i]) return; mons.push_back(cur); return; }
  int i=pos/9,j=(pos/3)%3,k=pos%3;
  int mx=min(rem1[i],min(rem2[j],rem3[k]));
  for(int n=0;n<=mx;n++){ cur[pos]=n; rem1[i]-=n;rem2[j]-=n;rem3[k]-=n; rec(pos+1); rem1[i]+=n;rem2[j]+=n;rem3[k]+=n; }
  cur[pos]=0;
}
int rankOf(vector<vector<u64>> M){
  int r=0,n=M.size(),m=n?M[0].size():0;
  for(int c=0;c<m&&r<n;c++){
    int piv=-1; for(int i=r;i<n;i++) if(M[i][c]){piv=i;break;}
    if(piv<0) continue; swap(M[piv],M[r]);
    u64 iv=inv(M[r][c]);
    for(int i=r+1;i<n;i++) if(M[i][c]){ u64 f=mulm(M[i][c],iv); for(int cc=c;cc<m;cc++) M[i][cc]=subm(M[i][cc],mulm(f,M[r][cc])); }
    r++;
  }
  return r;
}
int main(int argc,char**argv){
  A[0]=atoi(argv[1]);A[1]=atoi(argv[2]);A[2]=atoi(argv[3]);
  int mode = argc>4? atoi(argv[4]) : 0; // 0: X = tau+tau ; 1: control X = sigma_3 (should contain U_3)
  for(int t=0;t<3;t++){rem1[t]=rem2[t]=rem3[t]=A[t];}
  rec(0);
  int M=mons.size();
  int m0=-1;
  for(int c=0;c<M;c++){ bool ok=true; for(int p=0;p<27;p++){ int i=p/9,j=(p/3)%3,k=p%3; if(mons[c][p] && !(i==j&&j==k)) ok=false;} if(ok) m0=c; }
  fprintf(stderr,"weight (%d,%d,%d): %d monomials, m0=%d\n",A[0],A[1],A[2],M,m0);
  int N=M+30;
  vector<vector<u64>> E(N,vector<u64>(M));
  for(int r=0;r<N;r++){
    u64 x[27]={0};
    if(mode==0){
      for(int t=0;t<2;t++){
        u64 p[3],pp[3],q[3],qp[3],s[3],sp[3];
        for(int i=0;i<3;i++){p[i]=rnd();pp[i]=rnd();q[i]=rnd();qp[i]=rnd();s[i]=rnd();sp[i]=rnd();}
        for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){
          u64 v=addm(addm(mulm(mulm(p[i],q[j]),sp[k]),mulm(mulm(p[i],qp[j]),s[k])),mulm(mulm(pp[i],q[j]),s[k]));
          x[i*9+j*3+k]=addm(x[i*9+j*3+k],v);
        }
      }
    } else {
      for(int t=0;t<3;t++){
        u64 p[3],q[3],s[3]; for(int i=0;i<3;i++){p[i]=rnd();q[i]=rnd();s[i]=rnd();}
        for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++) x[i*9+j*3+k]=addm(x[i*9+j*3+k],mulm(mulm(p[i],q[j]),s[k]));
      }
    }
    for(int c=0;c<M;c++){ u64 v=1; for(int p=0;p<27;p++) if(mons[c][p]) v=mulm(v,powm(x[p],mons[c][p])); E[r][c]=v; }
  }
  int rk=rankOf(E);
  vector<vector<u64>> E2=E; for(auto&row:E2) row.erase(row.begin()+m0);
  int rk2=rankOf(E2);
  printf("weight (%d,%d,%d) mode %d: monomials %d, rank %d, rank without m0 %d, kernel dim %d => %s\n",A[0],A[1],A[2],mode,M,rk,rk2,M-rk,
    rk==rk2? "SEPARATING f EXISTS (U3 not on X, if certified)":"no separating f in this weight");
}
