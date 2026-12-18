// Enumeration-only sanity data for the Pillai-region gap principle.
// Lists all perfect powers x^p <= 2^62 with p>=4, x>=2 (as (value, base, exponent)),
// and for every pair x^p != y^q with 1/p+1/q < 1/3 and |x^p - y^q| <= 10^7 reports the pair.
// Also compares log|k| / log max with the proved lower bound exponent (1-3s)/(4-3s).
#include <cstdio>
#include <cmath>
#include <vector>
#include <algorithm>
#include <cstdint>
typedef unsigned long long u64;
struct PP { u64 v; u64 b; int e; };
int main(){
    const u64 LIM = (1ULL<<62);
    std::vector<PP> L;
    for (int e=4;e<=62;e++){
        for (u64 b=2;;b++){
            unsigned __int128 v=1; bool over=false;
            for(int i=0;i<e;i++){ v*=b; if (v>LIM){over=true;break;} }
            if (over) break;
            L.push_back({(u64)v,b,e});
        }
    }
    std::sort(L.begin(),L.end(),[](const PP&a,const PP&c){return a.v<c.v;});
    printf("perfect powers with exponent>=4 up to 2^62: %zu (with multiplicity of representation)\n",L.size());
    long found=0; double worst=1e9;
    for (size_t i=0;i<L.size();i++){
        for (size_t j=i+1;j<L.size();j++){
            u64 k = L[j].v - L[i].v;
            if (k>10000000ULL) break;
            if (k==0) continue;
            int p=L[i].e,q=L[j].e;
            double s=1.0/p+1.0/q;
            if (!(3.0*s<1.0)) continue;   // region 1/p+1/q<1/3 (exact enough for p,q<=62)
            if (p*q - 3*p - 3*q <= 0) continue;
            double M = (double)L[j].v;
            double ratio = std::log((double)k)/std::log(M);
            double bound = (1-3*s)/(4-3*s);
            found++;
            printf("%llu^%d - %llu^%d = %lld   log|k|/logM=%.4f  proved lower exponent=%.4f\n",
                   (unsigned long long)L[j].b,q,(unsigned long long)L[i].b,p,(long long)k,ratio,bound);
            worst=std::min(worst,ratio-bound);
        }
    }
    printf("pairs in region with |k|<=1e7: %ld ; min(ratio - bound) = %.4f\n",found,worst);
    return 0;
}
