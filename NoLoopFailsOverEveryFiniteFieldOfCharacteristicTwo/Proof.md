# No loop fails over every finite field of characteristic two — proofs

Status: written proof, not independently audited.

Conventions follow Hexagon 2612.01270 (Q. Tang): right modules, `fg` means f after g, k a field, dimensions over k unless stated. Throughout, **char k = 2**, D/k is a cyclic Galois extension of degree 3, and φ is a generator of Gal(D/k). So φ³ = 1, D is commutative, and k = D^φ.

## 0. What is field-specific in Tang's construction

Tang's construction (§§2–5 of 2612.01270) takes D = F₈, k = F₂, φ(d) = d⁴, and four constants in F₈. They are the coefficient α in the relation x s⁴ = α s⁷ (Sage: `R[7,11] = w**2`), and the three coefficients of the derivation δ(x) = u·x s³ + v·s⁶, δ(xs) = w·s⁷ (Sage: `T[11,8] = w`, `T[6,8] = 1 + w**2`, `T[7,9] = w + w**2`). Here w denotes θ, a root of θ³ + θ + 1, so α = θ², u = θ, v = 1 + θ², w = θ + θ².

We checked every step of §§2–5 line by line. Only two steps use properties of these constants:

- (i) the well-definedness of δ (Lemma 2.1, relation xs = sx);
- (ii) the rank computation of Lemma 3.1 (rank_D M = 23).

Every other step uses only char k = 2, φ³ = 1, commutativity of D, and the defining relations. Examples are the normal forms (2.2) and (2.4), the module V and the exact sequence (2.10), Lemma 2.3, the identity P(V, V) = im L, Lemmas 4.1–4.2, Iyama's completion, the tilting complex, Rickard's theorem, and Lemma 5.2. We redo (i) and (ii) for arbitrary admissible constants over an arbitrary (D, k, φ), and for completeness we re-verify the short algebraic steps of §2 in this generality.

## 1. Admissible constants

**Definition.** A triple (α, u, v) ∈ D³ is *admissible* if

- (A1) u ∉ k,
- (A2) α ∉ k,
- (A3) v + φ(v) = α·(u + φ(u)).

Put w = uα + v.

**Lemma 1.1.** Admissible triples exist for every cyclic cubic D/k in characteristic 2.

*Proof.* Choose u ∈ D ∖ k and put ε = u + φ(u). Then ε ≠ 0, because u ∉ k = D^φ. The map α ↦ Tr_{D/k}(αε) is a nonzero k-linear functional on the 3-dimensional k-space D. It is nonzero because the trace form of a separable extension is nondegenerate. Its kernel is 2-dimensional, so it is not contained in the 1-dimensional subspace k. Pick α in the kernel with α ∉ k. By the additive Hilbert 90 for the cyclic extension D/k, ker Tr = (1 + φ)(D) (signs are irrelevant in characteristic 2). So there is v with v + φ(v) = αε. ∎

For D = F₈, (α, u, v) = (θ², θ, 1 + θ²) is admissible. Indeed φ(θ) = θ⁴ = θ² + θ, so u + φ(u) = θ² and α(u + φu) = θ⁴ = θ² + θ. Also φ(v) = 1 + θ⁸ = 1 + θ, so v + φ(v) = θ² + θ. Moreover w = θ³ + 1 + θ² = θ + θ², which is Tang's value.

## 2. The algebras C, E and the module V

Let C₀ = D[s; φ][x]/(s⁸, x²), with s d = φ(d) s and x commuting with D and s. As a left D-space it has basis s^i, x s^i (0 ≤ i ≤ 7). Put q = x s⁴ + α s⁷ and C = C₀/(q).

**Lemma 2.1.** (a) The ideal (q) is D q + D xs⁵ + D xs⁶ + D xs⁷. So C has left D-basis

e₀,…,e₇ = 1, s, …, s⁷ and e₈,…,e₁₁ = x, xs, xs², xs³,

with x s⁴ = α s⁷, x s^i = 0 for i ≥ 5, and dim_k C = 36.

