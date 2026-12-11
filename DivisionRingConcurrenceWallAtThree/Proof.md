# The concurrence wall at three over division rings — proofs

Status: informal, not independently audited.

Throughout, D is an **infinite division ring**, not necessarily commutative, of any characteristic. Its centre may be finite. Nothing below uses a polynomial identity, a central parameter or Zariski density.

## 0. Conventions

**The plane.** D³ is a right D-vector space of column vectors. Points of P²(D) are the right lines vD (v ≠ 0). Lines are the left lines D·u of row vectors (u ≠ 0). Incidence is u v = 0. This is the Desarguesian plane coordinatised by D. Every Desarguesian projective plane is of this form (classical coordinatisation theorem). The dual plane (lines as points) is P²(D^op).

**Affine chart.** Fix a line ℓ_∞ and send it to {v₃ = 0} by an element of PGL₃(D). The complement is A²(D) = D², a right vector space. Affine lines are the cosets p + dD (d ≠ 0), and the point at infinity of p + dD is the direction dD. Two affine lines are parallel exactly when they have the same direction.

**Line-schemes and faithful realisations** are as in the source package DesarguesForcingAndTheConcurrenceWallAtThree: points go to points and lines to lines, a point lies on a declared line exactly when the incidence is declared, distinct points stay distinct, and distinct lines stay distinct. Faithfulness constrains declared lines only.

**Th_∃⁰(D)** is the set of existential sentences in the language (0, 1, +, −, ·), without parameters, that are true in D.

**Lemma 0.1 (normal form).** There is a polynomial-time map, independent of D, from existential sentences to finite *atomic systems*: systems of equations of the three forms

  x_i = x_j + x_k,  x_i = x_j·x_k,  x_i = 1,

such that the sentence holds in a division ring E iff the system has a solution in E.

*Proof.* Put the matrix in negation normal form. Replace each inequation t ≠ s by ∃y ((t − s)·y = 1). For a disjunction A ∨ B, add a variable z with z·z = z. In a division ring this forces z ∈ {0, 1}, and z is central. Replace each equation p = 0 of A by (1 − z)·p = 0 and each equation p = 0 of B by z·p = 0. If z = 0 the system for A is imposed and B is void, and if z = 1 the reverse holds. Recursion keeps the size polynomial. Finally, name every subterm by a new variable. ∎

## 1. Desargues forcing over a division ring

The gadget D(X, Y, Z) is that of the source package: seven new points O, P, Q, R, P′, Q′, R′ and nine declared 3-point lines OPP′, OQQ′, ORR′, PQX, P′Q′X, QRY, Q′R′Y, RPZ, R′P′Z. The line XYZ is not declared.

**Lemma 1.1 (soundness).** In every faithful realisation in P²(D) of a scheme containing D(X, Y, Z), the points X, Y, Z are collinear.

*Proof.* Steps (i)–(iii) of the source proof use only incidences, so they hold verbatim: P, Q, R are not collinear, nor are P′, Q′, R′; the point O is on none of the lines PQ, QR, RP; and P′ lies on OP with P′ ∉ {O, P}. Hence, with right scalars, p′ = p + o·a, q′ = q + o·b and r′ = r + o·c with a, b, c ≠ 0, and o, p, q (and similarly o, q, r and o, r, p) are right-independent.

X lies on PQ and on P′Q′. Write x = p·α + q·β = p′·γ + q′·δ = p·γ + q·δ + o·(aγ + bδ). Independence gives α = γ, β = δ and aγ + bδ = 0, so x is proportional to p·a⁻¹ − q·b⁻¹. Likewise y ∝ q·b⁻¹ − r·c⁻¹ and z ∝ r·c⁻¹ − p·a⁻¹. These three vectors sum to 0, and they represent three distinct points, so they span a 2-dimensional right subspace: X, Y, Z are collinear. ∎

The proof uses no commutativity. It is Desargues' theorem in P²(D). Faithfulness supplies the non-degeneracy hypotheses.

**Lemma 1.2 (avoidance).** Let D be infinite.
- (a) A²(D) is not a finite union of lines.
- (b) A line minus finitely many points is nonempty, and so is a pencil of lines minus finitely many lines.
- (c) A subset of D² that avoids finitely many affine lines can be chosen; in particular D² minus finitely many lines is nonempty.

