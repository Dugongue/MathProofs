# Hilbert's tenth problem over quadratic fields under the announced abc: proofs

"Announced" refers to the Lean statements of L. Alpöge and coauthor (December 2026), released without proofs. "BB"
means: assuming Bhargava–Burungale (arXiv 2611.16130), i.e. that Z is Diophantine in Q, together with the Pheidas
predicate constructed in that work (Burungale's Definition 3.1 and Propositions 3.2, 3.14 as used by Pasten–Vidaux).

## 0. The announced statement, read exactly

`AbcInequalityFields.Statement` is a conjunction of three inequalities. We use only the first,
`SharpInequalityAllDegrees`: for all d, n ∈ N, every number field F with [F : Q] = d, and every x ∈ F with x ≠ 0, 1,

    h(x) ≤ (1 + 1/(n+1)) · (N(x) + log|disc F| / d) + C(d, n),

with C(d, n) = 2^2^2^((d+3)!^(80(d+1)) · (n+2)^(d+1)). Here h(x) = logHeight₁(x)/[F : Q] is the absolute logarithmic
Weil height of x, and

    N(x) = (1/[F : Q]) · Σ_{v : v(x) ≠ 0 or v(x − 1) ≠ 0} log N(v),

the sum over finite places v of F. A finite place with v(x) < 0 also has v(x − 1) < 0, so the index set is exactly the
set of places where x reduces to 0, 1 or ∞, each counted once. Thus N(x) is the truncated counting function
N^(1)([0] + [1] + [∞], x) of Vojta's theory, with no error term.

**Lemma 0.1 (reading).** For every number field K and every ε > 0 there is a constant C_{K,ε} with

    (1 − ε) h(x) ≤ N^(1)([0] + [1] + [∞], x) + C_{K,ε}   for all x ∈ K ∖ {0, 1}.

So the announced statement implies the abc conjecture over K in the form V_K of Pasten–Vidaux (Vojta's conjecture for
P¹ with truncated counting function and the divisor [0] + [1] + [∞]), for every K, with explicit constants.

*Proof.* Fix d = [K : Q] and choose n with 1/(n+1) ≤ ε. The announced inequality gives
h(x) ≤ (1 + ε)N(x) + (1 + ε) log|disc K|/d + C(d, n), hence N(x) ≥ h(x)/(1 + ε) − C′ ≥ (1 − ε)h(x) − C′. ∎

## 1. Quadratic fields

**Theorem 1.1 (KNOWN-IMPLICATION; Pasten–Vidaux, arXiv 2611.24748, Theorem 1.1).** Let K be a number field. Assume
(i) the abc conjecture over K, and (ii) there is an elliptic curve E over Q with 0 < rank E(Q) = rank E(K). Assume BB.
Then Z is Diophantine in K.

Pasten–Vidaux use (i) only through V_K for the divisor D_G of one fixed squarefree G ∈ Z[T] of degree ≥ 7, which they
derive from the case [0] + [1] + [∞] by the Belyi-map argument of Elkies and Granville; and they use BB through the
Pheidas predicate of Burungale (their Theorem 3.1) and through "Z is Diophantine in Q" in the last line. (ii) holds for
every quadratic K by Zywina (arXiv 2505.16960), giving their Corollary 1.2.

**Theorem 1.2 (CONDITIONAL on AbcInequalityFields.lean, conjunct `SharpInequalityAllDegrees` at d = 2, and BB).**
For every quadratic field K:
(a) Z is Diophantine in K;
(b) H10(K), for polynomials with coefficients in Z, is Σ₁-complete, and in fact 1-equivalent (computably isomorphic)
to the halting set.

*Proof.* (a) Lemma 0.1 gives hypothesis (i) of Theorem 1.1, Zywina gives (ii), and BB is assumed. (b) Given (a) with
a Diophantine definition x ∈ Z ⟺ ∃y ∈ K^m P(x, y) = 0, every Diophantine equation over Z translates into one over K by
restricting each unknown to Z, so H10(Z) ≤_m H10(K). H10(K) is c.e. (K is computable), so it is m-complete, hence
creative, hence 1-complete by Myhill's theorem. Coefficients: P may be taken with coefficients in Z, since a K-
parameter θ (a root of a monic f ∈ Z[T] generating K) can be replaced by an unknown t with f(t) = 0; the other root of
f in K is the Galois conjugate of θ, and the conjugated definition defines the conjugate of Z, which is Z. ∎

Only the ineffective content of the announcement is used: abc over each fixed quadratic field with some constant.
The explicit constant and the uniformity in the field are not needed for Theorem 1.2.

## 2. Higher degree

**Theorem 2.1 (CONDITIONAL on `SharpInequalityAllDegrees` at d = [K : Q], and BB).** If K is a number field and some
elliptic curve E over Q has 0 < rank E(Q) = rank E(K), then Z is Diophantine in K and H10(K) is 1-complete. The same
holds for every subfield of such a K (rank stability passes to subfields, since
rank E(Q) ≤ rank E(K′) ≤ rank E(K) for Q ⊆ K′ ⊆ K).

*Proof.* As in Theorem 1.2, with (ii) as hypothesis. ∎

**Corollary 2.2 (CONDITIONAL, same hypotheses; uses Mazur–Rubin, Diophantine stability, Theorem 1.2, cited).** Let E
be an elliptic curve over Q of rank 1 without complex multiplication (for example the curve of conductor 37 of rank 1).
Mazur and Rubin prove that for a set of primes ℓ of positive density, and every n ≥ 1, there are infinitely many cyclic
extensions L/Q of degree ℓ^n with E(L) = E(Q). For each such L, Z is Diophantine in L and H10(L) is 1-complete. In
particular, under the announcement and BB, Hilbert's tenth problem has a negative answer over infinitely many cyclic
number fields of each degree ℓ^n, ℓ in a set of primes of positive density.

(The Mazur–Rubin theorem applies to simple abelian varieties all of whose geometric endomorphisms are defined over the
base field; a non-CM elliptic curve over Q qualifies. We cite the statement and did not re-read its proof.)

**Lemma 2.3 (PROVED; descent of Diophantine definitions).** If L/K is a finite extension and a subset A ⊆ K is
Diophantine over L (as a subset of L), then A is Diophantine over K.

*Proof.* Fix a K-basis ω_1, ..., ω_r of L. If A = {x ∈ L : ∃y ∈ L^m P(x, y) = 0}, write y_j = Σ_i y_{ji} ω_i with
y_{ji} ∈ K and expand P(x, y) = Σ_i Q_i(x, (y_{ji})) ω_i with Q_i over K (coefficients of P expanded in the basis,
products reduced by the structure constants). For x ∈ K, x ∈ A iff ∃(y_{ji}) ∈ K^{mr} with all Q_i = 0. ∎

So the class of number fields in which Z is Diophantine is closed under subfields; this is used only to note that the
class in Theorem 2.1 is closed under subfields independently of the rank argument.

## 3. Finitely generated fields

The project package HilbertTenthResidueCores (Theorem 9 and Corollaries 10–11) proves: for a finitely generated field
K = F(V) of characteristic 0 and a number field F′ over which V has a smooth point, H10(F′) ≤_m H10(K) if V(F′) is
Zariski dense or F′ has a real place; for totally imaginary F′ with V(F′) not dense this was conditional on an unpublished
residue-field result (its item L7).

**Corollary 3.1 (CONDITIONAL on `SharpInequalityAllDegrees` at d = 2 and BB).** If V has a smooth point over a real
quadratic field, or over an imaginary quadratic field F′ with V(F′) Zariski dense, then H10(F(V)) is Σ₁-complete. With
the residue-field input L7, the same holds whenever V has a smooth point over any quadratic field.

*Proof.* Theorem 1.2 gives H10(F′) Σ₁-complete; compose with the cited reduction. H10(F(V)) is c.e. ∎

## 4. What the announcement does not reach

- Number fields of degree ≥ 3 for which no rank-stable elliptic curve over Q is known. Pasten–Vidaux need E over Q
  because their set 𝒜 of ratios ξ(U)/ξ(V) must consist of rational numbers, so that the Pheidas predicate (whose
  property (Ph1) concerns rational numbers only) applies and so that σ(λ) = λ for every embedding σ. Rank-stable curves
  over intermediate fields (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman give, for each quadratic extension L/K, a curve
  over K of positive rank stable in L) would allow induction up quadratic towers only if a Pheidas-type predicate with
  (Ph1) for elements of the intermediate field were available. We found none. Even with such a predicate the argument
  would produce a Diophantine set Y with Z ⊆ Y ⊆ k (k the intermediate field), not Y ⊆ Q, and one would still need k
  Diophantine in L to use the inductive definition of Z in k. We record this route as open, not as a reduction.
- Infinite algebraic extensions (Q^ab, Q(E_tors)): the announced inequality has constants depending on the degree and
  on log|disc F|/[F : Q], both unbounded there.
- Uniformity in K. With explicit constants (the announced C(2, n)), every O(1) in Pasten–Vidaux becomes explicit
  except possibly the finite set S_Φ of the Pheidas predicate and the choice of E; if both are computable from K, the
  Diophantine definition of Z in K is computable from K. We did not check this.

## 5. Self-check

- Field: the announced statement quantifies over every number field of degree d, so it applies to each quadratic K.
  Integral versus rational: Pasten–Vidaux need abc for elements of K (rational points of P¹), which is what is
  announced.
- Radical normalisation: the announced counting function uses log N(v) without ramification weights, the same as the
  truncated counting function N^(1) up to O(1); Lemma 0.1 needs no comparison beyond that.
- The Belyi step (abc over K ⇒ V_K for D_G) is classical and is asserted by Pasten–Vidaux; we did not re-derive it. It
  needs only abc over K itself because G has rational coefficients, so the Belyi map can be chosen over Q.
- Dependence on BB is essential (Pasten–Vidaux prove Q Diophantine in K, then use Z Diophantine in Q). Weakest step:
  the unaudited inputs (Bhargava–Burungale, and Pasten–Vidaux itself, a November 2026 preprint).
- Consistency with the project: the project's open item "number fields other than Q" (HilbertTenthResidueCores, L14)
  becomes conditional on the announcement for quadratic fields; the collapse "every listable ring with a Diophantine
  model of Z is Diophantine-equivalent to Z" (DiophantineInterpretabilityBetweenRings) then places all quadratic
  fields in the class of Z, consistently with the Galois-source partition (their undecidability is arithmetic, through
  an interpretation of Z). No project theorem conflicts.
