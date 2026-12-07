# Rank-one loci, tensor rank, and other standard tensor problems

> **Note added after a literature check.** Theorem C is a corollary of Shitov (arXiv:1611.01559), Thm 2, where the tensor and the rank bound do not depend on the extension ring, together with a classical polynomial that has roots everywhere locally and none in Q. Theorem A is a tensor re-encoding of the orbit undecidability recorded by Dixon (Canad. J. Math. 37, 1985, a remark after Mikhailova) and proved by Bogopolski–Martino–Ventura (Trans. AMS 362, 2010); see the note at the top of [LowOrderTensors](LowOrderTensors.md).

## Summary

1. Main survivor (Thm A, PROVED): a fixed integral 3-tensor, i.e. a fixed bilinear map T: Q^n × Q^m → Q^p. Rank-one connectivity in the fixed matrix space L = ker T̂ ⊂ Q^{n×m} (moves by pencils of rank-≤1 matrices) is c.e.-complete. Equivalently, line-chain connectivity on a fixed linear section of a Segre variety. The answer is the same over every field of characteristic 0, including C, and the marks connect over every F_p.
2. Honest caveat: Thm A uses only Mikhailova plus a linear hub gadget. The paper's elliptic curves, stable maps and smoothing are unnecessary in Segre form, because Segre lines move one factor at a time. The price is that the t:lines part (2) analogue (degree ≤ D curves) fails for this construction.
3. Two minor survivors. Thm B (PROVED, elementary) is the Segre analogue of t:fano: every projective scheme is the Fano scheme of the rank-one locus of a matrix space. Thm C (PROVED MODULO Shitov 2016 Thm 2): Q-tensor rank stays H10(Q)-hard under the promise that the rank is ≤ r over R, over every Q_p, and over fields of degrees 2 and 3.
4. Dead: rank-one-locus universality (Mumford 1970), subgroup and orbit membership for tensor isotropies (renamed Mikhailova), min-rank over Q (Buss–Frandsen–Shallit/Shitov), MPS/MPO (Kliesch–Gross–Eisert, De las Cuevas et al., Bui). Tensor isomorphism over Q is dead as an H10 target: the transporter is a torsor under a linear group.
5. Ranked by standardness: Cor A2 (fixed linear system of quadrics, conjugacy graph) ≈ Thm A (rank-one elements of a fixed matrix space) > Thm C (tensor rank, promise) > Thm B (Fano scheme of a rank-one locus). The best next target is a fully symmetric cubic Thm A, plus the bounded-degree upgrade on an abelian variety.

---

## 1. Results

Conventions. K is a field. For nonzero v ∈ V and X ∈ V⊗V, write v ∧₁ X for the image of v⊗X in Λ²V⊗V (antisymmetrize the first two slots). Write v ∧₂ X ∈ V⊗Λ²V similarly, using the last two slots of X⊗v. Both are bilinear in (v, X) with integer coefficients. Then v ∧₁ X = 0 iff X ∈ Kv⊗V, and v ∧₂ X = 0 iff X ∈ V⊗Kv.

**Lemma 0.** For nonzero v, w: X ∈ Kv⊗V and X ∈ V⊗Kw iff X ∈ K·(v⊗w). (Column space ⊂ Kv and row space ⊂ Kw.)

### Theorem A (rank-one connectivity of a fixed matrix space): PROVED

**Statement.** There are a fixed bilinear map T: Q^n × Q^m → Q^p with integer coefficients, a fixed b₀ ∈ Q^n, and a computable sequence b_w ∈ Q^n indexed by words, with the following properties. The decision problem is ZG(T): input b_w, fixed T and b₀. Question: is there an alternating chain of nonzero vectors b₀, c₁, b₁, c₂, …, c_k, b_k = b_w (projectively) with T(b_{i−1}, c_i) = 0 = T(b_i, c_i)?

1. ZG(T) over Q is c.e.-complete.
2. For every field L ⊇ Q, the answer over L (all vectors in L^n, L^m) equals the answer over Q.
3. Over every finite field F_p (reduce T mod p), b₀ and b_w are connected for every w.

Equivalent forms, with L := {M ∈ K^{n×m} : T̂(M) = 0}, where T̂ is the linear map induced by T:
- (rank-one form) Rank-one elements of L are exactly the b⊗c with T(b,c) = 0. Two of them span a pencil of rank-≤1 matrices iff they share a row factor or a column factor, and such a pencil lies in L automatically. So ZG(T) is connectivity of M₀ = b₀⊗c₀ and M_w = b_w⊗c_w′ (any rank-one elements of L through b₀, b_w) by chains of pencils of rank-≤1 matrices inside the fixed space L.
- (line-chain form) X := Seg(P^{n−1}×P^{m−1}) ∩ P(L) is a fixed projective variety over Q, cut out by quadrics in P(L). Line-chain connectivity of the rational points M₀, M_w in X is c.e.-complete and invariant under every characteristic-0 field extension. Every line in a Segre variety lies in a fibre: its two projections have degrees e₁ + e₂ = 1, as in the paper's §2.1. So chains of lines in X are exactly walks of the bipartite zero-graph: points of X are edges (b,c) of that graph, and a line keeps one endpoint fixed.

