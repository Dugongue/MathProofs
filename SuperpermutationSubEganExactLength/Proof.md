# Proofs

Notation. `[n] = Fin n`. A *superpermutation* on n symbols is a word s over [n] such that every permutation, written as the word σ(0)…σ(n−1), is a contiguous factor of s. Let L(n) be the minimum length of a superpermutation on n symbols. Put `E(n) = n! + (n−1)! + (n−2)! + (n−3)! + n − 3` (Egan) and `H(n) = n! + (n−1)! + (n−2)! + n − 3` (the 2018 lower bound). Throughout, `m = n − 2` and `h = m − 1 = n − 3`.

## 0. Fidelity of the Lean statement

The statement file defines:

- `IsSuperpermutation s := ∀ σ : Equiv.Perm (Fin n), List.ofFn σ <:+: s`. Here `<:+:` is `List.IsInfix`, a contiguous factor. This is exactly the definition above. Each permutation occurs as a block, and repeated or extra letters are allowed. The alphabet is exactly [n].
- `eganBound n := n ! + (n-1)! + (n-2)! + (n-3)! + n - 3`. Natural-number subtraction parses as `((n! + … + (n−3)!) + n) − 3`. For n > 7 every subtraction is exact, so `eganBound n = E(n)`.
- `main : ∀ n, 7 < n → ∃ s, IsSuperpermutation s ∧ s.length < eganBound n`.

Verdict: **faithful**. Two remarks.

(i) The docstring says Egan's bound holds "for every n". Egan's construction is stated for n ≥ 7, but this does not affect `main`.

(ii) The docstring presents the question as open. That was true on Wikipedia, but by 2026-12-11 it was already settled on the superpermutators list. Egan − 1 constructions were posted in July 2026. A Lean proof of `L(n) ≤ n!+(n−1)!+(n−2)!+(43/80+o(1))(n−3)!` (Pantone) was posted on 2026-09-29. So `main` is a weak corollary of known results, and the site's label "known result, now formalized" is right.

## 1. The construction (reconstruction of PR #252005)

We work in the *endpoint graph* on words of length h over [n]. An edge is a triple (src, body, dst), with |src| = |dst| = h, where dst is a suffix of src·body. A walk from v spells v·body₁·body₂·…, and its length is h + Σ|bodyᵢ|. Every edge's `src ++ body` is a factor of the spelled word.

**Slices.** Let x be a word of n − 1 distinct letters, s the missing letter, and 1 ≤ L ≤ n − 1. The slice edge `S(x, s; L)` has src = the first n − 3 letters of x and body

`x_{≥n−3} · s · x  ·  (x₀ s x^{(1)})  ·  (x₁ s x^{(2)})  ⋯`  (L blocks in all),

where x^{(j)} is the j-th left rotation of x. Its body has length (n+1)L + 1, and dst = x^{(L−1)} with its first two letters dropped. The spelled word contains `x^{(j)} s x^{(j)}` for every j < L. That word has length 2n − 1, and its n windows of length n are exactly the n rotations of `x^{(j)} s`. So a full slice (L = n − 1) covers the n(n−1) permutations whose cyclic order is x^{(j)} with s inserted somewhere.

**Selection slices and completion.** Reserve letters 0 (= s) and 1 (= z) and embed [m] into [m+2] by a ↦ a + 2. A *selection slice* is a word e.x of m distinct letters of [m] with a Boolean `isShort`. For each insertion index p < m − 1, `completeSliceBlock(e, p)` gives a block of edges:

- *long* e: one full slice with x = e.x with z inserted at p, s = 0, L = m + 1. When p = 0, there is a second full slice with z inserted at index m − 1. So z goes into all m cyclic positions.
- *short* e: for p ≠ m − 2, one slice with L = m − 1. For p = m − 2, four edges: two slices with L = m − 2 and z at positions m−2 and m−1, and two full slices with the roles of the reserved letters swapped (x = rotation of e.x followed by 0, s = 1).

The Lean lemma `completeSliceBlock_bodyLen_sum` gives the body length over all p:

  `Σ_p |block(e,p)| = m((m+3)(m+1)+1) + 2·[e short]`.  (1)

Let a family of selection slices meet every cyclic order of [m] at least once (`hcov`). If all completed blocks occur as factors of a word, the word is a superpermutation on [m+2] (`complete_covers`). Count check: (m−1)! cyclic classes, times m positions for z, times (m+1) positions for s, times (m+2) rotations, equals (m+2)!.

