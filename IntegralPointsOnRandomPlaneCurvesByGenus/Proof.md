# Integral points on random plane curves: a genus table

Written proof, not independently audited.

## 0. Setting

**Dense distribution 𝒟_{d,H}.** G ∈ Z[x, y] of total degree ≤ d, with all N = (d+1)(d+2)/2 coefficients independent and uniform in [−H, H], H → ∞. With probability 1 − O_d(1/H) the projective closure of {G = 0} is smooth of degree d (the discriminant is a non-zero polynomial in the coefficients), so its genus is (d−1)(d−2)/2. We ask for the probability that G has an integral zero, and for the average-case complexity of deciding this.

**Fixed-shape distribution.** F(x, y) = n with F a fixed binary form and n uniform in [−N, N].

**Summary table** (dense distribution unless stated):

| degree d, genus | Pr[integral point] | locally solvable | average-case complexity | worst case |
|---|---|---|---|---|
| 1, line | → ζ(3)/ζ(2) ≈ 0.731 | same | P | P |
| 2, genus 0 | ≪ (log log H)^{−1/2} → 0 | ≪ (log log H)^{−1/2} | generically decidable in P (certified "no") | NP-hard (Las Vegas), in NP |
| 3, genus 1 | OPEN; points of sup-norm ≤ H: ≪ 1/H | → ρ₃ ∈ (0, 1) | OPEN | Weierstrass models in NP (announced EffectiveMordell); general cubics OPEN |
| ≥ 4, genus ≥ 3 | OPEN; points of sup-norm ≤ H: ≪ 1/H | → ρ_d ∈ (0, 1) | OPEN | in NP on a density-1 set (announced MordellPlaneCurves); hardness OPEN |
| fixed binary quadratic F, n ≤ N | ≍ (log N)^{−1/2} | ≍ (log N)^{−1/2} | generically decidable in P; expected polynomial time given the factorisation of n | P given the factorisation |
| fixed Thue form F, d ≥ 3, n ≤ N | ~ C_F N^{2/d−1} | positive density | "always no" errs with probability ≍ N^{2/d−1}; P given the factorisation of n (sketch) | – |

Genus 0 is the only place where almost every instance is killed locally. From genus 1 on, a positive proportion of instances is locally solvable, small solutions are rare, and the existence of large solutions is the open problem. That problem is not touched by the announced effective height bounds, whose exponents are astronomically large.

## 1. Degree 1 (KNOWN, folklore)

G = ax + by + c has an integral zero iff gcd(a, b) | c (with (a, b) ≠ (0, 0)). As H → ∞, Pr[gcd(a, b) = g] → 1/(ζ(2)g²) and Pr[g | c] → 1/g, with tails uniformly summable. So Pr → Σ_g 1/(ζ(2)g³) = ζ(3)/ζ(2). ∎

## 2. Degree 2: almost no conic has an integral point

**Lemma 2.1 (the anisotropic-centre obstruction).** Let p be an odd prime. Suppose there are (x₀, y₀) ∈ Z² and an anisotropic binary quadratic form Q̄ over F_p with G(x, y) ≡ Q̄(x − x₀, y − y₀) (mod p), and G(x₀, y₀) ≢ 0 (mod p²). Then G has no zero in Z_p², in particular no integral zero.

*Proof.* A zero (x, y) ∈ Z_p² reduces to a zero of Q̄(x − x₀, y − y₀) over F_p. Anisotropy forces (x, y) ≡ (x₀, y₀) (mod p). Write (x, y) = (x₀, y₀) + p(u, v). Then G(x, y) = G(x₀, y₀) + p ∇G(x₀, y₀)·(u, v) + p² Q(u, v), where Q is the quadratic part of G. Since G ≡ Q̄(· − x₀, · − y₀) mod p has zero gradient at the centre, p | ∇G(x₀, y₀), so G(x, y) ≡ G(x₀, y₀) ≢ 0 (mod p²). The same computation shows G(x₀, y₀) mod p² does not depend on the lift of the centre. ∎

Call this event E_p(G). It depends only on G mod p².

**Lemma 2.2.** For G uniform modulo p² (p odd), Pr[E_p] = (p − 1)³/(2p⁴) = 1/(2p) + O(p^{−2}).