**Construction.**
Let G = ⟨x₁..x_l | r₁..r_s⟩ be the Nies–Sorbi group (paper line 1185). Any f.p. group with c.e.-complete word problem gives parts 1–2; Nies–Sorbi's lack of finite quotients is used only for part 3. Let F be free on the x_i, τ: F → G, and Γ = ⟨(x_i,x_i), (r_j,1)⟩ ≤ F×F the Mikhailova subgroup, so (w,1) ∈ Γ ⟺ τ(w) = 1 (paper eq. member). Let ρ: F → SL₂(Z) be the paper's faithful embedding (line 1206). For (u,v) ∈ F×F put R(u,v) = diag(ρ(u), ρ(v)) ∈ SL₄(Z).

Put V = K^{4×4} with Γ acting by left multiplication X ↦ R(γ)X. Let 𝒢 = {1} ∪ {R(γ) : γ a listed generator of Γ}, a finite set of integer matrices acting on V.
- B = V_L ⊕ V_R (two copies of V), n = 32.
- C = ⊕_{g∈𝒢} (V⊗V), written c = (c_g)_g.
- T = (T_L, T_R), with
 T_L(b_L, c) = ( b_L ∧₁ c_g , (g b_L) ∧₂ c_g )_{g∈𝒢},
 T_R(b_R, c) = ( (g^{−1} b_R) ∧₁ c_g , b_R ∧₂ c_g )_{g∈𝒢}.
 These are bilinear with integer coefficients, because each g^{±1} is an integer matrix of determinant 1.
- b₀ = (I₄, 0) and b_w = (R(w,1)·I₄, 0) = (diag(ρ(w), I₂), 0), which is computable.

**Neighbourhoods.** Put N(b) := {c : T(b,c) = 0} and N_L(v), N_R(w) likewise, with N_L(0) = N_R(0) = C. The target splits as P_L ⊕ P_R, so N(b) = N_L(b_L) ∩ N_R(b_R). By Lemma 0, for v, w ≠ 0:
 N_L(v) = ⊕_g K·(v ⊗ gv),  N_R(w) = ⊕_g K·(g^{−1}w ⊗ w).
Call nonzero c *left-anchored at [v]* if c_g ∈ K(v⊗gv) for all g. The anchor is unique: a nonzero component c_g = λ v⊗gv has column space Kv. *Right-anchored at [w]* is defined the same way. Then [b] is a neighbour of c iff (b_L = 0 or [b_L] = ℓ(c)) and (b_R = 0 or [b_R] = r(c)), where ℓ(c), r(c) are the anchors if they exist. Hence N^∨(c) := {[b] : c ∈ N(b)} is one of three things:
- the projective line joining [ℓ(c):0] and [0:r(c)], if both anchors exist;
- a single point, if one anchor exists;
- empty, if neither does.
If both exist, then v⊗gv ∝ g^{−1}w⊗w for each g in the support, so r(c) = [g·ℓ(c)] for every g with c_g ≠ 0.

**Invariant.** Let 𝒪 = {[h] : h ∈ R(Γ)} ⊂ P(V). Say [b] is *good* if b_L = 0 or [b_L] ∈ 𝒪, and b_R = 0 or [b_R] ∈ 𝒪. Suppose [b] is good, c ∈ N(b) and c ≠ 0.
- If b_L ≠ 0, then c is left-anchored at [b_L] ∈ 𝒪, and any right anchor equals [g b_L] ∈ 𝒪.
- If b_L = 0, then c is right-anchored at [b_R] ∈ 𝒪, and any left anchor equals [g^{−1} b_R] ∈ 𝒪.
So every point of N^∨(c) is good. By induction every b reachable from b₀ is good. In particular, a reachable [x:0] has [x] ∈ 𝒪.

**Moves realize the group.** For h ∈ R(Γ) and g ∈ 𝒢:
 [h:0] — c = e_g⊗(h⊗gh) — [0:gh] — c′ = e₁⊗(gh⊗gh) — [gh:0].
Here c is left-anchored at h and right-anchored at gh, and c′ is anchored at gh on both sides. Reversing the two steps gives [h:0] → [g^{−1}h:0]. So the reachable left vertices are exactly {[x:0] : [x] ∈ 𝒪}.

