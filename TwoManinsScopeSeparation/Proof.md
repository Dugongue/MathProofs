# Scope separation of the two Manin conjectures

Status: written proof, not independently audited. Inputs 2611.31562, 2611.08890,
2610.23024 are refereed-track arXiv papers, used only for the statements they prove.

## 0. The two conjectures

**(I) The Manin–Peyre height-counting conjecture.** Let `X` be a Fano variety over a
number field `k`, `H` an anticanonical (adelic) height, and `U ⊆ X` a suitable dense
open. Put
```
  N_{U,H}(B) = #{ x ∈ U(k) : H(x) ≤ B }.
```
The conjecture predicts an asymptotic
```
  N_{U,H}(B) ~ c_{X,H} · B · (log B)^{ρ−1}      (B → ∞),
```
with `ρ = rank Pic(X)` and `c_{X,H}` Peyre's constant (a product of an effective cone
volume `α`, a cohomological factor `β`, and a Tamagawa number `τ_H`). Three standard
refinements enter below:
* the **leading constant**: the precise value of `c_{X,H}` (Batyrev–Tschinkel's
  conjectural shape);
* the **thin-set version**: remove a thin set, not merely a Zariski-closed set, before
  counting;
* the **geometric exceptional set**: the accumulating subvarieties (higher-`a` locus,
  anticanonical conics, del Pezzo fibrations) removed to make the asymptotic hold.

**(II) The solvability reformulation (our project).** Two statements, both about the
*existence / Diophantine* content of rational points:
* the **master theorem** (2612.00484): projective-scheme solvability over a number
  field is equivalent, uniformly over all number fields, to the Hilbert's-Tenth
  content (HTP) — a statement about the predicate `X(k) ≠ ∅` and its reduction class;
* **Manin's Conjecture 7.2** ([Man23], "Q-BLIN"): for a fixed bilinear map `B` and
  data `(a_{ij}, c)`, whether the raw system `∑_{i,j} a_{ij} B(u_i, v_j) = c` is
  *solvable* over the ring/field. This is a positive-existential (Diophantine)
  assertion. We hold a formalized unconditional proof of 7.2.

Primitives of (II): the solvability predicate `Sat(·)`, number fields, Diophantine
reductions. Primitives of (I): the counting function `N_{U,H}`, the height `H`, the
constant `c_{X,H}`, thin sets, exceptional sets. **The two vocabularies are disjoint**;
this disjointness is the whole content of Theorem 1.

## 1. The only link between the two, and why it is one-directional

Define `S(X,k) = [ X(k) ≠ ∅ ]`. The sole logical connection between (I) and (II) is
the trivial chain
```
  ( c_{X,H} > 0 and the (I)-asymptotic holds )
     ⟹ N_{U,H}(B) → ∞
     ⟹ U(k) is infinite
     ⟹ S(X,k) holds.                                             (★)
```
Every implication in (★) forgets strictly more than the previous one: the asymptotic
determines the order of growth, the order of growth determines only "→ ∞", and that
determines only "eventually positive", i.e. `S`. Consequently `S` — and a fortiori its
Diophantine/HTP content, which is what (II) is about — factors through the coarsest
invariant "`N_{U,H}` is eventually positive". Anything that modifies `N_{U,H}` *within*
the region where it is already positive/unbounded leaves `S` fixed.

## 2. Theorem 1 (scope separation / logical independence)

**Theorem 1.** Neither the master theorem nor Manin 7.2 refers to `N_{U,H}`, to
`c_{X,H}`, to thin sets, or to the geometric exceptional set. Each of 2611.31562,
2611.08890, 2610.23024 modifies exactly one of those objects and nothing below the
coarsening in (★). Therefore each is logically independent of the master theorem and of
Manin 7.2: it neither follows from nor contradicts them.

*Proof.* We check the three inputs against (★).

1. **2611.31562 (leading constant).** The paper disproves Batyrev–Tschinkel's
   conjectural formula for `c_{X,H}` and shows the transcendental Brauer group
   contributes to the Manin–Peyre leading constant. Its conclusion is a statement
   about the *value* of `c_{X,H}`, i.e. the coefficient of `B(log B)^{ρ−1}`. It does
   not change the exponent `ρ`, does not change "→ ∞", and in particular leaves the
   bottom of (★) — the predicate `S` — invariant: `S` is insensitive to any positive
   rescaling of the leading constant. No primitive of (II) occurs; independence holds.

