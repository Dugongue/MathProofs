# The unit dilation law: proofs

Conventions. All structures are groups with constants. A subset of G^n is *pe-definable* if it is defined by a formula ∃ȳ ⋀ w_i(x̄, ȳ, c̄) = 1 with constants c̄ ∈ G. A structure A is *pe-interpretable* (e-interpretable) in G if its domain is a pe-definable set of tuples modulo a pe-definable equivalence relation, and its basic relations and their complements' graphs needed for H10 (equality, graphs of +, ·) are pe-definable. If (R, +, ·) is pe-interpretable in G with constants, then H10(R) with coefficients in a finitely generated subring Karp-reduces to DP(G) (systems of equations with constants), by the standard translation; see Bunina–Myasnikov–Plotkin, arXiv 2304.06259, §1, or Garreta–Miasnikov–Ovchinnikov, arXiv 1805.02573. All interpretations below use the identity equivalence relation, no disjunction and no inequation.

DP(G) always means systems of equations with constants from a fixed finitely generated subgroup containing the constants named in the proof.

---

## 1. The abstract dilation lemma

**Lemma 1.1 (dilation lemma).** Let G be a group, A ≤ G an abelian subgroup, Λ a commutative ring and ι: Λ → A an isomorphism of additive groups. Let D ⊆ G be a set such that

1. A and D are pe-definable in G;
2. each d ∈ D normalises A and there is χ(d) ∈ Λ with d ι(λ) d⁻¹ = ι(χ(d)λ) for all λ ∈ Λ;
3. (*fixed-pattern sums*) there are L ≥ 1 and signs ε_1, …, ε_L ∈ {±1} such that every λ ∈ Λ can be written λ = Σ_i ε_i χ(d_i) with d_1, …, d_L ∈ D.

Then (Λ, +, ·) is pe-interpretable in G with the constants used for A and D together with e := ι(1).

*Proof.* Domain: A (pe-definable by 1). Equality: equality in G. Addition: z = x + y iff ι⁻¹ of Z = XY; this is an equation. Constants 0, 1: the identity and e. Multiplication: we claim that for X = ι(x), Y = ι(y), Z = ι(z),

  z = xy ⟺ ∃ d_1, …, d_L ∈ D : X = ∏_i (d_i e d_i⁻¹)^{ε_i} and Z = ∏_i (d_i Y d_i⁻¹)^{ε_i}.

The right side is pe (D is pe-definable; conjunction of equations). If the right side holds, then by 2 and commutativity of A, X = ι(Σ ε_i χ(d_i)) and Z = ι(Σ ε_i χ(d_i) y) = ι(xy). Conversely, if z = xy, choose d_i by 3 with x = Σ ε_i χ(d_i); then both equations hold. ∎

**Remark 1.2.** Condition 3 is the only place where the size of the scale group χ(D) ≤ Λ^× matters. If χ(D) is finite, condition 3 fails as soon as Λ is infinite. If χ(D) is infinite but Λ is not a bounded sum of elements of ±χ(D) (for example Λ = ℤ[1/S], S finite, χ(D) ⊆ S-units; Jarden–Narkiewicz showed that finitely generated domains of characteristic 0 have infinite unit sum number, cited by name, not opened), the lemma gives only multiplication by elements of fixed-length S-unit sums. This is the "exponential" regime of Section 6.

---

## 2. Two arithmetic inputs

**Lemma 2.1 (norm trick).** Let k be a number field, C a linear algebraic group over k and χ: C → G_m a character defined over k whose restriction to C° is nontrivial. Then there is N ≥ 1 with (k^×)^N ⊆ χ(C(k)).

*Proof.* Characters of the connected group C° vanish on its unipotent radical and on the derived group of its reductive quotient; the quotient of C° by these is a torus onto which every maximal torus of C° surjects (a maximal torus of a connected reductive group contains the connected centre, which surjects onto the abelianisation). Maximal tori defined over k exist (Grothendieck). Let T ⊆ C° be one; then χ|_T ≠ 0. Let K/k be a finite Galois extension of degree n splitting T, so T_K ≅ G_m^r and χ|_T corresponds to a nonzero vector in ℤ^r whose entries have gcd m; hence χ(T(K)) = (K^×)^m. The norm N_{K/k}(t) = ∏_{σ ∈ Gal(K/k)} σ(t) maps T(K) to T(k) (T is commutative and the product is Galois-invariant), and since χ is defined over k, χ(N(t)) = N_{K/k}(χ(t)). For a ∈ k^×, pick t ∈ T(K) with χ(t) = a^m; then χ(N(t)) = N_{K/k}(a^m) = a^{mn}. So (k^×)^{mn} ⊆ χ(T(k)) ⊆ χ(C(k)). ∎

