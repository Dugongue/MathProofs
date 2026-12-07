# Hilbert's tenth problem for every ring of functions between Q[g₁,g₂] and the continuous functions

Informal written proof. Checked once by its author, not independently audited. Priority not established (no new literature search; see §11).

This note continues the folder `HilbertTenthEntireTwoVariables` of the same repository (cited below as **[HT2]**, with its section numbers). It changes one step of that construction: the line bundles cut out of the abelian variety are normalised by a canonical quadratic lift of the Néron–Severi map. With this normalisation, a solvable integer system yields a **regular** (polynomial) extension, not only a holomorphic one. The Oka principle then drops out of the proof. The reduction becomes a statement about ring homomorphisms, and it applies to every ring of functions sitting between polynomials and continuous functions.

## Status table

| # | Claim | Status |
|---|---|---|
| A | For the explicit family (W_G, A, f) of §3, these are equivalent: f extends to a **regular** map W_G → Ĉ; f extends holomorphically; f extends continuously; the integer gate system G is solvable | PROVED-informal |
| B | (Sandwich theorem.) Let T be a topological space and R a Q-algebra with a ring homomorphism χ : R → C(T, C). Let g₁, g₂ ∈ R be such that (χg₁, χg₂) : T → C² has a continuous section over some non-empty open subset of C². Then H10 over R, with coefficients in Z[g₁, g₂], is undecidable | PROVED-informal |
| C1 | Every ring R with Q[z₁,z₂] ⊆ R ⊆ C(C², C). Examples: polynomials; entire functions of finite order, of order ≤ ρ, of exponential type; O(C²); real-analytic, smooth and continuous complex functions on C² = R⁴ | PROVED-informal (from B) |
| C2 | Every ring R with Q[z₁,z₂] ⊆ R ⊆ C(D, C), for any non-empty open D ⊆ C²; similarly in Cⁿ, n ≥ 2. Examples: O(ball), O(polydisc), H^∞(D), A(D), O of any domain | PROVED-informal (from B) |
| C3 | X an irreducible affine variety over Q̄ of dimension ≥ 2, constants = generators of its coordinate ring: H10 for O(X^an), for Q̄[X], and for every ring between them and C(X(C), C), is undecidable. No smoothness or other hypothesis on X | PROVED-informal (from B) |
| C4 | X a reduced complex space (for instance any Stein manifold) and g₁, g₂ ∈ O(X) with dg₁ ∧ dg₂ ≠ 0 at some smooth point: H10 over O(X), with coefficients in Z[g₁,g₂], is undecidable | PROVED-informal (from B) |
| D | [HT2] Theorems T1–T4 hold without the Oka principle with interpolation | PROVED-informal (A replaces the only use of it) |
| O1 | One variable | OPEN (unchanged; the method is provably useless there, [HT2] N1) |
| O4 | Rings that do not contain Q, such as Z-algebras of functions | OPEN for the method (§9) |
| O5 | Constant rings with only one independent function | OPEN (§9) |

This closes [HT2]'s open items O2 (finite order) and O3 (arbitrary fixed Stein manifold of dimension ≥ 2, given two independent constants). It also settles, on the family of §3, the regular-map question left open in folder `EntireFunctionsHilbertTenth` §6: the regular extension problem is undecidable.

No error was found in [HT2]. The changes below are additions and simplifications.

---

## 1. Reused from [HT2]

- §1: the curve E : y² = x³ − x + 1 over Q, without complex multiplication; the target Ĉ ⊂ C³ ∖ {0}, the punctured affine cone over E; the projection p : Ĉ → E; the closed embedding ι : E° = E ∖ {O} → Ĉ, ι(x,y) = (x,y,1).
- 1.3: maps S → Ĉ as triples with a unimodularity witness. Only the easy direction is needed below: if U X + V Y + W Z = 1 with continuous functions, then (X,Y,Z) has no common zero.
- 2.1, direction (⇒) only. If F : S → Ĉ is continuous and extends g : A → Ĉ, then a = F^*p^*α^*, b = F^*p^*β^* satisfy a|_A = (p∘g)^*α^*, b|_A = (p∘g)^*β^* and 3·a ∪ b = 0 in H²(S; Z). This holds because p^*e = −3 p^*ω vanishes on the complement of the zero section. It needs no hypothesis on (S, A).
- §3: NS(E^m)_Q = Λ²V ⊗ S²R; the linear map S ↦ [S] from Sym_m(Q) onto NS(E^m)_Q, an isomorphism; Lemma 3.3.
- 4.1: gate systems G, with unknowns z_0, z_{0′}, z₁, …, z_N, the normalisation z_0 = z_{0′} = 1, square-free homogeneous quadratic equations Q_j, the saturated lattice Λ = {S ∈ Sym_m(Z) : L_j(S) = 0 ∀j}, and I ∈ Λ.
- 4.2: Λ has a Z-basis h₁, …, h_r of classes as deep in the ample cone as desired.

