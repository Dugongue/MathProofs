# Product systems at fixed shape: generic decidability for k ≥ 2n + 1 and k ≤ n + 1

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Informal mathematics. Audit changes are marked "Corrected:".

## 0. Setting and the previous state

A *product system* with n products at shape (s, r) is an instance (A, b, λ_1, μ_1, ν_1, …, λ_n, μ_n, ν_n): A ∈ Z^{r×s}, b ∈ Z^r, and λ_i, μ_i, ν_i affine forms on Z^s with integer coefficients. It is a yes-instance if some x ∈ Z^s satisfies Ax = b and λ_i(x) μ_i(x) = ν_i(x) for i = 1, …, n. Put k = s − r. Instances are the integer points of a coefficient space A^N; *generically decidable* means: there is a proper Zariski-closed E ⊊ A^N (defined over Q, membership tested by fixed equations) and an algorithm that decides every instance outside E. By the Schwartz–Zippel count, such an algorithm then decides a proportion 1 − O(1/H) of the instances of height ≤ H.

Previously known (package GenericDecidabilityAtFixedShape, Theorem 2): generic decidability for k ≥ 3n (a congruence test) and for k ≤ n (no complex solutions, or finitely many). The band n < k < 3n was open, with k = n + 1 described as needing effective Siegel.

New here:

| # | Statement | Status |
|---|---|---|
| 1 | k ≥ 2n + 1: generic instances satisfy the integral Hasse principle, and only finitely many explicitly computable primes matter; hence generic decidability | PROVED |
| 2 | k = n + 1: generic instances have all integer solutions of explicitly bounded height (elementary Runge argument); hence generic decidability | PROVED |
| 3 | Remaining band n + 2 ≤ k ≤ 2n. The completed variety is a complete intersection with ω_{X̄}(D) ≅ O(2n − k), D the boundary hyperplane section: log Fano exactly for k ≥ 2n + 1, log Calabi–Yau for k = 2n, and ω(D) ample for k < 2n | PROVED (the computation); the band is OPEN |
| 4 | n = 1: no band left. n = 2: band {4}. Corrected: it is covered only if H_2 is decidable, which rests on an unaudited project argument and is not a known result | PROVED (n = 1, and the band count); n = 2 conditional |

So the constant 3 in "k ≥ 3n" improves to 2 ("k ≥ 2n + 1"), and the bottom end moves from k ≤ n to k ≤ n + 1.

## 1. Reduction to the lattice form

Solve Ax = b over Z by Smith normal form; if unsolvable, the instance is a no-instance. Otherwise x = x_0 + Gy with y ∈ Z^k, G integral of rank k. Substituting gives affine forms ℓ_i = λ_i(x_0 + Gy), m_i = μ_i(x_0 + Gy), p_i = ν_i(x_0 + Gy) on Z^k with integer coefficients, and the question is

  (∗) ∃ y ∈ Z^k : ℓ_i(y) m_i(y) = p_i(y), i = 1, …, n.

Write L_i, M_i, P_i ∈ Q^k for the linear parts. Let X ⊆ A^k be the affine variety defined by (∗).

Every genericity condition used below is a nonempty Zariski-open condition on the data (L, M, P, constant terms) computed over Q from the instance. The map from instances to these data (over C: A ↦ ker A, and restriction of the forms to x_0 + ker A) is dominant. So the pull-back of a proper closed set of data is a proper closed set of instances, and each condition is tested on an instance by evaluating fixed polynomial equations. We write "generic" for "outside such a set" and enlarge E finitely often.

**(G0) Smoothness.** For generic instances X is smooth over C of pure dimension k − n. *Proof.* The incidence {(instance, y, [w]) : y ∈ X, Σ w_i (ℓ_i(y) M_i + m_i(y) L_i − P_i) = 0} is cut out by n equations in which the constant terms of the p_i occur with coefficient −1, and k equations in which the coefficients of P_i occur with coefficient −w_i, w ≠ 0. These are independent, so the incidence has dimension N + k + (n − 1) − n − k = N − 1, and its image (the instances with a singular point) lies in a proper closed set. X is a complete intersection of n equations, so of pure dimension k − n when nonempty. ∎

## 2. k ≥ 2n + 1: the integral Hasse principle

Write k = 2n + ρ with ρ ≥ 1. (For ρ ≥ n this re-proves the earlier k ≥ 3n case.)

