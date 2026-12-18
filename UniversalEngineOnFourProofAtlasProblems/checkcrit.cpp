// Checks the two congruences used in Theorem 1(d) against direct evaluation, for odd u <= U:
// (M_p) for prime p | u, I = p: S_p(k) == +-C(u/p-1, floor(Q/2)) * F_s (mod p), e = 2k-1 = pQ+s,
//       F_s = (-1)^{floor(s/2)} C((p-3)/2, floor(s/2)) for s <= p-2, F_{p-1} = 0.  We check: S != 0 mod p
//       exactly when the criterion says so.
// (M_4) for prime power I | u: S_I(k) == 2c*C(u-2,k-1) (mod 4), c = (I-1)/2.
#include <bits/stdc++.h>
using namespace std;
int U; vector<vector<unsigned char>> pas; // Pascal mod m
void build(int m,int N){pas.assign(N+1,vector<unsigned char>(N+1,0)); for(int a=0;a<=N;a++){pas[a][0]=1%m; for(int b=1;b<=a;b++) pas[a][b]=(pas[a-1][b-1]+(b<=a-1?pas[a-1][b]:0))%m;}}
int Cm(int a,int b){ if(b<0||b>a||a<0) return 0; return pas[a][b]; }
int Smod(int u,int I,int k,int m){ int J=(2*u-1-I)/2, e=2*k-1; long s=0; for(int i=1;i<=I-1&&i<=e;i+=2){int j=(e-i)/2; long t=(long)Cm(I-1,i)*Cm(J,j)%m; if((i+j)&1) t=(m-t)%m; s=(s+t)%m;} return (int)s; }
bool lucasNZ(long a,long b,long p){ if(b<0||b>a) return false; while(a||b){ if(b%p>a%p) return false; a/=p;b/=p;} return true;}
int main(int argc,char**argv){ U=atoi(argv[1]); int N=2*U+5; long bad=0, checks=0;
 build(4,N);
 for(int u=3;u<=U;u+=2){ int t=u; vector<int> pp; for(int p=3;p<=t;p+=2) if(t%p==0){int q=1; while(t%p==0){t/=p;q*=p;pp.push_back(q);}}
  for(int I:pp) for(int k=1;k<=u-1;k++){ int c=(I-1)/2; int pred=(2*c*(lucasNZ(u-2,k-1,2)?1:0))%4; checks++; if(Smod(u,I,k,4)!=pred){bad++; if(bad<10)printf("M4 mismatch u=%d I=%d k=%d\n",u,I,k);} } }
 // mod p checks, Pascal mod p per prime (small primes only to bound memory)
 for(int p=3;p<=97;p+=2){ bool pr=true; for(int d=3;d*d<=p;d+=2) if(p%d==0) pr=false; if(!pr) continue; build(p,N);
  for(int u=p;u<=U;u+=2*p){ for(int k=1;k<=u-1;k++){ int e=2*k-1,s=e%p,Q=e/p; bool predNZ=(s!=p-1)&&lucasNZ(u/p-1,Q/2,p); checks++;
     if((Smod(u,p,k,p)!=0)!=predNZ){bad++; if(bad<10)printf("Mp mismatch p=%d u=%d k=%d\n",p,u,k);} } } }
 printf("checks=%ld mismatches=%ld\n",checks,bad);}
