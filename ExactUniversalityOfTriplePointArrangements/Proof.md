# Exact universality of triple-point arrangements — proofs

Status: informal, not independently audited. K is an infinite field of any characteristic unless stated otherwise.

## 0. Objects and the duality dictionary

**Partial Steiner triple systems.** A *PSTS* is a pair (E, T) with E finite and T a set of 3-subsets of E (*triples*) such that two distinct triples share at most one element.

**Exact realisation.** An exact realisation of (E, T) over K is a map p: E → P²(K) such that
- p is injective, and
- for every 3-subset {a, b, c} ⊆ E: p(a), p(b), p(c) are collinear ⟺ {a, b, c} ∈ T.

Equivalently, p realises the simple rank-3 matroid on E whose non-trivial lines are exactly the triples (every line has at most 3 points). In an exact realisation **no four points are collinear**: four collinear points would make all four of their 3-subsets triples, and two of those share two elements. Conversely, a point set with no four collinear and no repeated point *is* an exact realisation of the PSTS of its collinear triples. So exact realisability of PSTS is literally the realisability problem for point configurations with no four collinear points.

**Dual form.** Projective duality sends points to lines and collinearity to concurrence. An exact realisation of (E, T) is the same as an arrangement 𝒜 = {ℓ_e : e ∈ E} of |E| distinct lines in which three lines are concurrent iff their indices form a triple, and no four lines are concurrent. So 𝒜 has **only double and triple points**, and its intersection lattice L(𝒜) is (E, T) (rank-2 flats: the triples, plus every pair contained in no triple). Thus:

> deciding whether a PSTS is exactly realisable over K = deciding whether a given combinatorial lattice is the intersection lattice of a line arrangement over K with only double and triple points.

Below we work on the point side.

**Faithful versus exact.** DesarguesForcingAndTheConcurrenceWallAtThree (Thm A) treats *faithful* realisations: the declared lines must carry exactly their declared points, but undeclared triples may be collinear, and its hard instances force undeclared lines with arbitrarily many points. Exactness forbids this. Neither problem trivially reduces to the other (§7).

## 1. Coordinates, rungs and the three soundness lemmas

Every construction below contains three distinguished elements V, H, D with {V, H, D} ∈ T, and every other triple contains exactly one *centre*: one of V, H, D, or one of further distinguished elements O_1, O_2, … (homothety centres). All other elements are *ordinary*.

**Normalisation.** Let p be an exact realisation. V, H, D are distinct and collinear; call their line ℓ∞. No other element lies on ℓ∞: if p(e) ∈ ℓ∞ for e ∉ {V, H, D}, then {V, H, e} is collinear but not a triple. Choose coordinates with ℓ∞ the line at infinity and V = [0:1:0], H = [1:0:0], D = [1:1:0]. Every other point is affine, p(e) = (x_e, y_e). Define the three *pencil coordinates*

  κ_V(x, y) = x,  κ_H(x, y) = y,  κ_D(x, y) = y − x.

For Z ∈ {V, H, D}, an affine point P lies on the line joining Z to an affine point Q iff κ_Z(P) = κ_Z(Q). We call this line the *Z-line* of Q (vertical, horizontal, diagonal).

**Rungs.** A *rung* is an ordered pair R = (R⁻, R⁺) of ordinary elements with {V, R⁻, R⁺} ∈ T. In a realisation, R⁻ and R⁺ lie on one vertical line, and we define the *length*

  λ(R) = y(R⁺) − y(R⁻) = κ_H(R⁺) − κ_H(R⁻) = κ_D(R⁺) − κ_D(R⁻) ≠ 0

(the last two agree because x(R⁺) = x(R⁻); it is nonzero because the points are distinct). One rung U₀ is the *unit*, and the *value* of R is v(R) = λ(R)/λ(U₀) ∈ K*. Values are invariant under the stabiliser of (V, H, D) in PGL₃(K), which is the group of maps (x, y) ↦ (cx + a, cy + b).

**Lemma 1.1 (translation).** Let π ∈ {H, D} and let R, R′ be rungs with {π, R⁻, R′⁻}, {π, R⁺, R′⁺} ∈ T. Then λ(R′) = λ(R).

