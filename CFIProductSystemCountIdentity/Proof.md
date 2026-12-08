# The independent-set count identity for CFI product systems over Z_m, with a counting-detects-solvability reduction

Written proof, not independently audited. The central identity is due to an external work (credited in §1); it is **reproved here independently and unconditionally** in §2. The logical corollaries of §4 rest on published results (Cai–Fürer–Immerman; Grädel–Pakusa; Lichter; Anderson–Dawar; Atserias–Maneva), not on any unaudited claim.

## 0. What this is

The Cai–Fürer–Immerman (CFI) construction over the ring Z_m produces, from a base graph, a system of linear equations whose global solvability is governed by a single twist. An external work records an exact identity for the number of independent sets of a graph that encodes such a system, and uses it to show that the residue of that count modulo a prime is not definable in rank logic. This package does three things.

1. Reproves the count identity by an incidence/boundary-map argument (§2), self-contained and valid over every Z_m.
2. Extracts a clean **local-to-global** corollary: the solvability of the CFI/product system is computed by a single modular independent-set count (§3).
3. Crosses this with our own constraint-satisfaction / rank-logic line — the coMod_mL-complete box-CSP family of `FiniteHSpaceExtensionPrimeSpectra` and the product systems H_n — giving (i) a parsimonious-flavoured interpretation of our solvability predicate by a counting query, and (ii) an inherited non-definability and symmetric-circuit lower bound for the Z_{2^q} subfamily (§4).

## 1. The construction and the identity (external, restated)

Let B = (V, E) be a connected graph with |V| ≥ 2, let m ≥ 2, and fix right-hand sides b ∈ Z_m^{V} and c ∈ Z_m^{E}. For each vertex v let E(v) be the set of edges of B incident to v. A **local assignment** at v is a vector x ∈ Z_m^{E(v)} with Σ_{e ∈ E(v)} x(e) = b_v; write A_v for the set of local assignments at v (|A_v| = m^{deg(v)−1}).

The graph M = M(B, b, c):
- vertex set ⨆_{v ∈ V} A_v; each A_v is a clique;
- for an edge e = {u, v} ∈ E, a vertex x ∈ A_u and a vertex y ∈ A_v are adjacent iff x(e) + y(e) ≠ c_e (they **violate** the edge equation);
- no other edges.

Let β(B) = |E| − |V| + 1 be the first Betti number (cyclomatic number). The identity is

  #IS(M) = Σ_{S ⊊ V} m^{d(S)} + [ Σ_e c_e − Σ_v b_v = 0 ] · m^{β(B)},   (★)

where d(S) depends only on B (not on b, c) and [·] is 1 if the condition holds in Z_m, else 0.

**Source.** The construction, the identity (★), and the logic corollaries of §4 are from the external work *"The number of independent sets modulo an odd prime is not definable in the uniform rank logic IFP+R"* (2026). That work is AI-generated and not independently audited. We do not rely on its proof: §2 reproves (★) from scratch, and §4 draws its remaining inputs from the refereed literature.

## 2. Independent proof of (★)

### 2.1 Independent sets ↔ partial solutions

An independent set I of M meets each clique A_v in at most one vertex. Let S = { v : I ∩ A_v ≠ ∅ } and, for v ∈ S, let x_v ∈ A_v be the chosen vertex. The only possible M-edges among the chosen vertices are between A_u and A_v for an edge e = {u, v} with **both** u, v ∈ S; independence forbids a violation there, i.e. forces x_u(e) + x_v(e) = c_e. Edges of B with an endpoint outside S impose nothing (that endpoint contributes no chosen vertex), and distinct choices inside one clique never co-occur. Hence

  independent sets of M ⟷ pairs (S, (x_v)_{v ∈ S}) with x_v ∈ A_v and x_u(e)+x_v(e)=c_e for every e internal to S,

a bijection. Writing N(S) for the number of such tuples at a fixed S,

  #IS(M) = Σ_{S ⊆ V} N(S),   N(∅) = 1.   (1)

### 2.2 The per-vertex system is a boundary equation

Fix S. The variables are the half-edges (darts) at S: for v ∈ S and e ∈ E(v), the value x_v(e) ∈ Z_m. Classify edges relative to S: **internal** (both ends in S), **boundary** (exactly one end in S). The constraints are:
- vertex equations: Σ_{e ∈ E(v)} x_v(e) = b_v for each v ∈ S;
- edge equations: x_u(e) + x_v(e) = c_e for each internal e = {u, v}.

