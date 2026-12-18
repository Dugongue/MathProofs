// Search for three-term polynomial identities  alpha*U(y) + beta*V(y) = gamma*W(y)
// where U, V, W are products of shifts (y+i)^e with i in a window [0,K), pairwise disjoint
// index sets, W may be the constant 1, and max(deg U, deg V, deg W) = D >= 4.
// U, V, W must be linearly dependent over Q (rank of the 3 coefficient vectors <= 2).
// Prints the first identities found for the smallest window K.
#include <cstdio>
#include <vector>
#include <cstdint>
#include <cstdlib>
typedef __int128 i128;
typedef long long ll;
static std::vector<i128> polyOf(const int* assign, const int* expo, int K, int which){
    std::vector<i128> p(1,1);
    for (int i=0;i<K;i++) if (assign[i]==which){
        for (int t=0;t<expo[i];t++){
            std::vector<i128> q(p.size()+1,0);
            for (size_t j=0;j<p.size();j++){ q[j+1]+=p[j]; q[j]+=p[j]*(i128)i; }
            p=q;
        }
    }
    return p;
}
static bool dependent(std::vector<i128> a, std::vector<i128> b, std::vector<i128> c){
    size_t n = std::max(a.size(),std::max(b.size(),c.size()));
    a.resize(n,0); b.resize(n,0); c.resize(n,0);
    // rank<=2 iff all 3x3 minors vanish; use long double guard on int128 (coeffs small)
    for (size_t i=0;i<n;i++) for (size_t j=i+1;j<n;j++) for (size_t k=j+1;k<n;k++){
        i128 d = a[i]*(b[j]*c[k]-b[k]*c[j]) - a[j]*(b[i]*c[k]-b[k]*c[i]) + a[k]*(b[i]*c[j]-b[j]*c[i]);
        if (d!=0) return false;
    }
    return true;
}
static void prt(const std::vector<i128>& p){ for (size_t i=0;i<p.size();i++) printf("%lld ",(ll)p[i]); }
int main(int argc,char**argv){
    int Kmax = argc>1?atoi(argv[1]):9;
    int Emax = argc>2?atoi(argv[2]):4;
    int Dmax = argc>3?atoi(argv[3]):6;
    for (int K=4;K<=Kmax;K++){
        long found=0;
        int assign[16], expo[16];
        // enumerate: each index i in {0..K-1}: state 0 = unused, or (which in 1..3, e in 1..Emax)
        int S = 1 + 3*Emax;
        long total=1; for(int i=0;i<K;i++) total*=S;
        for (long code=0; code<total; code++){
            long c=code; int dU=0,dV=0,dW=0;
            for (int i=0;i<K;i++){ int st=c%S; c/=S; if(st==0){assign[i]=0;expo[i]=0;} else {assign[i]=1+(st-1)/Emax; expo[i]=1+(st-1)%Emax;}
                if(assign[i]==1)dU+=expo[i]; if(assign[i]==2)dV+=expo[i]; if(assign[i]==3)dW+=expo[i]; }
            // index 0 must be used (window starts at 0), index K-1 used
            if (assign[0]==0 || assign[K-1]==0) continue;
            int D = std::max(dU,std::max(dV,dW));
            if (D<4 || D>Dmax) continue;
            if (dU<dV) continue;            // symmetry U<->V
            if (dU==0||dV==0) continue;
            auto U=polyOf(assign,expo,K,1), V=polyOf(assign,expo,K,2), W=polyOf(assign,expo,K,3);
            if (dependent(U,V,W)){
                found++;
                if (found<=6){
                    printf("K=%d D=%d  U:",K,D); for(int i=0;i<K;i++) if(assign[i]==1) printf("(y+%d)^%d",i,expo[i]);
                    printf("  V:"); for(int i=0;i<K;i++) if(assign[i]==2) printf("(y+%d)^%d",i,expo[i]);
                    printf("  W:"); bool any=false; for(int i=0;i<K;i++) if(assign[i]==3){any=true; printf("(y+%d)^%d",i,expo[i]);} if(!any) printf("1");
                    printf("\n   U="); prt(U); printf(" V="); prt(V); printf(" W="); prt(W); printf("\n");
                }
            }
        }
        printf("K=%d: %ld identities with 4<=D<=%d\n",K,found,Dmax);
        fflush(stdout);
        if (found>0) break;
    }
    return 0;
}