*Proof.* κ_π(R′^±) = κ_π(R^±), and λ = κ_π(·⁺) − κ_π(·⁻) for both rungs. ∎

**Lemma 1.2 (addition).** Let π ∈ {H, D} and let R₁, R₂, R₃ be rungs with {π, R₁⁺, R₂⁻}, {π, R₁⁻, R₃⁻}, {π, R₂⁺, R₃⁺} ∈ T. Then λ(R₃) = λ(R₁) + λ(R₂).

*Proof.* λ(R₃) = κ_π(R₂⁺) − κ_π(R₁⁻) = [κ_π(R₂⁺) − κ_π(R₂⁻)] + [κ_π(R₁⁺) − κ_π(R₁⁻)], using κ_π(R₂⁻) = κ_π(R₁⁺). ∎

**Lemma 1.3 (homothety).** Let O be a centre, π ∈ {H, D}, and let R, S, R′, S′ be rungs. Fix endpoints R^ε of R and S^δ of S (ε, δ ∈ {−, +}) with {π, R^ε, S^δ} ∈ T and {π, R′^ε, S′^δ} ∈ T, and suppose {O, Z, Z′} ∈ T for each of the four pairs (Z, Z′) = (R^±, R′^±), (S^±, S′^±). In an exact realisation there is c ∈ K ∖ {0, 1} with

  λ(R′) = c·λ(R),  λ(S′) = c·λ(S).

*Proof.* O is affine (else {V, H, O} would be collinear). The triples {O, R^ε, S^δ}, {O, R⁻, R⁺} and {O, S⁻, S⁺} are not in T, so they are not collinear. Since O, R^ε, R′^ε are collinear and R′^ε ∉ {O, R^ε}, we have R′^ε = O + c(R^ε − O) with c ≠ 0, 1. Let h be the homothety with centre O and ratio c. It maps the π-line of R^ε (which contains S^δ) to the π-line of R′^ε, because homotheties fix ℓ∞ pointwise. That line is not the line O S^δ: otherwise O, R^ε and S^δ would be collinear. So the π-line of R′^ε meets O S^δ in exactly one point. That point is h(S^δ), and also S′^δ, so S′^δ = h(S^δ). In the same way R′^{−ε} lies on the vertical line through R′^ε and on the line O R^{−ε}. These lines are distinct, since O is not on the vertical line of R. So R′^{−ε} = h(R^{−ε}), and likewise S′^{−δ} = h(S^{−δ}). Homotheties multiply y-differences on verticals by c. ∎

Lemmas 1.1–1.3 use only the declared collinearities, distinctness, and the non-collinearity of the undeclared triples named in the proofs. Exactness supplies all of these at once.

## 2. Steps, slots and gadgets

**Slots.** Every ordinary element e has two *slots*, H and D. Using slot π at e means putting e into one triple {π, e, f}. The **slot discipline** is that every slot is used at most once, and every vertical {V, e, f} is the rung containing e. Under the discipline, every triple is either {V, H, D} or {Z, e, f} with Z a centre and e, f ordinary. Two triples sharing two elements would need an element with a used-twice slot, or two ordinary elements joined through two different centres; no gadget below produces either. So the triple system is a PSTS.

A rung R has four slots: π⁻ (slot π at R⁻) and π⁺. A *π-pair* means both π⁻ and π⁺. A *single* means any one free slot.

**Placement steps.** These are used in the completeness proof, but the combinatorics is defined with them. Values written next to a new rung are the intended values.

