# Pierce stalks and Manin's bilinear problem: where stalkwise transfer holds and where it fails

**Status: informal, not independently audited.** All results are unconditional (they use
Chebotarev's density theorem, Rumely's decidability theorem for `ℤ̄`, and the finite-image
dichotomy of `PortfolioTop30/ManinExtensions.md` §1).

Companion to `DiophantineLatticeOfFinitelyPresentedRings` (`a15279c`), whose notation we use:
`H10(R)` is Hilbert's tenth problem with integer coefficients over a commutative ring `R`;
`I_R` is the corresponding ideal of the Diophantine lattice `𝔇`; `X(R)` is the Pierce
spectrum (Stone space of the Boolean algebra of idempotents) and `R_x` the stalk at `x`. That
package proves `H10(R) = ⋂_x H10(R_x)` and that stalks give prime ideals. For Manin's problem,
`Raw_B(R)` denotes raw bilinear systems `Σ a_{ik} B(u_i, v_k) = c`; with **integer data** for
`B = ·` it is `m`-equivalent to `H10(R)` (Theorem 5.1 there).

The question: is undecidability of `H10` (or of Manin's problem) over `R` equivalent to
undecidability over some Pierce stalk?

## Results

| # | Statement | Status |
|---|---|---|
| A | **Transfer fails upwards, at every degree.** For every `Y ⊆ ℕ` there is a countable ring `R_Y`, computable from `Y`, whose Pierce stalks are the prime fields `𝔽_p` (`p ∈ P_Y`) and the ring `ℤ̄`, all with uniformly decidable `H10`, such that `H10(R_Y) ≡_T Y` and Manin's problem for `B = ·` over `R_Y` has degree `Y`. A von Neumann regular version `∏_{p ∈ P_Y} 𝔽_p` has all stalks fields (`𝔽_p` and pseudo-finite fields containing `ℚ̄`) and the same degree. | proved |
| B | **What does transfer.** (i) If the stalks have finitely many `H10`-theories, `H10(R)` is the Turing join of the minimal ones; decidable iff every minimal stalk theory is. (ii) If `R` is computable and `H10(R)` is the intersection of a computable sequence of uniformly decidable stalk theories, `H10(R)` is decidable (`Σ₁ ∩ Π₁`). In Theorem A, `H10(R_Y)` is decidable iff `Y` is computable. | proved |
| C | **Transfer fails downwards.** A stalk of arbitrary Turing degree is compatible with decidable `H10(R)`: `R = 𝔽_p × 𝔽_{p^N}`. | proved (elementary) |
| D | **Pierce-local finite-image dichotomy for Manin's problem.** Let `A` be a finitely generated ring, `𝔅` a computable Boolean algebra, `R = A[𝔅]` the Boolean power (locally constant `A`-valued functions on the Stone space). For every fixed finitely presented `R`-bilinear `B`, there are a finite partition `1 = e_1 + ⋯ + e_m` and `A`-bilinear `B_j` with `B ≅ ⊕ B_j ⊗ Re_j`, and Manin's problem with coefficients in `R` satisfies `Raw_B(R) ≡_T ⊕_j Raw_{B_j}(A)`. It is decidable iff **every stalk image** `I(B_j)` is finite. The global finite-image criterion fails off the Noetherian case: over an infinite Boolean ring, `B = ·` has infinite image and decidable raw problem. | proved |

**Verdict.** Stalkwise transfer is exact when there are finitely many stalk types (Theorems
B(i) and D), and fails in both directions otherwise. Upwards it fails as badly as possible:
the degree of `H10(R)` is carried by **which** stalks occur, a property of the stalk-theory map
`X(R) → Spec 𝔇`, not of any single stalk.

## 1. A sparse set of totally split primes

Enumerate the nonconstant polynomials of `ℤ[x]` as `f_1, f_2, …`. Let `g_n` be the squarefree
part of `f_1 ⋯ f_n` and `M_n` its splitting field. Choose primes `p_1 < p_2 < ⋯` with
`p_n ∤ disc(g_n)` and `g_n` splitting into distinct linear factors modulo `p_n`. For such `p`,
Dedekind–Kummer shows `p` splits completely in `M_n`. Such `p_n` exist by Chebotarev (density
`1/[M_n : ℚ] > 0`), and the test is decidable, so `P_0 = {p_n}` and `n ↦ p_n` are computable.

**Property (∗).** For every `k` and every `n ≥ k`, `f_k` splits into linear factors modulo
`p_n`; every number field `L` lies in some `M_k`, and every `p_n` with `n ≥ k` splits
completely in `L`.

For `Y ⊆ ℕ` put `P_Y = {p_{2n} : n ∈ Y} ∪ {p_{2n+1} : n ∈ ℕ}`. It is infinite and
`P_Y ≡_T Y`.

## 2. Theorem A

Fix, computably, for each `p_n` a prime `𝔓_n` of `𝒪_{M_n}` above `p_n` (residue field `𝔽_{p_n}`)
and, for `α ∈ 𝒪_{M_k}` with `k ≤ n`, its residue `α mod 𝔓_n ∈ 𝔽_{p_n}` (restrict `𝔓_n` to
`𝒪_{M_k}`). Define

`R_Y = {(a_p)_{p ∈ P_Y} : ∃ α ∈ ℤ̄ with a_{p_n} = α mod 𝔓_n for all but finitely many n}.`

Coordinatewise operations make `R_Y` a ring (sums and products of eventual residues are
eventual residues). The integer `α` is determined by `(a_p)`: two algebraic integers congruent
modulo infinitely many of the `𝔓_n` are equal.

**Pierce structure.** The idempotents are the sequences eventually equal to `0` or `1`, i.e.
indicator functions of finite and cofinite subsets of `P_Y`. So `X(R_Y)` is the one-point
compactification `P_Y ∪ {∞}`. The stalk at `p` is `𝔽_p` (projection). The stalk at `∞` is
`R_Y` modulo finitely supported sequences, which is `ℤ̄` through `(a_p) ↦ α`.

All stalk theories are uniformly decidable: `H10(𝔽_p)` by search, uniformly in `p`;
`H10(ℤ̄)` by Rumely (J. reine angew. Math. 368, 1986).

**Theorem A.** `H10(R_Y) ≡_T Y`. Consequently Manin's problem for `B = ·` with integer data
over `R_Y` has degree `Y`.

*Proof.* By the Pierce law, a system `S` is solvable in `R_Y` iff it is solvable in `ℤ̄` and
modulo every `p ∈ P_Y`.

`≤_T Y`. Decide `S` over `ℤ̄`. If it is unsolvable there, reject (the stalk at `∞` fails). If
it is solvable, search for a solution with coordinates in some `𝒪_L`; compute `k` with
`L ⊆ M_k`. For `n ≥ k`, reduce the solution modulo `𝔓_n ∩ 𝒪_L`, which has residue field
`𝔽_{p_n}` by (∗): `S` is solvable modulo `p_n`. For the finitely many `n < k`, ask the oracle
whether `p_n ∈ P_Y` and, if so, test `S` over `𝔽_{p_n}` by search. Accept iff all pass.

`≥_T Y`. Fix `n` and put `q = p_{2n}`. Choose a monic quadratic `h = x² − a ∈ ℤ[x]` with no root modulo `q`;
`h = f_k` for some computable `k`. Let `c = ∏ {p_m : m < k, m ≠ 2n}`. Consider

`σ_n : ∃ e, x  [ e² = e,  e · h(x) = 0,  (1 − e) · c = 0 ].`

In each connected stalk `e ∈ {0, 1}`, so `σ_n` holds in a stalk iff `h` has a root there or
`c = 0` there. In `ℤ̄`, `h` has a root. In `𝔽_{p_m}` with `m ≥ k`, `h` has a root by (∗). In
`𝔽_{p_m}` with `m < k`, `m ≠ 2n`, `c = 0`. In `𝔽_q`, `h` has no root and `c ≠ 0`. Hence
`R_Y ⊨ σ_n` iff `q ∉ P_Y` iff `n ∉ Y`. The Manin statement follows from the multiplication
lemma. ∎

**Von Neumann regular version.** `V_Y = ∏_{p ∈ P_Y} 𝔽_p` (uncountable). Its Pierce stalks are
`𝔽_p` and the ultraproducts `F_U = ∏ 𝔽_p / U` for nonprincipal `U`. By (∗), `F_U` contains a
root of every nonconstant integer polynomial, so its relative algebraic closure of `ℚ` is
algebraically closed; since an algebraically closed field is existentially closed in every
extension field, `H10(F_U) = H10(ℚ̄)`, decidable. The proof above, with `ℚ̄` in place of `ℤ̄` and
the Nullstellensatz for rejection (if `S` has no solution over `ℂ`, then `d = Σ G_i S_i` for some
integer `d ≠ 0`, so `S` fails modulo every `p ∤ d`, and `P_Y` is infinite), and the query
`∃x  p_{2n} x = 1`, gives `H10(V_Y) ≡_T Y`.

## 3. Theorem B: what does transfer

(i) is Theorem 3.2 of the companion package: with finitely many stalk theories, the minimal
ones `Q_1, …, Q_m` are pairwise incomparable primes with `H10(R) = ⋂ Q_i`, and the lattice
lemma gives `H10(R) ≡_T ⊕ Q_i`.

(ii) If `R` is computable, `H10(R)` is c.e. If `H10(R) = ⋂_k Q_k` for a computable sequence of
uniformly decidable sets, it is co-c.e. Hence it is decidable.

For `Y` computable, `R_Y` is a computable ring, and `H10(R_Y) = H10(ℤ̄) ∩ ⋂_{p ∈ P_Y} H10(𝔽_p)`
is of this form, so it is decidable, in agreement with Theorem A. The infinitely many
pairwise incomparable stalk theories `H10(𝔽_p)` are what lets `Y` in: each is decidable, but
their index set is `P_Y`.

## 4. Theorem C

Let `N` be a supernatural number with prime set `S` and `𝔽_{p^N}` the corresponding algebraic
extension of `𝔽_p`. For a prime `q`, let `h_q ∈ ℤ[x]` reduce to an irreducible polynomial of
degree `q` over `𝔽_p`; then `∃x (p = 0 ∧ h_q(x) = 0)` holds in `𝔽_{p^N}` iff `q ∈ S`. So
`H10(𝔽_{p^N}) ≥_m S`, arbitrary. Since `𝔽_p → 𝔽_{p^N}`, `H10(𝔽_p × 𝔽_{p^N}) = H10(𝔽_p)`,
decidable. The same holds for Manin's problem with `B = ·`. By Theorem B(i) this is the only way
it can happen with finitely many stalk theories: the undecidable stalk must be non-minimal.

## 5. Theorem D: Boolean powers and the finite-image dichotomy

Let `A` be a finitely generated commutative ring, `𝔅` a computable Boolean algebra with Stone
space `Ω`, and `R = A[𝔅]` the ring of locally constant functions `Ω → A`, presented by finite
partitions of `1` in `𝔅` labelled by elements of `A`. Fix finitely presented `R`-modules
`U, V, W` and an `R`-bilinear `B : U × V → W`. Manin's problem `Raw_B(R)` has coefficients in
`R` and targets in `W`.

**Lemma 5.1 (descent).** `R` is the directed colimit of the finite products `A^{n}` indexed by
the finite subalgebras of `𝔅`. Finitely presented modules, bilinear maps and finitely many
elements descend to some stage. Hence there are a finite partition `1 = e_1 + ⋯ + e_m`
(`e_j ≠ 0`) and finitely presented `A`-bilinear maps `B_j : U_j × V_j → W_j` with
`Be_j ≅ B_j ⊗_A Re_j`. Any instance refines this partition so that its coefficients and
targets are constant on each piece.

**Lemma 5.2 (constant instances).** If `f ≠ 0` in `𝔅` and an instance has constant `A`-data
on `Rf = A[𝔅f]`, it is solvable over `Rf` iff over `A`. Constants give `⇐`; evaluation at a
point of the Stone space of `𝔅f` is a ring map `A[𝔅f] → A` compatible with base change and
gives `⇒`.

**Theorem D.** `Raw_B(R) ≡_T ⊕_{j ≤ m} Raw_{B_j}(A)`. Hence `Raw_B(R)` is decidable iff
every ideal `I(B_j) = ⟨B_j(U_j, V_j)⟩_A` is finite, i.e. iff the image is finite at every
Pierce stalk.

*Proof.* `≤`: given an instance, refine the partition (Lemma 5.1). Over `R = ∏ R f` the
instance splits into its restrictions; each is a constant instance for some `B_j`, solvable
iff the `A`-instance is (Lemma 5.2). This is a conjunctive truth-table reduction. `≥`: an
`A`-instance for `B_j` maps to the `R`-instance with every coefficient and target multiplied
by `e_j`. On `Re_j` it is the constant instance; on the other pieces it reads `0 = 0`. The
last sentence is the finite-image dichotomy (`ManinExtensions.md` §1) applied to each `B_j`
over the finitely generated ring `A`; the Pierce stalks of `R` are the stalks of `A`
(finitely many connected factors) at the points of `Ω`, and the stalk of `B` over `Re_j` is
`B_j` on the corresponding factor. ∎

**Example.** `A = 𝔽_2`, `𝔅` infinite, `R = 𝔅` as a Boolean ring, `B = ·`. The image ideal is
`R`, infinite, but `Raw_B(R)` is decidable (`I(B_1) = 𝔽_2`). So "decidable iff `I(B)` finite"
is a Noetherian phenomenon; the invariant that survives is the stalkwise image. Over
`ℤ[𝔅]` (locally constant integer functions on a Cantor space), every `B` with some infinite
stalk image is undecidable.

**Why Theorem A escapes Theorem D.** `R_Y` has infinitely many stalk types; its stalk at `∞` is
not finitely generated, so the finite-image dichotomy does not apply there; and with integer
data the whole problem sees only the stalk-theory map, which encodes `Y`.

## Open questions

1. Can every stalk of `R` have undecidable `H10` while `H10(R)` is decidable? This needs
   infinitely many stalk theories (Theorem B(i)).
2. For von Neumann regular rings with a computable Pierce spectrum and uniformly decidable
   stalks, is there an exact criterion (in terms of the stalk-theory map
   `X(R) → Spec 𝔇`) for decidability of `H10(R)`?
3. Extend Theorem D from Boolean powers to Boolean products with finitely many stalk types
   glued along a nontrivial clopen partition of a computable Stone space, and to Manin's
   problem with integer data for general integral `B`.

## Credits

Pierce (Mem. AMS 70, 1967); Comer (1975) and Burris–Werner (Trans. AMS 248, 1979) for Boolean
products; Rumely (1986) for `ℤ̄`; Chebotarev density; Manin (arXiv 2007.10632, Conjecture 7.2).
Prior packages: `DiophantineLatticeOfFinitelyPresentedRings` (`a15279c`),
`BilinearDiophantineUndecidability` (`97cab48`), `PortfolioTop30/ManinExtensions.md`
(finite-image dichotomy).
