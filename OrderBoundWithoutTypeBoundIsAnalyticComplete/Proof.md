# An order bound without a type bound leaves Hilbert's tenth problem Σ¹₁-complete: proofs

Informal written proof, not independently audited.

## 0. Statement

For an integer ρ ≥ 1 let H^ρ = H^ρ(C²) be the ring of entire functions F on C² of order at most ρ:
 limsup_{r→∞} log log M_F(r) / log r ≤ ρ, M_F(r) = max_{‖z‖≤r} |F(z)|,
with no condition on the type. L = {z_1, z_2, e^{2πiz_1}, e^{2πiz_2}}, all in H^ρ since ρ ≥ 1.

**Theorem 1.** H10(H^ρ, L) is Σ¹₁-complete, for every integer ρ ≥ 1.

Contrast (package `GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo`, cited as [G]): for order ≤ ρ *with finite type* (ℰ_ρ = ⋃_{σ,C} K_{ρ,σ,C}), for order < ρ, and for finite order, the same problem is Σ⁰₂-complete. So the type bound, not the order bound, is what makes the problem arithmetical. H^ρ is an intersection ⋂_k ℋ^{<ρ+1/k} of Σ⁰₂ rings but is not σ-compact in the sense of [G], and Theorem 1 shows the intersection does not inherit the ceiling.

Notation of [A] = `HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete` and [G]: s_j = e^{2πiz_j} − 1; ζ^h, ζ^v the linewise lifts of "integer constant" to horizontal lines z_2 ∈ Z and vertical lines z_1 ∈ Z; the ideal (s_2, z_1 − z_2) is the set of functions vanishing at the points (n, n), (s_2, z_1 − z_2 − 1) at the points (n + 1, n).

## 1. Upper bound

