// Sanity check: largest value of 1/p+1/q+1/r (p<=q<=r in {2,3,...} U {inf}) strictly below 1/3,
// and largest 1/p+1/q strictly below 1/3. Exact rational arithmetic with 64-bit integers.
// Also prints, for each p<=q, the threshold quantity 3/(1-3s) for the best r.
#include <cstdio>
#include <cstdint>
#include <numeric>
typedef long long ll;
struct Q { ll n, d; };
static Q mk(ll n, ll d){ ll g=std::gcd(n,d); return {n/g,d/g}; }
static bool lt(Q a, Q b){ return (__int128)a.n*b.d < (__int128)b.n*a.d; }
int main(){
    Q third = {1,3};
    Q best3 = {0,1}; ll bp=0,bq=0,br=0;
    Q best2 = {0,1}; ll cp=0,cq=0;
    for (ll p=2;p<=400;p++) for (ll q=p;q<=4000;q++){
        Q s2 = mk(q+p, p*q);
        if (lt(s2,third)) { if (lt(best2,s2)) {best2=s2;cp=p;cq=q;} }
        else continue;
        // smallest r>=q with 1/p+1/q+1/r < 1/3 : 1/r < 1/3 - s2 = (s2.d - 3 s2.n)/(3 s2.d)
        ll num = s2.d - 3*s2.n, den = 3*s2.d;   // gap g = num/den > 0, need r > den/num
        ll r = den/num + 1; if (r<q) r=q;
        Q s3 = mk(s2.n*r + s2.d, s2.d*r);
        if (lt(s3,third) && lt(best3,s3)) {best3=s3;bp=p;bq=q;br=r;}
    }
    printf("max 1/p+1/q < 1/3 : %lld/%lld at (%lld,%lld); 1-3s = %lld/%lld\n",best2.n,best2.d,cp,cq,
           mk(best2.d-3*best2.n,best2.d).n, mk(best2.d-3*best2.n,best2.d).d);
    Q g = mk(best3.d-3*best3.n, 3*best3.d);
    printf("max 1/p+1/q+1/r < 1/3 : %lld/%lld at (%lld,%lld,%lld); 1/3-s = %lld/%lld\n",best3.n,best3.d,bp,bq,br,g.n,g.d);
    Q om = mk(best3.d-3*best3.n, best3.d);
    printf("1-3s* = %lld/%lld ; exponent 3/(1-3s*) = %lld/%lld\n", om.n, om.d, mk(3*om.d,om.n).n, mk(3*om.d,om.n).d);
    return 0;
}