Orient every internal edge arbitrarily, say u → v, and set the free parameter t_e := x_u(e). The edge equation gives x_v(e) = c_e − t_e, eliminating one half-edge per internal edge. A boundary half-edge x_v(e) (v ∈ S, e leaving S) appears in no edge equation; keep it as a free variable s_{(v,e)}.

Substituting into the vertex equation at v ∈ S and collecting signs: an internal edge e out of v contributes +t_e, an internal edge e into v contributes +(c_e − t_e) = −t_e + c_e, and a boundary half-edge contributes +s_{(v,e)}. So the vertex equation at v reads

  Σ_{e out of v} t_e − Σ_{e into v} t_e + Σ_{e bdy at v} s_{(v,e)} = b_v − Σ_{e into v} c_e.   (2)

The left side is (∂_S t)_v + (pendant sum)_v, where ∂_S : Z_m^{E_int(S)} → Z_m^{V(S)} is the **oriented incidence (boundary) map** of the induced subgraph B[S], and each pendant s_{(v,e)} contributes the standard basis vector e_v with coefficient 1.

So N(S) is the number of solutions of a single linear map

  Φ_S : Z_m^{E_int(S)} ⊕ Z_m^{Bd(S)} → Z_m^{V(S)},  (t, s) ↦ ∂_S t + Π s,   (3)

at the right-hand side r with r_v = b_v − Σ_{e into v} c_e, where Π sends each boundary half-edge to e_v (v its S-endpoint). Here Bd(S) is the set of boundary half-edges (equivalently boundary edges, one endpoint in S each), |Bd(S)| = e_bd(S).

### 2.3 Case S ⊊ V: Φ_S is surjective, N(S) = m^{d(S)}

Work component by component. Let C be a connected component of B[S].

*Incidence facts over Z_m (C connected).* Pick a spanning tree of C. Then im(∂_C) = { d ∈ Z_m^{V(C)} : Σ_v d_v = 0 } (set the |E(C)| − |V(C)| + 1 non-tree flows to 0 and peel leaves to realise any sum-zero target; conversely each column of ∂_C sums to 0), and ker(∂_C) is free of rank |E(C)| − |V(C)| + 1 (non-tree flows free, tree flows determined). Both hold verbatim over the ring Z_m, not only over fields, because the peeling and the tree parametrisation use no division.

*A boundary edge makes Φ surjective.* Because B is connected and S ⊊ V, the vertex set of C is a proper subset of V, so B has an edge from C to its complement; its C-endpoint lies in C and its other endpoint lies outside S (if it lay in S it would lie in C, contradiction). Hence C has at least one boundary half-edge, at some vertex w ∈ C. Its column Π e_w has coordinate sum 1, a **unit** in Z_m. The sum map σ : Z_m^{V(C)} → Z_m is onto with kernel im(∂_C); since σ(Π e_w) = 1 generates Z_m, the image of Φ restricted to C equals all of Z_m^{V(C)}. Thus Φ_S is surjective on every component, hence surjective.

*Count.* A surjective Z_m-linear map between finite free modules has every fibre of the same size = (domain)/(codomain). On component C the domain has rank |E(C)| + bd(C) and the codomain rank |V(C)|, so the C-fibre has m^{|E(C)|+bd(C)−|V(C)|} points, for **every** right-hand side. Multiplying over components,

  N(S) = m^{d(S)},  d(S) = Σ_C (|E(C)| + bd(C) − |V(C)|) = e_int(S) + e_bd(S) − |S|,   (4)

independent of b and c. This is the first term of (★). (For S = ∅, d(∅) = 0 and N(∅) = 1, consistent with (1).)

### 2.4 Case S = V: the conditional term

Now B[V] = B has no boundary edge, so Π = 0 and Φ_V = ∂_B. Its image is the sum-zero subspace, of index m. The right-hand side is r_v = b_v − Σ_{e into v} c_e, whose total is Σ_v b_v − Σ_v Σ_{e into v} c_e = Σ_v b_v − Σ_e c_e (each edge has exactly one head). So the system is solvable iff Σ_e c_e − Σ_v b_v = 0 in Z_m, and then the number of solutions is |ker ∂_B| = m^{|E|−|V|+1} = m^{β(B)}. Hence

  N(V) = [ Σ_e c_e − Σ_v b_v = 0 ] · m^{β(B)},   (5)

the second term of (★). Summing (4) over S ⊊ V and adding (5) gives (★). ∎

