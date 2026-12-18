// Sanity checks for the c3 report (random tensors over F_2). Not proofs.
// g++ -O2 -std=c++17 checks.cpp -o checks
#include <cstdio>
#include <cstdint>
#include <cmath>
#include <random>
#include <vector>
#include <algorithm>
using namespace std;
typedef uint64_t u64;

static int rankRows(vector<u64> r){ // rank over F_2 of rows (bitmasks)
  int rk=0; for(size_t i=0;i<r.size();i++){ if(!r[i]) continue; u64 p=r[i]&(~r[i]+1);
    rk++; for(size_t j=i+1;j<r.size();j++) if(r[j]&p) r[j]^=r[i]; } return rk; }

// Part 1: exhaustive bias mean/variance for a x b x c over F_2.
static void part1(int a,int b,int c){
  int N=a*b*c; long double s1=0,s2=0; long long cnt=0;
  for(u64 t=0;t<(1ULL<<N);t++){
    // T[i][j] = c-bit word
    long long Z=0;
    for(int x=0;x<(1<<a);x++) for(int y=0;y<(1<<b);y++){
      u64 w=0; for(int i=0;i<a;i++) if(x>>i&1) for(int j=0;j<b;j++) if(y>>j&1)
        w^=(t>>((i*b+j)*c))&((1ULL<<c)-1);
      if(!w) Z++; }
    long double bias=(long double)Z/(1<<(a+b)); s1+=bias; s2+=bias*bias; cnt++; }
  long double m=s1/cnt, v=s2/cnt-m*m;
  long double beta=1-(1-powl(2,-a))*(1-powl(2,-b))*(1-powl(2,-c));
  long double vf=powl(2,-(a+b+c))*(1-powl(2,-a))*(1-powl(2,-b))*(1-powl(2,-c));
  printf("P1 %dx%dx%d: mean %.10Lf formula %.10Lf | var %.12Lf formula %.12Lf\n",a,b,c,m,beta,v,vf);
}

// Part 2: k-dim random space of n x n matrices over F_2; number of singular projective members.
static void part2(int k,int n,int trials,mt19937_64&g){
  int P=(1<<k)-1; vector<long long> hist(P+1,0); long long corank1=0, corank0=0;
  for(int t=0;t<trials;t++){
    vector<vector<u64>> A(k,vector<u64>(n));
    for(int i=0;i<k;i++) for(int r=0;r<n;r++) A[i][r]=g()&((1ULL<<n)-1);
    int sing=0;
    for(int v=1;v<=P;v++){ vector<u64> M(n,0);
      for(int i=0;i<k;i++) if(v>>i&1) for(int r=0;r<n;r++) M[r]^=A[i][r];
      int cr=n-rankRows(M); if(cr>0) sing++; if(cr==0) corank0++; if(cr==1) corank1++; }
    hist[sing]++; }
  double eta=1; for(int i=1;i<200;i++) eta*=1-pow(2,-i);
  double p=1-eta; printf("P2 k=%d n=%d trials=%d  P(corank0)=%.4f (limit %.4f) P(corank1)=%.4f (limit %.4f)\n",k,n,trials,
    (double)corank0/trials/P,eta,(double)corank1/trials/P,eta*0.5/((1-0.5)*(1-0.5)));
  for(int s=0;s<=P;s++){ double bin=1; // binomial(P,s) p^s (1-p)^(P-s)
    double C=1; for(int i=0;i<s;i++) C=C*(P-i)/(i+1);
    bin=C*pow(p,s)*pow(1-p,P-s);
    printf("   #singular=%d  empirical %.4f  binomial limit %.4f\n",s,(double)hist[s]/trials,bin); }
}

// Part 3: number of rank-one zeros of random bilinear map F_2^a x F_2^b -> F_2^c.
static void part3(int a,int b,int c,int trials,mt19937_64&g){
  vector<long long> hist(12,0); double mean=0;
  for(int t=0;t<trials;t++){
    vector<vector<u64>> T(a,vector<u64>(b));
    for(int i=0;i<a;i++) for(int j=0;j<b;j++) T[i][j]=g()&((1ULL<<c)-1);
    long long Nz=0;
    for(int x=1;x<(1<<a);x++){ vector<u64> M(b,0);
      for(int i=0;i<a;i++) if(x>>i&1) for(int j=0;j<b;j++) M[j]^=T[i][j];
      u64 w=0; int prev=0; // Gray code over y
      for(int s=1;s<(1<<b);s++){ int gy=s^(s>>1); int d=gy^prev; int j=__builtin_ctz(d); w^=M[j]; prev=gy; if(!w) Nz++; } }
    mean+=Nz; hist[min<long long>(Nz,11)]++; }
  double ex=(pow(2,a)-1)*(pow(2,b)-1)/pow(2,c);
  printf("P3 a=%d b=%d c=%d trials=%d mean N %.4f exact mean %.4f\n",a,b,c,trials,mean/trials,ex);
  for(int s=0;s<6;s++){ double po=exp(-ex)*pow(ex,s)/tgamma(s+1);
    printf("   N=%d empirical %.4f Poisson(exact mean) %.4f\n",s,(double)hist[s]/trials,po); }
}

int main(){
  mt19937_64 g(20261218);
  part1(1,2,2); part1(2,2,2); part1(2,2,3);
  part2(2,14,40000,g); part2(3,14,20000,g);
  part3(8,8,14,4000,g); part3(8,8,15,4000,g); part3(8,8,16,4000,g);
  return 0;
}
