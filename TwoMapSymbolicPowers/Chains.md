# A weighted chain lemma with two endpoint bounds

The following argument is purely a min–max proof. We use it for antidiagonals of a generic matrix.

Let $E$ be a finite poset. Give each element $v$ a nonnegative integral multiplicity $a_v$ and two integral labels $L_v,U_v$. Assume both labels are weakly increasing along the order and $L_v\le U_v$. An element can be kept if we give it one integer in its interval, strictly increasing on comparable kept elements. Keeping it saves its whole multiplicity. For a nonempty strict chain $C$ set

```math
 b(C)=U_{\max C}-L_{\min C}+1,\qquad
 w(C)=(|C|-b(C))_+.
```


**Claim.** The least total multiplicity deleted to permit such a labeling equals

```math
 \max\left\{\sum_C m_C w(C): m_C\in\mathbb N,\quad
 \sum_{C\ni v}m_C\le a_v\text{ for each }v\right\}.
```

Here zero multiplicities are allowed. Equivalently the retained support must contain no chain with positive excess.

## Feasibility

Every retained chain fits in its endpoint interval. Conversely, in order from small to large assign each kept vertex the earliest permissible label after all its kept predecessors. The label at $v$ is the maximum of $L_{\min C}+|C|-1$ over retained chains ending at $v$, by induction on the order. Thus all upper bounds hold when all chain tests pass.

## Integrality and equality

Use two nodes $v^-,v^+$ per element and a root with potential zero. Arcs impose lower bounds on potential differences (head minus tail). Include the following:

* Root to $v^-$ has bound $L_v-1$ and $v^+$ to root has bound $-U_v$.
* $v^+$ to $u^-$ has bound zero for $v<u$.
* $v^-$ to $v^+$ has two parallel arcs. One bound is zero and the other is $1-z_v$, with $z_v\ge0$.

Minimize $\sum a_v z_v$. This system is feasible by taking all $z_v=1$ and using monotonicity. The potential matrix is a directed incidence matrix with one column removed, up to transposition and sign. Appending the private slack columns $z_v$ and unit rows preserves total unimodularity. The potential variables are bounded by the root arcs and zero arcs. One may take an integral optimal vertex, and truncate each integral $z_v$ at one using the parallel zero arc. With $z_v=0$ the final potential gives a kept label. Conversely at binary $z$ a root-to-root simple cycle is a chain and its total bound is at most the number of kept elements on it minus its endpoint capacity. If any are kept, their own endpoint interval is contained in the larger interval by monotonicity. If none are kept the bound is nonpositive. Thus no positive cycle exists for any feasible kept set, so longest path potentials from the root satisfy all bounds.

The dual maximizes total arc bound at $z=0$ over nonnegative circulations, with capacity $a_v$ only on the unit-bound parallel arc. This follows by taking free potential variables and the nonnegative $z_v$ in linear programming duality. It has an integral optimum by the incidence matrix with unit capacity rows. Delete zero or negative profit cycles in a decomposition of this circulation. A remaining cycle visits the root exactly once because the other arcs are acyclic. Remove from its chain all vertices traversed on the zero parallel arc. At least one unit arc remains, and the endpoint interval can only shrink. The resulting chain has excess at least the cycle profit and consumes precisely the same capacities. Conversely every positive-excess chain uses just its own unit arcs and gives such a cycle. Strong duality proves the claim.

## Why the endpoint convention matters

The lower endpoint is at the first vertex and the upper at the last. A long chain may pass through a region where neither of two separate rank bounds applies. Charging a single smaller bound for that entire chain would overstate the vanishing order. The zero parallel arcs also matter: deleting a vertex costs its multiplicity once, even when many different chains pass through it.