**Lemma 2.2 (Waring over a field with a fixed pattern and nonzero terms).** Let k be a field of characteristic 0 and N ≥ 1. There are L and signs ε_1, …, ε_L such that every y ∈ k is Σ_i ε_i a_i^N with all a_i ∈ k^×.

*Proof.* The (N−1)-st finite difference of x^N is linear: Δ_N(x) := Σ_{j=0}^{N−1} (−1)^{N−1−j} C(N−1, j) (x + j)^N = N!·x + c_N with c_N ∈ ℤ. Take the pattern consisting of: for each j, C(N−1, j) terms (x + j)^N with sign (−1)^{N−1−j}; |c_N| terms 1^N with sign −sgn(c_N); one term b^N with sign +. Given y, we need x, b ∈ k with y = N!x + b^N and x + j ≠ 0 for 0 ≤ j ≤ N − 1, b ≠ 0. Put x = (y − b^N)/N!. The forbidden values of b^N are the finitely many y + jN!; since k is infinite and b ↦ b^N is finite-to-one, some b ∈ k^× avoids them. ∎

For N = 1 one may take the pattern (+, +): y = (y − 1) + 1 if y ≠ 1, and 1 = 2 + (−1). For N = 2 one may take (+, +, −, −): y = ((y+1)/2)² + 1² − ((y−1)/2)² − 1² when y ≠ ±1, and ±1 = (5/4)² + 1 − (3/4)² − 1 up to swapping the roles of 5/4 and 3/4.

---

## 3. The rational dilation law

**Definition 3.1 (scalar dilation, SD).** Let k be a number field and G a linear algebraic group over k. G satisfies (SD) over k if there are a finite set F ⊆ G(k) and a commutative unipotent k-subgroup V ⊆ G, V ≠ 1, such that C := C_G(F) normalises V and acts on V by scalars, through a character χ: C → G_m with χ(C(k)) infinite.

(V is a vector group: in characteristic 0 a commutative unipotent group is k-isomorphic to its Lie algebra via log, and conjugation acts linearly. "Acts by scalars" means c·v = χ(c)v in this linear structure.)

**Theorem 3.2 (rational dilation law).** If G satisfies (SD) over k, then (k, +, ·) is pe-interpretable in G(k) with finitely many constants. Consequently H10(k) Karp-reduces to DP(G(k)). For k = ℚ, and for k totally real, DP(G(k)) is undecidable.

*Proof.* C_{G(k)}(F) = C(k) is defined by the equations xf = fx, f ∈ F, so it is pe-definable. χ is nontrivial on C° since χ(C(k)) is infinite and C/C° is finite. By Lemma 2.1, (k^×)^N ⊆ χ(C(k)) for some N. Fix v_0 ∈ V(k), v_0 ≠ 0, and let ι: k → V(k), λ ↦ λv_0 (in the linear structure; as a group element this is exp(λ log v_0)). By Lemma 2.2 with this N, fix a pattern ε_1, …, ε_L. Put A := ι(k), the line through v_0. A is pe-definable: A = {∏_i (d_i v_0 d_i⁻¹)^{ε_i} : d_i ∈ C(k)}. Indeed each factor is ι(χ(d_i)), so the product lies in A, and every λ = Σ ε_i a_i^N is reached by choosing d_i with χ(d_i) = a_i^N. Now Lemma 1.1 applies with D = C(k), Λ = k, scale map χ, and the same pattern. Undecidability: H10(ℚ) is undecidable (Bhargava–Burungale, arXiv 2611.16130: ℤ is Diophantine in ℚ), and H10(k) for totally real k (arXiv 2612.08971). ∎

**Lemma 3.3 (finite generation of centralisers).** If L is a connected linear algebraic group over a number field k, there is a finite F ⊆ L(k) generating a Zariski-dense subgroup of L. Then C_G(F) = C_G(L) for every G ⊇ L.

