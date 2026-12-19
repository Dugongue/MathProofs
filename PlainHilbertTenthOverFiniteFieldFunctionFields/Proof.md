# Plain Hilbert's tenth problem over 𝔽_q(t) and 𝔽_q((t)): proofs

Status: written proof, not independently audited.

## 0. Conventions

For a field K, **H10(K)** is the set of finite systems of polynomial equations with integer coefficients (no parameters, in particular no constant for t) that have a solution in K. For a system X in n unknowns we write deg X for the maximum total degree of its equations, and X_p for its reduction modulo p, an affine 𝔽_p-scheme in 𝔸^n. q is always a power of p. "Geometrically integral" is over the relevant finite field. The degree of a closed subset of 𝔸^n is the sum of the degrees of its irreducible components over the algebraic closure.

Since a ≠ 0 is equivalent to ∃w (aw = 1), H10(K) is many-one equivalent to the existential theory Th∃(K) of K in the ring language without parameters.

## 1. Literature status (used as cited)

- **With a constant for t, rational function field.** Th∃(𝔽_q(t), t) is undecidable: Pheidas (Invent. Math. 103, 1991) for odd p, Videla (1994) for p = 2. Anscombe and Fehm, *Universal-existential theories of fields* (arXiv 2405.12771, Proc. Edinburgh Math. Soc.), Corollary 5.10: for finite k, Th∃(k(t), t) is many-one equivalent to the parameter-free ∀¹∃-theory of k(t). The device is that t ↦ s extends to a field endomorphism of k(t) for every s ∉ k, so the existential type of t is the smallest among the non-constants. Their Theorem 1.4 gives the Laurent-series analogue in the valued-field language. We had found the same endomorphism argument independently and do not claim it.
- **Plain existential theory of 𝔽_q(t).** *Updated 2026-12-18:* undecidable, in fact c.e.-complete. See Fehm, arXiv 2612.11560, for 𝔽_q(t), and Goel, Hexagon 2612.04094v1, Corollary B, for every infinite finitely generated field. When this file was written it was listed as open by Anscombe–Fehm (op. cit.) and in the background package on residue cores. By specialisation, H10(𝔽_q(t_1, …, t_n)) = H10(𝔽_q(t)) for n ≥ 1.
- **𝔽_q((t)) without t.** Th∃(𝔽_q((t))) is decidable: Anscombe–Fehm, Algebra & Number Theory 10 (2016).
- **𝔽_q((t)) with t.** The existential theory is decidable assuming resolution of singularities (Denef–Schoutens 2003). Anscombe–Dittmann–Fehm (Algebra & Number Theory 17 (2023), arXiv 2205.05438) axiomatise it assuming the weaker hypothesis (R4). Anscombe–Fehm, *Existential fragments of theories of henselian valued fields* (arXiv 2601.17395), give an unconditional axiomatisation, and hence decidability, of the ∃₃-fragment (three existential quantifiers) in the valued-field language with t. The general unconditional case is open.

The rest of this file concerns the plain problem H10(𝔽_q(t)) and its relation to H10(𝔽_q) and H10(𝔽_q((t))).

## 2. Geometric form of the plain problem

**Lemma 2.1 (image closure).** Let K ⊇ 𝔽_q be a field in which 𝔽_q is relatively algebraically closed. Let x ∈ X(K) for an affine 𝔽_q-scheme X of finite type, and let W ⊆ X be the Zariski closure of the image of x: Spec K → X. Then W is a geometrically integral 𝔽_q-variety and 𝔽_q(W) embeds in K over 𝔽_q. If W is a point, it is an 𝔽_q-point.

*Proof.* W is integral, and x factors through the generic point of W, which gives an embedding 𝔽_q(W) ↪ K. 𝔽_q is algebraically closed in K, hence in 𝔽_q(W). Since 𝔽_q is perfect, an integral variety whose function field contains 𝔽_q as an algebraically closed subfield is geometrically integral. If dim W = 0, then 𝔽_q(W) is finite over 𝔽_q and embeds in K, so it equals 𝔽_q. ∎

**Proposition 2.2 (rational curves).** For a system X and a prime power q, X has a solution in 𝔽_q(t) if and only if X_q has an 𝔽_q-point or X_q contains a geometrically integral curve of geometric genus 0. In the second case the curve is birational over 𝔽_q to ℙ¹.

