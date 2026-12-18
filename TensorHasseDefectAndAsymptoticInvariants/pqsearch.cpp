// search integers P,Q,R>0 coprime-ish with P*Q*(P+Q) = -60*R^3
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <numeric>
int main(){
  long long B=3000;
  for(long long P=-B;P<=B;P++) for(long long Q=-B;Q<=B;Q++){
    if(P==0||Q==0||P+Q==0) continue;
    __int128 v=(__int128)P*Q*(P+Q);
    if(v%60!=0) continue; v/= -60; if(v<=0) continue;
    long long r=llround(cbrt((double)v));
    for(long long t=r-1;t<=r+1;t++) if(t>0 && (__int128)t*t*t==v){
      if(std::gcd(std::gcd(llabs(P),llabs(Q)),t)==1) printf("P=%lld Q=%lld R=%lld\n",P,Q,t);
    }
  }
}
