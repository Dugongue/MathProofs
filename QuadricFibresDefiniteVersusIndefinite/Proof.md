# Fixed-shape families with quadric fibres: the real place decides

Written proof, not independently audited.

## 0. Setting

As in the companion package RationalCurveFibresOneVersusTwoPointsAtInfinity: a fixed-shape family is a system U ∈ Z[a, ȳ]^r, parameters a ∈ Z^k in binary; S_U = {a : X_a(Z) ≠ ∅} (unbounded) and S_U^≤ = {(a, B) : some ȳ ∈ X_a(Z) has |ȳ|_∞ ≤ B} (bounded). A *quadric family of rank r* is a single equation F(a, ȳ) = Q_a(ȳ) + L_a(ȳ) + c(a) = 0 whose quadratic part Q_a is nonsingular of rank r on the region considered; its fibres are smooth affine quadrics of dimension r − 1 wherever the completed constant is nonzero. *Definite* and *indefinite* refer to Q_a over R; this is a semialgebraic condition on a, decidable in polynomial time. Reductions are polynomial-time many-one unless stated (Las Vegas: expected polynomial time, never wrong).

Two background facts.

**(D) KNOWN (Dietmann 2003, Proc. LMS 86).** If F(ȳ) = 0 has s ≥ 3 variables, nonsingular quadratic part and an integer solution, it has one with |ȳ| ≤ Λ_s(H), a polynomial in the height H of F. So for rank ≥ 3 quadric families, S_U ∈ NP and the bounded and unbounded versions agree for B ≥ Λ_s(H).

**(EK) KNOWN (Eichler, Kneser; see Colliot-Thélène–Xu, Compositio Math. 145 (2009)).** If q is an indefinite integral quadratic form in at least 4 variables and n ≠ 0, then n is represented by q over Z iff it is represented over every Z_p (and over R, automatic for indefinite q). This is strong approximation for the spin group, which holds because Spin(q)(R) is not compact.

## 1. Definite quadric families: NP-complete

**Theorem 1 (PROVED; deterministic).** For every r ≥ 5 the family

  α y² + β (z_1² + ⋯ + z_{r−1}²) = γ,  parameters (α, β, γ),

and for r = 4 the family

  2α x² + β Σ_{i=1}^{3} (w_i² + w_i) = 2γ,

are NP-complete on the definite region α, β, γ > 0. Their fibres are smooth affine quadrics of dimension r − 1 with compact real locus.

*Proof.* Manders and Adleman (1978): deciding ∃ x, y ∈ N with αx² + βy = γ is NP-complete. For r ≥ 5, by Lagrange every y ≥ 0 is a sum of r − 1 ≥ 4 squares and every sum of squares is ≥ 0, and the sign of x is irrelevant; so the instance (α, β, γ) is a yes-instance of either problem simultaneously. For r = 4 use Gauss's theorem that every y ≥ 0 is a sum of three triangular numbers T(w) = w(w+1)/2, together with T(−w−1) = T(w) ≥ 0 for all w ∈ Z: αx² + β Σ T(w_i) = γ is solvable iff the Manders–Adleman instance is. Multiply by 2. The quadratic parts diag(α, β, …, β) and diag(2α, β, β, β) are nonsingular; after completing squares the r = 4 equation reads 2αx² + β Σ (w_i + 1/2)² = 2γ + 3β/4, a nonzero constant, so the fibres are smooth. Membership in NP: the real locus is compact, |ȳ| ≤ √γ. ∎

**Lemma 2 (padding; PROVED).** Let F = Q_a(ȳ) − n(a) be a family with Q_a positive definite with integer values on Z^m. The family F + c Σ_{j=1}^{s} z_j², with the extra parameter c, satisfies: for c > n(a), its integral points are exactly (ȳ, 0) with ȳ ∈ X_a(Z). So S_F reduces to the padded family, of rank rank(Q) + s, still definite.

*Proof.* If some z_j ≠ 0, then Q_a(ȳ) + cΣz_j² ≥ c > n(a). ∎

**Corollary 3 (PROVED from the announced ExtendedRiemannHypothesis).** For every r ≥ 2 there is a definite quadric family of rank r that is NP-hard under Las Vegas reductions: for r = 2 the ellipse family x² + b y² = a (companion package, Theorem 7), for r = 3 its padding x² + b y² + c z² = a. For r ≥ 4 Theorem 1 gives deterministic NP-completeness without any hypothesis.

## 2. Indefinite quadric families of rank ≥ 4: NP ∩ coNP

Consider a diagonal family Σ_{i=1}^{r} q_i(a) y_i² = n(a), r ≥ 4, q_i, n ∈ Z[a], on the region Ω_ind = {a : n(a) Π q_i(a) ≠ 0, the q_i(a) not all of one sign}.

**Theorem 4 (PROVED).** S_U ∩ Ω_ind ∈ NP ∩ coNP. Given the list of primes dividing 2 Π q_i(a), membership is decidable in deterministic polynomial time. A single prime suffices as a coNP certificate.