- (S1) *Free rung:* a new rung R with R⁻ anywhere and R⁺ = R⁻ + (0, v). Parameters: R⁻ ∈ A².
- (S2) *Anchored rung:* a new rung R with {π, A, R⁻} ∈ T for an old element A whose π-slot is free, so R⁻ = A + t·e_π (e_H = (1,0), e_D = (1,1)) and R⁺ = R⁻ + (0, v). Parameter: t.
- (S3) *Homothety:* a new centre O and the images of two old rungs R, S that are joined by a π-triple {π, R^ε, S^δ}. New triples: {O, Z, h(Z)} for the four points, the verticals of h(R) and h(S), and {π, h(R^ε), h(S^δ)}. Parameters: O ∈ A² and the ratio c (which may be forced).
- (S4) *Identification* ID(R, R′) of two old rungs with free H-pairs: new rungs R₁ = R + (g, 0) and R₂ = R₁ + (s, s) with s = y(R′⁻) − y(R⁻), and triples
  {H, R^±, R₁^±}, {V, R₁⁻, R₁⁺}, {D, R₁^±, R₂^±}, {V, R₂⁻, R₂⁺}, {H, R₂^±, R′^±}.
  Parameter: g. By Lemma 1.1 three times, it forces λ(R′) = λ(R). The D-version ID_D swaps H and D; the affine map (x, y) ↦ (x, x − y) fixes V, swaps H and D, and negates lengths, so every statement for ID transfers.
- (S5) *Sum:* for rungs R₁, R₂ with {π, R₁⁺, R₂⁻} ∈ T, a new rung R₃ with R₃⁻ = R₁⁻ + g·e_π and R₃⁺ = (vertical of R₃⁻) ∩ (π-line of R₂⁺), and triples {π, R₁⁻, R₃⁻}, {π, R₂⁺, R₃⁺}, {V, R₃⁻, R₃⁺}. Parameter: g. By Lemma 1.2, v(R₃) = v(R₁) + v(R₂).

**Gadgets.** In each gadget, π and σ denote H and D in either order.

**ADD(A, B) → C**, where rungs A and B have free σ-pairs:
1. (S1) R₁ with value a = v(A).
2. (S2) R₂ anchored by π at R₁⁺, value b = v(B).
3. (S5) C := R₃ from R₁, R₂.
4. ID_σ(R₁, A) and ID_σ(R₂, B).

Then v(C) = a + b. Cost: the σ-pairs of A and B. Output: C with a free σ-pair.

**FAN(X) → X′**, where X has a free single, say π at X^ε:
1. (S2) W₁ anchored by π at X^ε, with a **free** value w.
2. (S1) W₂ with value w.
3. (S2) X′ anchored by π at W₂⁻, with value x = v(X).
4. (S3) h₁ with centre O₁ and a free ratio c on (X, W₁), joined by {π, X^ε, W₁⁻}: outputs Y = h₁(X) and Λ₁ = h₁(W₁).
5. (S3) h₂ with centre O₂ and the same ratio c on (X′, W₂), joined by {π, W₂⁻, X′⁻}: outputs Y′ = h₂(X′) and Λ₂ = h₂(W₂).
6. ID_σ(W₁, W₂), ID_σ(Λ₁, Λ₂) and ID_σ(Y, Y′).

**Convention.** In every gadget, all identifications are performed last.

*Soundness.* In a realisation, the ratio is not assumed. By Lemma 1.3 there are c₁, c₂ with v(Λ₁) = c₁w, v(Y) = c₁x, v(Λ₂) = c₂w, v(Y′) = c₂·v(X′). The identifications give c₁w = c₂w, so c₁ = c₂ (w ≠ 0), and c₁x = c₂v(X′), so **v(X′) = v(X)**.

*Cost:* one single of X. *Output:* X′ with a free σ-pair and the single π⁺. So a rung with one free single yields unboundedly many copies with free pairs, by applying FAN again to each new single.

**MUL(Y, U, X) → Z**, where Y has a free single (π at Y^ε), U is a unit copy with a free σ-pair, and X has a free σ-pair with value x ∉ {0, 1}:
1. (S2) W* anchored by π at Y^ε, with a free value w.
2. (S1) W** with value w.
3. (S2) U* anchored by π at W**⁻, value 1.
4. (S3) h on (Y, W*) with ratio x: outputs Z = h(Y) and Ω₁ = h(W*).
5. (S3) k on (W**, U*) with ratio x: outputs Ω₂ = k(W**) and M = k(U*).
6. ID_σ(W*, W**), ID_σ(U*, U), ID_σ(Ω₁, Ω₂) and ID_σ(M, X).

