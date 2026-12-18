// Enumeration-only sanity data for the Erdos-Woods results.
// (1) Checks the polynomial identity (y+2)^3 (y+6) = y (y+4)^3 + 16 (y+3) for y up to 10^5 (exact).
// (2) For all 1 <= x < y <= N (N = 2*10^6 by default) counts pairs with
//     rad(x+i) = rad(y+i) for i = 0,1   (k=2: infinitely many expected, e.g. x=2^n-2),
//     for i = 0,1,2 (k=3), for i in {0,2,3,4,6} (five-position pattern), and for i = 0..6 (k=7).
// Method: sieve radicals up to N+7, bucket integers by radical, test pairs in each bucket.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <unordered_map>
#include <cstdint>
typedef long long ll;
int main(int argc,char**argv){
    for (ll y=1;y<=100000;y++){
        __int128 L=(__int128)(y+2)*(y+2)*(y+2)*(y+6);
        __int128 R=(__int128)y*(y+4)*(y+4)*(y+4)+16*(__int128)(y+3);
        if (L!=R){ printf("identity FAILS at y=%lld\n",y); return 1; }
    }
    printf("identity verified for 1<=y<=1e5\n");
    ll N = argc>1? atoll(argv[1]) : 2000000;
    std::vector<ll> rad(N+8,1);
    for (ll p=2;p<=N+7;p++) if (rad[p]==1){ for (ll m=p;m<=N+7;m+=p) rad[m]*=p; }
    // rad[p]==1 test for primality works because rad of a composite gets multiplied before reaching it
    std::unordered_map<ll,std::vector<ll>> bucket; bucket.reserve(N);
    for (ll n=1;n<=N;n++) bucket[rad[n]].push_back(n);
    ll c2=0,c3=0,c5=0,c7=0; ll ex2=0, ex3x=0, ex3y=0;
    int pat5[5]={0,2,3,4,6};
    for (auto& kv: bucket){
        auto& v=kv.second; if (v.size()<2) continue;
        for (size_t a=0;a<v.size();a++) for (size_t b=a+1;b<v.size();b++){
            ll x=v[a], y=v[b];
            bool k2 = rad[x+1]==rad[y+1];
            if (k2){ c2++; if(!ex2) ex2=x; }
            if (k2 && rad[x+2]==rad[y+2]){ c3++; ex3x=x; ex3y=y; }
            bool p5=true; for(int t=0;t<5;t++) if (rad[x+pat5[t]]!=rad[y+pat5[t]]) {p5=false;break;}
            if (p5) c5++;
            bool k7=true; for(int t=0;t<7;t++) if (rad[x+t]!=rad[y+t]) {k7=false;break;}
            if (k7) c7++;
        }
    }
    printf("N=%lld: pairs with k=2: %lld (first x found %lld); k=3: %lld; pattern {0,2,3,4,6}: %lld; k=7: %lld\n",
           N,c2,ex2,c3,c5,c7);
    if (c3) printf("example k=3: x=%lld y=%lld\n",ex3x,ex3y);
    return 0;
}