**Fibration.** Let m : A^k → A^n, y ↦ (m_1(y), …, m_n(y)). For b ∈ A^n the fibre X_b = X ∩ m^{-1}(b) is the solution set of the 2n affine-linear equations

  m_i(y) = b_i,  b_i ℓ_i(y) − p_i(y) = 0  (i = 1, …, n),

i.e. N(b) y = c(b), where N(b) is the 2n × k matrix with rows M_i and b_i L_i − P_i, and c(b) is affine in b. So X(Z) ≠ ∅ iff some b ∈ Z^n has N(b) y = c(b) solvable in Z^k.

**Lemma 2.1 (linear systems over Z).** Let N ∈ Z^{2n×k} have rank 2n and let δ be the gcd of its 2n × 2n minors. Then Ny = c is solvable in Z^k iff it is solvable in Z_p^k for every prime p, and for p ∤ δ it is solvable in Z_p^k for every c. Moreover, if N′ ≡ N and c′ ≡ c mod p^{v_p(δ)+1}, then Ny = c and N′y = c′ are both solvable or both unsolvable over Z_p.

*Proof.* Smith normal form: N = U D V with U, V unimodular and D = (diag(d_1, …, d_{2n}) | 0), d_1 ⋯ d_{2n} = δ. Solvability means d_i | (U^{-1}c)_i for all i, a conjunction of local conditions, empty for p ∤ δ. For the last claim: over Z_p, N Z_p^k ⊇ p^{v_p(δ)} Z_p^{2n}, and likewise for N′, whose minors are congruent to those of N mod p^{v_p(δ)+1}, so v_p(δ′) = v_p(δ). The two image lattices both contain p^{v_p(δ)} Z_p^{2n} and have the same image mod p^{v_p(δ)}, so they are equal; and c ≡ c′ mod p^{v_p(δ)}. ∎

**The degeneracy locus.** Let Z = { b ∈ A^n : rank N(b) < 2n }. Let R ⊆ C^{3n} be the space of linear relations (u, v, x) with Σ u_i M_i + v_i L_i + x_i P_i = 0. For generic data the 3n vectors span C^k, so dim R = 3n − k = n − ρ (R = 0 if ρ ≥ n). Then rank N(b) < 2n iff some nonzero (u, w) has Σ u_i M_i + Σ w_i (b_i L_i − P_i) = 0, iff R contains a nonzero vector with v_i + x_i b_i = 0 for all i. More generally, corank N(b) ≥ c iff dim(R ∩ H_b) ≥ c, where H_b = { (u, v, x) : v = −x ∘ b } has dimension 2n.

**Lemma 2.2.** For R generic in the Grassmannian Gr(n − ρ, 3n), the locus Z_c = { b : dim(R ∩ H_b) ≥ c } has dimension ≤ n − c² − cρ. In particular dim Z ≤ n − 1 − ρ ≤ n − 2.

*Proof.* Consider I_c = { (R, W, b) : W ⊆ R ∩ H_b, dim W = c }. Fibring over (b, W): b ∈ A^n (n parameters), W ∈ Gr(c, H_b) (c(2n − c)), and R ⊇ W an (n − ρ)-space, a point of Gr(n − ρ − c, 3n − c) of dimension (n − ρ − c)(2n + ρ). So dim I_c = n + c(2n − c) + (n − ρ − c)(2n + ρ), which exceeds dim Gr(n − ρ, 3n) = (n − ρ)(2n + ρ) by n − c² − cρ. Hence over a generic R the fibre of I_c → Gr has dimension ≤ n − c² − cρ (or is empty), and it surjects onto Z_c(R). ∎

The relation space of generic data is a generic point of the Grassmannian: any (n − ρ)-space is the relation space of the 3n columns of a k × 3n matrix whose row space is its annihilator.

**Lemma 2.3 (X is irreducible and the degenerate part is thin).** For generic data, X is irreducible of dimension n + ρ, and m^{-1}(Z) ∩ X is a proper closed subset of X.

*Proof.* Over A^n ∖ Z every fibre is an affine-linear space of dimension k − 2n = ρ, so m^{-1}(A^n ∖ Z) ∩ X is irreducible of dimension n + ρ. Over b ∈ Z_c ∖ Z_{c+1} the fibre has dimension ≤ ρ + c. So dim(m^{-1}(Z) ∩ X) ≤ max_c (n − c² − cρ + ρ + c) = n + ρ − min_c c(c + ρ − 1) < n + ρ, since ρ ≥ 1. X has pure dimension n + ρ (complete intersection), so no component lies in m^{-1}(Z), and X is the closure of the irreducible open part. ∎

