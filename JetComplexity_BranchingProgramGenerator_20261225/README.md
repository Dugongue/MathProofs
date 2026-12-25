# JetComplexity_BranchingProgramGenerator_20261225

**A pseudorandom generator for multi-read branching programs from the `E^NP` branching-program correlation bound**

**Status:** informal written proof, not independently audited. Everything here is **conditional** on the branching-program correlation bound (Corollary "Fixed-exponent width–length tradeoff") of the AI-generated, not yet human-verified manuscript *Superpolynomial Lower Bounds in E^NP for Boolean Formulas and Near-Linear-Width Branching Programs* in [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) (paper 1, Hexagon 2612.07881).

Related packages in this repository: `JetComplexity_FormulaPRGFromENPCorrelation_20261225` (generator for formulas) and `JetComplexity_ENPFormulaBoundClosureCorollaries_20261225`. This package handles **branching programs that may read each input many times, in any order, with width far beyond constant**. The formula generator does not cover that case, and Barrington's theorem only covers width 5.

## Results

| # | Statement | Status |
|---|-----------|--------|
| Lemma 1 | Reed–Solomon design: `q^t` subsets of a universe of size `≤ 2N²`, each of size `N`, pairwise intersections `≤ t−1` | proved |
| Lemma 2 | Splicing: substituting functions of `≤ a` bits for the inputs of a width-`W`, length-`ℓ` layered BP gives a BP of the **same type** (deterministic / nondeterministic / parity) with width `≤ W·2^a` and length `≤ ℓ(a+1)` | proved |
| Lemma 3 | Next-bit identity in correlation form, with no negation and no random predictor | proved |
| **Theorem 1** | Generator `G : {0,1}^d → {0,1}^m`, `d ≤ 2N²`, `m ≤ N^t`, fooling deterministic BPs of width `N^{1−ε}/2^{t−1}` and length `N^{cεF(N)}/t`, and nondeterministic/parity BPs of width `N^{1/2−ε}/2^{t−1}` and length `N^{2cεF(N)}/t`, with error `(m/2)·2^{−N^{1−ε'}}` | conditional on paper 1 |
| Corollary 2 | Superpolynomial stretch `m = d^{Θ(εF(d)/k)}` against BPs of length `m^k` and width `(d/2)^{1/2−ε}` (deterministic) | conditional |
| Corollary 3 | Deterministic NP-oracle CAPP in time `2^{m^{o(1)}}` for multi-read BPs on `m` variables of length `m^k` and width up to `2^{Θ(log m · logloglog m / loglog m)}` | conditional |
| Remark 4 | Width-5 splicing via Barrington's theorem raises the stretch to `2^{Θ(εF(N) log² N)}` | sketch |

Here `F(N) = log log N / log log log N`, and `c > 0` and `L = L_wid ∈ E^NP` are the constant and language of paper 1's corollary.

## Setting

A **layered branching program** on variables `y_1,…,y_n` has node layers `V_0,…,V_ℓ` with `|V_k| ≤ W` (the width), a start node in `V_0`, and accepting nodes in `V_ℓ`. Every node `u ∈ V_k` with `k < ℓ` reads one variable `y_{j(u)}` or none. Its edges go to `V_{k+1}` and are labelled `0`, `1`, or unlabelled (always usable). On input `y`, a path is *consistent* if every labelled edge's label equals the value read.
- *Deterministic*: every node has exactly one usable edge for each value. The program accepts if the unique consistent path ends at an accepting node.
- *Nondeterministic*: the program accepts if some consistent path ends at an accepting node.
- *Parity*: the program accepts if the number of such paths is odd.

Paper 1's model is the same: edge labels there are "a constant or a literal". A program that may read the same variable many times in any order is exactly a non-oblivious layered BP. Paper 1 also notes that any acyclic deterministic BP with `S` nodes is layered of width and length `S`.

`corr(f, g) = |E_x (−1)^{f(x)+g(x)}|` over uniform `x ∈ {0,1}^N`.

