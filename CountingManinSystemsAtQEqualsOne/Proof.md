# Proofs

Conventions. A *pointed monoid* is a commutative monoid A with an absorbing element 0. Following Deitmar and Connes–Consani, an affine F₁-scheme of finite type is X = Spec A for a finitely generated pointed monoid. Its points with values in a pointed monoid M are X(M) = Hom(A, M), the pointed monoid homomorphisms, and its base change to Z is X_Z = Spec Z[A]/(0_A), so that X_Z(R) = Hom(A, (R, ·)) for every commutative ring R. F₁ = {0, 1}. F_{1^n} = {0} ∪ μ_n (Kapranov–Smirnov). A *face* of A is a submonoid F ∌ 0 whose complement is a prime ideal: xy ∈ F ⟺ x ∈ F and y ∈ F. Write F^gp ≅ Z^{r_F} ⊕ T_F, with T_F ≅ ⊕ Z/d_i finite, for the group completion of F.

A *B-system* for a bilinear map B : Z^m × Z^n → Z^p is a finite system Σ_{i,j} a_{ij}^{(q)} B(u_i, v_j) = c_q with integer a's and c_q ∈ Z^p, in unknown vectors u_i ∈ Z^m and v_j ∈ Z^n. A *k-term* system has at most k nonzero a^{(q)}_{ij} in each equation.

---

## 1. Box dictionary

(a) Let S be a system of binomial equations x^α = x^β and x^α = 0, and let A_S be the pointed monoid they present. A homomorphism A_S → M is the same as an assignment of the generators in M satisfying the relations. For M = F₁ = {0,1} ⊆ (Z, ·) this means a {0,1}-solution. With signs, x^α = −x^β, regard S as presenting an F_{1²}-algebra, that is, a pointed monoid containing the constant −1 of F_{1²}. Its F_{1²}-points, the F_{1²}-algebra maps to F_{1²} = {0, ±1} ⊆ (Z, ·), are the {−1,0,1}-solutions, because {−1, 0, 1} is a multiplicatively closed subset of Z on which the multiplication is that of F_{1²}.

(b) In Lorscheid's F₁ = ({0,1}, trivial pre-addition), a relation Σ a_k ≡ Σ b_l between finite sums holds iff the multisets of nonzero summands coincide. If every summand is 0 or 1, this means that the numbers of 1's on the two sides agree, which is the integer equation. An integer system written with nonnegative coefficients on both sides, P(x) = Q(x), becomes a blueprint relation by expanding each coefficient c as a c-fold sum. Its F₁-points are the x ∈ {0,1}^N with P(x) = Q(x) in Z. □

## 2. Face formula

**Proposition 2.** #X_Z(F_q) = Σ_F #Hom(F^gp, F_q^×) = Σ_F (q−1)^{r_F} Π_i gcd(d_i, q−1).

*Proof.* Given f : A → (F_q, ·), the set F = f⁻¹(F_q^×) is a face, because F_q^× ∪ {0} has the property that ab is a unit iff a and b are units. The restriction f|_F : F → F_q^× factors uniquely through F^gp. Conversely, take a face F and a homomorphism g : F^gp → F_q^×, and set f = g on F and f = 0 off F. Then f is multiplicative: if x ∉ F or y ∉ F, then xy ∉ F by the face property, so f(xy) = 0 = f(x)f(y). These two constructions are inverse to each other. Finally, Hom(Z^r ⊕ ⊕Z/d_i, Z/(q−1)) has (q−1)^r Π gcd(d_i, q−1) elements. □

A is finitely generated, so it has finitely many faces: a face is determined by the generators it contains. Let e_A be the lcm of all d_i over all faces. On q ≡ 1 mod e_A, #X(F_q) = P_A(q) := Σ_F (q−1)^{r_F} |T_F|, and P_A(1) = Σ_{r_F = 0} |T_F|. If all T_F are trivial, then X_Z is polynomial-count, with P_A(q) = Σ_F (q−1)^{r_F}.

