# Single-fold definitions of N inside Z, and exact solution counts over Z

Written proof, not independently audited.

## 0. Definitions and hypotheses

A set A ⊆ Z^k is **single-fold Diophantine over Z** if there is F ∈ Z[a_1, …, a_k, w_1, …, w_m] such that for every
a ∈ Z^k the number of w ∈ Z^m with F(a, w) = 0 is 1 if a ∈ A and 0 otherwise. Same over N with a ∈ N^k, w ∈ N^m.

Write #_R(P) for the number of solutions of P = 0 in R^n (a cardinal ≤ ℵ₀).

Hypotheses named where used:
- **SF_N** (single-fold theorem over N): every c.e. subset of N^k is single-fold Diophantine over N. Claimed in a 2026
  preprint (OpenAI) with a simplified proof by Cantone–Omodeo (arXiv 2611.38234); not checked here.
- **SF_{N⊆Z}**: N is single-fold Diophantine over Z. Open; this is the question studied here.

The repository package SolutionCountLevelsUnderSingleFoldRepresentations shows that SF_N together with SF_{N⊆Z} makes
"exactly k integer solutions" d.c.e.-complete over Z; InfinitelyManySolutionsAndTwoUnknowns (A7.1, A7.2) shows that
one auxiliary unknown never suffices and that quadratic-form, norm-form, Pell and Vieta definitions are never
single-fold.

## 1. Equivalent forms of SF_{N⊆Z}

**Lemma 1.1 (integer parameters over N).** Under SF_N, every c.e. A ⊆ Z^k is single-fold Diophantine with parameters
in Z and unknowns in N: there is P with a ∈ A ⟺ exactly one y ∈ N^m has P(a, y) = 0, and none otherwise, for every
a ∈ Z^k.

*Proof.* Let A′ = {(u, v) ∈ N^{2k} : u_i v_i = 0 for all i, and u − v ∈ A}. It is c.e.; take a single-fold
representation P′(u, v, y) over N. Put P(a, u, v, y) := P′(u, v, y)² + Σ_i (a_i − u_i + v_i)² + Σ_i (u_i v_i)². For
a ∈ Z^k the only (u, v) ∈ N^{2k} with u − v = a and u_i v_i = 0 is u = max(a, 0), v = max(−a, 0) (coordinatewise),
so the solution count in (u, v, y) is the count of y for that (u, v), i.e. 1 or 0 according as a ∈ A. ∎

**Theorem 1.2.** Under SF_N the following are equivalent:
- (i) SF_{N⊆Z};
- (ii) every c.e. A ⊆ Z^k is single-fold Diophantine over Z;
- (iii) there is an affine variety V ⊆ A^{1+m} defined over Z whose integer points project injectively onto N under
  the first coordinate;
- (iv) the graph {(x, 2^x) : x ∈ N} is single-fold Diophantine over Z.

*Proof.* (i) ⟺ (iii) is the definition (V is the zero set of F). (ii) ⇒ (i) and (ii) ⇒ (iv) are special cases (the
graph is c.e.). (iv) ⇒ (i): if G(x, w, v) single-fold defines the graph, then x ∈ N iff there is exactly one (w, v) with
G(x, w, v) = 0, and none if x ∉ N, since 2^x is defined (and unique) exactly for x ∈ N. (i) ⇒ (ii): take P from Lemma
1.1 and a single-fold definition D(y, u) of N over Z; then a ∈ A iff exactly one (y, u_1, …, u_m) ∈ Z^{m + m·r} satisfies
P(a, y)² + Σ_j D(y_j, u_j)² = 0: the y_j are forced into N, each with exactly one u_j, and then the y-count is that of
Lemma 1.1. ∎

So the question is purely geometric: a variety over Z whose integer points sit bijectively over N. Positivity has no
algebraic meaning over Z; (iv) isolates the one natural mechanism that has it, namely integrality of 2^x.

**Remark 1.3 (pinned sets).** The image f(Z) of an injective polynomial map f : Z → Z is single-fold over Z with one
unknown (x = f(w)). Examples: the triangular numbers, since w ↦ w(2w + 1) is a bijection Z → {j(j+1)/2 : j ≥ 0}
(w ≥ 0 gives j = 2w, w < 0 gives j = −2w − 1); the odd squares, via w ↦ (4w + 1)² (exactly one of ±v is ≡ 1 mod 4 for odd
v). These sets have density zero, consistent with A7.1 of the companion package (one auxiliary unknown cannot reach a
positive-density subset of N). The obstacle to extending them to all of N is that every unique-representation scheme
we know (x = s² + b with 0 ≤ b ≤ 2s, Cantor pairing, greedy sums) needs a further positivity certificate for a
remainder of size about √x, so the recursion does not close with a fixed number of unknowns.

**Remark 1.4 (reduction to degree 4).** If SF_{N⊆Z} holds, it holds with F of degree ≤ 4: replace each monomial of degree
≥ 3 by new unknowns equal to products of two old ones (each new unknown is determined, so the count is unchanged) and
sum the squares of the resulting equations of degree ≤ 2.

## 2. The exponential version is unconditional

Exponential Diophantine equations over Z: terms built from integer unknowns with +, ·, and x^y; we use the convention
that an assignment is a solution only if every exponent that occurs is ≥ 0 (otherwise the term is undefined).

**Theorem 2.1.** For every k ≥ 1, the set of exponential Diophantine equations over Z with exactly k solutions is
d.c.e.-complete. For k = 0 it is Π₁-complete.

