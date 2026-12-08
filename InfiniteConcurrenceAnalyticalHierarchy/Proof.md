# Infinite concurrence and the analytical hierarchy — proofs

Informal mathematics, self-checked once, not independently audited. No Lean, no computation.
Inputs used as cited black boxes are listed in §7 with their exact role.

## 0. Definitions

**Incidence systems.** An *incidence system* `S = (P, L, I, N)` consists of a set `P` of
point symbols, a set `L` of line symbols, a set `I ⊆ P × L` of *required incidences*, and a
set `N` of *separations*, each of one of the forms `p ≠ q`, `ℓ ≠ m`, `p ∉ ℓ`. A
*realisation over a field* `k` is a pair of maps `P → P²(k)`, `L → P²(k)^∨` such that every
required incidence holds and every separation holds. (Matroid realisability and exact
realisation of a configuration are the special case in which `N` lists every non-incidence and
every distinctness; everything below works for the weak notion, which is the one that composes.)

**Point-degree.** `Δ(S) = sup_p #{ℓ : (p,ℓ) ∈ I}`. The base packages' concurrence degree of an
incidence presentation is the dichotomy `Δ ≤ 2` (degree `≤ 2`: every point is the intersection
of at most two prescribed lines, so all incidence equations are linearly removable) versus
`Δ ≥ 3` (degree 3: a `3 × 3` concurrence determinant appears). We keep `Δ` itself because for
infinite systems it can also be unbounded.

