# The dual-number cube: a product gadget, a visibility criterion, and residue obstructions

**Verdict.** Decidability of the dual-number cube remains OPEN. No undecidability proof was found. New exact results: (i) the full ring product of Z[ε] is definable on free vertices (content-restricted); (ii) a new sufficient condition for c.e.-completeness, VIS ("a hidden scalar part can be copied to a register without fixing its residue"), complementary to the earlier EQ criterion; (iii) a residue calculus showing exactly why straight-line simulations of Diophantine equations in the hidden layer fail, with a sharp numerical counterexample; (iv) a list of exact kills for the natural codings.

---

## 0. Conventions

A vector x = (n_x, b_x) ∈ Z² is identified with n_x + b_x ε ∈ Z[ε], ε² = 0. With ℓ(n + bε) = b,

T(x, y, z) = ℓ(xyz) = n_x n_y b_z + n_x b_y n_z + b_x n_y n_z.

Write H(u, v) = ℓ(uv) = n_u b_v + b_u n_v, det(u, v) = n_u b_v − b_u n_v, c(v) = gcd(n_v, b_v) (content), and for n_v ≠ 0 the residue ρ(v) = b_v mod n_v and θ(v) = b_v / n_v ∈ Q (slope; its class mod 1 carries the residue).

Pins and restrictions to affine lines are free (frame lemma of `OneValuePairingExtensions`). With π = (1, 0) pinned in the third slot, T(x, y, π) = H(x, y): a *det-edge* with label T. An *n-register* is a vertex on a line {(s, μ)}, μ ≠ 0 fixed; a *b-register* is a vertex on {(ν, t)}, ν ≠ 0 fixed. A *unit twist* is v ↦ v(1 + kε) = (n_v, b_v + k n_v). A *frame* is a rigid 2 × 2 block (unimodular label matrix) of the hidden-layer lemma; *frame addition* means three slot-3 vertices z₁, z₂, z₃ = z₁ + z₂ of one frame. A *gadget* is an instance with distinguished vertices; the relation it defines is the projection of its solution set. Gadgets compose by sharing distinguished vertices, with disjoint auxiliary vertices.

---

## 1. Check of the hidden-layer facts

**Status: Sections 1–3 of the hidden-layer note (`HiddenDeterminantLayer.md`) are CORRECT; two sentences of its Section 4 are unproved heuristics.**

Matrix form of the rigid block. Let Y (rows y_i) and Z (rows z_j) be 2 × 2 integer matrices in (n, b) coordinates and J = [[0,1],[1,0]]. The four det-edges say Y J Zᵀ = Λ. If det Λ = ±1 then det Y · det Z = ∓1, so Y, Z ∈ GL₂(Z); the n-column (p, q) of Z is primitive, every primitive column occurs, and Y = Λ (Zᵀ)⁻¹ J. Writing Z = [[p, r],[q, s′]] with D = ps′ − qr = ±1,

Y = D⁻¹ Λ [[−q, s′],[p, −r]], so n_{y_i} = D⁻¹(λ_{i2} p − λ_{i1} q),

as stated. A further slot-3 vertex with prescribed pairings c against y₁, y₂ is z = Zᵀ Λ⁻¹ c, an integer combination of z₁, z₂ (any vector of Z² in that basis); a further slot-2 vertex is an integer combination of the dual basis. The pairing of a slot-2 vertex with scalar form ℓ and a slot-3 vertex with scalar form m is ±det(ℓ, m), confirming the split-form theorem. The remaining freedom (r, s′) ↦ (r, s′) + k(p, q) acts as the unit twist by +k on slot 3 and −k on slot 2 and preserves all pairings. Chains (continuants), shared vertices (q′ ≡ ±q mod p) and equal-product ties were re-derived and agree. The worked checks with Λ = [[1,1],[1,2]] were recomputed.

Section 4 states that a scalar part is visible "only if" it has a partner of scalar part ±1 and that two visible values "can never" be added or multiplied thickly. Neither is proved there, and the second is exactly the open question. Sections 4–6 below prove specific instances (Lemmas 6.1, 6.2, Proposition 4) and isolate the general statement as the relation VIS (Section 4).