*Soundness.* Lemma 1.3 gives v(Z) = c·y, v(Ω₁) = c·w, v(Ω₂) = c′·w and v(M) = c′·v(U*) = c′. The identifications give v(W*) = v(W**), then c = c′, then c′ = x. So **v(Z) = x·y**. *Output:* Z with a free σ-pair and one single.

**Slot check.** Write "pre-ID" for the slot use before the identifications.
- W₁ and W*: π⁻ is the anchor (and the joining triple of the homothety); the σ-pair goes to the ID.
- W₂ and W**: π⁻ anchors X′ (respectively U*); the σ-pair goes to the ID.
- Homothety outputs are joined by π at one endpoint, so they keep a σ-pair for their ID.
- In ADD, R₁ uses π⁺ (anchor of R₂), π⁻ (the sum step) and the σ-pair (ID). R₂ uses π⁻ (anchor), π⁺ (the sum step) and the σ-pair (ID).

No slot is used twice.

## 3. The reduction

**Normal form.** Th_∃⁰(K) reduces in polynomial time, uniformly in K, to the solvability in K of finite systems F of equations of three kinds: x_i = 1, x_i + x_j = x_k and x_i·x_j = x_k. (Remove inequations by Rabinowitsch; flatten polynomials with fresh variables; get 0 from z + z = z and −1 as the solution m of m + o = z with o = 1, z = 0; write integer coefficients in binary with doubling x + x = y, which is correct arithmetic in every characteristic.)

**Offset program.** We never represent a variable x_i, which may be 0 or 1, by a rung. Instead we introduce free values p_i, q_i (one pair per variable) and r_e (one per equation), and read x_i := p_i − q_i. Each equation becomes an equality L_e = R_e between two expressions, each evaluated left to right starting from r_e:
- x_i = 1: L = r_e + p_i, R = (r_e + 1) + q_i.
- x_i + x_j = x_k: L = ((r_e + p_i) + p_j) + q_k, R = ((r_e + p_k) + q_i) + q_j.
- x_i x_j = x_k: L = ((r_e + p_ip_j) + q_iq_j) + q_k, R = ((r_e + p_k) + p_iq_j) + q_ip_j.

Each identity is equivalent to the original equation. Every product has its left factor p_i or q_i as the multiplier.

**The PSTS T_F.** Construct the following:
- V, H, D with {V, H, D};
- the unit U₀ (S1);
- free rungs P_i, Q_i, R_e (S1);
- enough copies of each by FAN (every rung produced has a single, so this never runs dry). A FAN joined by π yields a copy with a free σ-pair, so choosing π in each FAN supplies a pair in whichever pencil the consuming gadget needs;
- the products by MUL;
- the sums by ADD;
- for each equation, ID(L_e, R_e) on the two final rungs. A last FAN or a fresh identified copy supplies matching pairs if needed.

Every triple has exactly 3 elements, the slot discipline holds, and |T_F| is polynomial in |F|.

## 4. Soundness

**Proposition 4.1.** If T_F has an exact realisation over a field K, then F has a solution in K.

*Proof.* Normalise as in §1. By Lemmas 1.1–1.3 and the gadget soundness of §2, the rung values satisfy every relation of the offset program. Every program variable is the value of some rung (nonzero), and the identifications at the end assert L_e = R_e. So x_i := v(P_i) − v(Q_i) satisfies F. ∎

The proof uses only the declared collinearities, distinctness, and the non-collinearity of finitely many specific undeclared triples (those in the proof of Lemma 1.3, and {V, H, e}). It works over every field, finite or not.

## 5. Completeness

**Proposition 5.1.** If F has a solution in an infinite field K, then T_F has an exact realisation over K.

Fix a solution x ∈ K^n. We choose the free values and the placement parameters one step at a time, each outside a finite set of bad values determined by the earlier choices, so that the configuration stays exact after every step. Exactness of the partial configuration means: the collinear triples among the points placed so far are exactly the triples of T placed so far.

