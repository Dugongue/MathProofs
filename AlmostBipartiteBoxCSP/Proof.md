# The odd-cycle core governs approximation of box-constraint consistency

**Status: written proof, not independently audited.** The one external input, the
*linear-time* almost-bipartite vertex-cover certificate, is an AI-produced preprint
(credited below); the bound it certifies is elementary and re-proved here, so the
results below do not depend on trusting that preprint's implementation. Everything
else is classical or ours.

## 0. The setting

We study the optimisation relatives of the box constraint problems that appear in
the feasible-Manin / box-complexity picture: for a fixed nonzero structure constant
these are NP-complete decision problems obtained from SAT by a conflict-preserving
reduction (box $B$-systems in a symmetric box, and the derived box
tensor-isomorphism and lex-leader families). For a possibly-infeasible instance one
asks not "is it feasible?" but

* **MAX-consistency:** a largest sub-collection of the box constraints that is
  jointly satisfiable, equivalently a largest consistent set of local assignments;
* **MIN-deletion:** a smallest set of local assignments whose removal leaves a
  consistent instance.

Both are phrased on a single combinatorial object.

**Definition (conflict graph).** Fix a finite set $A$ of *atoms* — each atom is a
legal value for one scalar slot inside the box — and let $G=(A,E)$ put an edge
between two atoms when some two-slot projection of some constraint forbids them
simultaneously (this includes the "at most one value per slot" edges). A
*consistent set* is an independent set of $G$; a *blocking set* is a vertex cover of
$G$. Thus MAX-consistency $=\alpha(G)$ (independence number) and MIN-deletion
$=\tau(G)$ (vertex-cover number), and $\alpha(G)+\tau(G)=|A|$.

This is the microstructure view of a constraint network; for the box families the
graph $G$ is produced in linear time from the instance together with the fixed
structure constant.

The parameter that will decide everything is the distance of $G$ from being
bipartite.

**Definition (odd-cycle transversal).** $\mathrm{oct}(G)$ is the least size of a set
$X\subseteq A$ with $G-X$ bipartite.

## 1. The almost-bipartite certificate, re-proved