---

## 2. The ring product of Z[ε] is definable

**Theorem 1 (product gadget). PROVED.** Fix an integer c ≠ 0. The relation

PROD_c = { (w, y, z) ∈ (Z²)³ : w = yz in Z[ε] and c(w) | c }

(y in slot 2, z in slot 3, w in slot 2) is defined by the following gadget. Free vertices x₁, x₂ (slot 1), v (slot 2); π = (1, 0) pinned in slot 3; constraints

(1) T(x₁, w, π) = c, (2) T(x₂, w, π) = 0, (3) T(x₁, y, z) = c, (4) T(x₂, y, z) = 0, (5) T(x₂, v, π) = 1.

*Proof.* (1),(2),(5) read H(x₁, w) = c, H(x₂, w) = 0, H(x₂, v) = 1, and (3),(4) read H(x₁, yz) = c, H(x₂, yz) = 0 because T(x, y, z) = ℓ(x · yz) = H(x, yz).

(⇒) By (5), x₂ ≠ 0. By (1), x₁ ≠ 0. If x₂ = κx₁ with κ ∈ Q, then κ ≠ 0 and H(x₂, w) = κc ≠ 0, contradicting (2). So x₁, x₂ are linearly independent, H(x_i, w − yz) = 0 for i = 1, 2, and nondegeneracy of H gives w = yz. Also c(w) | H(x₁, w) = c.

(⇐) Let w = yz with c(w) = g | c, w = g w₀. The functional H(·, w₀) has coprime coefficients (b_{w₀}, n_{w₀}), so some x₁ has H(x₁, w₀) = c/g, i.e. H(x₁, w) = c. Put x₂ = (n_{w₀}, −b_{w₀}): it is primitive and H(x₂, w) = 0. Since x₂ is primitive, H(x₂, ·) has coprime coefficients and some v has H(x₂, v) = 1. Constraints (3),(4) follow from yz = w. ∎

*Check.* y = (2, 1), z = (3, 1): yz = (6, 2·1 + 1·3) = (6, 5), c = 1. x₂ = (6, −5): H(x₂, w) = 6·5 − 5·6 = 0. x₁ = (−1, 1): H(x₁, w) = −5 + 6 = 1. v = (1, 1): H(x₂, v) = 6 − 5 = 1. Then T(x₁, y, z) = H(x₁, (6,5)) = 1 and T(x₂, y, z) = 0.

**Corollary 1.1 (term equalities). PROVED.** Call a *term* either a vertex A (slot 2 or 3, paired through π) or a product A = yz (y slot 2, z slot 3). For two terms A, B the relation "A = B as vectors and c(A) | c" is definable: use (1)–(5) with (1),(2) for A and (3),(4) for B. In particular: copies of a primitive free vertex across slots; vector equality yz = y′z′ of two products; and the product reader of the hidden-layer note (`HiddenDeterminantLayer.md`) is the special case w = (s, μ) of an n-register. The scalar equal-product tie p₁q₁ = p₂q₂ of that note is in fact a vector equality, since both products have ε-part equal to the common det-label.

*Remark.* Theorem 1 uses nonzero labels on hyperedges with three scalar-varying vertices, so it lies outside the decidable fragment F1 of `NonsplitCubePairings`. It gives the multiplicative monoid of Z[ε] on free vertices (content-restricted), in which scalar parts multiply and slopes add: n(yz) = n_y n_z, θ(yz) = θ(y) + θ(z) exactly in Q.

---

## 3. Linearity in the ε-parts

**Proposition 2. PROVED.**
(a) For fixed scalar parts, every constraint of an instance is linear in the ε-parts b_v (T is linear in (b_x, b_y, b_z)). Hence PAIR(T) is equivalent to: does there exist n ∈ Z^V such that the integer linear system A(n) b = c(n) is solvable, where every entry of A(n) is 0 or a product n_u n_v, and line restrictions contribute affine rows.
(b) On every hyperedge (x, y, z) with label c: n_x n_y b_z ≡ c (mod n_z). For a det-edge with label λ: n_u b_v ≡ λ (mod n_v).