(b) Setting δ(d) = δ(s) = 0 and δ(x) = u x s³ + v s⁶ defines a derivation of C **if and only if (A3) holds**. Then δ² = 0, and the only nonzero values of δ on the basis are δ(e₈) = u e₁₁ + v e₆ and δ(e₉) = w e₇.

*Proof.* (a) For d ∈ D we have q d = x φ⁴(d) s⁴ + α φ⁷(d) s⁷ = φ(d) q, because φ³ = 1 and D is commutative. Also q s = s q = x s⁵, because s⁸ = 0. Finally q x = x q = α x s⁷. The displayed subspace is stable under left and right multiplication by D, s and x. It contains q, and it is contained in (q), since x s^{5+j} = q s^{1+j}. Its four generators are D-independent.

(b) A derivation on the free object descends iff it maps each defining relation into the ideal. We check each relation.

- Since δ|_D = 0 and δ(s) = 0, the relations s d = φ(d) s and s⁸ = 0 are respected.
- For x d = d x, note that δ(x) commutes with D, because s³ and s⁶ do (φ³ = 1).
- For x² = 0: δ(x)x + xδ(x) = 2xδ(x) = 0, since x commutes with δ(x).
- For q: δ(q) = δ(x) s⁴ = u x s⁷ + v s¹⁰ = 0.
- For xs = sx: δ(x)s − sδ(x) = (u x s⁴ + v s⁷) − (φ(u) x s⁴ + φ(v) s⁷) = ((u + φu)α + v + φv) s⁷. This is zero iff (A3) holds.

For δ², we have δ²(x) = u δ(x) s³ = u² x s⁶ + uv s⁹ = 0. In characteristic 2, δ² is again a derivation; it vanishes on generators, hence everywhere. The basis values: δ(xs) = δ(x)s = (uα + v)s⁷ = w s⁷, while δ(xs²) = u x s⁵ + v s⁸ = 0, and similarly δ(xs³) = 0. ∎

**E and V.** The element s³ is central in C (φ³ = 1) and δ(s³) = 0. In the Ore extension C[b; δ] (b c = c b + δ(c)), characteristic 2 and δ² = 0 give b² c = c b² + 2δ(c) b + δ²(c) = c b². So b² − s³ is central and monic, and E = C[b; δ]/(b² − s³) has normal form c + d b, with dim_k E = 72.

V = C² is a right C-module, and b acts by

(z₁, z₂)·b = (δ(z₁) + s z₂, s² z₁ + δ(z₂)).

Since δ(zc) = δ(z)c + zδ(c), we get (zc)b = (zb)c + zδ(c). Applying the formula twice gives (zb)b = (s³z₁ + 2sδz₂ + δ²z₁, …) = z s³. So V is a right E-module of dimension 72.

The maps ι(z₁, z₂) = (z₂, s z₁), r(z₁, z₂) = b z₁ + s z₂ and j(a) = v₂ a, together with the exact sequence 0 → V → V ⊕ E → V → 0 of Tang's (2.10) and the identity ι² = j r, are verified in Tang's Lemma 2.2 using only the relations above. We re-checked them. For example, r(zb) = r(z)b reduces to b² = s³ and bs = sb. Similarly, ι² = jr follows from v₂b = (s, 0). Tang's Lemma 2.3 (every map V → E is h_{c,f}, and it extends across i) compares b-coefficients only. It is constant-free.

## 3. The rank computation (generalizing Tang's Lemma 3.1)

Write W = End_C(V). An element F is the matrix [[u₁, u₃], [u₂, u₄]] acting by left multiplication, with u_i ∈ C. Let L(F) = R_b F + F R_b. A direct computation, in which the δ(u_i)·z terms cancel in pairs in characteristic 2, gives

L(F) = [[δu₁ + s u₂ + u₃ s², δu₃ + s u₄ + u₁ s], [s² u₁ + δu₂ + u₄ s², s² u₃ + δu₄ + u₂ s]].

This agrees with Tang's (3.1). Moreover End_E(V) = ker L.

**Coordinate operators** on left D-coordinate columns z = (z₀, …, z₁₁) in the basis e_i are as follows.