**Theorem 2.4 (PROVED).** Let k ≥ 2n + 1. There is a proper Zariski-closed E and, for instances off E, a computable finite set S of primes such that

  X(Z) ≠ ∅  ⟺  X(Z_p) ≠ ∅ for every p ∈ S.

Each condition on the right is decidable, so solvability is decidable off E.

*Proof.* Take E so that (G0) and Lemmas 2.2–2.3 hold. Let g_1, …, g_t ∈ Z[b] be the 2n × 2n minors of N(b) (after clearing denominators). V(g)_Q = Z_Q has dimension ≤ n − 2. Let S consist of: the primes dividing denominators; the primes p for which V(g)_{F_p} has dimension > n − 2 (finitely many by upper semicontinuity of fibre dimension, and computable by elimination over Z); and the primes p ≤ p_0, with p_0 chosen so that #V(g)(F_p) ≤ C p^{n−2} < p^n for p > p_0. Here C is a Bezout bound for the degree of V(g)_{F_p}; it depends only on n and deg g ≤ n.

(⇒) is trivial.

(⇐) For p ∈ S pick y_p ∈ X(Z_p). X is smooth (G0), so X(Q_p) is a p-adic manifold of dimension n + ρ near y_p. By Lemma 2.3 the Zariski-closed set m^{-1}(Z) ∩ X is proper in the irreducible X, so it has empty interior in that manifold. Hence we may move y_p within X(Z_p) so that b_p := m(y_p) ∉ Z, i.e. δ_p := gcd of the minors of N(b_p) is a nonzero element of Z_p. Let e_p = v_p(δ_p) + 1.

By Ekedahl's sieve (T. Ekedahl, "An infinite version of the Chinese remainder theorem", Comment. Math. Univ. St. Paul. 40 (1991); in the form of B. Poonen, "Squarefree values of multivariable polynomials", Duke Math. J. 118 (2003), and M. Bhargava, "The geometric sieve and the density of squarefree values of invariant polynomials", arXiv 1402.0031), applied to the closure of Z_Q in A^n_Z (codimension ≥ 2), the set of b ∈ Z^n with

  b ≡ b_p mod p^{e_p} for p ∈ S, and b mod p ∉ V(g)(F_p) for all p ∉ S

has natural density Π_{p∈S} p^{−n e_p} · Π_{p∉S} (1 − #V(g)(F_p)/p^n). Every factor is positive by the choice of S, and the product converges since #V(g)(F_p) = O(p^{n−2}). So such b exist.

Corrected (audit 2026-12-07): the sieve must be applied to the scheme V(g) over Z[1/S], not to the flat closure of Z_Q. The reduction mod p of that closure can be strictly smaller than V(g)_{F_p}, while the condition imposed is b mod p ∉ V(g)(F_p). By the choice of S, every fibre of V(g) over Spec Z[1/S] has dimension ≤ n − 2, so V(g)_{Z[1/S]} has codimension ≥ 2 in A^n_{Z[1/S]}. Ekedahl's theorem (in Poonen's form, finitely many congruence conditions at the primes of S allowed) applies to it verbatim and gives the stated density. The conclusion is unchanged.

For such b and p ∉ S, N(b) mod p has full rank 2n, so the fibre equation is solvable over Z_p (Lemma 2.1). For p ∈ S, N(b) ≡ N(b_p) and c(b) ≡ c(b_p) mod p^{e_p}, and the fibre over b_p is solvable over Z_p (it contains y_p), so the fibre over b is too (Lemma 2.1, last clause). By Lemma 2.1 the fibre over b has an integer point, which is a point of X(Z).

Decidability: S is computable from the instance. Solvability of a polynomial system over Z_p is decidable (decidability of Th(Q_p): Ax–Kochen, Ershov; Z_p is defined by an existential formula). ∎

Remarks. (a) No real condition appears: over R the fibre over a nondegenerate b is a nonempty affine space. (b) The proof is the fibration method for integral points with affine-linear fibres, combined with Ekedahl's sieve on the base. The method is standard in spirit (compare the fibration and sieve methods surveyed by Loughran–Smeets, "Fibrations with few rational points", arXiv 1511.08027, and Cao–Huang, arXiv 1906.06967). Its application to product systems, and the codimension count of Lemma 2.2 that makes it work exactly from k = 2n + 1, were not found in the literature we searched. (c) Universal instances (conditional on Sun's universal system, which gives undecidability at every shape with k large) lie in E. For them the degeneracy locus has a divisorial part, or X is singular or reducible.

