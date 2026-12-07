# Encoding spectra of cylinders: proofs

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Informal mathematics.

## 0. Setting

An *instance space* is an infinite decidable set I with a fixed computable bijection ν : N → I. A *problem* is a subset P ⊆ I; write A = ν⁻¹(P). An *encoding* is any computable bijection ε : N → I, and the encoded problem is ε⁻¹(P) ⊆ N. Since ε⁻¹(P) = π⁻¹(A) with π = ν⁻¹ε a computable permutation, the encoded problems are exactly the sets computably isomorphic to A.

Fix R = {j² : j ≥ 0}, s(j) = j² its enumeration, and r : N → N ∖ R the increasing enumeration of the complement. R is decidable of density 0.

**Definition 1 (spreading-stable invariant).** A map ι from subsets of N to some set of values is *spreading-stable* if ι(r(X) ∪ T) = ι(X) for every X ⊆ N and every T ⊆ R.

**Lemma 2 (KNOWN in substance; proved in the package EncodingSpectraOfUndecidableProblems, Lemma 1).** The following are spreading-stable: lower and upper asymptotic density; the generic computability bound α (supremum of lower densities of domains of correct partial algorithms); being generically computable; being coarsely computable; being absolutely generically undecidable; and, by the same transport argument, the γ-coarse bound (supremum of lower densities of agreement sets of total computable functions).

*Proof for the γ-coarse bound (the others are in the cited lemma).* A total computable f for X gives f′ for r(X) ∪ T by f′(r(n)) = f(n) and f′ = 0 on R; the agreement sets correspond under r up to a subset of R. Conversely f′ gives f = f′ ∘ r. Since |R ∩ [0, N)| = O(√N) and |[0, N) ∖ R| = N − O(√N), lower densities agree. ∎

**Definition 3 (spectrum).** For a problem P and an invariant ι, Spec_ι(P) = { ι(ε⁻¹(P)) : ε an encoding }.

## 1. The spectrum of a cylinder

Recall: A is a *cylinder* if A ≡_1 A × N; every set m-reducible to a cylinder is 1-reducible to it (Rogers, Thm 8-VI); A ≡_1 B iff some computable permutation maps A onto B (Myhill). These hold for arbitrary sets, not only c.e. ones.

**Theorem 1 (cylinder spectrum).** Let P be a problem with A = ν⁻¹(P) a cylinder, and ι spreading-stable. Then

  Spec_ι(P) = { ι(X) : X ≤_m A }.

*Proof.* ⊆: ε⁻¹(P) = π⁻¹(A) ≤_1 A, and ι(Y) = ι(r(Y) ∪ ∅) is of the required form with X = Y.
⊇: let X ≤_m A via f, and put Q = r(X) ∪ s(A). Then A ≤_1 Q via s, because s(n) ∈ R and r(X) ∩ R = ∅. And Q ≤_m A via the computable map g(r(n)) = f(n), g(s(n)) = n, which is well defined because N is the disjoint union of r(N) and R. As A is a cylinder, Q ≤_1 A. So Q ≡_1 A, and by Myhill's theorem Q = π⁻¹(A) for a computable permutation π. With ε = ν ∘ π we get ε⁻¹(P) = Q and ι(Q) = ι(X) by stability (T = s(A) ⊆ R). ∎

For creative P (equivalently 1-complete c.e. P) the right-hand side is { ι(X) : X c.e. }, which is Theorem 2 of EncodingSpectraOfUndecidableProblems. Theorem 1 shows that nothing about creativity was used beyond "cylinder", and identifies the spectrum for every m-degree.