Index the factors of Ab = E^m (m = N + 2) by 0, 0′, 1, …, N. Let pr_p be the projections, and for x ∈ Z^m let φ_x = Σ_p x_p pr_p : Ab → E. For y ∈ E write ξ_y := O_E([y] − [O]) ∈ Pic⁰(E). Then Pic⁰(Ab) = ⊕_p pr_p^* Pic⁰(E), and we write (y_p)_p for ⊗_p pr_p^* ξ_{y_p}.

Three standard facts about line bundles on E and Ab:
- (F1) For k ∈ Z, [k]^*O_E(O) ≅ O_E(k²·O), because O(O) is symmetric. A divisor class on E is determined by its degree and its sum in the group law.
- (F2) For a translation τ_a(t) = t + a, τ_a^*O_E(O) = O_E([−a]) = O_E(O) ⊗ ξ_{−a}.
- (F3) For x ∈ Z^m and y ∈ E, φ_x^*ξ_y = (x_p y)_p. Pullback on Pic⁰ is the dual homomorphism, and [k]^* is multiplication by k on Pic⁰(E).

---

## 2. The canonical quadratic lift of the Néron–Severi map

**Lemma 2.1 (quadratic lift).** Define Q : Z^m → Pic(Ab) by Q(x) = φ_x^*O_E(O). Put β_p := pr_p^*O_E(O), and for p ≠ q put β_{pq} := (pr_p + pr_q)^*O_E(O) ⊗ β_p^{−1} ⊗ β_q^{−1}. Define the homomorphism

 P̃ : Sym_m(Z) → Pic(Ab), P̃(S) = Σ_p S_pp β_p + Σ_{p<q} S_pq β_pq (written additively).

Then P̃(x xᵀ) = Q(x) for every x ∈ Z^m, and P̃(S) has class [S] in NS(Ab).

*Proof.*
1. Theorem of the cube for morphisms into an abelian variety (Mumford, *Abelian Varieties*, §6, Cor. 2; cited from memory): for morphisms f, g, h : Ab → E,
 (f+g+h)^*L − (f+g)^*L − (f+h)^*L − (g+h)^*L + f^*L + g^*L + h^*L = 0.
 With f = φ_x, g = φ_y, h = φ_z and φ_x + φ_y = φ_{x+y}, this says B(x,y) := Q(x+y) − Q(x) − Q(y) is additive in x. It is symmetric, so it is bilinear. Also Q(0) = 0.
2. Q is even: φ_{−x} = [−1]∘φ_x, and [−1]^*O(O) ≅ O(O).
3. One variable. From Q(ke) = Q((k−1)e) + Q(e) + (k−1)B(e,e), we get Q(ke) = kQ(e) + (k(k−1)/2)B(e,e). Evenness with k = −1 gives B(e,e) = 2Q(e). Hence Q(ke) = k²Q(e).
4. Expanding by bilinearity: Q(x) = Σ_p x_p² Q(e_p) + Σ_{p<q} x_p x_q B(e_p, e_q). Here Q(e_p) = β_p and B(e_p,e_q) = β_pq. This is P̃(x xᵀ).
5. Class: P̃ and S ↦ [S] are both homomorphisms that agree on the elements x xᵀ. These generate Sym_m(Z), since E_pp = e_p e_pᵀ and E_pq + E_qp = (e_p+e_q)(e_p+e_q)ᵀ − E_pp − E_qq. ∎

P̃ is defined over Q.

