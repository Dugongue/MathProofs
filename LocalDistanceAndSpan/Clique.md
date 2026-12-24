# A lower bound for every placement of one-direction edges

Use $v$ graph vertices, $n=\binom v2$ input bits and the predicate of containing a clique of size $\lfloor v/2\rfloor$. Let $E$ be any set of $p$ edges on which only the positive literal is allowed, and allow both literals elsewhere. Use [the local fit and sample size of Theorem 1](README.md).

Write $t$ for the number of vertices incident to $E$. We first exhibit a subcube easy for ordinary circuits. Section 2 obtains a sharp bound over all subcubes with variable edges in $E$, and a comparison for the whole clique function.

## 1. A subcube with a small monotone circuit

**Theorem 2.** For some absolute $c>0$, there is a subcube obtained by fixing graph bits, with all varying bits in $E$, on which the following hold for all sufficiently large $t$.

* A real span program respecting these labels requires size at least $\exp(c t^{1/14}\log t)$.
* If rank budget $r$ passes every sample test on this subcube at error $1/(r+n+1-k)$, then $\log(n+r+2)+k=\Omega(t^{1/14}\log t)$.
* On the very same subcube a polynomial-size monotone Boolean circuit suffices. The ordinary shifted Hamming table has an exact global nonnegative fit with polynomial rank and polynomially many bits per coefficient when the products need not name a differing bit.

In particular, at polynomial rank and $k=O(\log n)$, $t\ge(\log v)^{14}$ suffices and thus even $p\ge(\log v)^{28}$ arbitrarily positioned one-direction edges force failure on some polynomial-sized opposite sample for all sufficiently large $v$. The remaining edges may permit both directions. The set $E$ is fixed **before** the sample. The witness can depend on $E$ and the budget.

**Proof.**

