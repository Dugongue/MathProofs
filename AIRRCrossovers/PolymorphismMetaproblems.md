# Group and Coset Polymorphism Metaproblems: Lazard Transfer, Unary NP-Completeness, and the Abelian Heap Question

**Summary.** This note starts from the AIRR record ARR-2026-24VHMM2MDH8JS80D (L. Eriksson, 30 Nov 2026). That record proves NP-completeness of deciding whether a finite relational structure admits a group polymorphism, or a coset-generating (heap) polymorphism, from any class of groups containing the elementary abelian p-groups.

We checked its reduction by hand and combined it with the Lazard correspondence. This gives six results:
- **F1.** Below nilpotency class p, any relation preserved by a p-group is also preserved by an abelian group. For heaps this holds at class 2, and the canonical transfer fails at class 3.
- **F2.** The binary involution relation used in the AIRR reduction is unnecessary: the metaproblems are NP-complete on unary structures for every prime.
- **F3.** The abelian-heap metaproblem is NP-complete. Bodirsky and Weiß list it as open in arXiv 2602.00778.
- **F4.** The promise metaproblem "abelian heap vs. no heap" is NP-hard. So the linearity hypothesis in a tractability criterion of Bodirsky–Weiß cannot be dropped.
- **F5.** Unary coset-generating realisability over the cyclic group C_pq is decidable in linear time.
- **F6.** Deciding 4-colourability of succinctly given cubelike graphs is NP-hard.

The note also triages the related AIRR records that we read.

**Status:** Written proofs, not independently audited.

---

## Conventions

A structure is H = ⟨H; R_1, …, R_s⟩ with relations listed explicitly.

- A **group polymorphism** is a group law (H, ·) whose multiplication preserves every R_i. A nonempty preserved relation R ⊆ H^k is exactly a subgroup of (H, ·)^k.
- A **heap (coset-generating) polymorphism** is the operation m(x, y, z) = x y⁻¹ z of some group law. The nonempty preserved relations are exactly the cosets of subgroups of (H, ·)^k (Bodirsky–Weiß, Lemma 9).
- An **abelian heap** is x − y + z for an abelian group.
- For a class C of groups:
  - GroupPoly(C) asks whether some group law in C is a polymorphism;
  - CosetGen(C) asks the same for heaps;
  - Meta(θ) asks whether Pol(H) satisfies the identities θ;
  - PMeta(θ₁, θ₂) is the promise problem "Pol(H) ⊨ θ₁" vs. "Pol(H) ⊭ θ₂", as in Bodirsky–Weiß §4.

**Pointed structures.** If every relation contains the constant tuple (e, …, e) and {e} is itself a relation, then a heap polymorphism from a group in C yields a group polymorphism in C. The group is the shifted law x ∘ y = x e⁻¹ y, which has identity e and is isomorphic to the original. This is AIRR 24VHMM, Lemma 2.2; we checked it. So on pointed structures, GroupPoly(C) and CosetGen(C) coincide.

---

## The AIRR reduction (credited; summarised for use below)

All of the following is due to ARR-2026-24VHMM2MDH8JS80D (Theorems 3.1–3.2). We verified each step by hand.

Fix a prime p and set E_p = {j ∈ {1,2,3,4} : p ∤ j} and r_p = |E_p|.

**Code lemma.** For pairwise distinct nonzero α_1, …, α_N ∈ F_{p^k}, set u_α = (α^j)_{j∈E_p} ∈ F_{p^k}^{r_p}. Then any four of the vectors u_α are linearly independent over F_p.
- Proof: a vanishing F_p-combination for j ∈ E_p also vanishes for the omitted exponents. This uses c^p = c and the Frobenius map. Then a 4 × 4 Vandermonde matrix with nonzero entries finishes it.
- Consequently, the 0-term, 1-term and 2-term F_p-combinations of distinct u's are pairwise distinct up to scaling.

**Reduction from (p+1)-colouring of a graph G = (V, E), |V| = N.**
- The domain H has size n = p^d with d = r_p k + 2. The set H ∖ {e} is cut into (p−1)-element "blocks", one per punctured F_p-line in the intended model.
- Each block B gets a pin R_B = {e} ∪ B, of size p.
- There is a 2-dimensional "palette" R_W.
- Each vertex u gets:
  - a 3-dimensional R_{C_u} ⊇ R_W;
  - two designated lines U_0^u, U_1^u inside R_{C_u} and outside R_W;
  - p² − 2 auxiliary lines.
