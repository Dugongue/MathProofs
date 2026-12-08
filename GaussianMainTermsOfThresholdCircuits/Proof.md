# Gaussian main terms of threshold circuits: the Boolean circle method, its main term, and the regularity recursion

Status: written proof, not independently audited. Informal mathematics only.

Notation. A threshold gate on z ∈ R^r is [w·z ≥ θ] with integer weights. A threshold circuit of depth d and size s on inputs x ∈ {0,1}^n has s gates in d layers; the bottom layer reads x. acc(C) = Pr_{x uniform}[C(x) = 1]. CAPP(±ε) asks for a number within ε of acc(C). For a bottom-layer form a·x the regularity parameter is τ(a) = max_i |a_i| / ‖a‖₂; τ(a) ≥ n^{−1/2}, with equality exactly when all |a_i| are equal. In the invariance-principle literature small τ plays the role that high rank plays in the circle method.

## 1. The circle method on the Boolean cube, and its main term

**Proposition 1 (exact identity; KNOWN, folklore).** Let A ∈ Z^{k×n} have columns a_1, …, a_n and entries of absolute value ≤ W, and let M > 2nW. For any h on the box [−nW, nW]^k ∩ Z^k,

  Σ_{x∈{0,1}^n} h(Ax) = M^{−k} Σ_{ξ ∈ (Z/M)^k} ĥ(ξ) Π_{i=1}^n (1 + e(⟨ξ, a_i⟩/M)),  ĥ(ξ) = Σ_t h(t) e(−⟨ξ, t⟩/M).

*Proof.* Ax lies in the box, whose points are distinct modulo M, so Σ_x h(Ax) = Σ_t h(t) #{x : Ax ≡ t mod M}; expand the indicator of the congruence in additive characters and use Σ_x e(⟨ξ, Ax⟩/M) = Π_i (1 + e(⟨ξ, a_i⟩/M)). ∎

For a circuit g ∘ THR_k (any top function g of k bottom threshold gates) take h(t) = g([t_1 ≥ θ_1], …, [t_k ≥ θ_k]). Evaluating the identity costs Õ(M^k (nk + size(g))), the same as dynamic programming over the vector of partial sums. This is a nontrivial deterministic #SAT algorithm exactly when k log M ≤ n − ω(log n), that is for o(n / log n) bottom gates of polynomial weight. This is the only count we obtain by the method, and it is KNOWN in its dynamic-programming form. It is far below the depth-2 frontier: Tamaki (ECCC 2016) and Alman–Chan–Williams (FOCS 2016) give satisfiability algorithms for THR∘THR with n^{2−ε} gates, and Chen–Tal–Wang (ECCC TR26-039, STOC 2026) give a deterministic 2^{n − n^{Ω(ε)}} CAPP algorithm for the XOR of two THR∘THR circuits of size n^{2.5−ε}, which yields an E^NP lower bound against n^{2.5−ε}-size THR∘THR.

**The main term.** Near ξ = 0 write θ_i = ⟨ξ, a_i⟩/M. Then 1 + e(θ_i) = 2e(θ_i/2)cos(πθ_i) ≈ 2 exp(πiθ_i − π²θ_i²/2), so the contribution of the major arc at 0 is 2^n times the expectation of h under the Gaussian with mean A(½,…,½) and covariance AA^T/4, discretised to the lattice. This Gaussian is the law of A(½·1 + ½g) with g ~ N(0, I_n). The other major arcs (ξ/M near rationals with small denominator) are the arithmetic corrections and play the part of the singular series. We therefore define the **Gaussian main term** (the singular integral) of a threshold circuit C by

  M_G(C) = Pr_{g∼N(0,I_n)}[ C^ℝ(½·1 + ½g) = 1 ],

where C^ℝ evaluates the bottom threshold gates on real inputs and the upper gates as usual. This is exactly the quantity that the invariance principle compares with acc(C) for regular circuits (Mossel–O'Donnell–Oleszkiewicz; Harsha–Klivans–Meka; Gopalan–O'Donnell–Wu–Zuckerman). The programme under test hoped that (a) for "high-rank" circuits M_G(C) ≈ acc(C), and (b) M_G(C) is cheap to compute.