*Proof.* Every line has |D| = ∞ points. For (a) and (c), take a line m different from the finitely many given lines and not parallel to any of them. It meets each given line in at most one point, and it is infinite. (b) is immediate. ∎

**Lemma 1.3 (completion).** Let X, Y, Z be distinct collinear points of P²(D), and let 𝒪 be a finite set of points and lines. Then D(X, Y, Z) can be completed in P²(D) so that:
- all nine declared incidences hold, and there is no other incidence among the gadget's 10 points and 9 lines;
- the seven new points avoid every line of 𝒪 and are not points of 𝒪;
- the nine new lines avoid every point of 𝒪 other than X, Y, Z, and are not lines of 𝒪.

*Proof.* Take the line XYZ as ℓ_∞. Then X, Y, Z are three distinct directions xD, yD, zD in D², pairwise independent, so z = x·μ + y·ν with μ, ν ≠ 0.

*The model.*
1. Pick P ∈ D². Put Q = P + x·s with s ≠ 0.
2. Put R = (Q + yD) ∩ (P + zD). Solving x·s + y·t = z·u gives u = μ⁻¹s and t = νu, so R exists, is unique and differs from P and Q.
   Then PQ has direction X, QR direction Y and RP direction Z.
3. Pick O off the following finitely many lines:
   - the sides PQ, QR, RP;
   - P + yD, Q + zD and R + xD;
   - P + wD, Q + wD and R + wD for every direction wD that is a point of 𝒪.
4. Pick λ ∈ D outside a finite set Λ (specified below). Let δ(v) = O + (v − O)·λ, and put P′ = δ(P), Q′ = δ(Q), R′ = δ(R).

The map δ is a collineation of A²(D). It sends p + dD to δ(p) + dD, because (p + d t − O)λ = (p − O)λ + d(tλ). So δ fixes every direction and every line through O. Hence P′ ∈ OP, Q′ ∈ OQ and R′ ∈ OR, while P′Q′ ∥ PQ, Q′R′ ∥ QR and R′P′ ∥ RP. So P′Q′ passes through X, Q′R′ through Y, and R′P′ through Z. All nine declared incidences hold.

*Exactness.*
- O ∉ PQ, so the three lines OP, OQ, OR are distinct.
- By the second item of step 3, none of them has direction X, Y or Z. So the lines OP, OQ, OR meet ℓ_∞ outside {X, Y, Z} and outside 𝒪.
- For λ ∉ {0, 1}, P′ is neither O nor P, and the same holds for Q′ and R′.
- δ fixes O and preserves "O ∉ side". So O is on none of the six side lines, and P′Q′ ≠ PQ, since a dilatation with λ ≠ 1 moves a line not through O to a parallel line.
- The remaining incidences to exclude are of three kinds.
  - Point not on side: P′ ∉ QR, Q′ ∉ RP, R′ ∉ PQ.
  - Original vertex not on image side: P ∉ Q′R′, Q ∉ R′P′, R ∉ P′Q′.
  - Incidences that already fail by the choices above (for example Q ∉ OP, because O ∉ PQ).
- As λ varies, P′ runs bijectively through OP ∖ {O}. OP is not parallel to QR (second item of step 3), so it meets QR in one point. So P′ ∈ QR for at most one λ.
- R ∈ P′Q′ = δ(PQ) iff δ⁻¹(R) = O + (R − O)λ⁻¹ ∈ PQ. This holds for at most one λ, because OR ∦ PQ.
- The other four cases are the same. Let Λ = {0, 1} together with these six values. Distinctness of the ten points follows from the incidences already established.

*External conditions.* Let v ∈ D² and translate all seven new points by v. Translations fix every direction, so the incidences and the exactness above are unchanged.
- A new point P + v lies on an affine line m of 𝒪 iff v ∈ m − P, which is a line of D².
- A new line L + v contains an affine point E of 𝒪 iff v ∈ E − L, which is again a line. Its point at infinity is X, Y, Z, or the direction of OP, OQ or OR, and these avoid 𝒪 by step 3.
- L + v equals a line m of 𝒪 only if m ∥ L, and then iff v ∈ m − L.
- P + v = E for a single v.
- Affine points never lie on ℓ_∞, and no new line equals ℓ_∞.

By Lemma 1.2(c), some v avoids these finitely many lines. ∎