**Imported (paper 1, Cor. "Fixed-exponent width–length tradeoff").** There are `L ∈ E^NP` and `c > 0` such that for all fixed `ε, ε' > 0` and all large `N`:
- (D) every deterministic layered BP on `N` variables of width `≤ N^{1−ε}` and length `≤ N^{cεF(N)}` has correlation `≤ 2^{−N^{1−ε'}}` with `L_N`;
- (ND) the same holds for nondeterministic and parity layered BPs of width `≤ N^{1/2−ε}` and length `≤ N^{2cεF(N)}`.

## Lemma 1 (Reed–Solomon design)

Let `q` be a prime with `N ≤ q ≤ 2N`, fix `A ⊆ F_q` with `|A| = N` and an ordering `α_1,…,α_N` of it, and put `U = A × F_q`, so `|U| = Nq ≤ 2N²`. For a polynomial `p ∈ F_q[X]` of degree `< t`, let `S_p = {(α, p(α)) : α ∈ A}`. Then `|S_p| = N`. For `p ≠ p'` we have `|S_p ∩ S_{p'}| = #{α ∈ A : p(α) = p'(α)} ≤ t − 1`, because `p − p'` is a nonzero polynomial of degree `≤ t−1`. There are `q^t ≥ N^t` such polynomials.


Identify `S_p` with `[N]` via `α_i ↦ (α_i, p(α_i))`. For `z ∈ {0,1}^U`, write `z|_{S_p} ∈ {0,1}^N` for the restriction read in this order.

## Lemma 2 (splicing)

Let `D` be a layered BP of one of the three types on `y_1,…,y_m`, with width `W` and length `ℓ`. Suppose that for `x ∈ {0,1}^N` each `y_j` is either a constant or `y_j = h_j(x|_{T_j})` for some `T_j ⊆ [N]` with `|T_j| ≤ a` and some function `h_j`. Then `φ(x) = D(y(x))` is computed by a layered BP of the same type on `x_1,…,x_N` with width `≤ W·2^a` and length `≤ ℓ(a+1)`.

*Proof.* Replace each step `V_k → V_{k+1}` of `D` by a block of `a+1` steps. Sublayer `r` (`0 ≤ r ≤ a`) of block `k` has nodes `(u, z)` with `u ∈ V_k` and `z ∈ {0,1}^r`, so there are at most `W·2^a` of them.
- For `r < a`: if `u` reads a non-constant `y_{j(u)}` and `r < |T_{j(u)}|`, node `(u, z)` reads the `(r+1)`-st element of `T_{j(u)}` (in increasing order) and has a `0`-edge to `(u, z0)` and a `1`-edge to `(u, z1)`. Otherwise it reads nothing and has one unlabelled edge to `(u, z0)`.
- For `r = a`: the value `β(u, z)` that `u` would read is determined by `z`. It is `h_{j(u)}` of the first `|T_{j(u)}|` bits of `z`, or the constant, or irrelevant if `u` reads nothing. For every edge `u → v` of `D` that is unlabelled or labelled `β(u, z)`, node `(u, z)` gets an unlabelled edge to `(v, empty)` in sublayer `0` of block `k+1`.

The start node is `(s, empty)`, and the accepting nodes are `(v, empty)` for `v` accepting in `V_ℓ`. Fix `x`. Inside a block, the reading part is deterministic and leads from `(u, empty)` to exactly one node `(u, z*)`, where `z*` is the true value of `x` on `T_{j(u)}` padded with zeros. That node has exactly one outgoing edge for each edge of `D` at `u` that is consistent with `y(x)`. So consistent paths of the new program correspond bijectively to consistent paths of `D` on `y(x)`, with the same endpoint. This preserves determinism, acceptance under nondeterminism, and the parity of the number of accepting paths. The width is `≤ W·2^a` and the length is `ℓ(a+1)`. ∎

(If every node must read a variable, let the padding nodes read `x_1` and give them a `0`-edge and a `1`-edge to the same target. Exactly one of the two is consistent, so path counts are unchanged.)

