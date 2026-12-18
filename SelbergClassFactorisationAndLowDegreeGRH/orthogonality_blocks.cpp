// Sanity check only: block endpoints b_s for consecutive prime blocks with
// sum_{p in block} 1/p >= 1 (first prime > Y0), and the defect m_s - 1.
// Also a toy run of the effective first-moment (greedy conditional expectation)
// procedure on random clopen events E_l of measure <= 2^{-l-2}.
#include <cstdio>
#include <vector>
#include <cmath>
#include <cstdint>
#include <random>
int main(){
    const uint64_t LIM = 200000000ULL;
    std::vector<bool> comp(LIM+1,false);
    for(uint64_t i=2;i*i<=LIM;i++) if(!comp[i]) for(uint64_t j=i*i;j<=LIM;j+=i) comp[j]=true;
    const uint64_t Y0 = 100; // illustrative start
    long double acc=0; uint64_t start=Y0; int s=0;
    for(uint64_t p=Y0+1;p<=LIM;p++){ if(comp[p]) continue; acc+=1.0L/p;
        if(acc>=1.0L){ s++; printf("block %d: (%llu, %llu], mass-1 = %.3Le, 1/b_{s-1} = %.3Le\n",s,(unsigned long long)start,(unsigned long long)p,acc-1.0L,1.0L/start); acc=0; start=p; } }
    printf("partial block after %llu has mass %.6Lf\n",(unsigned long long)start,acc);
    // toy derandomisation: events E_l on bits; E_l = {x : x restricted to window W_l equals pattern P_l}
    std::mt19937_64 rng(12345);
    const int Lmax=40, nbits=2*Lmax+10;
    std::vector<std::vector<int>> win(Lmax), pat(Lmax);
    for(int l=0;l<Lmax;l++){ int w=l+2; // measure 2^{-(l+2)}
        for(int k=0;k<w;k++){ win[l].push_back(rng()% (l+w+2)); pat[l].push_back(rng()&1);} }
    std::vector<int> x(nbits,-1);
    auto cond=[&](int l){ // conditional prob of E_l given fixed bits (windows may repeat bits)
        // count consistent: windows may contain repeated index -> check consistency
        int freeb=0; std::vector<int> seen(nbits,-1);
        for(size_t k=0;k<win[l].size();k++){ int i=win[l][k], b=pat[l][k];
            if(x[i]>=0){ if(x[i]!=b) return 0.0L; }
            else { if(seen[i]>=0){ if(seen[i]!=b) return 0.0L; } else {seen[i]=b; freeb++;} } }
        return powl(0.5L,freeb); };
    for(int i=0;i<nbits;i++){ long double best=1e9; int bb=0;
        for(int b=0;b<2;b++){ x[i]=b; long double ph=0; for(int l=0;l<Lmax;l++) ph+=cond(l); if(ph<best){best=ph;bb=b;} }
        x[i]=bb; }
    int bad=0; for(int l=0;l<Lmax;l++) if(cond(l)>0.5L) bad++;
    long double phi=0; for(int l=0;l<Lmax;l++) phi+=cond(l);
    printf("toy greedy: final estimator %.3Lf, events hit %d of %d\n",phi,bad,Lmax);
}