The same computation with μ_n in place of F_q^× gives #X(F_{1^n}) = Σ_F n^{r_F} Π gcd(d_i, n). This equals P_A(n+1) when e_A | n. For n = 1 it is the number of faces, which is Deitmar's naive count #Hom(A, F₁), and it equals P_A(2) = #X(F_2) when X is torsion-free. So the Tits value q = 1 corresponds to "F_{1^0}", and Deitmar's F₁-points correspond to q = 2. This is the Connes–Consani normalisation q = n + 1, here proved elementarily for monoid schemes.

## 3. Stanley–Reisner separation

Let A_G = ⟨x_v (v ∈ V) | x_a x_b = 0 (ab ∈ E)⟩. The nonzero elements are the monomials with independent support. The faces are F_S = {monomials supported in S} for S independent, and F_S^gp = Z^S. By Proposition 2, #X_G(F_q) = Σ_{S indep} (q − 1)^{|S|} = I(G; q − 1). Directly: x ∈ F_q^V has independent support, and each support S contributes (q−1)^{|S|} points.

- P(1) = I(G; 0) = 1.
- Deitmar's count is I(G; 1) = #IS(G), which is #P-complete (Provan–Ball 1983).
- The integer box count on [−N, N]^V is Σ_S (2N)^{|S|} = I(G; 2N).

**Lemma 3 (fixed λ).** For every fixed integer λ ≥ 1, G ↦ I(G; λ) is #P-hard.

*Proof.* Let G^{(t)} replace each vertex by t pairwise non-adjacent copies, each adjacent to all copies of the original neighbours. An independent set of G^{(t)} is an independent set S of G together with a nonempty set of copies for each v ∈ S. Hence I(G^{(t)}; λ) = I(G; (1+λ)^t − 1). The n + 1 values μ_t = (1+λ)^t − 1, t = 1, …, n+1, are distinct and have O(n log(1+λ)) bits. So n + 1 oracle calls and Lagrange interpolation recover the degree-≤ n polynomial I(G; ·), and with it #IS(G) = I(G; 1). □

With λ = q − 1 this gives the fixed-q counts, and with λ = 2N the box counts.

## 4. Idempotent relations; integral monoid schemes

Let A'_G add x_v² = x_v. The faces are the same F_S, but now each generator is idempotent, so it becomes 1 in F_S^gp, and F_S^gp = 0. Hence #X'_G(F_q) = #{independent sets} for every q. Directly: x_v ∈ {0,1}, with independent support. So P(1) = #IS(G), which is #P-complete. Every relation has at most two monomials.

**Integral case.** Let A = S ∪ {0} with S a finitely generated submonoid of Z^d (cancellative and torsion-free). Every F^gp ⊆ Z^d is torsion-free, so r_F = 0 forces F = {1}. And {1} is a face iff S is sharp. So P(1) = [S sharp]. S fails to be sharp iff some nonzero Σ c_i a_i = 0 with c ∈ Q_{≥0}^k exists, which is a linear program, so P(1) is computable in polynomial time.

For the projective toric variety X_𝒜 of a point configuration 𝒜 ⊂ Z^d, the torus orbits correspond to the faces of conv(𝒜), and each orbit is a split torus of dimension equal to the face dimension (torsion-free by the same subgroup argument). Hence P(1) = #vertices of conv(𝒜). Testing whether a point of 𝒜 is a vertex is a linear program. □

So among monoid schemes, the q = 1 count is easy on the cancellative side and #P-complete on the idempotent side. Cancellation is again the deciding feature, as in the length-3 law for decidability (LengthThreeClosingRelationLaw). Here, though, the hardness at q = 1 is carried by *non-cancellative* length-2 relations, and F₁ = {0,1} is itself the idempotent monoid.

## 5. Manin systems have Tits count 0

Every B-system is bihomogeneous of bidegree (1,1) in (u, v), so (u, v) ↦ (tu, t⁻¹v) preserves it for t ∈ R^×. Suppose c_q ≠ 0 for some q. If tu = u and t⁻¹v = v with t ≠ 1, then u = 0, so every left side vanishes, which is a contradiction. Hence R^× acts freely on V(R) for every domain R.