- Right multiplication by s is the D-linear R: (Rz)_{i+1} = z_i for 0 ≤ i ≤ 5; (Rz)₇ = z₆ + α z₁₁; (Rz)₉ = z₈; (Rz)₁₀ = z₉; (Rz)₁₁ = z₁₀; all other coordinates are zero.
- Right multiplication by s² is R²: (R²z)_{i+2} = z_i for 0 ≤ i ≤ 4; (R²z)₇ = z₅ + α z₁₀; (R²z)₁₀ = z₈; (R²z)₁₁ = z₉.
- δ is the D-linear T: (Tz)₆ = v z₈; (Tz)₇ = w z₉; (Tz)₁₁ = u z₈.
- Left multiplication by s is z ↦ R φ(z), with φ applied coordinatewise. This holds because s(d e_i) = φ(d) s e_i and s e_i = e_i s, including s·xs³ = xs⁴ = α s⁷.
- Left multiplication by s² is z ↦ R² φ²(z), because R φ(R) = R². The two differ only in coordinate 7, which R kills.

Write φ(X) for X with its constants replaced by their φ-images: α′ = φα, u′ = φu, v′ = φv, w′ = φw. Substitute u₁ = P, u₂ = φ²(Q), u₃ = U, u₄ = φ²(W′), and apply φ to the second and fourth equations. Then L(F) = 0 becomes the D-linear system

- (E1) T P + R Q + R² U = 0,
- (E2) φ(R²) P + φ(T) Q + φ(R²) W′ = 0,
- (E3) R P + T U + R W′ = 0,
- (E4) φ(R) Q + φ(R²) U + φ(T) W′ = 0.

This is Tang's matrix M of (3.3) and of his Sage code with general constants. (To lighten notation, write W for the vector W′ below.)

**Lemma 3.1.** If (α, u, v) is admissible, the solution space of (E1)–(E4) has D-dimension 25. Consequently dim_k End_E(V) = 75.

*Proof.* We list every coordinate equation; coordinates not listed are identically 0 = 0.

- (E1): Q₀ = 0; Q_i = U_{i−1} (1 ≤ i ≤ 4); [6] vP₈ + Q₅ + U₄ = 0; [7] wP₉ + Q₆ + αQ₁₁ + U₅ + αU₁₀ = 0; Q₈ = 0; Q₉ = U₈; [11] uP₈ + Q₁₀ + U₉ = 0.
- (E2): P_i = W_i (0 ≤ i ≤ 3); [6] P₄ + v′Q₈ + W₄ = 0; [7] P₅ + α′P₁₀ + w′Q₉ + W₅ + α′W₁₀ = 0; P₈ = W₈; [11] P₉ + u′Q₈ + W₉ = 0.
- (E3): P_i = W_i (0 ≤ i ≤ 4); [6] P₅ + vU₈ + W₅ = 0; [7] P₆ + αP₁₁ + wU₉ + W₆ + αW₁₁ = 0; P₈ = W₈; P₉ = W₉; [11] P₁₀ + uU₈ + W₁₀ = 0.
- (E4): Q₀ = 0; Q_i = U_{i−1} (1 ≤ i ≤ 4); [6] Q₅ + U₄ + v′W₈ = 0; [7] Q₆ + α′Q₁₁ + U₅ + α′U₁₀ + w′W₉ = 0; Q₈ = 0; Q₉ = U₈; [11] Q₁₀ + U₉ + u′W₈ = 0.

*Necessity.*