*Proof.* (a) is read off the formula. (b): T − n_x n_y b_z = n_z(n_x b_y + b_x n_y). ∎

Consequence: the residue of a vertex is a function of the scalar parts of its hyperedge partners. All arithmetic information carried by ε-parts beyond residues sits in a linear system over Z whose coefficients are scalar-part products.

---

## 4. A new criterion: making a hidden scalar part visible

Define

- **VIS** = { (s, v) : v ∈ Z² primitive, n_v = s }, between the value s of an n-register and a free vertex v (no condition on b_v);
- **EQN** = { (v, v′) : n_v = n_{v′} } between two free primitive vertices.

Restricting v′ to an n-register line turns an EQN gadget into a VIS gadget.

**Lemma 4.1 (coprime addition generates addition). PROVED.** Let A = {(x, w, x + w) : gcd(x, w) = 1} on registers, with unary affine maps available. Then {(x, y, x + y)} is existentially definable: z = x + y ⟺ ∃ w, u, S: A(x, w, u) ∧ A(u, y, S) ∧ A(S, −w, z).

*Proof.* Soundness is clear. For completeness we need w with gcd(x, w) = 1, gcd(x + w, y) = 1, gcd(x + y, w) = 1 (the last equals gcd(S, −w)). For each prime ℓ the forbidden residues of w mod ℓ are: 0 if ℓ | x or ℓ | x + y; −x if ℓ | y. For ℓ ≥ 3 at most two residues are forbidden. For ℓ = 2: if y is even and x even, only 0 is forbidden; if y is even and x odd, only 1 (= −x) is forbidden (x + y odd); if y is odd, at most 0 is forbidden. Only primes dividing xy(x + y) impose conditions (if xy(x+y) = 0 take the conditions from the nonzero entries; w = ±1 handles x = 0), so CRT gives w. ∎

**Theorem 3 (VIS criterion). PROVED (given the squaring gadget and affine register maps of `NonsplitCubePairings`).** If VIS (or EQN) is defined by some gadget, then PAIR(T) for the dual-number cube is c.e.-complete.

*Proof.* Take a frame with Λ = I and its slot-3 vertices z₁, z₂, z₃ = z₁ + z₂ (z₃ has pairings (1, 1) with the dual basis). Its scalar parts are (p, q, p + q) for an arbitrary coprime pair (p, q), and the b-parts are free up to the frame condition. Attach VIS gadgets to z₁, z₂, z₃ with registers s₁, s₂, s₃. Since VIS imposes nothing on b, the registers take exactly the values {(p, q, p + q) : gcd(p, q) = 1}: the relation A of Lemma 4.1. By Lemma 4.1 addition on registers is definable. The squaring gadget gives w = s² − s + c for all s, so s² = w + s − c is definable, and 2z = (x + y)² − x² − y² defines multiplication. By the Davis–Putnam–Robinson–Matiyasevich theorem, solvability of such instances is c.e.-hard; PAIR(T) is c.e. ∎

*Remarks.* (1) VIS is the precise negation of the hidden-layer "invisibility" heuristic; Theorem 3 says that refuting invisibility for a single vertex settles the problem. (2) The frame also gives the product reader pq for visible coprime p, q, so VIS gives coprime multiplication directly as well. (3) Only primitive v are needed, and only unit residues b_v mod n_v occur in frames, so a gadget defining VIS on primitive vertices suffices.

---

## 5. Residue calculus and the pinning obstruction

**Proposition 4. PROVED.**
(a) Unit twists preserve ρ.
(b) Products: θ(yz) = θ(y) + θ(z) in Q. If gcd(n_y, n_z) = 1, θ(y) mod 1 and θ(z) mod 1 are determined by θ(yz) mod 1 (CRT decomposition of Q/Z by denominators).
(c) Frame addition w = u + v with det(u, v) = d (|d| = 1 in a frame): ρ(u) ≡ −d n_v⁻¹ (mod n_u), ρ(v) ≡ d n_u⁻¹ (mod n_v), ρ(w) ≡ d n_u⁻¹ (mod n_w).
(d) Constant multipliers: if vz = v′z′ with n_z = n_{z′} = m, then n_v = n_{v′} and θ(v) − θ(v′) ∈ (1/m)Z; if gcd(m, n_v) = 1 then ρ(v) = ρ(v′).

