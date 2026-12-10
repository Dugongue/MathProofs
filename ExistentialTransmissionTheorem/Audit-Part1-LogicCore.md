# Audit of the existential transmission theorem, Part 1: the logic core

Scope: Lemma 0.1, Theorem 1, Remark 1.1, Definition 2.1, Theorem 2, Corollary 2.2 and its listed instances and non-instances, Proposition 3.1. It also checks every place where a positive-existential (pe) interpretation is used to reduce a problem that has no disjunctions (systems of equations). Every claim was re-derived. Sources read at source: Ciobanu–Garreta, *Group equations with abelian predicates* (arXiv 2204.13946), Sections 1, 3 and 5; Hormazábal–Martínez-Ranero (arXiv 2510.15758), introduction and references; Ciobanu–Gray–Levine (arXiv 2610.29831), introduction. Not read at source: Lipshitz, Trans. AMS 235 (1978), because the publisher PDF was not retrievable. Its statement was read only as restated in 2510.15758. Also not read at source: Büchi–Senger (1988), read only as described by Ciobanu–Garreta; and Farb–Margalit, cited from standard knowledge.

## Verdict table

| # | Statement | Verdict | One-line reason |
|---|---|---|---|
| 1 | Lemma 0.1 (translation, composition) | VERIFIED | Standard relativisation. Positivity is preserved because no defining formula is ever negated. |
| 2 | Theorem 1(a) | VERIFIED | Lemma 0.1. |
| 3 | Theorem 1(b) | VERIFIED | Lemma 0.1 plus Koymans–Pagano. The target Th_∃+ admits ∨, so a disjunctive interpretation causes no problem here. |
| 4 | Theorem 1(c) | VERIFIED | MRDP: H10(Z) is m-complete for Σ⁰₁. |
| 5 | Remark 1.1 | OVERCLAIM (minor) | The reduction is correct. "Sit exactly at" needs an upper-bound interpretation, which is not given. |
| 6 | Definition 2.1 | VERIFIED | Well formed. (K2) can be weakened (see N2). |
| 7 | Theorem 2, (iii) ⇒ (ii) | VERIFIED | C on Z² is ∃n (v₁ = nu₁ ∧ v₂ = nu₂), correct also for u = 0. |
| 8 | Theorem 2, (ii) ⇒ (i) | VERIFIED | Immediate, with parameters e₁, e₂. |
| 9 | Theorem 2, (i) ⇒ (iii), multiplication gadget | VERIFIED (notational fix) | Every step re-derived. Torsion in A and the quotient by E are harmless. τ(z) needs its own witness variable. |
| 10 | Theorem 2, novelty | PRIOR ART (method) | This is the Büchi–Senger multiplication trick, (s₁s₂^a)^b, in abelianised form. The one-line core is "(b, c) ∈ Z(1, a) ⇔ c = ab". |
| 11 | Disjunction check: Theorem 5.1 (3) ⇒ (1) and (5) ⇒ (1), and Theorem 5.2 | GAP-REPAIRED | Theorem 1(b) yields undecidability of Th_∃+, not of D(A). Repair: Th_∃+ ≤_dtt the pp-theory (Lemma N1). |
| 12 | Corollary 2.2, Σ⁰₁-hardness | VERIFIED | The gadget is conjunctive, so the reduction lands in systems. |
| 13 | Corollary 2.2, Σ⁰₁-completeness | VERIFIED | Witness search over (x, y, n ∈ Z) with a decidable word problem. |
| 14 | Corollary 2.2, novelty | PRIOR ART (method), statement not found | Method credited correctly (Ciobanu–Garreta Thm 3.3 / Lemma 5.3). No source found for the variable-base predicate x ∈ ⟨y⟩. |
| 15 | Instance: non-free RAAGs | VERIFIED | An edge of the graph gives Z². |
| 16 | Instance: Heisenberg group | VERIFIED | ⟨x, z⟩ ≅ Z². |
| 17 | Instance: B_n, n ≥ 3 | VERIFIED | ⟨σ₁, Δ²⟩ ≅ Z². The trivial intersection is proved below; the package does not prove it. |
| 18 | Instance: MCG(S_g), g ≥ 2 | VERIFIED-MODULO | Twists about disjoint, non-isotopic essential curves generate Z² (Farb–Margalit). |
| 19 | Instance: SL_n(Z), n ≥ 3 | VERIFIED | ⟨E₁₂, E₁₃⟩ ≅ Z². |
| 20 | Instance: polycyclic groups, Hirsch ≥ 2 | GAP-REPAIRED | The existence of the free abelian normal subgroup N is asserted without proof. The rank ≥ 2 case is left implicit. Both are supplied below. |
| 21 | Non-instances BS(1, n) (n ≥ 2) and SL₂(Z) | VERIFIED | Centralisers in BS(1, n) are cyclic (computed below). SL₂(Z) is virtually free. |
| 22 | "the power predicate … destroys decidability, even where plain equations are decidable" | OVERCLAIM (minor) | Only meaningful where plain equations are decidable. In the Heisenberg group plain systems are already undecidable; for B_n and SL_n(Z) (n ≥ 3) no decidability result is cited. |
| 23 | Proposition 3.1(a) | VERIFIED (needs ρ ≥ 2) | Presburger is decidable. By Theorem 2, (K2) fails for every group witnessing (K1). |
| 24 | Proposition 3.1(b) | VERIFIED-MODULO | Lipshitz / Bel'tyukov: pp (hence pe) theory of (Z, 0, 1, +, \|) is decidable. Read at secondary source only. |
| 25 | Proposition 3.1(c) | GAP-REPAIRED | Cited an unpublished internal result. A self-contained decision procedure is given below (N3). |
| 26 | "the two keys are the minimal ignition package" | OVERCLAIM | Three particular weakenings are shown to fail. That is not minimality. The keys are a reformulation of "pe-interprets (Z, +, ×)". |