- Each edge f = {u, v} gets two planes:
  - R_{f,0} ⊇ U_0^u ∪ U_0^v;
  - R_{f,1} ⊇ U_1^u ∪ U_1^v;
  - these meet only in e.
- For odd p, AIRR also adds a binary relation R_inv, the graph of a fixed-point-free involution pairing elements within blocks. It is used to force commutativity, via Burnside's lemma on fixed-point-free involutory automorphisms.

**Intended model.** The ambient group is A = F_p² × F_{p^k}^{r_p}, with:
- R_W = F_p² × {0};
- R_{C_u} = F_p² × F_p·u_{α(u)};
- U_0^u spanned by (0; u_{α(u)});
- U_1^u spanned by (v_{c(u)}; u_{α(u)}), where v_0, …, v_p are pairwise non-collinear vectors in F_p² and c is a proper colouring;
- R_{f,0} = {0} × span(u_{α(u)}, u_{α(v)});
- R_{f,1} = span((v_{c(u)}; u_{α(u)}), (v_{c(v)}; u_{α(v)})).

**Soundness (abelian case).** Once the group is known to be F_p^d:
- Q_u = U_0^u + U_1^u is 2-dimensional and lies in R_{C_u}. It is not R_W, so Q_u ∩ R_W is a line φ(u) of R_W.
- Write a generator of φ(u) as w_u = u_1 − u_0, with nonzero u_i in the lines U_i^u.
- If φ(u) = φ(v) for an edge f = {u, v}, rescale so that w_u = w_v. Then u_0 − v_0 = u_1 − v_1 lies in R_{f,0} ∩ R_{f,1} = {0}. So u_0 = v_0 lies in two distinct lines, a contradiction.
- Hence φ is a proper colouring with the p + 1 lines of R_W.

---

## F1. Lazard transfer

**Rating: PROVED, confidence 95%.** No AIRR ingredient is needed.

**Theorem F1.** Let p be a prime and G a finite p-group of nilpotency class < p. Let L = L(G) be its Lazard Lie ring on the same underlying set.

1. Every relation R ⊆ G^k preserved by the multiplication of G is preserved by the addition of L. Hence a structure with group polymorphism G also has the abelian group polymorphism (L, +), and exp(L, +) = exp(G).
2. If G has class ≤ 2 (p odd), every relation preserved by the heap x y⁻¹ z of G is preserved by the abelian heap x − y + z of L.
3. Part 2 fails at class 3 for the canonical Lazard ring.

**Proof.**

*Part 1.* A nonempty preserved R is a subgroup of G^k. The group G^k has class < p, and its Lazard ring is L^k because the Baker–Campbell–Hausdorff (BCH) formula acts componentwise. In the Lazard correspondence, x + y is given by a fixed group word in x and y with exponents in ℤ_(p). In a finite p-group, an exponent in ℤ_(p) acts as an ordinary integer power. So the word, evaluated on elements of the subgroup R, stays in R, and R is an additive subgroup of L^k. Powers correspond to multiples (x^n = n·x), so the exponents agree.

*Part 2.* In class 2, g * h = g + h + ½[g, h] = g + (1 + ½ ad g)(h). For fixed g the map 1 + ½ ad g is additive. Take a subgroup H; by part 1 it is an additive subgroup. Then the left coset is gH = g + (1 + ½ ad g)(H), an additive coset. The same holds in G^k, which is still of class 2.

*Part 3.* Take p ≥ 5 and the filiform Lie algebra with basis e_1, …, e_4, [e_1, e_2] = e_3 and [e_1, e_3] = e_4. The BCH group law truncated at class 3 is

x * y = x + y + ½[x, y] + (1/12)[x, [x, y]] + (1/12)[y, [y, x]].

Here ⟨e_1⟩ = {t e_1}, and

e_2 * (t e_1) = e_2 + t e_1 − (t/2) e_3 + (t²/12) e_4.

The differences from t = 0 at t = 1 and t = 2 are not proportional, since 1/3 ≠ 1/6 in F_p. So this left coset is not an additive coset of (L, +). ∎