---

## 3. The surfaces W_G, normalised

All data are now chosen over Q.

**3.1 The nodal curve and the base points.** Let Q₁ := (1,1) ∈ E(Q). Put

 Γ_0 := E × {O} × {O}^{m−2}, Γ_{0′} := {O} × E × {O}^{m−2} (coordinate axes of factors 0 and 0′),
 N := Γ_0 ∪ Γ_{0′}.

The two elliptic curves meet transversally at the origin P = (O, …, O), so N is a nodal curve. Let o_0 ∈ Γ_0 and o_{0′} ∈ Γ_{0′} be the points with coordinate Q₁ (≠ O) in the factors 0 and 0′ respectively.

**3.2 The twist.** Define the homomorphism T : Sym_m(Z) → Pic⁰(Ab) by

 T(S)_p := S_{p0}·Q₁ for p ≠ 0′, T(S)_{0′} := S_{0′0′}·Q₁,

and L(S) := P̃(S) + T(S) ∈ Pic(Ab). L is a homomorphism, defined over Q, and L(S) has class [S].

**Lemma 3.2.**
- (i) L(S)|_{Γ_0} ≅ O(S_00 · o_0) and L(S)|_{Γ_{0′}} ≅ O(S_{0′0′} · o_{0′}), identifying Γ_0 and Γ_{0′} with E through their factor coordinate.
- (ii) For x ∈ Z^m with x_0 = x_{0′}, put ψ_x := φ_x − x_0 Q₁ : Ab → E. Then ψ_x^*O_E(O) ≅ L(x xᵀ).
- (iii) If x_0 = x_{0′} = 1, then ψ_x restricted to Γ_0 (resp. Γ_{0′}) is t ↦ t − Q₁, in the factor coordinate.

*Proof.*
(i)
1. Restriction to the axis Γ_0 sends (y_p)_p ∈ Pic⁰(Ab) to ξ_{y_0}. It sends P̃(x xᵀ) = φ_x^*O(O) to (t ↦ x_0 t)^*O(O) ≅ O(x_0²·O), by (F1). Both sides are homomorphisms in S agreeing on generators, so P̃(S)|_{Γ_0} ≅ O(S_00·O).
2. Hence L(S)|_{Γ_0} ≅ O(S_00·O) ⊗ ξ_{S_00 Q₁}. This has degree S_00 and sum S_00 Q₁, so it is O(S_00·[Q₁]) by (F1).
3. The same computation on Γ_{0′} uses T(S)_{0′} = S_{0′0′} Q₁.

(ii)
1. By (F2) with a = −x_0 Q₁, then (F3): ψ_x^*O(O) = φ_x^*(O(O) ⊗ ξ_{x_0 Q₁}) = P̃(x xᵀ) + (x_p x_0 Q₁)_p.
2. T(x xᵀ)_p = x_p x_0 Q₁ for p ≠ 0′, and T(x xᵀ)_{0′} = x_{0′}² Q₁ = x_{0′} x_0 Q₁ because x_0 = x_{0′}.

(iii) φ_x(t, O, …) = x_0 t and φ_x(O, s, O, …) = x_{0′} s. ∎

*Remark (why the twist is forced to be quadratic).* For a solution n, the translation needed to match the boundary data is linear in n, and pulling a degree-0 class back along φ_n multiplies its p-th component by n_p. The discrepancy between ψ_n^*O(O) and P̃(n nᵀ) is therefore the bilinear expression n_p n_0 Q₁. That is a linear function of n nᵀ, so it can be absorbed into the bundles L(h_s) once and for all. This answers the "Pic⁰ ambiguity": no symmetrisation is needed.

**3.3 Construction.** Let G be a gate system, and h₁, …, h_r a basis of Λ as in [HT2] 4.2, deep in the ample cone. Put L_s := L(h_s), d_s := (h_s)_00 and d′_s := (h_s)_{0′0′}.