We use Theorem III.6 of [Robere, Pitassi, Rossman and Cook, *Exponential Lower Bounds for Monotone Span Programs*](https://www.cs.toronto.edu/~toni/Papers/rprc-span.pdf). Their lifted pyramid generation function with $N$ legal triple bits requires real monotone span program size at least
$$
2^{\Omega(N^{1/14}\log N)}.
$$
Here the pyramid of height $h$ has $m=\Theta(h^2)$ nodes and each node has $2m^2$ copies. There are $\Theta(m)$ two-parent rules, each with $(2m^2)^3$ choices, and the source and sink rules do not change the order. Thus $N=\Theta(h^{14})$. In particular we can choose $N$ below any sufficiently large prescribed cap and within a constant factor of it.

The same function has a monotone Boolean circuit with $O(N)$ binary gates. At each copy take the OR of the terms for its incoming triples. Each term conjoins the corresponding bit and the two antecedent values, starting at the distinguished source. The underlying order is acyclic and the target is reached exactly when generated. Each triple costs a bounded number of gates including its share of the OR.

**Placing the variables.** Independently color each incident vertex anchor or leaf with equal chances. Each vertex has probability at least $1/4$ of being a leaf with an anchor neighbor in $E$, by considering just one neighbor. Some coloring therefore supplies at least $t/4$ such leaves. Choose $N=\Theta(t)$ sufficiently small to use $N$ of them and to fit the linear construction below into $v/2$ vertices, possible since $t\le v$. For each chosen leaf select one incident edge in $E$ from an anchor. Anchors can be reused.

We show how to put any linear-size monotone circuit $g$ of these $N$ variables into the clique predicate on this subcube, using each input edge once. Use only the anchors of selected edges.

1. Make a singleton part for each anchor. For each input make a two-vertex part declaring its guessed bit $w_i$ to be zero or one. Use its leaf for the value one. The edge between that leaf and its anchor is the corresponding varying bit $x_i$.
2. For each gate make one part whose options are all consistent assignments of bits to its input and output wires satisfying its gate table. Require the output gate to have value one. Each gate needs at most four options. Use a final identity gate if necessary.
3. Within parts put no edges. Between different parts, connect exactly the options agreeing on all wire names they share, except that the designated anchor edges retain their input values. Anchors name no wires.

A clique taking one option per part is therefore equivalent to a consistent evaluation with $w\le x$ and $g(w)=1$. By monotonicity this is equivalent to $g(x)=1$. If there are $a$ parts using $b$ vertices, add $\lfloor v/2\rfloor-a$ singleton parts adjacent to each other and all previous options. There is room since $b\le v/2$. Leave unused vertices isolated. The required clique must take one option per part. This specifies a genuine subcube, with no duplicated or complemented variable.

Restricting a span program to fixed literals discards always unavailable vectors and quotients out the span of always available ones. The target remains nonzero in the quotient because the function takes both values. The surviving variable labels are positive. Applying the quoted lower bound gives the first assertion. The proof of Theorem 1 produces size polynomial in $n,r,2^k$ at a single length whenever all the specified samples pass. Taking logarithms proves the second assertion.

**The ordinary fit.** For clarity, write $\Delta_a$ for the mismatch of a wire at two inputs. Each binary gate with inputs $a,b$ and output $d$ gives a nonnegative matrix $\Delta_a+\Delta_b-\Delta_d$ of at most four row types. Repeated inputs cover unary gates. Weight gate $i$ by $4^{-i}$ in topological order, assigning weight one to inputs. At each nonoutput wire add its mismatch multiplied by its own weight less the sum of downstream gate weights for its immediate uses, with multiplicity. This is nonnegative by $2\sum_{j>i}4^{-j}<4^{-i}$. Fixed input bits have zero mismatch. All intermediate terms cancel to give Hamming distance minus $4^{-s}$ on opposite pairs for $s$ gates. Each row type gives a nonnegative product, and each mismatch uses at most two. This proves the third assertion.

The same construction even has an exact small fit for the **directed** distance if the support condition is lifted. Replace each mismatch by the indicator that its wire rises from zero to one. A monotone gate cannot rise without a rising predecessor, so the identical nonnegativity and cancellation proof works. All variable inputs here are one-direction bits. Thus imposing support alone can change the answer even with the directed table held fixed.

The result gives a lower bound on a representation of CLIQUE and simultaneously exhibits why it cannot be transferred just by changing coordinates in an ordinary fit. It leaves unrestricted circuit size open.

## 2. An exact order of growth in the number of incident vertices

Let $S(E)$ denote the minimum real span program size for the whole predicate under the specified directions and $S(\varnothing)$ its unrestricted real span program size. For each subcube formed by fixing all edges outside $E$ and possibly some inside it, charge the minimum size of a monotone span program on its varying bits. Let $W(E)$ be the maximum such cost, counting a constant function at cost one.

**Theorem 4.** Uniformly over the placements of $E$, for sufficiently large $t$,
$$
\log W(E)=\Theta(t),\qquad
\log S(E)=\Theta\big(t+\log S(\varnothing)\big).
$$
Consequently the local tests of Theorem 1 pass at polynomial rank on **every** such subcube if and only if $t=O(\log v)$. On the whole predicate they pass at polynomial rank if and only if both $t=O(\log v)$ and unrestricted real span programs for this predicate have polynomial size.

**Lower bound.** We use the construction in Theorem 4 and Lemma 5 of [Pitassi and Robere, *Strongly Exponential Lower Bounds for Monotone Computation*](https://www.cs.toronto.edu/~toni/Papers/rp-stoc17.pdf). Specifically, their function $\mathrm{SAT}_{X,H}$ for a fixed finite domain and bounded constraint arity has one bit per constraint and local tuple. The bit declares that tuple available. The question is whether one can choose one available tuple at every constraint with matching values on shared variables. For $N$ such bits the real monotone span program lower bound is $2^{\Omega(N)}$. The construction has a constant number of bits per vertex of the underlying fixed-degree graph, so sizes can be chosen below a given large cap and within a constant factor of it.

Use the anchor and leaf placement of Section 1 with $N=\Theta(t)$, small enough that $2N\le v/2$. Make each used anchor a singleton part. For each constraint make one part with its tuple options as vertices, using exactly one selected leaf per option. Its designated edge to its anchor carries its availability bit. Put no edges within parts. Connect different tuple parts precisely for consistent options. All other edges between parts are present except for the designated variable edges. Pad by singleton parts and isolated vertices as before. The clique predicate now equals precisely the tuple predicate on a subcube. Each input occurs once and all varying labels are positive. Hence
$$
S(E)\ge W(E)\ge 2^{\Omega(t)}
$$
by restriction. Also $S(E)\ge S(\varnothing)$ by inclusion of the label lists. This argument does not assert the monotone Boolean circuit upper bound of Section 1 on this second subcube.

**Upper bound.** Let $T$ be the endpoint set of $E$. For each $U\subseteq T$, replace the bits of $E$ by the pattern $b_U$ that is one exactly on edges internal to $U$. For a graph $x$ let $x[U]$ be this modified graph. Writing $f$ for the clique predicate gives the identity
$$
f(x)=\bigvee_{U\subseteq T}
\left(f(x[U])\ \land\ \bigwedge_{e\in E,\ e\subseteq U} x_e\right).
$$
An accepting term has $x[U]\le x$. Conversely take $U$ to be the intersection of a witnessing clique with $T$. All required edges survive and the conjunction holds.

On a subcube as above each $f(x[U])$ is constant and the conjunction simplifies to a monotone test on the varying edges. On the whole cube use a restricted copy of an optimal unrestricted program for each $f(x[U])$. It uses no literals in $E$. Conjunction costs the sum of sizes by keeping the programs in separate summands and taking the sum of the targets. Disjunction uses the shared-target construction of Theorem 1. Simplify any constants first. We obtain
$$
W(E)\le 2^t(1+p),\qquad
S(E)\le 2^t(1+p+S(\varnothing)).
$$
Since $p\le\binom t2$, the claimed orders follow. The single-length conversions of Theorem 1 give the polynomial conclusions with uniform polynomial budgets, even when the subcube is chosen anew at each length. In particular passing all sample tests on the whole cube implies
$$
t=O\big(\log(n+r+2)+k\big).
$$
The unrestricted quantity here is still **span program** size. Its identification with unrestricted Boolean circuit size is not used or asserted.