*Proof.* (a) b + kn ≡ b. (b) (n_y b_z + b_y n_z)/(n_y n_z) = b_z/n_z + b_y/n_y. (c) Reduce n_u b_v − b_u n_v = d modulo n_u and modulo n_v; det(u, w) = det(u, v) = d gives the third. (d) Scalar parts give n_v = n_{v′} =: n; ε-parts give m(b_v − b_{v′}) = n(b_{z′} − b_z), so n/gcd(m,n) divides b_v − b_{v′}. ∎

**Corollary 5 (exact obstruction to straight-line simulation). PROVED.** Let X be a vertex, U = XY and U′ = XZ products (Theorem 1, any unit twists inserted), and let U and U′ be summands in frame additions with partners V and V′ and determinants d, d′. If n_X is coprime to n_Y n_Z n_V n_{V′}, then

d n_{V′} n_Z ≡ d′ n_V n_Y (mod n_X).

Likewise, if w = u + v (det d) is reused as a summand with partner v′ (det d′), then d n_{v′} ≡ −d′ n_u (mod n_w). Constant multipliers (Prop. 4(d)) only divide the modulus by a bounded factor.

*Proof.* From (c), ρ(U) ≡ −d n_V⁻¹ (mod n_U); from the product formula b_U ≡ b_X n_Y (mod n_X); hence b_X ≡ −d (n_V n_Y)⁻¹ (mod n_X). The same with U′ gives the second value of b_X; equate. The second statement compares the two values of ρ(w) from (c). ∎

*Sharp instance.* A vertex X with n_X = 7 cannot be a summand both with a partner of scalar part 1 and with a partner of scalar part 2, whatever the signs d, d′ ∈ {±1}: the first forces b_X ≡ ±1, the second 2b_X ≡ ±1, i.e. b_X ≡ ±3 (mod 7).

*Meaning.* Encoding a polynomial equation by representing each variable as one hidden vertex, products by Theorem 1 and sums by frame additions, adds the congruences of Corollary 5 to the equation and so loses solutions. A residue-free copy (EQN) removes every such congruence: if each intermediate value is copied to a fresh vertex before reuse, each vertex receives at most one residue determination, and the linear system of Proposition 2(a) is solvable. EQN is therefore exactly the missing piece of the hidden-layer simulation, which is why Theorem 3 is phrased with it.

---

## 6. Exact kills of natural codings

**Lemma 6.1 (two visible vertices in one frame). PROVED.** If two independent vertices of a frame lie on lines with nonzero ε-direction coefficient (b affine in n, slopes κ₁, κ₂ rational), then (p, q) lies in a finite set together with at most two lines.
*Proof.* The lines give r = (γ₁ − α₁ p)/β₁-type expressions; after a basis change, r and s′ are affine in p and q respectively, and ps′ − qr = ±1 becomes Apq + Bp + Cq = D. If A ≠ 0 then (Ap + C)(Aq + B) = AD + BC: finitely many points, or p or q fixed if the right side vanishes. If A = 0 it is a line. ∎

**Lemma 6.2 (visible products are thin). PROVED.** For registers y = (s, μ), z = (t, ν), the product w = yz = (st, sν + μt). If w lies on an n-register line, then νs + μt is constant (a line). If w is det-joined with label λ to any vertex of scalar part ±1, then b_w ≡ ±λ (mod st), so s | μt ∓ λ and t | νs ∓ λ: every fibre over a fixed s or a fixed t is finite, except over at most two values.