**5.1 Value genericity.** Choose q_i and r_e generic, and put p_i = x_i + q_i. Every program value is a polynomial in (q, r) for fixed x, and each of the following is a nonzero polynomial:
- every partial sum, which has the form r_e + (terms without r_e) and so is monic in r_e;
- every product p_ip_j, q_iq_j, p_iq_j, q_ip_j, each a product of nonzero polynomials;
- p_i − 1 = x_i + q_i − 1 and q_i − 1;
- every sum a + b computed by ADD, again monic in r_e.

So for generic (q, r), all values are nonzero, every multiplier lies outside {0, 1}, and every ADD has a + b ≠ 0. Each helper value w (FAN, MUL) and each FAN ratio c is chosen, when its step comes, outside a finite set described below.

**5.2 Lemma T (translation steps).** Let C be an exact partial configuration. A step adds affine points N_i(g) = N_i⁰ + g·e for a direction e ∈ {e_H, e_D}, with E ∈ {H, D} the corresponding centre and g free, and declares new triples that hold for all g. Suppose:

- (T1) for i ≠ j, the direction of N_iN_j is that of a centre Z ∈ {V, H, D} only if {Z, N_i, N_j} is declared, and it is never e; and no three N_i are collinear;
- (T2) for every i, the E-line of N_i contains, besides E, at most one old point X_i, and if it does then {E, X_i, N_i} is declared.

Then for all but finitely many g the enlarged configuration is exact.

*Proof.* Homogeneous coordinates have N = (x, y, 1) and E = (e, 0).

(a) A triple {N_i, X, Y} with X, Y old: det = c₀ + g·c₁ with c₁ = det(X, Y, E).
- If c₁ ≠ 0 the triple is collinear for at most one g.
- If c₁ = 0 and E ∈ {X, Y}, say Y = E, the triple is collinear iff X is on the E-line of N_i. By (T2) that means it is the declared one.
- If c₁ = 0 and X, Y are both at infinity, then c₀ ≠ 0 because N_i is affine.
- Otherwise X, Y, E are three collinear old points. Then {E, X, Y} is an old triple, and N_i is on their line only if the E-line of N_i contains two old points, which contradicts (T2).

(b) {N_i, N_j, X} with X old: det = c₀ + g·c₁ with c₁ = det(E, N_j − N_i, X).
- If X is affine, c₁ is the 2×2 determinant of e and the direction of N_iN_j, which is nonzero by (T1).
- If X ∈ {V, H, D}, then det is constant, and nonzero unless N_iN_j has direction X, in which case the triple is declared by (T1).
- If X is a finite centre O, it is affine, so the first case applies.

(c) Triples of new points are translation-invariant and covered by (T1).

(d) N_i(g) avoids every old point for generic g, and N_i ≠ N_j by (T1). ∎

**5.3 Lemma P (plane steps).**

*(S1).* R⁻ = P ∈ A² free and R⁺ = P + (0, v) with v ≠ 0. For old X, Y, both new points range over the plane, so they avoid the line XY. The triple {R⁻, R⁺, X} is collinear iff X lies on the vertical line through P, which fails for generic P unless X = V (declared). The new verticals, horizontals and diagonals through R^± contain no old affine point for generic P.

*(S3).* O ∈ A² free, ratio c ∉ {0, 1}, and new points N_Z = h(Z) = (1 − c)O + cZ for the four input points Z. Each N_Z ranges over the plane as O varies.
- {N_Z, X, Y}, with X, Y old: generically not collinear.
- {N_Z, N_W, X}: X is on h(line ZW) iff h⁻¹(X) is on ZW. If X is affine, h⁻¹(X) = (1 − 1/c)O + X/c ranges over the plane, so this fails generically. The one exception is X ∈ {Z, W}, say X = Z, which forces O ∈ ZW and fails generically. If X ∈ ℓ∞, then h⁻¹(X) = X, so {N_Z, N_W, X} is collinear iff {Z, W, X} is. That triple is old, and the only old triples of this shape are the two verticals and the joining π-triple, whose images are exactly the declared ones.
- Three new image points are collinear iff their preimages are. Among the four input points no three are collinear, by old exactness, since every old triple contains a centre.
- {O, X, Y}: generically not collinear.
- {O, N_Z, X}: the line O N_Z is the line OZ, so the triple is collinear iff X = Z (declared) or O ∈ XZ (generically false).
- {O, N_Z, N_W}: collinear iff Z, W, O are collinear, which is generically false.
- Distinctness: N_Z ≠ Z since c ≠ 1, and N_Z ≠ O since c ≠ 0.