*Proof.* L(k) is Zariski-dense in L (k is perfect and infinite; L is unirational). Build F step by step; let H be the closure of the group generated so far. If H° is not normal in L, pick g ∈ L(k) outside the proper closed subgroup N_L(H°). The closure H' of ⟨H, g⟩ has larger dimension: if dim H' = dim H then H'° = H°, which is normal in H' ∋ g, so g would normalise H°. If H° ≠ L is normal, pass to Q = L/H°, connected of positive dimension. Torsion elements of GL_n(k) have bounded order M (their eigenvalues are roots of unity of bounded degree), so the torsion of Q(k) lies in the proper closed set {q : q^M = 1}; pick g ∈ L(k) whose image has infinite order, so the closure of ⟨H, g⟩ again has larger dimension. After at most dim L steps H ⊇ L° = L. Centralisers of a set and of its Zariski closure coincide. ∎

### 3.4 Verifying (SD)

**Proposition 3.4.** (SD) holds over k in each of the following cases.

(a) *Solvable groups.* G = U ⋊ T connected, T a k-split torus, U unipotent, and some nonzero T-weight occurs in Z(U). In particular every Borel subgroup of a split reductive group of positive semisimple rank, Aff = G_a ⋊ G_m, and B_n ⊆ GL_n (n ≥ 2).

(b) *Quasi-split groups.* G absolutely almost simple, quasi-split over k, with rank_k G ≥ 1. In particular every split simple group (SL_n, Sp_{2n}, split SO, split exceptional groups), and quasi-split unitary groups.

(c) *Inner forms of type A.* G = SL_n(D) or GL_n(D), n ≥ 2, D a central division algebra over k.

(d) *Orthogonal groups.* G = SO(q), q = xy ⊥ q_0 isotropic, dim q_0 = m ∈ {1} ∪ [3, ∞).

(e) *Products and restriction of scalars.* If G satisfies (SD) over a finite extension E/k, then R_{E/k}G satisfies the conclusion of Theorem 3.2 with E in place of k (since (R_{E/k}G)(k) = G(E)). If G_1 satisfies (SD), so does G_1 × G_2 (take F ∪ (dense finite subset of G_2(k)) when G_2 is connected, or F × {1} ∪ {1} × F_2 in general; V ⊆ G_1).

*Proof.* (a) By Lemma 3.3 choose F ⊆ T(k) generating a dense subgroup of T (T(k) is dense as T is split). Then C = C_G(T) = C_U(T) ⋊ T. Let χ ≠ 0 be a weight occurring in Lie Z(U) and V the corresponding weight subgroup (defined over k as T is split). C_U(T) ⊆ U centralises V ⊆ Z(U); T acts on V by χ. χ(T(k)) ⊇ (k^×)^m for m the divisibility of χ, infinite. For a Borel subgroup of a split reductive group, Z(U) contains the root group of the highest root of each simple factor. For Aff and B_n: Z(U) = U_{1n}, weight e_1 − e_n.

(b) Let S be a maximal k-split torus, T = C_G(S) (a maximal torus, as G is quasi-split), B ⊇ T a k-Borel subgroup. Galois permutes Φ(G, T) preserving Φ⁺(B), hence permutes the simple roots and fixes the highest root θ (unique). So U_θ is Galois-stable, hence defined over k, and isomorphic to G_a; T acts on it by the k-rational character θ. Every simple root restricts nontrivially to S (quasi-split: the anisotropic kernel is empty), and θ is a positive combination of all simple roots, so θ|_S ≠ 0 and θ(T(k)) ⊇ θ(S(k)) is infinite. With F ⊆ S(k) generating a dense subgroup of S (Lemma 3.3), C_G(F) = C_G(S) = T.

(c) Take the parabolic of block type (1, n−1): U = {(1 x; 0 1) : x ∈ D^{1×(n−1)}}, commutative. Its Levi L = {diag(a, B) : Nrd(a)·Nrd(B) = 1} for SL_n(D) (all (a, B) for GL_n(D)) is connected reductive (the kernel of the primitive character Nrd·Nrd). By Lemma 3.3 take F dense in L. Then C_G(F) = C_G(L) ⊆ C_G(T_L) = T_L for a maximal torus T_L of L, which is maximal in G, so C_G(F) = Z(L) = {diag(a, b·1) : a, b ∈ k^× (the centre of D is k), a^d b^{d(n−1)} = 1} (d the degree of D; no condition for GL_n(D)). It acts on U by x ↦ a x b⁻¹ = (a/b)x, a scalar; taking b = λ, a = λ^{−(n−1)} gives a/b = λ^{−n}, so the image is infinite.

