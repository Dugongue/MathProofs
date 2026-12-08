# Finite-fold Diophantine definitions of the integers in number fields, and what abc does to them: proofs

Written proof, not independently audited; conditional results depend on statements announced without proof.
"Conditional on X" means CONDITIONAL on the announced Lean statement X (L. Alpöge and coauthor, December 2026;
statement released without proof). "KPV" is Kozachinskiy–Pasten–Vidaux, *Why should Z be Diophantine in Q?*,
arXiv 2611.17124. "BB" is Bhargava–Burungale, arXiv 2611.16130 (assumed where named). "FF" is the hypothesis that every
c.e. subset of N has a finite-fold Diophantine representation over N (claimed proved in a 2026 preprint; used only as a
named hypothesis).

## 0. Definitions

Let K be a number field. A set A ⊆ K is *Diophantine* if A = π(V(K)) for an affine K-variety V ⊆ A^{1+m} and the
projection π to the first coordinate. The definition is *finite-fold* (single-fold) if every fibre V_t(K), t ∈ A, is
finite (has one point). For V fixed, let Z(V) be the Zariski closure of V(K) in V; a *witness component* is a
positive-dimensional irreducible component Y of Z(V). Then Y ⊆ V, so Y(K) ⊆ V(K) and π(Y(K)) ⊆ A, and Y(K) is Zariski
dense in Y. Since Y is a component of the closure of a countable set of points, Y is defined over K.

Why the question matters for the project: a finite-fold Diophantine model of N in a ring R makes Inf_R Π₂-complete
under FF (package InfinitelyManyPointsAcrossRings, Theorem 3.1). For Q (with BB) and O_K the exact level of Inf is
open precisely because no finite-fold model is known. Every known Diophantine definition of Z in Q (Bhargava–Burungale;
KPV) is infinitely-fold.

## 1. The witness variety of a finite-fold definition is curve-sparse (unconditional)

**Lemma 1.1 (PROVED).** Let f ∈ K(s) be nonconstant and S a finite set of places of K. Then f takes values outside
O_{K,S} at infinitely many s ∈ K.

*Proof.* Write f = G(X, Y)/H(X, Y) with coprime binary forms G, H ∈ O_K[X, Y] of the same degree e ≥ 1 (put s = X/Y).
H is a nonzero form of degree e ≥ 1, so it has a linear factor over some finite extension; by Chebotarev there are
infinitely many primes 𝔭 ∉ S, not dividing Res(G, H), at which H has a zero (x₀ : y₀) in P¹(k_𝔭). Lift to coprime-ish
x, y ∈ O_K with (x mod 𝔭, y mod 𝔭) = (x₀, y₀), not both in 𝔭. Then v_𝔭(H(x, y)) > 0 and v_𝔭(G(x, y)) = 0 (otherwise 𝔭
divides the resultant), so v_𝔭(f(x/y)) < 0. Every (x + 𝔭^N a, y + 𝔭^N b) works too, giving infinitely many s. ∎

**Theorem 1.2 (PROVED, unconditional; uses Faltings and Siegel).** Let A ⊆ O_{K,S} be infinite and A = π(V(K)) a
finite-fold Diophantine definition. Then V has a witness component, and every witness component Y satisfies:
(a) every curve C ⊂ Y has C(K) finite;
(b) dim Y ≥ 2 and Y(K) is Zariski dense in Y;
(c) every point of Y(K) is integral with respect to the polar divisor of π|_Y (π(Y(K)) ⊆ O_{K,S});
(d) if the generic fibre of π|_Y is a curve, its geometric genus is ≥ 1.

