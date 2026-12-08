# Random-shape Manin systems: generic decidability outside a window

Written proof, not independently audited. Informal mathematics; no computation.

## 0. The encodings covered

B: Z^m × Z^n → Z^p is a fixed nonzero bilinear map, and B-systems have shape (r_L, r_R, s) as in the companion package GenericDecidabilityOfManinSystemsAtFixedShape. An *i.i.d. random-shape model* is a family of distributions μ_ℓ (ℓ a size parameter) of the following form.
- The shape (r_L, r_R, s) is drawn from an arbitrary law depending on ℓ. It may be adversarial; only the events used below matter.
- Conditional on the shape, the coefficients a^{(q)}_{ij} are i.i.d. with law ν on Z, and the coordinates of the right sides c_q are i.i.d. with law ν′ on Z, independent of a.

Conditions on the laws:
- ν is *balanced*: there is ε > 0 with ν(t + ℓZ) ≤ 1 − ε for every prime ℓ and every t.
- ν(0) > 0 and ν(1) > 0.
- For ν′ put β_Q = max_t ν′(t + QZ).

Examples: ν = ν′ uniform on [−H, H], H ≥ 1 fixed, or growing with ℓ (then β_2 = (H+1)/(2H+1)). This covers dense encodings in which the shape is written first and the coefficients are fixed-width or bounded, with any shape law.

It does not cover:
- laws with dependent coefficients, such as uniform strings of a fixed total length with self-delimiting integers;
- sparse laws whose ν(0) tends to 1 with ℓ;
- the fixed-shape height-box model, which is treated in the companion package.

A generic algorithm (Kapovich–Myasnikov–Schupp–Shpilrain) never errs and halts with μ_ℓ-probability tending to 1.

## 1. The wide side: almost all systems are solvable, with a polynomial-time witness

Say B has a *unimodular left slice* if some y ∈ Z^m makes v ↦ B(y, v), Z^n → Z^p, surjective. Examples:
- B = uv (y = 1);
- multiplication in an order 𝒪 of a number field (y = 1);
- B(u, v) = (u_1 v_1, u_2 v_2) (y = (1, 1)).

**KNOWN input (Nguyen–Wood).** H. H. Nguyen and M. M. Wood, *Random integral matrices: universality of surjectivity and the cokernel*, Invent. Math. 228 (2022), arXiv:1806.00596, Theorem 1.1: for an n × (n + u) matrix with i.i.d. balanced entries, the probability that it is surjective onto Z^n tends to Π_{k≥u+1} ζ(k)^{−1} as n → ∞. For u = 1 the limit is about 0.4358. Restated, not re-derived.

Put c_ν = inf_{n≥1} Pr[an n × (n+1) matrix with i.i.d. ν entries is onto Z^n]. Then c_ν > 0. The limit is positive, and every term is positive because [I_n | 0] occurs with positive probability when ν(0), ν(1) > 0.

**Theorem 1.1 (PROVED from KNOWN).** Let B have a unimodular left slice y. For every shape and every right side c (no assumption on its law),

  Pr_a[the system (a, c) is solvable] ≥ 1 − (1 − c_ν)^{r_L ⌊r_R/(s+1)⌋}.

Moreover, on this event a solution of polynomial bit length is found in polynomial time.

*Proof.* Take u = y e_i, meaning u_i = y and the other left unknowns 0. Then L_{a,u} v = c reads (A^{(i)} ⊗ β_y) v = c. Here A^{(i)} = (a^{(q)}_{ij})_{q,j} is an s × r_R matrix and β_y = B(y, ·). A tensor product of surjective integer matrices is surjective. So if A^{(i)} is onto Z^s, then L_{a,u} is onto Z^{ps} and the system is solvable for every c.

Split the r_R columns into ⌊r_R/(s+1)⌋ disjoint groups of s + 1. A^{(i)} is onto as soon as one s × (s+1) submatrix is. These submatrices use disjoint entries for different (i, group), so they are independent, and each is onto with probability ≥ c_ν.

The algorithm tests each submatrix, which is unimodular iff the gcd of its maximal minors is 1. It then solves A^{(i)} ⊗ β_y v = c by Hermite normal form. ∎

So the probability tends to 1 as soon as r_L ⌊r_R/(s+1)⌋ → ∞. Examples: r_R ≥ s + 1 and r_L → ∞; or r_R/s → ∞ with r_L ≥ 1. The symmetric statement holds for a unimodular right slice, with r_L and r_R exchanged.

**Proposition 1.2 (any B, bounded coefficients; PROVED).** Let ν be supported in [−K, K] and balanced, and let B be primitive: its coordinate forms are independent modulo every prime and its left radical is saturated. Let u_* consist of lifts of a basis of Z^m/rad_L in the first m' slots (r_L ≥ m'). Then

  Pr_a[L_{a,u_*} is onto Z^{ps}] ≥ 1 − 2 P_0^{ps} (1 − ε)^{r_R},  P_0 = (ps)! (m′ K ‖B‖)^{ps},

where ‖B‖ is the largest |B_k(ẽ_i, f_b)|. On this event every c is solvable.

*Proof.* The entries of L_{a,u_*} are bounded by m′K‖B‖. If rank_Q L = ps, the gcd of its maximal minors divides a nonzero minor, which has absolute value ≤ P_0. So non-surjectivity forces rank_ℓ L < ps for some prime ℓ ≤ P_0 (rank_Q < ps forces it for every ℓ).

