# Unions of mapping degree sets over aspherical targets, and new half-cofinite degree sets

Informal written proof. Not independently audited. Date 2026-12-07. No computation is used.

Manifolds are closed, oriented and connected. D(M,N) = {deg f : f : M → N} for M, N of equal dimension n. For an aspherical N we write Γ = π₁N and ω ∈ H^n(Γ;Z) = H^n(N;Z) for the dual of the fundamental class.

## 0. Results

| | Statement | Status |
|---|---|---|
| Lemma 1 | For aspherical N: D(M,N) = {⟨ω, φ_* z_M⟩ : φ ∈ Hom(π₁M, Γ)}, z_M := (c_M)_*[M] ∈ H_n(π₁M;Z). | standard |
| Lemma 2 | Γ = π₁N (N closed aspherical) is not virtually abelian iff for every finite-index H ≤ Γ the centraliser C_Γ(H) has infinite index. | PROVED |
| **Theorem U** | **Union lemma.** Let n ≥ 4 and M_1, M_2 closed oriented n-manifolds. There is a closed oriented n-manifold M = M_1 ⊔⊔ M_2 with D(M,N) = D(M_1,N) ∪ D(M_2,N) for **every** closed oriented aspherical n-manifold N whose fundamental group is not virtually abelian. | PROVED |
| Cor 3 | For such N (n ≥ 4) the family R_N = {D(M,N) : M} is closed under finite unions, finite sums and negation. | PROVED (sums: Costoya–Muñoz–Viruel) |
| **Thm 4** | **A half-cofinite degree set.** Let X be the 5-dimensional mapping torus of Costoya–Muñoz–Valverde-Morales–Viruel (T⁴-bundle over S¹ with monodromy of characteristic polynomial x⁴ − x + 1) and Nm := D(X,X). Then H := Z_{≤0} ∪ Nm and −H = Z_{≥0} ∪ (−Nm) are mapping degree sets of 5-manifolds. Nm ⊆ Z_{≥0} contains 1 and all fourth powers, but no integer n with v_p(n) = 1 for any prime p modulo which x⁴ − x + 1 has no root (e.g. p = 2). | PROVED, given the cited results of CMVV |
| Prop 5 | H satisfies H ∪ (−H) = Z, H ≠ Z, and H is not symmetric, not one-signed, not of the form R·F (R one-signed, F finite), not reachable by intersecting with symmetric sets, and not in the closure of {additive submonoids} ∪ {finite sets containing 0} under sums and products. | PROVED (uses Chebotarev/Frobenius density) |
| Prop 6 | If D(M,N) = Z_{≤1} then D(N,N) = {0,1}. Hence over an aspherical non-flat N of dimension ≥ 4, Z_{≤1} ∈ R_N iff D(N,N) = {0,1} and finitely many sources M_i with D(M_i,N) ⊆ Z_{≤1} cover Z_{<0}. | PROVED (reduction) |
| Z_{≤1} | | OPEN |

---

## 1. Degrees into aspherical targets

**Lemma 1.** Let N be aspherical. Every homomorphism φ: π₁M → Γ is induced by a map f_φ = Bφ∘c_M, unique up to homotopy (up to conjugation of φ), where c_M : M → B(π₁M) is the classifying map. deg f_φ = ⟨f_φ^*ω, [M]⟩ = ⟨ω, φ_* z_M⟩.

*Proof.* N = K(Γ,1); free homotopy classes [M, N] correspond to Hom(π₁M, Γ)/conjugation, and every map is homotopic to some f_φ. The degree formula is naturality. ∎

**Fact 1′.** If f : M → N (N closed) has π₁-image contained in a subgroup K of infinite index, then deg f = 0: f lifts to the cover N_K, which is a non-compact connected n-manifold, so H_n(N_K;Z) = 0. Equivalently, a nonzero degree forces the image to have finite index.