Counts: VERIFIED 15 (including 1 with a notational fix), VERIFIED-MODULO 2, GAP-REPAIRED 4, OVERCLAIM 3, PRIOR ART 2 (method), GAP-OPEN 0, FALSE 0.

## Details for non-VERIFIED items

### 5. Remark 1.1
For a field K, pe sentences without parameters are equivalent to existential sentences, since x ≠ 0 ⇔ ∃y xy = 1. The lower bound Th_∃(K) ≤_m Th_∃+(M) for M pe-interpreting K follows from Lemma 0.1. The phrase "realisation problems sit exactly at Th_∃⁰ of the fraction field" also asserts an upper bound. That upper bound needs an interpretation of each realisation problem back into K, and the remark only gestures at it. Read as a programme, the remark is fine. Read as a theorem, it overclaims.

### 9. The multiplication gadget, re-derived
Let B = Ze₁ + Ze₂ ≤ A. Independence means ne₁ + me₂ = 0 ⇒ n = m = 0, so each eᵢ has infinite order and every w ∈ B has unique coordinates. Torsion elsewhere in A plays no role, because every quantified element is forced into B, as follows.
- C(eᵢ, x) forces x ∈ Zeᵢ.
- τ: for x = ne₁ and y = me₂, x + y ∈ Zd with d = e₁ + e₂ means (n − k)e₁ + (m − k)e₂ = 0 for some k, so n = m.
- In Mult, u = e₁ + ae₂ ≠ 0. C(u, w) gives w = ke₁ + kae₂. S(y, τ(z), w) gives w = be₁ + ce₂. Uniqueness of coordinates gives k = b and c = ab. Conversely, k = b is a witness when c = ab.
- Addition on L₁ = Ze₁ is S restricted. Closure is automatic. The equality of the interpreted copy of Z is E restricted to the domain {x : C(e₁, x)}, and that domain is E-invariant by (K2).

Notational fix: Mult must expand τ twice, ∃t ∃t′ (τ-graph(x, t) ∧ τ-graph(z, t′) ∧ S(e₁, t, u) ∧ C(u, w) ∧ S(y, t′, w)), with each τ-graph carrying its own ∃w″.

The zero is {z : S(z, z, z)}, and every formula is relativised to the domain by Lemma 0.1, so zero and parameters are handled. The construction uses only ∧ and ∃ on top of δ, ε, S and C (see N2).