*Proof.* Anisotropic binary forms over F_p are a·(x − θy)(x − θ^p y) with a ∈ F_p^× and θ ∈ F_{p²} \ F_p. There are (p − 1)(p² − p)/2 = p(p − 1)²/2 of them. A pair (Q̄, centre) determines G mod p, and different pairs give different G, because the centre is the unique singular point. So p(p − 1)²/2·p² of the p⁶ residues mod p have the shape. Given G mod p, the value G(x₀, y₀) mod p² is p times an affine function of the second p-adic digit of the constant coefficient, so it is ≢ 0 mod p² with probability 1 − 1/p. Multiply. ∎

**Theorem 2.3 (PROVED).** Under 𝒟_{2,H},

  Pr[G has an integral zero] ≤ Pr[G has Z_p-zeros for all odd p ≤ y] ≪ (log log H)^{−1/2},

with y = (1/5) log H. So the locally solvable conics also have density → 0.

*Proof.* Let Q = ∏_{3≤p≤y} p. The six coefficients mod Q² are uniform up to total variation O(Q²/H) = O(H^{−1/2}). By CRT the events E_p are independent for the uniform law. Hence Pr[no E_p, p ≤ y] = ∏_{3≤p≤y}(1 − (p−1)³/(2p⁴)) + O(H^{−1/2}) ≍ (log y)^{−1/2} (Mertens). Lemma 2.1 finishes. ∎

**Corollary 2.4 (generic decidability, PROVED).** Testing E_p for odd p ≤ (log₂ H)², by trial over the p² centres and the p(p−1)²/2 anisotropic forms, or more simply by locating the singular point of G mod p, takes polynomial time. Answering "no" when some E_p holds, and "don't know" otherwise, is a never-wrong algorithm whose "don't know" measure is ≪ (log log H)^{−1/2}. So two-unknown quadratic H10 over Z, which is NP-hard in the worst case under Las Vegas reductions (it contains the split and Pell-type conic families), is generically decidable in polynomial time under the dense distribution.

*Remark 2.5 (integral versus rational).* The homogenisation of G is a uniformly random integral ternary quadratic form. Such a form is isotropic, so the projective conic has a rational point, with probability tending to a positive constant (Bhargava–Cremona–Fisher–Jones–Keating, for all n ≥ 3 variables, as a product of local densities). So random conics have rational points with positive probability but integral points with probability → 0. The difference is the event E_p, which happens with probability ≍ 1/(2p) at every prime. E_p is an integrality obstruction: over Q_p the conic does have points, at denominators.

## 3. Degree ≥ 3

**Theorem 3.1 (local solvability; PROVED, standard).** For d ≥ 3, Pr_{𝒟_{d,H}}[G has zeros in R and in every Z_p] → ρ_d = ρ_∞ ∏_p ρ_p, with 0 < ρ_d < 1.

*Proof.* (i) ρ_d < 1: with probability ≥ (p − 1)p^{−N} > 0, G is a non-zero constant modulo p, so it has no Z_p-zero.
(ii) Each ρ_p > 0 (for example G ≡ x mod p), and ρ_∞ > 0.
(iii) Uniform tail. Let Y_d ⊂ A^N_Z be the closed set of polynomials that have no geometrically irreducible factor of multiplicity one defined over the base field. Its codimension is ≥ 2 for d ≥ 3. The components are: Galois orbits of k ≥ 2 conjugate curves of degree e with ke ≤ d, of dimension at most k(e+1)(e+2)/2; repeated factors F²K, of codimension ≥ 2d − 1; and polynomials of lower degree, which add at least d + 1 vanishing top coefficients. In every case N minus the dimension is ≥ 2 when d ≥ 3. (For d = 2 the pairs of conjugate lines have codimension 1, which is why Theorem 2.3 holds.) If G mod p ∉ Y_d(F_p) and p ≥ p₀(d), then G mod p has a geometrically irreducible F_p-factor of multiplicity one. By Weil's bound it has ≥ p − O(d²) affine F_p-points, of which at most d² lie on other components or are singular. A smooth point lifts by Hensel. So for p ≥ p₀(d) a failure at p forces G mod p ∈ Y_d(F_p). Ekedahl's geometric sieve, applied to the codimension-2 set Y_d, gives lim sup_H Pr[G mod p ∈ Y_d(F_p) for some p > M] → 0 as M → ∞. With CRT for the finitely many p ≤ M, this gives convergence to the Euler product, which converges because 1 − ρ_p ≪ p^{−2}. ∎