**Lemma 6.3 (one frame gives no thick binary relation). PROVED.** For a frame with readers Q_i(p, q) = ℓ_i m_i (split forms), each pair (Q_i, Q_j) takes O(N log N) values in [−N, N]².
*Proof.* If Q_i, Q_j share no linear factor, {|Q_i|, |Q_j| ≤ N} is √N times a compact region, with O(N) lattice points. If they share ℓ, with u = ℓ(p, q) ≠ 0 the remaining condition bounds ‖(p, q)‖ by O(N/|u|) on the line ℓ = u, giving O(N/|u|) points; summing over |u| ≤ N gives O(N log N). On ℓ = 0 there are at most two primitive points. ∎
So thickness can only come from interaction of several frames.

**Lemma 6.4 (no copy by direct ties between two frames). PROVED.** Let f(p, q) = g(p′, q′) be any tie between readers of two frames. It cannot hold on a set containing {p = p′} × (infinitely many q) × (infinitely many q′) for infinitely many p: a split form ℓm with ℓ, m non-proportional is a nonconstant polynomial in q for every p ≠ 0 (its q²-coefficient is ℓ_q m_q, and if ℓ ∝ p its q-coefficient is a nonzero multiple of p). Hence a VIS/EQN gadget built from reader ties needs at least three frames or further vertices.

**Lemma 6.5 (one shared tester). PROVED.** For vectors A ≠ B: ∃ x ∈ Z² with H(x, A) = H(x, B) = 1 ⟺ det(A, B) = ±c(A − B). (x must be a multiple of (n_D, −b_D)/c(D), D = A − B, and then H(x, A) = k det(A, B)/c(D).) Comparisons through one free tester are therefore thin; e.g. A = (s, μ), B = (1, t) gives st − μ = ±gcd(s − 1, μ − t). This kills EQ through a single shared vertex.

**Lemma 6.6 (successor on hidden vertices). PROVED.** Frame addition of v and the constant (1, 0) requires det(v, (1, 0)) = −b_v = ±1, i.e. v is an n-register. A tester-frame version with x₁, x₂ on n-register lines forces v to be determined by two registers and is thin by the two-register bound. So the Robinson route (multiplication plus successor) cannot run on hidden values with the present tools.

**Lemma 6.7 (slope registers in frames). PROVED.** A frame containing a b-register (1, t) as a basis vector is the t-twist of the frame [[1, q],[0, ±1]]; every vertex is (n, tn ± a₂). So inserting slope registers into the hidden layer only twists it, and EQ cannot be obtained this way.

**Lemma 6.8 (products of registers). PROVED.** Any vertex obtained from n-registers (s_i, μ_i) and b-registers (1, t_j) by Theorem 1 is (Π s_i, Π s_i · (Σ μ_i/s_i + Σ t_j)). A line condition αn + βb = γ on it reads Π s_i (α + β Σ μ_i/s_i + β Σ t_j) = γ. In particular the vertex (s, s² + 1), which with Corollary 1.1 would give EQ through (s, 1)(1, t) = (s, s² + 1), is not of this form (its slope s + 1/s has the wrong shape), and for k = 1, 2 registers a direct size check shows the solution set of one such condition meets the diagonal t = s in a finite set.

---

## 7. Partial result: hidden squares

**Proposition 6. PROVED.** The set of frame parameters {(P, Q) : PQ is an odd perfect square} = {ε(a², b²) : ε = ±1, a, b odd coprime} is definable.
*Proof.* Frame F₁ with odd parameters (p, q) and reader R₁ = pq (odd values are an affine image of a register); the squaring gadget gives u ↦ u² on odd u, so S = R₁² is a register. Frame F₂ with reader R₂ = PQ; tie S = R₂. Coprime P, Q with PQ = (pq)² are ε-squares. Conversely take (p, q) = (a, b). ∎

**Lemma 6.9 (the square tie cannot be sharpened). PROVED.** The tie only says ab = ±pq; the factorisation of pq into the coprime pair (a, b) is unconstrained. A second tie of a squared reader (ℓm)² of F₁ with a reader of F₂ is possible identically only if (ℓm)² = (αp² + βq²)(γp² + δq²) with αδ − βγ ≠ 0, and this forces ℓm ∝ pq.
*Proof.* The right side is invariant under p ↦ −p, so the two roots of ℓm in P¹ form a set invariant under r ↦ −r. Either both lie in {0, ∞}, so ℓm ∝ pq, or they are ±r with r ∉ {0, ∞}, so (ℓm)² ∝ (P − r²Q)², and unique factorisation of binary quadratic forms forces proportional factors, i.e. αδ − βγ = 0. ∎
So "hidden squaring" of a prescribed value is not obtained; only "both frame parameters are squares".