## 2. The main term is the original problem one layer down

**Theorem 2 (PROVED).** Let D be a threshold circuit of depth d and size s on n inputs.

(a) *Sign gadget.* Let D_sign = D ∘ ([x_1 ≥ ½], …, [x_n ≥ ½]), of depth d + 1 and size s + n. Then D_sign = D on {0,1}^n, and M_G(D_sign) = acc(D) = acc(D_sign) exactly. The same holds with N(0, I) replaced by any product measure whose coordinates are symmetric about ½ and have no atom at ½ (for instance the uniform measure on a box centred at (½, …, ½), which is the real density of the Diophantine picture).

(b) *Hadamard gadget, maximally regular.* Let n be a power of 2 and H the Sylvester–Hadamard matrix of order n (entries ±1, HH^T = nI). Let D_had = D ∘ (b_1, …, b_n) with b_j = [Σ_i H_{ji} x_i ≥ ½ Σ_i H_{ji}]. Then D_had has depth d + 1 and size s + n, every bottom gate has weights ±1 and so the minimum possible regularity parameter τ = n^{−1/2}, and M_G(D_had) = acc(D).

*Proof.* (a) On Boolean x, [x_i ≥ ½] = x_i. Under the Gaussian, the bits [½ + ½g_i ≥ ½] = [g_i ≥ 0] are independent and uniform on {0,1}, so the bottom layer outputs a uniform point of {0,1}^n and the rest of the circuit is D. The same argument applies to any symmetric atomless product measure.

(b) Substituting y = ½·1 + ½g, the j-th bottom gate fires iff Σ_i H_{ji} y_i − ½Σ_i H_{ji} = ½(Hg)_j ≥ 0. The vector Hg is Gaussian with covariance HH^T = nI, so its coordinates are independent N(0, n). Hence (b_1, …, b_n) is uniform on {0,1}^n (ties have probability 0), and M_G(D_had) = acc(D). ∎

**Corollary 3 (PROVED).** For every d ≥ 1: an algorithm that computes M_G(E) within ±ε for every depth-(d+1) threshold circuit E of size s + n whose bottom layer consists of n gates with ±1 weights (the "highest-rank" bottom layer possible) runs in time T yields CAPP(±ε) for every depth-d threshold circuit of size s on n inputs, n a power of 2, in time T + poly(n, s). With the sign gadget the same holds for general n, at the price of the most irregular bottom layer.

Consequences.

1. *Main-term evaluation is not cheap.* For TC⁰ as a whole (all constant depths), computing the singular integral in 2^n/n^{ω(1)} time implies TC⁰-CAPP in 2^n/n^{ω(1)} time (on n = 2^j inputs), which is the very algorithm the algorithms-to-lower-bounds engine asks for. The main term carries the whole problem, with depth shifted by one.
2. *Error control is not the bottleneck.* On D_sign the main term has error exactly 0, and computing it is CAPP for D. So in the circle-method picture the difficulty cannot be confined to the minor arcs or to low-rank pieces.
3. *Regularity does not help the main term.* D_had has the most regular bottom layer that exists, and its main term is CAPP for D. "High rank ⟹ the main term is accurate" (which we do not claim for D_had) would not make the main term computable.
4. *Where it bites.* For d = 1 the reduction is empty (CAPP for one threshold gate of polynomial weight is exact by Proposition 1). For d = 2 it says: computing the Gaussian main term of polynomial-size depth-3 threshold circuits with a ±1 bottom layer is at least as hard as deterministic CAPP for polynomial-size THR∘THR, which is the current frontier (n^{2.5−ε} gates, Chen–Tal–Wang). The Gaussian main term of polynomial-size depth-2 circuits is not covered and is left open.

## 3. The rank dichotomy in the Boolean regime is the known regularity–invariance method