(d) Let e, f be the hyperbolic pair and W_0 the space of q_0. The stabiliser of ⟨e⟩ has commutative unipotent radical U ≅ W_0 (Eichler transformations E_w) and Levi L = GL_1 × SO(q_0), with (λ, g)E_w(λ, g)⁻¹ = E_{λ g w} (up to replacing λ by λ⁻¹, depending on conventions). Take F dense in L (L is connected). Then C_G(F) = C_G(L) centralises the GL_1 factor (a cocharacter whose positive weight space is Lie U), so it normalises U, and it commutes with SO(q_0) on W_0. For m = 1, W_0 is a line and every action on it is scalar; for m ≥ 3 SO(q_0) is absolutely irreducible on W_0, so the action is by scalars (Schur). The GL_1 factor gives the infinite image. (For m = 2 with q_0 anisotropic, SO(q_0) is a non-split torus and the action is not scalar; this group is quasi-split of type ²D_2 and is handled by (e) and (b) over the discriminant field.)

(e) Immediate. ∎

**Corollary 3.5 (rank-one rational groups).** DP is undecidable for Aff(ℚ) = ℚ ⋊ ℚ^×, B_2(ℚ), SL_2(ℚ), GL_2(ℚ), PGL_2(ℚ), SO(q)(ℚ) for every isotropic ternary rational form q, SL_2(D)(ℚ) for every quaternion division algebra D over ℚ, and SL_2(K), GL_2(K) for every totally real number field K. Explicit interpretations with two constants:

- Aff(ℚ): constants t = (2, 0), u = (1, 1). T = C(t) = {(a, 0)}, U = C(u) = {(1, b)}, (a, 0)(1, x)(a, 0)⁻¹ = (1, ax), pattern N = 1, (+, +).
- SL_2(ℚ): constants d = diag(2, 1/2), u = u(1). T = C(d) is the diagonal torus, C(u) = {±u(x)}, U = {W² : W ∈ C(u)}, diag(a, a⁻¹)u(x)diag(a, a⁻¹)⁻¹ = u(a²x), pattern N = 2, (+, +, −, −).

(The SL_2/B_2/GL_2/Aff(ℚ) cases with this explicit interpretation are recorded independently in the ℤ/ℚ flip catalogue of this collection; the general law is the point here.)

---

## 4. The integral obstruction

**Proposition 4.1 (scales over subrings of ℚ).** Let R ⊆ ℚ be a subring, G ⊆ GL_n a linear algebraic group over ℚ, G(R) = G(ℚ) ∩ GL_n(R), V ⊆ G a commutative unipotent ℚ-subgroup, and g ∈ G(R) an element normalising V and acting on it by a scalar c ∈ ℚ^×. Then c ∈ R^×. In particular, over R = ℤ, c = ±1, and over R = ℤ[1/S], c is an S-unit.

*Proof.* Since V is commutative and unipotent, log: V(ℚ) → Lie V(ℚ) ⊆ M_n(ℚ) is a group isomorphism (a polynomial of degree < n). Let M := log(V(ℚ) ∩ GL_n(R)), an additive subgroup. For X ∈ Lie V(ℚ), exp(sX) ∈ GL_n(ℤ) for every integer s divisible by a suitable integer (exp is a polynomial since X is nilpotent), so M contains a nonzero element X_0. On the other hand, for v ∈ V(ℚ) ∩ GL_n(R), log v = Σ_{k<n} (−1)^{k+1}(v − 1)^k/k ∈ (1/n!)·M_n(R). Since g, g⁻¹ ∈ GL_n(R) normalise V, conjugation by g preserves V(ℚ) ∩ GL_n(R), and log(gvg⁻¹) = g(log v)g⁻¹ = c·log v; hence cM = M and c^j M = M for all j ∈ ℤ. Suppose c ∉ R^×. Then there is a prime q not inverted in R with v_q(c) ≠ 0; replacing c by c⁻¹ we may assume v_q(c) < 0. The entries of c^j X_0 then have q-adic valuations tending to −∞ as j → ∞, while every element of (1/n!)·M_n(R) has entries of q-adic valuation ≥ −v_q(n!), because elements of R are q-integral. Contradiction. ∎

