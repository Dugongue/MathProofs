// Enumeration only: v_p of S_p(k) = [x^{2k-1}](1-x)^{p-1}(1-x^2)^{u-1-(p-1)/2} for all k (histogram).
// v_p(S_p(k)) for all k, u given, prime p | u. Computed mod p^E (E chosen so p^E < 3e9). Usage: vpall p u
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
int main(int argc,char**argv){ ll p=atoll(argv[1]), u=atoll(argv[2]); ll m=1; int E=0; while(m*p<3000000000LL){m*=p;E++;}
 ll c=(p-1)/2, J=u-1-c, D=2*u; vector<ll> a(D+1,0); a[0]=1;
 for(ll i=0;i<p-1;i++) for(ll d=D;d>=1;d--) a[d]=((a[d]-a[d-1])%m+m)%m;
 for(ll i=0;i<J;i++) for(ll d=D;d>=2;d--) a[d]=((a[d]-a[d-2])%m+m)%m;
 map<int,int> hist; for(ll k=1;k<=u-1;k++){ ll s=a[2*k-1]; int v=0; while(v<E && s%p==0){s/=p;v++;} hist[v]++; if(v>=E) printf("k=%lld v>=%d\n",k,E);} 
 printf("p=%lld u=%lld E=%d hist:",p,u,E); for(auto [v,n]:hist) printf(" v%d:%d",v,n); printf("\n"); }