Translated to the cube, step 4 of the programme ("high rank equidistributes, low rank recurses") is the regularity-lemma plus invariance-principle method for derandomising threshold-type functions. The correspondences are exact: main term ↔ Gaussian probability M_G; Birch/Schmidt rank ↔ regularity τ (no heavy coordinate); "low rank ⟹ fewer effective variables, recurse" ↔ restricting the head variables up to the critical index. What is KNOWN:

| Class | Deterministic approximate counting / PRG | Source |
|---|---|---|
| single halfspace | PRG seed O(log n · polylog(1/ε)) (Meka–Zuckerman); bounded independence fools regular halfspaces; critical-index regularity lemma | Servedio 2007; Diakonikolas–Gopalan–Jaiswal–Servedio–Viola 2010; Meka–Zuckerman 2010 |
| degree-d PTF, fixed d | deterministic poly(n^d)·O_{d,ε}(1) counting via the PTF regularity lemma + invariance (Gaussian case first, then transfer) | Diakonikolas–Servedio–Tan–Wan 2010; Mossel–O'Donnell–Oleszkiewicz 2010; De–Servedio STOC 2014 |
| functions of k halfspaces | PRG seed linear in k (O(k log(k/ε)) + log n type) | Gopalan–O'Donnell–Wu–Zuckerman 2010 |
| intersections of m halfspaces (polytopes) | PRG seed polylog(m)·log n; deterministic quasi-polynomial counting for {0,1}-integer programs | Harsha–Klivans–Meka 2010; O'Donnell–Servedio–Tan STOC 2019 / J. ACM 2022 |
| THR∘THR, poly size, general top | none by this method; the frontier is Chen–Tal–Wang's n^{2.5−ε} CAPP | — |

So the programme, carried out in the Boolean regime, reproduces this literature, and its reach is the reach of the invariance principle: few gates, AND-type tops, or a single low-degree polynomial. For encodings that put x_i² − x_i into the span of the system, every leaf of a rank-branching recursion must fix every input, so the recursion has at least #SAT leaves (proved in a companion package in this repository).

**The F_p route.** If the circuit is first turned into polynomials over F_p and polynomial regularity (Green–Tao; Kaufman–Lovett; Bhowmick–Lovett; Milićević; algorithmic versions by Bhattacharyya and coauthors) is used to count, the degree is the obstacle, not the regularity constants. By Smolensky, a degree-d polynomial over F_p agrees with MAJ_n on at most a ½ + O(d/√n) fraction of inputs. Already one majority gate therefore needs degree ≥ c√n to be represented within error 1/10, so CAPP through F_p polynomials must handle degree Ω(√n). The known equidistribution results stop near degree log n: Viola's generator (the sum of d small-bias generators fools degree-d polynomials over F_2, seed O(d log n + d2^d log(1/ε))) and Bogdanov–Viola and Lovett before it are nontrivial only for d ≤ c log n, and correlation bounds against explicit functions for d ≥ log n are a well-known open problem. The F_p version would need to go from degree log n to degree √n. This is the same degree barrier that separates AC⁰[p] from TC⁰, so the F_p arithmetisation is the wrong one for TC⁰. The integer (threshold) arithmetisation of §1 avoids it, and there Theorem 2 applies.

## 4. Exact statement of what the circle method plus regularity can and cannot count

Can (KNOWN): exact counts for functions of o(n/log n) threshold gates of polynomial weight (Prop. 1); deterministic approximate counts for single low-degree PTFs, functions of few halfspaces, and polytopes (§3 table).

Cannot (PROVED here, or in the companion package BirchIrreducibilityOfCircuitEncodings):
- in the Diophantine regime B → ∞, no applicable theorem sees Booleanness imposed by equations, and bounded counts receive main term 0;
- in a fixed box the main term misses the full cube by a factor → 0 or ∞;
- on the cube, computing the main term alone is as hard as CAPP one depth lower, even for the most regular bottom layer (Theorem 2, Cor. 3).

The open piece left by this analysis is deterministic Gaussian CAPP for polynomial-size depth-2 threshold circuits. Theorem 2 does not cover it, and we did not find it in the literature.