**Corollary 1.4 (virtual lines).** For declared points W₁, …, W_k (k ≥ 3), the chain D(W₁,W₂,W₃), D(W₂,W₃,W₄), …, D(W_{k−2},W_{k−1},W_k) forces the W_i onto one line in every faithful realisation in P²(D). Conversely, if the W_i are distinct and collinear, the chain can be added avoiding any finite 𝒪, by Lemma 1.3 applied k − 2 times. The loads are 2, 4, 6, …, 6, 4, 2 declared lines. For k = 4 they are 2, 4, 4, 2. ∎

## 2. Affine ratio: values that survive non-commutativity

**Why the cross-ratio fails.** On P¹(D), the projectivities fixing 0, 1 and ∞ are the maps x ↦ c x c⁻¹. So the frame value of four collinear points, which is the input of the degree-4 construction (BoundedDegreeConcurrenceUniversality, Fact 0.1), is defined only up to conjugacy when D is not commutative. Relays built from perspectivities then transmit conjugacy classes only, and the multiplication identity holds only up to conjugation. Fact 0.1 is the fundamental theorem of projective geometry for lines, which is equivalent to Pappus' theorem and to commutativity. **This is the one place where the field proof uses commutativity.** The repair is to measure values affinely, relative to one global line at infinity.

**Definition 2.1.** Let A, B, C be three distinct points on an affine line L = p + dD. Write a = p + d·s_A and so on. Put

  ρ(A, B; C) := (s_B − s_A)⁻¹ (s_C − s_A).

**Lemma 2.2.**
- (a) ρ is independent of the parametrisation of L.
- (b) ρ(A, B; C) ∉ {0, 1}, and every value in D ∖ {0, 1} occurs.
- (c) ρ(B, A; C) = 1 − ρ(A, B; C) and ρ(A, C; B) = ρ(A, B; C)⁻¹. These two generate the six "twists" ψ(t) ∈ {t, 1−t, t⁻¹, (1−t)⁻¹, (t−1)t⁻¹, t(t−1)⁻¹}. Each twist is a rational function of t alone, and all of them lie in the commutative subfield generated by t.
- (d) Multiplication: for four distinct collinear A, B, P, Q,

  ρ(A, B; Q) = ρ(A, B; P) · ρ(A, P; Q).

- (e) Conversely, for β, γ ∈ D ∖ {0, 1} with β ≠ γ, the points p, p + d, p + dβ, p + dγ have readings β, β⁻¹γ, γ, and they are four distinct points.

*Proof.*
- (a) Another parametrisation is p′ + d′D with d = d′κ and p = p′ + d′ν. It gives s′ = κ s + ν, and (κ(s_B − s_A))⁻¹κ(s_C − s_A) = (s_B − s_A)⁻¹(s_C − s_A).
- (b) Take s_A = 0 and s_B = 1. Then ρ = s_C.
- (c) With s_A = 0 and s_B = 1: ρ(B, A; C) = (−1)⁻¹(s_C − 1) = 1 − s_C, and ρ(A, C; B) = s_C⁻¹.
- (d) With s_A = 0 and s_B = 1: (s_P)⁻¹ s_Q = ρ(A, P; Q), so s_Q = s_P · ρ(A, P; Q).
- (e) Direct. ∎

**Lemma 2.3 (parallel projection).** Let L ≠ M be affine lines and w a direction parallel to neither. The parallel projection π : L → M along w preserves ρ. Conversely:
- (a) if L and M meet in X, every bijection τ : L → M that is affine (s ↦ λ s + ν in coordinates) and fixes X is a parallel projection;
- (b) for triples (H₁, H₂, H₃) on L and (G₁, G₂, G₃) on M with equal ρ, there is a unique affine bijection σ : L → M with σ(H_k) = G_k.

*Proof.* Write L = p + vD, M = q + v′D, and expand p − q = v′α + wβ and v = v′κ + wι in the basis v′, w. Then p + vs + wu ∈ M forces u = −β − ιs, and the image parameter is t = α + κ s. Since κ ≠ 0 (v ∦ w), π is affine and preserves ρ by Lemma 2.2(a).

(a) Centre the coordinates at X, so that τ(X + vs) = X + v′λs. Put w := v − v′λ. This is nonzero because v and v′ are independent, and (X + vs) − (X + v′λs) = w s ∈ wD. So τ is the projection along w, and w is parallel to neither line.