**5.4 The translation steps satisfy (T1), (T2).**

*(S2), anchored rung.* Here e = e_π, and the new pair (R⁻, R⁺) is vertical and declared, so (T1) holds.
- (T2) at R⁻: the π-line is that of A. A's π-slot was free, so no old triple {π, A, ·} exists, and by exactness no other old point lies on that line. The new triple {π, A, R⁻} is declared.
- (T2) at R⁺: the π-line is {κ_π = κ_π(A) + v}. It must contain no old point. **Condition (★):** v ∉ {κ_π(X) − κ_π(A) : X old affine}.

In the gadgets, (★) is met in one of two ways:
- the anchored rung has a free value (W₁, W*), chosen outside this finite set;
- or the anchor lies on a rung placed by (S1) earlier in the same gadget, namely R₁ in ADD, W₂ in FAN, W** in MUL. Then the anchor's position is generic with respect to every older point, and the only points rigidly tied to it are the two endpoints of its own rung. The resulting conditions are b ∉ {0, −a} (ADD), x ∉ {0, w} (FAN) and 1 ≠ w (MUL), all ensured by 5.1 and by the choice of w.

*(S4), identification.* Here e = e_H, and the new points are R₁^± and R₂^± (all translating with g). Write v = λ(R) = λ(R′) and s = y(R′⁻) − y(R⁻).
- (T1):
  - R₁⁻R₁⁺ and R₂⁻R₂⁺ are vertical, and R₁^±R₂^± are diagonal; all are declared.
  - R₁⁻R₂⁺ has direction (s, s + v). It is vertical iff s = 0, horizontal iff y(R′⁺) = y(R⁻), and diagonal iff v = 0.
  - R₂⁻R₁⁺ has direction (s, s − v). It is horizontal iff y(R′⁻) = y(R⁺).
  - Now s = 0 would put R′⁻ on the horizontal of R⁻, and the other two degenerate cases put R′⁺ (respectively R′⁻) on the horizontal of R⁻ (respectively R⁺). Each is an old undeclared collinear triple with H, because all four H-slots were free. So none occurs.
  - The four new points form a non-degenerate parallelogram, so no three are collinear.
- (T2): the horizontals of R₁^±, R₂^± are those of R^±, R′^±. Each contains exactly one old point, and the corresponding triples are declared.

*(S5), sum.* Here e = e_π, and R₃^± both translate with g.
- (T1): R₃⁻R₃⁺ is vertical and declared.
- (T2): the π-lines are those of R₁⁻ and R₂⁺, whose π-slots were free, and the triples are declared.

**5.5 Conclusion.** Perform the steps in the order of §3. Each step imposes finitely many "avoid a value" conditions on its own parameters (and on the helper value w or ratio c, if any), given everything before it. Since K is infinite, all can be met. Ratios forced by the program (MUL: c = x ∉ {0, 1}) and lengths forced by identifications are consistent because x solves F. So the final configuration is exact. ∎

## 6. Main theorem and corollaries

**Theorem 1.** For every infinite field K, the following three problems are polynomial-time many-one equivalent, by reductions that do not depend on K:
1. Th_∃⁰(K);
2. exact realisability over K of partial Steiner triple systems (equivalently, of simple rank-3 matroids all of whose lines have at most 3 points; equivalently, of point configurations with no four collinear points and prescribed collinear triples);
3. deciding whether a given lattice is the intersection lattice of an arrangement of lines in P²(K) with only double and triple points.

*Proof.* Problems 2 and 3 are the same by §0. 2 → 1: an exact realisation is an existential sentence with integer coefficients (one determinant equation per triple, one inequation per non-triple, removed by Rabinowitsch). 1 → 2: §3 together with Propositions 4.1 and 5.1. ∎

The hard instances have every triple containing one of V, H, D or a homothety centre. All elements except V, H, D lie in at most a bounded number of triples (centres in 4). V, H and D lie in unboundedly many. Dually: all but three lines carry boundedly many triple points.