**Computer check of part 3.** For p = 5 and p = 7 we checked three things. Associativity of the class-3 law held on a large sample of triples. Every element has order p (exhaustive check). The p points of e_2 * ⟨e_1⟩ are not collinear: 3 of the 4 nonzero differences at p = 5, and 5 of 6 at p = 7, are off the line through the first difference.

**Corollaries.**
- GroupPoly(exponent-p groups of class < p) = GroupPoly({Z_p^d}) as languages.
- GroupPoly(p-groups of class < p) = GroupPoly(abelian p-groups) as languages.
- The Heisenberg unary indistinguishability of AIRR 24VHMM (Theorem 2.1(b)) is the special case G = H_{p³}. Its "Weyl-symmetric coordinates" are Lazard coordinates.

---

## F2. Unary NP-completeness for every prime

**Rating: PROVED, confidence 85%.** AIRR ingredients were checked independently.

**Theorem F2.** Let p be a prime and C an isomorphism-closed class of finite groups such that {Z_p^d : d ≥ 1} ⊆ C and membership of a multiplication table in C is in NP. Then GroupPoly(C) and CosetGen(C) are NP-complete on unary structures in which every relation contains a common point e. In particular this holds for C = all finite groups and C = all odd-order groups.

**Proof.**

*Case p = 2.* The AIRR reduction is already unary, since every group of exponent 2 is abelian.

*Case p odd: the modified reduction.*
- Delete R_inv.
- For each edge f = {u, v}, add (p−1)(p²−2) fresh blocks W_f, each with its pin R_B.
- Add the unary relation T_f = R_{C_u} ∪ R_{C_v} ∪ M_f ∪ P_f ∪ W_f. Here M_f and P_f are the AIRR blocks completing R_{f,0} and R_{f,1}. Its size is 2p³ − p² + p²(p−1)² = p⁴.
- Increase k by an additive constant so that all designated blocks fit in the domain.
- Divisibility of the dummy count by p − 1 is unchanged, because every new block has size p − 1.

*Completeness.* In the intended model, T_f ↦ F_p² × span(u_{α(u)}, u_{α(v)}). Its lines are:
- the p + 1 lines of R_W;
- the 2p² lines of R_{C_u} and R_{C_v} outside R_W;
- the p²(p−1) lines spanned by (a; u_{α(u)} + t u_{α(v)}) with t ≠ 0.

The last family is exactly M_f ∪ P_f ∪ W_f. By the code lemma, these 2-term lines differ from each other across edges and from all 0-term and 1-term lines. So the elementary abelian model still preserves every relation.

*Soundness for an arbitrary group G.*
- The pin {e} makes e the identity. The pins R_B make every element have order p.
- T_f is a subgroup of order p⁴ and exponent p, so its nilpotency class is < p:
  - for p ≥ 5, every group of order p⁴ has class ≤ 3;
  - for p = 3, a 2-generated group of exponent 3 has order ≤ 27. So T_f has d(T_f) ≥ 3, |G′| ≤ |Φ| ≤ 3, G′ is central, and the class is ≤ 2.
- Let L_f be the Lazard ring of T_f; then (L_f, +) ≅ F_p⁴. Every relation inside T_f is a subgroup of T_f, and hence a subspace of L_f by F1 part 1. This covers R_W, R_{C_u}, R_{C_v}, R_{f,0}, R_{f,1} and all the lines.
- Define the colour intrinsically. Let Q_u = U_0^u + U_1^u, where + is the Lazard addition of R_{C_u}, a group of order p³ and class ≤ 2 < p. Set φ(u) = Q_u ∩ R_W.
- For a subgroup K ≤ T_f, the Lazard addition of K is the restriction of that of T_f, because it is given by a group word. So Q_u is the same subspace of L_f for every edge f ∋ u, and φ(u) does not depend on f.
- The abelian soundness argument above now runs verbatim inside L_f.

CosetGen reduces to GroupPoly by pointedness. NP membership: guess the table and check it. ∎

**Remark.** AIRR 24VHMM describes R_inv as an exact "unary-to-binary arity barrier". F1 and F2 show that the obstruction is the Lazard range instead. Unary relations cannot detect non-commutativity of class < p, but a single unary pin of order p⁴ per edge localises the argument into a class-<p subgroup.

---

## F3. The abelian heap metaproblem is NP-complete

**Rating: PROVED, confidence 90%.** The hardness is due to the AIRR reduction.

