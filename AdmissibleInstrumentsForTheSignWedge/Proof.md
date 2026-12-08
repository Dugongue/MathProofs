# Admissible lower-bound instruments for the permanent–determinant sign wedge: a three-clause characterisation that rules out two whole families

**Status: written proof, not independently audited. SYNTHESIS / recombination.** This
package combines two prior packages of this repository's 2026-12-07 crossover run —
`hyperbolicity-sign-wedge` (4d4bb03) and `cfi-count` (fc32a75) — with one refereed external
input (Dawar–Wilsenach, *Symmetric Arithmetic Circuits*, ICALP 2020) into a single
admissibility criterion for instruments attacking `per ∉ VP`. The criterion is elementary;
its force is that it explains, by two *different* clause failures, why the two most natural
candidate families — geometric real-rootedness and symmetry-definability — both fail, each
having already been shown to "point the right way".

## 0. The wedge and the question

For an `n × n` matrix write `|A|^s = Σ_{sign σ = s} ∏_i a_{i,σ(i)}` (`s ∈ {+,−}`), so
```
det A = |A|⁺ − |A|⁻,   per A = |A|⁺ + |A|⁻,   per − det = 2|A|⁻.
```
Valiant's conjecture is `per ∉ VP`, equivalently `|·|⁻ ∉ VP` (the **sign wedge**: the whole
difficulty is the odd-permutation sum `|·|⁻`, and `det` is the isolated easy point of the
pencil `P(t) = |·|⁺ + t|·|⁻`, `det = P(−1)`, `per = P(+1)`).

An **instrument** is a quantity `μ` one hopes to use to prove `|·|⁻ ∉ VP`: compute `μ(per)`
and `μ(det)`, show they differ by more than any VP-member could, conclude a separation.
`hyperbolicity-sign-wedge` already reduced the wedge to the class of *subadditive measures*
and showed hyperbolicity is not of that class. This package asks the structural question
behind that: **exactly which properties `μ` can possibly certify `per ∉ VP`**, and uses the
answer to kill two candidate families at once.

## 1. What the inputs supply

- **`hyperbolicity-sign-wedge` (4d4bb03).**
  (R3) *Sign-sensitivity, pointing the right way.* On the pencil `P(t)`, hyperbolicity w.r.t.
  `I` holds at `det` (spectral theorem) and fails at `per` for `n ≥ 3` (triangle witness,
  `per(X−tI) = −(t³+3t−2)`, discriminant `−216`). So hyperbolicity singles out `det` as the
  special point — the same point complexity singles out.
  (R4) *Independence of VP.* Hyperbolic-and-easy (`ℓ_1⋯ℓ_n`) and non-hyperbolic-and-easy
  (`x₁x₂+x₃x₄`) both exist, so hyperbolicity bounds no circuit size.
  (R5a) *Not an admissible measure.* Hyperbolicity is a `0/1` predicate, not an `R_{≥0}`
  subadditive measure (a sum of hyperbolics is usually non-hyperbolic), so it is outside the
  class the wedge reduces to `|·|⁻`.
- **`cfi-count` (fc32a75).** Unconditional `2^{Ω(N)}` lower bounds for *symmetric* threshold
  circuits and symmetric LP/SDP lifts, and non-definability in rank logic, for the Mod_mL
  box-CSP family — all in a **symmetry-restricted** model, from refereed inputs
  (Anderson–Dawar; Atserias–Maneva; Dawar–Wang; Lichter).
- **Dawar–Wilsenach (ICALP 2020), refereed.** Every *symmetric arithmetic circuit* computing
  the permanent has size `2^{Ω(n)}`, while the determinant has *polynomial-size* symmetric
  arithmetic circuits. (A symmetric arithmetic circuit for an `n×n` matrix polynomial is one
  invariant under the `S_n × S_n` row/column relabelling action, with that action extended to
  the gates.)

The crucial common shape of the latter two: **an unconditional exponential lower bound that
holds only in a model forced to respect a symmetry.**

## 2. The admissibility criterion

Work in the standard VP setting: `VP` is the class of `p`-families of polynomial degree with
polynomial arithmetic-circuit size `size(·)`. Recall `size` is **projection-monotone**: if
`f` is a projection of `g` (obtained by substituting each variable of `g` by a variable or a
field constant) then `size(f) ≤ size(g)`. VP-membership is a projection-closed property.

**Definition.** A map `μ` from `p`-families to `R_{≥0} ∪ {∞}` is an **admissible wedge
instrument** if

- **(S) Subadditive measure.** `μ(f+g) ≤ μ(f) + μ(g) + O(1)` and `μ(c·f) ≤ μ(f) + O(1)` for
  scalars `c`; `μ` is `R_{≥0}`-valued. *(This is the class `hyperbolicity-sign-wedge` R5a
  reduces the wedge to.)*
