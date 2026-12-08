# The planar-treewidth speed-up does not reach the box-encoding graphs

**Status: written assessment with proofs; not independently audited.** No unaudited
external step is used in an essential way (the input paper is cited only for what it
achieves, not relied on for a proof).

## 0. The question

Hexagon 2612.00702 computes the treewidth of a planar $n$-vertex graph in time
$2^{O(\sqrt n\log\log n)}$, improving $2^{O(\sqrt n\log n)}$. The mechanism is a
polynomial bound on strictly decreasing chains of *signatures* (Bodlaender–Kloks
typical-sequence characteristics) arising from *corridors* bounded by short nooses,
which caps the number of candidate potential maximal cliques to enumerate. The
question for us: does this sharpen either the witness-size bounds of the
bounded-pathwidth compiler form of the box reductions, or the treewidth of the box
encoding graphs?

We show the answer is **no on both sides**, for a clean structural reason, and we
locate exactly why.

## 1. The two graph families attached to a box reduction

A box $B$-system instance comes with two different graphs.

* **Compiler chain-form graph $P_\Phi$.** The uniform-target compiler emits each
  instance as a *two-term $\pm1$ bounded-pathwidth chain* system: a sequence of
  constant-width constraint blocks laid along a path, each sharing $O(1)$ variables
  with the next. Its primal/Gaifman graph is a *path of bounded-size bags*, so
  $\mathrm{pw}(P_\Phi)=O(1)$ and $\mathrm{tw}(P_\Phi)=O(1)$ by construction.
* **Hardness encoding graph $G_\Phi$.** The NP-hardness of the box families is
  inherited from an arbitrary $3$-CNF through the conflict/incidence graph (Karp
  gadget, lex-leader, box tensor-isomorphism). This graph is only as structured as
  the input $3$-CNF, which may be arbitrary.

## 2. Nothing to speed up on the compiler side

**Proposition 1.** On the chain-form graph $P_\Phi$, treewidth is known to be $O(1)$
*a priori* (no computation needed), and every bounded-treewidth dynamic program over
it already runs in linear time with tables of size $2^{O(\mathrm{tw})}=O(1)$. The
typical-sequence / signature machinery the input paper refines is the tool that
bounds these tables; at constant width its bound is already constant, so the planar
refinement of that bound changes nothing.

*Proof.* A path decomposition of width $w=O(1)$ is produced together with the
instance, so the input to any treewidth or DP routine is a decomposition of known
constant width; there is no treewidth to compute and the Bodlaender–Kloks tables have
size bounded by a function of $w$ alone. The paper's contribution is a smaller bound
on the *number of candidate signatures* when treewidth is $\Theta(\sqrt n)$ and
planar; for constant $w$ this quantity is already $O(1)$. $\qquad\blacksquare$

So the witness-size bound of the compiler form — polynomial in the number of
constant-width blocks — is governed by the length of the chain, not by any
signature-chain bound that the paper improves.

## 3. The planar algorithm does not apply on the hardness side

**Proposition 2.** For infinitely many instances the hardness encoding graph
$G_\Phi$ is non-planar with $\mathrm{tw}(G_\Phi)=\Theta(n)$; hence the planar
treewidth algorithm (and its $2^{O(\sqrt n\log\log n)}$ bound) does not apply to
$G_\Phi$, and no planarity-restricted PMC enumeration is available.

*Proof.* Take the input $3$-CNFs to be the incidence formulas of a family of
bounded-degree expanders (standard: such $3$-CNFs exist with $m=\Theta(n)$). The Karp
conflict graph of an expander $3$-CNF has treewidth $\Theta(n)$: its clause-variable
incidence structure contains the expander as a topological minor, and expanders have
treewidth $\Theta(n)$. A graph of treewidth $\Theta(n)$ on $n$ vertices is non-planar
for large $n$ (planar graphs have treewidth $O(\sqrt n)$); concretely it contains
$K_{3,3}$ or $K_5$ minors. The input paper enumerates candidate PMCs *because* planar
graphs have treewidth $O(\sqrt n)$; neither the $O(\sqrt n)$ treewidth bound nor the
noose/corridor structure exists here. $\qquad\blacksquare$

## 4. Verdict

The box reductions live at the two extremes the planar-treewidth result does **not**
address: a constant-pathwidth chain form (treewidth known, DP already linear, no
signature chain to shorten) and a non-planar $\Theta(n)$-treewidth hardness graph
(the planar PMC enumeration inapplicable). The improved signature-chain bound of
2612.00702 is planarity-specific (it counts radial paths across short nooses) and
sharpens neither. This is a negative crossover, recorded so the planar bound is not
mistaken for a handle on the box encodings.

**What would change the verdict.** A transfer would need box instances whose
*encoding* graph is simultaneously (i) planar and (ii) of treewidth $\Theta(\sqrt n)$
— i.e. a planar family of box reductions. We know of none; the box hardness
constructions are intrinsically non-planar (arbitrary $3$-CNF), and the tractable
planar case of the underlying matroid/geometry problems tends to collapse the
hardness (cf. the degree-two line-scheme island). Whether a *planar* NP-hard box
family exists is left open.
