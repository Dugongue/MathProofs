// Sanity checks (enumeration only).
// (1) Exterior-multiplication family A_i = e_i ^ - : Lambda^k Q^{2k+1} -> Lambda^{k+1}:
//     generic (commutative) rank via random substitution mod a 61-bit prime; expect binom(2k,k).
// (2) p-adic: matrix of p-adic logs for the skew 3x3 example (a,b,c)=(2,3,5), p=7,
//     computed mod 7^12; p-adic rank via valuation-pivot elimination; expect 2.
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64; typedef __uint128_t u128; typedef long long i64; typedef __int128 i128;
const u64 MOD = (1ULL<<61)-1;
u64 mulm(u64 a,u64 b){u128 r=(u128)a*b; u64 lo=(u64)(r&MOD), hi=(u64)(r>>61); u64 s=lo+hi; if(s>=MOD)s-=MOD; return s;}
u64 powm(u64 a,u64 e){u64 r=1;while(e){if(e&1)r=mulm(r,a);a=mulm(a,a);e>>=1;}return r;}
int rankmod(vector<vector<u64>> M){int n=M.size(),m=M[0].size(),r=0;for(int c=0;c<m&&r<n;c++){int piv=-1;for(int i=r;i<n;i++)if(M[i][c]){piv=i;break;}if(piv<0)continue;swap(M[r],M[piv]);u64 inv=powm(M[r][c],MOD-2);for(int i=0;i<n;i++)if(i!=r&&M[i][c]){u64 f=mulm(M[i][c],inv);for(int j=c;j<m;j++){M[i][j]=(M[i][j]+MOD-mulm(f,M[r][j]))%MOD;}}r++;}return r;}
int main(){
  mt19937_64 rng(12345);
  for(int k=1;k<=4;k++){
    int n=2*k+1; vector<int> Sk,Sk1;
    for(int s=0;s<(1<<n);s++){int pc=__builtin_popcount(s); if(pc==k)Sk.push_back(s); if(pc==k+1)Sk1.push_back(s);}
    map<int,int> idx1; for(size_t j=0;j<Sk1.size();j++)idx1[Sk1[j]]=j;
    vector<u64> x(n); for(auto&v:x)v=rng()%MOD;
    vector<vector<u64>> M(Sk1.size(),vector<u64>(Sk.size(),0));
    for(size_t j=0;j<Sk.size();j++)for(int i=0;i<n;i++){int s=Sk[j]; if(s>>i&1)continue; int t=s|(1<<i); int sign=__builtin_popcount(s&((1<<i)-1))&1; u64 v=sign?(MOD-x[i])%MOD:x[i]; M[idx1[t]][j]=(M[idx1[t]][j]+v)%MOD;}
    long long b=1; for(int i=1;i<=k;i++) b=b*(k+i)/i;
    printf("k=%d m=%zu generic rank=%d binom(2k,k)=%lld\n",k,Sk.size(),rankmod(M),b);
  }
  // p-adic logs mod p^N via log(x)= log(x^(p-1))/(p-1), x^(p-1)=1+p y.
  const i64 p=7; const int N=12; i128 PN=1; for(int i=0;i<N+4;i++)PN*=p; // extra precision for division by n
  auto mulP=[&](i128 a,i128 b){ return (a*b)%PN; };
  auto plog=[&](i64 q){ i128 t=1; for(int i=0;i<p-1;i++) t=mulP(t,q%PN); i128 z=(t-1+PN)%PN; // z divisible by p
      i128 s=0, zp=z; for(int n=1;n<=60;n++){ // term (-1)^{n+1} z^n / n ; z^n has valuation >= n
        i128 num=zp; i64 nn=n; int vn=0; while(nn%p==0){nn/=p;vn++;} i128 d=1; for(int i=0;i<vn;i++)d*=p; num/=d; // exact
        // invert nn mod PN
        i128 a=nn%PN, inv=1, e=PN/ p * (p-1) - 1; i128 base=a; while(e){ if(e&1) inv=mulP(inv,base); base=mulP(base,base); e>>=1; }
        i128 term=mulP(num,inv); s = (n&1)? (s+term)%PN : (s-term+PN)%PN; zp=mulP(zp,z); }
      // divide by (p-1)
      i128 a=(p-1), inv=1, e=PN/p*(p-1)-1, base=a; while(e){ if(e&1) inv=mulP(inv,base); base=mulP(base,base); e>>=1; }
      return mulP(s,inv); };
  i128 la=plog(2), lb=plog(3), lc=plog(5);
  i128 Mx[3][3]={{0,(PN-lc)%PN,lb},{lc,0,(PN-la)%PN},{(PN-lb)%PN,la,0}};
  auto val=[&](i128 v){ if(v%PN==0) return 99; int c=0; while(v%p==0){v/=p;c++;} return c; };
  // 2x2 minors and determinant valuations
  i128 m01 = (Mx[0][0]*Mx[1][1]%PN - Mx[0][1]*Mx[1][0]%PN + 2*PN)%PN; // = lc^2
  i128 det = 0; for(int s=0;s<6;s++){ int P[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}}; int sg[6]={1,-1,-1,1,1,-1}; i128 t=1; for(int i=0;i<3;i++) t=mulP(t,Mx[i][P[s][i]]); det=(det+(sg[s]>0?t:PN-t))%PN; }
  printf("v7(log 2)=%d v7(log 3)=%d v7(log 5)=%d; v7(2x2 minor)=%d; det mod 7^16 = %s\n", val(la),val(lb),val(lc),val(m01), det==0?"0":"nonzero");
  return 0; }
