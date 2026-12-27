# Fixed shape: generic product systems up to k ≤ n+3, cubic equations in two unknowns, and ∀∃ sentences linear in the existential unknowns

Status: Informal, for review.

Summary. A size recursion on product systems keeps its arguments injective for 2n−k+1 steps when the argument forms are in general position. This decides generic H_n for k ≤ n+3, which shrinks the open fixed-shape band to n+4..2n: for n = 4 only k = 8 remains, and an explicit arithmetic criterion covers part of that shape. The cell (degree 3, two unknowns) of Hilbert's tenth problem over Z is closed. Every ∀∃ sentence over Z whose existential unknowns enter linearly is decidable by p-adic compactness and Ax–Kochen–Ershov, which makes existential degree 2 the exact threshold. Product × binary-form systems are decided except in the Pell case, which is reduced to norm equations with congruence conditions that move with the parameter. Earlier packages affected: ProductSystemsFixedShapeBand and ProductSystemsExactRankReduction (band), UndecidabilityThresholdsOfFragmentFamilies (cell (3,2)), OneExistentialUnknownThreshold (credit to Tung).

## Results, ranked

| # | Statement | Status |
|---|---|---|
| A | Product systems H_n in lattice form with k ≤ n+3 unknowns, whose 2n argument forms are in general position (every k of them independent), are decidable by one uniform algorithm. So H_n is generically decidable for k ≤ n+3 as well as for k ≥ 2n+1, and the open band shrinks from n+2..2n to n+4..2n (n−3 shapes, previously n−1). More generally, if H_m is decidable, generic H_n is decidable for k ≤ n+m+1. For k ≤ n+2 the algorithm is elementary (Smith normal form only), which gives an elementary proof of the k = n+1 case that had previously used Runge's method | PROVED (the case k = n+3 uses the decidability of H_2: Siegel; Grunewald–Segal) |
| A′ | n = 4: H_4 is generically decidable at every shape except k = 8; n = 5: at every shape except k ∈ {9, 10} | PROVED (corollary of A) |
| B | n = 4, k = 8. A general-position instance is decidable whenever none of its eight "own coefficients" lies in the value set of the argument it shifts. In general, the residual at k = 2n is exactly the zero branches of the size recursion. For n = 4 these are support-3 instances of the residual class R_3 (two quadrics in A^5, log Fano) | PROVED (criterion and reduction); residual OPEN |
| C | Hilbert's tenth problem over Z for equations, and for systems, of degree ≤ 3 in two unknowns is decidable. This closes the cell (3, 2), which was previously recorded only for absolutely irreducible cubics. The genus-0 case is elementary apart from Baker's effective Thue theorem. The genus-1 case is Baker–Coates. Degree 4 in two unknowns is open (it contains smooth affine quartics of genus 3) | PROVED modulo Baker 1968 and Baker–Coates 1970 |
| D | ∀x∈Z^m ∃y∈Z^k [A(x)y = c(x)] is decidable for every polynomial matrix A and vector c, so systems linear in the existential unknowns are covered, with any number of universal and existential unknowns. With two existential unknowns, one linear and one quadratic, the problem is undecidable. So the existential-degree threshold for ∀*∃* over Z is exactly 2 | PROVED modulo Ax–Kochen–Ershov |
| E | Product × binary form: the systems pq = λ(r,t), Ar² + Bt² = λ′(p,q) are decidable unless −AB is a positive non-square. In the Pell case they are equivalent to norm equations N(Z) = G(q) in a real quadratic order, with G cubic and with congruence conditions modulo q and q² | PROVED (decidable cases and reduction); Pell case OPEN |
| F | Credit correction for OneExistentialUnknownThreshold: its Theorem 2 (∀^n∃ over Z is decidable) and Theorem 3 (∀^n∃² over Z is undecidable) are due to S.-P. Tung, "On weak number theories", Japan. J. Math. 11 (1985), as surveyed in C.-Y. Lin, arXiv 1912.09155, Thm 4(2) | CORRECTION |