**Decoding.** Suppose [R(w,1)] = [R(γ)] for some γ = (u,v) ∈ Γ. Then diag(ρ(w), I) = λ·diag(ρ(u), ρ(v)), so ρ(v) = λ^{−1}I with determinant 1, hence λ = ±1. But −I ∉ ρ(F), which is free and so torsion-free, hence λ = 1. Faithfulness of ρ gives v = 1 and u = w. So b_w is reachable ⟺ (w,1) ∈ Γ ⟺ τ(w) = 1.

**Proof of 1–3.** The problem is c.e.: enumerate chains, which are finite certificates checked by exact linear algebra. Hardness follows from the c.e.-completeness of the identity-word set of G (paper line 1185). Part 2: every computation above (Lemma 0, the anchors, the invariant) is valid verbatim over any field L of characteristic 0, and Z ⊂ L keeps ρ faithful. So the reachable set from b₀ over L is the same set of rational points. Part 3: over F_p the same analysis holds with R reduced mod p. As in the paper's §(Reduction) argument (line 1226), F/ker(ρ mod p) is finite and G has no nontrivial finite quotient. So some u ∈ ker τ has ρ(u) ≡ ρ(w) mod p, and (u,1) ∈ Γ moves b₀ to b_w. ∎

**Remarks.**
- (a) Only Mikhailova is used. The hypersurface proof needs E^8 because a linear action makes the joining family {[sv : t gv]} contain whole linear spaces of left vertices. In the Segre/zero-graph form, the hubs N_L(v) never contain two left vertices: c ∈ N_L(v) ∩ N_L(v′) forces v ∥ v′.
- (b) The analogue of t:lines part (2) fails here. X contains the hub bundle {([v:0], e_g⊗(v⊗gv))} over all of P(V), so cubic rational curves join all left vertices. A bounded-degree version would need vertices on an abelian variety. The symmetric-slice trick of Thm B can restrict vertices to any quadric-cut subvariety, but non-linear automorphisms (no invariant ample class on E² under SL₂(Z), since positive-definite forms have finite isometry groups) break bilinearity of the edge conditions. OPEN.
- (c) In characteristic p the group R(Γ) mod p is finite, so the problem is decidable over every field of positive characteristic.

**Corollary A2 (fixed linear system of quadrics): PROVED.** Let V′ = B ⊕ C. Let N_B: B×B → K^{2n−1} and N_C: C×C → K^{2m−1} be polynomial multiplication (identify B with polynomials of degree < n). These maps are symmetric and nonsingular over every field. Define the symmetric bilinear map
 β((b,c),(b′,c′)) = ( T(b,c′) + T(b′,c), N_B(b,b′), N_C(c,c′) ).
In the conjugacy graph of β (x ~ y iff β(x,y) = 0, i.e. x and y are conjugate for every quadric of the fixed system), N_B and N_C force (b = 0 or b′ = 0) and (c = 0 or c′ = 0). Hence the only edges join (b,0) to (0,c′) with T(b,c′) = 0, and every vector with b, c both nonzero is isolated. So conjugacy-graph connectivity for this fixed partially symmetric tensor β ∈ Sym²V′* ⊗ K^q has properties 1–3 of Thm A. ∎ (Compare Theorem R3 of the low-order chapter.)

### Theorem B (Segre analogue of t:fano): PROVED (elementary; uses the paper's §2.1 degree argument)

**Statement.** Let Y ⊂ P(V) be a closed subscheme cut out by quadrics Q₁..Q_k. By a classical result attributed to Mumford (1970; not read here), every projective scheme is such a Y after a Veronese re-embedding. Put B = V⊗K², C = V, and
 L = {M ∈ B⊗C = V⊗K²⊗V : each slice M_j ∈ Sym²V, ⟨Q_i, M_j⟩ = 0 ∀ i, j}.
Then, scheme-theoretically, R(L) := Seg ∩ P(L) ≅ Y × P¹, embedded by O_Y(2)⊠O(1). Moreover F₁(R(L)) ≅ Y with universal line Y×P¹, and R(L) contains no planes.

**Proof.** R(L) is the subscheme of P(B)×P(C) cut out by the bilinear equations b_j ∧ c = 0 (b_j⊗c symmetric) and Q_i(b_j, c) = 0. On a test ring with c unimodular (locally c₀ = 1), the symmetry equations give b_{j,k} = c_k b_{j,0}. So b = c⊗t with t := (b_{j,0})_j, and t is unimodular because b is. Then Q_i(b_j,c) = t_j Q_i(c,c) = 0 for all j iff Q_i(c,c) = 0. So R(L) ≅ Y×P¹ via (c,t) ↦ c⊗t⊗c, which is quadratic in c and linear in t. Now apply the paper's §2.1 argument with a = 2: on a line, 1 = 2e_Y + e₁, so the projection to Y is constant. In families the paper's projective-bundle descent argument applies verbatim (lines 128). This gives F₁ = Y with universal line Y×P¹. The same subsection's plane argument (line 152, r = 1) gives F_j = ∅ for j ≥ 2. ∎