**Presentations of infinite systems.**
- *Computable* system: `P, L ⊆ ℕ` decidable and `I, N` decidable relations.
- *Periodic chain* (finite data): a finite *gadget* `G = (P_G, L_G, I_0, I_1, N_0, N_1)`. The
  system `G^ℕ` has symbols `(g, n)`, `g ∈ P_G ⊔ L_G`, `n ∈ ℕ`; `I_0, N_0` are copied inside
  each layer `n`, and `I_1, N_1` relate a symbol of layer `n` to a symbol of layer `n + 1`.
  Periodic chains are finite objects (like a tile set in Harel's recurring domino problem) and
  have bounded point-degree.

For a field `k`, `Real_k`, `Real_k^per` denote the sets of (indices of) computable systems,
respectively gadgets, that are realisable over `k`.

**Sequence rings.** `H10(k^ℕ, σ)`: finite systems of polynomial difference equations with
integer coefficients in unknown sequences, ring operations coordinatewise, `σ` the shift,
solvable in `k^ℕ` (positive-existential; the definition and levels are those of the
sequence-ring package ShiftCoupledSequenceRingsExactLevels `94e617f`).

## 1. The von Staudt gadgets are total in the weak sense

Fix a *frame*: a line `L`, three point symbols `O, E, U` on `L`, a line `M` through `U`, with
separations `O ≠ E, O ≠ U, E ≠ U, L ≠ M, O ∉ M, E ∉ M`. A point `A` on `L` with separation
`A ≠ U` has a coordinate `a ∈ k` (the projective coordinate with `O, E, U ↦ 0, 1, ∞`). Put
`M` at infinity: `L` becomes the `x`-axis, `O = (0,0)`, `E = (1,0)`.

**Lemma 1.1 (addition gadget).** Let `Add(A,B,C)` add one auxiliary point `P` with separations
`P ∉ L, P ∉ M`, and the symbols and incidences
`n1 ∋ O,P;  V ∈ n1, M;  n2 ∋ B,V;  n3 ∋ P,U;  Q ∈ n2, n3;  n4 ∋ P,A;  W ∈ n4, M;  n5 ∋ Q,W;
C ∈ n5, L`, plus `A, B, C ≠ U`. Then for every realisation of the frame and of `A, B` with
coordinates `a, b`, the gadget extends to a realisation, every auxiliary object other than `P`
is uniquely determined by `P`, and the coordinate of `C` is `a + b`. This holds for all
`a, b ∈ k`, including `a = 0`, `b = 0`, `a = b`.

*Proof.* Write `P = (p₁, p₂)`, `p₂ ≠ 0` (`P ∉ L`), `P` affine (`P ∉ M`). Each step is unique:
`n1 = OP` (`O ≠ P`); `V = n1 ∩ M` is the direction of `(p₁, p₂)` and `V ≠ U` because `P ∉ L`;
`n2 = BV` (`B` affine, `V` at infinity); `n3 = PU` is the line `y = p₂`; `n2 ≠ n3` because their
points at infinity `V ≠ U`, so `Q = (b + p₁, p₂)`; `n4 = PA`; `W = n4 ∩ M` is the direction
`(p₁ − a, p₂)`, `W ≠ U`; `Q` is affine so `Q ≠ W` and `n5 = QW`; `Q ∉ L` (`p₂ ≠ 0`) so
`n5 ≠ L`; `n5` meets `y = 0` at parameter `−1`: `C = (b + p₁ − (p₁ − a), 0) = (a + b, 0)`, and
`C ≠ U` since `n5 ≠ n3` (it contains `W ≠ U`). Conversely, any `P` off `L ∪ M` exists over every
field (`P²(F_q)` has `q² + q + 1 > 2q + 1` points). ∎

**Lemma 1.2 (multiplication gadget).** `Mul(A,B,C)`: auxiliary `P ∉ L, P ∉ M`;
`n1 ∋ O,P;  n2 ∋ E,P;  W1 ∈ n2, M;  n3 ∋ B,W1;  Q ∈ n1, n3;  n4 ∋ A,P;  W2 ∈ n4, M;
n5 ∋ Q,W2;  C ∈ n5, L`. Same conclusion with `c = ab`, for all `a, b`.

*Proof.* `n1, n2` are distinct (they meet `M` in the directions of `P` and of `P − E`, distinct as
`P ∉ L`). The homothety with centre `O` and ratio `b` maps `E ↦ B` and `n2` to the parallel
through `B`, which is `n3`; so `Q = n3 ∩ n1 = bP` (unique: `n3 ≠ n1` since `W1 ≠ n1 ∩ M`). The
same homothety maps `A ↦ (ab, 0)` and `n4` to the parallel `n5` through `bP`; so `C = (ab, 0)`.
Degenerate values: `b = 0` gives `Q = O`, `n5 = OW2 ≠ L` (`W2 ≠ U` as `P ∉ L`), `C = O`;
`a = 0` gives `n4 = n1`, `W2 = n1 ∩ M`, `n5 = n1`, `C = O`; `b = 1` gives `n3 = n2`, `Q = P`.
In all cases every object is unique and affine where required. ∎

**Lemma 1.3 (transport).** Two frames `(L, O, E, U, M)` and `(L', O', E', U', M')` with
`L ≠ L'`, joined by a point symbol `Z` with `Z ∉ L, Z ∉ L'` and lines `r_O ∋ Z, O, O'`,
`r_E ∋ Z, E, E'`, `r_U ∋ Z, U, U'`. Then the perspectivity `π_Z : L → L'` maps the first frame
to the second, so a further line `r ∋ Z, A, A'` (`A ∈ L, A' ∈ L'`) holds iff `A` and `A'` have
the same coordinate. Every such link is realisable over every field once `L'` and `Z` are
chosen. *Proof.* A perspectivity is a projective isomorphism of lines, and coordinates are
cross-ratios with the three frame points. ∎

## 2. Transfer theorem

**Theorem 2.1 (periodic chains ≡ difference equations).** For every field `k` there are
computable maps, independent of `k`,
`Φ : {difference systems} → {gadgets}` and `Ψ : {gadgets} → {difference systems}` with

```
D solvable in k^ℕ  ⟺  Φ(D)^ℕ realisable over k,
G^ℕ realisable over k  ⟺  Ψ(G) solvable in k^ℕ.
```

Hence `Real_k^per ≡_m H10(k^ℕ, σ)` uniformly in `k`. The same holds two-sidedly (`ℤ`-chains
versus `k^ℤ`).

*Proof.* (`Ψ`) Give every symbol `g` of `G` three unknown sequences (homogeneous coordinates
`x_g = (x_g⁰, x_g¹, x_g²)`; entry `n` is the coordinate of `(g, n)`). Non-vanishing of the
vector in every entry: `∃ u, v, w  u x_g⁰ + v x_g¹ + w x_g² = 1`, positive-existential in `k^ℕ`
because invertibility in a product of fields is coordinatewise. Incidence in a layer:
`x_p · x_ℓ = 0`; incidence between layers: `x_p · σ(x_ℓ) = 0` (or `σ(x_p) · x_ℓ = 0`).
Separations: `p ≠ q` iff the cross product `x_p × x_q` is a non-zero vector in every entry,
expressed as above; `ℓ ≠ m` likewise; `p ∉ ℓ` iff `x_p · x_ℓ` is invertible. A solution of
`Ψ(G)` is exactly a realisation of `G^ℕ`.

(`Φ`) Flatten `D` (new sequence unknowns) to equations of the forms `X_a = X_b + X_c`,
`X_a = X_b X_c`, `X_a = 1`, `X_a = 0`, `X_a = σ X_b` (integers and subtraction via `+`). The
gadget `Φ(D)` has one frame per layer, one point `A_a ∈ L` with `A_a ≠ U` per unknown, an
`Add`/`Mul` sub-gadget per arithmetic equation, `A_a = E` / `A_a = O` imposed by identifying
symbols, and for the shift equations and the frame the transport of Lemma 1.3 from layer `n`
to layer `n + 1`, with `X_a = σ X_b` realised by the line `r ∋ Z_n, A_{a,n}, A_{b,n+1}`. By
Lemmas 1.1–1.3 a realisation yields coordinates `x_{a,n} ∈ k` solving `D` in every entry;
conversely from a solution build layer by layer: choose `L_{n+1} ≠ L_n` and `Z_n ∉ L_n ∪ L_{n+1}`,
project the frame, choose `M_{n+1} ∋ U_{n+1}`, place the `A_{a,n+1}` at their coordinates and
choose each auxiliary `P` off `L ∪ M`; the links hold by Lemma 1.3 and the sub-gadgets by
Lemmas 1.1–1.2. All choices exist over every field, finite fields included. ∎

**Remark.** `Φ(D)` has bounded point-degree (bounded by a constant depending on `D`; the frame
point `U_n` carries `L_n, M_n`, the transport lines and the lines `n3` of the addition
gadgets). Whether one absolute bound (e.g. `Δ = 3`) suffices for every level in Theorem 4.1 is
left open (Q2).

## 3. Below the wall: `Δ ≤ 2` is field-independent and has finite character

**Lemma 3.1 (resolution of double pairs).** Let `Δ(S) ≤ 2`. Call `(p, q; ℓ, m)` a *double pair*
if `p ≠ q`, `ℓ ≠ m` as symbols and `p, q ∈ ℓ, m`. Because `Δ ≤ 2`, then `ℓ, m` are exactly the
lines of `p` and of `q`. Merging `p` with `q` therefore keeps `Δ ≤ 2`, and merging `ℓ` with
`m` never increases any point-degree.

**Theorem 3.2.** Let `Δ(S) ≤ 2`, `S` countable, `k` an infinite field. Then `S` is realisable
over `k` iff there is an equivalence relation `E` on the symbols (sort-preserving) such that
(i) `S/E` has no double pair; (ii) `Δ(S/E) ≤ 2`; (iii) no separation of `S` is violated in
`S/E` (no `x ≠ y` with `x E y`, no `p ∉ ℓ` with `([p],[ℓ])` required). In particular
realisability over infinite fields does not depend on `k`, and

- for finite systems it is decidable (finitely many `E`);
- for computable systems it is `Π⁰₁` (the set of admissible `E` is a closed subset of a
  compact space defined by conditions each involving finitely many symbols; König's lemma gives
  finite character: `S` realisable iff every finite subsystem is);
- for periodic chains it is decidable: by field independence `G^ℕ` is realisable over `k` iff
  over `ℂ`, iff `Ψ(G)` is solvable in `ℂ^ℕ` (Theorem 2.1), which is decidable by
  Ovchinnikov–Pogudin–Scanlon.

*Proof.* (⇐) Enumerate the symbols of `S/E` in an order of type `ω` in which every point comes
after its at most two lines (possible: before the `n`-th point insert its lines). Choose
greedily over `k`: each line in general position with respect to all previously chosen lines
and points (no three chosen lines concurrent, avoiding all chosen points); each point on two
lines is their intersection; each point on one line is a point of that line off all
previously chosen lines and points; each free point off everything. Each step avoids finitely
many proper Zariski-closed subsets of an irreducible variety (`P²^∨`, `P¹`, `P²`), possible over
an infinite field. The result is an *exact* realisation of `S/E`: distinct classes go to
distinct objects and the only incidences are the required ones (a point on two lines is never
on a third chosen line by the general-position choice; later lines avoid earlier points). As
`S/E` has no double pair, the required incidences are consistent with this. Composing with
`S → S/E` gives a realisation of `S`, and (iii) guarantees the separations.

(⇒) Given a realisation `ρ`, build `E ⊆ ker ρ` by a fair `ω`-iteration: while a double pair
`(p, q; ℓ, m)` exists in the current quotient, `ρ` must identify `p` with `q` or `ℓ` with `m`
(two distinct lines of `P²` meet once); merge the pair that `ρ` identifies. By Lemma 3.1 and
induction `Δ ≤ 2` is kept; a double pair of the limit quotient involves finitely many symbols
and is resolved at a finite stage by fairness; separations hold because `E ⊆ ker ρ`. ∎

So below the wall the realisability of infinite systems is a *combinatorial* `Π⁰₁` property
with no dependence on the field among infinite fields, and periodic presentations are
decidable.

## 4. At the wall: the analytical table

**Theorem 4.1.** For periodic chains (column *per*) and computable systems (column *comp*):

| field `k` | `Δ ≤ 2`, per | `Δ ≤ 2`, comp | `Δ ≥ 3`, per | `Δ ≥ 3`, comp |
|---|---|---|---|---|
| finite `F_q` | decidable | `Π⁰₁` | decidable | `Π⁰₁` |
| algebraically closed, uncountable (e.g. `ℂ`) | decidable | `Π⁰₁` (finite character) | **decidable** | `Π⁰₁` (finite character) |
| `ℚ_p` | decidable | `Π⁰₁` | between `Π⁰₁` and `Σ¹₁` (open) | between `Π⁰₁` and `Σ¹₁` |
| `ℝ`, `ℚ`, `ℝ_alg`, computable subfields of `ℝ` | decidable | `Π⁰₁` | **`Σ¹₁`-complete** | **`Σ¹₁`-complete** |
| every subfield of `ℝ` | decidable | `Π⁰₁` | `Σ¹₁`-hard | `Σ¹₁`-hard |

The unrealisable `Δ ≥ 3` periodic chains over `ℝ, ℚ` form a `Π¹₁`-complete set; in particular
they are not hyperarithmetical.

*Proof.* `Δ ≤ 2` columns: Theorem 3.2 for infinite fields. Over `F_q`, a periodic chain is
realisable iff `Ψ(G)` is solvable in `F_q^ℕ`, decidable (finite-alphabet shift of finite type,
sequence-ring package `94e617f`); a computable system over `F_q` has a compact realisation space
(`P²(F_q)` finite), so König's lemma gives finite character and `Π⁰₁`; this argument does not
use `Δ` (the wall is invisible over finite fields).

`Δ ≥ 3`, per: by Theorem 2.1 each entry is the level of `H10(k^ℕ, σ)`: decidable for finite
fields and algebraically closed fields (OPS), `Σ¹₁`-complete for `ℝ, ℚ, ℝ_alg` and computable
subfields of `ℝ`, `Σ¹₁`-hard for every subfield of `ℝ`, open between `Π⁰₁` and `Σ¹₁` for
`ℚ_p` (all from `94e617f` / paper-5 Table "sequence rings with the shift"). The `Σ¹₁`-hard
instances are the images `Φ(D)` and have `Δ ≥ 3` necessarily, since `Δ ≤ 2` periodic chains
are decidable.

`Δ ≥ 3`, comp: periodic chains are computable systems, so lower bounds transfer. Upper bounds:
over a computable field or `ℝ` a realisation is a point of Baire space (codes of reals) and the
conditions are arithmetical, giving `Σ¹₁`. Over an uncountable algebraically closed field `K`:
if every finite subsystem is realisable in `K`, the set `ACF_{char K} ∪ {required incidences,
separations}` in countably many new constants is finitely satisfiable, hence has a countable
model, an algebraically closed field of transcendence degree `≤ ℵ₀`, which embeds into `K`;
equations and inequations are preserved by field embeddings. So finite character holds and the
problem is `Π⁰₁` (finite subsystems are decidable by the Nullstellensatz with Rabinowitsch
variables for separations). Non-hyperarithmeticity and `Π¹₁`-completeness of the complement:
a `Σ¹₁`-complete set is not `Δ¹₁` (Kleene). ∎

**Corollary 4.2 (the jump at the wall is an analytical jump over ℝ).** Over `ℝ`, every *finite*
configuration problem is decidable (Tarski; `∃ℝ`-complete by Mnëv–Shor, matroid form
Kim–de Mesmay–Miltzow), and periodic chains with `Δ ≤ 2` are decidable, but periodic chains
with `Δ ≥ 3` are `Σ¹₁`-complete. Passing from finite to periodic and from `Δ ≤ 2` to `Δ ≥ 3`
moves the problem from decidable to the top of the analytical hierarchy, and both moves are
needed.

**Corollary 4.3 (ℚ: finite and periodic).** Over `ℚ`, the *finite* degree-3 realisability
problem is `≡ H10(ℚ)` (Sturmfels 1987), hence undecidable and `Σ⁰₁`-complete, since `ℤ` is
Diophantine in `ℚ` (Bhargava–Burungale, arXiv:2611.16130, "BB" below). The *periodic* degree-3
problem over `ℚ` is `Σ¹₁`-complete, and this does **not** need BB: the integrality that BB
supplies for finite systems is supplied for infinite chains by the real-order countdown of
`94e617f`, which works in every subfield of `ℝ`.

**Corollary 4.4 (compactness trichotomy on the configuration side).** For `Δ ≥ 3` and
computable systems, the level is `Π⁰₁` when the realisation problem has finite character
(finite field: compactness of `P²(F_q)^ℕ`; uncountable algebraically closed: saturation), and
`Σ¹₁`-complete for subfields of `ℝ`, where finite character fails (a periodic chain all of whose
finite truncations are realisable over `ℝ` but which is not realisable: transfer the system of
`94e617f`'s "finitely solvable but unsolvable" proposition by `Φ`). For periodic chains the
algebraically closed case drops further, to decidable. This is the configuration-side image of
the compact / `ℵ₁`-saturated cap of the coupled-product principle `ec9e764`.

## 5. Where the base theorem changes

The graded master theorem `aa09927` and the dichotomy `f85aaa9` locate undecidability of
*finite* realisability at the first concurrence, with level `H10(k)` (`Σ⁰₁`). Theorem 4.1 shows
that the same wall governs infinite configurations, with a different height:

- below the wall (`Δ ≤ 2`): realisability is combinatorial, field-independent over infinite
  fields, finite-character (`Π⁰₁`), and decidable for finitely presented (periodic) systems;
- at the wall (`Δ ≥ 3`): the level is exactly the level of the existential theory of the
  sequence ring `(k^ℕ, σ)`, which ranges over decidable (`F_q`, `ℂ`), `Π⁰₁`-bounded, open
  (`ℚ_p`) and `Σ¹₁`-complete (`ℝ`, `ℚ`).

On the base text's claim that degree-3 realisability over `ℚ` is undecidable
"unconditionally": for finite configurations with `Δ ≥ 3` it is `≡ H10(ℚ)`, and over `ℚ` the
`H10` side is unconditional by BB, so the claim holds. The only remaining gap is bounded
point-degree universality at exactly 3 (every point on at most three lines); point-degree 4 is
proved in BoundedDegreeConcurrenceUniversality `60aced4`. Corollary 4.3 adds the periodic
statement over `ℚ`, `Σ¹₁`-complete, which does not need BB.

## 6. Open questions

- Q1. `ℚ_p`: is `H10(ℚ_p^ℕ, σ)` — equivalently periodic degree-3 realisability over `ℚ_p` —
  `Π⁰₁`, `Σ¹₁`-complete, or in between? (`ℚ_p` is locally compact but not compact; `ℤ_p` is
  `∃`-definable, so the problem is `Π⁰₁`-hard.)
- Q2. Uniform point-degree: is periodic realisability over `ℝ` already `Σ¹₁`-complete for
  gadgets with `Δ = 3` exactly (every point on at most three lines)?
- Q3. Countable algebraically closed fields (`ℚ̄`): finite character fails (a computable system
  can force infinitely many algebraically independent coordinates by separations
  `f(x̄) ≠ 0`); what is the level of computable-system realisability over `ℚ̄`?
- Q4. `F_p(t)`: is `H10(F_p(t)^ℕ, σ)` `Σ¹₁`-hard? This needs a sequence coding over `F_p(t)`
  with polynomial successor relations (the Pheidas–Videla model of `(ℕ, +, |_p)` gives only
  part of this).

## 7. Inputs and their roles

- ShiftCoupledSequenceRingsExactLevels `94e617f` (and the paper draft on the analytical
  hierarchy, sequence-ring section): levels of `H10(A^ℕ, σ)`; the `Σ¹₁` lower bound over subrings
  of `ℝ` sharpens Pogudin–Scanlon–Wibmer (undecidability).
- CoupledProductPrincipleForAnalyticCompleteness `ec9e764`: the compact / saturated cap.
- Ovchinnikov–Pogudin–Scanlon, arXiv:1712.01412 (Thms 3.1, 7.1): difference equations over
  algebraically closed fields decidable.
- von Staudt; Sturmfels, "On the decidability of Diophantine problems in combinatorial geometry"
  (1987); Mnëv (1988), Shor (1991); Kim–de Mesmay–Miltzow arXiv:2301.03221 (matroids over `ℝ`
  `∃ℝ`-complete).
- Harel (1986): recurring domino `Σ¹₁`-complete — the tiling analogue of periodic chains.
- Base: RealisabilityRecognitionDichotomy `f85aaa9`, ConcurrenceDegreeMasterTheorem `aa09927`.
- Prior-art search: we found no statement on the analytical level of realisability of infinite
  or periodic point–line configurations; the finite theory (Mnëv universality, `∃ℝ`) is classical.