## Lemma 3 (next bit, correlation form)

For `f : {0,1}^N → {0,1}` and `D : {0,1}^N × {0,1} → {0,1}`, let `g_b = D(·, b)`. Then

`E_x D(x, f(x)) − E_{x,b} D(x, b) = ¼ ( E_x(−1)^{f+g_1} − E_x(−1)^{f+g_0} )`,

so the left side has absolute value `≤ (corr(f, g_0) + corr(f, g_1))/4 ≤ ½ max_b corr(f, g_b)`.

*Proof.* Pointwise, `4D(x, f(x)) − 2(g_0(x) + g_1(x)) = (−1)^{f+g_1} − (−1)^{f+g_0}`. Check the 8 cases, then average. ∎

The predictor is just `g_0` or `g_1`, a restriction of `D`. No negation is needed, so the argument also works for nondeterministic programs, which are not closed under complement.

## Theorem 1

Fix `0 < ε < 1` and `ε' > 0`. Let `N` be large, `t ≥ 1`, `m ≤ N^t`, and let `p_1,…,p_m` be distinct polynomials of degree `< t` over `F_q`, listed in a fixed order. Define

`G(z) = ( L_N(z|_{S_{p_1}}), …, L_N(z|_{S_{p_m}}) )`, for `z ∈ {0,1}^U`, `d = |U| ≤ 2N²`.

Then `|Pr[D(G(U_d)) = 1] − Pr[D(U_m) = 1]| ≤ (m/2)·2^{−N^{1−ε'}}` for
1. every deterministic layered BP `D` on `m` variables of width `≤ N^{1−ε}/2^{t−1}` and length `≤ N^{cεF(N)}/t`;
2. every nondeterministic or parity layered BP `D` on `m` variables of width `≤ N^{1/2−ε}/2^{t−1}` and length `≤ N^{2cεF(N)}/t`.

`G` is computable with an NP oracle in time `m·2^{O(N)} = m·2^{O(√d)}`.

*Proof.* Let `H_k = (G(z)_1,…,G(z)_k, u_{k+1},…,u_m)` with `z ∼ U_d` and `u ∼ U_m` independent. Then `H_0 = U_m` and `H_m = G(U_d)`, and the difference is `Σ_{k=1}^m (Pr[D(H_k)=1] − Pr[D(H_{k−1})=1])`.

Fix `k`. Split `z = (x, w)` with `x = z|_{S_{p_k}} ∈ {0,1}^N` and `w = z|_{U∖S_{p_k}}`, and let `r = (u_{k+1},…,u_m)`. Since `u_k` is uniform and independent,

`Pr[D(H_k)] − Pr[D(H_{k−1})] = E_{w,r} [ E_x D_{w,r}(x, L_N(x)) − E_{x,b} D_{w,r}(x, b) ]`,

where `D_{w,r}(x, b) = D(Y_1,…,Y_{k−1}, b, r)` and `Y_j = L_N((x, w)|_{S_{p_j}})`. With `w` fixed, `Y_j` depends on `x` only through `x` on `S_{p_j} ∩ S_{p_k}`, which has at most `t−1` positions by Lemma 1. Choose `(w, r)` maximizing the absolute value of the bracket.

For each `b`, `g_b = D_{w,r}(·, b)` is `D` with substitutions as in Lemma 2 for `a = t−1`. The variables `y_j` with `j > k` and `y_k = b` are constants. So `g_b` is a layered BP of `D`'s type with width `≤ W·2^{t−1}` and length `≤ ℓt`. In case 1 that is width `≤ N^{1−ε}` and length `≤ N^{cεF(N)}`. In case 2 it is width `≤ N^{1/2−ε}` and length `≤ N^{2cεF(N)}`. Paper 1's bound (D) or (ND) gives `corr(L_N, g_b) ≤ 2^{−N^{1−ε'}}`. Lemma 3 then bounds the bracket by `½·2^{−N^{1−ε'}}`. Summing over `k` proves the claim.