The smoothing half of the paper's proof is not needed: a Segre section imposes no smoothness. Novelty is not claimed; this is the expected easy analogue.

### Theorem C (tensor rank with a local-global promise): PROVED MODULO Shitov 2016, Theorem 2

**Statement.** Promise problem. Input: a rational 3-tensor T and an integer r such that rank_S(T) ≤ r for S = R, for S = Q_p (every p), and for S = Q(√2) and S = Q(∛2). Question: is rank_Q(T) ≤ r? This problem is many-one equivalent to H10(Q).

**Proof.** The upper bound is Shitov's Theorem 3 (rank ≤ r over Q is a Diophantine question over Q).

For hardness, take any system f₁ = … = f_t = 0 over Q in variables x. Let h(y) = (y²−2)(y²−17)(y²−34)(y³−2) and form the system g := {f_i(x)·h(y) = 0 : i ≤ t}. Over any integral domain S: if h(y) ≠ 0 then all f_i(x) = 0. So g is solvable over S iff f is solvable over S or h has a root in S. The polynomial h has no rational root. It has a root in R, in every Q_p (a classical fact for 2, 17, 34: one of 2, 17, 34 is a square in each Q_p), in Q(√2) and in Q(∛2).

Shitov's Theorem 2 (arXiv 1611.01559, p. 2) gives T_g, r with rank_S(T_g) ≤ r ⟺ g is solvable in S, for every integral domain S ⊇ Q. It states explicitly that T and r do not depend on S. So the promise holds, and rank_Q(T_g) ≤ r ⟺ f has a rational zero. ∎

This uses only classical padding, not the paper. The same holds for Shitov's rank-3 matrix completion (his Theorem 7, where S may be any commutative ring) and for symmetric rank (his §6, fields).

---

## 2. Candidates set aside

| id | candidate | verdict | rung | reason |
|---|---|---|---|---|
| C01 | universality of rank-one loci of matrix spaces | DEAD | K0 | Mumford 1970 + v₂(P^n) = Seg ∩ P(Sym²) scheme-theoretically |
| C04 | t:lines(2) analogue for Thm A construction | DEAD (this construction) | K3 | cubic curves in the hub bundle join all left vertices |
| C07 | membership in ⟨fixed isotropies⟩ of q = U⊕U | DEAD | K0 | SL₂×SL₂ → SO(2,2) + Mikhailova; renaming |
| C08 | orbit membership under fixed tensor automorphisms | DEAD | K0 | injective orbit map on M₄(Z): Mikhailova |
| C09 | min-rank ≤ 1 over Q ≡ H10(Q) | DEAD | K0 | Buss–Frandsen–Shallit 1999, Shitov 2016 Thm 7 |
| C12 | tensor isomorphism over Q is H10(Q)-hard | DEAD as target | K1 | transporter = torsor under linear algebraic group Stab(x); H¹ with Hasse principle up to BM (Sansuc 1981); over Z decidable (Grunewald–Segal 1980). Decidability over Q is not claimed here. |
| C13 | MPS/MPO chain or gauge formulations | DEAD | K0 | Kliesch–Gross–Eisert 2014; De las Cuevas–Cubitt–Cirac–Wolf–Pérez-García 2016; Bui 2022; gauge equivalence decidable via the fundamental theorem of MPS |
| C14 | slice rank/subrank/border invariants, fixed or promised | DEAD | K1 | blindness theorems of the packages BilinearPresentations and SatisfiabilityAtTheBorder (≤ n−1, padding) |
| C15 | smooth-input promise for rank | DEAD | K1 | no tensor meaning beyond the local promises of Thm C |

## 3. Open questions, ranked

1. Fully symmetric Thm A: a fixed cubic form F/Q with graph u ~ w iff F(u,w,·) = 0 (or iff ⟨u,w⟩ is an isotropic 2-plane) and c.e.-complete connectivity. The obstruction is cliques in coordinate blocks with no cubic monomials.
2. Bounded-degree Thm A: vertices on E^8 inside a Segre section, excluding rational curves of degree ≤ D (analogue of t:lines(2)). This needs a bilinear encoding of non-linear automorphisms; candidate tool: graph of g re-embedded plus the symmetric-slice Veronese forcing of Thm B.
3. Fixed-tensor Shitov over Z: rank_Z(T₀ + nE) ≤ r c.e.-complete for input n.
4. Decidability of tensor isomorphism over Q, written out with effective Galois cohomology (expected decidable; would make C12 a theorem).