- R = F_q: #V(F_q) ≡ 0 mod (q − 1).
- R = Z: the count of integer solutions in any symmetric box is even.
- R = C: C^× acts freely, so χ_c(V(C)) = χ_c(V(C)^{C^×}) = χ_c(∅) = 0.

If V is polynomial-count with polynomial P ∈ Q[q] (in fact P ∈ Z[q], by Katz), choose D with DP ∈ Z[q]. Then DP(q) − DP(1) is divisible by q − 1, and (q − 1) | D·#V(F_q). Hence (q − 1) | DP(1) for infinitely many q, so P(1) = 0. □

## 6. The reduced count: B = uv

Given a 3-CNF φ on variables X, take unknowns u_0, v_0, u_x, u_{x̄}, v_x, v_{x̄} (x ∈ X), and u_C for each clause C. For a literal ℓ write ℓ̄ for the opposite literal, so that the unknown u_{ℓ̄} is u_{x̄} if ℓ = x and u_x if ℓ = x̄. Equations, all of the form Σ a_ij u_i v_j = c:

- (E0) u_0 v_0 = 1;
- (E1) u_x v_0 − u_0 v_x = 0 and u_{x̄} v_0 − u_0 v_{x̄} = 0;
- (E2) u_x v_0 + u_{x̄} v_0 − u_0 v_0 = 0;
- (E3) u_x v_x − u_x v_0 = 0;
- (E4) for C = ℓ1 ∨ ℓ2 ∨ ℓ3: u_C v_0 − u_{ℓ̄1} v_{ℓ̄2} = 0 and u_C v_{ℓ̄3} = 0.

Over a domain R, (E0) makes u_0 a unit. Acting by t = u_0⁻¹ (Section 5) normalises to u_0 = v_0 = 1, and the normalised representative is unique. Then:
- (E1) says that the v-copies equal the u-values;
- (E2) says x̄ = 1 − x;
- (E3) says x² = x, so x ∈ {0,1} in a domain;
- (E4) says u_C = ℓ̄1 ℓ̄2 and ℓ̄1 ℓ̄2 ℓ̄3 = 0, that is, C is satisfied.

So the normalised solutions correspond bijectively to the satisfying assignments, with all auxiliaries determined, and V(R) ≅ R^× × SAT(φ). This gives #V(F_q) = (q−1)#SAT, #V(Z) = 2#SAT, and the reduced count #SAT at every q. In {0,1}, (E0) forces u_0 = v_0 = 1, so the {0,1}-count, which is the blueprint F₁-count by §1(b), is #SAT. The map φ ↦ V_φ is polynomial time. □

## 7. Shadow dichotomy

Let D be either the box D^box_m = {0,1}^m or the vector shadow D^vec_m = {0, e_1, …, e_m}. The latter is the F₁-vector space of dimension m in the Kapranov–Smirnov sense, a pointed set with direct sum the wedge. A k-term equation Σ a_t B(u_{i_t}, v_{j_t}) = c, restricted to unknowns in D, defines a relation of arity ≤ 2k on the finite set D_m ⊔ D_n. There are finitely many such relations, so the set Γ_{B,k} of relations realised by equations is a finite constraint language. Translating a shadow system into CSP(Γ_{B,k}) is polynomial time: each relation is found by evaluating the equation on the constant-size set D^{2k}. The translation is the identity on solution sets. The dichotomies then apply verbatim: Bulatov (FOCS 2017) and Zhuk (J. ACM 2020) for decision, and Bulatov (J. ACM 2013) and Dyer–Richerby (SIAM J. Comput. 2013) for counting, where the criterion is decidable by Dyer–Richerby. For decision, the side is decidable by searching for a Siggers polymorphism of the finite template. □

## 8. Shadow examples