For the running time, each output bit is one evaluation of `L ∈ E^NP` on `N` bits. ∎

## Corollary 2 (superpolynomial stretch)

Fix `ε, ε' > 0` and an integer `k ≥ 1`. Let `t = ⌊cεF(N)/(k+1)⌋` and `m = N^t`. For large `N`:
- `N^{cεF(N)}/t ≥ N^{(k+1)t}/t ≥ m^k`;
- `2^{t−1} ≤ 2^{F(N)} = N^{o(1)}`, so `N^{1−ε}/2^{t−1} ≥ N^{1−2ε}`;
- `(m/2)·2^{−N^{1−ε'}} ≤ 2^{−N^{1−2ε'}}`.

So `G : {0,1}^d → {0,1}^m` with `d ≤ 2N²` and `m = N^{Θ(εF(N)/k)} = d^{ω(1)}` fools every deterministic layered BP on `m` variables of length `m^k` and width `N^{1−2ε} ≥ (d/2)^{1/2−ε}`, with error `2^{−(d/2)^{1/2−ε'}}`. The analogous statement holds for nondeterministic and parity BPs of width `N^{1/2−2ε}`.

The distinguishers may read every output bit polynomially many times, in an adaptive, input-dependent order. Nisan-type generators handle only read-once access.

## Corollary 3 (CAPP for multi-read BPs)

Fix `ε, k`. Given a deterministic (or nondeterministic, or parity) layered BP on `m` variables of length `ℓ ≤ m^k` and width `w`, take the least `N` with `N^{1−2ε} ≥ w` (for nondeterministic or parity, `N^{1/2−2ε} ≥ w`) and `N^{⌊cεF(N)/(k+1)⌋} ≥ m`. Enumerate all `2^d` seeds of `G` and evaluate the program on each output. This estimates the acceptance probability to within `2^{−N^{1−2ε'}}`, deterministically with an NP oracle, in time `2^{O(N²)}·poly(ℓ)`.

The second condition holds once `log N ≥ (k+1)·log m/(cεF(N)) + O(1)`. So for width `w ≤ 2^{γ log m/F(m)}` with a small constant `γ = γ(ε, k)`, we get `N = 2^{O((k/ε)·log m·logloglog m/loglog m)} = m^{o(1)}`, and the running time is `2^{m^{o(1)}}`. Brute force needs `2^m`.

## Remark 4 (width-5 splicing, sketch)

Lemma 2 pays a factor `2^a` in width. Alternatively, compute each substituted `h_j` by Barrington's width-5 permutation program of length `≤ 16^a`: write `h_j` as a Shannon-expansion formula of depth `2a`. Run it inside the block on state space `V_k × [5]`, and branch at the block's end on whether the state left `1`. This gives width `5W` and length `ℓ·(16^a + 1)`.

Choosing `t` up to `cεF(N)·log N/8` then keeps the length within budget and raises the stretch to `m = 2^{Θ(εF(N) log² N)}`. The construction is standard, but this remark has not been written out in full.

## Open questions

- **Oracle-free generator.** The `NP` oracle enters only through `L ∈ E^NP`. A bound of the same strength for a language in `E` would make `G` computable in time `2^{O(√d)}` with no oracle, which would be a genuine derandomization of multi-read BPs. The companion manuscripts cited by paper 1 remove the oracle only at smaller sizes and on infinitely many lengths.
- **Oblivious programs.** The decision-tree splicing preserves obliviousness, because the gadget of a layer depends only on the variable that layer reads. Combining it with paper 1's oblivious-program bounds (deterministic width `2^{N^{1−o(1)}}` at length `N^{1+o(1)}`) should give generators against wide oblivious programs of near-seed length. That combination has not been checked here.
- **Width `√N` for nondeterministic and parity programs** is inherited from paper 1 and remains open there.

## Credits

The underlying lower bound is from the AI-generated manuscripts in [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes). The generator follows the Nisan–Wigderson construction with Reed–Solomon designs, and Remark 4 uses Barrington's theorem.

Authored by AI; not verified by humans.