*Proof.* V(K) is infinite (A is), so Z(V) has a positive-dimensional component. (a) Let C ⊂ Y be a curve. If C is not
defined over K, C(K) ⊆ C ∩ C^σ is finite. Let C be over K. If π|_C is constant = t, then C(K) ⊆ V_t(K), finite since
t ∈ A or V_t(K) = ∅. Suppose π|_C nonconstant and C(K) infinite. By Faltings the normalisation C̃ has genus ≤ 1. Genus
1: points of C(K) off the finitely many singular points lift to C̃(K) and, as π takes values in O_{K,S}, are S-integral
on C̃ ∖ (π∘ν)^{−1}(∞), a curve of genus 1 with at least one point at infinity: finitely many by Siegel. Genus 0: C̃ has
infinitely many K-points, so C̃ ≅ P¹ over K and C(K) contains the image of P¹(K) minus finitely many points; by
Lemma 1.1, π∘ν takes infinitely many values outside O_{K,S}, contradicting π(Y(K)) ⊆ A. (b) Y(K) is dense by
construction; if dim Y = 1, Y would be a curve with infinitely many K-points, contradicting (a). (c) is π(Y(K)) ⊆ A.
(d) Y(K) is dense, so it meets the open set of smooth fibres; a smooth genus-0 fibre with a K-point is ≅ P¹ and is a
curve with infinitely many K-points, contradicting (a). ∎

So a finite-fold definition of an infinite set of S-integers needs a variety of dimension ≥ 2 whose K-points are dense
but which contains no curve with infinitely many K-points (*curve-sparse dense*), and all of whose K-points are
integral for a pencil. Without the finite-fold hypothesis, (a) still holds for horizontal curves and (b) still gives
dim ≥ 2 (vertical curves may then have infinitely many points), which is why existing infinitely-fold definitions
use surfaces fibred in curves with many points (KPV: Kummer surfaces).

**Corollary 1.3 (PROVED).**
1. No finite-fold, indeed no Diophantine, definition of an infinite subset of O_{K,S} uses a single witness unknown
   (with one witness, V is a plane curve or the whole plane; the latter has π(V(K)) = K).
2. Y is not unirational over K, and contains no rational curve with a K-point and no elliptic curve of positive rank.
3. Known curve-sparse dense varieties fail (c): a simple abelian variety A of positive rank over K has A(K) dense and
   (Faltings) no curve with infinitely many K-points; but for any nonconstant π regular on an affine open Y ⊆ A, the
   polar divisor D is ample (every nonzero effective divisor on a simple abelian variety is ample), and (A ∖ D)(O_{K,S})
   is finite (Faltings), while Y(K) is infinite. So Y is never an open subset of a simple abelian variety.

## 2. What abc says about witness varieties (conditional)

**Theorem 2.1 (CONDITIONAL on AbcInequalityFields; KNOWN-IMPLICATION mechanism: Smeets, Campana; made effective in the
repository package EffectiveOrbifoldMordellAndNonSpecialSurfaces).** For every Diophantine definition (any fold) of an
infinite subset of O_{K,S} in K, and every witness component Y: no fibration ψ: Y ⇢ B onto a curve has a Campana
orbifold base (inf-multiplicities) of general type. In particular Y is not of the form "fibred over a hyperbolic
orbifold curve", and the abc-decidable class of that package never contains a witness component.

*Proof.* Outside a finite set of primes, ψ maps K-points of Y to Campana points of (B̄, Δ_ψ); for a general-type orbifold
base these are finite (Theorem 1 of that package), so Y(K) lies in finitely many fibres, contradicting density. ∎

**Proposition 2.2 (PROVED, unconditional).** If A ⊆ Z contains infinitely many t such that t − p has a prime factor to
the first power outside S, for a rational point p of A¹ (true for A = Z), then the fibre of π|_Y over p has a reduced
component: π has no multiple fibre over rational points in the inf-multiplicity sense. So the orbifold base of π itself
is (A¹, 0), special: abc gives no constraint through π.

*Proof.* Good reduction at q ∉ S: locally π − p = u·∏ f_j^{m_j}; v_q(π(P) − p) = 1 forces some m_j = 1. ∎

Consistency check (reverse direction): the KPV and BB witness varieties are built from Kummer surfaces (dense points
via elliptic fibrations, Harpaz–Skorobogatov) and elliptic curves, all Campana-special; Theorem 2.1 is satisfied. No
announced statement contradicts a known definition.

## 3. The KPV definition under the announced abc: index rigidity, and where the infinite fold lives