*Proof.* NP: fact (D). By (EK), a ∈ S_U iff n(a) is represented over Z_p for all p.
*Good primes.* If p ∤ 2Πq_i, the form is unimodular over Z_p of rank ≥ 3, hence isotropic (Chevalley–Warning and Hensel), hence it splits off a hyperbolic plane, which represents every element of Z_p. So only p | 2Πq_i(a) matter.
*Bad primes: a linear recursion.* Fix p. Write q_i = p^{v_i} u_i with u_i ∈ Z_p^×. If m = min v_i > 0: if p^m ∤ n there is no solution; otherwise divide the equation by p^m. Now some v_i = 0. Let I_0 = {i : v_i = 0}.
 (T) Terminal test: is there a solution with y_i ≢ 0 (mod p) for some i ∈ I_0? For p odd: exactly when there is a nonzero vector ȳ_0 ∈ F_p^{I_0} with Σ_{I_0} u_i y_i² ≡ n (mod p) (terms with v_i ≥ 1 vanish mod p). This is decided by Legendre symbols: for |I_0| ≥ 3 always; for |I_0| = 2 always if p ∤ n, and iff −u_1u_2 is a square mod p if p | n; for |I_0| = 1 iff n/u_1 is a nonzero square mod p. Such a solution lifts by Hensel's lemma in the variable y_i (derivative 2u_iy_i a unit). For p = 2: test all residues mod 8 of the variables with v_i ≤ 2 (a bounded search; variables with v_i ≥ 3 vanish mod 8), requiring y_i odd for some i ∈ I_0; a solution mod 8 lifts by Hensel's lemma in y_i, since the derivative has 2-adic valuation 1.
 (R) Otherwise every solution has p | y_i for all i ∈ I_0. Substitute y_i = p y_i' (i ∈ I_0): all valuations become ≥ 1, so p | n is necessary; divide by p. The new valuations are 1 on I_0 and v_i − 1 elsewhere, and n becomes n/p.
Every solution is caught by (T) at the first level where some y_i with v_i = 0 is not divisible by p, or descends through (R). Each (R) step lowers v_p(n) by one, so the depth is ≤ v_p(n) + 1 ≤ log₂|n(a)| + 1, each level polynomial. With all bad primes in hand, the decision is polynomial. A coNP certificate for a ∉ S_U is one prime p | 2Πq_i(a) (with a primality certificate, or checked by AKS) at which the recursion fails. ∎

*Remark (non-diagonal and inhomogeneous families).* (EK) holds in the form of strong approximation, so for indefinite rank ≥ 4 the same NP ∩ coNP bound holds for general quadratic polynomials with nonsingular quadratic part, once one has a polynomial-time p-adic solvability test for them (diagonalise over Z_p and carry the congruence from completing the square). The diagonal case is the one written here.

**Corollary 5 (one family, two regions).** The single family α y² + β(z_1² + ⋯ + z_4²) = γ has the same generic fibre over Q(α, β, γ) everywhere: a smooth affine quadric of dimension 4. On the definite region it is NP-complete (Theorem 1); on the indefinite region it is in NP ∩ coNP (Theorem 4). The geometric generic fibre, even over the algebraic closure of Q(α, β, γ), does not determine the complexity; the real type does.

## 3. Bounded indefinite quadrics: NP-complete in every rank ≥ 3

**Theorem 6 (PROVED, from Manders–Adleman).** For every r ≥ 3 there is an indefinite quadric family of rank r whose bounded version is NP-complete. For r = 3:

  (y + h)² + b w_1 w_2 = a,  parameters (h, a, b), bound B.

For r ≥ 4 add b(w_3 w_4 + ⋯) hyperbolic pairs and, for even r, one term b w_r².

*Proof.* Start from the reduced Manders–Adleman instance of the companion package (Theorem 4 there): 0 ≤ a < b, c even, c − 1 ≤ b/2, question ∃ x ∈ [1, c − 1] with x² ≡ a (mod b); put h = c/2, B = c/2 − 1. Then x = y + h ranges exactly over [1, c−1] for |y| ≤ B, and a solution x gives m := (a − x²)/b with −B ≤ m ≤ 0 (shown there for z = −m). The form w_1w_2 represents m with |w_i| ≤ |m| ≤ B (w_1 = m, w_2 = 1); with extra pairs set the other variables to 0. Conversely any solution of height ≤ B gives x = y + h ∈ [1, c−1] with b | a − x². The quadratic part (y² plus b times a nonsingular form) is nonsingular and indefinite. ∎

So for quadrics, as for A^1, a height bound alone makes every indefinite rank NP-complete; without the bound, rank ≥ 4 indefinite drops to NP ∩ coNP.

## 4. Ternary indefinite, tori, genus one