**Corollary 2.**
- (ℚ) Exact realisability of PSTS over ℚ, i.e. recognising intersection lattices of rational line arrangements with only double and triple points, is Σ⁰₁-complete (Bhargava–Burungale: ℤ is Diophantine in ℚ). The same holds over every totally real number field.
- (ℝ) Over ℝ it is ∃ℝ-complete. This answers, in its strongest reading, the question of the ∃ℝ compendium (Schaefer–Cardinal–Miltzow, arXiv 2407.18006, entry L9, opened): "Does the problem remain ∃ℝ-complete if each group of collinear points has fixed size?". Here no realisation has four collinear points at all. It also sharpens the ∃ℝ-completeness of rank-3 matroid realisability (compendium entry CG3; Kim–de Mesmay–Miltzow, arXiv 2301.03221, main result, opened) to matroids with all lines of size ≤ 3.
- (ℂ) Over ℂ it is equivalent to Hilbert's Nullstellensatz problem HN (Th_∃⁰(ℂ)).

At the formula level (only the declared triples asserted collinear, plus non-collinearity of points off declared lines), L9 at size 3 already follows from the faithful theorem (Thm A of the source; over ℝ from Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985, Thm 2). Theorem 1 is the version with the full collinearity pattern prescribed.

## 7. Faithful is not exact