1. With P₈ = W₈, subtracting (E4)[11] from (E1)[11] gives (u + u′)P₈ = 0. So P₈ = W₈ = 0 by (A1).
2. The difference of (E1)[6] and (E4)[6] is (v + v′)P₈ = 0. By (A3) this is α times the previous equation, so it is dependent (this is the one dependency among the 24 distinct equations).
3. From (E3)[6] and (E3)[11], P₅ + W₅ = vU₈ and P₁₀ + W₁₀ = uU₈. Substituting into (E2)[7] together with Q₉ = U₈ gives (v + α′u + w′)U₈ = 0. Since w′ = u′α′ + v′, the coefficient is (v + v′) + α′(u + u′). By (A3) this equals (u + u′)(α + α′), which is nonzero by (A1) and (A2). So U₈ = Q₉ = 0, P₅ = W₅ and P₁₀ = W₁₀.
4. The difference of (E1)[7] and (E4)[7], using W₉ = P₉, is (w + w′)P₉ + (α + α′)(Q₁₁ + U₁₀) = 0. So Q₁₁ = U₁₀ + (α + α′)^{−1}(w + w′)P₉. Then (E1)[7] gives Q₆ = U₅ + wP₉ + α(Q₁₁ + U₁₀), and (E3)[7] gives P₆ = W₆ + α(P₁₁ + W₁₁) + wU₉.

The determined coordinates are the following 23:

- Q₀, …, Q₆, Q₈, Q₉, Q₁₀, Q₁₁ (11 coordinates);
- P₀, …, P₆, P₈, P₉, P₁₀ (10 coordinates);
- U₈ and W₈.

The remaining 25 coordinates are free: Q₇, P₇, P₁₁, U_i (i ≠ 8) and W_i (i ≠ 8).

*Sufficiency.* With these values every listed equation holds. (E1)[6] and (E4)[6] both read Q₅ = U₄. (E1)[11] and (E4)[11] both read Q₁₀ = U₉. (E2)[6], (E2)[11], the P = W equations and (E3)[9, 10] hold by construction. (E2)[7] holds because U₈ = Q₉ = 0 and P₅ + W₅ = P₁₀ + W₁₀ = 0. (E3)[6] and (E3)[11] read 0 = 0 for the same reason. (E1)[7] holds by the choice of Q₆. Given that, (E4)[7] is equivalent to the difference equation of step 4. (E3)[7] holds by the choice of P₆.

So dim_D ker = 25. The coordinate change is a k-linear bijection, so dim_k End_E(V) = 3·25 = 75. ∎

For D = F₈ the 23 determined coordinates coincide with Tang's list (3.4): a ↔ P, b ↔ Q, c ↔ U, d ↔ W′.

## 4. The stable endomorphism ring

**Proposition 4.1.** For admissible (α, u, v), the stable endomorphism ring of V is

End‾_E(V) ≅ R(D, φ²) := D[t; φ²]/(t²), with t d = φ²(d) t.

Here t is represented by ι, and d ∈ D by ψ(d)(z₁, z₂) = (φ(d)z₁, d z₂).

*Proof.* Tang's proof of Proposition 3.2 goes through verbatim. We record the constant-free inputs:

- P(V, V) = im L. This uses Lemma 2.3 and (3.7).
- L² = 0. This holds because R_b² = s³ is central and the characteristic is 2.
- dim_k W = 4·36 = 144.

So dim_k P(V, V) = 144 − 75 = 69 and dim_k End‾(V) = 75 − 69 = 6.

ψ(d) is E-linear. It is C-linear, and R_b ψ(d)(z) = (φ(d)(δz₁ + s z₂), d(s²z₁ + δz₂)), because s d = φ(d)s and s²φ(d) = d s². Also ι ψ(d)(z) = (d z₂, φ²(d) s z₁) = ψ(φ²(d)) ι(z). The entries of L(F) have no e₀-coordinate: δ(C) ⊆ span(e₆, e₇, e₁₁), and s·C, C·s ⊆ span(e₁, …, e₁₁). The second column of ψ(d) + ιψ(e) has constant coordinates (e, d). Hence the 6-dimensional space ψ(D) + ιψ(D) meets P(V, V) = im L trivially and maps isomorphically onto End‾(V). Finally ι² = jr factors through E. ∎

Since φ² generates Gal(D/k), the twist is nontrivial. This is forced by the twist law of the PeriodicDualNumberObjectsAreGaloisTwisted package.

## 5. The counterexample over k

**Theorem 5.1.** Let k be a field of characteristic 2 with a cyclic cubic extension D, and let (α, u, v) be admissible. Tang's §§4–5 construction, applied to (E, V) above, gives a finite-dimensional k-algebra A with gl.dim A < ∞ and a simple right A-module L with

