# The complexity-separation questions of this project are absolute: their only possible unprovability is Gödelian, not set-theoretic

**Status: synthesis / placement note, written exposition, not independently audited. No new
deep theorem; the content is a precise placement.** Recombines `indep-vs-decid` (4e767d4,
the Shoenfield-absoluteness ceiling) with `dag-npd-s12` (4f84cca, the S¹₂ placement of
NP = D below the MRDP threshold), and touches `cfi-count` (fc32a75) and
`hyperbolicity-sign-wedge` (4d4bb03). The point is to separate two senses of "we cannot prove
it" that the complexity lanes of this project repeatedly brush against.

## 0. Two senses of unprovability

`indep-vs-decid` drew the line for the *decidability* hierarchy (Σ⁰ₙ / Σ¹₁ problems over
rings): those statements are Shoenfield/Mostowski-absolute, so none can be ZFC-independent by
forcing or inner models; the only obstruction to settling one is Gödel-type incompleteness of
a fixed base theory. This note carries that ceiling to the *complexity-separation* questions
that W4's lanes touch: NP = coNP, MRDP, P = NP, VP vs VNP, and the symmetric lower bounds of
`cfi-count`. The conclusion is uniform and clean.

## 1. The separation questions are arithmetic

**Fact (logical form).** Each of the following is, in prenex form, at worst a `Π⁰₂` arithmetic
statement (a statement about the natural numbers, with no quantification over reals):