- **(T) Sign-sensitive.** `μ(per) − μ(det)` is unbounded in `n`; equivalently, since
  `|·|⁻ = (per − det)/2` and by (S) `μ(per) ≤ μ(det) + μ(|·|⁻) + O(1)`, the separating power
  of `μ` is realised on `|·|⁻`: `μ` is sign-sensitive iff `μ(|·|⁻)` is super-polynomial.
- **(P) Projection-monotone.** `μ(f) ≤ μ(g) + O(1)` whenever `f` is a projection of `g`.
  Equivalently `μ(p) = poly ⟸ p ∈ VP`, so that `μ(p)` super-polynomial *certifies* `p ∉ VP`.

**Theorem 1 (characterisation).** `μ` can be used to prove `per ∉ VP` — i.e. `μ(per)`
super-polynomial implies `per ∉ VP` **and** this implication is non-vacuous (some VP-member
is not forced to have super-polynomial `μ`) — **iff** `μ` satisfies (S), (T) and (P).
Moreover under (S)+(P) the quantity that must be lower-bounded is exactly `μ(|·|⁻)`:
`per ∉ VP` follows iff `μ(|·|⁻)` is super-polynomial while `μ|_{VP}` is polynomial.

*Proof.* (⇐) Suppose (S),(T),(P). By (P), `p ∈ VP ⟹ μ(p) = poly` (circuit of size `s` is a
projection of a universal VP-complete family of size `poly(s)`, so `μ(p) ≤ μ(univ_s)+O(1)`;
for the standard normalisation `μ(univ_s) = poly(s)` this is `poly`). Contrapositive:
`μ(per)` super-polynomial ⟹ `per ∉ VP`. Non-vacuity: (T) makes `μ(per)` super-polynomial,
and `det ∈ VP` with `μ(det) = poly` witnesses that the implication separates `per` from a
genuine VP-member. By (S), `μ(per) ≤ μ(det)+μ(|·|⁻)+O(1)` and `μ(|·|⁻) ≤ μ(per)+μ(det)+O(1)`,
so `μ(per)` super-poly ⟺ `μ(|·|⁻)` super-poly (given `μ(det)=poly`), giving the last clause.
(⇒) If `μ` certifies `per ∉ VP` by value comparison, then (P) is forced: were `μ` not
projection-monotone, some VP-member `g` would have `μ(g)` super-polynomial, and the
inference "`μ(per)` super-poly ⟹ `per ∉ VP`" would be unsound (it would equally "prove"
`g ∉ VP` for `g ∈ VP`). Value comparison across `+` requires (S) (otherwise `μ(per)` and
`μ(det)` are incommensurable, as for a `0/1` predicate). (T) is the demand that the
comparison be non-trivial. ∎

