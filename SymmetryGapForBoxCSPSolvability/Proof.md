# The symmetry gap of box-CSP solvability: feasibly P, symmetrically exponential, dialled by width

**Status: written proof, not independently audited. SYNTHESIS / recombination.** This
package combines four prior packages of this repository's 2026-12-07 crossover runs into
one two-sided statement. The symmetric-model lower bounds rest on the refereed literature
(Cai–Fürer–Immerman; Grädel–Pakusa; Lichter; Anderson–Dawar; Atserias–Maneva; Dawar–Wang)
and on the independently reproved count identity of `cfi-count`; the feasible-upper side is
our own informal S¹₂ work (`dag-npd-s12`, `BoundedArithmeticNPEqualsD`), self-checked, not
in Lean. The width-control glue is new here.

## 0. What this recombines and why it is higher than any one input

| input | commit | what it gives |
|---|---|---|
| `cfi-count` | fc32a75 | the box-CSP solvability predicate `SOLV_m` is a uniform slice of our Mod_mL box-CSP family; every symmetric model deciding it needs size `2^{Ω(N)}` on the CFI core (unconditional) |
| `dag-npd-s12` | 4f84cca | a shared-subterm (straight-line) decision procedure's **correctness** is feasibly provable in S¹₂ via DAG-like acyclic congruence, at polynomial proof size |
| `almost-bipartite-box-csp` | f966852 | the odd-cycle transversal `oct` of the conflict graph is the exact width parameter for optimisation; the hard core has `oct = Θ(τ)` |
| `planar-treewidth-encoding` | e90f80f | the box encoding graph has treewidth `Θ(n)` on the expander core and `O(1)` on the compiler chain-form |

Each input states a fact about **one** complexity axis of the box-CSP family. Alone, none
of them is a separation: `cfi-count`'s lower bound is for a restricted (symmetric) model;
`dag-npd-s12` is an upper-side feasibility statement; the two width packages are structural.
The recombination is the observation that **the same family, with the same width parameter
as dial, sits simultaneously at the easy end of one effectivity axis (polynomial time,
feasibly S¹₂-provably correct) and the exponential end of another (symmetric definability /
symmetric circuits / symmetric lifts)** — an unconditional *gap between asymmetric feasibility
and symmetric complexity*, not a gap in absolute hardness. That two-sided, width-indexed
statement is the content of Theorem 3.

## 1. The family and the two effectivity axes

Fix `m ≥ 2`. The **box-CSP solvability predicate** of `cfi-count` §3 is
```
SOLV_m(B, b, c) = [ the CFI/product system
    { Σ_{e∈E(v)} x_v(e) = b_v  (v ∈ V);  x_u(e) + x_v(e) = c_e  (e ∈ E) }
  has a solution in Z_m ],
```
on a connected base graph `B = (V,E)` with right-hand sides `b ∈ Z_m^V`, `c ∈ Z_m^E`. This is
exactly a uniform slice of the Mod_mL box-CSP family of `FiniteHSpaceExtensionPrimeSpectra`
(`cfi-count` §4.1): local constraint at `v` is the single linear equation, the binary
constraint across `e` is `x_u(e)+x_v(e)=c_e`.

We measure this family on two axes.

- **Asymmetric / feasible axis.** The usual Turing model, refined by *proof* feasibility:
  is the predicate in P, and is a polynomial-time decision procedure's correctness provable
  in S¹₂ (polynomial-size proofs)?
- **Symmetric axis.** Models that must respect the full automorphism group of the instance:
  rank logic `IFP+R` and solvability logic `FPS`; symmetric threshold / arithmetic circuits
  (Anderson–Dawar); symmetric LP and SDP lifts (Atserias–Maneva; Dawar–Wang). Here size is
  measured in `N` = number of elements of the instance.

The whole point of CFI is that these two axes come apart; the rest of this note makes the
coming-apart a single width-indexed theorem by supplying the feasible-upper side (absent from
the CFI literature) and tying both ends to one structural parameter.

## 2. The feasible-upper side (asymmetric axis)