**Corollary 4.2 (M1 is dead over ℤ).** For every G and every choice of F, V as in (SD), the scales χ(C_{G(ℤ)}(F)) on V are contained in {±1}. Hence the dilation lemma never applies to G(ℤ) with an infinite Λ. An element of G(ℤ) that normalises a commutative unipotent V either acts on V by ±1 or acts non-scalarly; in the second case its eigenvalues on Lie V are algebraic units (it preserves the lattice-like group M of the proof), and they are not all equal. By Dirichlet's unit theorem for tori (cited by name), infinite-order integral points of a ℚ-torus T exist only when rank_ℝ T > rank_ℚ T, i.e. they come from ℚ-anisotropic, ℝ-isotropic directions. *Over ℤ the only infinite scale groups are non-scalar; over ℚ split tori give scalar ones.*

---

## 5. The flip theorem

**Theorem 5.1 (flip theorem).** Let G be a linear algebraic group over ℚ, with integral points G(ℤ) = G(ℚ) ∩ GL_n(ℤ) for a faithful representation. Suppose

(i) G(ℤ) is hyperbolic, or virtually free, or virtually abelian, or a direct product of finitely many such groups; and
(ii) G satisfies (SD) over ℚ.

Then DP(G(ℤ)) is decidable and DP(G(ℚ)) is undecidable.

*Proof.* (ii) and Theorem 3.2 give undecidability over ℚ. For (i): DP is decidable in hyperbolic groups (possibly with torsion) and in virtually free groups (Dahmani–Guirardel, arXiv 0901.1830, Theorem 1 and Theorem 3; virtually free groups are hyperbolic). Finitely generated virtually abelian groups have decidable first-order theory (Ershov–Romanovskii–Noskov, as recalled in arXiv 1903.10068 §1), hence decidable DP. A system over a direct product splits into independent systems over the factors. ∎

**Corollary 5.2 (flip list).** Theorem 5.1 applies to:

| G | G(ℤ) | reason over ℤ | (SD) over ℚ |
|---|---|---|---|
| Aff = G_a ⋊ G_m | ℤ ⋊ {±1} = D_∞ | virtually ℤ | 3.4(a), scales ℚ^× |
| B_2 ⊆ SL_2 | {±u(b)} ≅ ℤ × ℤ/2 | abelian | 3.4(a), scales (ℚ^×)² |
| B_2 ⊆ GL_2 | {(±1 b; 0 ±1)} | virtually ℤ | 3.4(a), scales ℚ^× |
| SL_2, GL_2, PGL_2 | virtually free | Dahmani–Guirardel | 3.4(b) |
| SO(q), q isotropic ternary | noncocompact arithmetic Fuchsian group, virtually free | Dahmani–Guirardel | 3.4(d), m = 1 |
| SL_2 × T, T any ℚ-torus with T(ℤ) finite | SL_2(ℤ) × finite | product | 3.4(e) |

In each case the obstruction over ℤ is Corollary 4.2: the scales are ±1.

**Corollary 5.3 (no flip above rank one).** For a Chevalley group G(Φ, ·) with Φ indecomposable of rank > 1, DP(G(ℤ)) and DP(G(ℚ)) are both undecidable (Bunina–Myasnikov–Plotkin, arXiv 2304.06259, Theorems 4, 6, 7: R is e-interpretable in G(Φ, R) for every commutative ring R; with MRDP and Bhargava–Burungale). Likewise GL_n, SL_n, T_n, UT_n, n ≥ 3 (Myasnikov–Sohrabi, Theorem 7.1 for ℤ). The mechanism there is the commutator of two root groups ([x_α(s), x_β(t)] = x_{α+β}(±st)), which does not need units. The Heisenberg group is the unipotent instance: DP(H_3(ℤ)) and DP(H_3(ℚ)) are both undecidable, because [(a,0,·), (0,b,·)] = (0,0,ab) interprets the ring with constants (1,0,0), (0,1,0) and the centralisers C(X) = {(a,0,c)}, C(Y) = {(0,b,c)}. **Flips live exactly where the only multiplicative device is a torus: semisimple rank one, and solvable groups with a weight.**

---

## 6. Intermediate rings

### 6.1 Unit-Waring rings

