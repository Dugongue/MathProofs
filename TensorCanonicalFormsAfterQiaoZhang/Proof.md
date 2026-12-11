# Proofs

Status: informal, not independently audited. Theorems 1 and 2 are unconditional; Theorem 2 uses the Qiao–Sun canonical form. Section 4 discusses the Qiao–Zhang manuscript (unrefereed), whose statements we only read.

Notation: U_i = F_q^{n_i} with standard bases e_1, …, e_{n_i}; n = n₁ + n₂ + n₃. A tensor T has coordinates T_{ijk}. Fix any total order on F_q. Tensors are compared lexicographically by their coordinate sequences, where the index triples (i, j, k) are ordered lexicographically. For a group Γ acting on tensors, lexmin(Γ·T) is the lex-leader of the orbit.

## 1. Lex-leaders under lower-triangular groups

Let B_i⁻ ≤ GL(U_i) be the lower-triangular group: g e_j ∈ span{e_{j′} : j′ ≥ j}.

**Theorem 1.** Let Γ ≤ B₁⁻ × B₂⁻ × B₃⁻ be given by generators. Then lexmin(Γ·T) and the full set {g ∈ Γ : g·T = lexmin(Γ·T)}, a right coset of a stabiliser, can be computed deterministically in q^{O(n)} poly(InSize) time. No Qiao–Zhang result is used.

*Proof.* List the positions π₁ < π₂ < ⋯ < π_L in lex order, with L = n₁n₂n₃. Let F_t = span{e_π : π >_lex π_t}, the span of the final segment after position t.

*Step 1: F_t is Γ-invariant.* For g = (g₁, g₂, g₃) ∈ Γ, the image (g₁⊗g₂⊗g₃) e_{(i,j,k)} is a combination of e_{(i′,j′,k′)} with i′ ≥ i, j′ ≥ j, k′ ≥ k. Such an index is ≥_lex (i, j, k). So each basis vector of F_t is mapped into F_t.

*Step 2: prefixes are equivariant.* Hence Z_t := Z/F_t ≅ F_q^t (the first t coordinates) is a Γ-module, and the coordinate projection ρ_t: Z → Z_t is Γ-equivariant.

*Step 3: the greedy invariant.* We maintain c_t ∈ F_q^t, an element h_t ∈ Γ and generators of a subgroup K_t ≤ Γ with these properties:
- c_t = lexmin ρ_t(Γ·T);
- ρ_t(h_t T) = c_t;
- K_t = Stab_Γ(c_t) for the action on Z_t.

Then {g : ρ_t(gT) = c_t} = K_t h_t: indeed ρ_t(gT) = c_t iff g h_t⁻¹ fixes c_t. Start with t = 0, the empty prefix, K₀ = Γ and h₀ = 1.

*Step 4: one step of the greedy.* The fibre of Z_{t+1} → Z_t over c_t is {(c_t, a) : a ∈ F_q}. Because the kernel line F_t/F_{t+1} is invariant, K_t acts on this fibre by affine maps. The (t+1)-prefixes of elements of Γ·T that extend c_t are exactly K_t·(c_t, a₀), where a₀ is the (t+1)-th coordinate of h_t T. A lex-least (t+1)-prefix must extend the lex-least t-prefix. So c_{t+1} = (c_t, a*), where a* is the least element of the orbit K_t·a₀ ⊆ F_q. Pick k ∈ K_t with k·a₀ = a*, and set h_{t+1} = k h_t and K_{t+1} = Stab_{K_t}(a*). At t = L we get c_L = lexmin(Γ·T) and the coset K_L h_L.

*Step 5: cost.* Γ acts faithfully on Ω = U₁ ⊔ U₂ ⊔ U₃, which has at most 3q^{max n_i} points. K_t acts on Ω ⊔ F_q: naturally on Ω, and on F_q through the fibre action, which is computed from the generators' matrices. Schreier–Sims for permutation groups (Sims; Furst–Hopcroft–Luks) computes orbits, transversal elements and point stabilisers, with generating sets of polynomial size, in time polynomial in |Ω| + q and the number of generators. There are L ≤ n³ steps, so the total cost is q^{O(n)} poly. ∎

**Corollary 1.1.** Lex-leaders under the full group GL(U₁) × GL(U₂) × GL(U₃) can be computed in time q^{Σ_i n_i(n_i−1)/2 + O(n)}, about the square root of the naive bound q^{Σ n_i²}.

*Proof.* Write GL = ⊔_h (B⁻)³ h over right coset representatives h of (B⁻)³; these correspond to triples of complete flags, and there are ∏_i |GL(n_i, q)|/|B_{n_i}⁻| ≤ q^{Σ n_i(n_i−1)/2 + O(n)} of them. Then lexmin(GL·T) = min_h lexmin((B⁻)³·(hT)), and Theorem 1 computes each inner term. ∎

*Remarks.*
- The value lexmin((B⁻)³ h T) depends only on the double coset (B⁻)³ h Aut(T). Qiao–Zhang Thm 8.1 computes Aut(T), but for tensors with small automorphism groups this does not reduce the count.
- All of the hardness of lex-leaders sits in the choice of flags. Our package TensorLexLeaderNPComplete reduces from minimum distance of a k-dimensional code, embedded as a diagonal space of k slices. Minimum distance is solvable in q^k poly, so that NP-hardness does not rule out a q^{O(n)} lex-leader algorithm. No fine-grained lower bound is available in our setting.

## 2. Canonical forms for thin tensors

