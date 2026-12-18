// Sanity check: zeta_F(-1) for F = Q(sqrt p), via zeta_F(-1) = B_{2,chi_D}/24,
// B_{2,chi} = D * sum_{a=1}^{D} chi(a) (a^2/D^2 - a/D + 1/6) = (1/D) sum chi(a) a^2 - sum chi(a) a.
// chi_D = Kronecker symbol (D/.), D = fundamental discriminant of Q(sqrt p).
#include <cstdio>
#include <cstdlib>
long long kron(long long D,long long a){ // Kronecker symbol (D/a), a>0
  long long r=1; 
  while(a%2==0){a/=2; long long m=((D%8)+8)%8; if(m==3||m==5) r=-r; else if(m==0||m==2||m==4||m==6) return 0;}
  // Jacobi (D/a) for odd a
  long long x=((D%a)+a)%a, n=a; if(n==1) return r;
  while(x){ while(x%2==0){x/=2; long long m=n%8; if(m==3||m==5) r=-r;} long long t=x;x=n;n=t; if(x%4==3&&n%4==3) r=-r; x%=n;}
  return n==1? r:0;
}
bool prime(long long n){if(n<2)return false;for(long long d=2;d*d<=n;d++)if(n%d==0)return false;return true;}
int main(){
  for(long long p=2;p<200;p++){ if(!prime(p)) continue;
    long long D = (p==2)?8:((p%4==1)?p:4*p);
    long long s2=0,s1=0; for(long long a=1;a<=D;a++){long long c=kron(D,a); s2+=c*a*a; s1+=c*a;}
    // B2 = s2/D - s1 ; zeta = B2/24
    double z = ((double)s2/D - s1)/24.0;
    printf("p=%lld D=%lld zeta_F(-1)=%.6f  %s\n",p,D,z, (z>4||z<-4)?">4":"");
  }
}
