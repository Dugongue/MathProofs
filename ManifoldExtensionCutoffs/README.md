# Extension cutoffs of closed simply connected manifolds

> **Status.** Informal written proofs, self-checked, for review. The literature search was light. Theorem 4 relies on cited algorithms for arithmetic groups.

All cohomology is rational unless marked otherwise.

## 0. Definitions

Y is a closed simply connected n-manifold, n ≥ 2. N(Y) is the least degree of a nonzero decomposable differential in the minimal model (∞ if there is none). Background (Manin, and the repository's proof of his Conjecture 7.2): EXT(Y, d), extension of maps A → Y over pairs (X, A) with dim X ≤ d, is decidable for d < N(Y) and c.e.-complete for d ≥ N(Y).

**Lemma 0.** N(Y) is the least degree of a relation in the ring H = H*(Y). That is, if Q is a space of indecomposable generators of H and ΛQ the free graded-commutative algebra on it, N(Y) is the least degree in which ΛQ → H is not injective.

*Proof.* Let r be the least degree of the kernel. Build the minimal model degree by degree. Through generator degree r − 2 no relation has to be killed, so the generators are Q^{≤ r−2} with zero differential. In degree r − 1 one needs new generators y with dy running over a basis of the kernel in degree r. These dy are decomposable and nonzero. □

So N(Y) depends only on the rational cohomology ring. N(Y) = ∞ exactly when H is free; being finite-dimensional, it is then an exterior algebra on odd generators, so Y is rationally a product of odd spheres.

## 1. Results

**Theorem 1 (above the dimension).** Suppose N(Y) < ∞. Then N(Y) > n if and only if

  H*(Y) ≅ Q[x]/(x^{k+1}) ⊗ Λ(y_1, …, y_r), |x| = a even, |y_i| odd, k ≥ 1, s := Σ|y_i| < a.

In that case n = ka + s and N(Y) = (k+1)a = n + (a − s): **N(Y) is the least multiple of a exceeding n**. Moreover Y then has the rational homotopy type of the product of a "truncated polynomial" space with the spheres S^{|y_i|}.

**Corollary 1 (own-dimension dichotomy).** For a closed simply connected n-manifold Y, extension from pairs of dimension ≤ n (the dimension of Y itself) is decidable if Y is rationally a product of odd spheres or is on the list of Theorem 1, and c.e.-complete otherwise. In particular it is c.e.-complete as soon as Y is rationally hyperbolic, or dim π_even(Y)⊗Q ≥ 2.

*Proof.* The list spaces have minimal model Λ(x, y_i, z), dz = x^{k+1}: elliptic, with one even generator. Products of odd spheres are elliptic with none. □

**Corollary 2 (size of the cutoff).** N(Y) ≤ 2n, with equality iff Y is a rational sphere of even dimension. There is no gap below 2n in the ratio: Y = S^a × S³ (a ≥ 4 even) has n = a + 3 and N = 2a = 2n − 6, so N/n → 2. The exact statement is: if N(Y) < 2n then N(Y) ≤ max(2n − 6, 3n/2); if k ≥ 2 then N(Y) ≤ 3n/2, with equality iff H*(Y) = Q[x]/x³. Hence N(Y)/n ∈ {(k+1)a/(ka+s)} whenever it exceeds 1.

*Proof.* If N ≤ n nothing is needed (n < 3n/2). On the list, N = n + a − s ≤ n + a. For k = 1: a = n − s, N = 2(n − s), and s = 0 or s ≥ 3. For k ≥ 2: a ≤ n/k ≤ n/2, with equality iff k = 2, s = 0. □

**Theorem 2 (the whole spectrum).** Let n ≥ 2. The finite values of N(Y), over closed simply connected n-manifolds, are:

- *N ≤ n:*
  - every even N with 4 ≤ N ≤ n;
  - N = 5, iff n ≥ 6;
  - N ≡ 3 (mod 4), N ≥ 7: iff n ≥ N + 1;
  - N ≡ 1 (mod 4), N ≥ 9: iff n ≥ N + 3.
- *N > n:* the numbers a(⌊n/a⌋ + 1), for even a with 2 ≤ a ≤ n and n mod a ∉ {1, 2, 4}. (Every one is realised by a Poincaré duality algebra. Every one with n mod a ≠ 0 or n/a odd is realised by a smooth manifold. When a | n with n/a even, realisation needs a manifold with H* = Q[x]/x^{k+1}, k even; see 2.3.)

Example, n = 7: N ∈ {4, 5, 6, 8}. Example, n = 11: N = 9 and N = 11 do not occur, although 4, 5, 6, 7, 8, 10 do.

**Theorem 3 (compositions with one map of spheres).** Let f : S^m → S^k, m, k ≥ 2, and let FACT(f) be: given a finite simply connected complex Y and c ∈ π_m(Y), is c = x∘f for some x ∈ π_k(Y)? (Equivalently: does c extend over the mapping cylinder of f, a pair with one relative k-cell and one relative (m+1)-cell.)
- If f has nonzero Hopf invariant (k even, m = 2k − 1, f of infinite order), FACT(f) is c.e.-complete, for one fixed Y of dimension 2k.
- For every other f, FACT(f) is decidable.

So the smallest gadget has two relative cells, of dimensions 2 and 4, and this is optimal: a one-cell pair is an instance of the word problem in π_*(Y), and pairs of dimension ≤ 3 are decidable since N ≥ 4. *Prior art:* the hard case f = η is in this repository in stronger form (`ManinResearchFourDirections/HopfSixManifold.md`: a fixed six-manifold target). New here: the exact dichotomy over all f.

**Theorem 4 (one top cell, wedge targets).** For Y = S² ∨ … ∨ S² (r copies), extension over pairs with relative cells of dimension ≤ 3 and one relative 4-cell is decidable. (For r = 1 this is the known case of one quadratic equation. By Theorem 3, the same gadget is undecidable for some quotient S² ∨ … ∨ S² ∪ 4-cells, so the number of top cells needed depends on relations in Y, not on rank.)

Not obtained: an explicit small number of 4-cells for the target S². Two cells is the problem of pairs of integral quadratic equations, which stays open.

## 2. Proof of Theorem 1

**2.1.** Let N(Y) > n (and N < ∞). Let F = ΛQ. By Lemma 0, H^i = F^i for i ≤ n, and H is the truncation of F above degree n. Use the basis of F by monomials in a homogeneous basis of Q. F^n = H^n is one-dimensional, so it is spanned by one monomial M. By duality every monomial u of degree ≤ n has a v ∈ F^{n−|u|} with uv ≠ 0 in F^n; expanding v, u divides M. So:

 (∗) every monomial of degree ≤ n divides M.

All generators lie in degrees ≤ n, so all divide M. If there is no even generator, then M is the product of all generators, F has nothing above degree n, and H = F is free: excluded. If there are two even generators x, x' with exponents e, e' in M and a = |x| ≤ a' = |x'|, then x^{e+1} does not divide M, so by (∗) (e+1)a > n ≥ ea + e'a', so a > e'a' ≥ a', contradiction. So there is exactly one even generator x, M = x^k y_1⋯y_r with all the odd generators, k ≥ 1; and x^{k+1} ∤ M gives (k+1)a > n = ka + s, i.e. s < a. The monomials of degree > n in F begin with x^{k+1}, because x^i y_T with i ≤ k divides M. So N = (k+1)a.

Conversely, if H has the stated form with s < a, its only defining relation is x^{k+1} = 0, in degree (k+1)a > n.

Rational type: choose closed representatives of x and of the y_i in A_PL(Y); x^{k+1} is exact, which defines Λ(x, y_i, z; dz = x^{k+1}) → A_PL(Y). Both sides have the same cohomology, so this is a quasi-isomorphism. □

**2.2. Arithmetic form.** s is a sum of odd integers ≥ 3 (repetition allowed). Such sums are exactly the nonnegative integers other than 1, 2, 4 (an odd s ≥ 3 is one term; an even s ≥ 6 is 3 + (s − 3)). Given a ≤ n even, n = ka + s with 0 ≤ s < a means s = n mod a and k = ⌊n/a⌋. This gives the second half of Theorem 2 at the level of algebras.

**2.3. Realisation.** We use the Sullivan–Barge theorem: a rational simply connected Poincaré duality algebra of formal dimension n ≥ 5 is H*(Y) for a closed smooth simply connected Y with zero rational Pontryagin classes if 4 ∤ n, or if 4 | n and the middle form is hyperbolic over Q. If s > 0, the middle pairing matches x^i y_T with x^{k−i} y_{T^c}, T ≠ T^c, so it is hyperbolic. If s = 0 and k is odd, then H^{n/2} = 0. (For k = 1 use products of spheres directly. The dimensions below 5 are clear.) For s = 0, k even: CP^k, HP^k, OP² settle a = 2, a = 4, (a, k) = (8, 2). The general case is the existence problem for rational projective spaces (Su; Fowler–Su, arXiv 1403.1801; Kennard–Su), not settled here. *Some do not exist:* for k = 2, a ≡ 2 (mod 4), a ≥ 6, put l = a/2, so n = 4l. The only Pontryagin class that can be nonzero is p_l, and the signature theorem reads ±1 = s_l · p_l[Y], s_l = 2^{2l}(2^{2l−1} − 1)|B_{2l}|/(2l)!. By Zsigmondy there is a prime q | 2^{2l−1} − 1 of order 2l − 1, so q ≥ 4l − 1; it divides neither (2l)! nor the denominator of B_{2l}; so p_l[Y] = ±1/s_l is not an integer. Thus, e.g., N = 18 does not occur for smooth 12-manifolds. (The only a with n = 12, a(⌊12/a⌋+1) = 18 is a = 6.)

## 3. Proof of Theorem 2: constructions for N ≤ n

In a connected sum, products of positive-degree classes from different summands vanish. Write S(p) for S^p × S^{n−p}.

- N = 2c, c even, n ≥ 2c: S(c). First relation x² = 0.
- N = 2c, c odd ≥ 3, n ≥ 2c: S(c) # S(c). No products below degree 2c; in degree 2c there are two independent degree-c odd classes with zero product (if n > 2c), or four of them with a one-dimensional H^{2c} (if n = 2c).
- N = 5: n = 6: CP³ # (S³×S³). n ≥ 7: (CP² × S^{n−4}) # S(3). Here x² ≠ 0, there is no relation in degree 4, and x·y = 0 with y ∈ H³ from the second summand.
- N = 2b + 1, b ≥ 3 odd, n ≥ 2b + 2: S(b+1) # S(b). Generators in degrees b (odd), b+1 (even), and ≥ b+1; the only product of generators below degree 2b+1 is y² for the odd y, which is zero in the free algebra too; in degree 2b + 1, y·x = 0.
- N = 2b + 1, b ≥ 4 even, n ≥ 2b + 4: S(b+2) # S(b−1). Generators in degrees b − 1 (odd), b + 2 (even), and ≥ b + 2; again nothing below degree 2b + 1, where y·x = 0.

N ≥ 4 always: generators have degree ≥ 2 and there are no relations among fewer than two of them.

## 4. Proof of Theorem 2: impossibility

We must show that the following are impossible:
 (I) N = n odd;  (II) N ≡ 1 (mod 4), N ≥ 9, n = N + 1 or N + 2.
(N = 5, n = 5 is in (I).) Write m = N, δ = n − m ∈ {0, 1, 2}. H is the cohomology, or any Poincaré duality algebra of formal dimension n with H¹ = 0; F is the free algebra on the generators of degree < m; f_i = dim F^i. Then H^i = F^i for i < m, and the relation in degree m lies in F^m (a new generator of degree m is not involved in a relation of that degree). Duality gives

 (D) f_i = f_{n−i} for δ + 1 ≤ i ≤ n − δ − 1.

**4.1. Two tools.**

*Quotients.* If 0 ≠ u ∈ H^t, then H/Ann(u) ≅ uH is a Poincaré duality algebra of formal dimension n − t. If u is a product y_T of distinct odd generators, then in degrees i with i + t < m it is F/(y_i : i ∈ T), since in the free algebra the annihilator of y_T is the ideal generated by the y_i, i ∈ T. If u = x is an even generator it equals F in degrees i with i + a < m.

*Window.* Let x be an even generator, |x| = a < m. Then

 (W) F^j = x F^{j−a} for a + δ + 1 ≤ j ≤ m − 1.

Put i = j − a ≥ δ + 1. Multiplication by x is injective on F, so f_i ≤ f_{i+a} and f_{n−i−a} ≤ f_{n−i}. By (D) f_i = f_{n−i} and f_{i+a} = f_{n−i−a}. Hence f_i = f_{n−i} ≥ f_{n−i−a} = f_{i+a} ≥ f_i, all equal. Consequently F/(x) vanishes in the window [a + δ + 1, m − 1]: no monomial avoiding x has degree there.

**4.2. Lemma O (odd generators only).** Let B be a Poincaré duality algebra of formal dimension ν, B¹ = B² = 0, which in degrees ≤ ν − 3 is an exterior algebra Λ on odd generators of degrees d_1 ≤ … ≤ d_μ ≤ ν − 3. Then one of:
 (i) Σ d_i = ν;
 (ii) ν is even and any two of the generators have degrees summing to at least ν − 2; moreover the number of generators of degree i equals that of degree ν − i;
 (iii) there are no generators (B = H*(S^ν)).

*Proof.* Let μ ≥ 1. Let q be largest with t := d_1 + … + d_q ≤ ν − 3; q ≥ 1. Let T = {1..q} and B_T = B/Ann(y_T), of dimension ν − t ≥ 3. In degrees 0 < i ≤ ν − 3 − t it equals the exterior algebra on the remaining generators, which all have degree > ν − 3 − t: so it is zero there. Degrees ν − t − 1 and ν − t − 2 are dual to 1 and 2 (the case of B_T¹, B_T² being zero since B¹ = B² = 0), so also zero. So B_T lives in degrees 0 and D := ν − t. Its top class comes from B^D, D ≤ ν − 3, hence from a single generator: products of two positive-degree elements vanish in B_T. So some j > q has d_j = D. By the choice of q, d_{q+1} ≥ ν − 2 − t = D − 2; also d_{q+1} ≤ D. In particular q < μ.

*q = 1.* ν = d_1 + D is even, and any two generators sum to at least d_1 + d_2 ≥ ν − 2. In degrees 3..ν−3 only generators occur, and duality gives the last claim of (ii).

*q ≥ 2.* Let α = d_{q−1} ≤ β = d_q and B' = B/Ann(y_1⋯y_{q−2}), of dimension ν' = α + β + D, odd. In degrees ≤ ν' − 3 it is exterior on α, β and the generators g of index > q. Any three generators have degree ≥ α + β + d_{q+1} ≥ ν' − 2. So in degrees ≤ ν' − 3 there are only single generators (odd degree) and pairs (even degree), and duality i ↔ ν' − i (3 ≤ i ≤ ν' − 3) matches the generators of degree ≤ ν' − 3 bijectively in number with the pairs of total degree ≤ ν' − 3. A pair has degree ≥ α + β, so every generator here has degree ≤ ν' − α − β = D. Let w ≥ 1 be the number of generators g of index > q here. The pairs (α, β), (α, g), (β, g) all have degree ≤ ν' − 3. So 2 + w ≥ 1 + 2w, w = 1: g is the generator of degree D. So every other generator of B has degree > ν' − 3 = α + β + D − 3 ≥ D + 3, so ≥ D + 4 by parity. If there are none, (i) holds. Otherwise let E ≥ D + 4 be the least degree of one; E ≤ ν − 3. Let Λ_0 be the exterior algebra on d_1..d_q and D, whose total is ν, so its Hilbert function is symmetric about ν/2. Then c_i := f_i − dim Λ_0^i satisfies c_i = c_{ν−i} for 3 ≤ i ≤ ν − 3; c_i = 0 for i < E; c_E > 0; and c_{E+r} > 0 for each partial sum r ∈ {0, d_1, d_1+d_2, …, ν} (multiply the new generator by a monomial of Λ_0). By symmetry c_{ν−E} > 0, so ν − E ≥ E, and c_i = 0 for ν − E < i ≤ ν − 3. The integers r with ν − E < E + r ≤ ν − 3 form a run of E − 3 ≥ D consecutive integers inside [1, ν]. The partial sums go from 0 to ν in steps ≤ D, so one of them is in the run: contradiction. □

**4.3. Lemma P.** Let B be a Poincaré duality algebra of odd formal dimension n, B¹ = B² = 0, free in degrees ≤ n − 3 on generators of degree ≤ n − 3; let a ≤ n − 3 be the least degree of an even generator, and suppose 2a ≥ n + 1. Then the generators of degree ≤ n − 3 are either
 (P1) one even x of degree a and odd y_1..y_r with Σ|y_i| = n − a; or
 (P2) n = 2a − 1, with v generators of degree a − 1 and v of degree a, v ≥ 1.

*Proof.* Let e = n − a, odd, 3 ≤ e < a. L is the exterior algebra on the odd generators; F^i = L^i for i < a. (D) holds for 3 ≤ i ≤ n − 3, and (W) for a + 3 ≤ j ≤ n − 3 (the case δ = 2). So even generators have degree a or a + 2 and odd ones have degree ≤ a + 1. Let p ≥ 1 be the number of even generators of degree a. Then f_a = p + dim L^a and f_a = f_e = dim L^e:

 (1) dim L^e = p + dim L^a, so dim L^a < dim L^e.

Let Λ_0 ⊂ L be an exterior subalgebra on some of the generators, of total degree n and containing all the generators that contribute to L^e. Then dim L^a ≥ dim Λ_0^a = dim Λ_0^e = dim L^e, contradicting (1). Call this (2): *no such Λ_0 exists.*

Fix x of degree a. B/Ann(x) has dimension e, and in degrees ≤ e − 3 it is L. As e is odd, Lemma O gives two cases: the odd generators of degree ≤ e − 3 are (α) none, or (β) y_1..y_r, r ≥ 3, of sum e.

*Case (α).* All odd generators have degree ≥ e − 2. Three of them have total > e unless e = 3, when their total is 9 > e anyway. So L^e is spanned by the v generators of degree e, and v ≥ 1 by (1). Choose such a y. C = B/Ann(y) has dimension a (even), and in degrees ≤ a − 3 it is exterior on the odd generators other than y. Apply Lemma O to C.

 - (i) The other odd generators z_1..z_{r'} of degree ≤ a − 3 sum to a, r' ≥ 2. If e ≤ a − 3 then y, z_1, …, z_{r'} contains all degree-e generators and has total n: contradicts (2). If e = a − 1, all z ≥ e − 2 = a − 3, so 2(a − 3) ≤ a and a ≤ 6; a = 4 leaves no room for z (3 ≤ |z| ≤ 1). So a = 6, e = 5, n = 11, z's of degrees 3, 3. By (D) 2 = f_3 = f_8 ≥ 2v (products of degree 3 and degree 5 generators), so v = 1; but by (1) v ≥ p + dim L^6 ≥ 2. Contradiction.
 - (ii) The other odd generators of degree ≤ a − 3 pair up in degree: the top class of C is a product zz' of two distinct ones for each z, with zz' ≠ 0 in L^a. Let e ≤ a − 3. There are v − 1 generators of degree e other than y, so also v − 1 generators of degree a − e other than y. If v = 1: dim L^a ≥ 1 = dim L^e, against (1). If v ≥ 2 and a ≠ 2e: L^a contains v(v − 1) ≥ v products, against (1). If v ≥ 2 and a = 2e: L^a contains C(v, 2) products, so by (1) C(v,2) < v, v = 2; but then C has one generator in its middle degree e = a/2, odd, carrying a nondegenerate skew form: impossible. Let e = a − 1: the generators of degree ≤ a − 3 have degree exactly a − 3 (being ≥ e − 2), with duals of degree 3 = a − 3, so a = 6, e = 5; say w ≥ 2 generators of degree 3. f_3 = f_8 gives w ≥ wv, v = 1; but v ≥ p + dim L^6 ≥ 2. Contradiction.
 - (iii) No odd generator other than y has degree ≤ a − 3. *If e ≤ a − 3:* v = 1; by (1) p = 1 and L^a = 0. The other possible generators have degree a − 1, a + 1 (odd) or a + 2 (even). By (D): f_{a−1} = f_{e+1} = 0 (e + 1 is even, less than a and less than 2e; a − 1 ≠ e). If e ≥ 5: f_{a+1} = f_{e−1} = 0 and f_{a+2} = f_{e−2} = 0, so none exist. If e = 3, degrees a + 1, a + 2 exceed n − 3. So the generators are x, y: (P1). *If e = a − 1:* n = 2a − 1. The odd generators have degree a − 1 (v of them) or a + 1, so L^a = 0 and by (1) v = p. If a ≥ 6, f_{a+1} = f_{a−2} = 0 and f_{a+2} = f_{a−3} = 0. If a = 4, those degrees exceed n − 3 = 4. So (P2).

*Case (β).* Σ|y_i| = e with r ≥ 3, so e ≥ 9; the other odd generators z have degree ≥ e − 2. L^e is spanned by Y = y_1⋯y_r and the v generators of degree e (y_S z of degree e would need |y_S| ≤ 2). So (1) reads 1 + v = p + dim L^a; in particular dim L^a ≤ v. Y ≠ 0 in B^e; C = B/Ann(Y) has dimension a and in degrees ≤ a − 3 is exterior on the z's. Apply Lemma O.

 - (i) The z's of degree ≤ a − 3 sum to a. If e ≤ a − 3, then y's and z's have total n and contain everything in L^e: contradicts (2). If e = a − 1: at least two z's, all ≥ a − 3, so a ≤ 6: but e ≥ 9.
 - (ii) The z's of degree ≤ a − 3 (nonempty set) pair in degree, with nonzero products in L^a. If e = a − 1, they have degree a − 3 with 2(a − 3) ≤ a, excluded as before. Let e ≤ a − 3. v = 0 contradicts dim L^a ≤ v. If a ≠ 2e there are v generators of degree a − e too, so v² ≤ v, v = 1, and then z_e, z_{a−e} with the y's have total n and contain everything in L^e: contradicts (2). If a = 2e then v is even (skew form), C(v, 2) ≤ v, v = 2, and the y's with these two z's have total n: contradicts (2).
 - (iii) No z has degree ≤ a − 3. *If e ≤ a − 3:* v = 0, so p = 1, L^a = 0. Possible further generators have degrees a − 1, a + 1, a + 2, dual to e + 1, e − 1, e − 2, where F is zero (Λ(y) has total e, so nothing in degrees e − 1, e − 2, e + 1). So (P1). *If e = a − 1:* L^a = 0, p = 1 + v. If p ≥ 2, take x' ≠ x of degree a and the smallest y_1, |y_1| ≤ e − 6: x'y_1 has degree in [a + 3, n − 3] and is not in xF, against (W). So p = 1, v = 0. Finally f_{a+1} = f_{e−1} = 0, f_{a+2} = f_{e−2} = 0. So (P1). □

In case (P1) with 2a ≥ n + 1, a monomial of degree ≤ n is y_S or x y_S. So F^{n−2} = F^{n−1} = 0 and F^n = ⟨x y_1⋯y_r⟩. This monomial is nonzero in B: the class x must pair nontrivially with F^{n−a} = ⟨y_1⋯y_r⟩. So **there is no relation in degrees n − 2, n − 1, n.** In case (P2), F^{n−2} = 0; F^{n−1} = ⟨y y'⟩ is nonzero iff v ≥ 2; if v = 1 then F^n = ⟨xy⟩ has no relation. So **the first relation is not in degree n − 2 or n.**

**4.4. Impossibility, case A: some even generator of degree a with 2a ≤ m − 1.** Take a least.

*One even generator.* Suppose a second even generator x' of degree a' < m. By (W), a' ≤ a + δ, and no power of x' lies in the window [a + δ + 1, m − 1]. If a' = a ≥ 3 then x'^2, of degree 2a, is in it. If a' = a = 2, then x'^2 (degree 4) is in it for δ ≤ 1 (m ≥ 5), and x'^3 (degree 6) is in it for δ = 2 (m ≥ 9). So a' = a + 2, δ = 2, and x'^2 outside the window gives 2a + 4 ≥ m + 1; with m ≥ 2a + 1 and m ≡ 1 (mod 4) (we are in (II)) we get m = 2a + 1, n = 2a + 3, a ≥ 4, window [a + 3, 2a]. By (D) and (W) f_a = f_{a+3} = f_3, so there is an odd generator y of degree 3. If a ≥ 6, x'y, of degree a + 5, is in the window: contradiction. If a = 4: f_5 = f_6 ≥ 1 (x' has degree 6), so there is a generator z of degree 5 (no degree 2 generator as a = 4), and yz, of degree 8, is in the window [7, 8]: contradiction.

So F = Q[x] ⊗ L, L exterior on odd generators, vanishing in degrees [a + δ + 1, m − 1]. F^m ≠ 0 with m odd, so L has generators. Let s be their total degree.

*A1: s ≤ a + δ.* Let λ be the product of all odd generators. s ≤ m − 1 and s ≥ 3 ≥ δ + 1, so λ ≠ 0 in H and pairs nontrivially with F^{n−s}; since λ kills L in positive degrees, λx^i spans H^n for some i, n = s + ia. Let x^jℓ be a monomial of degree m. If j > i then (i+1)a ≤ m = ia + s − δ ≤ (i+1)a, so m = (i+1)a is even: no. So j ≤ i, and with ℓℓ' = ±λ, (x^jℓ)(x^{i−j}ℓ') ≠ 0 in H; the second factor has degree δ. If δ = 0: x^jℓ = ±x^iλ. So F^n is spanned by x^iλ, which is nonzero: no relation. If δ = 1, or δ = 2 and a > 2: F^δ = 0, so there is no monomial of degree m, F^m = 0: no relation. If δ = 2 and a = 2: s ≤ 4, so L has one generator y of degree 3, F^m is spanned by x^{(m−3)/2}y and this is nonzero: no relation.

*A2: s > a + δ.* Each odd generator has degree ≤ a + δ by the window. Adding generators one at a time, at some point a product of degree P ≤ a + δ becomes, after a further generator of degree d ≤ a + δ, a product of degree P + d ≥ m ≥ 2a + 1.
 - δ = 0: P + d ≤ 2a. Contradiction.
 - δ = 1 (m ≡ 1 mod 4, m ≥ 9): P, d ∈ [a, a+1], so d = a + 1, and m ≤ 2a + 2 so m = 2a + 1, a ≥ 4, n = 2a + 2. But f_a ≥ 1 is dual to f_{a+2} = f_2 (window [a + 2, 2a]) = 0. Contradiction.
 - δ = 2: m ≤ P + d ≤ (a + 2) + (a + 1), and m ≡ 1 (mod 4), so m = 2a + 1, a ≥ 4, n = 2a + 3, window [a + 3, 2a]; d ∈ {a − 1, a + 1}. f_a = f_{a+3} = f_3, f_a ≥ 1: there is y of degree 3. *a = 4:* degrees 3 and 5 cannot both occur (product of degree 8 in the window). So all odd generators have degree 3; P ≤ 6, P + 3 ≥ 9 means P = 6, so three generators of degree 3; but f_4 = 1 (only x) and f_4 = f_3 ≥ 3. Contradiction. *a ≥ 6:* a generator of degree a + 1 would give with y a product of degree a + 4 in the window. So d = a − 1, P = a + 2 = deg y_R, where R does not contain the generator z of degree d; y ≠ z. If y ∉ R, y·y_R has degree a + 5, in the window. If y ∈ R, y_{R∖y} z has degree 2a − 2, in the window. Contradiction. □

**4.5. Case B/C: every even generator of degree < m has 2a ≥ m + 1.** Here H² = 0: a degree 2 generator has 2·2 ≤ m − 1 as m ≥ 5. So H^{n−2} = H^{n−1} = 0, all generators of degree < n have degree ≤ n − 3, and H is free in degrees ≤ n − 3. In (I), 2a ≥ n + 1. In (II), m = 2b + 1 with b even, a > b is even, so a ≥ b + 2 and 2a ≥ m + 3 ≥ n + 1. So always 2a ≥ n + 1.

*C: no even generators of degree ≤ n − 3.* Lemma O: in (i), F^n is spanned by the product of all generators, which is nonzero; F^{n−1} and F^{n−2} are zero: no relation in degrees n − 2..n. (The product is nonzero: let T be as in the proof of Lemma O; y_T y_j spans H^n. In case (i) with q ≥ 2 or q = 1, T ∪ {j} has total degree n, so it is everything.) In (ii), n is even, and in degrees ≥ n − 2 up to n the free algebra has only products of two generators (three have degree at least d_1+d_2+d_3 ≥ (n − 2) + 3 > n), so only even degrees: the first relation has even degree. But m is odd. In (iii), H is a sphere, with no relation in degrees ≤ n.

*B, n odd* (that is (I), or (II) with n = m + 2): Lemma P and the remark after it: the first relation is not in degree n − 2 or n. Contradiction.

*B, n even* ((II) with n = m + 1): now H is free in degrees ≤ n − 2, δ = 1. Let x have the least even degree a; e = n − a is even, e < a. F^e = L^e is dual to F^a ∋ x, so it is nonzero, so it contains a product of at least two odd generators; so e ≥ 6 and the smallest odd generator y_1 has degree c ≤ e/2 ≤ e − 3. B = H/Ann(y_1) has odd dimension n − c, is free in degrees ≤ n − c − 2 on the generators of H other than y_1; it has x with a ≤ (n − c) − 3, and 2a ≥ n + 1. Lemma P applies; (P2) would need n − c = 2a − 1 ≥ n. So (P1): the generators of H of degree ≤ n − c − 3 other than y_1 are x and odd w_1..w_r with sum e − c. Any other generator has degree ≥ n − c − 2 = a + (e − c) − 2, and by (W) (δ = 1) degree ≤ a + 1. So e − c ≤ 3, hence (as c ≤ e/2, e ≥ 6) e = 6, c = 3, and its degree is a + 1, dual to f_5. Here a ≥ 8 (2a ≥ a + 7), the odd generators of degree < a are two of degree 3, so f_5 = 0: no such generator. So F = Q[x] ⊗ Λ(y_1, w_1, …, w_r) with odd total e, and F^{n−1} = x·Λ^{e−1} = 0. No relation in degree m = n − 1. Contradiction. □

## 5. Proof of Theorem 3

By Serre, f ∈ π_m(S^k) has infinite order only if m = k or (k even, m = 2k − 1, Hopf invariant ≠ 0).

**Decidable cases.** All groups π_i(Y) and representing maps are computable for finite simply connected Y (Brown), with equality decidable. If m < k then f = 0. If m = k, the question is divisibility by deg f in π_k(Y). Let f be torsion.

*Claim.* There is M ≥ 1, depending on f only, with (x + Mz)∘f = x∘f for all x, z ∈ π_k(Y) and all Y.

For s ≥ 2 the telescope of S^s under self-maps of degrees 1, 2, 3, … is the rationalisation of S^s, with torsion-free homotopy groups. Its π_m is the colimit of π_m(S^s) under these maps. So every torsion element of the finitely generated group π_m(S^s) is killed by some degree-j! self-map; choose M such that the degree-M self-map of S^s kills the torsion of π_m(S^s), for all k ≤ s ≤ m. By Hilton,

 (x + z')∘f = x∘f + z'∘f + Σ_w w(x, z')∘H_w(f),

a finite sum over basic products w of weight ≥ 2 in both letters. Each H_w is a homomorphism π_m(S^k) → π_m(S^{|w|}), so H_w(f) is torsion. For z' = Mz, bilinearity of Whitehead products gives w(x, z') = M^j w(x, z), j ≥ 1. And (M^j u)∘g = u∘(M^jι∘g) = 0 for u ∈ π_s(Y) and g a torsion element of π_m(S^s). So every correction vanishes. This proves the claim. The algorithm tests x∘f = c for x in representatives of the finite group π_k(Y)/M.

**Hard case.** k even, m = 2k − 1, h = H(f) ≠ 0. Let S ⊂ Z be c.e.-complete. By the DPRM theorem and gates, there is a fixed finite system of integral polynomials R_l(x_0, …, x_ν) of degree ≤ 2 with a ∈ S iff R_l(a, x_1, …, x_ν) = 0 has an integer solution. Homogenise R_l to a quadratic form R̃_l(v, x_0, …, x_ν) with a variable v, and add a variable u. Consider the homogeneous quadratic map q = (u², u x_0, u v, R̃_1, …) on Z^r. Then

 q(x) = (1, a, 1, 0, …, 0) is solvable iff a ∈ S,

since u = v = ±1 and x ↦ −x preserves q. No R̃_l contains u.

Let W be a wedge of r copies of S^k. π_{2k−1}(W) = ⊕_i π_{2k−1}(S^k) ⊕ ⊕_{i<j} Z[ι_i, ι_j]. Let g generate π_{2k−1}(S^k) mod torsion, and f ≡ φg mod torsion, φ ≠ 0. For x = Σ x_iι_i, Hilton's formula gives modulo torsion

 x∘f ≡ Σ_i φ x_i² g_i + h Σ_{i<j} x_i x_j [ι_i, ι_j].

(For one sphere: (xι)∘f = x f + C(x,2) h [ι, ι], and rationally f = (h/2)[ι, ι] because H[ι, ι] = 2 — up to the same sign convention — so this is x²f rationally.) Write q(x) = Σ q_ii x_i² + Σ_{i<j} q_ij x_ix_j and define a homomorphism

 ℓ : π_{2k−1}(W) → Z^p, torsion ↦ 0, g_i ↦ h q_ii, [ι_i, ι_j] ↦ φ q_ij.

So ℓ(x∘f) = φh·q(x). Let Y = W ∪ (2k-cells attached along generators of ker ℓ). Attaching 2k-cells to a simply connected complex divides π_{2k−1} by the subgroup generated: so π_{2k−1}(Y) ≅ im ℓ, π_k(Y) = Z^r. Let c_a be the image in π_{2k−1}(Y) of φ g_u + h a [ι_u, ι_{x_0}] + h [ι_u, ι_v]; since u occurs in no R̃_l, ℓ(c_a) = φh(1, a, 1, 0, …, 0). So c_a factors through f iff q(x) = (1, a, 1, 0, …) for some x ∈ Z^r, iff a ∈ S. Y and f are fixed and c_a is computed from a. Membership is c.e. by search. □

## 6. Proof of Theorem 4

Write H_A = H²(X, A; Z), and Γ = Γ(Z^r) = π_3(Y), identified with integral symmetric r × r matrices (γ(e) = ee^T, [e, e'] = ee'^T + e'e^T). Extension over the 3-skeleton is a linear problem; if solvable, the classes of primary extensions form a torsor under H²(X, A; Z^r) = H_A ⊗ Z^r. The remaining obstruction lies in H⁴(X, A; Γ) = Γ/dΓ, for some d ≥ 0 (one 4-cell). If d > 0 it is periodic in the torsor, so decidable by finite search. Let d = 0. The torsion of H_A contributes finitely many choices. Along the free part, with coordinates X ∈ M_{r×s}(Z), the obstruction is

 X Q X^T + XB + B^T X^T − C,

Q the integral symmetric cup-square matrix on H_A evaluated on the 4-cell (the polarisation of the k-invariant), B, C computable. Split Z^s = R ⊕ rad Q. The radical variables X_0 occur only as X_0B_0 + B_0^TX_0^T. A change of basis in Z^r and in rad Q puts B_0 in Smith form with elementary divisors e_1..e_t; then X_0B_0 + (X_0B_0)^T ranges over exactly the symmetric matrices with zero entries at (i, j) for i, j > t, entries at (i, j), i ≤ t < j, divisible by e_i, entries at i < j ≤ t divisible by gcd(e_i, e_j), and diagonal entries i ≤ t divisible by 2e_i. So the problem is: entries (i, j) with i, j > t must vanish exactly, and the other entries satisfy congruences. The rows i ≤ t of X enter only congruences. So after a finite search over residues mod some M, it remains to decide, for nondegenerate Q, whether XQX^T + XB + B^TX^T = C has a solution X in a given residue class. Completing the square (X + B^TQ^{-1}) and clearing denominators, we must decide whether

 ZQZ^T = D, Z ∈ M_{r×s}(Z), Z ≡ Z_0 (mod M)

is solvable, Q nondegenerate, D symmetric, possibly degenerate. This follows from reduction theory for orthogonal groups, effective by Grunewald–Segal, *Some general algorithms I: arithmetic groups* (cited, not reread):
 - Write Z = ΩP, where the rows of P are a basis of the primitive lattice W spanned rationally by the rows of Z. Let W_0 be its radical; W/W_0 carries a nondegenerate form G with D = Ω̄GΩ̄^T, where Ω̄, the part of Ω over W/W_0, has rank rk D. So det G divides a nonzero rk D-minor of D, and there are finitely many G up to equivalence.
 - There are finitely many W up to O(Q, Z): finitely many primitive isotropic W_0; then finitely many primitive sublattices of W_0^⊥/W_0 isometric to G under the image of the stabiliser of W_0, an arithmetic group in O(W_0^⊥/W_0); W is the preimage.
 - For each G, the Ω̄ with Ω̄GΩ̄^T = D fall into finitely many O(G, Z)-orbits (full column rank). The part of Ω over W_0 is arbitrary.
 - So the residues of Z mod M form the set of products of finitely many known residues with the images of O(G, Z) and O(Q, Z) in finite matrix groups, which are computable from generators. □

## 7. General finite complexes (no duality)

For a finite simply connected n-dimensional complex Y with N(Y) < ∞ one still has N(Y) ≤ 2n (an even generator x of degree a gives the relation x^{⌊n/a⌋+1}, of degree ≤ n + a ≤ 2n; with odd generators only, the first partial product of degree above n has degree at most 2n and vanishes). But Theorem 1 fails completely: S^a ∨ S^n with 3 ≤ a ≤ n, a odd, has N = n + a, and the n-skeleton of any product of Eilenberg–MacLane spaces, with any number of even generators, has N > n. Duality is what forces a single even generator.

## 8. What is cited, what is not proved, weakest step

- Cited: the extension dichotomy at N(Y) (Manin, and the repository); Sullivan–Barge realisation; Serre, Hilton, Brown; DPRM; Grunewald–Segal (Theorem 4 only).
- Not proved: which N > n of the form n + a with a | n, n/a even, occur for smooth manifolds beyond CP, HP, OP² (rational projective spaces). Fewest cells for the target S².
- Weakest steps: the case analysis of Lemma P (Section 4.3), and the cited effectivity in Theorem 4.
- Prior art found: none for Theorems 1, 2. Hopf factorisation hardness, and decidability for targets of dimension ≤ 3, are in `ManinResearchFourDirections/HopfSixManifold.md`; one top cell for CP^n and S² in `ManinThresholdCompanions/OneTopCell.md`. Fixed-source undecidability with Whitehead-type attaching maps: Čadek–Krčál–Matoušek–Vokřínek–Wagner, arXiv 1302.2370.