- `P = NP`, `NP = coNP`, `NP = D` — each asserts, for all machines/inputs below an explicit
  polynomial bound, the existence of an equivalent object below another polynomial bound; the
  quantifiers range over natural-number codes of machines, proofs, and witnesses. (`NP = D`
  is `cfi-count`/`BoundedArithmeticNPEqualsD`'s statement; `dag-npd-s12` places it.)
- `MRDP` (every r.e. set is Diophantine) — `Π⁰₂` in the same way.
- `per ∉ VP` (the sign wedge, `hyperbolicity-sign-wedge`'s target) — "for every arithmetic
  circuit `C` of size `≤ n^k`, `C` does not compute `per_n`", a `Π⁰₁`/`Π⁰₂` statement about
  finite circuits and polynomials over `Z` (or over a fixed finite field for the Boolean
  shadow).
- "The box-CSP family `SOLV_m` has symmetric circuit complexity `2^{Ω(N)}`" (`cfi-count`
  Corollary C) — "for every symmetric circuit family of size `< 2^{εN}`, some instance is
  mis-decided", again `Π⁰₁`/`Π⁰₂` about finite objects.

None of these quantifies over subsets of an uncountable set; all are coded by natural numbers.

## 2. Absoluteness, hence no forcing independence

**Theorem (placement).** Every statement in §1 is **Shoenfield-absolute**: its truth value is
the same in `V`, in `L`, and in every set-forcing extension. Consequently:

> None of `P = NP`, `NP = coNP`, `MRDP`, `per ∉ VP`, or the `cfi-count` symmetric lower bound
> can be independent of ZFC *in the manner of* the Erdős/CH-type results placed in
> `indep-vs-decid` (forcing-sensitive, true in one model and false in another). Each has a
> single definite truth value across all models of ZFC.

*Proof.* Shoenfield absoluteness covers all `Σ¹₂`/`Π¹₂` statements with real parameters
(`indep-vs-decid` §1, Fact); a `Π⁰₂` arithmetic statement is `Π⁰₂ ⊆ Π¹₂`, a fortiori covered,
even without parameters. A statement with a fixed truth value across all forcing extensions
cannot be forcing-independent. ∎

This is the exact mirror, on the complexity side, of `indep-vs-decid`'s ceiling for the
decidability side: both the decidability problems *and* the separation questions live **below
the Shoenfield ceiling**, while the CH / measurable-cardinal independence phenomena live
strictly above it. The two kinds of "undecidability" do not meet.

## 3. So the obstruction is Gödelian, and `dag-npd-s12` locates where

Because forcing is excluded, the only way one of these questions can resist proof is
**Gödelian**: independence from a *fixed, recursively axiomatised base theory* `T`
(unprovable and unrefutable in `T`, yet with a definite truth value). This is precisely the
regime `dag-npd-s12` works in:

- `dag-npd-s12` Prop 3: since `S¹₂ ⊢ (Y)` (Yamagata's DAG-like consistency), `S¹₂ + (Y) =
  S¹₂`; `(Y)` proves no new separation. Hence over `S¹₂` the status of `NP = coNP` and `MRDP`
  is *not* moved by adding DAG-like consistency — the obstruction, if any, is a genuine
  independence of these `Π⁰₂` statements from `S¹₂` (or from `IΔ₀ + Ω₁`), a Gödel-type gap,
  never a forcing gap.
- By `BoundedArithmeticNPEqualsD`/`dag-npd-s12`: `S¹₂ ⊢ MRDP ⟺ S¹₂ ⊢ P = NP`, and for bounded
  `T ⊇ S¹₂`, `T ⊢ MRDP ⟺ T ⊢ NP = coNP`. These are statements about *provability in `T`* of
  absolute arithmetic sentences — exactly the Gödelian axis §2 leaves as the only live one.

**Corollary (uniform placement).** For each separation question `Φ` of §1 and each bounded
base theory `T ⊇ S¹₂`: either `T ⊢ Φ`, or `T ⊢ ¬Φ`, or `Φ` is Gödel-independent of `T` — and
in the last case `Φ` nonetheless has a definite truth value in `V`, identical in `L` and every
forcing extension. The project's open complexity flags (does `S¹₂ ⊢ NP = coNP`? is
`per ∉ VP`?) are therefore questions of *provability strength of a fixed arithmetic theory*,
with set-theoretic method (forcing, large cardinals, `L`) provably irrelevant to their truth.

*Proof.* Trichotomy is tautological for any `Φ` and r.e. `T`; the absoluteness clause is §2;
the reductions are `dag-npd-s12`. ∎

## 4. The one honest caveat (where it could fail)

The absoluteness argument uses only that the quantifiers are number-theoretic. It would break
for a *reformulated* separation question that genuinely quantified over uncountable objects —
e.g. a measure-theoretic or topological-dimension restatement of a circuit lower bound whose
natural home is `Σ²₁`. `indep-vs-decid` §3 identified the same boundary for the decidability
side: the cardinality of the solution space. On the complexity side the analogue is that all
the objects (circuits, proofs, witnesses, symmetric circuit families) are *finite* and coded
by integers, so the boundary is not approached. We record this so the placement is not
over-read: it is a statement about the standard arithmetic formulations, which is where this
project's packages live.

## 5. Status and credits

Placement note; the absoluteness mechanism is `indep-vs-decid`/`LogicalFormOfDecidability
Questions` Theorem 6, and the bounded-arithmetic reductions are
`dag-npd-s12`/`BoundedArithmeticNPEqualsD`. New here: the explicit observation that the
complexity-*separation* questions (not only the decidability problems) are all below the
Shoenfield ceiling, so their only possible unprovability is Gödelian, together with the
`dag-npd-s12` corollary that pins this to provability strength over `S¹₂`.

- Inputs recombined (this repository, 2026-12-07): `indep-vs-decid` (4e767d4),
  `dag-npd-s12` (4f84cca); touched: `cfi-count` (fc32a75),
  `hyperbolicity-sign-wedge` (4d4bb03), `BoundedArithmeticNPEqualsD`,
  `LogicalFormOfDecidabilityQuestions`.
- Shoenfield (1961); Lévy, Mostowski (absoluteness); S. R. Buss (`S¹₂`); Y. Yamagata
  (arXiv:2612.09010); J. Yu (hexagon 2612.00279).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