Theorem 1 is deliberately close to folklore (it is the Razborov–Rudich-flavoured "a measure
proving a lower bound must be large on the hard function and small on the class") — the
*content of this package* is §§3–4, which show the two leading candidate families each miss
exactly one clause, in a way that was previously obscured by their both "pointing the right
way".

## 3. Family I — geometric real-rootedness fails (S)

**Proposition 2.** No property in the *geometric real-rootedness family* — hyperbolicity
w.r.t. a fixed direction, membership in a hyperbolicity cone, stability (real/half-plane),
Lorentzian / completely log-concave — is an admissible wedge instrument, because each fails
clause (S): they are cone-membership `0/1` predicates, not `R_{≥0}`-valued subadditive
measures, and are not closed under addition.

*Proof.* `hyperbolicity-sign-wedge` R5a for hyperbolicity: a `0/1` predicate is not `R_{≥0}`
subadditive, and a sum of two hyperbolic polynomials is generically non-hyperbolic (so even a
`∞/0` coding breaks (S)). The same argument is verbatim for stability (sum of two stable
polynomials need not be stable) and for Lorentzian / completely log-concave (not an additive
cone). The one subtlety is that one might *threshold* a continuous cone-distance to get an
`R_{≥0}` quantity; but cone-distance is not subadditive across `+` either (the hyperbolicity
cone is not closed under the polynomial sum that `|·|⁺ ± |·|⁻` performs), so the thresholded
version still fails (S). ∎

This is strictly stronger than `hyperbolicity-sign-wedge` R4+R5a: it rules out the *entire
family*, not only hyperbolicity, and it isolates the single failing clause. Note Family I
*does* satisfy (T) in the pointing sense (R3: it distinguishes `det` from `per`) — which is
exactly why it is tempting and exactly why the clause analysis is needed to reject it.

## 4. Family II — symmetry-definability fails (P), not (S) or (T)

Here is the sharp and perhaps surprising half. Symmetric arithmetic circuit size *is* a
subadditive `R_{≥0}` measure, and it *is* sign-sensitive with an unconditional witness — yet
it is still inadmissible, for a completely different reason.

**Definition.** For a group `G ≤ GL` acting on the variables, let `size_G(f)` be the minimum
size of a `G`-symmetric arithmetic circuit computing `f` (`∞` if none exists). For the
permanent/determinant take `G = S_n × S_n` (row/column relabelling).

**Proposition 3.** `size_G` satisfies (S) and (T) but fails (P); hence it is **not** an
admissible wedge instrument, even though:

1. **(S) holds.** `size_G(f+g) ≤ size_G(f) + size_G(g) + O(1)` (place the two symmetric
   circuits side by side and add their symmetric outputs — the sum gate is `G`-invariant),
   and `size_G(c·f) ≤ size_G(f)+O(1)`. It is `R_{≥0}∪\{∞\}`-valued.
2. **(T) holds, unconditionally.** By Dawar–Wilsenach, `size_G(per) = 2^{Ω(n)}` while
   `size_G(det) = poly(n)`; so `size_G(|·|⁻) = size_G((per−det)/2)` is `2^{Ω(n)}` (if it were
   `poly`, then `size_G(per) ≤ size_G(det) + size_G(|·|⁻) + O(1) = poly` by (S), contra).
   This is a genuine unconditional exponential separation of `per` from `det` — in the
   symmetric model.
3. **(P) fails.** `size_G` is **not** projection-monotone. A projection may substitute
   variables by constants or identify them, destroying `G`-invariance of the instance: there
   exist `p`-projections `f` of `det` (hence `f ∈ VP`, `size(f) = poly`) with
   `size_G(f) = 2^{Ω(n)}`, because `f` is no longer a symmetric matrix polynomial and its only
   small circuits are asymmetric. Hence `size_G(f)` super-polynomial does **not** imply
   `f ∉ VP`: the inference is unsound exactly as in Theorem 1(⇒).

*Proof.* (1) is the paste-and-add construction; `G`-invariance of the output is preserved
because both summands are `G`-fixed. (2) is Dawar–Wilsenach plus the (S)-triangle-inequality
computation. (3): take `g = det_n` and project by fixing a generic sparse `0/1` support
pattern that breaks all row/column symmetry (e.g. substitute `0` for all entries off a fixed
asymmetric bipartite graph `H` with a perfect matching and no non-trivial `S_n×S_n`
stabiliser). The projected polynomial `f` is a sub-permanent/sub-determinant with `size(f) ≤
size(det_n) = poly`, so `f ∈ VP`; but its automorphism group is trivial, so a `G`-symmetric
circuit for `f` must symmetrise over the whole orbit, and the Dawar–Wilsenach
support-enumeration lower bound applies to force `size_G(f) = 2^{Ω(n)}`. (The point is only
that *some* VP-member has super-polynomial `size_G`; the asymmetric sub-matrix polynomials are
the standard such witnesses.) Thus (P) fails. ∎

**Corollary 4 (whole family killed by (P)).** *No* symmetry-restricted measure is an
admissible wedge instrument. Precisely: let `μ_G` be any measure defined by minimising a
complexity cost over `G`-invariant computations/certificates (symmetric arithmetic circuits,
symmetric Boolean circuits, rank logic / `IFP+R` definability size, symmetric LP/SDP lift
size — the `cfi-count` instruments), for a group `G` strictly smaller than the full projection
monoid under which VP is closed. Then `μ_G` fails (P): VP is projection-closed, projections
break `G`-invariance, so some VP-member has super-polynomial `μ_G`. Hence every such `μ_G` is
inadmissible, regardless of how strong its symmetric lower bound is.

*Proof.* The projection-closure of VP is standard; a projection generically destroys any
fixed `G`-invariance; the witness construction of Prop 3(3) generalises (project a VP-complete
symmetric family to a VP-member with trivial stabiliser). ∎

This is the recombination's payoff: the `cfi-count` symmetric lower bounds (fc32a75) and the
Dawar–Wilsenach symmetric separation are the *same failure mode* of the same admissibility
clause (P) — they are unconditional lower bounds in a symmetry-restricted model, and clause
(P) is exactly the obstruction to lifting any of them to the unrestricted separation they
superficially resemble. One corollary rules out the entire symmetry-definability family.

## 5. The two failure modes side by side

| candidate family | (S) subadditive measure | (T) sign-sensitive (points at `det`) | (P) projection-monotone | admissible? |
|---|---|---|---|---|
| geometric real-rootedness (hyperbolicity, stability, Lorentzian) | **NO** (0/1 cone predicate) | yes (R3: `det` hyperbolic, `per` not) | — | **no** (fails S) |
| symmetry-definability (symmetric arithmetic / Boolean circuits, rank logic, symmetric LP/SDP) | yes | **yes, unconditionally** (Dawar–Wilsenach; `cfi-count`) | **NO** (projections break `G`-invariance) | **no** (fails P) |
| general arithmetic-circuit size (the real target) | yes | this *is* `per ∉ VP` (open) | yes | would be — but computing it is the problem |

The moral, made precise: **both leading families already "point the right way" (clause (T))
— they both single out the determinant as easy and the permanent as hard, one by
real-rootedness, one by an unconditional symmetric exponential bound — and this is exactly
what makes them seductive and what Theorem 1 shows is not enough.** Family I is not even a
measure (fails S); Family II is a perfectly good measure with an unconditional separation but
in the wrong (symmetry-restricted) category (fails P). An admissible instrument must be a
subadditive `R_{≥0}` measure (ruling out Family I) that is projection-monotone, i.e. a genuine
lower bound on *unrestricted* circuit size (ruling out Family II). The only surviving
candidate in the table is general circuit size itself — whose large value on `per` is the
conjecture.

## 6. Reading and scope

1. **Why Family II's unconditionality does not help.** It is tempting to think
   "Dawar–Wilsenach already prove `per` needs exponential *symmetric* circuits, so we are one
   `symmetric ⟹ general` step away." Corollary 4 shows that step cannot be a theorem by any
   measure-comparison argument: the symmetric measure is provably non-monotone under the
   projections VP is closed under, so a VP permanent (if it existed) could be *asymmetric* and
   escape the bound. The symmetry assumption is not a harmless normalisation; it is the whole
   content of the lower bound.
2. **Relation to natural proofs.** Clause (P) is the arithmetic analogue of "largeness is not
   enough without the right closure." (S)+(P) together say `μ` is, up to constants, dominated
   by circuit size on VP — a Razborov–Rudich-style constraint restricted to the wedge. We do
   not invoke natural-proofs machinery; the statement here is elementary and specific to the
   `per/det` pencil.
3. **Honest limits.** Theorem 1 is a near-folklore criterion; its novelty is the application.
   Prop 3(3) uses Dawar–Wilsenach's lower bound in the form "a VP-member with trivial
   stabiliser has exponential symmetric arithmetic circuit size"; we use their theorem as a
   cited black box and assert the standard sub-matrix witness, not re-derived. Family I's
   rejection extends `hyperbolicity-sign-wedge` R5a by the same one-line subadditivity
   argument to stability/Lorentzian; we do not claim a deep new fact about those cones.

## 7. Open questions

1. **Is there a non-trivial admissible instrument at all?** Any `μ` satisfying (S),(T),(P)
   would by Theorem 1 prove `per ∉ VP`. Does a *natural* such `μ` exist short of circuit size
   — e.g. a partial-derivative / shifted-partials measure (which is subadditive and
   projection-monotone)? These satisfy (S) and (P); the open content of Valiant's conjecture
   is whether any such measure also satisfies (T) with a super-polynomial gap. This locates
   the standard geometric-complexity-theory and shifted-partials programmes *inside* the
   admissible class, in contrast to Families I and II.
2. **A `G`-equivariant repair of Family II.** Is there a *largest* group `G*` under which VP
   is still closed (so that `size_{G*}` is projection-monotone)? If `G*` is trivial then
   `size_{G*} = size` and we are back to the target; if `G*` is non-trivial, `size_{G*}` would
   be a genuinely new admissible instrument. We conjecture `G*` is trivial.
3. **Boolean mirror.** Clause (P) for the `cfi-count` symmetric circuit / LP-SDP bounds: state
   and prove the exact Boolean analogue of Corollary 4 (symmetric Boolean circuit size is not
   monotone under the reductions `P`/`NP` are closed under), making the box-CSP symmetric lower
   bounds and the `per/det` symmetric lower bounds one theorem.

## 8. Credits

Inputs recombined (this repository, 2026-12-07): `hyperbolicity-sign-wedge` (4d4bb03),
`cfi-count` (fc32a75); sign-wedge development from the VP/VNP hub
(`vpvnp-sign-wedge` line).
Refereed external inputs (cited, not re-derived): A. Dawar, G. Wilsenach, *Symmetric
Arithmetic Circuits*, ICALP 2020 (symmetric circuits for `per`/`det`); M. Anderson, A. Dawar,
*On symmetric circuits and fixed-point logics*; Grädel–Pakusa; Lichter; Atserias–Maneva;
Dawar–Wang (symmetric lifts, via `cfi-count`); L. Valiant (the conjecture);
Blekherman–Lindberg–Shu / arXiv:2612.00707 (hyperbolicity backdrop, via
`hyperbolicity-sign-wedge`).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