**Lemma 2.** Let Γ be torsion-free. Γ is virtually abelian iff some finite-index H ≤ Γ has C_Γ(H) of finite index.

*Proof.* If A ≤ Γ is abelian of finite index, C_Γ(A) ⊇ A. Conversely, if H and C_Γ(H) both have finite index, K := H ∩ C_Γ(H) has finite index and every element of K commutes with every element of H ⊇ K, so K is abelian. ∎

For a closed aspherical N, "π₁N virtually abelian" means N is homotopy equivalent to a flat manifold (Bieberbach). Examples of the non-virtually-abelian case: nilmanifolds that are not tori, all closed hyperbolic manifolds, the targets of the earlier folders of this repository (their centralisers of finite-index subgroups are fibre tori of positive codimension), and the mapping torus X of §3.

---

## 2. Theorem U

**Construction.** Let G_k = π₁M_k, with finite generating sets {a_i} ⊂ G_1 and {b_j} ⊂ G_2. In M_1 # M_2 (π₁ = G_1 ∗ G_2 since n ≥ 3) choose disjoint embedded circles γ_{ij} representing the commutators [a_i, b_j]. Each has trivial normal bundle (an orientable rank-(n−1) bundle over S¹). Do surgery on all of them: remove S¹ × D^{n−1}, glue in D² × S^{n−2}. Call the result M; it is closed, connected and orientable, oriented compatibly.

**Step 1: π₁M = G_1 × G_2.** For n ≥ 4, removing a circle (codimension ≥ 3) does not change π₁, and gluing D² × S^{n−2} (S^{n−2} simply connected) adds exactly the relation γ_{ij} = 1. So π₁M = (G_1 ∗ G_2)/⟨⟨[a_i,b_j]⟩⟩. In this quotient the images of G_1 and G_2 commute (their generators do), so it is a quotient of G_1 × G_2; the natural map G_1 ∗ G_2 → G_1 × G_2 kills the relators, so the quotient maps onto G_1 × G_2, and the two maps are mutually inverse. ∎

**Step 2: the class.** Let z_k = (c_{M_k})_*[M_k] ∈ H_n(G_k) and i_k : G_k → G_1 × G_2 the inclusions. Then z_M = (i_1)_*z_1 + (i_2)_*z_2.