The other targets in this group are unchanged. The n = 3 band {5, 6} was already closed by ProductSystemsExactRankReduction, Cor. 5.2. The 99-versus-107 question was already settled by UniversalProductCountReconciled. The fragment dichotomy over Z and the least m with ∀^m∃² undecidable (still 1 ≤ m₂ ≤ 11, and ≤ 9 if Sun's preprint arXiv 2609.01594 holds) remain open.

Transfer principle used (UniversalEngineTransport, "the object preserved by the reduction is part of the theorem"). In A, the property that survives each step of the size recursion is the injectivity of the remaining arguments. It is preserved through 2n−k+1 steps, and counting those steps gives the shape bound. In D, the property that survives the move from Z to the product of the Z_p is local solvability of each fibre. Compactness of Z_p makes the solvable set closed, and that is what preserves the ∀∃ quantifier order.

---

## A. The size recursion under general position

**Setting** (ProductSystemsExactRankReduction, §0–2). An instance of H_n in lattice form consists of a coset Λ of a rank-k lattice in Q^k and n constraints a_i(y)b_i(y) = c_i(y), where a_i, b_i, c_i are integer-valued affine functions. The arguments are the 2n functions a_i, b_i. Write a_i^ℓ, b_i^ℓ for their linear parts. The instance is *determined* if the linear map φ = (a_i^ℓ, b_i^ℓ)_i is injective. Then every c_i is an affine function of the arguments.

**Lemma 2.1 (cited from ProductSystemsExactRankReduction).** A determined instance of H_n is computably equivalent to a finite disjunction of H_{n−1} instances. Each disjunct is indexed by (i, side, θ). For side A it adds the linear equations A_i = θ and θB_i = λ_i, where A_i = a_i − β_ii and B_i = b_i − α_ii are shifts by constants, and λ_i is an affine combination of the arguments of the other constraints. Its constraints are the remaining j ≠ i. Side B is symmetric.

**Definition.** The arguments are in *general position* (GP) if every min(k, 2n) of the 2n linear forms a_i^ℓ, b_i^ℓ are linearly independent on Q^k.

For an instance of shape (s, r) with s unknowns and r linear equations Ax = b, so that k = s − r ≤ 2n, GP says the following. For every k-subset S of the 2n forms λ_i^ℓ, μ_i^ℓ, the s×s matrix [A; L_S] is nonsingular. This is a finite set of explicit polynomial non-vanishing conditions on the coefficients, and they are not all identically violated: take A = (I_r | 0) and generic forms. So GP fails only on a proper Zariski-closed set E_GP.

**Lemma A.1 (kernel bound).** Apply Lemma 2.1 recursively to a GP instance. Let a disjunct at depth t be given by choices (i_1, σ_1, θ_1), …, (i_t, σ_t, θ_t), with coset V_t and direction space W_t. Let v ∈ W_t be killed by every argument of the constraints not yet fixed. Then v is killed by at least 2n − t of the original linear forms. Hence, if t ≤ 2n − k, v = 0, and the depth-t instance is determined.

*Proof.* For each fixed constraint i_s, the fixed side F_s (A_{i_s} or B_{i_s}) is constant on V_t, because the disjunct imposes F_s = θ_s. So the linear part of F_s vanishes on W_t. That linear part is a_{i_s}^ℓ or b_{i_s}^ℓ, since the shifts are by constants. The remaining n − t constraints contribute 2(n − t) forms that vanish on v. Together that is 2(n−t) + t = 2n − t distinct original forms. If 2n − t ≥ k, GP says some k of them form a basis of (Q^k)*, so v = 0. ∎

**Theorem A.** Let m ≥ 0 and suppose H_m is decidable. Then every GP instance of H_n with k ≤ n + m + 1 is decidable, uniformly in the instance. Since H_0 (linear systems), H_1 and H_2 are decidable (ProductSystemsExactRankReduction, Thms 3.1–3.2), every GP instance with k ≤ n + 3 is decidable. For k ≤ n + 2 only Smith normal form is used.

*Proof.* Put T = n − m. If k ≤ 2n − (T − 1), Lemma A.1 makes every disjunct at depths 0, 1, …, T − 1 determined. So Lemma 2.1 can be applied T times in succession. This produces a finite, computable disjunction of H_{n−T} = H_m instances. They are decided by hypothesis, and the original instance is a yes-instance iff some disjunct is. The condition k ≤ 2n − T + 1 is the same as k ≤ n + m + 1. For m = 2 this gives k ≤ n + 3. For m = 1 it gives k ≤ n + 2, and H_1 reduces to H_0 by Lemma 2.1 (Thm 3.1 there), which is Smith normal form only. ∎

Nothing is needed about GP at intermediate depths, only GP of the original 2n forms, and nothing about the c_i. Every disjunct, determined or not, is still decided at depth T, because H_m is decided in full.

**Corollary A′.**
(a) Generic H_n is decidable for k ≤ n+3 (off E_GP) and for k ≥ 2n+1 (ProductSystemsFixedShapeBand, Thm 2.4). The open band is now n+4 ≤ k ≤ 2n, with n − 3 shapes.
(b) n ≤ 3: no band. This agrees with ProductSystemsExactRankReduction, Cor. 5.2.
(c) n = 4: the band is {8}. n = 5: the band is {9, 10}.
(d) If H_3 is decidable, the band becomes n+5..2n.
(e) For k = n + 1, the case of Thm 3.1 of ProductSystemsFixedShapeBand, which was proved by Runge's method, the proof here uses only Smith normal form and works for every GP instance, not only off that theorem's exceptional set.

**Remark (what changes at k = n + 4).** Let t = 2n − k + 1 be the first depth at which Lemma A.1 no longer applies. The kernel there lies in a line L = ker(k − 1 forms). L lies in W_t only if θ_t = 0, because λ_{i_t} vanishes on L. In addition, each earlier θ_s must take one specific rational value determined by the later ones. Beyond n + 3, the only bad disjuncts are therefore these coincidences. They do not form a Zariski-closed set, which is why the bound in A stops at n + 3 for Zariski genericity.

## B. The shape k = 2n, and n = 4, k = 8

At k = 2n, GP means that the 2n forms are a basis. The decomposition of c_i in the arguments is then unique, and so are the own coefficients α_ii, β_ii.

**Lemma B.1.** At k = 2n, depth 1, a disjunct with θ ≠ 0 is determined. A disjunct with θ = 0 has a kernel of dimension exactly 1. It is spanned by the vector v on which only the free side G_i is nonzero. Its constraints j ≠ i then satisfy a_jb_j − c_j^0 = β_{j,G_i}·G_i. So it is an H_{n−1} instance of exact rank n − 2 whose free direction has support {j : β_{j,G_i} ≠ 0}, which is generically of size n − 1.

*Proof.* Let v be in the kernel. Then F_1(v) = 0, all remaining arguments vanish on v, and θG_1(v) = λ_1(v). Since λ_1 is a combination of the remaining arguments, λ_1(v) = 0. If θ ≠ 0, then G_1(v) = 0, so all 2n forms vanish on v and v = 0. If θ = 0, G_1(v) is free, which gives one dimension. The description of the constraints follows by substituting the basis expansion of c_j. ∎

**Theorem B.** Let n = 4, k = 8, and let the instance be GP. Suppose that for every i, β_ii ∉ a_i(Λ) and α_ii ∉ b_i(Λ). Each value set a_i(Λ) is a coset c + gZ, computable from the instance. Then the instance is decidable.

*Proof.* A θ = 0 disjunct of side A for constraint i needs a_i(y) = β_ii for some y ∈ Λ, which is impossible. Similarly for side B. All remaining depth-1 disjuncts have θ ≠ 0. By Lemma B.1 they are determined H_3 instances, and determined H_3 instances are decidable (Lemma 2.1, then Thm 3.2 of ProductSystemsExactRankReduction). ∎

So, unconditionally, the residual of generic H_4 at k = 8 consists of the depth-one zero branches. Each one is a pair of quadrics in five unknowns, P_j/β_j − P_l/β_l = (affine) with P_j = a_jb_j (j ≠ i), on the codimension-one subspace λ_i = 0. These are support-3 members of R_3. The completed variety is a complete intersection of two quadrics in P^5, with ω(D) ≅ O(−1). It is log Fano, but the fibration method of ProductSystemsFixedShapeBand needs fibres of positive dimension with constant coefficients, and the products prevent that here. Deciding these instances is OPEN. For general n, the same argument applies along paths with all θ ≠ 0, as long as the own coefficients at depths 0, …, n − 4 avoid their value sets. That is a computable sufficient condition.

Heuristic, not proved: for fixed GP data, β_ii ∈ Z is a congruence condition on c_i modulo the denominator of a column of φ^{-1}. That denominator is typically large, so the condition of Theorem B should fail only on a density-zero set of instances. CONJECTURE: H_4 is decidable at k = 8 on a set of density one.

## C. Cubic equations in two unknowns

**Theorem C.** There is an algorithm that decides, for f_1, …, f_r ∈ Z[x, y] of degree ≤ 3, whether they have a common zero in Z².

*Proof.* **Systems reduce to one equation.** Let g = gcd(f_i). Then ∩Z(f_i) = Z(g) ∪ ∩Z(f_i/g). The polynomials f_i/g have no common factor, so they have finitely many common complex zeros. These are computable by resultants and can be tested for integrality. It remains to decide a single f with deg f ≤ 3. Factor f over Q and treat each factor. Factors of degree ≤ 2 are classical (Siegel; Grunewald–Segal; for two unknowns, binary quadratic theory).

**Q-irreducible but not absolutely irreducible, of degree 3.** Then f = c·ℓ_1ℓ_2ℓ_3 with ℓ_i distinct conjugate lines over a cubic field. A rational point on ℓ_1 lies on every conjugate line. So the integer points lie in ℓ_1 ∩ ℓ_2 ∩ ℓ_3, a set of at most one point, which is computed and tested.

**Absolutely irreducible, genus 1.** Here the projective closure is smooth. Integer points are bounded effectively by A. Baker, J. Coates, "Integer points on curves of genus 1", Proc. Cambridge Philos. Soc. 67 (1970), and a finite search decides.

**Absolutely irreducible, genus 0.** The curve has a unique singular point P. It is unique because a line through two singular points would meet the cubic with multiplicity ≥ 4. Being unique, P is Galois-fixed, so P ∈ P²(Q).

*P affine, P = (x_0, y_0) ∈ Q².* Put x = x_0 + u, y = y_0 + v. Then f = F_2(u,v) + F_3(u,v), with F_2 ≠ 0 (multiplicity exactly 2; multiplicity 3 would make f a union of lines) and F_3 ≠ 0. F_2 and F_3 are coprime, because a common linear factor would divide f. Every rational point other than P is (u, v) = s(b, a) with (b, a) primitive and s ∈ Q*. Substituting gives s = −F_2(b,a)/F_3(b,a), with F_3(b,a) ≠ 0. When F_3(b,a) = 0 there is no such point, since F_2(b,a) ≠ 0 by coprimality. Let D > 0 clear the denominators of x_0 and y_0. Integrality forces F_3(b,a) to divide D·b·F_2(b,a) and D·a·F_2(b,a), hence D·F_2(b,a), because gcd(a,b) = 1. Put g = gcd(F_2(b,a), F_3(b,a)). Since the resultant R of F_2 and F_3 satisfies R·X⁴, R·Y⁴ ∈ (F_2, F_3), g divides R. Hence F_3(b,a)/g divides D, and 0 < |F_3(b,a)| ≤ D|R| =: B. Split by the factorisation of F_3 over Q:
- F_3 irreducible over Q: finitely many Thue equations F_3 = m with |m| ≤ B. Their solutions are effectively bounded (A. Baker, "Contributions to the theory of Diophantine equations I", Phil. Trans. R. Soc. A 263 (1968)).
- F_3 = ℓQ with Q irreducible, or ℓ_1ℓ_2ℓ_3 with the ℓ_i distinct, or ℓ_1²ℓ_2: the factors have integer values whose product is bounded, so each factor is bounded. Two independent bounded linear forms leave finitely many (b,a). In the case ℓQ, restricting Q to a line ℓ = c gives a nonconstant quadratic, because ℓ ∤ Q, so again finitely many (b,a). This case is elementary.
- F_3 = κℓ³: here ℓ is rational, since the triple root is Galois-fixed. Then |ℓ(b,a)| ≤ B^{1/3}, so (b,a) lies on finitely many lines ℓ = c. Parametrise (b,a) = (b_0,a_0) + τw. The map (b,a) ↦ (u,v) is homogeneous of degree 0, so primitivity can be dropped. Then u(τ), v(τ) are polynomials in τ divided by the constant κc³. Integrality of x_0 + u and y_0 + v is a congruence condition on τ modulo a fixed number, and it is decided by checking one period.
Finally, test whether P itself is integral.

*P at infinity.* Apply a GL_2(Z) change of coordinates (s, z), which preserves integer points, so that P = [0:1:0]. A double point there means F = z·G_2(s,w) + G_3(s,w). Affinely, f = zA(s) + B(s) with deg A ≤ 2, deg B ≤ 3, and A, B coprime. A common factor would divide f, and A ≡ 0 would make f a product of lines. Integer points are the s with A(s) ≠ 0 and A(s) | B(s). From UA + VB = R ∈ Z∖0 we get A(s) | R. If deg A ≥ 1 this bounds s. If A is a nonzero constant, the condition is a periodic congruence in s. Elementary. ∎

**Placement.** The table of UndecidabilityThresholdsOfFragmentFamilies recorded (3, 2) for absolutely irreducible cubics only. The full cell is decidable. The result is assembled from classical theorems and is probably folklore. The next cell, (4, 2), contains integer points on smooth affine planar quartics of genus 3. Siegel's theorem makes those finite, but no effective bound is known in general, so (4, 2) is OPEN, at effective Siegel. Over Q, the cell (3, 2) contains the existence of rational points on genus-1 curves, which is open.

## D. ∀∃ sentences linear in the existential unknowns

**Theorem D.** Let A ∈ Z[x_1..x_m]^{l×k} and c ∈ Z[x]^l. It is decidable whether ∀x ∈ Z^m ∃y ∈ Z^k : A(x)y = c(x).

*Proof.* Step 1 (local–global for each fibre). For fixed x ∈ Z^m, the system A(x)y = c(x) has integer coefficients. By Smith normal form A(x) = UDV it is solvable in Z iff d_i | (U^{-1}c)_i for i ≤ rank and (U^{-1}c)_i = 0 for i > rank. That is iff it is solvable in Z_p for every prime p.

Step 2 (closure). For a prime p, let σ_p be the sentence ∀x ∈ Z_p^m ∃y ∈ Z_p^k A(x)y = c(x). We claim: the original sentence holds ⟺ σ_p holds for every p.
(⇐) By Step 1.
(⇒) Take x ∈ Z_p^m and integers x_N → x. Each x_N has a solution y_N ∈ Z^k ⊂ Z_p^k. Z_p^k is compact, so a subsequence of the y_N converges to some y, and A(x)y = c(x) by continuity.

Step 3 (deciding ∀p σ_p). σ_p is one sentence of the valued-field language, independent of p. For each p, Q_p is decidable (Ax–Kochen; Ershov). By Ax–Kochen–Ershov together with Ax's theory of pseudo-finite fields, the set of sentences true in Q_p for all but finitely many p is decidable (J. Ax, S. Kochen, "Diophantine problems over local fields III", Ann. of Math. 83 (1966); J. Ax, "The elementary theory of finite fields", Ann. of Math. 88 (1968)). If σ is not in this set, the sentence is false. If it is, a proof search from the recursive axioms of that theory terminates. The proof found uses finitely many axioms, each of which holds in Q_p for all p beyond an explicit N: "residue characteristic ≠ ℓ", and the Lang–Weil-type pseudo-finiteness axioms of bounded degree. So σ_p holds for all p > N, and the primes p ≤ N are checked one by one. ∎

**Sharpness.** With two existential unknowns, one appearing linearly and one quadratically, the problem is undecidable. ¬∃u∈Z^{11} D(u)=0 ⟺ ∀u ∃y,t: D(u)y = (2t−1)(3t−1), by Sun's 11-unknown theorem and the ≠ gadget of OneExistentialUnknownThreshold, Thm 3 (Tung 1985 for the qualitative statement). With one existential unknown, any degree is decidable (Tung 1985; OneExistentialUnknownThreshold, Thm 2). So for ∀*∃* over Z: one existential unknown is decidable in any degree; any number of existential unknowns is decidable if they enter linearly; two existential unknowns with existential degree 2 are undecidable. The same proof works over O_K, using local–global for linear systems over a Dedekind domain and AKE for the completions of K.

Where the proof stops: for a disjunction of linear systems, Step 1 fails, because different primes may need different disjuncts. This is exactly how the quadratic gadget (2t−1)(3t−1) produces undecidability.

Novelty: we did not find Theorem D stated in the literature. It may be contained in Tung's work on ∀∃ sentences over integral domains (Ann. Pure Appl. Logic 1990); that paper was not read.

## E. Product × binary form

Consider the system pq = λ(r,t) = αr + βt + γ, Ar² + Bt² = λ′(p,q) = α′p + β′q + γ′. As in ProductSystemsExactRankReduction, Prop. 4.2(c), this is the support-2 stratum of R_3 with products p·q, r·r, t·t.

**Proposition E.1.** The system is decidable unless −AB is a positive non-square.

*Proof.* If p = 0 or q = 0, then λ(r,t) = 0, a line, and the second equation becomes one quadratic congruence or equation along the line with one free linear unknown. That is decidable. Otherwise max(|p|, |q|) ≤ |pq| ≤ CH, where H = max(|r|, |t|). So |Ar² + Bt²| ≤ C′H.
- Definite case (AB > 0): this forces H to be bounded, and a finite search decides.
- Split case (−AB a square, or AB = 0 after scaling): Ar² + Bt² = ℓ_1ℓ_2 with rational ℓ_i. Then min(|ℓ_1|, |ℓ_2|) is bounded, so (r,t) lies on finitely many lines ℓ_1 = c. On such a line, ℓ_2 and λ are linear in the parameter τ. If c ≠ 0, τ is linear in (p,q), and the system becomes (p − b)(q − a) = e with congruence conditions, which is decidable. If c = 0, it is a line in (p,q) with one quadratic congruence, also decidable. ∎

**Proposition E.2 (Pell case: reduction).** Let −AB = d·(square) with d > 1 squarefree. Write ξ = r + t√d, normalised so that the quadratic form is N(ξ) up to a constant, and λ = Tr(ωξ) + γ with ω ∈ Q(√d). The instances with q ≠ 0 are equivalent to the following: ∃ q ≠ 0, ∃ Z ∈ −α′ω′ + qO with N(Z) = G(q) := β′q³ + γ′q² + α′γq + α′²N(ω), and Tr(ωZ) + 2α′N(ω) ≡ 0 (mod q²), after clearing fixed denominators.

*Proof.* Put p = λ/q. Multiplying N(ξ) = α′λ/q + β′q + γ′ by q gives qN(ξ) − α′(ωξ + ω′ξ′) − α′γ = β′q² + γ′q. Multiplying by q again and completing the norm: N(qξ − α′ω′) = q²N(ξ) − qα′Tr(ωξ) + α′²N(ω) = G(q). The condition q | λ is the stated congruence modulo q². ∎

So the open part of product × Pell is a family of norm equations whose right-hand side is a cubic in q and whose congruence conditions move with q. It is the set of integer points on a conic bundle over the q-line. When α′ = 0 it becomes the affine cubic surface p(N(ξ) − c) = Tr(ω̃ξ) + c′. For each fixed q, finitely many orbits under the congruence subgroup of units decide the fibre, but no bound on q is known. Whether the unit ε reaches the required class modulo q is a question of Artin primitive-root type. This is where the problem stands: OPEN.

## F. Credit correction

C.-Y. Lin, arXiv 1912.09155, Thm 4(2), surveys S.-P. Tung, "On weak number theories" (Japan. J. Math. 11 (1985)) as follows: ∀^n∃ equations over Z are decidable for every n, ∀^n∃ over N is undecidable, and ∀^n∃² over Z is undecidable. These are the qualitative contents of Theorems 2–4 (Z and N rows) of OneExistentialUnknownThreshold. That package should credit Tung. What remains its own is the structure theorem, the coNP-completeness, the explicit m = 11, and the O_K rows.

## Open after this pass

1. H_n at n+4 ≤ k ≤ 2n. First cases: n = 4, k = 8 (support-3 zero branches), and n = 5, k ∈ {9, 10}.
2. R_3: the product × Pell norm equations of E.2; the support-3 stratum.
3. (4, 2) over Z, which is effective Siegel for planar quartics.
4. m₂ (1 ≤ m₂ ≤ 11). Decidability of disjunctions of linear-in-y systems, the first case beyond Theorem D.
5. The fragment dichotomy over Z (Conjecture 4.1 of UndecidabilityThresholdsOfFragmentFamilies).

## Credits

Siegel; Grunewald–Segal; Baker (1968); Baker–Coates (1970); Ax–Kochen (1966); Ershov; Ax (1968); Tung (1985); C.-Y. Lin, arXiv 1912.09155; Z.-W. Sun (Sci. China Math. 2021; preprint arXiv 2609.01594); Ekedahl, Poonen, Bhargava (cited through ProductSystemsFixedShapeBand). Earlier packages: ProductSystemsExactRankReduction, ProductSystemsFixedShapeBand, UndecidabilityThresholdsOfFragmentFamilies, OneExistentialUnknownThreshold, UniversalProductCountReconciled, UniversalEngineTransport.

Authored by AI; not verified by humans.
