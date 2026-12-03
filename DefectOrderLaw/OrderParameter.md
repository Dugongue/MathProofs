# The order parameter of the defect-order law (2026-12-03)

Sources read:
- Curticapean–Xia, arXiv 1511.02321 (CX). Read the abstract and §1.
- Curticapean, arXiv 2102.04340 (C21). Read the abstract and the §1 outline.
- the dial survey's `R-the dial survey-dials.md`, read after my first pass.

Anything else is marked (recall).

## 0. Verdict up front

**The hypothesis "local (per row/column) symmetry breaking ⇒ XP-tight; global/topological ⇒ FPT" is KILLED in both directions** (§2).

The invariant that does separate the dials is the **free rank** ρ (§1): the minimum number of free-fermion evaluations (Pfaffians/determinants of reweighted or symmetry-transformed instances) whose linear combination gives the dial. Three properties determine how ρ grows:
- **mobility**: whether the defect is pinned in the instance or annealed (summed over positions);
- **interaction**: whether the inserted operator is one-body (Gaussian) or many-body;
- **arity modulo the symmetry of the free point**.

The corrected law is stated precisely in §4.

## 1. The invariant: free rank

**Setup.**
- Free point: Z_0(w) = Σ_{M∈PM(G)} s(M) Π_{e∈M} w_e, where s = sgn_D is the Pfaffian sign for a fixed orientation D (for det, s = sgn on S_n = PM(K_{n,n})). Z_0 is one Pfaffian for every weighting w, including weightings with zeros.
- Dial: Z_Φ(w) = Σ_M s(M) w(M) Φ(M), where Φ: PM(G) → R is the correction (Φ = target weight / free weight).
- A *Gaussian twist* is a function M ↦ Π_{e∈M} u_e. Since Z_0(w∘u) is one Pfaffian, every twist is free.

**Definition.** ρ(Φ) = min r such that Φ = Σ_{t≤r} c_t Π_e (u^{(t)}_e)^{x_e} on PM(G). This is the exponential sparsity of Φ on the matching polytope's vertices. The symmetric version ρ_Γ also allows the free point's symmetry group Γ to act on each term: GL_n×GL_n for det, which is the dial survey's class S, mixed discriminants.

**Theorem 1 (PROVED, elementary).** Z_Φ costs ρ(Φ)·poly(n), given the decomposition. The free rank satisfies the following.
- (a) ρ(ΦΨ) ≤ ρ(Φ)ρ(Ψ) and ρ(Φ+Ψ) ≤ ρ(Φ)+ρ(Ψ).
- (b) *Pins.* [S ⊆ M] is one twist: give weight 0 to every other edge at V(S).
- (c) *Charges.* If Φ = F(ℓ_1(M), …, ℓ_r(M)) with ℓ_j(M) = Σ_{e∈M} c_{je} linear and taking N_j values on PM(G), then ρ ≤ Π N_j. For Z-valued ℓ_j, use y^{ℓ} twists and a Vandermonde system; for torsion ℓ_j ∈ Z/m, use characters (roots-of-unity twists).

Hence there are two decoupling resources:
- **(P) pins**: a degree-d correction with m monomials gives ρ ≤ m ≤ n^{O(d)};
- **(H) Hubbard–Stratonovich over charges**: an interaction of rank r in charges of range N gives ρ ≤ N^r.

Torsion charges (N = O(1)) make rank-r interactions FPT. Positional or Z-valued charges (N ~ n) make them XP.

**All known upper bounds as instances of Theorem 1.**