*Proof.* Apply Lemma 2.1 with K = 𝔽_q(t). Then trdeg 𝔽_q(W) ≤ 1. If W is a point, it is an 𝔽_q-point. Otherwise 𝔽_q(W) is a subfield of 𝔽_q(t) of transcendence degree 1. By Lüroth's theorem it is 𝔽_q(s) for some s, so W is a geometrically integral rational curve. Conversely, an 𝔽_q-point is a solution. If C ⊆ X_q is a geometrically integral curve of geometric genus 0, its smooth projective model is a genus-0 curve over a finite field. That curve has a rational point (Chevalley–Warning applied to the conic), so it is ℙ¹, and 𝔽_q(C) ≅ 𝔽_q(t). The generic point of C is then a solution in 𝔽_q(t). ∎

**Corollary 2.3 (invariance).** H10(K) = H10(𝔽_q(t)) for every K in the following list: 𝔽_q(t_1, …, t_n) with n ≥ 1; the perfect closure 𝔽_q(t)^{1/p^∞}; every function field of a geometrically integral curve of genus 0 over 𝔽_q; every field between 𝔽_q(s) and 𝔽_q(t) for some s ∉ 𝔽_q.

*Proof.* For the first, use specialisation (background package). For the perfect closure, any finite set of its elements lies in 𝔽_q(t^{1/p^m}) ≅ 𝔽_q(t). The third follows from 𝔽_q(C) ≅ 𝔽_q(t), as in 2.2. For the fourth, such a field is purely transcendental of degree 1 by Lüroth. ∎

**Remark 2.4 (one equation suffices).** Let N(u, v) = u² − a v² with a ∈ 𝔽_p a non-square if p is odd, and N(u, v) = u² + uv + v² if p = 2. In 𝔽_q(t), for q = p (or whenever N stays anisotropic over 𝔽_q), N(u, v) = 0 forces u = v = 0. Otherwise the root u/v of an irreducible quadratic over 𝔽_q would lie in 𝔽_q(t), and 𝔽_q is algebraically closed there. Nesting N turns any system into a single equation with the same solutions. The coefficient a is an integer, so no parameter is used.

**Proposition 2.5 (strict chain).** For every p,

  H10(𝔽_p) ⊊ H10(𝔽_p(t)) ⊊ H10(𝔽_p((t))).

The outer two are decidable: the first trivially, the last by Anscombe–Fehm 2016.

*Proof.* The inclusions are clear. The system (x^p − x) y = 1 is solvable in 𝔽_p(t) (x = t) but not in 𝔽_p. For the second gap, take an elliptic curve E over 𝔽_p with affine Weierstrass equation g(x, y) = 0 and integer lifts of its coefficients. Let P_1, …, P_m be its affine 𝔽_p-points, and let X be the system g(x, y) = 0, w·∏_i (x − x(P_i)) = 1. A solution in 𝔽_p(t) is a point of E(𝔽_p(t)). Such a point is constant: a non-constant one would give a non-constant map from ℙ¹ to E, which is impossible because E has genus 1. So x and y lie in 𝔽_p, the point is some P_i, and the second equation fails. In 𝔽_p((t)), the kernel of reduction E(𝔽_p[[t]]) → E(𝔽_p) is the group of points of the formal group, which is infinite. Its non-zero points have v(x) < 0, so x ∉ 𝔽_p and x ≠ x(P_i) for every i, and w exists. ∎

## 3. Decidable fragments

**Proposition 3.1 (dimension ≤ 1).** There is an algorithm that, given p and a system X with dim X_p ≤ 1, decides whether X has a solution in 𝔽_p(t). In particular all systems in at most two unknowns are decided.

*Proof.* By Proposition 2.2 the answer is yes iff X_p(𝔽_p) ≠ ∅, which is a finite check, or some 1-dimensional 𝔽_p-irreducible component C of X_p is geometrically integral of geometric genus 0. A rational curve in X_p is an irreducible curve, so it is a component when dim X_p ≤ 1. Primary decomposition over 𝔽_p, the absolute irreducibility test and the computation of the geometric genus are all effective. In two unknowns, X_p is either all of 𝔸² (which has 𝔽_p-points) or has dimension ≤ 1. ∎

**Proposition 3.2 (one quadratic equation).** Let f ∈ ℤ[x_1, …, x_n] with f mod p of degree exactly 2. Then f = 0 is solvable in 𝔽_p(t) if and only if f mod p is geometrically irreducible or has a zero in 𝔽_p. This is decidable.