**Shift bookkeeping.** Long slices shift the anchor position by −1 and short slices by +1. A closed trail T of selection slices completes, for each offset c ∈ [m−1], to a *closed* trail in the endpoint graph when `(m−1) | totalDelta(T) = 2·short(T) − |T|` (`completeTrailDiv`). Over all m − 1 offsets the total body length is `|T|·m((m+3)(m+1)+1) + 2·short(T)` (`completeTrailDiv_bodyLen_sum`, from (1)).

**Transport m → m+1.** Insert the new letter at each of the m−1 offsets (`transportTrailDiv`). Each trail T of the m-state gives m−1 trails on [m+1], with
  total slices `= m·|T|`, total short `= m·short(T)`, divisibility preserved (`transportTrailDiv_length_sum`, `..._shortCount_sum`, `totalDelta_transport_dvd`),
and coverage of all cyclic orders of [m+1] (`transport_covers_cyclic`).

**Connectors.** A connector cycle is a word of h distinct letters. Its connector walk has h − 1 one-letter edges, rotates through all its h rotations, and spells a word of length 2h − 1. If every completed closed trail passes through a rotation of some connector cycle (`hits_all`), each trail can be spliced into a connector walk at that vertex. Splicing a closed trail into a walk at a shared vertex adds exactly the trail's body length. Concatenating the spliced connector walks gives a word with (`assembleFromTrails`)

  `|word| = Σ_{completed trails} body + (2h − 1)·#cycles`.  (2)

Connector cycles transport by inserting the new top letter at each of the m − 1 positions (`transportCycle`), so `#cycles` is multiplied by m − 1.

**Good state.** A `GoodState m` (m ≥ 7) is a list of closed selection trails on [m], each with shift divisible by m − 1, plus a list of connector cycles of length m − 1, satisfying:

- (G1) `Σ|T| = (m−1)!`;
- (G2) `5·Σ short(T) = 2·(m−1)!`;
- (G3) every cyclic order of [m] is met;
- (G4) `40·#cycles = (m−2)!`;
- (G5) anchor hitting.

`GoodState.step` maps a good state at m to one at m+1. The base `baseState7` (n = 9) comes from two explicit 60-slice trails on [6], each with 24 short slices and shift −12. They cover all 120 cyclic orders of [6], which is Raudvere's k = 7 decomposition. They are transported through 5 laps, because −12 is not divisible by 5. Three explicit connector cycles complete the base. n = 8 is treated separately with one connector cycle `[1,5,3,2,6]`.

## 2. Theorem A (exact length)

**Theorem A.** For n ≥ 9 the word built by the PR from `stateOf (n − 9)` has length

  `L_PR(n) = n! + (n−1)! + (n−2)! + (4/5)(n−3)! + (2n−7)(n−4)!/40`,

and for n = 8 it has length 46185. Hence

  `E(n) − L_PR(n) = (6n−17)(n−4)!/40 + n − 3`  (n ≥ 9),  and  `E(8) − L_PR(8) = 20`.

*Proof.* Let n = m + 2 with m ≥ 7. By (2) and the completion sum,

  `|word| = Σ_T [ |T|·m((m+3)(m+1)+1) + 2 short(T) ] + (2(m−1) − 1)·#cycles`.

By (G1), (G2) and (G4) this equals `(m−1)!·m·(m²+4m+4) + (4/5)(m−1)! + (2m−3)(m−2)!/40`.

Now `(m−1)!·m·(m+2)² = m!·(m+2)²`, and

  `(m+2)! + (m+1)! + m! = m!·[(m+2)(m+1) + (m+1) + 1] = m!·(m+2)²`.

So the first term is n! + (n−1)! + (n−2)!. With m − 1 = n − 3, m − 2 = n − 4 and 2m − 3 = 2n − 7 this is the stated formula. Both fractions are integers for n ≥ 9: 5 | 4(n−3)!, and 40 | (n−4)! because (n−4)! ≥ 5! = 120 and 40 | 120.

The margin is

  `(n−3)! + n − 3 − (4/5)(n−3)! − (2n−7)(n−4)!/40 = (n−4)!·[8(n−3) − (2n−7)]/40 + n − 3 = (6n−17)(n−4)!/40 + n − 3`.