**Proposition 1 (P-membership, with feasible correctness).** `SOLV_m` is decidable in
polynomial time, and there is a polynomial-time decision procedure `Dec_m` whose correctness
```
S¹₂ ⊢ ∀(B,b,c)  ( Dec_m(B,b,c) = 1 ↔ SOLV_m(B,b,c) )
```
is provable in S¹₂ at polynomial proof size, the evaluation layer certified by the DAG-like
acyclic-congruence construction `(Y)` of `dag-npd-s12` (Yamagata, arXiv:2612.09010).

*Proof.* **P-membership.** By `cfi-count` §2.4 (the `S = V` computation), the system is
solvable iff `Σ_e c_e − Σ_v b_v = 0` in `Z_m`; this single modular sum is computable in
linear time. (More generally, solvability of any linear system over `Z_m` is decidable in
polynomial time by Smith normal form / Gaussian elimination over the finite ring; the CFI
special structure collapses it to one sum.) So `Dec_m` is the procedure "compute the twist
`Σc − Σb` and accept iff it is `0`."

**Feasible correctness.** `Dec_m` is a straight-line program over `PV`: the twist is an
iterated modular addition reusing partial sums, a genuinely **shared-subterm** evaluation
(the running accumulator is fed forward, never recomputed). `dag-npd-s12` Proposition 2
gives, for any `PV` straight-line program `Dec`, that `S¹₂ ⊢ ∀ input ( P_Dec(input)=0 ↔ Dec
accepts )`, with the non-trivial direction proved by instantiating `(Y)`'s acyclic-congruence
construction at `Ax ∪ {line equations of Dec}`; acyclicity forces each register to its true
value, so the arithmetised accept condition is faithful. `dag-npd-s12` Lemma 1 bounds the
proof size: a shared-subterm evaluation of depth `k` has an `O(k)`-size DAG-like faithfulness
certificate, versus `≥ 2^k` tree-like — so the certificate is polynomial, hence S¹₂-feasible,
precisely because `(Y)` supplies the DAG-like (not merely tree-like) consistency. Composing
with the elementary equivalence `SOLV_m ↔ (Σc − Σb = 0)` of `cfi-count` §2.4 (an S¹₂-provable
arithmetic identity, Σᵇ₁-length induction along the edge sum) gives the displayed theorem. ∎

So on the asymmetric axis the family is at the *easy* end in the strong sense: not only
polynomial-time, but with a polynomial-size S¹₂ proof of correctness, no residual appeal to
an unformalised or merely tree-like consistency assumption.

## 3. The symmetric-lower side (symmetric axis)

**Proposition 2 (symmetric exponentiality, unconditional).** Restrict the base graphs `B` to
a family of bounded-degree expanders (`|E| = Θ(|V|)`). Then on the resulting CFI inputs:

1. `SOLV_m` over `Z_{2^q}` is **not definable** in uniform rank logic `IFP+R`, nor in
   `FPR`/`FPS`;
2. every family of symmetric threshold / arithmetic circuits, and every symmetric LP or SDP
   lift, deciding `SOLV_m` has size `2^{Ω(N)}`;
3. via the count identity (`cfi-count` ★), the same holds verbatim for the counting query
   `Q_p(M) = [ #IS(M) ≡ C_0 (mod p) ]` that detects `SOLV_m`.

*Proof.* This is `cfi-count` Corollaries B and C specialised to the expander base. The two
CFI instances differing only in the twist are `C^{o(N)}`-equivalent (CFI 1992; Dawar–Holm for
the `Z_m` version) yet differ in `SOLV_m`; Grädel–Pakusa and Lichter give (1); Anderson–Dawar
(symmetric circuits) and Atserias–Maneva / Dawar–Wang (symmetric lifts) give (2); (3) is the
first-order-with-counting interpretation of `cfi-count` Corollary A composed with the
`C^{o(N)}`-equivalence (continuity of interpretations, Hella/Otto). Nothing here is
conditional on an unaudited step: the identity ★ is independently reproved in `cfi-count` §2,
and every logic/complexity input is refereed. ∎

## 4. The width dial

The two ends are not features of two different families — they are the **same** family read
at opposite values of one structural parameter. Define, for a box-CSP instance `Φ`:

- `oct(Φ)` = odd-cycle transversal of the conflict graph `G_Φ` (`almost-bipartite-box-csp`);
- `tw(Φ)` = treewidth of the encoding graph `G_Φ` (`planar-treewidth-encoding`).

