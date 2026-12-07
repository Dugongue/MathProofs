# Time-faithful machines on one smooth hypersurface

> **Note added after a literature check.** Theorem C is not new as a per-word statement: the two-sided bound is in the proof of Ol'shanskii–Sapir (IJAC 11 (2001), Thm 2 and Lemma 1) and is written out per word by Myasnikov–Nikolaev–Ushakov (arXiv:1302.5671), with an upper bound linear in Area(w) + |w|, which is better than the quadratic bound stated below. The unary (NP) half of Theorem D has its group-theoretic core in the same paper (bounded membership in a fixed finitely generated subgroup of F₂ × F₂ is NP-complete) and in Ivanov (arXiv:1606.08036, Prop. 1.1). What this chapter adds is the transfer to one fixed smooth hypersurface, the S-machine route with per-input time bounds, and the binary (NEXP) half. Versions inside one bilinear map are in [MachinesInBilinearMaps](MachinesInBilinearMaps.md); faster clocks and stronger forms of Lemma 2 are in [ClocksAndReadLimits](ClocksAndReadLimits.md).

## Summary

1. The Nies–Sorbi/Mikhailova black box can be replaced. **Every S-machine** (Sapir–Birget–Rips) embeds distance-exactly as a union of components of the line-chain graph of one smooth hypersurface H/Q. This holds over every characteristic-0 field and for steps of degree ≤ D (Thm A; PROVED MODULO t:stacks).
2. Consequence: for every Turing machine M (for example a universal one), one fixed H_M has least chain length d(o,v_u) ≍ (T_M(u)+|u|)^3 **per input**, with both bounds, and d = ∞ off L(M) (Thm B; PROVED MODULO SBR Prop. 4.1 and Lemma 3.1). Linear per-input faithfulness is OPEN. A global T^{1+ε} upper bound holds MODULO Chornomaz–Wagner 2023.
3. On one fixed tensor F_U, line-chain connectivity of marks is c.e.-complete with no bound, NP-complete with the bound in unary, and NEXP-complete with the bound in binary, under poly-time many-one reductions. Marks are given by the input word or by Mordell–Weil coordinates in binary (Thm D).
4. The positivity obstacle is a theorem, not an accident. On rational points of an abelian vertex space every closed guard is a finite union of cosets of pure sublattices (Faltings). So neither "counter ≠ 0" nor "top letter = a" can be guarded, and the only guards available are exactly the S-machine guards ("state = q", "sector = fixed word"). Explicit marks need exponentially many digits (C13).
5. For the paper's own t:lines: Area_G(w) ≤ d(o,v_w) ≤ 2 Area(w)(2|w|+4ρ Area(w)+1) (Thm C). This refines "no recursive bound" to a two-sided Dehn-function statement. Sizes: dim A = 8 and N = 45 are explicit; the degree d has no bound anywhere (the search is computable but untimed).

---

## 0. Setting and conventions

- E = 37a1, E(Q) = Z·P with P of infinite order and trivial torsion. For any char-0 field Ω ⊇ Q, E(Q) → E(Ω) is injective, so mP = m'P in E(Ω) iff m = m'.
- For an abelian variety A/Q embedded in P(V), copies A_L ⊂ P(V⊕0) ("left") and A_R ⊂ P(0⊕V) ("right"). For x, y ∈ A write ℓ(x,y) for the projective line through [x:0] and [0:y].
- A *chain of lines from p to q in H* is a sequence of lines L_1,…,L_k ⊂ H_Ω with p ∈ L_1, q ∈ L_k and L_i ∩ L_{i+1} ≠ ∅. Its length is k. d_H(p,q) is the least length, or ∞.
- t:stacks = Theorem `t:stacks` of 2612.00619 (line 373); t:lines = Theorem `t:lines` (line 1173).

## 1. Graph realization