- **Indefinite rank 3 (quadric surfaces), unbounded.** In NP by (D). Integral points can fail the Hasse principle (spinor exceptions); Colliot-Thélène and Xu (2009) show the integral Brauer–Manin obstruction is the only one. Whether that obstruction can be tested in coNP or with a factoring oracle is **OPEN** here; NP-hardness is **OPEN**.
- **Tori of dimension ≥ 2.** By products with a fixed variety having an integral point: split tori G_m^r (r ≥ 1) carry NP-hard (Las Vegas) families unconditionally; anisotropic tori such as (compact conic) × (fixed conic x² + y² = 1) carry NP-hard families from the announced ERH. **OPEN:** norm-form tori of a varying cubic or higher field.
- **Genus-one fibres.** Integral points are finite and effectively bounded (Baker–Coates 1970), so S_U is decidable. Whether witnesses have polynomial height is open (a fixed-shape form of Smale's fifth problem). NP-hardness is **OPEN**: the hardness mechanisms used here need a group acting on integral points (subset products of divisors, or class groups of orders) or a compact real locus containing a lattice box, and an affine genus-one curve has neither.

## 5. The table

Fibre type → complexity of S_U on the open region where the type holds. "LV" = NP-hard under Las Vegas reductions.

| fibre type | unbounded | bounded |
|---|---|---|
| affine-linear | P (KNOWN) | P (KNOWN, Lenstra) |
| A^1 (one rational point at ∞) | NP ∩ coNP ∩ ZPP^FACT, not NP-hard unless NP = coNP (PROVED) | NP-complete (PROVED) |
| split G_m, G_m^r | NP; LV (PROVED, Gallagher) | NP; LV |
| compact conic (ellipse) | NP; LV (PROVED from announced ERH) | same |
| Pell-type conic | NP (KNOWN, Lagarias); OPEN | OPEN |
| definite quadric, rank 2, 3 | NP; LV (PROVED from announced ERH) | same |
| definite quadric, rank ≥ 4 | NP-complete (PROVED) | NP-complete |
| indefinite quadric, rank 3 | NP (KNOWN, Dietmann); OPEN | NP-complete (PROVED) |
| indefinite diagonal quadric, rank ≥ 4 | NP ∩ coNP, P given the primes of 2Πq_i (PROVED) | NP-complete (PROVED) |
| genus 1 | decidable; OPEN | OPEN |

**Theorem 7 (NP-hard ⟹ type; PROVED).** Assume NP ≠ coNP. If S_U ∩ Ω is NP-hard under polynomial-time many-one or Turing reductions, then the fibre type over Ω is none of: affine-linear; A^1; nonsingular diagonal quadric of rank ≥ 4 indefinite on all of Ω. Each of the following types does occur for NP-hard families (LV, the last two from the announced ERH for ranks 2–3): split G_m^r for every r ≥ 1; definite quadrics of every rank ≥ 2, deterministically for rank ≥ 4.

Hypotheses, exactly: the type must hold uniformly over Ω (Section 1 of the companion package; on the complement of Ω anything can happen once there are two or more parameters); "indefinite on Ω" is a condition on the real parameters, not on the generic fibre.

**Pattern (stated as a heuristic, not a theorem).** In every case settled here, the unbounded problem is easy exactly when integral points obey a local–global principle with no global coupling (A^1: Chinese remainder theorem; indefinite rank ≥ 4: strong approximation for Spin), and hard exactly when the parameters can enlarge a finite global obstruction group into a subset-product or subset-sum arena: (Z/3^k)^× for G_m, the class group of Z[3^k i] for the ellipse, or the archimedean box for definite quadrics. The open cases (Pell type, indefinite rank 3, genus 1) are those where this obstruction group is present but not obviously enlargeable at fixed shape.

## 6. Weakest steps

1. Theorem 4 at p = 2: the mod 8 terminal test plus Hensel lifting; written once.
2. Theorem 4 relies on (EK) for representations, not necessarily primitive, by indefinite forms in ≥ 4 variables; cited, not re-proved.
3. Corollary 3 inherits the Chebotarev step of the ellipse reduction.

## 7. Open questions

1. Indefinite ternary families: NP ∩ coNP (deciding the integral Brauer–Manin obstruction with a factoring oracle)? Or NP-hard via spinor norms?
2. Pell-type conics with varying field; genus-one families; norm-form tori of degree ≥ 3.
3. Derandomise Corollary 3 (rank 2, 3 definite) or find a deterministic reduction from Manders–Adleman, as exists for rank ≥ 4.

## References

R. Dietmann, Small solutions of quadratic Diophantine equations, Proc. London Math. Soc. 86 (2003). M. Eichler; M. Kneser (strong approximation for spin groups); J.-L. Colliot-Thélène, F. Xu, Brauer–Manin obstruction for integral points of homogeneous spaces and representation by integral quadratic forms, Compositio Math. 145 (2009), arXiv 0712.1957. K. Manders, L. Adleman, NP-complete decision problems for binary quadratics, JCSS 16 (1978). C. F. Gauss (three triangular numbers). J. L. Lagrange (four squares). A. Baker, J. Coates, Integer points on curves of genus 1 (1970). J. C. Lagarias, succinct certificates for binary quadratic equations (FOCS 1979; arXiv math/0611209). S. Smale, Mathematical problems for the next century (problem 5). Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