*Proof.* Suppose f is geometrically irreducible, and let Q̄ ⊂ ℙ^n be the closure of Q = {f = 0}. Q̄ has an 𝔽_p-point by Chevalley–Warning (a quadratic form in n + 1 ≥ 3 variables; for n = 1 a geometrically irreducible quadratic in one variable does not exist). We claim that Q̄ has a smooth 𝔽_p-point. If every 𝔽_p-point were singular, Q̄ would be a cone with vertex the singular linear space L, which is defined over 𝔽_p, over a non-degenerate quadric Q′ in a complementary space. Q′ has dimension ≥ 1: if it had dimension 0 it would be two geometric points, and Q̄ would be geometrically reducible. So Q′ has an 𝔽_p-point by Chevalley–Warning, and it is smooth on Q′. The corresponding points of Q̄ off L are smooth 𝔽_p-points, a contradiction. Projection from a smooth 𝔽_p-point makes Q̄ birational to ℙ^{n−1} over 𝔽_p. Q is a non-empty open subset of Q̄, since f has degree 2 and Q̄ is not contained in the hyperplane at infinity. So Q contains a dense open subset isomorphic to an open subset of 𝔸^{n−1}, and it contains rational curves. Hence it has solutions in 𝔽_p(t).

If f is geometrically reducible, f = c ℓ_1 ℓ_2 with ℓ_i affine-linear over 𝔽_{p²}. If the ℓ_i are defined over 𝔽_p, or f = c ℓ², the zero set contains an 𝔽_p-rational affine hyperplane, which has 𝔽_p-points. Otherwise ℓ_1 and ℓ_2 are Galois conjugate. A solution in 𝔽_p(t) is Galois-fixed, so it lies on both, that is, in the 𝔽_p-linear space {ℓ_1 = ℓ_2 = 0}. That space has a solution iff it is non-empty, iff it has an 𝔽_p-point. ∎

## 4. Large characteristic: the plain problem collapses to 𝔽_q

**Lemma 4.1 (descent to a geometrically integral envelope).** Let Y be an 𝔽_q-irreducible closed subset of 𝔸^n and W ⊆ Y a geometrically integral closed subvariety. Let Z_1, …, Z_m be the irreducible components of Y over the algebraic closure. Then W ⊆ Z_1 ∩ … ∩ Z_m, and this intersection is defined over 𝔽_q.

*Proof.* W over the algebraic closure is irreducible, so it lies in some Z_i. Galois permutes the Z_j transitively (Y is 𝔽_q-irreducible) and fixes W, so W lies in every Z_j. The intersection is Galois-stable, hence defined over 𝔽_q (𝔽_q is perfect). ∎

Iterating, starting from an 𝔽_q-irreducible component of X_q that contains W and passing at each step to an 𝔽_q-irreducible component of the intersection that contains W, the dimension drops strictly while m ≥ 2. So after at most n steps we reach a **geometrically integral** closed Y* with W ⊆ Y* ⊆ X_q.

*Degree bound.* We use the Bézout inequality of Heintz (Theoret. Comput. Sci. 24, 1983), used as cited: deg(V ∩ V′) ≤ deg V · deg V′, and deg V(f_1, …, f_s) ≤ d^n when deg f_i ≤ d. Put D_0 = d^n and D_{k+1} = D_k^{D_k}. Every component of X_q has degree ≤ D_0, and it has at most D_0 geometric components. If the current set has degree ≤ D_k, its geometric components number at most D_k and each has degree ≤ D_k, so their intersection has degree ≤ D_k^{D_k} = D_{k+1}. Hence deg Y* ≤ D(n, d) := D_n, a computable function of n and d.

**Theorem 4.2 (collapse).** Let q_0(n, d) = 15·D(n, d)^{13/3}. Let K be any field containing 𝔽_q in which 𝔽_q is relatively algebraically closed: for example 𝔽_q(t), 𝔽_q(t_1, …, t_m), 𝔽_q((t)), the function field of any geometrically integral 𝔽_q-variety, or a henselisation. If q > q_0(n, d), then a system X in n unknowns of degree ≤ d has a solution in K if and only if it has a solution in 𝔽_q.

*Proof.* Let x ∈ X(K). Lemma 2.1 gives a geometrically integral W. If W is a point, it is an 𝔽_q-point. Otherwise Lemma 4.1 and the degree bound give a geometrically integral Y* ⊆ X_q of positive dimension and degree ≤ D(n, d). By the explicit Lang–Weil estimate of Cafure and Matera (Finite Fields Appl. 12 (2006)), used as cited, an absolutely irreducible 𝔽_q-variety of positive dimension and degree δ has an 𝔽_q-point once q > 15 δ^{13/3}. So Y*(𝔽_q) ≠ ∅. The converse is trivial. ∎