**Theorem F3.** Meta(abelian heap) is NP-complete; this asks "is H a coset structure for some abelian group?". So is the existence of an abelian group polymorphism. Both remain NP-complete on unary structures with domain size p^d, for any fixed prime p.

**Proof.** Membership in NP is clear. For hardness, apply AIRR Theorem 3.2 or F2 with C = abelian groups; membership in C can be tested in polynomial time. ∎

**Abelian Maltsev polymorphisms.** Bodirsky–Weiß also ask about abelian Maltsev polymorphisms. Read in the universal-algebra sense (a Maltsev operation m such that the algebra (H; m) is abelian), this is the same question:
- A Maltsev algebra generates a congruence-permutable, hence congruence-modular, variety.
- By Herrmann's theorem, an abelian algebra in such a variety is affine. So m(x, y, z) = r₁x + r₂y + r₃z + c over a module.
- The Maltsev identities force r₁ = r₃ = 1, r₂ = −1 and c = 0.

Under the other reading, a Maltsev operation with m(x, y, z) = m(z, y, x), the problem is trivial on unary structures. The operation m(x, y, z) = z if x = y, x if y = z, min(x, z) otherwise (for any fixed linear order) is a symmetric Maltsev polymorphism of every unary structure. Hardness under that reading would need non-unary gadgets.

**Corollary F3′.**
- Computing an abelian heap polymorphism, given that one exists, is not possible in polynomial time unless P = NP. Any output could be verified, which would decide Meta(abelian heap).
- Yet the uniform CSP for structures with an abelian heap polymorphism is solvable in polynomial time by affine integer programming.
- Bodirsky–Weiß (Corollary 19) show PCMeta(abelian heap, Maltsev) ∈ P.

So, for abelian heaps, "compute the group, then solve" is ruled out, while uniform solvability holds.

**Credit.** Bodirsky–Weiß v2 (May 2026) list the question as open. The hardness follows from the AIRR reduction, which does not mention the question. Our contribution is the identification, the hand check, the universal-algebra step and Corollary F3′.

---

## F4. A hard promise metaproblem: abelian heap vs. no heap

**Rating: PROVED, confidence 85%.**

**Theorem F4.** For every prime p, PMeta(elementary abelian p-heap, heap) is NP-hard on unary structures. That is, it is NP-hard to distinguish structures with a heap polymorphism from Z_p^d from structures with no heap polymorphism for any group.

**Proof.**
- In the reduction of F2 (or the AIRR reduction when p = 2), YES instances have an elementary abelian group polymorphism.
- The soundness proof never used G ∈ C. So NO instances admit no group polymorphism of any group, and by pointedness no heap polymorphism at all. ∎

**Consequence.** Bodirsky–Weiß (Proposition 7) show PMeta(θ₁, θ₂) ∈ P when both of the following hold:
- θ₁ is idempotent and has a uniform polynomial-time CSP algorithm;
- θ₂ is a finite set of linear identities.

The abelian heap condition is idempotent and has a uniform algorithm (affine integer programming). The heap condition is not linear (Bodirsky–Weiß, Proposition 12). F4 shows that the linearity hypothesis on θ₂ cannot be dropped.

By contrast, PMeta(abelian heap, Maltsev) is in P (Bodirsky–Weiß, Corollary 19). On unary structures it is trivially "yes", because every unary structure has the Maltsev polymorphism m(x, y, z) = z if x = y, else x.

---

## F5. Unary coset realisability over C_pq

**Rating: PROVED, confidence 95%.**

This is a partial answer to the open question in AIRR 24VHMM on unary CosetGen(C_n) for composite n.

**Theorem F5.** Let p ≠ q be primes. A unary structure on pq points admits a heap polymorphism from C_pq if and only if:
- (a) every nonempty relation has size 1, p, q or pq;
- (b) the relations of size p are pairwise disjoint or equal, and so are those of size q;
- (c) every relation of size p meets every relation of size q in exactly one point.

This is decidable in linear time.

**Proof.**

*Necessity.* C_pq ≅ Z_p × Z_q. Its cosets are points, the q rows of size p, the p columns of size q, and the whole group. Every row meets every column in exactly one point.