**Example 7.1.** Let 𝒟 be the Desargues gadget of the source (Lemma 1.1 there): 10 elements O, P, Q, R, P′, Q′, R′, X, Y, Z and the 9 triples OPP′, OQQ′, ORR′, PQX, P′Q′X, QRY, Q′R′Y, RPZ, R′P′Z. It is a PSTS (Desargues' configuration minus one line).
- It is faithfully realisable over every field. This is Lemma 1.2 there: X, Y, Z become collinear on an undeclared line.
- It is **not exactly realisable over any field**: by Lemma 1.1 there (whose proof uses only exactness-implied non-collinearities), X, Y, Z are collinear, but XYZ is not a triple.

The same holds for the Pappus gadget (MinimalCollinearityForcingGadgets, Thm 1.1). Conversely, adding the forced triple XYZ gives the Desargues configuration (10₃), which is exactly realisable. So the two problems differ on concrete instances. Theorem 1 does not follow from Thm A, and Thm A does not follow from Theorem 1: Thm A bounds point-degree by 8, Theorem 1 does not. Each says something the other does not.

## 8. Murphy's law for exact realisation spaces

Let ℛ(T) be the exact realisation space: the open subscheme of the incidence scheme where all non-triple determinants are invertible and points are distinct. Let ℛ₀ = ℛ/PGL₃ be its normalisation: V, H, D at standard positions, U₀⁻ = (0, 0) and U₀⁺ = (0, 1). This kills the stabiliser exactly.

**Theorem 3 (sketch of proof).** For T = T_F, ℛ₀(T_F) is isomorphic to an open subscheme 𝒰 of X_F × A^M, where X_F = Spec ℤ[x]/(F). Moreover 𝒰 → X_F is smooth and surjective.

*Proof sketch.*
- Coordinates of all points are polynomials in the program values and placement parameters.
- Conversely, values (y-differences, since u = 1), placement parameters (coordinates of free points, translation amounts) and homothety ratios (quotients of rung lengths, with invertible denominators on ℛ₀) are regular functions on ℛ₀.
- The soundness computations of §1–§2 are polynomial identities after inverting the determinants named in Lemma 1.3. So they hold scheme-theoretically.
- The program values are polynomials in (x, q, r, w, c), and the program equations reduce to F(x) = 0 together with c₁ = c₂-type identities. The latter are solved by eliminating one ratio, since w is invertible.
- 𝒰 is cut out by the finitely many open conditions of §5. Each is of the form "a free coordinate times an earlier invertible determinant, plus lower terms" or "monic in a free value". So each fibre over a point of X_F is a nonempty open subscheme of affine space over its residue field.

∎

**Corollary 4 (Murphy's law at line size 3).** Every singularity type of a finite-type ℤ-scheme occurs, up to smooth equivalence, on the moduli space of arrangements of lines with only double and triple points (equivalently of point configurations with no four collinear points) with fixed intersection lattice. In particular these moduli spaces can have any number of connected and irreducible components and arbitrary non-reduced structure.

Status: proved at the level of detail of the faithful Murphy package (MurphysLawAtPointDegreeThree); the scheme-theoretic bookkeeping is sketched, not written in full.

## 9. Algebraic-geometric consequences and non-consequences

1. **Moduli (new, from Theorem 3).** Corollary 4 is the line-size-3 / triple-point case of Mnëv–Sturmfels universality in the Lee–Vakil form.
   - Lee–Vakil's incidence schemes (arXiv 1202.3934) specify all incidences, but their constructions use points on many lines.
   - The faithful package MurphysLawAtPointDegreeThree has 3-point lines only for declared lines.
2. **Complex conjugate components are classical.** The Möbius–Kantor configuration (8₃) is a PSTS whose exact realisation space over ℂ consists of two complex-conjugate points modulo PGL₃ (classical, going back to MacLane; quoted, not re-derived here). Its dual (the MacLane arrangement) has only double and triple points. So disconnected moduli with only triple points are classical; what Corollary 4 adds is *arbitrary* singularities and component structure.
3. **Topology of complements: not settled.** Arrangements in one connected component of ℛ(T) over ℂ have diffeomorphic complements. This is the lattice-isotopy principle (Randell), quoted as background only and not used. A Zariski pair needs two components whose complements are *not* homeomorphic. Corollary 4 supplies lattices with many components, but distinguishing their fundamental groups requires invariants (braid monodromy, Rybnikov-type arguments) that our construction does not compute.
   - Components exchanged by Galois conjugation are useless here, since complex conjugation is a homeomorphism.
   - **Zariski pairs with only double and triple points are not claimed.**
4. **Real case.** Over ℝ, the fibres of 𝒰 → X_F are Zariski-open subsets of affine space, which can be disconnected. So Mnëv-type *stable equivalence* of real realisation spaces is **not** obtained. Theorem 1 over ℝ concerns decision complexity only.
5. **Sylvester–Gallai-type constraints.** Over ℝ, every configuration not contained in a line has an ordinary line (Sylvester–Gallai). So no Steiner triple system on more than 3 points is exactly realisable over ℝ. These are polynomial-time necessary conditions. By Theorem 1 no polynomial-time test is complete unless ∃ℝ-complete problems are polynomial-time solvable. Our instances have most pairs ordinary (double points), consistent with these constraints.

## 10. Open questions

1. **Bounded point-degree.** Theorem 1 uses three elements of unbounded degree (the directions V, H, D). Is exact realisability of PSTS with every element in ≤ d triples universal for some fixed d? Dually: arrangements with only double and triple points and ≤ d triple points per line. This requires gadgets without global parallel classes. The (n₃) case is the compendium's open entry CG-Open15.
2. **Real stable equivalence.** Are real realisation spaces of point sets with no four collinear points (unoriented, prescribed triples) universal up to stable equivalence?
3. **Zariski pairs** with only double and triple points from universality.
4. **Finite fields.** Over F_q the problem is decidable. What is its complexity as q varies?

## Credits

Projective duality and the theorems of Desargues and Pappus are classical. Sources and prior art opened:
- DesarguesForcingAndTheConcurrenceWallAtThree (Thms A, B; Lemmas 1.1, 1.2);
- MinimalCollinearityForcingGadgets (Thm 1.1);
- MurphysLawAtPointDegreeThree;
- M. Schaefer, J. Cardinal, T. Miltzow (compendium, entries CG3, L9, CG34, CG-Open15);
- E. Kim, A. de Mesmay, T. Miltzow (rank-3 matroid realisability);
- A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg (point-line incidence representations).

Background, cited by name only: N. Mnëv, P. Shor, B. Sturmfels, R. Vakil, S. H. Lee, R. Randell, G. Rybnikov, S. MacLane, A. F. Möbius, S. Kantor, J. J. Sylvester, T. Gallai, M. Bhargava, A. Burungale.