---

## ESTABLISHED

1. Hidden-layer Sections 1–3 verified (matrix form Y J Zᵀ = Λ); Section 4's general claims are unproved heuristics.
2. Theorem 1: the Z[ε] product w = yz is definable on free vertices with c(w) | c (c ≠ 0 fixed); term equalities (Corollary 1.1).
3. Proposition 2: ε-linearity; residue determined by partners' scalar parts on every hyperedge.
4. Theorem 3: VIS (equivalently EQN on primitive vertices restricted to a register) ⇒ c.e.-complete; Lemma 4.1 (coprime addition generates addition).
5. Proposition 4 and Corollary 5: residue calculus; exact congruence side conditions for straight-line hidden-layer simulation; sharp instance n_X = 7.
6. Proposition 6: frames with both parameters ± squares are definable.

## KILLED

- Two visible vertices in one frame (Lemma 6.1): finitely many points and lines.
- Making a product of two registers visible (Lemma 6.2): thin.
- Thick binary relations from one frame (Lemma 6.3): O(N log N).
- Copying a scalar part by direct reader ties between two frames (Lemma 6.4).
- EQ by one shared tester vertex (Lemma 6.5).
- Successor on hidden values; Robinson route on hidden values (Lemma 6.6).
- Slope registers inside frames (Lemma 6.7).
- EQ from products of registers with line conditions via (s, s² + 1) (Lemma 6.8).
- Naive DPRM simulation in the hidden layer with products and frame additions (Corollary 5).
- Hidden squaring of a prescribed value by square ties (Lemma 6.9).
- Fallback targets: no reduction from a named open problem and no lower bound above NP was found. The slope sort is additive (slopes add under products) but ε-parts never multiply, so H10 over Q is not reached this way.

## SURVIVES

- VIS / EQN: is there any gadget copying a scalar part to a register (or to another free vertex) without fixing its residue? By Theorem 3 a yes settles undecidability; by Corollary 5 a no blocks every straight-line hidden-layer simulation.
- The existential theory of the multiplicative monoid of Z[ε] with content restriction, line predicates and unimodular frames (the structure generated by Theorem 1 and the hidden layer). Its decidability is open and it contains the open core.
- Multi-frame configurations (three or more frames tied by readers), the only remaining source of thick relations by Lemmas 6.3 and 6.4.
- Hidden squares (Proposition 6): sums a² + b² appear as hidden linear forms; no use found yet.

## NEXT

1. Attack EQN with three frames F, G, K and reader ties, using Proposition 2(b) as bookkeeping: the residue of the copied vertex must be stored in scalar parts of its partners modulo n_v. Either build it or find an invariant (e.g. ℓ-adic, for primes ℓ | n_v) that every gadget preserves.
2. Formulate a "residue conservation" conjecture strong enough to imply decidability through Proposition 2(a): solvability of A(n)b = c(n) is a Boolean combination of polynomial identities and gcd conditions in n.
3. Decide whether Theorem 1 plus frames defines anything thick and functional on registers (a relation u = F(s, t) on a set of positive density).

## Weakest steps

1. Theorem 3 depends on the earlier squaring gadget w = s² − s + c and unary affine register maps; both were checked by expansion in `NonsplitCubePairings`, not re-derived here.
2. Lemma 6.8's final clause (k ≤ 2) is a size argument done by hand only for the stated shapes; the general statement for many registers is not proved.
3. Lemma 6.3 uses lattice-point counts in scaled regions without explicit constants.
4. Novelty: checked against the hidden-layer note (`HiddenDeterminantLayer.md`) and the `NonsplitCubePairings` results only; no literature search for Theorem 1 or Theorem 3 (both are elementary and may be folklore in the form of ring structure of Z[ε]).
