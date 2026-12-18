// Sanity checks (enumeration only, not proofs).
// (1) Split identity: OPT(U) = min_{Z subset A} f(A\Z) + h(Z), where B = U\A,
//     F_B = sets meeting B, F_A = sets inside A, f = min cover by F_A, h(Z) = min cover of B u Z by F_B.
// (2) Restriction lemma: inside T_k, variables S=P u (J\Q), T=Q u (L\R), U=R u (I\P) with |P|=|Q|=|R|=m
//     carry exactly the matrix-multiplication support.
#include <bits/stdc++.h>
using namespace std;
const int INF = 1e9;
int popc(unsigned x){ return __builtin_popcount(x); }

int minCover(unsigned target, const vector<unsigned>& fam){ // brute force over subfamilies (small)
    int m = fam.size(), best = INF;
    for (unsigned c = 0; c < (1u<<m); ++c){
        unsigned u = 0; for (int i=0;i<m;++i) if (c>>i&1) u |= fam[i];
        if ((u & target) == target) best = min(best, popc(c));
    }
    return best;
}

int main(){
    mt19937 rng(12345);
    int trials = 0, bad = 0;
    for (int it = 0; it < 3000; ++it){
        int n = 4 + rng()%5, k = 1 + rng()%3, m = 1 + rng()%10;
        vector<unsigned> F;
        for (int i=0;i<m;++i){ unsigned s=0; int sz=1+rng()%k; while(popc(s)<sz) s|=1u<<(rng()%n); F.push_back(s);}
        unsigned U = (1u<<n)-1;
        unsigned Bm = 0; for (int i=0;i<n;++i) if (rng()%2) Bm |= 1u<<i;
        unsigned Am = U & ~Bm;
        vector<unsigned> FA, FB; for (auto s: F) (s & Bm ? FB : FA).push_back(s);
        int opt = minCover(U, F);
        // f via DP over subsets of A
        vector<int> f(1u<<n, INF); f[0]=0;
        for (unsigned Y=1; Y<(1u<<n); ++Y){ if (Y & ~Am) continue; int lo = __builtin_ctz(Y);
            for (auto s: FA) if (s>>lo&1){ int v=f[Y & ~s]; if (v<INF) f[Y]=min(f[Y],1+v);} }
        int split = INF;
        for (unsigned Z = Am;; Z = (Z-1) & Am){
            int a = f[Am & ~Z]; int b = minCover(Bm | Z, FB);
            if (a<INF && b<INF) split = min(split, a+b);
            if (Z==0) break;
        }
        ++trials; if (split != opt) ++bad;
    }
    printf("split identity: %d trials, %d mismatches\n", trials, bad);

    for (int k = 1; k <= 4; ++k){
        int n3 = 3*k; unsigned I=(1u<<k)-1, J=I<<k, L=I<<(2*k);
        long long extra=0, terms=0;
        // all restricted variables over all m
        vector<unsigned> Xv,Yv,Zv;
        for (unsigned P=0;P<(1u<<k);++P) for (unsigned Q=0;Q<(1u<<k);++Q){ if (popc(P)!=popc(Q)) continue;
            Xv.push_back(P | (J & ~(Q<<k)));          // S = P u (J\Q)
            Yv.push_back((P<<k) | (L & ~(Q<<(2*k)))); // T = Q' u (L\R') with (Q',R')=(P,Q)
            Zv.push_back((P<<(2*k)) | (I & ~Q));      // U = R'' u (I\P'') with (R'',P'')=(P,Q)
        }
        // count support triples among restricted variables; MM predicts sum_m C(k,m)^3
        for (auto x: Xv) for (auto y: Yv) for (auto z: Zv){
            if (popc(x)!=k||popc(y)!=k||popc(z)!=k){ extra++; continue; }
            if ((x&y)==0 && (y&z)==0 && (x&z)==0 && (x|y|z)==(1u<<n3)-1) terms++;
        }
        long long pred=0; for(int m=0;m<=k;++m){ long long c=1; for(int i=0;i<m;++i) c=c*(k-i)/(i+1); pred+=c*c*c; }
        printf("k=%d: support triples %lld, MM prediction %lld, wrong-size vars %lld\n", k, terms, pred, extra);
    }
}