1. **Σ.** Let Σ ⊂ Ab be a smooth complete intersection surface, defined over Q, of m − 2 sufficiently ample divisors containing N. Smoothness, for a general member at each step, is shown in 3.4.
2. **Lefschetz.** H¹(Ab; Z) ≅ H¹(Σ; Z), and H²(Ab; Z) → H²(Σ; Z) is injective.
3. **Restriction to N.** By Lemma 3.2(i), L_s restricts to O(d_s o_0) on Γ_0 and to O(d′_s o_{0′}) on Γ_{0′}. The restriction map Pic(N) → Pic(Γ_0) × Pic(Γ_{0′}) is injective: N is a tree of two smooth curves, so the gluing datum at P is absorbed by the constants. Hence L_s|_N ≅ O_N(d_s o_0 + d′_s o_{0′}), and this bundle has a section σ_N with divisor exactly d_s o_0 + d′_s o_{0′}.
4. **D_s.** For L_s ample enough, H⁰(Σ, L_s) → H⁰(N, L_s|_N) is onto (Serre vanishing for I_N ⊗ L_s). Lift σ_N and add a general element of H⁰(Σ, I_N ⊗ L_s). The resulting linear system has base locus {o_0, o_{0′}}, finite, and is not composed with a pencil. So a general member D_s, chosen over Q, is geometrically irreducible, and D_s ∩ N = {o_0, o_{0′}}. Its geometric irreducibility is an open condition defined over Q, so rational points of the parameter space satisfy it.
5. Put D := ∪_s D_s, W_G := Σ ∖ D and A := N ∖ {o_0, o_{0′}} = N ∩ W_G.
6. **f.** f : A → Ĉ is t ↦ ι(t − Q₁) on Γ_0 ∖ {o_0} and s ↦ ι(s − Q₁) on Γ_{0′} ∖ {o_{0′}}. At the node both give ι(−Q₁), so f is a regular map on the nodal curve A. Regular functions on an ordinary node are pairs of functions agreeing at the node.

**Properties.**
- W_G is a smooth affine surface over Q, because Σ_s D_s is the divisor of a section of the ample bundle ⊗_s L_s|_Σ.
- A is a closed, connected, reduced curve in W_G: two copies of E° glued at one point.
- f is regular and defined over Q.
- The cohomology is as in [HT2] 4.4, and the proof applies verbatim:
  - H¹(W_G; Z) = H¹(Ab; Z);
  - ker(H²(Σ; Z) → H²(W_G; Z)) is the image of Λ;
  - H¹(W_G) → H¹(A) = H¹(Γ_0 ∖ o_0) ⊕ H¹(Γ_{0′} ∖ o_{0′}) is onto, being projection to the factors 0 and 0′. Mayer–Vietoris over the single node gives this splitting of H¹(A).
- The units of A are constants. A unit on E ∖ {pt} has divisor of degree 0 supported at one point, so it is constant. On the connected curve A the two constants agree at the node.
- Computability: as in [HT2] 4.3. All choices are open conditions, certified by Jacobian criteria, absolute factorisation and Gröbner bases, so a terminating search computes (W_G, A, f) from G.

**3.4 Bertini with a nodal base curve.** Let Y ⊂ Ab be a smooth subvariety of dimension k ≥ 3 containing N, and let M be a very ample line bundle with I_N ⊗ M generated by global sections and I_N/I_N² ⊗ M generated at every point. Claim: a general H ∈ |I_N ⊗ M| meets Y in a variety smooth of dimension k − 1.
- Off N this is Bertini.
- At z ∈ N ∖ {P}, the differentials at z of sections of I_N ⊗ M span the conormal space of N in Y, of dimension k − 1 ≥ 2. Requiring dH_z|_{T_zY} = 0 is a codimension-(k−1) condition. As z moves on the curve N, the bad H form a set of codimension ≥ k − 2 ≥ 1.
- At P, the differentials span the annihilator of the Zariski tangent plane T_P N (dimension 2), of dimension k − 2 ≥ 1. So dH_P|_{T_PY} ≠ 0 for general H.

Apply this m − 2 times, from k = m down to k = 3. This is the embedding-dimension form of the Altman–Kleiman criterion. PROVED-informal (standard dimension count).

---

## 4. Theorem A

**Theorem A.** For (W_G, A, f) as in 3.3, the following are equivalent:
- (a) G has an integer solution;
- (b) f extends to a regular map W_G → Ĉ;
- (c) f extends to a holomorphic map;
- (d) f extends to a continuous map;
- (e) there are a, b ∈ H¹(W_G; Z) with the restrictions of [HT2] 2.1 and 3·a ∪ b = 0.