End_A(L) ≅ D, dim_k L = 3, Ext¹_A(L, L) ≠ 0.

So the no loop and strong no loop conjectures fail over k.

*Proof.* Tang's Lemma 4.1 (Hom‾(V, X) is free over R) and Lemma 4.2 (approximations) use only the following:

- the exact sequence (2.10);
- the extension property of Lemma 2.3;
- R ≅ D[t; τ]/(t²) with D a field and τ an automorphism, so that T is τ^{−1}-semilinear.

All of these hold here. Iyama's completion theorem (O. Iyama, PAMS 131, 2003, §2.2) holds for any finite-dimensional algebra over a field. Tang's remark that the construction is a finite test over F₂ is only algorithmic and plays no role in existence.

Lemma 5.1 (the tilting complex T = E[0] ⊕ V[0] ⊕ C_f, and gl.dim A < ∞ via Rickard) and Lemma 5.2 (A/A(1−e)A ≅ R) are field-free. The final step of Tang's Theorem 1.1 then applies. It inflates the nonsplit sequence 0 → D → R → D → 0 along A ↠ R, which gives L = D with End_A(L) = D, dim_k L = [D : k] = 3, and Ext¹_A(L, L) ≠ 0. ∎

## 6. Descent to subfields and the Galois-theoretic criterion

**Lemma 6.1 (restriction of scalars).** Let K′/K be a finite field extension. A counterexample (A′, L′) over K′ is a counterexample over K.

*Proof.* A′ is a finite-dimensional K-algebra. Modules, Ext groups, projective dimensions and simplicity do not depend on the base field. ∎

**Lemma 6.2.** For a field k with absolute Galois group G_k, the following are equivalent:

- (a) 3 divides the supernatural order of G_k;
- (b) some finite separable extension k′/k has a cyclic Galois extension of degree 3.

*Proof.* (b) ⇒ (a): G_{k′} is open in G_k and surjects onto ℤ/3.

(a) ⇒ (b): Let P be a 3-Sylow subgroup of G_k. Then P ≠ 1. A nontrivial pro-3 group has an open normal subgroup N with P/N ≅ ℤ/3. Open subgroups of the closed subgroup P are of the form P ∩ U with U open in G_k, so choose an open normal U ◁ G_k with P ∩ U ⊆ N. Then H = PU is open in G_k, and H ↠ H/U ≅ P/(P ∩ U) ↠ P/N ≅ ℤ/3. The fixed field k′ of H is finite separable over k, and the fixed field of the kernel of H ↠ ℤ/3 is a cyclic cubic extension of k′. ∎

**Corollary 6.3.** Strong no loop and no loop fail over every field k of characteristic 2 whose absolute Galois group has order divisible by 3. In particular they fail over:

- every finite field F_{2^m} (it has the cyclic cubic extension F_{2^{3m}}), including F₆₄, F₄ and F₈;
- every field of characteristic 2 that is finitely generated and transcendental over its prime field, or over F̄₂ (for example F̄₂(t), via the Kummer extension F̄₂(t^{1/3}));
- F₂((t)) and every local or global field of characteristic 2.

*Proof.* Theorem 5.1 over k′, then Lemma 6.1 for k′/k, then Lemma 6.2. For F̄₂(t), the cube roots of unity lie in F̄₂ and t is not a cube, so F̄₂(t^{1/3}) is cyclic cubic. ∎

**Remark 6.4 (what is not covered).**

- Characteristic ≠ 2. The construction uses characteristic 2 three times: δ² is a derivation, b² is central, and the signs in L(F).
- Characteristic-2 fields whose absolute Galois group has order prime to 3. Examples are separably closed fields, and the field ⋃_{m odd} F_{2^m}, whose Galois group is ℤ₂. That field contains F₈ but has no cyclic cubic extension in any finite layer.
- For such fields, the twist law of NoLoopsOnlyInGaloisTwistedComponents still allows counterexamples with a 2-power twist (End field of 2-power degree). None is known.