*Sufficiency.* Let P_1, …, P_a be the distinct p-sets (a ≤ q) and Q_1, …, Q_b the distinct q-sets (b ≤ p).
- Put P_i on row i and Q_j on column j.
- Cell (i, j) with i ≤ a and j ≤ b receives the unique point of P_i ∩ Q_j. Distinct pairs give distinct points.
- The remaining p − b points of each P_i fill its other cells.
- The remaining q − a points of each Q_j fill its other cells.
- The (p − b)(q − a) points lying in no p-set or q-set fill the rest.

The counts match exactly, and every given set becomes a full row, a full column, a point or everything. ∎

---

## F6. Succinct cubelike 4-colouring

**Rating: PROVED, confidence 90%.** Novelty is uncertain; the statement may be folklore.

**Theorem F6.** Let B ⊆ F_2^m be given as a list. It is NP-hard to distinguish

- χ_lin(Cay(F_2^m, B)) ≤ 4, meaning a linear map F_2^m → F_2² is nonzero on B, from
- χ(Cay(F_2^m, B)) ≥ 5.

Hence 4-colourability of succinct cubelike graphs is NP-hard, and linear 4-colourability is NP-complete.

**Proof.** Reduce from 3-edge-colourability of bridgeless cubic graphs. This is NP-complete by Holyer: cubic graphs with a bridge are never 3-edge-colourable, and bridges can be found in polynomial time.

Given G = (V, E), compute a basis of F_2^E / Cut(G) ≅ F_2^{|E|−|V|+1} and the images b_e of the edge indicators. These are nonzero because G is bridgeless. We use Theorem 1.5 of ARR-2026-0RCV4Y668A971V69, which we checked:

- *If the Cayley graph is 4-colourable, G is 3-edge-colourable.* Take a proper colouring f with f(0) = 0. Then f(b_e) ∈ {1, 2, 3}. At each vertex the three incident edges satisfy b_1 + b_2 + b_3 = 0, so {0, b_1, b_2, b_3} is a K_4. Hence f(b_e) is a 3-edge-colouring.
- *If G is 3-edge-colourable, the Cayley graph is linearly 4-colourable.* Identify the three edge colours with F_2² ∖ {0}. The map x ↦ Σ_e x_e c(e) vanishes on every vertex cut, hence on Cut(G). It descends to a linear map that is nonzero on every b_e. ∎

**Limit of this family.** On these cographic instances χ_lin ≤ 8 always holds and a colouring can be found efficiently, by Jaeger's nowhere-zero Z_2³-flow theorem. So this family cannot give a hardness gap of the form "linearly 4-colourable vs. not c-colourable" for c ≥ 8.

---

## Dependencies

- M. Bodirsky, A. Weiß, *The complexity of finding coset-generating polymorphisms and the promise metaproblem*, arXiv:2602.00778v2 (2026). Used: Lemmas 9–10, Propositions 7 and 12, Corollary 19, and the open questions in §8–9.
- L. Eriksson, ARR-2026-24VHMM2MDH8JS80D, https://airr.science/papers/ARR-2026-24VHMM2MDH8JS80D/. The NP-hardness reduction (Theorems 3.1–3.2), the pointed-structure lemma (Lemma 2.2) and the cyclic results (Theorems 4.1–4.2) are due to this record. F2, F3 and F4 build directly on its reduction.
- L. Eriksson, ARR-2026-0RCV4Y668A971V69, https://airr.science/papers/ARR-2026-0RCV4Y668A971V69/. Theorem 1.5 (cographic cubelike rigidity) is used in F6.
- The Lazard correspondence: see E. I. Khukhro, *p-Automorphisms of Finite p-Groups*, Chapters 9–10.
- C. Herrmann, affine algebras in congruence-modular varieties (1979).
- I. Holyer, NP-completeness of edge-colouring (1981).
- F. Jaeger, nowhere-zero flow problems (Z_2³-flows in bridgeless graphs).
- V. Chvátal, D. Hanson, degrees and matchings, J. Combin. Theory Ser. B (1976).

---

## Triage of the AIRR records read

These are our assessments. We did not examine any accompanying formal artifacts.