## 3. k = n + 1: a Runge argument

**Theorem 3.1 (PROVED).** Let k = n + 1. There is a proper Zariski-closed E and a computable function Y_0 of the instance such that, off E, every y ∈ X(Z) has |y| ≤ Y_0. Hence solvability is decidable off E, by a finite search.

*Proof.* For T ⊆ {1, …, n} let F_T be the n affine forms ℓ_i (i ∈ T), m_i (i ∉ T). Generic conditions: for every T, (i) the linear parts of F_T are independent, so their common kernel is a line spanned by a primitive integral e_T; (ii) m_i(e_T) ≠ 0 for i ∈ T and ℓ_i(e_T) ≠ 0 for i ∉ T (linear parts); (iii) the constants κ_{T,i} defined below are not all zero. Each is a nonempty open condition: for (iii) see the end of the proof.

Let y ∈ X(Z) with |y| = H large. Since |ℓ_i(y) m_i(y)| = |p_i(y)| ≤ C(H + 1), for each i one of |ℓ_i(y)|, |m_i(y)| is ≤ (C(H + 1))^{1/2}. Let T be the set of i where it is |ℓ_i(y)|. Then |F_T(y)| ≤ C′ H^{1/2}. Decompose y = t e_T + w with w in a fixed rational complement of the line; by (i), |w| ≤ C″ H^{1/2}, so |t| ≥ c H for large H.

For i ∈ T put α_i = P_i(e_T)/M_i(e_T) ∈ Q (linear parts; defined by (ii)). The affine form p_i − α_i m_i has linear part vanishing on e_T, so |p_i(y) − α_i m_i(y)| ≤ C H^{1/2}, while |m_i(y)| ≥ c′ H by (ii). Hence

  |ℓ_i(y) − α_i| = |p_i(y) − α_i m_i(y)| / |m_i(y)| ≤ C‴ H^{−1/2}.

ℓ_i(y) is an integer. So once C‴ H^{−1/2} < dist(α_i, Z ∖ {α_i}) (and < dist(α_i, Z) if α_i ∉ Z), we get ℓ_i(y) = α_i, and this is impossible when α_i ∉ Z. Symmetrically, for i ∉ T, m_i(y) = β_i := P_i(e_T)/L_i(e_T). So for H ≥ Y_0, y lies on the rational line Λ_T = { F_T = (α, β) } = { y_T + t e_T }.

On Λ_T the remaining equations read α_i m_i(y) − p_i(y) = 0 (i ∈ T) and β_i ℓ_i(y) − p_i(y) = 0 (i ∉ T). Their linear parts vanish on e_T, so each is constant along Λ_T, equal to κ_{T,i} := (its value at y_T). By (iii) some κ_{T,i} ≠ 0, so Λ_T contains no point of X. Hence no integer point has height ≥ Y_0. Y_0 is explicit in the coefficients.

(iii) is generic: y_T depends only on the linear parts and on the constant terms of the forms in F_T, while κ_{T,i} contains the constant term of p_i with coefficient −1, and that constant term is free. ∎

Interpretation. The closure of X in P^k meets the hyperplane at infinity in the 2^n points P(ker F_T^{lin}), all rational and generically distinct. So X is an affine curve with at least two Galois orbits of points at infinity, which is Runge's condition (C. Runge 1887; E. Bombieri and W. Gubler, Heights in Diophantine Geometry, §9.6; A. Levin, "Variations on a theme of Runge", J. Théor. Nombres Bordeaux 20 (2008)). The argument above is Runge's method made explicit for this family. The earlier description of k = n + 1 as dependent on effective Siegel was too pessimistic: the generic member is a Runge curve.

## 4. The remaining band and its geometry

Let X̄ ⊆ P^k be the projective closure, cut out by the homogenised equations ℓ_i^h m_i^h = x_0 p_i^h. At x_0 = 0 these become ℓ_i m_i = 0 in P^{k−1}. For generic data that locus is the union of the 2^n linear spaces D_T = P(ker F_T^{lin}), each of dimension k − 1 − n. So the homogenised system has no component at infinity: it is a complete intersection of n quadrics, equal to X̄, and the boundary D = X̄ ∩ {x_0 = 0} = ∪ D_T is a hyperplane section.