(b) In coordinates, λ := (t₂ − t₁)(s₂ − s₁)⁻¹ and ν := t₁ − λ s₁ satisfy the first two conditions, and λ(s₃ − s₁) = t₃ − t₁ is exactly ρ(H) = ρ(G). Uniqueness holds because an affine map is fixed by two points. ∎

## 3. The scheme T_F

Fix an atomic system F (Lemma 0.1) in variables x₁, …, x_n.

### 3.1 The value program Φ_F

*Occurrences.* Each equation of F has at most three variable slots. For every slot o, introduced as an occurrence of x_{i(o)}, take two primitive variables a_o and b_o. The intended meaning is x_{i(o)} = a_o − b_o. Substituting into an equation and expanding by distributivity, with the order of factors kept, gives an integer combination of **words of length ≤ 2 whose letters come from distinct slots**. For example,

  x_i − x_j x_k ↦ a₁ − b₁ − a₂a₃ + a₂b₃ + b₂a₃ − b₂b₃,

and x_i − 1 ↦ a₁ − b₁ − 1.

*Subroutines.* Values range over D ∖ {0, 1}.
- **Triple** (β, α, γ) means γ = β·α.
- **Twist** v′ = ψ(v).
- Mul(u, z): the triple (u, z, uz).
- Neg(u): the triple with β = 1 − u and α = u(u − 1)⁻¹. Since u commutes with (u − 1)⁻¹, its γ is (1 − u)(u − 1)⁻¹u = −u. All three values avoid {0, 1} iff u ∉ {0, 1, −1}.
- M1(u) = Neg(1 − u) = u − 1.
- Add(R, T):
  1. the triple (R, q, T), so that q = R⁻¹T;
  2. n = Neg(q) and m = 1 − n = 1 + q;
  3. the triple (R, m, s), so that s = R + RR⁻¹T = R + T.

*Program.* For equation number j, start a running sum R := τ_j, with τ_j a fresh primitive variable. For each word w with coefficient ±1:
- compute its value μ_w (one Mul for length 2, nothing for length 1);
- apply R := Add(R, μ_w), or R := Add(R, Neg(μ_w)) if the coefficient is −1.

For the constant −1 apply M1. Impose R_fin = τ_j.

*Consistency.* For each variable x_i and each pair of consecutive slots o, o′ of x_i, add the same kind of running-sum program for the linear identity a_o + b_{o′} − a_{o′} − b_o = 0, with its own fresh τ.

**Lemma 3.1 (soundness).** If an assignment in D ∖ {0, 1} satisfies Φ_F, then x_i := a_o − b_o (for any slot o of x_i) is well defined and solves F in D.

*Proof.* Each relation is an identity in D, and every inversion is of a nonzero element. The consistency programs give a_o − b_o = a_{o′} − b_{o′}. By induction, each running sum ends as τ_j + (the expanded equation evaluated), and R_fin = τ_j gives the equation. Expansion is just distributivity, so it is valid in D. ∎

**Lemma 3.2 (completeness).** If ξ ∈ D^n solves F, then Φ_F has a solution in D ∖ {0, 1}.

*Proof.* Put b_o := a_o − ξ_{i(o)}. Choose the a_o one after another, and then the τ's. Each requirement below excludes finitely many values of the variable being chosen, and D is infinite.

- *Letters.* a_o ∉ {0, ±1, ξ, ξ ± 1}. So a_o, b_o ∉ {0, 1, −1}, which suffices for Neg of single letters.
- *Words z z′* (distinct slots; say the slot of z′ is chosen later). z z′ = c, for c ∈ {1, −1}, holds iff z′ = z⁻¹c. Here z′ is a_{o′} or a_{o′} − ξ, so this excludes at most two values of a_{o′}. Thus μ ∉ {0, 1, −1}: zero is impossible, since both factors are nonzero.
- *Running sums.* By induction, R = τ_j + G, where G is already fixed and does not involve τ_j. In Add(R, T), with T ∈ {±μ} fixed and T ∉ {0, 1, −1}:
  - R ∉ {0, 1};
  - q = R⁻¹T ∉ {0, 1, −1}, that is, τ_j ∉ {T − G, −T − G};
  - m = 1 + q ∉ {0, 1}, which is the same condition;
  - s = τ_j + G + T ∉ {0, 1}.
  These are finitely many excluded values of τ_j. M1 and the final step are similar. The consistency programs are similar too, with their own τ.