Moreover the regular extension in (b) is defined over Q.

*Proof.* (b) ⇒ (c) ⇒ (d) is trivial. (d) ⇒ (e) is [HT2] 2.1(⇒), recalled in §1. (e) ⇒ (a) is [HT2] §5 (⇒), steps 2–6. It uses only (e), Lefschetz injectivity, the computation of ker(H²(Σ) → H²(W_G)), and Lemma 3.3. Note that 3.3(i) uses only the mixed components with the factor 0, where M_0 = I, and that M_{0′} = I gives n_{0′} = 1.

**(a) ⇒ (b).**
1. Let n ∈ Z^m be a solution with n_0 = n_{0′} = 1, and put ψ := ψ_n = φ_n − Q₁ : Ab → E, a morphism over Q.
2. By Lemma 3.2(iii), p∘f = ψ|_A on both components, hence on A.
3. Since Q_j(n) = 0 for all j and Λ is saturated, n nᵀ ∈ Λ. Write n nᵀ = Σ_s k_s h_s with k_s ∈ Z.
4. By Lemma 3.2(ii) and since L is a homomorphism: ψ^*O_E(O) ≅ L(n nᵀ) = Σ_s k_s L_s.
5. On Σ, L_s|_Σ ≅ O_Σ(D_s). So ψ^*O_E(O)|_Σ ≅ O_Σ(Σ_s k_s D_s), which is trivial on W_G. The isomorphism holds over Q̄, hence over Q, because H⁰ of the relevant Hom bundle is a Q-form of a one-dimensional space.
6. O_{P²}(1)|_E = O_E(3·O), since the line Z = 0 is the flex tangent at O. Hence ψ^*O(−1)|_{W_G} is algebraically trivial. A nowhere-vanishing section of it is a regular map F₀ : W_G → Ĉ over Q with p∘F₀ = ψ.
7. F₀|_A and f are two lifts of the same map A → E to the C^*-bundle Ĉ → E. So f = u·F₀|_A with u a regular unit on A, a constant u ∈ Q^*.
8. F := u·F₀ is a regular extension of f, using that Ĉ is stable under scaling. ∎

*Remark.* (a) ⇒ (b) is purely algebraic. No Oka principle and no homotopy argument appears anywhere in Theorem A. This proves item D: in [HT2] the Oka principle with interpolation was used only for the step (a) ⇒ (c).

---

## 5. Localisation

**Lemma 5.1.** Let π : W_G → A²_Q be a finite morphism over Q (Noether normalisation), and for ρ > 0 put W_ρ := π^{−1}(open ball of radius ρ about 0). One can compute ρ₀ = ρ₀(G) such that for ρ ≥ ρ₀ the inclusion (W_ρ, A ∩ W_ρ) ⊂ (W_G, A) is a homotopy equivalence of pairs.

*Proof.* |π|² is a proper semialgebraic function on W_G, and A is semialgebraic. Apply Hardt triviality beyond the last critical value, effectively by cylindrical algebraic decomposition. This is [HT2] T3, step 3, with the same citation. ∎

Consequently, H¹(W_ρ; Z) ≅ H¹(W_G; Z) and H²(W_ρ; Z) ≅ H²(W_G; Z), compatibly with restriction to A. So condition (e) of Theorem A holds on (W_ρ, A ∩ W_ρ) iff it holds on (W_G, A).

---

## 6. The system S_G and Theorem B

**Setting of Theorem B.**
- R is a commutative Q-algebra, g₁, g₂ ∈ R, T is a topological space, and χ : R → C(T, C) is a ring homomorphism.
- Put γ := (χg₁, χg₂) : T → C².
- Assume there is an open ball U = B(c, r) ⊂ C² and a continuous σ : U → T with γ∘σ = id_U.