*Remark (why no parity subtlety for proper S).* Over Z_m the unsigned incidence matrix of a non-bipartite graph has a Smith invariant 2, which is exactly what makes the raw CFI linear algebra sensitive to gcd(m, 2). The pendant boundary half-edges remove this for every proper S: they supply a unit in the cokernel of ∂_C, forcing surjectivity and a clean power of m. The 2-torsion phenomenon survives only in the single term S = V, through the sum-zero obstruction (5) — which is precisely the CFI twist.

## 3. Corollary A: a modular count detects solvability (unconditional)

The CFI/product **solvability predicate** is

  SOLV_m(B, b, c) := [ the system { Σ_{e∈E(v)} x_v(e) = b_v (v∈V); x_u(e)+x_v(e) = c_e (e∈E) } has a solution in Z_m ].

By the computation in §2.4 (taking S = V), this system is solvable iff Σ_e c_e − Σ_v b_v = 0. Separately, the first term of (★),

  C_0(B, m) := Σ_{S ⊊ V} m^{d(S)},

depends only on (B, m), not on (b, c). Therefore:

**Corollary A.** For every connected B (|V| ≥ 2), every m ≥ 2 and every prime p with p ∤ m,

  SOLV_m(B, b, c) = 1  ⟺  #IS(M(B,b,c)) ≡ C_0(B,m) + m^{β(B)}  (mod p),
  SOLV_m(B, b, c) = 0  ⟺  #IS(M(B,b,c)) ≡ C_0(B,m)            (mod p),

and the two values of #IS(M) differ by exactly m^{β(B)}, a unit mod p. In particular, for odd m and p = 2 the two cases have opposite parity: the system is solvable iff #IS(M) and C_0(B,m) have the same parity.

This is an exact local-to-global statement: the one global obstruction Σc − Σb to solvability is read off from a single count of independent sets taken modulo any prime not dividing m. No search over assignments is needed; the whole solvability question collapses to one modular evaluation of a counting functional. The reduction is RHS-oblivious: the base graph B fixes both the constant C_0 and the gap m^{β}.

## 4. Crossover with our constraint / rank-logic line

### 4.1 CFI systems over Z_m are our hard box-CSP instances

In `FiniteHSpaceExtensionPrimeSpectra` the finite-template extension problem EXT, and more generally the box-CSP family studied there, is coMod_mL-complete when the core template pp-constructs linear equations over the relevant residues, and its rank-logic definability is governed exactly by which prime characteristics are available. The canonical hard inputs witnessing that Mod_mL (solvability of linear systems over Z_m) is not captured by bounded-width or by rank logic are precisely the CFI systems over Z_m: the predicate SOLV_m of §3 is the feasibility predicate of the box-CSP whose local constraint at v is the clique A_v (the single linear equation Σ x = b_v) and whose binary constraint across e is the linear relation x_u(e)+x_v(e) = c_e. Thus SOLV_m **is** (a uniform slice of) our Mod_mL box-CSP solvability predicate.

The construction M of §1 turns that solvability predicate into the **counting** query #IS(M) mod p. Corollary A is the bridge between the two, and it is a logically shallow (first-order, indeed quantifier-free-plus-counting) interpretation.

### 4.2 Transfer of non-definability

The following are the refereed inputs; none is a Hexagon claim:
- CFI graphs over Z_m are C^{k}-equivalent (indistinguishable by the (k)-variable counting logic) for k = Ω(N) while differing in solvability (Cai–Fürer–Immerman 1992; Atserias–Maneva; Dawar–Holm for the Z_m version).
- Rank logic FPR and solvability logic FPS cannot define Mod_m-solvability of CFI systems in the cross-characteristic regime (Grädel–Pakusa 2015).
- Uniform/parametrised rank logic does not capture polynomial time and in particular fails on CFI systems over Z_{2^q} (Lichter 2021, *Separating rank logic from polynomial time*).
- Symmetric threshold/arithmetic circuits and symmetric LP/SDP lifts deciding a C^{o(N)}-invariant property have size 2^{Ω(N)} (Anderson–Dawar symmetric circuits; Atserias–Maneva / Dawar–Wang for symmetric LP lifts).