*Proof.* Upper bound: "at least j solutions" is Σ₁ (search), so "exactly k" = "≥ k and not ≥ k + 1" is d.c.e.

Hardness. Single-fold exponential Diophantine representations exist over N for every c.e. set (Matiyasevich 1974;
Jones–Matiyasevich 1984, register-machine proof; used as cited): there is an exponential polynomial identity E(i, b, y)
such that b ∈ W_i iff exactly one y ∈ N^m satisfies it, uniformly in i. Over Z, add for each unknown y_j (and for b)
a new unknown s_j and the equation s_j = 2^{y_j}: by the convention this has a solution iff y_j ≥ 0, and then exactly
one s_j. So the Z-count of the new equation (in b, y, s) equals the N-count of E(i, b, y) in (b, y), namely |W_i|.

Given e, let i(e) be an index of B_e := W_e × {0, …, k − 1} (coded into N). Then the Z-count is k·|W_e|, which equals
k iff |W_e| = 1. Since {e : |W_e| = 1} is d.c.e.-complete (difference of the Σ₁-complete sets "≥ 1" and "≥ 2"; standard),
"exactly k" is d.c.e.-hard. For k = 0: count 0 iff W_e = ∅, Π₁-complete. Conjunctions of equations are turned into
one equation by summing squares. ∎

**Corollary 2.2.** For exponential Diophantine equations over Z, the full level classification of the companion
package (Theorem 1.1 there: every solution-count property {#P ∈ M} with M ∩ ω computable is m-c.e.-, co-m-c.e.-,
Σ₂- or Π₂-complete) holds unconditionally.

*Proof.* The proof of 2.1 gives #_Z(new equation) = |W_i| for every i, i.e. a many-one equivalence between
{e : |W_e| ∈ M} and {P : #_Z P ∈ M} (the reverse reduction: the solution set of P is c.e.). Apply the companion
classification. ∎

The difference from the polynomial case is exactly Theorem 1.2(iv): with exponentials the graph of 2^x is available
for free.

## 3. A uniformly finite-fold definition would almost suffice

**Proposition 3.1.** Assume SF_N, and suppose N has a **uniformly c-fold** definition over Z: an F(x, w) with exactly c
integer witnesses w for every x ∈ N and none for x ∉ N. Let m₀ be the number of unknowns of a universal single-fold
representation over N. Then "exactly k integer solutions" (polynomials over Z) is d.c.e.-complete for every
k ≥ c^{m₀+1}.

*Proof.* As in 2.1, with each of the m₀ + 1 natural unknowns (b, y) replaced by its c witnesses: the Z-count of the
system for B is c^{m₀+1}·|B|. Write k = c^{m₀+1} q + t, 0 ≤ t < c^{m₀+1}, q ≥ 1. Take B_e := W_e × {0, …, q − 1} and
add, as a disjoint alternative selected by a flag f ∈ {0, 1} (f(f − 1) = 0; when f = 0 the other block is forced to a
point, when f = 1 the first block is forced to a point), a fixed equation with exactly t integer solutions (e.g.
∏_{j<t}(u − j) = 0). The total count is c^{m₀+1} q |W_e| + t, which is k iff |W_e| = 1. ∎

For k below c^{m₀+1} the argument gives nothing; for c = 1 this is the companion package's statement. We do not know a
uniformly c-fold definition of N in Z for any c: four squares, three triangular numbers and binary forms all have
non-constant representation numbers.

## 4. Status

- SF_{N⊆Z}: OPEN. Reformulated as (iii)/(iv) of Theorem 1.2.
- Exact counts over Z for polynomial equations: d.c.e.-complete under SF_N + SF_{N⊆Z} (companion), and for k ≥ c^{m₀+1}
  under SF_N plus a uniformly c-fold definition (Proposition 3.1). Unconditionally only Σ₁/Π₁-hardness is known
  (companion, 2.4).
- Exponential equations over Z: all levels unconditional (Theorem 2.1, Corollary 2.2).

## 5. References

- Yu. Matiyasevich, Existence of noneffectivizable estimates in the theory of exponential Diophantine equations, Zap.
  Nauchn. Sem. LOMI 40 (1974); J. Soviet Math. 8 (1977) (single-fold exponential Diophantine representations; used as
  cited).
- J. P. Jones and Yu. Matiyasevich, Register machine proof of the theorem on exponential Diophantine representation of
  enumerable sets, J. Symbolic Logic 49 (1984) (used as cited).
- M. Davis, On the number of solutions of Diophantine equations, Proc. AMS 35 (1972).
- C. Smoryński, A note on the number of zeros of polynomials and exponential polynomials, J. Symbolic Logic 42 (1977).
- The single-fold preprint over N (OpenAI, Sept. 2026) and D. Cantone, E. G. Omodeo et al., arXiv 2611.38234 (not
  checked).
- Same repository: SolutionCountLevelsUnderSingleFoldRepresentations, InfinitelyManySolutionsAndTwoUnknowns.

## 6. Weakest steps

1. Theorem 2.1 quotes the single-fold exponential representation theorem without re-reading the sources; the
   uniformity in the index i is standard (universal representation) but taken as cited.
2. The convention on negative exponents matters: if negative exponents were allowed with rational values, the gadget
   s = 2^y would need a separate integrality argument (it still forces y ≥ 0, since 2^y ∈ Z iff y ≥ 0, but then the
   language is no longer over Z).
3. Corollary 2.2 relies on the companion classification theorem as stated there.
