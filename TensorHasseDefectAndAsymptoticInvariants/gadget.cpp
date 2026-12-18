// Sanity: for odd primes p != 17 up to 2000, count smooth affine F_p-points of 2u^2 = v^4 - 17.
#include <cstdio>
int main(){
  int bad=0, checked=0;
  for(int p=3;p<2000;p++){
    bool pr=true; for(int d=2;d*d<=p;d++) if(p%d==0){pr=false;break;}
    if(!pr||p==17) continue;
    int smooth=0;
    for(long long u=0;u<p;u++) for(long long v=0;v<p;v++){
      long long lhs=(2*u*u)%p, rhs=((v*v%p)*(v*v%p)-17)%p; rhs=(rhs+p)%p;
      if(lhs!=rhs) continue;
      bool sing = (4*u%p==0) && ((4*v%p*v%p*v)%p==0);
      if(!sing) smooth++;
    }
    checked++; if(smooth==0){bad++; printf("no smooth point mod %d\n",p);}
  }
  printf("checked %d primes, failures %d\n",checked,bad);
}