**Proposition 4.1 (PROVED).** X̄ is Gorenstein with dualizing sheaf ω_{X̄} ≅ O(2n − k − 1), so ω_{X̄}(D) ≅ O(2n − k). It is anti-ample for k ≥ 2n + 1, trivial for k = 2n, and ample for k ≤ 2n − 1.

*Proof.* Adjunction for complete intersections in P^k: ω = O(Σ deg − k − 1) = O(2n − k − 1). D is a hyperplane section. ∎

So the proved ranges are exactly: k ≥ 2n + 1, the "log Fano" side, where Theorem 2.4 gives the integral Hasse principle; and k = n + 1, curves with rational boundary points, where Theorem 3.1 gives effective finiteness. The open band is n + 2 ≤ k ≤ 2n:

- k = 2n: log Calabi–Yau of dimension n. Integer points can be Zariski dense and come in orbits of non-linear symmetry groups (the n = 1 case is the conic ℓm = p, the n = 2 case is a quartic del Pezzo surface minus a 4-cycle of lines, a Markoff-type situation). The fibration over b is birational, so Theorem 2.4's mechanism (fibres of positive dimension) is gone. Deciding integer points becomes a divisibility problem ∃b: Δ(b) | G(b) with Δ of degree n.
- n + 2 ≤ k ≤ 2n − 1: ω(D) ample. Integer points are expected to be degenerate (the Lang–Vojta conjecture), but no effective method is available. Runge's method in Levin's higher-dimensional form needs the boundary components to be ample. Here the components D_T are linear spaces of dimension k − n − 1 ≥ 1, and in the first case k = 2n − 1 (n = 3, k = 5: a surface with K trivial and eight boundary lines meeting in a cube pattern) they are curves of negative self-intersection, not ample. So neither Theorem 2.4 nor Theorem 3.1 extends.

**This is the exact reason the band resists:** below k = 2n + 1 the fibration over the n product factors has zero-dimensional fibres, so local-global for linear systems no longer gives existence. Above k = n + 1 the boundary has positive-dimensional, non-ample components, so Runge's height argument no longer pins the solutions. What is needed is an integral Hasse principle (with a possible Brauer–Manin obstruction) for log Calabi–Yau complete intersections of quadrics at k = 2n, and effective Lang–Vojta for the log-general-type range. Both are open in general.

**Corollary 4.2.** (a) n = 1: the band is empty (k ≤ 2 by Theorem 3.1 together with the earlier k ≤ n case; k ≥ 3 by Theorem 2.4). H_1 is generically decidable at every shape. (b) n = 2: the band is {4}. If H_2 is decidable, then H_2 is decidable at every shape. Corrected (audit 2026-12-07): the decidability of H_2 is not a published result. It comes from the project package TwoProductSystemsDecidable, an informal argument that has not been independently audited. Earlier versions described it as "known" (through the table of UndecidabilityThresholdsOfFragmentFamilies), and that description was wrong. Unconditionally, what is proved for n = 2 is generic decidability at every shape k ≠ 4. That package's own Corollary 6 records failures of the integral Hasse principle at k = 2n = 4, which is consistent with the boundary k ≥ 2n + 1 of Theorem 2.4. (c) n = 3: the band is {5, 6}. (d) In general the band has n − 1 shapes, against 2n − 1 before.

## 5. Weakest steps and what was not checked

1. Ekedahl's sieve is quoted, including the version with finitely many prescribed p-adic open conditions at primes in S. We apply it to the flat closure of Z_Q, and put into S the finitely many primes where V(g) has larger fibres. The computability of that finite set (elimination over Z) is standard effective algebra and is not written out.
2. Lemma 2.2 uses that the relation space of generic data is a generic point of the Grassmannian, and a dimension count on an incidence variety. The count is written out; the dominance claim is justified in one line.
3. The genericity set E is a finite union of explicitly described closed sets. We did not compute its equations or check that the H_99 universal family lies in it beyond the remark that it must (the theorem plus undecidability force this).
4. Proposition 4.1 uses that the homogenised system has no component at infinity for generic data, argued by the dimension of ∪ D_T.
5. Not checked: whether the integral Hasse principle of Theorem 2.4 extends to k = 2n with a Brauer–Manin correction; whether Levin's Runge theorem applies after blowing up the boundary for some k in the band.