For n = 8 (m = 6), each base trail completed over 5 laps has body 60·384 + 2·24 = 23088 (`completeTrailCoprime5_bodyLen`). There is one connector cycle of length h = 5, so `|word| = 2·23088 + 9 = 46185 = E(8) − 20`. ∎

*Consistency check.* For n = 9: 362880 + 40320 + 5040 + 576 + 33 = 408849 = E(9) − 117. The formula gives 120·37/40 + 6 = 117. This also matches the Lean side condition: the proof shows `2·short + (2h−1)·#cycles < (m−1)!`, via `20·(…) ≤ 17·(m−1)!`.

**Corollary A′.** `L_PR(n) = n! + (n−1)! + (n−2)! + (17/20 − 1/(40(n−3)))·(n−3)!`, with coefficient → 17/20. This follows from `(2n−7)(n−4)!/40 = (n−3)!/20 − (n−4)!/40`. The best formalized upper bound, Pantone's 43/80 ≈ 0.5375, is strictly better. So the PR is a new formalization of a weaker construction, not a record.

## 3. Theorem B (transfer principle)

**Definition.** For rationals σ ≥ 0 and integer c ≥ 1, a *(σ, c)-good state at m* is as above, with (G2) replaced by `Σ short = σ·(m−1)!` and (G4) by `c·#cycles = (m−2)!`.

**Theorem B.** If a (σ, c)-good state exists at some m₀ ≥ 7, then for every n ≥ m₀ + 2,

  `L(n) ≤ n! + (n−1)! + (n−2)! + 2σ(n−3)! + (2n−7)(n−4)!/c`.

*Proof.* The transport step multiplies Σ|T| and Σ short by m, since every trail T yields m−1 trails with total length m|T| and total short count m·short(T). It multiplies #cycles by m − 1. Meanwhile (m−1)! becomes m! = m·(m−1)! and (m−2)! becomes (m−1)!. So both ratios are invariant. The other fields of `GoodState.step` (divisibility, coverage, anchor hitting) never refer to the constants 2/5 and 40. In the Lean proof, those constants enter only through `total_short` and `cycles_count`, whose step proofs are exactly these multiplicative identities. Induction gives a (σ, c)-good state at every m ≥ m₀. The length computation of Theorem A, with (G2) and (G4) generalized, gives the bound. ∎

**Corollary B′.** Such a family beats Egan for all large n if and only if `2σ + 2/c < 1`. It beats Pantone's 43/80 if and only if `2σ + 2/c < 43/80`. For the PR, (σ, c) = (2/5, 40) and the coefficient is 4/5 + 1/20 = 17/20.

So any further improvement of this method reduces to a *single finite search* at one alphabet size: a decomposition of the cyclic orders of [m₀] into closed selection trails with low short density, plus anchor-hitting connector cycles. That is a finite certificate, checkable by `decide`, exactly as the PR checks its k = 7 base.

*Scope remark.* Theorem B is read off the structure of the formal proof. The parametrized version has not been separately formalized.

## 4. Gap and complexity remarks (no new theorem claimed)

- **Gap.** Write `L(n) = n! + (n−1)! + (n−2)! + κ_n (n−3)!`. Then `limsup κ_n ≤ 43/80` (Lean, Pantone), or ≤ 4061/7560 (Pantone, not formalized). The best lower bound, H(n) + ⌈((n−3)!−1)/(2n−1)⌉ (Raudvere, July 2026, machine-checked by the author), only gives `κ_n ≥ (1+o(1))/(2n)`, which tends to 0. Whether `liminf κ_n > 0` is open.
- **TSP form.** L(n) = n + (minimum weight of a Hamiltonian path) in the complete directed graph on S_n. The weight of u→v is the least k ≥ 1 such that v is u shifted left by k with k new letters appended. The PR and Egan's construction are structured walks in the weight ≤ 2 subgraph, plus sparse connectors of weight ≥ 3. That subgraph is closely related to the Cayley digraph of S_n generated by (1 2 … n) and (1 2), which Williams used and Egan adapted.
- **Complexity of the exact value.** The tally language {(1ⁿ, k) : L(n) ≤ k} is in NEXP, by guessing a word of length ≤ E(n) ≤ 2^{O(n log n)} and checking it. No hardness is known. Computing L(n) is a single sequence of numbers, not a family of instances, so it carries no NP-hardness by itself. We claim no link to permanent/VNP-type objects. The count of superpermutations of length E(n) is a #EXP-style quantity on a fixed instance, and we found no reduction worth stating.