Fix ℓ and a nonzero λ ∈ F_ℓ^{s×p}. As in Lemma 1.2 of the companion package, column block j imposes a condition Σ_q Σ_{i≤m′} a^{(q)}_{ij} (λ_q·B)(ẽ_i, ·) ≡ 0 in which some vector (λ_{q₀}·B)(ẽ_{i₀}, ·) is nonzero mod ℓ (primitivity). Conditioning on the other coefficients, this has probability ≤ 1 − ε. The blocks are independent, giving (1 − ε)^{r_R}. Summing over fewer than 2ℓ^{ps−1} classes λ and over ℓ ≤ P_0 gives the bound. ∎

This needs r_R ≫ (ps)² log(psK). Theorem 1.1 needs only r_R ≥ s + 1 when r_L → ∞; the slice hypothesis is what buys the linear range.

## 2. The overdetermined side: almost all systems are unsolvable, with a modular certificate

**Theorem 2.1 (PROVED).** For every Q ≥ 2 and every shape,

  Pr[(a, c) is solvable modulo Q] ≤ Q^{m r_L + n r_R} β_Q^{ps}.

An unsolvable-mod-Q system is certified unsolvable over Z by exhaustive search modulo Q, in time Q^{m r_L + n r_R} · poly.

*Proof.* There are Q^{m r_L + n r_R} assignments mod Q. For each fixed assignment x, the event F_a(x) ≡ c (mod Q) has probability ≤ β_Q^{ps} given a, because c is independent of a with i.i.d. coordinates. Apply the union bound. ∎

For ν′ uniform on [−H, H], β_2 = (H+1)/(2H+1). For B = uv, almost all systems are unsolvable once s·log_2((2H+1)/(H+1)) − (r_L + r_R) → ∞. As H → ∞ this is s − (r_L + r_R) → ∞. Using Q ≈ H instead, β_Q ≈ 1/Q gives the same edge s ≥ r_L + r_R + ω(1). That is the complex-emptiness edge of the fixed-shape model.

## 3. Generic decidability outside a window

**Corollary 3.1 (PROVED from KNOWN).** Let B have a unimodular left slice. In any i.i.d. random-shape model, QBLIN(B) is generically decidable if, with μ_ℓ-probability tending to 1, the shape satisfies at least one of:
(W) r_L ⌊r_R/(s+1)⌋ ≥ ω(1), or the symmetric condition if B also has a right slice;
(O) ps log(1/β_2) − (m r_L + n r_R) log 2 ≥ ω(1).

On the instances where (W) holds, the generic algorithm answers "yes" with a polynomial-time witness. On the instances where (O) holds, it answers "no" with a mod-2 certificate.

*Proof.* The algorithm runs three steps in turn:
1. Run the test of Theorem 1.1. If it succeeds, answer "yes".
2. Search modulo 2. If no solution exists mod 2, answer "no".
3. Otherwise run, without bound, a parallel search for an integer solution and for a local obstruction.

Every answer is correct. By Theorems 1.1 and 2.1, steps 1–2 halt with probability ≥ 1 − (1 − c_ν)^{r_L⌊r_R/(s+1)⌋} or ≥ 1 − 2^{m r_L + n r_R} β_2^{ps} on the respective shapes. ∎

**The window.** For B = uv with ν = ν′ uniform on [−H, H], the shapes not covered are, up to bounded and logarithmic slack,

  max(r_L, r_R) ≲ s ≲ (r_L + r_R) / log_2((2H+1)/(H+1)).

For H → ∞ this is max(r_L, r_R) ≲ s ≲ r_L + r_R. That is exactly the middle band (bands II–IV) of the fixed-shape analysis in the companion package BandsOfRandomRankOneBilinearSystems. For H = 1 the upper edge is about 1.71(r_L + r_R).

So for the rank-one problem, every natural i.i.d. random-shape law is generically decidable unless it puts non-vanishing mass on shapes with max(r_L, r_R) ≲ s ≲ r_L + r_R. For example, the shape law uniform on {r_L r_R s ≤ ℓ} puts almost all mass on s ≫ r_L + r_R, since most triples have small r_L r_R. So QBLIN(uv) is generically decidable under that law, with "no" answers.

## 4. What is not proved, and generic undecidability

- **Inside the window.** No generic algorithm and no generic undecidability is proved.
- **Rybalov-type amplification.** A proof of generic undecidability (in the style of A. N. Rybalov's results for H10 in Skolem form or as polynomial trees) would need a set of positive probability on which solvability is equivalent to that of an arbitrary given instance. With i.i.d. coefficients the natural candidates fail: rows that do not constrain (all coefficients 0, right side 0) have probability ν(0)^{r_L r_R}ν′(0)^p → 0, and unknowns that occur in no row are rare. We know no such set, and we state no theorem.
- **Average-case time.** The witness of Theorem 1.1 is polynomial. The mod-2 certificate of Theorem 2.1 takes time 2^{m r_L + n r_R}. So no Levin average-polynomial-time statement is claimed on the overdetermined side, except when r_L + r_R = O(log(input size)).

## 5. Self-check and weakest steps

1. Theorem 1.1 depends on Nguyen–Wood only through c_ν > 0 uniformly in n. If ν(0) or ν(1) is 0, the finite-n positivity must be checked separately; the limit is still positive.
2. The tensor-product surjectivity: if A: Z^a → Z^b and C: Z^c → Z^d are onto, then A ⊗ C is onto, since the images of e_j ⊗ e_k span. Correct.
3. Theorem 2.1 is a union bound and uses only the independence of c from a.
4. Weakest point of scope: the covered encodings fix ν. Uniform strings of fixed length with self-delimiting integers produce weakly dependent coefficients; we expect the same conclusions, but this is not proved.