- *The final relation.* R_fin = τ_j + (equation at ξ) = τ_j holds identically, because a_o − b_o = ξ_{i(o)} and ξ solves F. ∎

### 3.2 Geometry

- **Wire** for a program variable v: a declared line with exactly three points W₁, W₂, W₃. Its value is ρ(W₁, W₂; W₃). By Lemma 2.2(c), its ports (the ordered triples) read the six twists of v.
- **Multiplication node** for a triple: four points A, B, P, Q on a **virtual** line (Cor. 1.4, order A, B, P, Q). Its ports are β = (A, B, P), α = (A, P, Q) and γ = (A, B, Q). By Lemma 2.2(d), γ = β·α.
- **Relay** from a port H on the line h to a port G on the line g:
  - a declared relay line r with three new points R₁, R₂, R₃;
  - two new **centres** W, W′;
  - six declared 3-point rays {W, H_k, R_k} and {W′, R_k, G_k}.
- **Line at infinity.** One virtual line ℓ_∞ carries every centre. It is built from a *spine*: new declared points S₁, …, S_m with the chain D(S₁,S₂,S₃), D(S₂,S₃,S₄), …. Each centre is attached by one gadget D(S_i, S_{i+1}, W) for its own odd i, so that each spine point carries at most one attachment.

*The scheme T_F.*
- For each program variable, build a copy path of wires, consecutive ones joined by identity relays.
- Each occurrence of the variable gets its own wire on the path, joined by a relay through the required twist to a port of a multiplication node or to the other side of an equality.
- Equalities between a running sum and τ_j are relays between copy paths.

This is the layout of BoundedDegreeConcurrenceUniversality §3. Every wire has at most three relays. T_F is computable in polynomial time, and it does not depend on D.

*Degrees.*
- Wire points: 1 + 3 = 4.
- Relay-line points: 1 + 2 = 3.
- Centres: 3 rays + 2 = 5.
- Spine points: 6 (chain) + 2 (one attachment) = 8.
- Multiplication nodes: A lies in three ports, B, P and Q in two each. With chain loads 2, 4, 4, 2, their degrees are 5, 6, 6 and 4.
- Inner gadget points: 3.

**Every declared line of T_F has exactly 3 points, and every point lies on at most 8 declared lines.**

**Lemma 3.3 (affine points).** In a faithful realisation of T_F in P²(D), no wire point, node point or relay-line point lies on ℓ_∞.

*Proof.* Every such point X lies on a declared ray m through some centre W ∈ ℓ_∞. If X ∈ ℓ_∞, then m contains the two distinct points W and X of ℓ_∞, so m = ℓ_∞. Then the spine point S₁ ∈ ℓ_∞ lies on the declared line m without being declared on it, which contradicts faithfulness. ∎

**Lemma 3.4 (soundness).** If T_F is faithfully realisable in P²(D), then F has a solution in D.

*Proof.*
1. By Cor. 1.4, ℓ_∞ is a line containing every centre, and every multiplication node lies on a line. Take ℓ_∞ as the line at infinity. By Lemma 3.3, all wires, node lines and relay lines are affine lines carrying distinct affine points. So every port has a value in D ∖ {0, 1}, and every node satisfies γ = β·α (Lemma 2.2).
2. Take a relay. The centre W is declared and not declared on h or r, so W ∉ h ∪ r. Moreover h ≠ r: otherwise the ray {W, H_k, R_k} would contain two distinct points of h and equal h, against W ∉ h. Hence R_k = (W H_k) ∩ r, which is the parallel projection h → r along the direction W. The same holds from r to g along W′. By Lemma 2.3, the relay forces equal ρ, up to the declared twist.
3. So the port values satisfy Φ_F, and Lemma 3.1 gives a solution. ∎

**Lemma 3.5 (completeness).** If F has a solution in D, then T_F is faithfully realisable in P²(D).

*Proof.* Take a solution of Φ_F (Lemma 3.2). Fix ℓ_∞ = {v₃ = 0} and build in three stages. At every step, each new object must avoid a finite list of earlier objects. We check that each requirement excludes a set of the kind Lemma 1.2 permits.