| Record | Claim | Assessment |
|---|---|---|
| ARR-2026-24VHMM2MDH8JS80D | NP-completeness of GroupPoly(C) and CosetGen(C) for every C ⊇ {Z_p^d}, p odd; Heisenberg unary indistinguishability; unary GroupPoly(cyclic) and CosetGen(C_{p^e}) in P | Checked by hand; correct. It implies an answer to the abelian-heap question of Bodirsky–Weiß (F3). The binary involution is not needed (F2). The described prior Z_2^d reduction for abelian classes does not appear in arXiv:2602.00778v2, whose own reduction uses dihedral groups of order 4p. |
| ARR-2026-15VKK084F08M1VNS | Operator calculus for quantum Hedetniemi; lifts of the Tardif and Wrochna constructions; θ̄(Ω_{2d+1}(K_m)) = Ω(m^{1/(4d+2)}) | Plausible; not checked beyond the outline of Theorem 6.1. |
| ARR-2026-6F2FCZYGK691XS5S, ARR-2026-0WKHQBJJDA8C4VPT | Certificates for Liu's non-additivity of extension complexity (arXiv:2611.33631) | Verification companions; the lower bounds themselves are proved in Liu's paper. |
| ARR-2026-3YQHMT7VSV82FRE5, ARR-2026-5T648K7WRG9EYT22 | Certificates for a recent disproof of the polynomial Hirsch conjecture | Verification companions; no new lemma identified. |
| ARR-2026-4D35ZWFDEB96WSSE | Certificates for a recent exponential sunflower bound | Verification companion. |
| ARR-2026-0XJJBQ7WR38T4TFN | Refinements of the Bucic–He–Lee sunflower method; "staircase barrier" for slice testers | Plausible; spot-checked only. A useful method-level limitation. |
| ARR-2026-47K7CK23GX8CAR3W | Lower bounds on the sunflower base b_r via 2-uniform families; M_3(3) ≥ 20; crossover thresholds | The 2-uniform edge counts, r(r−1) for odd r and (r−1)² + (r−2)/2 for even r, coincide with the extremal values of Chvátal and Hanson (1976) for graphs with Δ ≤ r−1 and ν ≤ r−1. Citing that work would be appropriate. The bound M_3(3) ≥ 20 is likewise known from the earlier literature. |
| ARR-2026-4AFZZAA4FM8DCR4W | Method-of-moments barrier for derandomized sunflowers; odd Krawtchouk dual LP | The variance identity (1 + (1−q)/(qr))^w − 1 was re-derived and is correct. The dual LP was not checked. |
| ARR-2026-16CA0GVRBP95WSCZ, ARR-2026-01PYB3Q92196PV85, ARR-2026-7WG098440Z90ATV1 | Certificates for recent log-rank, edge-reconstruction and cap-set growth results | Verification companions; no new lemma identified. |
| ARR-2026-0RCV4Y668A971V69 | Green's Problem 52: cubelike duality, the cases K ≤ 3 and symmetric sets, quadratic pairs, cographic rigidity | Theorems 1.1 and 1.5 checked; correct. The K ≤ 3 case is closely related to Payan's theorem. |

---

## No-gos

1. **Coset transfer beyond class 2.** With the canonical Lazard ring the transfer fails at class 3 (F1 part 3). It is open whether some other abelian group always replaces a class-3 heap.
2. **Unary relations and commutativity.** Unary relations cannot force commutativity within class < p (F1). A reduction that must exclude non-abelian groups needs a non-unary relation, or a localising pin as in F2.
3. **Maltsev conditions on unary structures.** The Maltsev and symmetric-Maltsev metaproblems are trivial on unary structures, by the explicit polymorphisms above.
4. **F6 cannot be amplified.** On cographic instances, Jaeger's theorem caps the linear chromatic number at 8.
5. **Extension complexity.** Non-additivity under products gives no handle on polytopes without product or wedge structure, for example the convex hull of odd permutation matrices.

---

## Open questions

1. Unary CosetGen(C_n) for n with at least three prime factors, or of the form p^a q^b with a ≥ 2: in P or NP-hard? The cosets are boxes in a product of p_i-ary trees. We conjecture NP-hardness, with low confidence (about 40%).
2. Does every structure with a heap polymorphism from a p-group of class < p admit an abelian heap polymorphism, at class ≥ 3?
3. Symmetric-Maltsev metaproblem on non-unary structures.
4. Is 4-colourability of succinct cubelike graphs in NP? The strong form of Payan's question (χ ≤ 4 ⇒ χ_lin ≤ 4) would imply this.
5. The remaining rung of the Bodirsky–Weiß ladder: PMeta(heap, Maltsev). This is equivalent to the existence of a uniform polynomial-time algorithm for coset CSPs.