**B = uv, k = 1** (D = {0,1} in both shadows). a·uv = c gives NAND (c = 0), {(1,1)} (c = a), the empty relation, or the full relation (a = 0, c = 0). These are all Horn, so decision is in P. NAND alone counts independent sets, so counting is #P-complete (Creignou–Hermann: FP iff affine).

**B = uv, k = 2.** The relation R = {uv + u'v' = 1} = {1100, 1101, 1110, 0011, 0111, 1011}, written in coordinates (u, v, u', v'), is in none of Schaefer's six classes:
- not 0-valid (0000 ∉ R);
- not 1-valid (1111 ∉ R);
- not Horn (1110 ∧ 0111 = 0110 ∉ R);
- not dual-Horn (1100 ∨ 0011 = 1111 ∉ R);
- not bijunctive (maj(1110, 0111, 1011) = 1111 ∉ R);
- not affine (1100 ⊕ 1101 ⊕ 0011 = 0010 ∉ R).

So k = 2 is NP-complete.

**Coordinatewise product on Z^n, k = 1.**
- Vector shadow: B(e_i, e_j) = δ_ij e_i. An equation either pins both unknowns to the same e_i, or says "not both equal and nonzero". Setting every unpinned unknown to 0 satisfies all constraints of the second kind, so decision reduces to a consistency check of the pins, which is in P.
- Box shadow: the equation decouples coordinatewise into Boolean uv = 1 or uv = 0 constraints, which are Horn, so decision is in P.

**Dot product B_n, k = 1, n ≥ 3.**
- Vector shadow: u·v = 1 iff u = v ≠ 0. Given a graph H, use unknowns U_w, V_w with U_w·V_w = 1, and U_w·V_{w'} = 0 for each edge ww'. Solutions are exactly the n-colourings, bijectively. This is NP-complete, and parsimoniously #P-complete.
- Box shadow: pin an all-ones pair by u*·v* = n. Then U·v* = 1 and u*·V = 1 force singletons, and the same colouring gadget applies.

For n ≤ 2 the vector shadow is in P. Unknowns tied by "= 1" chains are forced to be nonzero and equal, and the "= 0" constraints between forced unknowns form a 2-colouring problem. Every other unknown can be set to 0.

## 9. Observation on τ(B)

τ(B) is the least number of pairing terms per equation that makes integer B-systems undecidable (MonoidSchemeShadowOfManinsTheorem). Known values: τ(uv) = 2, τ(coordinatewise product) = 2 (monomial B), and τ(B_n) = 1 for n ≥ 5. By §8, the k = 1 shadow is NP-hard exactly in the case τ = 1, and the k = 2 shadow of uv is NP-hard, matching τ(uv) = 2. The prediction τ(B_3) = τ(B_4) = 1 follows the same pattern; it was later confirmed independently (RankThreeIntegerFactorizationCompletion, a09926a). For n = 2 the vector shadow is in P, suggesting τ(B_2) = 2. This is not a proof: a shadow is a finite problem, and NP-hardness of the shadow neither implies nor is implied by undecidability over Z.

## 10. Weyl-group counts

Let L_n = {(u, v) ∈ A^{2n} : u·v = 1}. For each u ≠ 0 the equation u·v = 1 is one nonzero linear condition on v, so #L_n(F_q) = (q^n − 1) q^{n−1}. Dividing by the free G_m, the reduced count is q^{n−1}[n]_q, which tends to n as q → 1. GL_n acts transitively by (u, v) ↦ (gu, g^{−T}v). Its F₁-points, in the Tits sense GL_n(F₁) = S_n, act on the vector-shadow solutions {(e_i, e_i)}, which are n = |S_n/S_{n−1}| points. So the reduced Tits count equals the vector-shadow count. For V_φ of §6 both equal #SAT. For uv = 2 (n = 1) the reduced count is 1 for every odd q, while the shadow count is 0. Equality therefore needs the constants to be F₁-constants. The box shadow of L_2 has 6 points, which is the reduced F_2-count (6 = 2·3): the box again behaves like q = 2, consistent with §2.