*Stage 1: nodes.*
- For each wire or node, pick a base point A off all earlier lines, and then a direction vector d.
- Place A, A + d, A + dv for a wire, and A, A + d, A + dβ, A + dγ for a node.
- For fixed A, each of the following excludes d from a line of D²:
  - A + dκ lies on an earlier line m, i.e. d ∈ (m − A)κ⁻¹, which is a line;
  - the new line A + dD passes through an earlier point E, i.e. d ∈ (E − A)D;
  - a point coincides with an earlier point.
- Also require, for every two port triples H (earlier) and G (new), that G₁ − H₁ ∦ G₂ − H₂. This excludes d from a line. It guarantees that no σ between ports is a parallel projection or a translation.

*Stage 2: relays.* Let σ : h → g be the affine bijection with σ(H_k) = G_k (Lemma 2.3(b)).
- Pick X ∈ g, not a declared point and not on h. Put Y = σ⁻¹(X). Then Y ≠ X.
- The first centre is W := the direction of Y X. Pick a line r through X with r ∉ {g, YX}.
- Put R_k := the projection of H_k to r along W. The map τ = σ∘π⁻¹ : r → g is affine and fixes X, so by Lemma 2.3(a) it is the projection along some W′. This W′ is the direction of R_k G_k.
- *Faithfulness of the new elements.*
  - As X moves on g, the vector X − σ⁻¹(X) moves along an affine line not through 0, by the Stage 1 condition. So W sweeps all but finitely many directions, and finitely many X are excluded. This makes W avoid every earlier declared point of ℓ_∞ and the point at infinity of every earlier declared line. It also makes each ray through W avoid every earlier point other than its own H_k.
  - As r turns about X, R_k moves along the ray H_k + W bijectively. Choose k with G_k − H_k ∦ W; it exists, because σ is not the projection along W. Then the direction of G_k − R_k sweeps, so W′ avoids finitely many directions (including W itself) for all but finitely many r.
  - Each R_k ∈ m, for an earlier line m, holds for at most one r. Such an m cannot be the ray, because W is on no earlier line.
  - Internal coincidences reduce to the same kind of condition. For example, R_j on the ray {W′, R_k, G_k} would force G_k ∈ r, i.e. G_k = X, which is excluded.

*Stage 3: Desargues gadgets.*
- Place the spine points on ℓ_∞, avoiding the finitely many points at infinity of declared lines, and all centres.
- Add every gadget (the chains on the node lines, the spine chain, the attachments) one at a time by Lemma 1.3, with 𝒪 = everything placed so far.

All declared incidences hold, and no undeclared incidence occurs among declared objects. ∎

## 4. Theorems

**Theorem A.** For every infinite division ring D, faithful realisability in P²(D) of line-schemes in which every declared line has exactly 3 points and every point lies on at most 8 lines is many-one equivalent, in polynomial time and uniformly in D, to Th_∃⁰(D).

*Proof.* Upper bound. A realisation is an existential sentence over D.
- Incidence u v = 0 is atomic, and non-incidence is its negation.
- v ≠ 0 is a disjunction of v_i ≠ 0.
- Distinct points vD ≠ v′D can be written as ∃u (u v = 0 ∧ u v′ ≠ 0), and distinct lines dually.

Lower bound: Lemma 0.1, then F ↦ T_F (Lemmas 3.4 and 3.5). ∎

**Theorem B (the wall at three).** For every infinite division ring D, faithful realisability in P²(D) of line-schemes in which **every point lies on exactly 3 lines** (lines ≤ 8 points) is many-one equivalent, uniformly in polynomial time, to Th_∃⁰(D). Point-degree ≤ 2 is decidable in linear time (Prop. 4.1). So d* = 3 for every infinite division ring whose existential theory is not linear-time.

*Proof.* The dual of P²(D) is P²(D^op), and D^op solves F iff D solves the word-reversed system F^rev. Given F, let T* be the dual of T_{F^rev}. Then T* is realisable in P²(D) iff T_{F^rev} is realisable in P²(D^op), iff F^rev is solvable in D^op, iff F is solvable in D. ∎

