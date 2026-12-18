// min side-product ratio over rectangle triples (row counts a,b,c | n) with BRV R(a,b,c)<0
#include <cstdio>
#include <vector>
#include <numeric>
#include <algorithm>
#include <cstdlib>
typedef long long ll;

int main(int argc,char**argv){ int N=atoi(argv[1]); double best=1e9; 
 std::vector<std::pair<double,std::vector<ll>>> rec;
 for(ll n=2;n<=N;n++){ std::vector<ll> D; for(ll d=1;d<=n;d++) if(n%d==0) D.push_back(d);
  for(ll a:D)for(ll b:D)for(ll c:D){ if(a>b||b>c) continue;
   ll r=a*b*c-a*a-b*b-c*c+std::gcd(a,b)*std::gcd(a,b)+std::gcd(a,c)*std::gcd(a,c)+std::gcd(b,c)*std::gcd(b,c)-std::gcd(std::gcd(a,b),c)*std::gcd(std::gcd(a,b),c);
   if(r>=0) continue;
   double ratio=(double)std::max(a,n/a)*std::max(b,n/b)*std::max(c,n/c)/((double)n*n);
   if(ratio<best-1e-12){best=ratio; printf("n=%lld rows=(%lld,%lld,%lld) R=%lld ratio=%.5f\n",n,a,b,c,r,ratio);} }
 } }