**Normalising the centre.** We may assume c ∈ Q² and r ∈ Q. First replace g_i by g_i + k_i (k_i ∈ Z) so that U avoids the coordinate axes. Choose a polydisc U₁ × U₂ ⊂ U. Then replace (g₁, g₂) by (g₁^{e₁}, g₂^{e₂}), with e_i chosen so that z ↦ z^{e_i} maps the disc U_i onto an open set containing a positive real point; any e_i with e_i·(angular width of U_i seen from 0) > 2π will do. Since z ↦ (z₁^{e₁}, z₂^{e₂}) is a local biholomorphism away from the axes, the new map again has a local continuous section, now over a ball about a real point. Shrink the ball to rational centre and radius. The new constants lie in Z[g₁, g₂]. These choices depend only on (R, g, χ, T), not on G.

**The system.**
1. Compute (W_G, A, f) (§3), π (§5), ρ₀(G), and an integer λ ≥ ρ₀/r. Put π′ := π/λ + c : W_G → A²_Q. Then π′^{−1}(U) = W_{λr}, and λr ≥ ρ₀.
2. Make Q[W_G] a Q[y₁, y₂]-algebra via π′. It is a finite module. It is in fact free of some rank b: W_G is smooth, hence Cohen–Macaulay, so π′ is flat, the module is projective, and Quillen–Suslin applies. A finite presentation would serve equally well. Fix a basis e₁, …, e_b and structure constants μ_{ijk} ∈ Q[y] with e_i e_j = Σ_k μ_{ijk} e_k.
3. Let ℓ₁, …, ℓ_t generate the ideal of A in Q[W_G]. Let f̃ = (f̃_X, f̃_Y, f̃_Z) ∈ Q[W_G]³ lift f; this is possible since A is closed in the affine W_G.
4. The system Ŝ_G over the ring Q[W_G] has unknowns X, Y, Z, U, V, W, P_{X,l}, P_{Y,l}, P_{Z,l}, and equations
 - Y²Z − X³ + XZ² − Z³ = 0;
 - UX + VY + WZ = 1;
 - X − f̃_X = Σ_l ℓ_l P_{X,l}, and likewise for Y and Z.
5. Write each unknown as Σ_i u_i e_i with u_i ranging over R. Multiply out using μ, with y_k ↦ g_k, and take coordinates. The result is a finite system S_G of polynomial equations in the u's, with coefficients in Q[g₁, g₂]. Clearing denominators puts the coefficients in Z[g₁, g₂].

S_G is computable from G, for the fixed data (c, r) and the constants of the previous paragraph.

**Theorem B.** S_G is solvable in R iff G is solvable. Hence H10 over R with coefficients in Z[g₁, g₂] is undecidable.

*Proof.*

**(⇐)**
1. By Theorem A, the regular extension F, together with regular witnesses, solves Ŝ_G in Q[W_G].
2. The witnesses U, V, W exist by the Nullstellensatz over Q: (X,Y,Z) has no common zero on W_G(C), so it generates the unit ideal of Q[W_G]. The interpolation witnesses P exist because X − f̃_X vanishes on A, hence lies in the radical ideal (ℓ_l).
3. Their coordinates lie in Q[y]^b. Mapping y_k ↦ g_k gives a solution of S_G in R.

**(⇒)**
1. A solution of S_G in R is a solution of Ŝ_G in R_W := R ⊗_{Q[y]} Q[W_G].
2. Let Z_T := T ×_{C²} W_G(C), the fibre product of γ and π′, with projections q_T and q_W. The map
 Θ : R_W → C(Z_T, C), r ⊗ h ↦ (χ(r)∘q_T)·(h∘q_W)
 is a well-defined ring homomorphism. It is Q[y]-balanced because χ(g_k)∘q_T = π′_k∘q_W on Z_T.
3. Applying Θ gives continuous X, Y, Z on Z_T with Y²Z − X³ + XZ² − Z³ = 0 and no common zero. That is a continuous map F̂ : Z_T → Ĉ. On q_W^{−1}(A) every ℓ_l vanishes, so F̂ = f∘q_W there.
4. Define s : W_{λr} = π′^{−1}(U) → Z_T by s(w) := (σ(π′(w)), w). It is continuous and well defined, since γ(σ(π′(w))) = π′(w). It maps A ∩ W_{λr} into q_W^{−1}(A).
5. So F̂∘s : W_{λr} → Ĉ is a continuous extension of f|_{A ∩ W_{λr}}.
6. By [HT2] 2.1(⇒), condition (e) of Theorem A holds on (W_{λr}, A ∩ W_{λr}). By Lemma 5.1 it holds on (W_G, A). By Theorem A, G is solvable.

