# Proofs: Frobenius structures are logically inert

Status: informal, not independently audited. No computation is used as proof. The only conditional statement is Proposition 6. It names its hypothesis.

We say an expansion (R, Φ) of a ring or semiring R by extra operations Φ is **logically inert** if one of the following holds:
- every operation in Φ has an existentially definable graph in R, so the Diophantine problems of (R, Φ) and R are equivalent by a linear-size translation; or
- R and (R, Φ) both have decidable first-order theories.

## 1. Characteristic p

**Theorem 1.** In every ring of characteristic p, the Frobenius x ↦ x^p is a polynomial. More generally, every Frobenius power x ↦ x^{p^k} is a polynomial. Hence (R, Frob) is logically inert for every R of characteristic p.

*Proof.* Trivial. ∎

## 2. Characteristic one

Connes–Consani: the idempotent semifield R_max^+ = (R_{≥0}, max, ·) has the automorphisms Fr_λ(x) = x^λ for λ > 0. These play the role of Frobenius in characteristic one. The arithmetic site is the semiring Z_max = (Z ∪ {−∞}, max, +) with the action of N^× by Fr_n(x) = nx (in additive notation).

**Theorem 2.**
(a) For rational λ = a/b > 0, the graph of Fr_λ on R_max^+ (and on Q_max^+) is the quantifier-free definable set {(x, y) : y^b = x^a}. Here b-th roots in an idempotent semifield of this kind are unique.
(b) Th(R ∪ {−∞}, max, +) and Th(Q ∪ {−∞}, max, +) are decidable. Each is the theory of a divisible ordered abelian group with a bottom element, which has quantifier elimination (Robinson). Adding all Fr_λ for fixed rational λ keeps decidability by (a). In additive notation these are multiplications by rational scalars, i.e. the theory of ordered Q-vector spaces.
(c) Th(Z ∪ {−∞}, max, +, 1, {Fr_n}_{n ∈ N}) is decidable. It is interpretable in Presburger arithmetic, where Fr_n(x) = x + … + x (n times) and max is definable from the order.

*Proof.* (a) In (R_{≥0}, ·), the equation y = x^{a/b} is equivalent to y^b = x^a, because t ↦ t^b is injective on R_{≥0}. (b) and (c) are standard. ∎

So every fixed Frobenius in characteristic one is logically inert, and the characteristic-one semirings themselves are decidable. This includes the points of the arithmetic site over Z_max with the whole N^×-action, as long as each Frobenius is a separate unary function.

## 3. Variable Frobenius index

Now make the index of Frobenius a variable. Let Λ ∈ {N, Q, R} and consider the two-sorted structure

  C_Λ = ( Λ_{>0}, (Λ ∪ {−∞}, max, +, 1), Fr ),  where Fr(λ, x) = λx.

The index sort carries no operations of its own.

**Theorem 3.**
(a) The existential theory of C_N is Σ⁰₁-complete.
(b) The existential theory of C_Q is undecidable (Bhargava–Burungale, arXiv 2611.16130: Z is Diophantine in Q).
(c) The full first-order theory of C_R is decidable.

*Proof.* (a) Upper bound: C_N is computable, so its existential theory is Σ⁰₁. For the lower bound, embed N_{>0} into the element sort by λ ↦ Fr(λ, 1) = λ. Then the operations on the element sort are as follows:
- ordinary addition is the max-plus product;
- ordinary multiplication of two positive elements y and z is Fr(λ, z), where λ is an index with Fr(λ, 1) = y.

Every polynomial equation P = Q with nonnegative coefficients in unknowns ranging over N_{>0} becomes an existential formula of C_N. Allowing the value 0 by shifting n = m − 1 (with m ≥ 1), H10 over N reduces to it, and that is Σ⁰₁-complete by MRDP.

(b) Do the same with positive rationals, and write an arbitrary rational unknown as a difference λ − μ of positive ones. H10(Q) reduces to the existential theory of C_Q, and H10(Q) is undecidable by the cited theorem.

(c) C_R is interpretable in the real closed field (R, +, ·, <), so Tarski's theorem applies. ∎