**Theorem 3.2 (small integral points are rare; PROVED).** For d ≥ 3,

  Pr_{𝒟_{d,H}}[G has an integral zero (x, y) with max(|x|, |y|) ≤ H] ≪_d 1/H.

For d = 2 the bound is ≪ (log H)/H.

*Proof.* The origin is a zero iff the constant coefficient is 0, which has probability 1/(2H + 1). Fix (x, y) with t = max(|x|, |y|), 1 ≤ t ≤ H. Let v ∈ Z^N be the vector of monomials x^i y^j. It is primitive, since it contains the entry 1. G(x, y) = 0 says that the coefficient vector c lies in Λ = v^⊥ ∩ Z^N, a lattice of rank N − 1 with covolume ‖v‖₂ ≥ t^d. For every monomial m' ≠ 1, write m' = x·m or y·m and take e_{m'} − x e_m, resp. e_{m'} − y e_m. These are N − 1 independent vectors of Λ of length ≤ t + 1 (triangular with respect to degree). So all successive minima satisfy λ_i ≤ t + 1 ≤ 2H. By the standard counting lemma (Davenport; see Henk), #(Λ ∩ [−H, H]^N) ≪_N ∏_{i=1}^{N−1}(1 + H/λ_i) ≤ ∏ (3H/λ_i) ≪_N H^{N−1}/covol(Λ), using Minkowski's second theorem. Hence Pr[G(x, y) = 0] ≪ H^{−1} t^{−d}. Summing over the 8t points with max-norm t gives Σ_{t≤H} 8t·H^{−1}t^{−d} ≪ 1/H for d ≥ 3, and ≪ (log H)/H for d = 2. ∎

**Proposition 3.3 (large points: why the announced bounds do not settle it).** The announced statement MordellPlaneCurves.Statement (announced December 2026, full proof not yet public) bounds every rational zero of an absolutely irreducible G of geometric genus ≥ 2 by

  log max(|x|, |y|) ≤ (15d)^{2·10⁹}(1 + log H) + (15d)^{4·10¹⁶}

(read from its Lean statement, over K = Q). For random G of degree d ≥ 4 this gives integral points of size at most H^{C(d)}, with C(d) = (15d)^{2·10⁹}. Theorem 3.2 controls only sup-norm ≤ H. The method there cannot go much further: for t > H the lattice Λ may have successive minima above H, the counting lemma gives only O(1) per point, and summing over t ≤ H^{C(d)} is far too large. So Pr[integral point] → 0 for d ≥ 3 remains OPEN under all announced statements. It is expected: Siegel and Faltings give finiteness for each curve, Alpöge (arXiv:1412.1047) shows that the average number of integral points on Weierstrass curves y² = x³ + Ax + B is bounded (< 66), and under the minimalist conjecture the proportion with an integral point is ≤ 8/9.

**Corollary 3.4 (complexity, PROVED from announced statements).** For d ≥ 4, with probability 1 − O(1/H) the polynomial G is absolutely irreducible with smooth projective closure of genus (d−1)(d−2)/2 ≥ 3. On this set, integral solvability is in NP, by the companion package TwoUnknownEquationsWitnessSizeByGenus (Theorem 2, from MordellPlaneCurves): witnesses of polynomial size. Whether the dense genus ≥ 2 problem is generically decidable in polynomial time is OPEN. A positive proportion ρ_d of instances is locally solvable, so local tests alone cannot reach density 1.

## 4. Fixed shape, random constant

**Binary quadratic F, discriminant D non-square.** The density of n ≤ N represented is ≍_F (log N)^{−1/2} (Bernays; KNOWN). For F primitive, an odd prime p with p ∤ D, (D/p) = −1 and p ‖ n is an obstruction: F mod p is anisotropic, so F(x, y) ≡ 0 (mod p) forces p | x, y and then p² | n. This is the obstruction of the companion package RandomPellTypeEquationsOnAverage, Lemma 1.1, for a general form. It holds at some p ≤ (log N)² outside a set of measure ≪ (log log N)^{−1/2}: half of the primes are inert for fixed D, and Mertens applies in the Chebotarev form. So the problem is generically decidable in P (PROVED). Given the factorisation of n, list the at most 2^{ω(n)}·O_F(1) ideals of norm |n| in the order of discriminant D and test each for principality with a generator of the right sign. For fixed D the class group and the reduction cycles have bounded size, so each test takes time polynomial in log n. Since E[2^{ω(n)}] = O(log N), the expected time is polynomial (PROVED).

