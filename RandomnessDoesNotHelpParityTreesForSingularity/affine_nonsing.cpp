// Largest linear subspace W of M_n(F_2) such that I + w is invertible for every w in W
// (equivalently: largest affine subspace of nonsingular matrices, translated to pass through I).
// Exhaustive backtracking with coset-count pruning. Usage: affine_nonsing n target
// Prints the largest dimension found and whether a subspace of dimension >= target exists.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <algorithm>
using namespace std;
int n, N; uint32_t SZ;
vector<uint8_t> G;
bool invertible(uint32_t x){ // rows of n bits
    uint32_t r[8]; for(int i=0;i<n;i++) r[i]=(x>>(n*i))&((1u<<n)-1);
    int rank=0;
    for(int c=0;c<n;c++){
        int p=-1; for(int i=rank;i<n;i++) if(r[i]>>c&1){p=i;break;}
        if(p<0) return false;
        swap(r[p],r[rank]);
        for(int i=0;i<n;i++) if(i!=rank && (r[i]>>c&1)) r[i]^=r[rank];
        rank++;
    }
    return true;
}
int best=0, target; long long nodes=0;
vector<uint32_t> basis;
// full: list of x with x+span subset G, stored as sorted vector (it is a union of cosets of span)
void rec(const vector<uint32_t>& full, int k, uint32_t last){
    nodes++;
    if(k>best){ best=k; printf("dim %d basis:",k); for(auto b:basis) printf(" %x",b); printf("\n"); fflush(stdout);}
    if(best>=target) return;
    // cosets count
    size_t cos = full.size()>>k;
    int extra=0; while((size_t(1)<<(extra+1))<=cos) extra++;
    if(k+extra<=best) return;
    vector<uint8_t> in(SZ,0); for(auto x:full) in[x]=1;
    for(auto b: full){
        if(b<=last) continue;
        // require b minimal in its coset b+span (so each coset is tried once)
        bool minimal=true;
        // span elements: enumerate
        int kk=basis.size();
        for(uint32_t m=1;m<(1u<<kk);m++){ uint32_t s=0; for(int j=0;j<kk;j++) if(m>>j&1) s^=basis[j]; if((b^s)<b){minimal=false;break;} }
        if(!minimal) continue;
        vector<uint32_t> nf; nf.reserve(full.size());
        for(auto x: full) if(in[x^b]) nf.push_back(x);
        basis.push_back(b);
        rec(nf,k+1,b);
        basis.pop_back();
        if(best>=target) return;
    }
}
int main(int argc,char**argv){
    n=atoi(argv[1]); target=atoi(argv[2]); N=n*n; SZ=1u<<N;
    G.assign(SZ,0);
    uint32_t I=0; for(int i=0;i<n;i++) I|=1u<<(n*i+i);
    vector<uint32_t> full;
    for(uint32_t x=0;x<SZ;x++) if(invertible(x^I)) full.push_back(x);
    printf("n=%d |G|=%zu\n",n,full.size());
    rec(full,0,0);
    printf("max dim found %d (target %d) nodes %lld\n",best,target,nodes);
}