A tuple of entire functions is given by its Taylor coefficients, a point of a Polish space; satisfying a polynomial system with the computable constants of L is a Π⁰_1 condition on the coefficients, and "order ≤ ρ" is arithmetical in the coefficients (order = limsup_{|α|→∞} |α| log|α| / log(1/|a_α|), Hadamard's formula, in the several-variable form for the homogeneous parts). So H10(H^ρ, L) is Σ¹₁.

## 2. The Σ¹₁-complete source: recurring runs of counter machines

A nondeterministic multi-counter machine has registers in N, finitely many states, instructions INC r_i / "if r_i = 0 goto b else DEC r_i, goto c", and nondeterministic branching (several instructions per state). Let REC = {e : the machine M_e, started in state 1 with all registers 0, has an infinite run that visits state 1 infinitely often}.

**Lemma 2.1.** REC is Σ¹₁-hard (indeed Σ¹₁-complete).

*Proof.* (This is the counter-machine form of Harel's recurring problem, J. ACM 33 (1986); we give the direct argument.) By Kleene's normal form, every Σ¹₁ set is {e : ∃f ∈ N^N ∀n R(e, f↾n)} with R primitive recursive. Given e, build M_e that keeps the code of a finite sequence σ (initially empty) in a register and loops: (i) nondeterministically guess a number a by incrementing a fresh register any number of times and then moving on; (ii) replace σ by σ⌢a; (iii) deterministically check R(e, σ) (a terminating counter-machine subroutine); if it fails, enter a halting state; (iv) return to state 1. State 1 is visited only at the start of each loop. A run visiting state 1 infinitely often performs infinitely many successful rounds and yields f with ∀n R(e, f↾n); a run that stays in step (i) forever visits state 1 finitely often; conversely every f gives such a run. Uniform in e. ∎

Every register changes by at most 1 per step, so after n steps all registers are ≤ n.

## 3. The ballast

We add to M_e a deterministic bookkeeping part that runs in parallel, one step per line, and whose data grow like exp(n^{ρ + δ}) with δ = 1/(ζ + 1), where ζ counts visits to state 1. All its transitions are polynomial identities between the data on line n and on line n + 1, with small witnesses.

Data on line n (all integers): the label n (from the line structure: λ_n = n, with λ_{n+1} = λ_n + 1 and λ_0 = 0 as in [A]); the configuration (q_n, r_n) of M_e; a visit counter ζ_n; a schedule counter m_n with an auxiliary block (P_n, j_n, a_n) that computes the next threshold (m_n + 1)^{ζ_n + 1} by repeated multiplication; and ballast registers B^{(0)}_n, …, B^{(ρ)}_n.

Transitions (line n → n + 1; each is a finite disjunction of conjunctions of polynomial equations, turned into one system by multiplying, as in [G, §2]):
1. (q_{n+1}, r_{n+1}) is a successor of (q_n, r_n) under M_e, with four-squares witnesses for r_i − 1 ≥ 0 as in [G].
2. ζ_{n+1} = ζ_n + 1 if q_{n+1} = 1, and ζ_{n+1} = ζ_n otherwise. (So ζ_n is the number of visits to state 1 by time n.)
3. Threshold computation: when the block is idle and ζ or m has just changed, it restarts with a = m + 1, P = 1, j = ζ + 1, and on each line performs P ← P·a, j ← j − 1 until j = 0; then it is idle with P = (m + 1)^{ζ+1}. If ζ changes during a computation, it restarts. (A restart costs at most ζ + 1 lines.)
4. Schedule: m_{n+1} = m_n + 1 if the block is idle and n + 1 ≥ P_n (written n + 1 − P_n = sum of four squares, else P_n − n − 2 = sum of four squares in the other branch), and m_{n+1} = m_n otherwise.
5. Ballast: B^{(0)}_{n+1} = B^{(0)}_n·(1 + (m_{n+1} − m_n)) (doubling exactly when m increments), and B^{(k)}_{n+1} = B^{(k)}_n·B^{(k−1)}_n for 1 ≤ k ≤ ρ; initial values B^{(k)}_0 = 2.
6. Negative lines n < 0 are made vacuous by the factor (z_2 + 1 + Σ T_i²) of [G, §2, item 3].

Witness sizes: four-squares witnesses are at most the square roots of the compared numbers; all other transitions are witness-free. Hence every witness on line n is bounded by the largest datum on lines n, n + 1.

**Lemma 3.1 (growth of the ballast).**
(a) log₂ B^{(0)}_n = m_n + 1, and log₂ B^{(k)}_n ≥ Σ_{n′<n} log₂ B^{(k−1)}_{n′}, with equality up to the initial terms.
(b) If ζ_n = Z for all n ≥ n_0, then m_n ≥ c n^{1/(Z+1)} for large n, and log B^{(ρ)}_n ≥ c′ n^{ρ + 1/(Z+1)} for large n (c, c′ > 0 depending on the run).
(c) If ζ_n → ∞, then m_n = n^{o(1)}, and log B^{(k)}_n ≤ n^{k + o(1)} for every k ≤ ρ; registers, ζ_n and the label are ≤ n + O(1), and the threshold data satisfy log(P_n + 2) ≤ (n + 2) log(n + 2).

*Proof.* (a) by induction from item 5. (b) Once ζ is constant, the threshold block restarts only when m changes and needs Z + 1 lines; m increments at the first idle line with n + 1 ≥ (m + 1)^{Z+1}, so m_n ≥ (n − O(m_n(Z + 1)))^{1/(Z+1)} − 1, giving m_n ≥ c n^{1/(Z+1)}. Summing (a) ρ times: log B^{(ρ)}_n ≥ c′ n^{ρ} · n^{1/(Z+1)}. (c) m increments only when n + 1 ≥ (m + 1)^{ζ_n + 1}, so m_n ≤ (n + 1)^{1/(ζ_n+1)} unless m was already larger when ζ last increased; precisely, if n′ ≤ n is the last line at which m incremented, then m_n = m_{n′} ≤ (n′ + 1)^{1/(ζ_{n′}+1)} + 1. If m increments only finitely often, m_n = O(1); otherwise n′ → ∞, so ζ_{n′} → ∞, and m_n ≤ (n + 1)^{1/(ζ_{n′}+1)} + 1 = n^{o(1)}. By (a), log B^{(k)}_n ≤ n^{k}·(m_n + 2) = n^{k + o(1)}. The threshold P and its partial products are ≤ (m + 1)^{ζ+1} with m ≤ n + 1, ζ ≤ n; registers change by at most 1 per line. ∎

The run of M_e visits state 1 infinitely often iff ζ_n → ∞.

## 4. The system and the proof of Theorem 1

The system Ψ_e is the system of [G, §2] with Step replaced by the transition relation of Section 3 (items 1–6), the data vector X of horizontal unknowns and its vertical copy Y as in [G], and the start conditions at (0, 0): q = 1, r = 0, ζ = 0, m = 0, block restarted, B^{(k)} = 2. It is computable from e.

**Soundness (for solutions in H^ρ).** By [G, §2, Soundness] (which holds in all of O(C²)), the line data form an infinite run of M_e together with the bookkeeping of Section 3, x_n on line n for n ≥ 0. Let F be the horizontal unknown carrying B^{(ρ)}: F(z_1, n) = B^{(ρ)}_n for every n ≥ 0, so M_F(n) ≥ |F(0, n)| = B^{(ρ)}_n. If the run visited state 1 only finitely often, ζ would be eventually constant = Z, and Lemma 3.1(b) would give log M_F(n) ≥ c′ n^{ρ + 1/(Z+1)}, so F would have order ≥ ρ + 1/(Z + 1) > ρ, contradicting F ∈ H^ρ. Hence the run visits state 1 infinitely often, and e ∈ REC.

**Completeness.** Let e ∈ REC with a run visiting state 1 infinitely often. Put the run and its (deterministic) bookkeeping on the lines n ≥ 0 and the vacuous data of [G] on n < 0. By Lemma 3.1(c) every datum and witness c_n on line n satisfies

 log(2 + |c_n|) ≤ |n|^{ρ + ε_n}, ε_n → 0. (∗)

*Interpolation with weight.* Let A_n = max over all data and witnesses on lines ±n of (2 + |c|), and N_n = ⌈log₂ A_n⌉ + n. Define the even entire function with positive coefficients

 W(w) = A_0 + Σ_{n≥1} A_n (w/n)^{2N_n}.

Then W(±n) ≥ A_n for all n, W has no zeros on R, and |W(w)| ≤ W(|w|). For r ≥ 1: terms with n > 2r are ≤ A_n 2^{−2N_n} ≤ 2^{−n}; terms with n ≤ 2r are ≤ A_n r^{2N_n}, so log W(r) ≤ log(2r + 2) + max_{n≤2r}(log A_n + 2N_n log r) ≤ C (2r)^{ρ + ε*(2r)} log r, where ε*(R) = max over n ≤ R of the exponents in (∗) restricted to n ≥ √R, plus o(1) from n < √R; ε*(R) → 0. So W has order ≤ ρ.

Each horizontal unknown with line values (c_n) is defined as

 F(z_1, z_2) = W(z_2) · [ (c_0/W(0)) L_0(z_2) + Σ_{n≠0} (c_n/W(n)) L_n(z_2)(z_2/n)³ ],

with L_n(w) = (e^{2πiw} − 1)/(2πi(w − n)) as in [G]. The coefficients c_n/W(n) are bounded by 1, so the bracket converges exactly as in [G] and is of exponential type; F(·, n) = c_n since L_m(n) = δ_{mn}; and |F(z)| ≤ c(1 + ‖z‖)⁴ e^{2π‖z‖} W(‖z‖), so F ∈ H^ρ. Vertical unknowns likewise in z_1 (with W(z_1)). The remaining witnesses are handled exactly as in [G, §2]:
- κ: inverse constants 1/c, 1/(c − 1) of non-zero integers are bounded by 1; glued with the same weight or without it.
- ζ: Q_c(z_1) = (e^{2πiz_1} − 1)/(z_1 − c), bounded by e^{2π(|z|+1)} + 1 uniformly in c; glued as in [G].
- Divisions by s_2 preserve order: |P/s_2|(z) ≤ δ^{−1} max_{‖ζ − z‖ ≤ 1/4} |P(ζ)| [G].
- Point ideals with λ(z_2) = z_2 + 1 (linear): B = ∫₀¹ ∂_1Q(λ + t(z_1 − λ), z_2) dt and C = Q(λ(z_2), z_2)/s_2 have order ≤ ρ (Cauchy estimates; composition with a linear map preserves order). This is the point where the shift coupling of [A]/[G] is essential: a coupling along a non-linear curve z_1 = Λ(z_2) would compose order-ρ functions with Λ and destroy the bound.

So Ψ_e has a solution in H^ρ, with every unknown and witness in H^ρ. Thus e ∈ REC ⟺ Ψ_e ∈ H10(H^ρ, L), and Theorem 1 follows from Lemma 2.1 and Section 1. ∎

## 5. Remarks

1. Why finite type is different. In a fixed class K_{ρ,σ,C} the line data are bounded by C exp(σ(√2 n)^ρ), the data form a finitely branching tree, and "visits state 1 infinitely often" can no longer be enforced by growth: [G, Theorem 1] shows Σ⁰₂. In H^ρ the solution chooses its own rate ε_n → 0, and the ballast converts the Büchi condition "infinitely many visits" into "order ≤ ρ".
2. For non-integer rational ρ = a/b > 1 the same construction works with B^{(k)} replaced by a chain realising exponent a/b (e.g. a schedule for m_n of growth n^{(a−b)/b + 1/(ζ+1)} computed by the same threshold block with exponents b(ζ + 1) and (a − b)(ζ + 1) + b); we have not written this out.
3. One variable. H10(H^ρ(C), {z}) is undecidable (Pasten, arXiv 2406.12791); its level is not determined here. The line mechanism needs a second variable.
4. Ring of finite order functions 𝒪_fin = ⋃_ρ H^ρ: Σ⁰₂-complete by [G] (it is ⋃ ℋ^{<k}); H^ρ itself is Σ¹₁-complete. So adding the union over ρ lowers the level, and the boundary is exactly the type freedom at a fixed order.

## 6. Weakest steps

1. The bookkeeping in Lemma 3.1(c) (the schedule m after a late increase of ζ) and in the weight W (the uniform estimate ε* → 0). Both are elementary estimates written once.
2. The reuse of [G, §2] (soundness in all of O(C²), the negative-line factor, and the division and point-ideal estimates) with the data now growing like exp(n^{ρ+o(1)}): the estimates in [G] are linear in the data bounds after the weight W is factored out, which is how they are used here.

## 7. References

- D. Harel, Effective transformations on infinite trees, with applications to high undecidability, dominoes, and fairness, J. ACM 33 (1986) (recurring problems are Σ¹₁-complete).
- S. C. Kleene (normal form for Σ¹₁); M. Minsky (counter machines); J. Hadamard (order from Taylor coefficients).
- H. Pasten, Hilbert's tenth problem for rings of holomorphic functions of bounded order, arXiv 2406.12791.
- Repository packages: `GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo` [G], `HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete` [A].