**Reading.** With the Frobenius index fixed, the characteristic-one structures are decidable. With the index variable, the Diophantine level becomes exactly the H10 of the index ring:
- the arithmetic site (index N): Σ⁰₁;
- index Q: undecidable;
- the scaling site (index R): decidable.

The undecidability is supplied by the index ring's multiplication, not by the characteristic-one semiring.

## 4. Characteristic zero, global

**Theorem 4.**
(a) Z has a unique Λ-structure, with ψ_p = id. Buium's δ_p on Z is (x − x^p)/p, a polynomial with an existential graph. So (Z, ψ, δ) is logically inert. The details, including the Fermat-quotient and Carmichael statements, are in `LambdaRingPointsComplexityLadder`, Theorem 4.
(b) For a number field K ≠ Q, the ring O_K has no family of Frobenius lifts at all primes (`ObstructionsAbsoluteFrobeniusDerivation`, K1). So there is no global Λ-structure to adjoin.
(c) Z is the initial Λ-ring. In Borger's geometry, Spec Z is therefore the final F₁-scheme, and Spec Z ×_{F₁} Spec Z = Spec(Z ⊗_Z Z) = Spec Z. The Λ-world contains no non-diagonal arithmetic surface.

*Proof.* (a) Z has only the identity endomorphism. (b) This is K1, by Minkowski's theorem. (c) The coproduct of Λ-rings is the tensor product, and Z ⊗ Z = Z. ∎

## 5. Mixed characteristic, local

Let W = W(F̄_p), the completion of the maximal unramified extension of Z_p, with Witt Frobenius σ. Buium's δ-ring structure on W is δ(x) = (σ(x) − x^p)/p.

**Theorem 5.** For each prime p, the first-order theory of (W, +, ·, δ) is decidable. Hence systems of arithmetic differential equations in Buium's sense over Ẑ_p^{ur} are decidable for each fixed p.

*Proof.* δ and σ are interdefinable without quantifiers: σ(x) = x^p + pδ(x). Bélair, Macintyre and Scanlon (*Model theory of the Frobenius on the Witt vectors*, Amer. J. Math. 2007) give a relative quantifier elimination and a complete axiomatisation for (W(F̄_p)[1/p], σ) with the valuation, relative to the residue difference field and the value group. The residue difference field is (F̄_p, x ↦ x^p), which is interdefinable with ACF_p by Theorem 1, and so decidable. The value group is Z with trivial action. Hence the theory is decidable, and W is a definable subring. ∎

*Caveat.* The decidability step is derived from the cited relative quantifier elimination and axiomatisation. We did not recheck every hypothesis of that paper against this exact signature with δ.

So the local Frobenius lift adds a layer, but over a decidable base it stays decidable. The global lift is trivial (Theorem 4). No Frobenius-lift structure moves the Diophantine level of a ring.

## 6. Consequence for absolute-shtuka structures

**Proposition 6 (conditional on (AS-def)).** Hypothesis (AS-def): an absolute-shtuka / F₁-curve structure on Spec Z whose Frobenius maps φ_m (m ≥ 1) and log-derivation N act on rings R that are finitely generated over Z, and whose graphs are existentially definable in the ring language of R.

Under (AS-def), the Diophantine problems of (R, φ_m, N) and of R coincide up to linear-size translation. In particular, no such structure changes the decidability of H10(Z) or H10(Q), or the position of any Manin-hierarchy problem.

Any effect of an absolute-shtuka structure on Diophantine questions must therefore come from a non-definable ingredient. The natural candidate is the archimedean (metric) component singled out in `ObstructionsAbsoluteFrobeniusDerivation`.

*Proof.* Replace each occurrence of φ_m or N by a fresh unknown constrained by the existential definition of its graph. ∎

The proposition is elementary. Its content is a classification. In characteristic p, characteristic one and global characteristic zero, the Frobenius structures that exist unconditionally are definable (Theorems 1, 2, 4). The one that is not definable, the local Witt Frobenius, is decidable over a decidable base (Theorem 5). None of the Frobenius structures examined can carry Diophantine hardness. Hardness sits in the additive structure of the global ring Z, or in a variable Frobenius index, which is that ring's multiplication in disguise (Theorem 3).