Call a commutative ring R *N-unit-Waring* if there is a fixed sign pattern ε_1, …, ε_L with every r ∈ R equal to Σ ε_i u_i^N, u_i ∈ R^×.

**Proposition 6.1.** Let R be a domain.
(a) If R is 1-unit-Waring and |R^×| ≥ 3, then R is pe-interpretable in Aff(R) = R ⋊ R^× and in B_2(R) ⊆ GL_2(R) and in GL_2(R).
(b) If 2 ∈ R^×, R contains a unit c with c² ≠ 1, and R is 2-unit-Waring, then R is pe-interpretable in SL_2(R).

*Proof.* (a) In Aff(R), with c ∈ R^× ∖ {1}: C((c, 0)) = {(a, 0)} because (a, b) commutes with (c, 0) iff (c − 1)b = 0; C((1, 1)) = {(1, b)}; conjugation by (a, 0) multiplies by a. Apply Lemma 1.1. GL_2 and B_2: the diagonal torus T = C(diag(c, 1)) acts on U by a/b, so its scales are all of R^×. Here C(u(1)) = R^×·U also contains scalar matrices, so define U instead as the set of fixed-pattern products ∏(d_i u(1) d_i⁻¹)^{ε_i}, d_i ∈ T, which is all of U by the 1-unit-Waring property (as in the proof of Theorem 3.2). (b) C(diag(c, c⁻¹)) is the diagonal torus since c − c⁻¹ ≠ 0; C(u(1)) = {±u(x)}; U = {W² : W ∈ C(u(1))} since 2 is invertible; scales are squares of units. Apply Lemma 1.1. ∎

**Lemma 6.2.** For p ≥ 5, ℤ_(p) is 1-unit-Waring with pattern (+, +) and 2-unit-Waring with pattern (+, +, −, −).

*Proof.* N = 1: if x ≢ 1 (mod p), x = 1 + (x − 1); otherwise x = −1 + (x + 1), and x + 1 ≡ 2 is a unit. N = 2: for (b, d) ∈ {(1, 1), (2, 1), (1, 2)}, w = b² − d² ∈ {0, 3, −3}, three distinct residues mod p (p ≥ 5). At most two w satisfy x − w ≡ ±1, so choose w with x − w ≢ ±1; then a = (x − w + 1)/2, c = (x − w − 1)/2 are units and x = a² + b² − c² − d². ∎

**Corollary 6.3 (the first localisation already flips).** For p ≥ 5, DP(Aff(ℤ_(p))), DP(GL_2(ℤ_(p))) and DP(SL_2(ℤ_(p))) are undecidable, while DP(Aff(ℤ)), DP(GL_2(ℤ)), DP(SL_2(ℤ)) are decidable.

*Proof.* Proposition 6.1, Lemma 6.2, and the undecidability of H10(ℤ_(p)) for p ≥ 5 (ℤ is Diophantine over ℤ_(p): RankTwoCompletionAndTheUnitsOfTheRing, Lemma 3.1, which uses MRDP and a Hensel-lemma nonvanishing trick). ℤ side: Theorem 5.1. ∎

ℤ_(p) has unique factorisation and only one prime, yet behaves like ℚ: what matters is that its unit group is large enough that every element is a short signed sum of units, not that it is a field.

### 6.2 The LDU read-out

**Proposition 6.4.** For every commutative ring R, the relation {(x, y, e) : 1 + xy = e ∈ R^×} is pe-definable in SL_2(R) on the encodings u(x), ū(y), diag(e, e⁻¹), provided the unipotent subgroups U = {u(x)}, Ū = {ū(y)} and the diagonal torus T are pe-definable (for example under the hypotheses of Proposition 6.1(b), and for R = ℤ[1/S] with 2 ∈ R^× by the same centraliser formulas with c = 2).

*Proof.* u(x)ū(y) = (1+xy x; y 1). It equals ū(s)·diag(e, e⁻¹)·u(r) = (e er; se ser + e⁻¹) iff e = 1 + xy, r = x/e, s = y/e; so ∃ s, r, t: u(x)ū(y) = ū(s) t u(r), t ∈ T, holds iff 1 + xy is a unit, and then t = diag(1+xy, (1+xy)⁻¹). ∎

Over ℤ[1/S] this reads off the S-unit relation 1 + xy ∈ ±S^ℤ together with the unit. We record it as the natural extra device available in SL_2 beyond dilation; whether it suffices to interpret multiplication over ℤ[1/p] or over a real quadratic O_K is open (Section 7).