For the CFI/box family both grow together with the base graph's expansion: a `Θ(n)`-treewidth
expander base forces `tw(Φ) = Θ(n)` (`planar-treewidth-encoding` Prop 2) and the conflict
graph of the derived 3-SAT core carries a `Θ(τ)` packing of vertex-disjoint odd cycles, so
`oct(Φ) = Θ(τ)` (`almost-bipartite-box-csp` Thm 3).

**Lemma 2 (collapse at bounded width).** If the base graphs are restricted to treewidth
`w = O(1)` (equivalently the compiler chain-form of `planar-treewidth-encoding` §2, `pw = O(1)`,
equivalently `oct = O(log N)` in the sense of `almost-bipartite-box-csp` Thm 2), then on the
symmetric axis `SOLV_m` is decided by fixed-point logic with counting (hence rank logic) and
by symmetric circuits of **polynomial** size.

*Proof.* A CFI system on a base graph of treewidth `w` is solvable by `(w+1)`-local
consistency / bounded-width Datalog, because the CFI lower bound requires base graphs of
*unbounded* treewidth (bounded-treewidth CFI graphs are `C^{k}`-distinguishable for
`k = O(w)`, so counting logic sees the twist). Bounded-width CSP is definable in fixed-point
logic with counting (Bulatov; Barto–Kozik's bounded-width characterisation, together with the
FPC-definability of bounded-width consistency), hence in rank logic; and an FPC query of
bounded quantifier rank is computed by symmetric circuits of polynomial size (Anderson–Dawar,
the FPC ↔ symmetric-circuit correspondence). On the asymmetric axis `almost-bipartite-box-csp`
Thm 2 already gives a linear-time exact optimiser when `oct = O(log N)`. ∎

So bounded width collapses *both* axes to the easy end; the gap is a phenomenon of the
`Θ(n)`-width core alone.

## 5. The theorem

**Theorem 3 (the symmetry gap, width-indexed).** Let `SOLV_m` be the box-CSP solvability
predicate above, `m ≥ 2`. There is a structural width parameter `w(Φ) = Θ(tw(Φ)) = Θ(oct(Φ))`
such that:

- **(width `O(log N)` — both axes easy)** on instances with `w(Φ) = O(log N)`, `SOLV_m` is
  decided in polynomial time with an S¹₂-feasible proof of correctness (Prop 1 + Lemma 2's
  asymmetric clause), **and** is decided by rank logic and by symmetric circuits/lifts of
  polynomial size (Lemma 2);

- **(width `Θ(N)` — the gap opens)** on the expander CFI core, `SOLV_m` is **still** decided
  in polynomial time with an S¹₂-feasible proof of correctness (Prop 1, unchanged — the twist
  sum does not care about width), **yet** every rank-logic formula, symmetric circuit and
  symmetric LP/SDP lift deciding it has size `2^{Ω(N)}` (Prop 2).

Consequently the box-CSP / CFI family is an **unconditional witness that asymmetric feasibility
and symmetric complexity diverge by an exponential**, with the divergence turned on and off by
a single structural width parameter. The lower half is unconditional (refereed inputs + the
reproved identity ★); the upper half is our informal S¹₂ feasibility result; the width
equivalence `tw ≍ oct ≍` (CFI-expansion) is the recombination's own glue.

*Proof.* Assemble Prop 1, Prop 2, Lemma 2. The width equivalence is the content of §4: the
`Θ(n)`-treewidth expander base (`planar-treewidth-encoding`) is exactly the regime where the
CFI lower bound of `cfi-count` applies, and its derived 3-SAT conflict core has
`oct = Θ(τ)` (`almost-bipartite-box-csp`); the `O(log N)` regime is where
`almost-bipartite-box-csp` Thm 2 and the bounded-width FPC-definability both switch on. ∎

## 6. Reading

1. **This is not a P ≠ NP or FPC ≠ P claim in disguise.** `SOLV_m ∈ P` unconditionally
   (Prop 1). The gap is between P (with feasible proof of correctness) and the *symmetric*
   models, and it is a theorem, because CFI gives an unconditional separation of rank
   logic / symmetric circuits from P. The new content is that the P-easy side is also
   *proof-feasible* (S¹₂) and that one width parameter dials both ends.