KPV prove: assuming (X) finiteness of 2-primary Sha over Q, (Y) abc, (Z) Dickson's conjecture, Z is Diophantine in Q.
Their (Y) enters only through Granville's theorem for the binary form G = xy(x − y)(x − 2y)(x − 3y) (KPV Lemma 5.2).
Granville derives it from abc over Q through a Belyi map defined over Q (the roots of G are rational), so abc over Q
with any explicit constant suffices.

**Theorem 3.1 (CONDITIONAL on AbcInequalityRationals, with KPV's (X) and (Z); KNOWN-IMPLICATION: KPV Theorem 1.1).**
Z is Diophantine in Q. Moreover, because the announced constant tower(3, 12n + 90) is explicit, the finite exceptional
set of KPV Proposition 8.2 is contained in an explicitly bounded finite set T of non-integers (h(t) ≤ c with c
computable from the Belyi data and the announced constant), and ψ(t) ∧ ∏_{c ∈ T}(t − c) ≠ 0 is an explicit Diophantine
definition of Z. (Status of explicitness: the constants O_{K,S}(1) of KPV are effective in principle; not written out.)

**Theorem 3.2 (index rigidity; CONDITIONAL as 3.1; PROVED from KPV's inequalities).** Let ψ(t) be the KPV formula with
elliptic witness Q ∈ 2E(F) = Z·P. The set of pairs (t, n) such that ψ(t) holds with witness Q = nP and n ≠ t is
finite. Hence, for all t ∈ Z outside a finite set, every witness tuple has Q = tP: the elliptic coordinate of the
witness is single-fold off a finite set.

*Proof.* KPV's argument (their (8.3)–(8.4)) uses only δ := A − nB ≠ 0 (t = A/B in lowest terms), not t ∉ Z. For
δ ≠ 0 it gives h(t) ≤ 6 log(1 + |n|) + O(1) and, for n ≠ 0, 2ĥ(P)n² ≤ 126 log(1 + |n|) + O(1); so |n| and then h(t)
are bounded. For t ∈ Z, δ = t − n. ∎

**Proposition 3.3 (fold audit; PROVED by reading KPV).** For t ∈ Z outside the finite set of 3.2, the KPV witness set
is still infinite, for four independent reasons, none of which abc touches:
1. *Pheidas predicate.* Φ(b) holds for b ∈ Z because the Kummer surface cz² = f_{c,1}(x)f_{c,2}(y) has Zariski-dense
   rational points (Harpaz–Skorobogatov under (X)); every one is a witness.
2. *Auxiliary primes.* The decompositions A = u₁ + u₂ + u₃ of Lemma 6.1 use tailored primes "as large as we want":
   infinitely many decompositions, each a witness.
3. *Group multiples and Bézout data.* H = aP with a in a congruence class, and Bézout coefficients in Lemma 7.1.
4. *Scaling.* ξ₂ in (8.2) may be multiplied by any integer clearing denominators.

**Remark 3.4 (why abc cannot thin the intended witnesses).** Every abc step in KPV (and in Pasten–Vidaux over quadratic
fields) has the shape: Θ(t, w) ∧ δ(t, w) ≠ 0 ⇒ h(t, w) ≤ C, with δ = 0 exactly on the intended witnesses. So abc makes
the set of unintended witnesses finite and leaves the fold of the intended sub-relation Θ ∧ δ = 0 unchanged. The fold
of these definitions is therefore decided entirely by the local predicates (items 1–4), not by abc.

The same holds for Pasten–Vidaux over quadratic and multiquadratic fields (packages HilbertTenthQuadraticFieldsUnderAnnouncedAbc,
MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc): the approximants α, β ∈ 𝒜 range over infinitely many ratios of
formal parameters, and the Pheidas predicate has dense witnesses; abc_K only makes X ∖ Q finite.

## 4. Exact reductions for finite-fold definitions and for Inf

**Theorem 4.1 (PROVED; assumes Z Diophantine in K and FF).** For a number field K the following are equivalent:
(i) Z has a finite-fold Diophantine definition in K;
(ii) every c.e. subset of K^k (elements coded by coordinates in a fixed basis) has a finite-fold Diophantine definition
   over K;
(iii) for some (equivalently every) elliptic curve E/K and point P ∈ E(K) of infinite order, the graph
   G = {(nP, n) : n ∈ Z, n ≠ 0} ⊆ E(K) × K has a finite-fold Diophantine definition.

*Proof.* (i) ⇒ (ii): write each coordinate of an element of K^k in a fixed Q-basis of K and each rational coordinate
uniquely as a/b with b > 0, gcd(a, b) = 1. The resulting relation on integers is c.e., hence finite-fold Diophantine
over N (FF), hence over Z via four squares (finitely many representations). Translate every integer unknown into a
K-unknown restricted by the finite-fold definition of Z; the coded tuple is determined by the element, so each element
has finitely many witnesses. (ii) ⇒ (iii): G is c.e. (iii) ⇒ (i): Z ∖ {0} = {n : ∃R ∈ E(K), (R, n) ∈ G}; for each n the
only R is nP, and its G-witnesses are finitely many; add {0}. "Some" ⇒ "every" passes through (i) and (ii). ∎

**Corollary 4.2 (PROVED, same assumptions).** If (i)–(iii) hold, then K has a finite-fold model of N, and Inf_K is
Π₂-complete, Fin_K Σ₂-complete (InfinitelyManyPointsAcrossRings, Theorem 3.1). The same with O_K in place of K.

**Remark 4.3 (models dodge Theorem 1.2).** Theorem 1.2 obstructs only definitions of subsets of S-integers. A model of N
need not sit in O_{K,S}: for E/K of rank 1 with E(K) = Z·P (no torsion), E(K) with the group law is a single-fold
Diophantine model of (Z, +, 0, 1) with no witnesses at all. The only missing piece for a finite-fold model of N is a
finite-fold Diophantine definition of the squaring graph {(nP, n²P)} (multiplication then follows from
2·abP = (a + b)²P − a²P − b²P, with the finitely many 2-torsion ambiguities). Under abc and KPV's hypotheses this graph
is Diophantine over Q, but only infinitely-fold (Section 3).

**Status of the topic question.**
- Does abc give a finite-fold (or single-fold) Diophantine definition of Z in Q or in quadratic fields? **No mechanism
  found; OPEN.** abc removes all unintended witnesses (Theorem 3.2, Remark 3.4) and nothing else.
- Exact levels of Inf(Q), Inf(O_K): **unchanged, OPEN** (Π₂, Σ₁-hard). They become Π₂-complete under FF if any of
  (i)–(iii) holds.
- The geometric target is exact: a curve-sparse, densely pointed variety of dimension ≥ 2, all of whose K-points are
  integral for a pencil with no multiple fibres, with no general-type orbifold fibration (under abc).

## 5. Self-check

- Theorem 1.2 uses finite-fold only for vertical curves; horizontal curves are excluded for any definition. Faltings
  and Siegel are used ineffectively; no algorithm is claimed.
- Theorem 1.2(c) is integrality for the polar divisor of π, not for the whole boundary; Y(K) are rational points.
- Theorem 2.1 uses abc over K (AbcInequalityFields); over Q, AbcInequalityRationals suffices for orbifold bases of
  genus 0 defined over Q (Belyi over Q), not in general.
- Theorem 3.2: weakest step; it reads KPV's inequalities (8.3)–(8.4) and checks that only δ ≠ 0 is used. KPV is a
  November 2026 preprint, not re-derived here; (X) and (Z) are their hypotheses, not announced statements.
- Theorem 4.1 assumes Z Diophantine in K (BB for Q; for quadratic K, abc_K + BB) and FF.
- Not checked: whether Lemma 4.1(i) of KPV holds over number fields (needed to transport KPV's Pheidas predicate to
  quadratic fields); whether Denef-type definitions of Z in O_K (Pell equations, whose solutions are indexed
  single-fold) can be made finite-fold, which would settle Inf(O_K) under FF without abc.