| Dial | Correction Φ | Resource | ρ |
|---|---|---|---|
| genus g | (−1)^{q(h(M))}, q a quadratic form on H_1(Σ;F_2), h linear in x mod 2 (Galluccio–Loebl; Cimasoni–Reshetikhin (recall)) | H, 2g torsion charges | 4^g |
| non-planar edges / crossings δ | genus ≤ δ, or pins on the δ extra edges | H or P | ≤ 2^δ |
| CX combined matchgates (δ occurrences of a gadget that is a sum of t matchgates) | product of δ local factors | (a) | t^δ (KNOWN, CX §1.3) |
| k apices | partner of each apex = positional charge, n values; each sector is a monomer-with-disorder-string, which is Pfaffian | P | n^k |
| Imm_λ, b(λ) = b | sgn·χ_λ = χ_{λ'} = character polynomial in cycle counts c_1..c_b (Specht (recall)) | c_1: H (one Z-charge, N = n+1); c_{j≥2}: P (j-cycle pins) | n^{O(ι)}·(n+1), with ι ≤ b (§3) |
| Per_q mod (q+1)^K | Σ_{k<K} (q+1)^k (−1)^k C(inv, k), where inv is a two-body charge | P | n^{O(K)} |
| perm mod 2^K | the same at q+1 = 2 | P | n^{O(K)} |
| mixed discriminant, δ non-rank-1 | (the dial survey §5) | Γ-rotation, then 2^δ | ρ_Γ ≤ 2^δ |

## 2. Killing the local/global hypothesis

**Local ⇒ XP: KILLED.** The first counterexample is the strongest, because it sits inside the immanant setting itself.

1. **Fixed-point functionals (PROVED).**
   - For any f: {0..n} → Q, F_f(A) := Σ_σ sgn(σ) f(fix σ) Π a_{iσ(i)} is computable in poly(n).
   - Proof: det(A with diagonal scaled by t) = Σ_j t^j Σ_{fix σ = j} sgn σ m_σ. Interpolate at n+1 values of t.
   - The defect is per-row/column, a class function, annealed over all positions, and of arbitrary order. For example, f = C(·, b) gives "b-th order" for every b ≤ n.
   - Character content: b!·C(c_1, b) is the character of Ind_{S_{n−b}}^{S_n} 1 = Σ_{μ⊢b} f^μ Σ_{λ/μ horiz. strip} χ_λ.
   - So F_{b!C(·,b)} = Σ_{μ⊢b} f^μ Σ_λ Imm_{λ'}, a positive combination of immanants. Its constituents include shapes with b(λ') = b, which are W[1]-hard as families by C21. The sum is in P: **hardness cancels**.
   - Consequence: neither character degree b nor "per-row symmetry breaking" is the order parameter. The fixed-point count c_1 = Σ_i x_ii is a **one-body (Gaussian) charge**, so one parameter t covers all orders at once.
2. **Linear charge moments (PROVED).** Σ_M s w ℓ(M)^δ is poly for every δ, by the same interpolation.
3. **Pinned local defects are FPT (KNOWN/PROVED).** Crossings, extra edges and CX gadgets (the dial survey rows 2–4, 14).

**Global ⇒ FPT: KILLED.**
- **Hadwiger number.** A global minor-theoretic parameter. #W[1]-hard (CX Thm 1.1, KNOWN); even XP is open.
- **perm mod 2^k.** Global, 2-adic, and attached to no location. ⊕W[1]-hard under randomized reductions (CX Thm 1.3, KNOWN).
- **Treewidth** is global and FPT, so global does not decide either way.

**Algebraic-symmetry candidates: KILLED.**
- The stabilizer of the polynomial is not graded. det has stabilizer of dimension 2n²−2. Every immanant other than det and perm has the permanent's preserver group, a torus ⋊ S_n with transpose (linear-preserver results of Duffner / de Seguins Pazzis (recall)). The stabilizer collapses completely at δ = 1, and the complexity still ranges from P to VNP.
- Character degree is also killed (item 1).

## 3. The interaction degree ι refines b for immanants (PROVED upper bound)

**Definition.** For a class function φ, write sgn·φ = P(c_1, c_2, …) (character polynomial). Let ι(φ) be the maximum, over monomials of P, of Σ_{j≥2} j·a_j, where a_j is the exponent of c_j.

**Bound.** Σ_σ sgn σ·φ(σ)·m_σ costs n^{O(ι)}·poly(n).
- Each monomial Π_{j≥2} C(c_j, a_j) is a sum over choices of a_j disjoint j-cycles: pins on ≤ ι entries, n^{O(ι)} choices.
- For each choice, the complementary minor is a determinant in which c_1 is handled by the diagonal-t twist and interpolation.
- Write each monomial in falling-factorial (binomial) form first.

**Consequences.**
- ι ≤ b(λ) for Imm_λ, with ι = 0 for every f(c_1). This explains item 2.1 and Curticapean's eq. (1), sgn·(fix − 1).
- **Alignment with C21 (PLAUSIBLE).** C21's hardness resources are dominos/tetrominos, or a large staircase. These are exactly what makes the Murnaghan–Nakayama values on classes (2^d, 1^{b−2d}) nonzero, i.e. 2-cycle monomials c_2^d in P. Hardness comes from the two-body charge c_2, never from c_1. This is consistent with conjecturing C21's dichotomy as "W[1]-hard iff ι unbounded".

## 4. Corrected defect-order law (the order-parameter note form)

**Hypotheses.**
- (H0) Free point: a Pfaffian/determinant family closed under edge reweighting and vertex deletion.
- (H1) Dial: Z_δ = Σ_M s(M) w(M) Φ_δ(M), with Φ_0 ≡ 1 and Φ_δ given by a poly-time description.
- Classify each elementary defect as either
  - **pinned** (a fixed location in the instance, of arity a modulo the symmetry Γ of the free point), or
  - **annealed** (an insertion O summed over all positions, at perturbative order δ);
- and classify each insertion O as
  - **one-body**: O = ℓ(x) linear in the edge indicators, i.e. a Gaussian twist, or
  - **interacting**: not in the span of twists modulo lower order, *on the instance's matching space*. Planar Kasteleyn shows that (−1)^{inv} becomes one-body on planar PM(G). On genus g it has F_2-rank exactly 2g on the cycle space.

**Law.**
- **(L1) Upper bounds, PROVED by Theorem 1.**
  - Pinned with arity mod Γ ≤ a: cost (states per defect)^δ ≤ 2^{aδ}·poly. This is FPT.
  - Pinned with arity ~n (apex): n^δ.
  - Annealed one-body: poly(n) for all δ simultaneously.
  - Annealed interacting with s-body insertions: n^{O(sδ)}.
  - Torsion-charge interactions of F_2-rank r: 2^r.
- **(L2) Lower bounds, CONJECTURE, with all known instances confirming.** If the defects are (i) annealed and interacting, or (ii) pinned with arity mod Γ unbounded in n, then the dial is #W[1]-hard (⊕W[1]-hard for 2-adic/parity versions) in δ, and #P/VNP-hard at δ = poly(n). Known confirmations:
  - immanants (C21; (i));
  - apices (CX Thm 1.2; (ii));
  - perm mod 2^k (CX Thm 1.3; (i), realised by k apices);
  - Per_q mod (q+1)^K (Theorem 2 below);
  - Haf mod 2^K (the dial survey row 9).
- **(L3) Order parameter.** The order parameter is log_n ρ_Γ(Φ_δ). It is Θ(δ) in the XP-tight phase, O(δ/log n) in the FPT phase (ρ_Γ = f(δ)), and O(1) in the free phase.
  - The original conjecture's heuristic "the perturbation series does not truncate" is precisely case (i): the annealed vertex is interacting, so the series runs over positions.
  - Genus is case (H) with torsion charges: the series is replaced by a finite Fourier sum over spin structures.

**Theorem 2 (PROVED, given CX Thm 1.3). Per_q mod (q+1)^K is ⊕W[1]-hard parameterized by K** (randomized fpt-reductions).
- Proof: For integer A, Per_q = Σ_k (q+1)^k T_k with T_k = Σ_σ (−1)^{inv σ − k} C(inv σ, k) m_σ ∈ Z. At q = 1, perm(A) ≡ Σ_{k<K} 2^k T_k (mod 2^K). So (T_0, …, T_{K−1}) determines perm mod 2^K, with the same n and the same parameter. Apply CX Thm 1.3. ∎
- This upgrades the original conjecture's q-dial from "XP, hardness unknown" to XP-tight. The analogous statement for Haf_q follows from the dial survey row 9. The #W[1] (exact counting) version is now also proved, with K = k² + 1 ([PerqCountingHardness.md](PerqCountingHardness.md)).

**Remaining tension (OPEN): rank-type defects with Z-valued charges.**
- Case (H) with N ~ n also gives n^r. Examples: Barvinok's rank-r permanent (occupation numbers), and counting perfect matchings of a planar or bipartite graph with prescribed counts of r edge colours.
- The law as stated does not classify these, because the charges are one-body but there are r of them jointly.
- Prediction: XP-tight. No hardness is known to me or to the dial survey.

## 5. Verdicts

- Hypothesis "local ⇒ XP-tight": KILLED (fixed-point functionals; linear moments; pinned gadgets).
- Hypothesis "global ⇒ FPT": KILLED (Hadwiger #W[1]-hard, CX; perm mod 2^k ⊕W[1]-hard, CX).
- Stabilizer dimension as order parameter: KILLED (it collapses at δ = 1; preserver result is (recall)).
- Character degree b as order parameter: KILLED (a sum of W[1]-hard immanants is in P, §2.1).
- Theorem 1 (free rank bound; pins + charges; submultiplicativity): PROVED.
- Fixed-point functional in P for every f: PROVED.
- Interaction-degree bound n^{O(ι)} for class functions: PROVED.
- ι unbounded ⇔ C21 hardness: PLAUSIBLE.
- Theorem 2 (Per_q mod (q+1)^K ⊕W[1]-hard): PROVED, modulo CX Thm 1.3 (KNOWN, randomized).
- Corrected law L1: PROVED. L2: CONJECTURE (5 KNOWN/PROVED confirmations, 0 counterexamples found). L3: definition plus PLAUSIBLE.
- Genus Kasteleyn sign = F_2-quadratic form of rank 2g on the cycle space: KNOWN (recall: Galluccio–Loebl, Tesler, Cimasoni–Reshetikhin).
- Rank-r permanent / r colour-count constraints XP-tight: OPEN.

## 6. Three strongest results
1. **Hardness cancels among immanants.** Σ_σ sgn σ f(fix σ) m_σ is in P for every f, yet for f = C(·, b) it is a positive sum of immanants that includes W[1]-hard shapes. This kills both "per-row breaking ⇒ XP" and "character degree is the dial". It isolates the one-body vs interacting distinction (c_1 vs c_{≥2}).
2. **Theorem 2.** The q-permanent dial at q = −1 is XP-tight (⊕W[1]-hard in K), by a two-line transfer from CX's mod-2^k theorem.
3. **Free rank ρ_Γ as the order parameter.** One rank, submultiplicative, with two decoupling resources: pins (n^{O(d)}) and charge Fourier (N^r). It reproduces every known upper bound: genus, crossings, CX gadgets, apices, immanants, q-adic/2-adic, mixed discriminants. The dichotomy becomes pinned/annealed × one-body/interacting × arity mod Γ.

## 7. Best next thread
Decide the r-charge case. Is counting perfect matchings of a planar (or bipartite) graph with prescribed counts of r edge colours #W[1]-hard in r? It is n^{O(r)} by Theorem 1(c). Reduce from CX's k-apex construction: replace each apex's star by a colour class with the constraint "exactly one edge of colour j". A yes answer means one-body charges are XP-tight once there are δ of them jointly, so L2 needs a clause for them. A no answer (FPT) makes "interaction" the sole source of XP-tightness.