### 10. Prior art for Theorem 2
The engine is the identity (b, ab) ∈ Z·(1, a). Inside (Z², +, C) it encodes multiplication in one line. In groups this is the Büchi–Senger device as used by Ciobanu–Garreta, Thm 3.3. There, c = (s₁s₂^{t₁})^{t₂} has s₂-exponent t₁t₂, and the cyclic subgroup ⟨s₁s₂^{t₁}⟩ is cut out by a centraliser. Ciobanu–Garreta, Lemma 5.3, abstracts this to groups with abelianisation predicates. Theorem 2 is the same abstraction carried out for arbitrary structures and a cyclic-membership predicate. It is correct and useful as a normal form, but it should be presented as a routine consequence of this known trick, not as a new mechanism. No source was found that states the equivalence (i) ⇔ (iii) for arbitrary structures in this form.

### 11. Disjunctions in the target
A pe interpretation may use ∨ in δ, ε or the defining formulas. Then Lemma 0.1 maps a system of equations to a pe sentence with ∨, not to a system. Theorem 1(b) is unaffected, because its target is Th_∃+. Theorem 5.1 (3) ⇒ (1) concludes that D(A) is undecidable, where D(A) is the problem for systems with constants. As written, that conclusion does not follow from Theorem 1(b). The same gap affects (5) ⇒ (1) when routed through (4) and (3), and the corresponding direction of Theorem 5.2. Repair:

**Lemma N1.** For every structure M and parameters ā, every pe sentence is effectively equivalent to a finite disjunction of primitive-positive (pp) sentences: distribute ∧ over ∨, then pull ∃ through ∨. Hence pp-Th(M, ā) ≤_m Th_∃+(M, ā) ≤_dtt pp-Th(M, ā). In particular the two are Turing-equivalent, and one is decidable iff the other is.

For a ring A, a pp sentence with constants is a system of polynomial equations with coefficients in A. That holds also for non-associative and non-unital rings, since atoms are equalities of terms. So "Th_∃+(A) undecidable ⇒ D(A) undecidable" holds, and (3) ⇒ (1) is restored. For Σ⁰₁-hardness under many-one reductions into systems, use the conjunctive form of Theorem 2 (N2). The GMO e-interpretations and the Koymans–Pagano Diophantine definition of Z in O_K are both conjunctive.

Elsewhere: Corollary 2.2 is stated for systems, and its gadget is conjunctive, so it is fine. Theorems 4.1 and 4.2 use only Th_∃+ and Turing bounds, so the issue does not arise there.

### 12–14. Corollary 2.2
Explicit reduction. A Z-variable α becomes a G-variable x with x ∈ ⟨a⟩. 0 ↦ 1_G, 1 ↦ a, and + ↦ the group product. Multiplication x·y = z becomes: ∃t, t′, u, w with
t ∈ ⟨b⟩, x t ∈ ⟨ab⟩, t′ ∈ ⟨b⟩, z t′ ∈ ⟨ab⟩, u = a t, w ∈ ⟨u⟩, w = y t′.
Commutation of a and b gives t = b^α, u = ab^α, and w = (ab^α)^k = a^k b^{αk} = a^β b^γ. So k = β and γ = αβ. This is a finite system of equations and constraints, so the problem for systems is m-hard for Σ⁰₁. The hypothesis needed is exactly: a and b commute, both have infinite order, and ⟨a⟩ ∩ ⟨b⟩ = 1. That is equivalent to ⟨a, b⟩ ≅ Z².

For arbitrary (uncountable) G, "Σ⁰₁-hard" should be read as concerning instances whose constants are words in a and b. For finitely generated G with decidable word problem the problem is c.e., hence Σ⁰₁-complete.

Novelty: the method is credited correctly. Ciobanu–Gray–Levine (2610.29831) uses the same centraliser and exponent-sum technique for free-by-cyclic groups. We found no paper treating the variable-base predicate x ∈ ⟨y⟩ itself. That is "not found", not "new".

### 17. Braid groups
B_n is torsion-free, and Δ² ≠ 1 because its image in the abelianisation is n(n − 1) ≠ 0. Suppose σ₁^N = Δ^{2M}. Then σ₁^N is central. Map B₃ ≤ B_n (first three strands) onto PSL₂(Z), with σ₁ ↦ ±[[1,1],[0,1]] and σ₂ ↦ ±[[1,0],[−1,1]]. The matrix [[1,N],[0,1]] commutes with [[1,0],[−1,1]] only if N = 0. So N = 0, and then M = 0 by torsion-freeness. Hence ⟨σ₁, Δ²⟩ ≅ Z². For n ≥ 4, σ₁ and σ₃ give Z² more simply.