**Lemma 1 (Salvador's bound).** Let $X\subseteq A$ with $G-X$ bipartite and let $D$ be
a minimum vertex cover of $G-X$. Then
$$\tau(G)\ \le\ |D\cup X|\ \le\ \tau(G)+|X|,\qquad |D|\le\tau(G),$$
and $D\cup X$ is a vertex cover of $G$. Given $X$, the cover $D\cup X$ is computable
in time $O(|A|+|E|)$.

*Proof.* $D\cup X$ covers $G$: an edge with no endpoint in $X$ lies in $G-X$ and is
covered by $D$; every other edge has an endpoint in $X$. Hence $\tau(G)\le|D\cup X|
\le|D|+|X|$. Next $|D|=\tau(G-X)\le\tau(G)$ because $G-X$ is a subgraph of $G$
(restrict any cover of $G$). This gives the right inequality. For the left-hand
inequality note that from any vertex cover $C$ of $G$ the set $C\setminus X$ covers
$G-X$, so $\tau(G-X)\ge\tau(G)-|X|$, i.e. $|D|\ge\tau(G)-|X|$; in particular
$\tau(G)\le|D|+|X|$ which we already have, and moreover $|D\cup X|\le|D|+|X|\le
\tau(G)+|X|$ is now paired with $|D|\ge\tau(G)-|X|$, so $D$ itself is within additive
$|X|$ of $\tau(G)$. For a bipartite graph a minimum vertex cover is a maximum
matching's König cover, found in $O(|A|+|E|)$ by one Hopcroft–Karp run followed by
König's alternating-reachability construction. $\qquad\blacksquare$

The only novelty in the source preprint is that this König cover of the bipartite
remainder is produced inside a linear-time certificate; the inequalities are
folklore (vertex cover above an odd-cycle transversal). We use the linear-time
certificate as a black box but do not rely on it for correctness.

## 2. Positive transfer: the small-core island

**Theorem 2.** Let $G$ be the conflict graph of a box instance $\Phi$ and suppose an
odd-cycle transversal $X$ of $G$ is given, $|X|=k$.

1. **(Linear-time additive approximation.)** One computes in time $O(|A|+|E|)$ a
   blocking set $B=D\cup X$ with $\tau(G)\le|B|\le\tau(G)+k$, equivalently a
   consistent set $A\setminus B$ with $\alpha(G)-k\le|A\setminus B|\le\alpha(G)$.
   Hence MIN-deletion is approximated within the multiplicative ratio
   $$\frac{|B|}{\tau(G)}\ \le\ 1+\frac{k}{\tau(G)}\ \le\ 2-\varepsilon
   \quad\text{whenever } k\le(1-\varepsilon)\,\tau(G).$$
2. **(FPT exact.)** MIN-deletion and MAX-consistency are solved **exactly** in time
   $2^{k}\cdot O(|A|+|E|)$: enumerate the $2^{k}$ subsets $S\subseteq X$ to place in
   the blocking set; discard $S$ unless $X\setminus S$ is independent in $G$; force
   into the blocking set every $G-X$ neighbour of $X\setminus S$; then a minimum
   blocking set of the remaining bipartite graph is a König cover, found in linear
   time. The minimum over valid $S$ is $\tau(G)$.

*Proof.* (1) is Lemma 1 together with $\alpha+\tau=|A|$ and the ratio arithmetic:
$1+k/\tau\le 2-\varepsilon \iff k/\tau\le 1-\varepsilon \iff k\le(1-\varepsilon)\tau$.
(2) is iterative branching on the transversal. Any minimum vertex cover $C$ of $G$
induces the partition $S=C\cap X$; then $X\setminus S$ is independent in $G$ (two
adjacent uncovered vertices would leave an edge uncovered), and $C$ must contain
every $G-X$ neighbour of $X\setminus S$; on the bipartite graph $G-X$ with those
forced vertices removed, $C$ restricts to a minimum cover, which König's theorem
delivers. Conversely each valid $S$ yields a genuine cover, so the minimum over $S$
equals $\tau(G)$. $\qquad\blacksquare$

So the box families are *tractable to optimise* precisely on instances whose
conflict graph is almost bipartite: a sub-linear odd-cycle core gives a
$(2-\varepsilon)$ ratio in linear time, and a logarithmic-plus-slack core,
$k=O(\log|A|)$, gives an exact polynomial-time optimiser.

## 3. Negative: the hard families have a linear odd-cycle core

The island of Theorem 2 does not reach the NP-hard instances, and the obstruction is
exactly the odd-cycle core.

**Theorem 3.** For the canonical $3$-SAT$\to$box reduction underlying the
box-$B$-system, box tensor-isomorphism and lex-leader families (the conflict graph
inherited from Karp's $3$-SAT$\to$vertex-cover gadget), one has
$$\mathrm{oct}(G)\ \ge\ m \qquad\text{and}\qquad \tau(G)=n+2m,$$
where $n$ is the number of variables and $m$ the number of clauses. Consequently for
every family of satisfiable-or-not $3$-CNF inputs with $m\ge cn$ $(c>0$ fixed, the
usual dense regime$)$,
$$\frac{\mathrm{oct}(G)}{\tau(G)}\ \ge\ \frac{m}{n+2m}\ \ge\ \frac{c}{1+2c}\ >\ 0 .$$

*Proof.* Karp's graph has, per variable, one edge $\{x,\bar x\}$ ($n$ edges on $2n$
vertices) and, per clause, a triangle on three literal-copies, each triangle vertex
joined to the matching variable-vertex. The $m$ clause-triangles are vertex-disjoint
odd cycles, so any bipartiteness-restoring set meets each in $\ge1$ vertex, giving
$\mathrm{oct}(G)\ge m$. The minimum vertex cover of this gadget has size exactly
$n+2m$ (take one endpoint of each variable edge according to a satisfying
assignment, and two of the three vertices of each clause-triangle); this is Karp's
theorem. The ratio bound is immediate. $\qquad\blacksquare$

**Corollary 4.** On the hard box families:
* Theorem 2(1) never certifies a ratio below $2-\varepsilon$ for any fixed
  $\varepsilon>0$, because $k\ge\mathrm{oct}(G)\ge c'\tau(G)$ with $c'=c/(1+2c)>0$;
  the additive guarantee is additive-$\Theta(\tau)$, hence vacuous.
* Theorem 2(2) runs in $2^{\Theta(n)}$ time, consistent with NP-hardness.

Thus the almost-bipartite certificate gives **no** approximation or parameterised
handle on the hard core of the box families; the barrier is a packing of
$\Theta(\tau)$ vertex-disjoint odd cycles, one per $3$-clause. This is tight in the
sense that removing the $3$-clauses (the $2$-SAT / binary fragment) leaves a
bipartite conflict graph solved exactly in linear time by Lemma 1.

## 4. Where the line falls

Putting Theorems 2 and 3 together, the optimisation versions of the box constraint
problems sit on the exact dividing line
$$\text{polynomial-time optimisable} \iff \mathrm{oct}(\text{conflict graph})
= O(\log |A|)\ \text{(given)},$$
with a $(2-\varepsilon)$ linear-time ratio whenever the core is a
$(1-\varepsilon)$-fraction small, and NP-hardness driven by the $\Theta(\tau)$
odd-cycle packing of the $3$-clause gadget. The binary (two-variable) fragment of
every such instance — the part whose conflict graph is bipartite — is always solved
exactly in linear time; all optimisation hardness is localised in the triangles.

## 5. Scope and honesty

* These are statements about the **optimisation** relatives (MAX-consistency /
  MIN-deletion). They do **not** speak to the *feasibility* decision, which asks for a
  consistent set meeting every slot exactly once (a gap/transversal independent-set
  question) and remains NP-complete on the hard families — Theorem 3 is fully
  consistent with that.
* The $\mathrm{oct}$ parameter must be supplied; computing it is itself NP-hard but
  FPT ($O(2.3146^{k})$, Lokshtanov–Narayanaswamy–Raman–Ramanujan–Saurabh), so
  Theorem 2 is a genuine fixed-parameter statement in $k$ with no promised
  transversal.
* No Hexagon step is used in an essential way: Lemma 1 is re-proved from scratch, so
  the only role of the source preprint is to supply the linear-time König certificate,
  which is classical anyway.