### 6.3 Finitely many inverted primes

**Proposition 6.5 (S-unit equations embed).** Let S be a finite set of primes and R = ℤ[1/S]. The problem "given c_1, …, c_n, c ∈ ℤ, does Σ c_i x_i = c have a solution with every x_i ∈ R^× = ±S^ℤ?" Karp-reduces to DP(Aff(R)).

*Proof.* Constants u = (1, 1) and t = (p, 0) for some p ∈ S. U = C(u), T = C(t) = R^× (acting on U by multiplication). The system ∃ d_1, …, d_n ∈ T : ∏_i (d_i u d_i⁻¹)^{c_i} = u^c expresses Σ c_i x_i = c with x_i = d_i ∈ R^×. ∎

For |S| = 1 this fragment is decidable (linear equations in ±p^{a_i}, a_i ∈ ℤ, are Presburger-with-powers-of-p sentences, decidable by Büchi automata in base p; cited as standard). For |S| ≥ 2 and n ≥ 3 the finiteness of nondegenerate solutions comes from the Subspace Theorem, which is ineffective; to our knowledge no algorithm deciding solvability of such equations is known. So a decision procedure for DP(Aff(ℤ[1/S])), |S| ≥ 2, would be a new effective result on S-unit equations.

For |S| = 1, the group BS(1, p) has index 2 in Aff(ℤ[1/p]). Its DP is **open**: Kharlampovich–López–Myasnikov, arXiv 1903.10068 v3, abstract: the earlier claimed algorithm for systems with constants "has a gap"; arXiv 2502.09442 §1 repeats that it "is still open". Decidable fragments: quadratic equations (NP-complete for |p| ≠ 1, Mandel–Ushakov arXiv 2302.06974) and coefficient-free systems (1903.10068).

---

## 7. The trichotomy and the open cells

Let Λ ≤ R^× be the scale group (the image χ(D) of a pe-definable dilator set acting by scalars on a pe-definable additive coordinate). The dilation mechanism has three regimes:

| regime | example rings | Λ | effect |
|---|---|---|---|
| inert | ℤ, imaginary quadratic O_K, any R with R^× finite | finite | nothing (Corollary 4.2) |
| exponential | ℤ[1/S], S finite nonempty; O_K with infinite units (non-scalar action) | infinite, R not a bounded Λ-sum | S-unit equations (Prop 6.5); status open |
| full | fields, ℤ_(p), unit-Waring rings, ℤ[1/S] for cofinite S | R = bounded signed Λ-sums | (R, +, ·) interpreted (Lemma 1.1) |

Open cells:
1. Aff(ℤ[1/p]) ≈ BS(1, p): open (KLM gap).
2. Aff(ℤ[1/S]), |S| ≥ 2: open, at least as hard as deciding S-unit equations.
3. Aff(O_K), K real quadratic: O_K ⋊ ⟨ε²⟩ ≅ ℤ² ⋊_A ℤ with A hyperbolic in SL_2(ℤ), the fundamental group of a Sol torus bundle, of index ≤ 4. DP of Sol-geometry groups is open (Gray–Levine, arXiv 2512.07690, §6.1). The unit ε acts on O_K non-scalarly over ℚ (Corollary 4.2), so Lemma 1.1 does not apply.
4. SL_2(ℤ[1/p]), SL_2(O_K) real quadratic: open; not covered by Bunina–Myasnikov–Plotkin (rank-one root system); Proposition 6.4 gives the extra LDU read-out. In contrast SL_2(K) for K real quadratic is undecidable (Corollary 3.5).
5. Anisotropic groups (rank_ℚ = 0), e.g. SO_3(ℚ) (definite) or SL_1(D)(ℚ) for a quaternion division algebra D: G(ℚ) has no nontrivial unipotent elements, so (SD) fails and no dilation exists; G(ℤ) is finite or cocompact Fuchsian (decidable). Is DP(G(ℚ)) decidable? This is the test of whether M1 is the only way a torus creates undecidability over ℚ.
6. General connected reductive G of ℚ-rank ≥ 1 outside 3.4(b)–(d): we conjecture (SD) (equivalently, that the centre of a minimal Levi acts on the highest relative root space through ℚ-scalars after passing to a suitable finite F), and in any case that DP(G(ℚ)) is undecidable.
