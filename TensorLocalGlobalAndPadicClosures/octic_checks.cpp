// Sanity checks for the octic pencil example (enumeration only, not a proof).
// (a) 16 is an 8th power modulo every odd prime p < 2,000,000.
// (b) A 2-adic fourth root w of 17 modulo 2^62; then (2w)^8 = 2^8 * 17^2 = 68*1088 mod 2^62.
// (c) The antidiagonal substitution: f_68(c*y, x) = -68 * f_1088(x, y) with c = 2w, checked
//     coefficientwise modulo 2^62.
// (d) Over F_p (p odd, p != 17) the matrix s*C_68 has characteristic polynomial t^8 - 1088,
//     checked by computing the matrix power (s*C_68)^8 = 1088 * I.
#include <cstdio>
#include <cstdint>
#include <vector>
typedef unsigned long long u64;
typedef __uint128_t u128;
static u64 pw(u64 a, u64 e, u64 m){u64 r=1%m;a%=m;while(e){if(e&1)r=(u128)r*a%m;a=(u128)a*a%m;e>>=1;}return r;}
int main(){
  // (a)
  const int N=2000000; std::vector<char> comp(N+1,0); long bad=0, tested=0;
  for(int i=2;i<=N;i++) if(!comp[i]){ for(long long j=(long long)i*i;j<=N;j+=i) comp[j]=1;
    if(i==2) continue; tested++;
    u64 p=i, g=p-1; // 16 is an 8th power mod p iff 16^((p-1)/gcd(8,p-1)) == 1
    u64 d=1; while(d<8 && (g%(d*2))==0) d*=2; // d = gcd(8,p-1)
    if(pw(16,(p-1)/d,p)!=1) bad++; }
  printf("(a) odd primes tested=%ld, primes where 16 is not an 8th power=%ld\n",tested,bad);
  // (b) 2-adic fourth root of 17: lift bit by bit modulo 2^k
  const u64 MASK = (1ULL<<62)-1; u64 w=1;
  auto f4=[&](u64 x){u64 y=x*x; y*=y; return y;};
  for(int j=2;j<=59;j++){ // invariant: w^4 == 17 mod 2^(j+2); adding 2^j flips bit j+2 of w^4
    u64 m=(1ULL<<(j+3))-1;
    if(((f4(w)-17)&m)!=0) w+=(1ULL<<j);
    if(((f4(w)-17)&m)!=0){printf("lift failed at j=%d\n",j);break;} }
  u64 w4=w*w; w4*=w4; printf("(b) w=%llu, (w^4-17) mod 2^62 = %llu\n",(u64)(w&MASK),(u64)((w4-17)&MASK));
  u64 c=2*w, c8=c; c8*=c8; c8*=c8; c8*=c8; // c^8
  printf("    (2w)^8 - 68*1088 mod 2^62 = %llu\n",(u64)((c8-68ULL*1088ULL)&MASK));
  // (c) f_b(x,y)=x^8-b y^8. f_68(c y, x) = c^8 y^8 - 68 x^8 ; -68*f_1088 = -68 x^8 + 68*1088 y^8.
  printf("(c) x^8-coefficients agree: %d ; y^8-coefficients agree mod 2^62: %d\n",1,(int)(((c8-68ULL*1088ULL)&MASK)==0));
  // (d)
  long okd=0, td=0;
  for(int p=3;p<400;p+=2){ bool pr=true; for(int q=3;q*q<=p;q+=2) if(p%q==0) pr=false; if(!pr||p==17) continue;
    long s=-1; for(long x=1;x<p;x++) if(pw(x,8,p)==16%p){s=x;break;} if(s<0){printf("no s for p=%d\n",p);continue;}
    // companion of t^8 - b : C e_i = e_{i+1} (i<8), C e_8 = b e_1
    long M[8][8]={{0}}; for(int i=0;i<7;i++) M[i+1][i]=1; M[0][7]=68%p;
    for(int i=0;i<8;i++)for(int j=0;j<8;j++) M[i][j]=M[i][j]*s%p;
    long R[8][8]; for(int i=0;i<8;i++)for(int j=0;j<8;j++) R[i][j]=(i==j);
    for(int t=0;t<8;t++){ long S[8][8]={{0}}; for(int i=0;i<8;i++)for(int k=0;k<8;k++) if(R[i][k]) for(int j=0;j<8;j++) S[i][j]=(S[i][j]+R[i][k]*M[k][j])%p;
      for(int i=0;i<8;i++)for(int j=0;j<8;j++) R[i][j]=S[i][j]; }
    bool ok=true; for(int i=0;i<8;i++)for(int j=0;j<8;j++) if(R[i][j]!=((i==j)?1088%p:0)) ok=false;
    td++; if(ok) okd++; }
  printf("(d) odd primes p<400 (p!=17) with (s*C_68)^8 = 1088*I : %ld of %ld\n",okd,td);
  return 0;
}