Undecidability follows from DPRM through [HT2] 4.1. ∎

*Remarks.*
- Injectivity of χ is not used, and neither is any analytic theorem. Cartan's Theorem B, finite pushforward and Oka theory are all absent. Everything analytic in [HT2] T2–T4 is replaced by the two maps Q[W_G] → R_W (forward) and Θ (backward).
- The interpolation equations may be relaxed to X − κ f̃_X ∈ (ℓ), and likewise for Y and Z, with a new unknown κ. The backward direction still works, because p∘F̂ = p∘f on A whatever κ is, and Lemma 2.1(⇒) of [HT2] only sees p∘F̂|_A. With this relaxation, the connectedness of A (used for the units in step 7 of 4(a ⇒ b)) is not needed.

---

## 7. Corollaries

Each corollary verifies the hypothesis of Theorem B: a Q-algebra, two constants, a homomorphism to continuous functions, and a local section.

**C1.** Q[z₁,z₂] ⊆ R ⊆ C(C², C), with T = C², χ the inclusion and g = (z₁, z₂). Here γ = id, which has a global section. The following are rings containing Q[z]:
- entire functions of finite order, since order is subadditive under + and ·;
- entire functions of order ≤ ρ, for any ρ ≥ 0;
- entire functions of exponential type;
- O(C²);
- real-analytic, C^∞ and continuous C-valued functions on R⁴.

This answers [HT2] O2. The forward direction produces polynomial solutions, so no growth estimate is needed anywhere.

**C2.** Let D ⊆ C² be open and non-empty, and Q[z] ⊆ R ⊆ C(D, C). Then γ = inclusion D → C², which has a section over any ball in D. Examples: O(B²) and O(Δ²), recovering [HT2] T3; H^∞(D); the algebra A(D) of functions continuous on the closure and holomorphic inside; O of any tube, Reinhardt or Hartogs domain; O(C² ∖ K) for compact K.

For Cⁿ, n ≥ 2, use the constants z₁, z₂ only. For any open D ⊆ Cⁿ, γ = (z₁, z₂)|_D is a submersion, hence has local sections.

**C3.** Let X be an irreducible affine variety of dimension d ≥ 2 over a number field, given with generators x₁, …, x_M of its coordinate ring. Pick integer linear combinations g₁, g₂ of the x_i whose differentials are independent at some smooth point; a general choice works. Then:
- for R = O(X^an) with χ the inclusion, γ = (g₁, g₂) is a local biholomorphism near some point of X(C) onto its image in a coordinate plane, so it has a local section;
- for R = Q̄[X] and every ring Q̄[X] ⊆ R ⊆ C(X(C), C), the same applies.

So H10 over O(X^an), in the language {0, 1, +, ·, x₁, …, x_M}, is undecidable. This answers [HT2] O3 in the algebraic case. There is no hypothesis on X: it may be singular, non-normal, of general type, with H¹(X) ≠ 0, and so on. Examples: (C^*)², C × C^*, affine quadrics, complements of plane curves, products of affine curves, and surfaces of general type.

*Why the obvious obstruction disappears.* The natural worry is that a finite map X → C^d transfers systems from O(X) to O(C^d), the wrong way. The proof never maps X to W_G or W_G to X. The fibre product Z_T = X ×_{C²} W_G is finite over X, through the base change of π′, and the topology of W_G is recovered from Z_T by a local section over a small ball. The ball is placed, by the affine rescaling π′, where γ is a trivial covering.

**C4.** Let X be a reduced complex space and g₁, g₂ ∈ O(X) with dg₁ ∧ dg₂ ≠ 0 at a smooth point x. By the inverse function theorem, γ = (g₁, g₂) restricted to a two-dimensional slice through x is a local biholomorphism onto an open set, so it has a local section. Hence H10 over O(X) with coefficients in Z[g₁, g₂] is undecidable. X need not be Stein. If X is Stein of dimension ≥ 2 and the constant ring is all of O(X), or any finitely generated subring separating tangent directions at one point, the hypothesis holds.