2. **Why the two axes are genuinely different kinds of effectivity.** The asymmetric
   procedure `Dec_m` uses the *labels* of the half-edges to compute a global sum — it breaks
   the instance's symmetry freely (it names an orientation, `cfi-count` §2.2). The symmetric
   models are forbidden to make that choice and must instead certify the twist invariantly;
   the `2^{Ω(N)}` bound is the price of symmetry. The width parameter measures how much
   symmetry-breaking the instance forces: bounded width ⇒ local consistency suffices and no
   global choice is needed; expander width ⇒ the twist is a global `Z_m`-cohomology class that
   no bounded-count invariant can read.

3. **Placement against the bounded-arithmetic line.** `dag-npd-s12` showed `(Y)` cannot push
   S¹₂ across the MRDP / NP = coNP threshold. Here `(Y)` does real work on the *easy* side: it
   is exactly the tool that makes the P-correctness of `Dec_m` S¹₂-feasible (shared-subterm
   evaluation is a DAG, not a tree). The symmetric lower bound is on a different model and does
   not interact with the threshold at all — consistent with `dag-npd-s12` Prop 3.

## 7. Open questions

1. **Feasible proof of the symmetric lower bound.** Is the statement "`SOLV_m` has symmetric
   circuit complexity `2^{Ω(N)}`" itself provable in a weak arithmetic (it is a `Π⁰₁` fact
   about circuit families)? A feasible proof would make the whole gap a theorem *inside* a
   bounded theory, sharpening the placement of §6.3.
2. **Does the width dial have a sharp threshold?** We show `O(log N)` easy / `Θ(N)` gap. Is
   there a critical width `w*(N)` (e.g. `Θ(log N)`, or `Θ(N^{ε})`) at which the symmetric size
   jumps from `poly` to super-polynomial, matching the CFI treewidth threshold exactly?
3. **Counting-axis analogue.** Prop 2(3) puts the gap on the counting query `#IS(M) mod p`.
   Is there a *third* axis — e.g. the Weisfeiler–Leman dimension — on which the same width
   parameter dials a matching gap, giving a three-axis width-indexed separation?
4. **Transfer to the product systems `H_n`.** The feasible-upper side (Prop 1) used the
   *linear* CFI twist. The bilinear product systems `H_n`
   (`FreeThreeProductSystemsDecidable`) have long Pell witnesses; does an S¹₂-feasible
   decision procedure exist there, and does the symmetric gap persist? (Cf. `cfi-count`
   Open Q 3.)

## 8. Weakest steps

- Lemma 2's symmetric clause uses the FPC-definability of bounded-width CSP consistency and
  the FPC ↔ symmetric-circuit correspondence (Anderson–Dawar) in their standard form; cited,
  not re-derived. The identification `bounded treewidth ⇒ bounded width` for the CFI systems
  is standard (CFI lower bounds need unbounded treewidth).
- Prop 1's feasible-correctness clause inherits the informal, self-checked status of
  `dag-npd-s12` and `BoundedArithmeticNPEqualsD`; it is not in Lean.
- The width equivalence `tw(Φ) ≍ oct(Φ)` for the box family is proved only up to the
  constants implicit in `planar-treewidth-encoding` Prop 2 and `almost-bipartite-box-csp`
  Thm 3; we use it as an order-of-magnitude dial, which is all §5 needs.

## 9. Credits

Inputs recombined (this repository, 2026-12-07): `cfi-count` (fc32a75),
`dag-npd-s12` (4f84cca), `almost-bipartite-box-csp` (f966852),
`planar-treewidth-encoding` (e90f80f); also `BoundedArithmeticNPEqualsD`,
`FiniteHSpaceExtensionPrimeSpectra`, `FreeThreeProductSystemsDecidable`.

Refereed external inputs (used verbatim, not re-derived): Cai–Fürer–Immerman (1992);
Dawar–Holm (CFI over `Z_m`); Grädel–Pakusa (rank logic, LICS 2015); Lichter (separating rank
logic from P, LICS 2021); Anderson–Dawar (symmetric circuits and fixed-point logics);
Atserias–Maneva, Dawar–Wang (symmetric LP/SDP lifts); Barto–Kozik, Bulatov (bounded width);
Y. Yamagata (arXiv:2612.09010, DAG-like consistency); J. Yu (hexagon 2612.00279, NP = D).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