### 20. Polycyclic groups of Hirsch length ≥ 2
Let G be polycyclic with h(G) ≥ 2. G has a normal poly-Z subgroup H of finite index. F = Fit(H) is a nontrivial torsion-free nilpotent group, since a nontrivial poly-Z group has a nontrivial normal abelian subgroup. Let N = Z(F). N is characteristic in H, hence normal in G. It is torsion-free abelian and nontrivial, so free abelian of rank r ≥ 1.

If r ≥ 2, then N ⊇ Z².

If r = 1, then G/C_G(N) embeds in Aut(Z) = {±1}, so C = C_G(N) has finite index and h(C/N) = h(G) − 1 ≥ 1. A polycyclic group of positive Hirsch length contains an element g of infinite order, since torsion polycyclic groups are finite. Take such a g in C/N, lifted to C. Then g commutes with N = ⟨n⟩ and ⟨g⟩ ∩ N = 1, so ⟨g, n⟩ ≅ Z².

The argument works equally for polycyclic-by-finite groups. Hirsch length 1 means virtually Z, so the bound is sharp.

### 21. Non-instances
BS(1, n) ≅ Z[1/n] ⋊ Z with n ≥ 2. An abelian subgroup inside Z[1/n] is locally cyclic, so it is not Z². For g = (q, k) with k ≠ 0, the element (r, l) commutes with g iff r(n^k − 1) = q(n^l − 1). This determines r from l, so projection to l embeds C(g) in Z, and C(g) is cyclic. Hence BS(1, n) contains no Z². (For n = 1 the group is Z². For n = −1, the Klein-bottle group, it contains Z²; the package rightly restricts to n ≥ 2.)

SL₂(Z) ≅ Z/4 *_{Z/2} Z/6 is virtually free, so it contains no Z². Neither verdict says anything about decidability of the constrained problem in these groups (see Open).