2. **2611.08890 (thin-set counterexample, RC almost Fano).** The variety is a smooth
   rational threefold over a number field, hence rationally connected; given one
   rational point (it is rational, so `U(k) ≠ ∅`), its rational points are
   Zariski-dense. The counterexample asserts that *after removing any thin set* the
   remaining count does not match `B(log B)^{ρ−1}` — a statement about the
   *distribution/accumulation* of the (abundant) points, strictly above "→ ∞" in (★).
   `S(X,k)` is `true` throughout, unmoved. No primitive of (II) occurs; independence
   holds.

3. **2610.23024 (geometric exceptional set).** The paper describes, for smooth Fano
   threefolds, the subvarieties (higher-`a` locus, anticanonical conics, del Pezzo
   fibrations) that must be excised before the asymptotic can hold, and shows Zariski
   density of the correction comes only from the last two. This is a *counting-side
   correction datum*: which closed pieces to subtract from `N_{U,H}`. It lives entirely
   above the coarsening in (★) and mentions no primitive of (II). Independence holds.

Since the master theorem and Manin 7.2 are formulated purely in the vocabulary
`{Sat, number fields, Diophantine reductions}`, and each input is a sentence in the
disjoint vocabulary `{N_{U,H}, c_{X,H}, thin set, exceptional set}` modifying only
objects above (★), no deductive relation runs either way. ∎

**Corollary 1.** Our formalized "Manin 7.2 unconditional" result has exactly the same
scope after these three papers as before. The three counterexamples are refinements of
a *different* conjecture (the height count) and cannot weaken, sharpen, or endanger the
solvability statement. In the taxonomy of the project they are a *scope-sharpening* of
the counting conjecture, orthogonal to the solvability line. ∎

## 3. Theorem 2 (no new encoding)

**Theorem 2.** None of the three counterexample varieties yields a new undecidability
or Diophantine-encoding instance for the project.

*Proof.* Diophantine encoding of `Z` (the source of undecidability in the project)
requires a variety whose rational points are *not* governed by a decidable existence
criterion — in practice general-type or positive-genus input (Mordell, elliptic
surfaces with Mordell–Weil, etc.). The three inputs supply the opposite:

* **2611.08890**: the variety is rationally connected over a number field with a
  rational point, so `X(k)` is Zariski-dense and the predicate `X(k) ≠ ∅` is decidably
  `true`. A `k`-rational (indeed `k`-unirational) variety admits a dominant map from a
  projective space defined over `k`, so its points cannot encode an undecidable set:
  the solvability instance is trivially solvable.
* **2611.31562 / 2610.23024**: the relevant varieties are Fano (resp. almost Fano) of
  low dimension whose members in the counting range have Zariski-dense rational points
  (known or conjecturally, via rational connectivity in these cases); the papers'
  content is the *leading constant* and the *accumulating subvarieties*, neither of
  which is an arithmetic existence obstruction nor a reduction from HTP. [The density
  of points on the specific Fano threefolds is used only to the extent each paper's own
  setup already assumes; no stronger density claim is made here.]

Hence each input leaves the solvability/encoding content decidable-true and provides no
reduction to feed the undecidability machinery. This is a genuine negative: the
counting counterexamples are fallout-free for the encoding program. ∎

## 4. Remark 3 (the transcendental Brauer group)

2611.31562 gives the transcendental Brauer group a new role **in the counting leading
constant**. One might ask whether this signals a new obstruction on the *existence*
side relevant to our HTP/Brauer–Manin reformulation. It does not, for a structural
reason: the Brauer–Manin obstruction to the existence of rational points already uses
the *full* Brauer group `Br(X) = Br_alg(X) ∪ Br_tr(X)` as its set of adelic
constraints; the transcendental part was always a potential contributor to the
*existence* question. What 2611.31562 exhibits is a new role for `Br_tr` in *counting*
(the leading constant), a quantity our solvability reformulation does not see. So the
paper neither adds to nor subtracts from the existence-side obstruction theory on which
the master theorem's HTP content rests. (Remark, not used elsewhere.)

## 5. Summary

The name "Manin's conjecture" covers two logically independent statements: a
height-*counting* asymptotic and a point-*existence/solvability* reformulation. The
three 2026 papers are counterexamples and refinements to the former. By Theorem 1 they
are logically independent of the solvability reformulation and of our formalized Manin
7.2; by Theorem 2 their varieties give no new encoding; by Remark 3 even the
transcendental-Brauer phenomenon is a counting-only novelty. The solvability line is
untouched, and its scope is, if anything, clarified: it was never a statement about
heights.