*Constants are necessary.* With constants from Z only, H10 over O(X) for connected X reduces to H10 over C (folder `EntireFunctionsHilbertTenth`, §0, K1), which is decidable.

---

## 8. What changed relative to [HT2]

| [HT2] step | Here |
|---|---|
| Γ_0, Γ_{0′} disjoint, in general position, over a number field | Two coordinate axes meeting at the origin, over Q (§3.1) |
| L_s twisted by Pic⁰ only to fix restrictions to Γ_0, Γ_{0′} | L_s = P̃(h_s) + T(h_s): the canonical quadratic lift plus a linear twist (§2, 3.2) |
| (⇐) via a homotopy and the Oka principle with interpolation | (⇐) by an explicit regular map (Theorem A) |
| T2: Noether normalisation + Cartan B on C² | Ring maps Q[W] → R ⊗ Q[W] → C(T ×_{C²} W) (§6) |
| T3: rescaling to the ball | Absorbed into the localisation (Lemma 5.1) |
| T4: global holomorphic section p∘s = id | Weakened to a local continuous section (Theorem B) |
| Q-structure via Galois conjugates | Not needed: everything is over Q |

---

## 9. Limits and open questions

- **O1, one variable.** Unchanged. Theorem B needs a local section over an open subset of C², so T must contain a 4-dimensional piece. For curves, [HT2] N1 shows the cohomological criterion is always satisfied.
- **O4, rings not containing Q.** The regular solution has rational coefficients, with denominators depending on n. Homogeneity of Ĉ lets one scale X, Y, Z (and κ), but the unimodularity witness then gives UX + VY + WZ = M with M an integer depending on the solution, and "M is a non-zero integer" is not visibly positive-existential in a Z-algebra. For Z[z₁, z₂] itself undecidability is classical (Denef), by other methods. Rings such as entire functions with integral Taylor coefficients are not covered.
- **O5, one independent constant.** If the constant ring is Z[g] with g : X → C, the local-section hypothesis fails. Whether H10 over O(X) with a single constant g is undecidable for dim X ≥ 2 is open here.
- **Germs.** C{z₁, z₂} admits no homomorphism to continuous functions on a space with a local section, which is consistent with [HT2] N4.
- **Definability.** As in [HT2] §8, the reduction is many-one and defines no integers.

---

## 10. Weakest steps

1. **Effectivity of the construction (§3.3, Lemma 5.1).** As in [HT2]: genericity choices certified by search, effective Serre vanishing, and an effective Hardt bound ρ₀ by cylindrical decomposition. A slip here affects computability of G ↦ S_G, not the equivalence.
2. **NS(E^m)_Q = Λ²V ⊗ S²R for non-CM E** ([HT2] 3.1). Standard, cited from memory.
3. **Lemma 3.2 and 4(a ⇒ b).** New, and checked once. They rest on the theorem of the cube (cited from memory) and on elementary facts about divisor classes on E.
4. **Bertini with a nodal base curve (3.4).** A standard dimension count, written out but not checked against a reference.
5. **Breadth of Theorem B.** It covers rings of continuous functions, for which I know of no comparison result. The backward direction is pure topology and the forward direction is polynomial algebra, and each was checked separately. Still, a claim this broad deserves an independent audit before it is relied on.

---

## 11. Credits and prior art

- The construction, the target Ĉ and the cohomological criterion are from `HilbertTenthEntireTwoVariables`. That folder in turn builds on `EntireFunctionsHilbertTenth`.
- The theorem of the cube and the theory of line bundles on abelian varieties: Mumford, *Abelian Varieties*.
- Hardt triviality and cylindrical algebraic decomposition: Hardt; Collins.
- The undecidability of H10 for polynomial rings R[T] over domains of characteristic 0 is due to Denef (1978). It covers Q[z₁, z₂] and C[z₁, z₂], by other methods.
- Pheidas–Vidaux (arXiv 1711.09412) prove undecidability for O(Cⁿ) with an evaluation predicate. Pasten (arXiv 2406.12791) treats one variable with bounded order.
- No literature search was made for Diophantine undecidability in rings of continuous functions or in rings of entire functions of finite order. No priority is claimed.