**Thue forms, d ≥ 3.** For F an integral binary form of degree d ≥ 3 with non-zero discriminant, the number of 1 ≤ |n| ≤ N represented is ~ C_F N^{2/d} (Stewart–Xiao, KNOWN). So "always no" errs with probability ≍ N^{2/d−1}, which is exponentially small in the bit length. Given the factorisation of n, deciding F(x, y) = n takes polynomial time for fixed F (sketch): enumerate the ideals of norm |n| in the order Z[α] (F(α, 1) = 0), test principality in the fixed field, and search the unit multiples γε with exponents bounded by O_F(log n), using Feldman's effective improvement of Liouville's bound (max(|x|, |y|) ≤ C_F |n|^{κ_F}) for those landing in Z + Zα. This is standard algorithmic number theory, in substance KNOWN, and is written here only as a sketch.

## 5. Self-check (adversarial)

- *Theorem 2.3* covers all G of degree ≤ 2 in the box, degenerate ones included, because E_p only uses G mod p². The six-coefficient CRT transfer needs Q² ≤ H^{1/2}, true with y = (1/5) log H.
- *Lemma 2.2*: the count of anisotropic forms excludes a = 0, since a form with a = 0 is y(bx + cy), which is isotropic. The centre is unique because Q̄ is non-degenerate.
- *Theorem 3.1(iii)*: the codimension count is the step most open to error. Check at d = 3: three conjugate lines over F_{p³} give 6 + 1 = 7 dimensions inside N = 10 (codimension 3); conics with lower degree have the 4 cubic coefficients vanishing; F²K with F linear has codimension 5. At d = 2 the claim fails (conjugate line pairs, codimension 1), consistent with Theorem 2.3.
- *Theorem 3.2* is uniform over all G, reducible ones included, because it is a union bound over points with an exact count per point.
- *Weakest step.* Theorem 3.1(iii), the codimension ≥ 2 claim for Y_d, together with the use of Ekedahl's sieve for affine plane curves, which follows Poonen–Voloch's treatment of hypersurfaces. Theorem 3.1 is not used by the main results (Theorems 2.3 and 3.2), which are self-contained.

## 6. Open questions

1. d ≥ 3: does Pr[integral point] → 0 under the dense distribution? This needs control of points of size between H and H^{C(d)}.
2. Rate in degree 2: is Pr[integral point on a random conic] ≍ (log H)^{−c}, and for which c?
3. Genus ≥ 2: generic decidability in polynomial time, or a reason it fails.
4. Genus 1, general plane cubics (three points at infinity): NP membership.

## References

C. L. Siegel (integral points); G. Faltings. P. Bernays (1912). B. Poonen, J. F. Voloch, Random Diophantine equations, in: Arithmetic of Higher-Dimensional Algebraic Varieties (2004). T. Ekedahl, An infinite version of the Chinese remainder theorem, Comment. Math. Univ. St. Paul. 40 (1991). M. Bhargava, The geometric sieve and the density of squarefree values of invariant polynomials (arXiv:1402.0031). M. Bhargava, J. Cremona, T. Fisher, N. Jones, J. Keating, What is the probability that a random integral quadratic form in n variables has an integral zero?, IMRN (2016). H. Davenport, On a principle of Lipschitz (1951); M. Henk, Successive minima and lattice points (2002). L. Alpöge, The average number of integral points on elliptic curves is bounded, arXiv:1412.1047. C. L. Stewart, S. Y. Xiao, On the representation of integers by binary forms, Math. Ann. (2019). N. I. Feldman, An effective refinement of the exponent in Liouville's theorem (1971). A. Weil (bounds for curves over finite fields). Announced MordellPlaneCurves and EffectiveMordell: L. Alpöge, announced December 2026, full proof not yet public.