*Proof.* Let W be the trace of the surgeries: (M_1 # M_2) × [0,1] with 2-handles attached along γ_{ij} × {1}. Then ∂W = M ⊔ −(M_1 # M_2). Let q be the composite M_1 # M_2 → B(G_1 ∗ G_2) → B(G_1 × G_2). It extends over W because each attaching circle maps to a null-homotopic loop. Turned upside down, W is obtained from M by attaching handles of index n − 1 ≥ 3, so π₁M → π₁W is an isomorphism, and the restriction of the extension to M induces the isomorphism of Step 1; since B(G_1 × G_2) is aspherical this restriction is homotopic to c_M. Bordism invariance gives z_M = q_*[M_1 # M_2]. The classifying map of M_1 # M_2 factors, up to homotopy, through the pinch M_1 # M_2 → M_1 ∨ M_2 followed by c_{M_1} ∨ c_{M_2} into BG_1 ∨ BG_2 ≃ B(G_1 ∗ G_2), and the pinch sends [M_1 # M_2] to [M_1] + [M_2]. Hence q_*[M_1 # M_2] = (i_1)_*z_1 + (i_2)_*z_2. ∎

**Step 3: degrees.** Let N be aspherical of dimension n with Γ not virtually abelian. By Lemma 1 and Step 2, D(M,N) is the set of numbers

 ⟨ω, (ψ_1)_* z_1⟩ + ⟨ω, (ψ_2)_* z_2⟩ = deg f_{ψ_1} + deg f_{ψ_2},

over pairs of homomorphisms ψ_k : G_k → Γ whose images commute elementwise (ψ_k = φ∘i_k), where f_{ψ_k} : M_k → N.

* ⊇: for ψ_1 arbitrary and ψ_2 trivial the images commute and the value is deg f_{ψ_1}; this gives D(M_1,N), and symmetrically D(M_2,N).
* ⊆: if deg f_{ψ_1} ≠ 0, then H := ψ_1(G_1) has finite index (Fact 1′), ψ_2(G_2) ⊆ C_Γ(H), which has infinite index (Lemma 2), so deg f_{ψ_2} = 0 (Fact 1′). So every value is deg f_{ψ_1} ∈ D(M_1,N) or deg f_{ψ_2} ∈ D(M_2,N). ∎

The manifold M depends only on M_1, M_2 (and choices of circles), not on N. Iterating gives finite unions.

**Remarks.** (1) For tori Theorem U fails in this form: commuting homomorphisms Z^n → Z^n can both have nonzero degree contributions. (2) The construction is the "direct product of fundamental groups" counterpart of the connected sum, which gives the free product and the sum of degree sets.

**Corollary 3.** For N closed aspherical with π₁ not virtually abelian, n ≥ 4: R_N is closed under (i) unions (Theorem U), (ii) sums, D(M_1 # M_2, N) = D(M_1,N) + D(M_2,N) (Costoya–Muñoz–Viruel, arXiv 2301.13719, Lemma 3.1; it needs only π_{n−1}N = 0), and (iii) negation, D(−M,N) = −D(M,N). ∎

---

## 3. A half-cofinite degree set

**The target.** Following Costoya–Muñoz–Valverde-Morales–Viruel (arXiv 2607.27993, §3, n = 2 there), let F ∈ SL_4(Z) be the matrix of f(z_1, z_2, z_3, z_4) = (z_2, z_3, z_4, z_1^{-1}z_2) on H_1(T⁴), with characteristic polynomial p(x) = x⁴ − x + 1, and X the mapping torus of f, an aspherical 5-manifold with π₁X = Z⁴ ⋊_F Z. Cited from that paper:

* (C1) [Prop 3.1 and its proof] D(X,X) = {d·det G : G ∈ M_4(Z), GF = F^d G}, and whenever det G ≠ 0 one has d = 1. Consequently D(X,X) = {det G : G ∈ M_4(Z), GF = FG} ⊆ Z_{≥0}, and x⁴ ∈ D(X,X) for all x ∈ Z.
* (C2) [Thm 3.4] D(X^{#s}, X) = Z_{≥0} for a suitable s (Hilbert–Waring for fourth powers).

**X is not flat.** p has a root of absolute value > 1 (CMVV §3), so no power F^r (r ≥ 1) fixes a finite-index sublattice of Z⁴. If π₁X had a finite-index abelian subgroup A, it would contain some (v, r) with r ≥ 1 and a finite-index sublattice L ⊆ Z⁴, and commutation gives F^r|_L = id, a contradiction. So Theorem U applies to N = X (n = 5).

Write Nm := D(X,X).

**Lemma 7 (local obstruction).** Let p be a prime such that x⁴ − x + 1 has no root modulo p. Then no element of Nm has p-adic valuation exactly 1. In particular 2 ∉ Nm (x⁴ − x + 1 ≡ 1 at x = 0, 1 mod 2).

*Proof.* Let d = det G ∈ Nm, d ≠ 0, with GF = FG. Then |d| = |Z⁴/GZ⁴| and GZ⁴ is F-stable, so Q := Z⁴/GZ⁴ is a finite Z[F]-module. If v_p(d) = 1, the p-primary part Q_p has order p, so Q_p ≅ Z/p and F acts on it as multiplication by some r ∈ F_p. By Cayley–Hamilton p(F) = 0 on Z⁴, hence on Q_p, so p(r) ≡ 0 (mod p), contrary to the choice of p. ∎

**Lemma 8.** There are infinitely many primes modulo which x⁴ − x + 1 has no root.

*Proof.* x⁴ + x + 1 is irreducible over F_2, so x⁴ − x + 1 is irreducible over Q and its Galois group G acts transitively on the four roots. By Jordan's lemma some σ ∈ G fixes no root. By the Frobenius (or Chebotarev) density theorem infinitely many primes p ∤ disc(p) have Frobenius in the conjugacy class of σ; by Dedekind's theorem the factorisation of x⁴ − x + 1 modulo such p has the cycle type of σ, which has no fixed point, so there is no linear factor. ∎

**Theorem 4.** H := Z_{≤0} ∪ Nm and −H = Z_{≥0} ∪ (−Nm) are mapping degree sets of closed oriented 5-manifolds, with target X.

*Proof.* D(−X^{#s}, X) = −Z_{≥0} = Z_{≤0} by (C2) and Corollary 3(iii); D(X,X) = Nm. Theorem U with M_1 = −X^{#s}, M_2 = X gives D(M,X) = Z_{≤0} ∪ Nm. Reversing the orientation of M gives −H. ∎

More generally, for every closed oriented 5-manifold M' with D(M',X) ⊆ Z_{≥0}, the set Z_{≤0} ∪ D(M',X) is a degree set; e.g. Z_{≤0} ∪ (Nm + … + Nm) (j summands, from X^{#j}).

**Proposition 5.** H satisfies:

(a) H ∪ (−H) = Z, H ≠ Z (2 ∉ H by Lemma 7), so H is neither symmetric nor one-signed.

(b) The positive part Nm ∖ {0} is infinite (it contains all x⁴) and contains no infinite progression {a + kd : k ≥ 0} with a, d ≥ 1.

(c) H is not in the class 𝒞′ obtained from additive submonoids of Z and finite sets containing 0 by finitely many sums and products (this contains the class C of arXiv 2607.27993 and their products with finite sets).

(d) H is not of the form R·F with R ⊆ Z_{≥0} or R ⊆ Z_{≤0} and F finite.

(e) H is not of the form S ∩ E with S symmetric unless E = H (so it is not produced by the intersection-with-symmetric method of the one-signed and sign-selecting constructions).

*Proof.* (a) Clear. (b) Given a, d, choose by Lemma 8 a prime p with no root and p ∤ d; choose k with a + kd ≡ p (mod p²) (d is invertible mod p²). Then v_p(a + kd) = 1, so a + kd ∉ Nm by Lemma 7.

(c) Claim: every S ∈ 𝒞′ has property (P): if S ∩ Z_{>0} is infinite then S ⊇ {a + kd : k ≥ 0} for some a, d ≥ 1, and likewise for S ∩ Z_{<0} with a negative progression. Submonoids: an infinite positive part contains some d ≥ 1 and then all kd. Finite sets: vacuous. Sums (both summands contain 0): if A + B is unbounded above, A or B is, say A; then A ⊇ a positive progression and A + B ⊇ A + 0. Products: if A·B has infinitely many positive elements then, since a product of two bounded sets is bounded, after passing to a subsequence of pairs (a,b) with ab > 0 and ab → ∞, one factor, say A, has infinitely many elements of a fixed sign σ, and B contains an element b_0 ≠ 0 of the same sign σ. A ⊇ {σ(a_0 + kd)} by (P) for A, so A·B ⊇ {|b_0|(a_0 + kd)}. Negative parts are symmetric. H violates (P) by (b).

(d) Suppose H = R·F with R ⊆ Z_{≥0} (the case R ⊆ Z_{≤0} is the same with signs swapped). Each negative −q (q prime) of H equals f·r with f ∈ F negative; since F is finite and q prime, for all large q we get f = −1 and q ∈ R. F contains some f_+ > 0, since 1 ∈ H is f·r with r ≥ 0. Then f_+·q ∈ H ∩ Z_{>0} = Nm ∖ {0} for all large primes q. Choose q no-root (Lemma 8) and q ∤ f_+: v_q(f_+ q) = 1, contradicting Lemma 7.

(e) This is Proposition 8 of the folder SignSelectingDegreeSets (A ∪ −A = Z forces E = A). ∎

The same holds for −H.

---

## 4. Z_{≤1}

**Proposition 6.** (i) If D(M,N) = Z_{≤1} for some M, then D(N,N) = {0,1}. (ii) Let N be aspherical, π₁N not virtually abelian, n ≥ 4. Then Z_{≤1} ∈ R_N iff D(N,N) = {0,1} and there are finitely many M_i with D(M_i,N) ⊆ Z_{≤1} and ∪_i D(M_i,N) ⊇ Z_{<0}.

*Proof.* (i) Let f: M → N have degree 1. For a self-map h of degree k, h∘f has degree k, so k ≤ 1. If k ≤ −1 then h∘h has degree k² ≤ 1, so k = −1; composing h with a map M → N of degree −2 gives degree 2 ∉ Z_{≤1}. (ii) "If": by Theorem U, D(N,N) ∪ ⋃_i D(M_i,N) = Z_{≤1}. "Only if": (i), with the single source M. ∎

Consequences. No target with a self-map of degree outside {0,1} carries Z_{≤1}: this excludes X and all torus mapping tori (scalar matrices commute with the monodromy), nilmanifolds with a positive grading, circle bundles over tori, and the targets N(m) of SignSelectingDegreeSets. Inflexible chiral aspherical targets exist (e.g. circle bundles over hyperbolic surfaces with nonzero Euler number: D(E_i, E_i) = {0,1} by Neofytidis–Wang–Wang, Lemma 3.4 of arXiv 2109.13790; or nilmanifolds whose automorphism group is unipotent, Dyer 1970), but for the 3-dimensional circle bundles all degree sets into them are finite (Seifert volume), and for the others we do not know a source with infinitely many negative degrees and no degree ≥ 2. So by Theorem U the question Z_{≤1} is exactly the question whether some inflexible chiral aspherical non-flat target admits finitely many sources whose degrees cover the negative integers without producing degrees ≥ 2. This remains **open**.

---

## 5. Relation to the literature

* Neofytidis–Wang–Wang (arXiv 2109.13790) pose the realisation problem; Costoya–Muñoz–Viruel (2301.13719) realise all finite sets and prove the connected-sum lemma; Costoya–Muñoz–Valverde-Morales–Viruel (2607.27993) realise additive submonoids and closure under sums and products, and state that progressions through 0 with finitely many positive terms (such as Z_{≤1}) are open. The survey of Neofytidis (2607.26926) lists the known examples.
* We found no union lemma in these sources or in a web search (2026-12-07); the earlier folders of this repository list it as open. The direct-product surgery used here is elementary; we make no stronger priority claim.
* Half-cofinite sets {0} ∪ T ∪ Z_{<0} with T infinite and co-infinite: none appears in the checked sources, and the classes realised there (finite sets, 𝒞′, unions of residue classes for spherical space forms, symmetric and one-signed computably enumerable sets, sign-selected sets) all exclude H by Proposition 5 (residue-class unions contain full residue classes, hence positive progressions).

## 6. What it rests on; weakest steps

* Standard surgery (n ≥ 4) and bordism invariance of z_M; asphericity of N.
* CMVV (2607.27993) Prop 3.1 and Thm 3.4, used as stated: the description of D(X,X) through matrices G with GF = F^dG (their [9, Prop 27, Lemma 28]) and the exclusion of d ≠ 1. This is the main imported input.
* Jordan's lemma, Frobenius/Chebotarev density and Dedekind's factorisation theorem (Lemma 8), used only for Proposition 5(b)–(d); Theorem 4 itself does not need them.
* Weakest step: Step 2 of Theorem U (identifying z_M) is written briefly; an alternative is to compute D(M,N) directly from the homotopy-theoretic description of maps out of M via its handle decomposition, which we did not write.