**Theorem 2.** Let T ∈ F_q^{n₁ × n₂ × k}, viewed as a k-tuple of n₁ × n₂ slices. Let QS(·) be the Qiao–Sun canonical form of matrix tuples under the left–right action (arXiv:2409.12457, Theorem 1.1, opened: Las Vegas poly(n₁, n₂, k, log q)). Then

CF(T) := lexmin { QS(g·T) : g ∈ GL(k, q) }

is a canonical form for 3-tensor isomorphism. It takes q^{k²} poly(n₁, n₂, log q) Las Vegas time; the output is a fixed function of T, and only the running time is random. Hence 3-tensors with one side k = O(√(n₁ + n₂)) have canonical forms in q^{O(n)}, and n × n × n tensors have canonical forms in q^{n²} poly, against the naive q^{3n²}.

*Proof.* Let T′ = (L, R, h)·T. The left–right action and the third-mode action commute, so g·T′ = (L, R, 1)·(gh)·T, and QS(g·T′) = QS((gh)·T) because QS is invariant under left–right equivalence. As g ranges over GL(k, q), so does gh. The two sets of values coincide, and so do their minima. Moreover CF(T) = QS(g*·T) for a minimising g*, and QS(g*·T) is left–right equivalent to g*·T, which is isomorphic to T. ∎

Theorem 2 is close to the use of matrix-tuple canonical forms that Qiao–Sun describe in their introduction (partially fixing one direction and canonising the rest). We claim nothing beyond writing it down.

## 3. Transfer to groups

**Proposition 3.** Let p be an odd prime. The following are equivalent, up to polynomial factors in N = p^{n+m}:
- (a) canonical forms (canonical Cayley tables) for p-groups of class ≤ 2 and exponent p of order N, computable in poly(N);
- (b) canonical forms for alternating F_p-bilinear maps β: F_p^n × F_p^n → F_p^m under GL(n) × GL(m), computable in p^{O(n+m)}.

*Proof.* We use the Baer correspondence, which matches such groups G with alternating maps up to isomorphism (Grochow–Qiao, arXiv:1907.00309, use it for isomorphism). For G of class ≤ 2 and exponent p, p odd, let V = G/[G,G] and W = [G,G]. Then β_G: V × V → W, (x, y) ↦ [x, y], is alternating and its image spans W.

Conversely, a spanning β defines a group G_β on V × W by (v, w)(v′, w′) = (v + v′, w + w′ + ½β(v, v′)). Then G_β ≅ G if β = β_G, and G_β ≅ G_{β′} iff β and β′ are equivalent. A non-spanning β is a spanning map into its image span W₀, together with dim W − dim W₀ extra trivial coordinates, so its canonical form is that of the spanning part plus a number.

(b) ⇒ (a): compute β_G in poly(N), apply CF, and output the Cayley table of G_{CF(β_G)} with elements listed in lex order of their coordinates.

(a) ⇒ (b): form G_β (N elements), apply the canonical table, and read off a map from the labelled table by canonical choices. Take the lex-first (by label) elements forming a basis of G/[G,G] and of [G,G] (computed from the table), and record the commutator map in those bases. This is a function of the labelled table only, so the output depends only on the class of β, and it is equivalent to β. ∎

Remark. Our Proposition 3 needs the maps to be alternating. General 3-tensors relate to alternating maps through the Grochow–Qiao gadget reductions. These are kernel reductions, so they transfer complete invariants, but they transfer canonical forms only if an object in the source can be reconstructed from the canonical image, and we have not checked that for those gadgets.

## 4. Why the Qiao–Zhang statements give no canonical form

1. The QZ algorithms output a transporter coset u·Stab(T), and the representative u depends on the input encoding, not only on the class of T. Getting a canonical form from a coset algorithm needs a canonical rule for choosing. In general, polynomial-time isomorphism does not yield canonical forms by a uniform argument: "every polynomial-time decidable equivalence relation has a polynomial-time canonical form" is equivalent to P = NP (Blass–Gurevich; Fortnow–Grochow; recorded in our package CanonicalFormsAndPNP). So canonical forms must come from structure.
2. A canonical version of QZ would need, at each stage, either branching over an isomorphism-invariant set followed by a minimum, or an isomorphism-invariant computed object. QZ already uses some canonical objects. One is the "canonical common zero block" of Lemma E.19, which is covariant (and is among the steps flagged as hard to verify). Others: invariant flags, socles and radicals from the matrix-group structure results (Thm 5.1–5.3). Their branching steps enumerate marks or summand subsets. Whether every branching set is invariant, and whether the base cases have canonical versions, is not addressed in the manuscript. The base cases are the classical degree-2 solver Prop 7.2; matrix tuple congruence over F_{2^f}, Thm 4.1, via *-algebras; and the Luks–Miyazaki divide-and-conquer on solvable and alternating-dominant parts. For permutation-group divide and conquer, canonical versions are classical (Babai–Luks 1983). For the *-algebra steps of congruence and for the classical-group cohomology steps, we know of no canonical version.
3. Analogy: Babai's quasipolynomial GI test (2015) was followed by quasipolynomial canonical forms (Babai, STOC 2019) only after the algorithm was re-engineered. The same is needed here.

## 5. Status

- Theorem 1: proved, unconditional.
- Corollary 1.1: proved.
- Theorem 2: proved modulo Qiao–Sun Theorem 1.1.
- Proposition 3: proved, using the Baer correspondence (standard; not re-opened).
- q^{O(n)} canonical forms for n × n × n tensors: OPEN. Not implied by the QZ statements.
- q^{O(n)} lex-leaders: OPEN, and not ruled out by the known NP-hardness.