**Which problems are cylinders.** (a) H10(S) for every integral domain S, computable or not, in the language with any fixed constants: padding by fresh unknowns y_1 = … = y_n = 0 (HilbertTenthDegreesOfComputableFields, Lemma 1.1(b)). (b) Counting variants over Z: { P : #P ∈ M } for any M ⊆ {0, 1, …, ℵ₀}, by the same padding, which does not change the number of solutions. In particular Inf_Z, Fin_Z and Ex_k are cylinders. (c) Every creative set. (Audit note: for c.e. problems no padding check is needed at all, because an m-complete c.e. set is creative and hence 1-complete by Myhill 1955. Padding matters only for the non-c.e. cases (b). In (a) the instances are finite systems; if instances are single polynomials, an injective padding is obtained by renaming variables x_i ↦ x_{2^n(2i+1)}, with constant polynomials, a decidable part, handled separately.) (d) Product-system fragments H_n and the quadratic fragments Q_k: padding by unknowns constrained to 0 by linear equations does not change the number of products.

## 2. An iff criterion for the full spectrum

**Corollary 2.** For a c.e. problem P the following are equivalent.
(i) P is creative (1-complete).
(ii) For every c.e. X there is an encoding ε with ε⁻¹(P) ∖ R = r(X).
(iii) There is an encoding ε with ε⁻¹(P) ∖ R = r(K).

*Proof.* (i) ⇒ (ii): the proof of Theorem 1 with X ≤_m K ≤_m A produces Q = ε⁻¹(P) with Q ∖ R = r(X). (ii) ⇒ (iii) is trivial. (iii) ⇒ (i): n ↦ ε(r(n)) is a computable injection with n ∈ K ⇔ ε(r(n)) ∈ P, so K ≤_1 P, and P is c.e. ∎

So "every c.e. set appears, exactly, off one fixed decidable density-zero set" characterises the creative problems. Weaker, profile-level versions of (ii) (only the densities or the generic/coarse status of X are prescribed) are not shown here to characterise creativity; see Question 3 below.

## 3. Encoding dependence is universal among undecidable cylinders

**Corollary 3.** Let P be a problem with A = ν⁻¹(P) an undecidable cylinder that has at least one yes-instance and one no-instance (for example H10 of any computable integral domain with undecidable H10, of any c.e. Turing degree). Then:
(a) some encoding of P is generically computable and coarsely computable, with O(√N) undecided instances among the first N;
(b) some encoding of P is not generically computable at any positive lower density (α = 0), and no total computable function agrees with it on a set of lower density > 1/2;
(c) some encoding of P has density 0 and some has density 1. In particular no such P has an intrinsic density in Astor's sense, and no such P is intrinsically generically computable or intrinsically coarsely computable.

*Proof.* Apply Theorem 1.
(a) X = N, which is m-reducible to A via the constant map to a yes-instance. N is decidable, so r(N) ∪ T is answered "yes" off R.
(b) Let I_n = [n!, (n+1)!) for n ≥ 1, and X = ⋃_{n ∈ A} I_n. X ≤_m A: send x ∈ I_n to n, and x = 0 to a fixed no-instance. Suppose φ is a correct partial algorithm for X with ρ̲(dom φ) = δ > 0. For N = (n+1)!, the interval [0, N) consists of I_n (n·n! points) and n! further points, so, since ρ_N(dom φ) ≥ δ/2 for all large N, |dom φ ∩ I_n| ≥ (δ/2)N − n! = (δ/2 − 1/(n+1)) N > 0 for all large n. (*Corrected:* the earlier text used δ itself; lower density δ only gives ρ_N ≥ δ − ε eventually.) Searching I_n for a halting computation of φ then decides whether n ∈ A for all large n, so A is decidable, a contradiction. If a total computable f agrees with χ_X on a set of lower density γ > 1/2, then for N = (n+1)! the agreement inside I_n is at least γN − n! points, a fraction ≥ (γ − 1/(n+1))(n+1)/n of I_n, which exceeds 1/2 for large n. The majority value of f on I_n is then χ_A(n), so A is decidable. (The intervals I_n are those of Jockusch–Schupp, who used the same blow-up to show that every nonzero Turing degree contains a set that is not generically computable.)
(c) X = N gives density 1 (all of N ∖ R is "yes"); X = ∅, m-reducible to A via a no-instance, gives r(∅) ∪ s(A) ⊆ R, density 0. Intrinsic density requires the same density for all computable permutations. Intrinsic generic (coarse) computability requires generic (coarse) computability under every computable permutation, which (b) refutes. ∎

**Corollary 4 (generic-case tiers of H10 are m-degree invariants).** For integral domains S, S′ (any constants), if H10(S) ≤_m H10(S′) then Spec_ι(H10(S)) ⊆ Spec_ι(H10(S′)) for every spreading-stable ι, with equality if the two are m-equivalent. For computable domains ≤_m coincides with ≤_ptt and ≤_1 on H10 (HilbertTenthDegreesOfComputableFields, Lemma 1.1(c)), so the encoding spectrum of H10 over a computable domain is a function of its ptt-degree.

*Proof.* Theorem 1 and transitivity of ≤_m. ∎

## 4. What survives: fixed shape

The spectra above range over all computable bijections. At a fixed shape (instances are the integer points of a coefficient space A^N, ordered by height), the admissible re-encodings are only those induced by the integral affine changes of variables and scalings that preserve the shape. Under those the undecidability locus UL(P) is invariant (GenericDecidabilityAtFixedShape, Theorems 3 and 4), and generic decidability in height boxes is a genuine invariant. Theorem 1 does not touch it, because a Myhill permutation does not respect the coefficient-space geometry.

## 5. Questions

1. Absolute generic undecidability for non-creative cylinders. For creative P some encoding is absolutely generically undecidable (EncodingSpectraOfUndecidableProblems, Cor. 4(b)). By Theorem 1 this holds for a cylinder P iff some X ≤_m P has every c.e. subset of X and of its complement of upper density 0; for c.e. X this means X has density 0 and its complement contains no c.e. set of positive upper density. Does every undecidable c.e. cylinder (for example H10 over a computable field of intermediate degree, where X ≤_m H10 means X ≤_ptt A) bound such an X? Not decided here.
2. Is Spec_ι strictly monotone in the m-degree for some natural spreading-stable ι (not the trivial "the set itself off R")?
3. Does a profile-level version of Corollary 2(ii) (for every c.e. X some encoding with the same densities, α and coarse status as X) already force creativity?

## References

J. Myhill, Creative sets (1955). H. Rogers, Theory of Recursive Functions and Effective Computability (cylinders, Thm 8-VI). C. G. Jockusch Jr., P. E. Schupp, Generic computability, Turing degrees, and asymptotic density, J. London Math. Soc. 85 (2012). D. R. Hirschfeldt, C. G. Jockusch Jr., T. McNicholl, P. E. Schupp, Asymptotic density and the coarse computability bound (2016). E. P. Astor, Asymptotic density, immunity and randomness, Computability 4 (2015) (intrinsic density). Repository packages named in the text.
