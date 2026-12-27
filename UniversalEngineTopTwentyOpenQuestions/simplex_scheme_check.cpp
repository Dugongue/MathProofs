// Sanity check for the unlabeled scheme for the simplex class H_k (k = 4 exhaustive).
// Points: nonzero vectors of F_2^k, encoded 1..2^k-1. Concept f_a(x) = parity(a & x).
// Scheme: positives P of the sample; T = greedy basis of P in increasing point order;
// reconstruction = indicator of aff(T) = sums of odd-size subsets of T.
// Checks: (1) consistency on every realizable sample, (2) |T| <= k,
// (3) stability: for every S' with T subset S' subset S (same labels), kappa(S') == kappa(S).
// Build: g++ -O2 -std=c++17 simplex_scheme_check.cpp -o simplex_scheme_check
#include <cstdio>
#include <vector>
#include <cstdint>
#include <cstdlib>
using namespace std;
static int K, NP;
static inline int par(unsigned x){ return __builtin_popcount(x)&1; }
// kappa: given positive point mask (bitmask over points 1..NP, bit p-1), return T mask
static uint32_t kappa(uint32_t pos){
    // greedy basis in increasing order, using an F_2 elimination basis
    int piv[8]={0}; uint32_t T=0;
    for(int p=1;p<=NP;p++) if(pos>>(p-1)&1){
        int v=p;
        for(int b=K-1;b>=0;b--) if(v>>b&1){ if(piv[b]) v^=piv[b]; else { piv[b]=v; T|=1u<<(p-1); break; } }
    }
    return T;
}
static uint32_t affmask(uint32_t T){
    vector<int> pts; for(int p=1;p<=NP;p++) if(T>>(p-1)&1) pts.push_back(p);
    uint32_t m=0; int t=pts.size();
    for(int s=1;s<(1<<t);s++) if(__builtin_popcount(s)&1){ int v=0; for(int i=0;i<t;i++) if(s>>i&1) v^=pts[i]; m|=1u<<(v-1); }
    return m;
}
int main(int argc,char**argv){
    K = argc>1?atoi(argv[1]):4; NP=(1<<K)-1;
    long long samples=0, bad=0, maxT=0, stabChecks=0, stabBad=0;
    uint32_t full=(NP==32?0xffffffffu:((1u<<NP)-1));
    for(int a=0;a<(1<<K);a++){
        uint32_t fa=0; for(int p=1;p<=NP;p++) if(par(a&p)) fa|=1u<<(p-1);
        for(uint32_t Y=0;Y<=full;Y++){
            samples++;
            uint32_t pos=Y&fa;
            uint32_t T=kappa(pos);
            int tsz=__builtin_popcount(T); if(tsz>maxT) maxT=tsz;
            uint32_t R=affmask(T);
            if(((R^fa)&Y)!=0) bad++;
            // stability: S' = T plus any subset of Y\T
            uint32_t rest=Y&~T;
            for(uint32_t sub=rest;;sub=(sub-1)&rest){
                uint32_t Sp=T|sub; stabChecks++;
                if(kappa(Sp&fa)!=T) stabBad++;
                if(sub==0) break;
            }
            if(Y==full) break;
        }
    }
    printf("k=%d samples=%lld inconsistent=%lld max|T|=%lld stability_checks=%lld unstable=%lld\n",K,samples,bad,maxT,stabChecks,stabBad);
}