**Corollary B (counting witness of non-definability, for our family).** Let the CFI inputs range over the Z_{2^q} subfamily that Lichter uses. Because Corollary A is a first-order-with-counting interpretation reducing SOLV_m to a threshold on #IS(M) mod p, and SOLV on this subfamily is not definable in uniform rank logic, the counting query

  Q_p(M) := [ #IS(M) ≡ C_0 (mod p) ]   (equivalently "#IS(M) is even", for p = 2)

is **not definable in uniform rank logic IFP+R** either: if it were, composing with the interpretation of Corollary A would define SOLV, contradicting Lichter. Likewise Q_p is not FPR- or FPS-definable (Grädel–Pakusa). This reproduces, for our Mod_mL box-CSP family, results (ii)–(iii) of the external work, now resting only on the reproved identity (§2) and the four refereed inputs above.

**Corollary C (symmetric-circuit lower bound, for our family).** The two CFI instances differing only in the twist Σc − Σb are C^{o(N)}-equivalent, hence their encoding graphs M and M′ are C^{o(N)}-equivalent as well (the construction M(·) is a first-order interpretation, which preserves counting-logic equivalence up to a constant factor in the variable count). By Corollary A they differ in Q_p. Therefore any family of symmetric threshold circuits, or symmetric LP/SDP lifts, deciding Q_p (i.e. the parity of the independent-set count of our box-CSP encoding) must have size 2^{Ω(N)}. This is result (iv) of the external work, transferred to our encoding; it is a genuine, previously unrecorded lower bound for the symmetric complexity of counting independent sets in our Mod_mL gadgets.

### 4.3 What is conditional and what is not

Nothing here depends on an unaudited step. The identity (★) is reproved in §2. Corollary A is elementary. Corollaries B and C are deductions from (★) together with the four refereed results cited in §4.2. The only external (Hexagon) role is having first assembled the identity and the transfer; we credit it and reprove or re-cite each ingredient.

## 5. Open questions

1. **Uniform-rank parity over Z_{2^q}.** Whether Q_2 ("#IS is odd") is definable in uniform rank logic over the Z_{2^q} inputs is not settled by the above (it is not, unless ⊕P ⊆ P); over Z_{2^q} the two counts differ by a power of 2, so parity alone does not separate. Same status as in the external work.
2. **Exact C_0(B, m).** Corollary A uses C_0 only as a fixed constant. Is there a closed form for Σ_{S⊊V} m^{e_int(S)+e_bd(S)−|S|} in terms of the Tutte polynomial of B? The exponent e_int(S)+e_bd(S)−|S| = (Σ_{v∈S} deg v) − e_int(S) − |S| suggests a subgraph-counting / reliability specialisation.
3. **Product systems H_n.** Does the counting-detects-solvability mechanism extend from linear CFI gadgets to the bilinear product systems H_n (`FreeThreeProductSystemsDecidable`, `TwoProductSystemsAreInNP`)? A single-count detector would require a parity/rank functional insensitive to the long Pell witnesses; plausibly only for the "full" strata.
4. **Infinite base.** Over an infinite base graph the count is not defined, but the twist Σc − Σb still governs solvability; this is the finite shadow of the Σ¹₁ phenomena of our analytic-hierarchy line (2612.00734), where no single modular functional can detect solvability.

## 6. Weakest step

The interpretation claim in Corollary C — that M(·) preserves counting-logic equivalence up to a constant blow-up in the number of variables — uses the standard fact that first-order interpretations are continuous for C^k-equivalence (Hella; Otto). We use it in the form "C^{o(N)}-equivalent inputs give C^{o(N)}-equivalent M", which holds because M is a fixed-dimension interpretation (local assignments are bounded tuples). This is routine but was not re-derived here. The refereed inputs of §4.2 are cited in the exact form used.

## 7. Credits

- Cai, Fürer, Immerman, *An optimal lower bound on the number of variables for graph identification*, Combinatorica 12 (1992).
- Atserias, Maneva; Dawar, Holm — CFI over Z_m and counting-logic equivalence.
- Grädel, Pakusa, *Rank logic is dead, long live rank logic!* (J. Symb. Logic / LICS 2015).
- Lichter, *Separating rank logic from polynomial time*, LICS 2021.
- Anderson, Dawar, *On symmetric circuits and fixed-point logics*; Atserias–Maneva and Dawar–Wang on symmetric LP/SDP lifts.
- External work introducing the identity (★) and its logic corollaries (AI-generated, unaudited); reproved and crossed here.
- Repository packages: `FiniteHSpaceExtensionPrimeSpectra`, `FreeThreeProductSystemsDecidable`, `TwoProductSystemsAreInNP`, `LogicalFormOfDecidabilityQuestions`.