**Lemma 1 (closed correspondences are admissible).** Let X ⊂ P(V) be a projective Q-scheme such that X_{Q̄} contains no rational curve (for example any closed subscheme of an abelian variety). Let R ⊂ X × X be a closed subscheme with R = R^T (symmetric). Let B_R be the bipartite graph on X(Ω)_L ⊔ X(Ω)_R with an edge [x:0]—[0:y] iff (x,y) ∈ (R ∪ Δ)(Ω). Fix D ≥ 1. Then there is a smooth hypersurface H/Q containing the union S of all ℓ(x,y), (x,y) ∈ R ∪ Δ, with the following property for every algebraically closed Ω of characteristic 0. The lines of H_Ω, and more generally the images of nonconstant maps P^1 → H_Ω of degree ≤ D, are exactly the lines ℓ(x,y) with (x,y) ∈ (R∪Δ)(Ω). Consequently, for x, x' ∈ X(Ω),

  d_H([x:0],[x':0]) = d_{B_R}(x_L, x'_L) = 2⌈d_R(x,x')/2⌉,

where d_R is the graph distance for the undirected graph on X(Ω) with edge set R(Ω).

*Proof.* (i) *S is projective.* Over R ∪ Δ (closed in X×X), the tautological line subbundles O(−1) pulled back by the two projections lie in the constant bundles V⊕0 and 0⊕V. Their sum is a rank-2 subbundle, and its projectivization maps properly to P(V⊕V). Let S be the reduced image; it is closed by properness. Reducedness is only for concreteness: t:stacks accepts any projective scheme.

(ii) *Rational curves of S.* Let C ⊂ S_Ω be an irreducible rational curve. If C ⊂ P(V⊕0) ∪ P(0⊕V), then by irreducibility C lies in one block. S meets the left block in points [x:0] with x ∈ X, so C ⊂ X_L, contradicting the absence of rational curves. Otherwise the projections π_L, π_R are defined on a dense open subset of C. A point [λx:μy] of S with λμ ≠ 0 has [x] ∈ X and [y] ∈ X, so the projections give rational maps from the normalization P^1 into X. These extend to morphisms (smooth curve, projective target) and are constant, say with values x_0 and y_0. Hence C ⊂ ℓ(x_0,y_0). Because the embedding of X is injective, the interior point [λx_0:μy_0] determines (x_0,y_0), and it lies in the image only if (x_0,y_0) ∈ R∪Δ. So every rational curve in S is one of the joining lines.

(iii) *Passing to H.* By t:stacks (degrees 1..D, n = 0, after a linear inclusion), there is a smooth H ⊃ S with M̄_{0,0}(S,e) = M̄_{0,0}(H,e) for 1 ≤ e ≤ D, after any base change. A nonconstant P^1 → H_Ω of degree ≤ D is a stable map with no marks and therefore factors through S. By (ii) its image is a joining line. Conversely every joining line lies in S ⊂ H.

(iv) *Reading chains as paths.* Two distinct joining lines ℓ(x,y) ≠ ℓ(x',y') meet only at a common endpoint: an interior point recovers both endpoints, and ℓ(x,y) meets the left block only in [x:0]. The point [x:0] lies on ℓ(a,b) iff a = x. A shortest chain therefore has pairwise distinct consecutive lines meeting at vertices, so it is a path in B_R of the same length, and conversely. Hence d_H = d_{B_R}. Finally, contracting every Δ-edge of B_R maps it onto the R-graph, so d_R ≤ d_B. An R-path x_0,…,x_k lifts by alternating sides, using R = R^T, plus one Δ-edge if k is odd. So d_B ≤ d_R + 1, and d_B is even between two left vertices. ∎

*Remarks.* (1) Nothing about group actions is used; the paper's automorphism families are the special case where R is a union of graphs of automorphisms. Graphs g|_{Z_g} of morphisms on closed subsets, and arbitrary closed correspondences, are equally admissible. (2) Lines over Q: if the edge relation sends Q-points to Q-points (the case below), a chain between rational marks uses lines defined over Q with rational junctions.

**Lemma 2 (trace of closed guards on rational points; supports the kills).** Let A = E^a. Every closed V ⊂ A^r (r ≥ 1) satisfies V(Q) = ⋃_{i=1}^{t} (c_i + L_i) inside A(Q)^r ≅ Z^{ar}, with each L_i a *pure* (saturated) sublattice.
*Proof.* Faltings (Mordell–Lang for abelian varieties, Ann. of Math. 133 (1991), and "The general case of S. Lang's conjecture", 1994) gives V(Q) = ⋃ (c_i + H_i) with H_i subgroups. The Zariski closure of H_i is an algebraic subgroup whose identity component is the abelian subvariety B_i corresponding to the Q-span of H_i, because End(E) = Z and abelian subvarieties of E^{ar} correspond to Q-subspaces of Q^{ar}. Its rational points are the saturation L_i ⊇ H_i, and c_i + B_i ⊂ V. ∎ PROVED MODULO Faltings.

## 2. Result A: S-machines on one smooth hypersurface

**S-machines** (SBR §4, lines 1515–1600 of the arXiv source of math/9811105; S-graphs, Chornomaz–Wagner §3, guards at line 493 of the arXiv source of 2304.07603).
- Hardware: sets Q_1,…,Q_{n+1} (state letters) and Y_1,…,Y_n (tape letters).
- Admissible words: q_1 u_1 q_2 ⋯ u_n q_{n+1} with u_j a reduced word in F(Y_j).
- A rule replaces some state-letter subwords U_i = q_ℓ u_ℓ ⋯ q_r by V_i = x q'_ℓ u'_ℓ ⋯ q'_r y, followed by free reduction. A rule is applicable iff the mentioned state letters match and each inner sector u_ℓ,…,u_{r−1} equals the fixed word in U_i.
- The effect: inner sectors are reset to fixed words; sector ℓ−1 is right-multiplied by x and sector r is left-multiplied by y; state letters change.
- Machines are symmetric (τ^{-1} is a rule). d_𝒮(W,W') is the least number of rule applications.

**Theorem A (S-machine realization).** Let 𝒮 be an S-machine with n sectors and fix D ≥ 1. There are:
- an abelian variety A = E^{4n'+1}, where n' is the number of sectors with nonempty alphabet;
- a smooth hypersurface H_𝒮 ⊂ P^N over Q with N = 5 dim A + 5;
- a computable injection W ↦ v_W from admissible words to Q-points of H_𝒮.

These satisfy, for every char-0 field Ω and all admissible W, W',

  d_{H_𝒮,Ω}(v_W, v_{W'}) = 2⌈d_𝒮(W,W')/2⌉,

and the same holds for chains of images of maps P^1 → H of degree ≤ D. In particular v_W and v_{W'} are joined by a chain iff W and W' are connected in 𝒮, and then by rational lines with rational junctions.

*Proof.*
- *Free groups.* For each sector j with Y_j = {y_1,…,y_m} ≠ ∅, let ρ_j: F(Y_j) → SL_2(Z), y_i ↦ U^i V U^{-i}. This is faithful (2612.00619, line 1206).
- *Sector points.* Send a matrix M to the point M·P := (m_{11}P, m_{21}P, m_{12}P, m_{22}P) ∈ E^4. This is injective on SL_2(Z), and over every char-0 Ω (§0).
- *Configuration points.* Fix an injection ι from the finite set of state vectors ∏Q_i into Z. The point of W = q_1u_1⋯q_{n+1} is x_W = (ι(q)P, (ρ_j(u_j)·P)_j) ∈ E × (E^4)^{n'}.
- *Rules as automorphisms.* Left multiplication M ↦ gM and right multiplication M ↦ Mg by fixed g ∈ SL_2(Z) are Z-linear in the entries, so they act as automorphisms of E^4 over Q. Resetting an inner sector from the fixed word u to the fixed word u' is translation by (ρ(u')−ρ(u))·P; the guard below fixes that sector at a single point. Changing state q ↦ q' is translation by (ι(q')−ι(q))P on the first factor.
- *Rules as closed relations.* For a rule τ and a pair of state vectors (q,q') compatible with τ, let Z_{τ,q} ⊂ A be the closed set {first coordinate = ι(q)P} ∩ {each guarded inner sector = its fixed point}; this is a finite intersection of points times factors. Let φ_{τ,q,q'} be the composite automorphism of A. Put R_τ = ⋃_{(q,q')} Γ(φ_{τ,q,q'}|_{Z_{τ,q}}), a finite union of graphs of morphisms on closed sets, hence closed. Put R = ⋃_τ R_τ, a union over all rules including inverses.
- *Symmetry.* The guard of τ^{-1} is the image φ(Z_τ), so R_{τ^{-1}} = R_τ^T and R is symmetric.
- *Exactness on configuration points.* By construction (x_W, x_{W'}) ∈ R_τ iff τ applies to W and yields W'; free reduction is automatic because points encode group elements. Let x = x_W, and let z ∈ A(Ω) with (x,z) ∈ R. Then z = φ(x) for some rule whose guard holds at x, so z = x_{τW}; or x = φ(z) with z ∈ Z, so z = φ^{-1}(x) = x_{τ^{-1}W}. Either way z is a configuration point. Hence the R-graph component of every configuration point consists of configuration points, and it is isomorphic to the 𝒮-component through W ↦ x_W.
- *Hypersurface and marks.* Apply Lemma 1 with X = A embedded in P^{2a+1}, a = dim A (a generic projection of any projective embedding over Q; the center avoids the secant and tangent varieties). This gives P(V⊕V) = P^{4a+3}. S has dimension ≤ a+1, and t:stacks adds r = a+2 normal coordinates, so N = 5a+5. Set v_W = [x_W : 0]. All maps are defined over Q and send Q-points to Q-points. ∎

Status: **PROVED MODULO t:stacks** (2612.00619, Thm 4.1, line 373), plus faithfulness of ρ (paper line 1206) and Faltings only through Lemma 2 (not used in Thm A itself).

## 3. Result B: per-input cubic time faithfulness

Let M be any multi-tape nondeterministic TM. For u ∈ L(M), let T_M(u) be the least length of an accepting computation on u; T_M(u) = ∞ off L(M). For deterministic M this is the running time.

**Theorem B.** There are a smooth hypersurface H_M/Q (one for each D), a Q-point o, a computable map u ↦ v_u, and constants 0 < c_1 ≤ c_2 depending only on M, such that for every word u and every char-0 field Ω:

  c_1 (T_M(u)+|u|)^3 ≤ d_{H_M,Ω}(o, v_u) ≤ c_2 (T_M(u)+|u|)^3   if u ∈ L(M),
  d_{H_M,Ω}(o, v_u) = ∞   if u ∉ L(M).

The same holds for chains of images of degree-≤D maps. On positive inputs some optimal chain consists of rational lines. Taking M universal gives one fixed nondegenerate symmetric tensor F_U = F_{H_U} for all machines (up to the polynomial overhead of universal simulation).

*Proof.* Let M♯ be the machine of SBR Lemma 3.1 (`mach23`, line 1261) built from M; it is symmetric, with properties 1–6. Let 𝒮 = 𝒮(M♯) be the S-machine of SBR §4, σ the configuration encoding (line 3227, |σ(c)| = 4|c|+13k+6), W_0 = σ(c_0), and c_u the input configuration. Apply Theorem A to 𝒮, set o = v_{W_0} and v_u = v_{σ(c_u)}. Then d_H(o,v_u) = 2⌈d_𝒮(σ(c_u),W_0)/2⌉, and we bound d_𝒮.

*(a) The language is preserved.* By SBR Prop. 4.1(2) and Lemma 3.1(1), d_𝒮 < ∞ iff u ∈ L(M).

*(b) Every accepting computation of M♯ from c_u has space ≥ (T_M(u)+|u|)/2 − 1.* Read the three-phase description in the proof of Lemma 3.1 (lines 1323–1373 and 1375–1441).
- Phase 2 is deterministic and injective, and its entry configuration has no phase-2 predecessor (the history-tape head sits at the right marker).
- So any excursion into phase 2 that returns to phase 1 comes back through the same entry configuration.
- Tape 1 changes only in phases 2 and 3. Hence until the first entry into phase 3, every phase-1 configuration has tape 1 equal to u.
- The first entry into phase 3 ends a complete phase-2 run. That run executed, on tapes 1..k starting from the input configuration of u, the whole word s on tape k+1, and s ends in the accept command (first inserted square). So s is the history of an accepting M-computation on u, and |s| ≥ T_M(u) − 1.
- At that moment the space is ≥ |s| + |u|. The tape-splitting and command-splitting steps of Lemma 3.1 change lengths and spaces by constant factors only, computation by computation.

*(c) Some accepting computation of M♯ from c_u has time and space ≤ C(T_M(u)+|u|).* Same proof (lines 1419–1436): the computation writes a shortest accepting history, executes it, then erases.

*(d) Transfer through ψ.* SBR Prop. 4.1(3) (line 3371) gives a one-to-one correspondence ψ between accepting M♯-computations C' from c_u and 𝒮-computations from σ(c_u) to W_0. Its proof (lines 3686–3756) applies to any computation, decomposing it into blocks D_i(τ_i) whose history is an M♯-computation. If C' has time T and space S, then len ψ(C') ∈ [ε_1 S^3, ε_2 T S^2]. A shortest 𝒮-computation is ψ(C') for some C', so by (b)

  d_𝒮 ≥ ε_1 ((T_M(u)+|u|)/2 − 1)^3,

and by (c), taking ψ of the computation from (c),

  d_𝒮 ≤ ε_2 C^3 (T_M(u)+|u|)^3.

Absorb the −1 and the parity rounding into c_1, c_2; note T_M(u) + |u| ≥ 1. ∎

Status: **PROVED MODULO** SBR Prop. 4.1 items (2), (3), (3.2) and the proof of SBR Lemma 3.1 (Sapir–Birget–Rips, Ann. of Math. 156 (2002), arXiv math/9811105), plus Theorem A. The constants are computable from SBR's construction but are not given explicitly there.

**Theorem B' (quasilinear, global).** For every ε > 0 there is H_{M,ε} with the following property. Let T_H(n) := max{ d(o,v_u) : u ∈ L(M), |u| ≤ n }. Then T_H ≼_1 T_M^{1+ε}, and d = ∞ off L(M). Here T_M is the time function and ≼_1 is the equivalence of Chornomaz–Wagner (line 276).
Proof: Theorem A applied to the S-machine 𝒮_ε of Chornomaz–Wagner Thm 1.1. Their guards are equalities with fixed words (line 581) and their transformations are left/right multiplications, so Theorem A applies verbatim through their S-graph ↔ S-machine correspondence (their theorem labelled `th-MG`, line 618). Status: **PROVED MODULO** Chornomaz–Wagner, arXiv:2304.07603 (preprint; refereeing status not checked). No lower bound and no per-input statement is claimed there.

**Remark (why cubic and not linear).** In SBR each M-step costs Θ(S^2) S-rules (blocks D_i, line 3723), and the lower bound comes from S/2k erasing steps each costing Ω(S^2). So the cubic is the true cost of that machine, not slack in the proof.

## 4. Result C: the paper's own t:lines measured by the Dehn function

Notation as in 2612.00619 §11: G = ⟨x_1..x_l | r_1..r_s⟩, Γ ≤ F×F the Mikhailova subgroup, 𝒢 = {1} ∪ {gens of Γ}, ρ = max |r_j|.

**Theorem C.** For every w with τ(w) = 1, in the construction of t:lines,

  Area_G(w) ≤ d_H(o,v_w) ≤ 2·Area_G(w)·(2|w| + 4ρ·Area_G(w) + 1).

The same proof applies to any finite presentation in place of Nies–Sorbi.

*Proof.*
- *Distance as a word length.* The graph is bipartite, and left-to-left two-steps realize exactly the set T = 𝒢^{-1}𝒢 (paper, line 1233). The orbit map is injective, so h·b = (w,1)·b forces h = (w,1), and d = 2|(w,1)|_T. Since T contains every generator and its inverse (because 1 ∈ 𝒢), and each element of T is a product of ≤ 2 generators^{±}, we get |(w,1)|_± ≤ d ≤ 2|(w,1)|_±.
- *Lower bound.* Let a Γ-word of length L, with m letters (r_j,1)^{±}, equal (w,1). Write the diagonal letters between them as u_0,…,u_m. The second coordinate gives u_0⋯u_m = 1 freely. The first gives w = ∏_k p_k r_{j_k}^{±} p_k^{-1} freely, with p_k = u_0⋯u_{k−1}. So Area(w) ≤ m ≤ L.
- *Upper bound.* Take a minimal van Kampen diagram of w with m = Area(w) faces. Peeling faces through the boundary (Lyndon–Schupp, Combinatorial Group Theory, V.1) writes w = ∏_{k=1}^m p_k r_k'^{±} p_k^{-1}. Each p_k is a prefix of the boundary word of an intermediate diagram, whose length is ≤ |w| + ρm. Each r_k' is a cyclic conjugate of a relator, absorbed by lengthening p_k by ≤ ρ. The Γ-word (p_k,p_k)(r_k,1)^{±}(p_k,p_k)^{-1}, multiplied over k, equals (w,1) and has length ≤ m(2(|w| + 2ρm) + 1). ∎

Status: **PROVED MODULO** van Kampen's lemma with the boundary-length bookkeeping. Prior art: Ol'shanskii–Sapir (arXiv math/9811107, 1998) identify distortion *functions* of f.g. subgroups of F_2×F_2 with Dehn functions. That source was seen via search only and not downloaded or read. The per-word two-sided inequality, and its reading as chain length on H, are written here.

Corollary: in t:lines the least chain length is a Dehn-function quantity up to a square. The paper's "no recursive bound" (line 1231) becomes "d(o,v_w) ≥ Area(w)", and Area is not recursively bounded for Nies–Sorbi.

## 5. Result D: complexity on one fixed tensor

**Encoding.** H_U is the fixed hypersurface of Theorem B for a fixed universal multi-tape NTM U. The input is a word u (from which the mark v_u is determined). Equivalently the input is a Q-point of A = E^a given by its Mordell–Weil coordinates n ∈ Z^a in binary; the mark is its left image [nP:0] ∈ H_U. The explicit projective coordinates of v_u have exp(Θ(|u|)) digits (C13), so they are **not** an admissible poly-time input. Field: Q, with every char-0 extension giving the same answers. Fixed: H_U, o. Input: u (or n), and k.

**Theorem D.** For the problems
- CONN_U = { u : d(o,v_u) < ∞ },
- BCONN^1_U = { (u, 1^k) : d(o,v_u) ≤ k },
- BCONN^2_U = { (u, k in binary) : d(o,v_u) ≤ k },

CONN_U is c.e.-complete, BCONN^1_U is NP-complete, and BCONN^2_U is NEXP-complete, all under poly-time many-one reductions (computable reductions for CONN). The same holds with Mordell–Weil-coordinate inputs for membership. For each fixed M with L(M) ∈ NP, plain connectivity CONN_M on H_M equals L(M) and has witnesses of polynomial length; for M deciding SAT it is NP-complete.

*Proof.*
- *Membership.* By Theorem A, d_H ≤ k iff some 𝒮-computation of length ≤ k joins σ(c_u) to W_0 (parity adjusted). Guess the rule sequence and check it by free reduction on admissible words of length ≤ |σ(c_u)| + O(k). This takes time poly(k+|u|): NP for unary k, NEXP for binary k, and c.e. for CONN.
- *Membership for Mordell–Weil inputs n.* Every Ω-neighbour of a lattice point is a lattice point (edges are graphs of automorphisms), guards are linear equations, and steps are integer matrix maps on Z^a, so checking is again poly(k + bitsize(n)).
- *Hardness.* Let L be accepted by an NTM M in time t(n). A universal NTM U simulates M on ⟨M,x⟩ with polynomial overhead: T_U(⟨M,x⟩) ≤ q(t(|x|)+|x|) for x ∈ L. Map x ↦ (⟨M,x⟩, K) with K = c_2 (q(t(|x|)+|x|) + |⟨M,x⟩|)^3, written in unary for t polynomial and in binary for t = 2^{poly}. By Theorem B: x ∈ L ⇒ d ≤ K, and x ∉ L ⇒ d = ∞. CONN is c.e.-hard by taking L c.e.-complete.
- *Mordell–Weil form of the reduction.* u ↦ entries of ρ(σ(c_u)) is poly-time, with linear bit length. ∎

Status: **PROVED MODULO Theorem B** and the standard polynomial-overhead universal NTM.

## 6. Candidates set aside

| id | candidate | verdict | rung | reason |
|---|---|---|---|---|
| C03 | counters nP on E, increment = translation, zero test closed, direct Minsky machine | DEAD | K1 | closed subsets of E are finite or E, so "n ≠ 0" cannot be guarded; Lemma 2 makes every closed guard on E^a(Q) a union of pure-sublattice cosets; SBR line 1654 shows the unguarded branch accepts a^n for every n ∈ Z |
| C04 | base-k integer stacks, push = ×k + c, pop through the fibre of ×k | DEAD | K3 | back-edges reach division points (k^2 torsion translates); "pop wrong c', push c''" returns to the lattice at s−c'+c'', a spurious valid-looking configuration |
| C05 | free monoid/free group stack in SL_2(Z) with a closed guard "top letter = a" | DEAD | K1 | ρ(aF) is Zariski dense in SL_2 (a proper algebraic subgroup is virtually solvable), SL_2 is not in a finite union of proper affine subspaces of A^4, so by Lemma 2 any closed guard containing ρ(aF) contains ρ(F) |
| C06 | naive TM → free-group valence machine guarded by state only | DEAD | K3 | wrong pops leave a negative letter that a later push cancels; in between the machine computes on a fictitious tape, and the endpoint is a genuine configuration not TM-reachable |
| C02 | deterministic in-tree (functional graph) used directly | not realizable directly | K1 | the in-tree lemma is true (Lemma 4 below), but it needs exact reading, which C05 forbids |
| C13 | marks with poly(|u|)-digit explicit coordinates, any abelian vertex space | DEAD | K2 | injectivity needs 2^n marks; #{x ∈ Z^a : ĥ(x) ≤ B} = O(B^{a/2}), so some mark has ĥ ≥ exp(cn) |
| C14 | BORS group (Dehn ≍ T^4) as a per-input route via Thm C | superseded | K1 | only global Dehn equivalence; no per-input lower bound on Area(K(u)) |

**Lemma 4 (in-tree lemma).** In an undirected graph whose edges are oriented so that every vertex has out-degree ≤ 1, suppose the component of c contains a sink h. Then that component is an in-tree rooted at h, and d(c,h) equals the length of the forward orbit from c. *Proof.* A functional graph component has at most one cycle; a sink is the only possible "cycle", so the component has no other cycle and is a tree. In a tree the path is unique, and the forward orbit is such a path. ∎ It is not used, because exact reading is unavailable.

## 7. Sizes and effectivity

- **t:lines as published.** Γ has l + s generators, where (l, s) is the size of the Nies–Sorbi presentation [not read for this chapter]. A = E^8, dim 8. A generic projection embeds A in P^{17} over Q, so P(V⊕V) = P^{35} and dim S ≤ 9. t:stacks needs r ≥ 10 normal coordinates, giving **N = 45** (the paper does not state N; with its unspecified "fixed very ample" embedding, a Segre-cubic choice would give P^{2·3^8−1} instead).
- **Theorem B for a 1-tape M.** M♯ has k' = 2(1+1) = 4 tapes. Counting state letters in σ(c) (line 3232) gives 15k'+6 classes, hence ≤ 15k'+5 = 65 sectors. So dim A ≤ 4·65+1 = 261 and **N ≤ 1310**. The number of S-rules is finite and explicit but not counted here.
- **Where effectivity stops.**
  - N is explicit.
  - The degree d is not bounded by anything in the paper. t:stacks needs d ≥ ℓ + dim P, where ℓ is a generation degree for I_S and P = Proj_M(Sym I) over a stable-map atlas. Both are computable in principle but no estimate is given. The hypersurface is then "general".
  - For the line-only statement (D = 1, which is all Theorems B and D need), a candidate h is checkable by Gröbner tests on Grassmannian charts, as in the t:h10lines proof (line 1246): smoothness, and every line of V(h) lying in S. Dovetailed search therefore terminates, so **H_M is computable, with no time or height bound**.
  - For degree ≤ D, "every rational curve of degree ≤ D in H lies in S" is a constructible condition on Hom_e(P^1,P^N) and is also decidable, again untimed.
  - Effective elimination bounds would in principle give an elementary bound on d and on coefficient heights. That is not carried out (OPEN).
  - The marks v_u are computable. Their explicit coordinates are exponential-size (C13); their Mordell–Weil coordinates are polynomial-size.

## 8. Open questions (ranked)

1. **Linear per-input faithfulness.** Is there an S-machine 𝒮(M) with d_𝒮(σ(c_u),W_0) ≍ T_M(u)+|u| for every u, with both bounds? Chornomaz–Wagner give the upper bound T^{1+ε} only for time functions. A per-input ε-free version would make d_H an exact (linear) clock via Theorem A.
2. **Beyond S-machines.** Lemma 2 allows more than S-machines: guards may be any pure-sublattice coset conditions on the joint matrix entries (for example "sector ∈ ⟨U⟩", meaning m_21 = 0 and m_11 = m_22 = 1), and actions may be any GL_a(Z)-affine maps. Does this richer "lattice-affine symmetric machine" model admit linear-overhead TM simulation with exact reading of bounded data? This is the cleanest route to question 1.
3. **Space.** Find a definition-faithful space version: chains whose junctions have bounded canonical log-height, i.e. "lattice norm ≤ 2^h". Is it PSPACE-complete on H_U? The obstacles are the exponential size of the numbers involved and the mismatch of height/word-length constants.
4. **Finite and other fields for Theorem A.** Over F_p, P has finite order and SL_2 entries reduce mod m, so S-machine words collapse. Does the time-faithful structure survive over Q_p or R (rational chains only)?
5. **Effective degree.** Give an explicit (elementary) bound for d in t:stacks for S of dimension a+1 in P^{4a+3}.