**Proposition 4.1 (degree ≤ 2 in every infinite plane).** Let Π be any projective plane with infinitely many points on a line, Desarguesian or not. A scheme with point-degree ≤ 2 is faithfully realisable in Π iff no two distinct points are declared on the same two lines. This is checkable in linear time.

*Proof.* Necessity: two lines meet in one point. For sufficiency, choose the lines one at a time. Each new line must avoid the finitely many meets of earlier lines and differ from them. Pick a point outside all earlier lines (Lemma 1.2(a) holds in any plane with infinite lines, by the same argument) and a line through it avoiding finitely many points. Put each degree-2 point at the meet of its two lines. These meets are distinct and lie on no third line, since no three chosen lines are concurrent. Put each degree-1 point on its line, avoiding finitely many points, and each degree-0 point off all lines. This is the synthetic form of LineSchemeRecognitionDichotomy, Theorem 1. ∎

## 5. Corollaries

**5.1 Quaternions are ∃ℝ-complete.** Th_∃⁰(ℍ) is polynomial-time equivalent to the existential theory of the reals. So Real_{Δ=3}(P²(ℍ)) is ∃ℝ-complete, and in particular decidable.

*Proof.* ℍ = ℝ⁴ with bilinear multiplication with integer structure constants, so Th_∃⁰(ℍ) reduces to ETR. Conversely, in ℍ:
- I² = −1 holds iff I is a unit pure quaternion;
- IJ + JI = 0 for two such units means they are orthogonal;
- 1, I, J, IJ is then a basis, so the elements commuting with I and J are exactly ℝ.

So a real system F(x) = 0 is solvable over ℝ iff ∃I, J, x (I² = −1 ∧ J² = −1 ∧ IJ + JI = 0 ∧ ⋀ x_i I = I x_i ∧ ⋀ x_i J = J x_i ∧ F(x) = 0) holds in ℍ. ∎

**5.2 Rational quaternions are undecidable.** Let ℍ_ℚ = (−1, −1)_ℚ. The same sentence works, because I, J then generate a 4-dimensional ℚ-subalgebra, which is all of ℍ_ℚ, and its centre is ℚ. So H10(ℚ) ≤ Th_∃⁰(ℍ_ℚ), and Real_{Δ=3}(P²(ℍ_ℚ)) is Σ⁰₁-complete, by Bhargava–Burungale (ℤ is Diophantine in ℚ). The same holds for every quaternion division algebra (a, b)_ℚ with a, b ∈ ℤ, with I² = a and J² = b.

**5.3 Commutativity as a scheme.** Applying Theorem B to ∃x∃y (xy − yx ≠ 0) gives one explicit scheme C_comm, with every point on exactly 3 lines, that is faithfully realisable in P²(D) iff D is not commutative. It is the bounded-degree form of the failure of Pappus' theorem.

**5.4 Same theory, same schemes.** Real_{Δ=3}(P²(D)) depends only on Th_∃⁰(D). For example, every quaternion algebra (−1, −1)_R over a real closed field R realises exactly the schemes ℍ realises.

**5.5 Domains.** For a commutative domain R, with points of P²(R) taken as nonzero vectors in R³ up to proportionality, realisability over R equals realisability over Frac R. So it is equivalent to Th_∃⁰(Frac R), not to Th_∃⁰(R). The two agree in degree for:
- every subring of ℚ (Th_∃⁰(Frac R) = Th_∃⁰(ℚ) is Σ⁰₁-complete by Bhargava–Burungale, and Th_∃⁰(R) interprets Th_∃⁰(ℚ) by clearing denominators);
- rings of integers of totally real fields (Bhargava–Burungale, totally real case; Koymans–Pagano for O_K).

For O_K with K not totally real, Th_∃⁰(O_K) is Σ⁰₁-complete (Koymans–Pagano). So the ring version "Real_{Δ=3}(P²(O_K)) ≡ Th_∃⁰(O_K)" holds iff Th_∃⁰(K) is Σ⁰₁-complete, which is H10 for K and is open for example for K = ℚ(i).

Here a Diophantine definition with parameters gives a parameter-free one: quantify over a root of the minimal polynomial of a primitive element. Any other root in K differs from it by an automorphism of K, and that automorphism fixes ℤ.

**5.6 Fields, again.** For commutative D, Sections 2–3 give a second proof of the source Theorems A and B. It uses no cross-ratio, and its wires have 3 points instead of 4.