*Remarks.* (a) A non-effective version of 4.2 follows by compactness from the fact that non-principal ultraproducts of finite fields are pseudo-algebraically closed, together with the standard fact that a PAC field is existentially closed in every regular extension (Fried–Jarden). The contribution here is only the explicit threshold, via a routine descent, which we found stated nowhere in this form. The tower D(n, d) is far from optimal.
(b) The bound must grow with the size of the system. The two-unknown system (x^p − x) y = 1 of degree p + 1, and the elliptic system of Proposition 2.5, are counterexamples at q = p. So any undecidability of plain H10(𝔽_p(t)) at a fixed p lives in systems whose degree or number of unknowns is large compared with p.

**Corollary 4.3.** (i) For each fixed system X there is a computable p_0(X) such that, for all primes p ≥ p_0(X), X is solvable in 𝔽_p(t) iff X is solvable in 𝔽_p. (ii) It is decidable, given X, whether X is solvable in 𝔽_p(t) for all but finitely many p, and whether it is solvable for infinitely many p.

*Proof.* (i) is 4.2. For (ii), by (i) both questions are the same for 𝔽_p-solvability. Ax (Ann. of Math. 88, 1968) proved that the set of sentences true in all but finitely many 𝔽_p is decidable. "Infinitely many" is the negation of "almost all" applied to ¬φ. ∎

So the per-prime problem is the only open part. For a fixed p, the residual hard core consists of affine 𝔽_p-varieties of dimension ≥ 2 without 𝔽_p-points (Proposition 3.1 handles dimension ≤ 1) that are large compared with p (Theorem 4.2). The question is whether such a variety contains an 𝔽_p-rational curve whose 𝔽_p-points (p + 1 of them on its normalisation) all map to the boundary.

## 5. Relations between plain 𝔽_p(t) and 𝔽_p((t)) with t

- Both problems lie strictly above decidable sets: H10(𝔽_p) ⊊ H10(𝔽_p(t)) ⊊ H10(𝔽_p((t))) (2.5), and Th∃(𝔽_p((t))) without t is decidable.
- Theorem 4.2 applies to 𝔽_q((t)) without t, and also to every field regular over 𝔽_q. For large q, plain solvability is the same in 𝔽_q, 𝔽_q(t) and 𝔽_q((t)) at bounded complexity. Plain H10 can therefore only separate these fields through systems that are large relative to q. The existential theory of 𝔽_q((t)) with t is not covered: t is a parameter, and over 𝔽_q((t)) the existential theory with t is equivalent to the parameter-free ∀¹∃ fragment (Anscombe–Fehm, op. cit.).
- We found no many-one reduction in either direction between plain H10(𝔽_p(t)) and Th∃(𝔽_p((t)), t). The natural candidates fail for the following reasons. Solvability in 𝔽_p(t) is a global condition (rational curves), and the subfield 𝔽_p(t) is not existentially definable in 𝔽_p((t)) by any construction we know. Going the other way, a solution in 𝔽_p((t)) with t named corresponds to a curve with an 𝔽_p-point étale over the t-line, not to a rational curve.

## 6. Open questions

1. *(Answered 2026-12-18: no, it is undecidable; Fehm; Goel, Hexagon 2612.04094v1. Consequences in PlainHilbertTenthFixedUnknownsBrauerManinTestsAndCubicChains.)* Is plain H10(𝔽_p(t)) decidable? Equivalently, by 2.2 and 3.1, can one decide whether an affine 𝔽_p-variety of dimension ≥ 2 without 𝔽_p-points contains a geometrically integral curve of geometric genus 0?
2. Same question for systems in three unknowns (surfaces in 𝔸³), the first case not settled by Section 3.
3. Does H10(𝔽_p(t)) ≤_m H10(𝔽_{p^k}(t)) hold? The reverse reduction is Weil restriction. A direct transfer fails because 𝔽_p(t) is not invariant under the automorphisms t ↦ ωt of 𝔽_{p^k}(t) over 𝔽_{p^k}, so it is not definable in 𝔽_{p^k}(t) with constants from 𝔽_{p^k}.
4. A polynomial threshold in Theorem 4.2. For a geometrically irreducible hypersurface Y* = X_q itself and q > 15 d^{13/3} suffices. In general each descent step multiplies degrees, and we expect the tower D(n, d) to collapse to a single exponential.
5. Unconditional decidability of Th∃(𝔽_p((t)), t) beyond three quantifiers.