### 22. "Destroys decidability"
Plain equations are decidable in RAAGs (Diekert–Muscholl) and free abelian groups. In the Heisenberg group, plain systems are already undecidable, because the commutator map pe-interprets the ring Z (Mal'cev; see Duchin–Liang–Shapiro and Garreta–Miasnikov–Ovchinnikov). For B_n, SL_n(Z) with n ≥ 3, and mapping class groups, no decidability of plain equations is cited. Replace the sentence with: "the problem with the power predicate is Σ⁰₁-complete in each of these groups. In RAAGs and Z^n this contrasts with the decidability of plain equations."

### 23–25. Proposition 3.1
(a) Requires ρ ≥ 2 for (K1). Suppose some witness of (K1) carried a pe-definable C. Theorem 2 would then make the decidable Presburger theory Σ⁰₁-hard, which is impossible.

(b) Hormazábal–Martínez-Ranero (2510.15758, §1) attribute to Lipshitz and Bel'tyukov the decidability of solvability of linear equations with divisibility conditions over Z, in the language {0, 1, +, |}. The same holds over the ring of integers of an imaginary quadratic field. By Lemma N1, the pe theory is decidable, and parameters are closed terms. In (Z, +), C(u, v) ⇔ u | v. Read at secondary source only.

(c) Self-contained replacement, Proposition N3 below.

### 26. "Minimal ignition package"
Proposition 3.1 shows that three specific weakenings are decidable. It does not show that no weaker condition suffices. For example, (Z, +, x ↦ x²) has rank 1 and no C in its signature, yet it pe-interprets (Z, +, ×) via 2xy = (x + y)² − x² − y². So it satisfies the keys only through an interpreted Z². Since Theorem 2 makes the keys equivalent to "pe-interprets arithmetic", "minimal" has no content beyond that equivalence. Suggested wording: "no one of the three ingredients suffices without the others".

## New results

**N1 (pe versus pp).** Stated in item 11: Th_∃+(M, ā) ≡_T pp-Th(M, ā), through m- and dtt-reductions. Every decidability statement transfers between pe theories and Diophantine problems with constants. This repairs Theorem 5.1 (3) ⇒ (1) and Theorem 5.2.

**N2 (conjunctive form of Theorem 2, weakened read-out).** Call the keys conjunctive if δ, ε, S and C are defined by conjunctions of atoms. Then (i) ⇔ (ii) ⇔ (iii) holds with "e-interpretation (systems)" throughout, and pp-Th(M, ā) is m-hard for Σ⁰₁. Moreover (K2) may be weakened to the following: some pe relation C′ satisfies, for u ∈ B = Ze₁ + Ze₂ and v ∈ A, C′(u, v) ⇔ v ∈ Zu. The gadget evaluates C only with first argument in B, and S forces the second argument into B wherever it matters. Corollary 2.2 is the case C′ = C_G restricted to ⟨a, b⟩ × G.

**N3 (Proposition 3.1(c), self-contained).** The pe theory of (Z², C) with arbitrary parameters is decidable, and without parameters every pe sentence is true.

*Proof.* Write c(v) for the content of v, the gcd of its coordinates, with c(0) = 0, and ℓ(v) for the line Qv when v ≠ 0. Then
C(u, v) ⇔ c(u) | c(v) ∧ (v = 0 ∨ ℓ(u) = ℓ(v)),
with the convention 0 | 0. Without parameters, setting every variable to 0 satisfies every atom, since C(0, 0) holds.

With parameters, by N1 it suffices to decide one pp sentence. First substitute away variable–constant equalities and identify variables equated with each other. Then guess the set Z of variables equal to 0, one of finitely many choices. Reject if some atom C(s, t) has s ∈ Z ∪ {0} and t a nonzero constant or a variable outside Z. Among the remaining nonzero terms, the C-atoms generate connected components, and each component must lie on one line. Reject if a component contains constants on two different lines. A component with no constant may be put on any line, because GL₂(Z) preserves C and acts transitively on primitive vectors. On a line, the atoms are divisibility constraints c(s) | c(t) between positive integers and fixed constants. These are solvable iff no chain of constraints leads from a constant k₁ to a constant k₂ with k₁ ∤ k₂. If there is no such chain, set each c(x) to the lcm of the constants below it, or 1 if there are none. Signs are irrelevant to C. ∎

**N4 (sharper boundary for the read-out).** Let O_K be the ring of integers of an imaginary quadratic field. Then (O_K, +) ≅ Z² is a rank-2 group, and ring divisibility u | v ⇔ v ∈ O_K·u is a cyclic-membership predicate for the O_K-module structure. Yet the pp, hence pe, theory of (O_K, 0, 1, +, |) is decidable (Lipshitz / Bel'tyukov, as restated in 2510.15758). So (K2) cannot be replaced by cyclic membership over a larger coefficient ring: the read-out must be Z-cyclic. For every other number field, (O_K, +, |) is undecidable (Lipshitz, Trans. AMS 241 (1978); Martínez-Ranero–Utreras–Vidaux, J. Number Theory 241 (2022)). This is consistent with Theorem 2, because in those rings a Z-line read-out becomes pe-definable. That explanation is a reading, not checked at source.

**N5 (exact hypothesis for Corollary 2.2).** The minimal hypothesis is two commuting elements of infinite order with trivially intersecting cyclic subgroups. That is the same as ⟨a, b⟩ ≅ Z²; the group need not be finitely generated for hardness. The explicit seven-constraint system for multiplication is given in item 12.

**Relation to the outside summary.** The logic core proves only sufficiency: interpreting an infinite finitely generated ring, or the two keys, gives undecidability or Σ⁰₁-hardness. Nothing in Sections 0–3 supports "undecidability always stems from interpreting an infinite finitely generated ring", and the package's own Theorems 4.1 and 4.2 contradict it. The summary does not match the package.

## Open

1. Is the problem of equations plus x ∈ ⟨y⟩ decidable in BS(1, n) (n ≥ 2), in SL₂(Z), and in free groups F_k (k ≥ 2)? In F_k, for y not a proper power, x ∈ ⟨y⟩ ⇔ [x, y] = 1. So the predicate adds information only through proper powers. In BS(1, n), powers of (q, k) with k ≠ 0 carry the map m ↦ n^{km}, which suggests a link to (Z, +, n^x), and that structure is decidable (Semenov).
2. A parameter-free form of Theorem 2: which structures satisfy the keys without parameters?
3. Does pe-interpretability of (Z, +, ×) imply e-interpretability (by systems) for natural classes, such as rings or groups? Decidability does not distinguish the two (N1), but m-degrees of the Diophantine problem might.
4. Proposition 3.1(b): the statement should be re-read in Lipshitz's paper itself, to confirm it covers Z with negative values, and not only N, in the exact language used.
