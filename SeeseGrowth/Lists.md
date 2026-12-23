# When ambiguous marker lists suffice at varying logical depths

The [prefix theorem](Prefixes.md) uses a fixed logical description. This argument also applies to descriptions that become more complicated at successive scales. Its conclusion at varying depths concerns absence of computable bounds.

For a finite graph $G$ take a terminal set of size $n$ and a supplied ternary test $R(m,x,y)$ accepting unordered pairs of distinct terminals at a marker vertex $m$. Use a symmetric test or explicitly symmetrize it. Take any $e$ distinct target pairs, each assigned a marker accepting it. At each such marker at most $a$ **other** accepted pairs meet the assigned pair. There is no bound on disjoint alternatives, and markers need not be distinct.

**Lemma.** If $n\ge 8(a+1)$, unary advice and a fixed construction using $R$ yield a graph with individually selectable edges and edge-to-vertex ratio at least
$$
 D=\frac{e}{16n^{3/2}\sqrt{a+1}}.
$$
In particular a fixed test suffices for universality when a positive fraction of all pairs occur and $a=o(n)$ on arbitrarily large instances.

Choose $s=\lfloor n/(4(a+1))\rfloor$ terminals uniformly without replacement. Conditional on both endpoints of a target pair being chosen, the probability of retaining an incident alternative at its assigned marker is at most $a(s-2)/(n-2)\le 1/4$. Use for each marker only the **isolated edges** in its accepted graph on the sample, meaning edges whose two endpoints both have degree one. These form a matching. Some sample has at least
$$
 \frac{3e}{4}\frac{s(s-1)}{n(n-1)}
 \ \ge\ \frac{3e s^2}{8n^2}
$$
target pairs isolated in their assigned matching.

Within this fixed sample choose each terminal independently with probability $p=s^{-1/2}$. Keep a pair if its assigned matching has exactly that edge left. Conditional on retaining the pair, the probability of some other surviving edge of that matching is at most $sp^2/2=1/2$. The expected number of kept pairs is at least $3es/(16n^2)$ and the expected size of the selection is $\sqrt{s}$. Hence a nonempty selection has ratio at least $3e\sqrt{s}/(16n^2)$. Since $s\ge n/(8(a+1))$, this proves the claimed order of magnitude with the conservative constant $1/16$.

Mark both samples. Isolation refers to the first sample and matching uniqueness to the second. Mark witnesses for just the desired subset of kept pairs. Each marked witness selects a unique pair, so the construction reads any subset without access to the original assignment. The [selectable density argument](Prefixes.md) realizes all graphs on $t$ vertices whenever the ratio is at least $2^{t-2}$.

## Nonuniform consequence

Allow $R$ to vary over formulas on the original graph with rank at most $d$, at most $d$ unary parameters and the three point variables. Let $D_{\mathcal C}(d)$ be the supremum of the displayed density guarantee over the class and all such choices satisfying the size hypothesis. Take zero for the empty supremum.

**Theorem.** If $D_{\mathcal C}(d)$ has no computable upper bound, neither $R_{\mathcal C}$ nor $W_{\mathcal C}$ of [the growth theorem](Tower.md) has a computable upper bound. In particular the common ordinary MSO theory of $\mathcal C$ is undecidable. This conclusion does not require one fixed test to work at all depths.

Suppose a size majorant exists. Pass to a decidable envelope containing $\mathcal C$ as in [the escape theorem](Escape.md). At given $d$ an effective finite list of formulas represents all the tests up to equivalence, by taking disjunctions of the finite characteristic types with the parameters named. For each such test use the fixed interpretation from the lemma followed by the selectable clique-minor construction. Wrong guesses may be made to return only simple finite graphs by symmetrizing and discarding loops.

For each interpretation search by increasing $t$ for a finite graph on $t$ vertices that it cannot output on the envelope. Each query is decidable by backward translation of a sentence specifying the precise graph, existentially quantifying the unary advice. This search terminates. Otherwise the envelope is universal, which contradicts its decidability by [the tower bound](Tower.md) and [reflection](Escape.md). The maximum of all the first missing sizes gives an effective exponential bound on density by the lemma and the clique-minor argument. This is a computable majorant, a contradiction. The width conclusion follows by pumping.

Thus for Seese it suffices to force this noncomputable growth of the available densities on every unbounded-width class. The result here is the conversion from list quality to logical growth. The supply of lists in unrestricted graphs remains open.
