// Sanity check for Lemma 3 of REPORT.md (not a proof; the lemma is proved by hand).
// E[2] = F_2^2, points encoded 0..3 (0 = O). A map is an affine map Q -> B Q + tau.
// For each linear B: does there exist an order-2 subgroup H = {0,h} and h' != h
// with (B + tau)^{-1}(H) = {0,h'} for some tau?  Expect: yes iff B is not scalar,
// and tau never matters (tau = 0 suffices whenever some tau works).
#include <cstdio>
int apply(int B, int q) { // B encoded as 4 bits: column images of e1=1, e2=2
    int c1 = B & 3, c2 = (B >> 2) & 3;
    return ((q & 1) ? c1 : 0) ^ ((q & 2) ? c2 : 0);
}
int main() {
    int bad = 0;
    for (int B = 0; B < 16; ++B) {
        bool scalar = (B == 0) || (B == (1 | (2 << 2)));
        bool anyTau = false, tau0 = false;
        for (int tau = 0; tau < 4; ++tau)
            for (int h = 1; h < 4; ++h) {
                int pre = 0;  // bitmask of preimage of {0,h}
                for (int q = 0; q < 4; ++q) {
                    int v = apply(B, q) ^ tau;
                    if (v == 0 || v == h) pre |= 1 << q;
                }
                for (int h2 = 1; h2 < 4; ++h2)
                    if (h2 != h && pre == ((1 << 0) | (1 << h2))) {
                        anyTau = true;
                        if (tau == 0) tau0 = true;
                    }
            }
        if (anyTau != !scalar || anyTau != tau0) ++bad;
        printf("B=%2d scalar=%d works=%d works_with_tau0=%d\n", B, scalar, anyTau, tau0);
    }
    printf("mismatches: %d\n", bad);
    return bad;
}
