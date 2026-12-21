# Uniform simulation under repeated use and deletion

Here is a consequence joining finite tensor representations, observable operations and the price theorem. The quantifiers distinguish a uniform simulation from a different optimal encoding for each environment. All bounds below concern mathematical constructions, with no assumption of a search oracle.

## 1. A common setting

Fix a finite family of environments, finite nonempty domains on common sorts and a clipping threshold $q\ge1$. A tensor symbol is an ordered list of sorts together with a nonnegative integer table in each environment. A diagram multiplies its factors, sums over private variables and clips at $q$. Variables may be shared, and an atom may repeat a variable. The diagram is the same in every environment. See [finite representation](Simulation.md) for definitions and the size bound.

Source symbols $R$ have budgets $u_R\in\mathbb N^d$. Each target atom and each newly bound variable has a finite list of possible prices in $\mathbb N^d$. These costs add. Optional permissions can enable particular entries in a list. Original variables are carried unchanged, and their common overhead on the two sides is accounted for outside the substitution.

On receiving one source atom the translator must replace it by a target diagram on the same boundary, with fresh private variables. The replacement must agree on every boundary assignment in every environment, even when the translator will only be asked about a particular closed expression. A repeated translator may choose its diagram from the symbol, the public setting and its current reserve state. It cannot inspect the environment or variable assignment. Each occurrence supplies the symbol budget. Output prices are paid on that occurrence, without borrowing against future inputs. The reserve must return to its allowed set.

A **priced implementation** includes all menu choices. Let $F_R$ be the finite list of bounded implementations given by Theorem 1 of [Simulation](Simulation.md), including all admitted atom and binder choices, and write $v(D)$ for the cost of an implementation $D$. Use the size bounds before deleting permissions. The compression in that theorem retains only a subset of occurrences and binders and can keep their original menu choices. It therefore reduces costs **and** preserves availability after any deletion. In particular a list containing only the cheapest implementations before deletion would be unsafe.

## 2. Representation theorem for a repeated translator

**Theorem 1.** Each of the following conditions is necessary and sufficient for all the others.

1. For each nonnegative price $p$ and source symbol $R$, some single target implementation, working in every environment, costs at most $p\cdot u_R$ in that price.
2. For every $R$ there are nonnegative integers $n_D$ over $F_R$, not all zero, such that
   $$
   \sum_D n_D v(D)\le \left(\sum_D n_D\right)u_R .
   $$
   At most $d+1$ distinct implementations are needed for each symbol.
3. A repeated translator with a finite reserve exists for all adaptive sequences of source atoms. Its menu can be fixed from the alphabet of bounded implementation costs, uniformly over all deletions that satisfy condition 1.
4. Arbitrary historical dependence and sublinear initial credit suffice for every finite horizon, with the same local correctness requirement.

The tests are effective for finite input data. With the libraries, settings and cap fixed, the resulting translator expands every source diagram by at most a constant factor in the number of symbols and variable occurrences, plus its original declarations.

**Proof.** The bounded list suffices in 1 by the simultaneous compression argument. An empty list fails all tests for a required symbol. For a nonempty list, separation identifies 1 with membership of $u_R$ in its upper convex hull. Carathéodory and rational linear feasibility give a rational combination of at most $d+1$ costs. Clearing denominators gives 2. Conversely multiply the inequality by any price and choose a term no more expensive than the average.

For each symbol use the upward test that at least one affordable diagram implements it. The [common-reserve theorem](Representation.md) gives 3 and 4 and the converse on bounded lists. To see that unbounded diagrams do not help in 4, compress each as it is selected and discard the saved credit. The same proof applies to every sublibrary using the original alphabet.

Choose a fixed enumeration of occurrences independent of hidden variables, and fix all reserve transitions in advance as functions of public state and symbol. For any assignment to all old variables, the new private sums factor across occurrences. Clipping is a semiring homomorphism. Every factor after its private sum is the corresponding old factor. Summing over old private variables proves preservation on arbitrary wired diagrams. The finite tables of choices provide the asserted size bound. $\square$

One implementation can depend on price in 1. A physical translator never has to query a price. The price tests certify a strategy on ordinary integer stocks. Conversely the universal choice of reserve does not produce a single fixed replacement diagram per symbol.

For example take a single unary predicate with two implementations priced $(2,0)$ and $(0,2)$, the same Boolean table in both, and source price $(1,1)$. Use a Boolean domain and the indicator of zero so that no empty diagram suffices. No one replacement fits the source budget. Alternating the two implementations from reserve states $(1,0),(0,1)$ succeeds forever. In contrast, having a cheap implementation in each environment separately may be useless. Take two environments on the same domain with identical target tables and different source tables. Every fixed target diagram has identical tables in the two environments.

## 3. Exact removal and all installation slices

Let $P$ be a finite set of permissions. Assume an item requires every permission in its supporting subset. Choices of different supports are separate menu entries. Write $S(D)$ for the union required by $D$. For any installed set $I$ and price $p$ form

$$
 \mathcal H_{R,p}(I)=
 \{S(D):D\in F_R,\ S(D)\subseteq I,\ p\cdot v(D)\le p\cdot u_R\}.
$$

**Theorem 2.** All minimal deletions destroying repeated translation at $I$ are obtained by taking, separately for each $(R,p)$, the minimal hitting sets of $\mathcal H_{R,p}(I)$ and then minimizing their union as a list under inclusion. An empty hypergraph has the single minimal transversal $\varnothing$. An empty edge prevents every transversal. Only finitely many distinct hypergraphs need be examined.

**Proof.** Translation fails after deleting $Z\subseteq I$ if and only if some price and symbol have lost all their cheap implementations, exactly the stated hitting condition. Sign patterns of the finitely many forms $p\cdot(v(D)-u_R)$ give all hypergraphs, including boundary ties. $\square$

The condition that the required symbols and tests remain fixed matters. Deleting an observer can make a previously invalid implementation valid. In the finite term model of [Recovery](Recovery.md), first fix the inventory and recover the observational equivalences and the minimal work vectors for each correct table. Treat each complete term at the given input type as one implementation. Retain the recipe thresholds before specializing the inventory. On each of the finitely many clipped inventory regions use only the permitted terms passing all enabled tests, and apply the same convex-hull criterion to their minimal work vectors. This computes **all** successful regions for repeated service of these term requests, even when the successful regions are not upward closed in inventory. For this application a request pays for a complete term on supplied inputs. Duplicating an unevaluated subprogram instead needs the occurrence accounting in the term theorem.

## 4. Composition and complexity consequences

Suppose a first local translator goes from $X$ to $Y$ and a second from $Y$ to $Z$. Use common sorts, clipping, environments and units of cost. Treat binder creation as an additional item with its assigned cost, carried unchanged in the second translation, or explicitly require the second translation to pay for these declarations within that cost. If prices have alternatives, pass the selected price as part of the intermediate symbol.

A step of the first translator spends a vector $v$ on intermediate items with
$u+k\ge v+k'$. Feed those items to the second translator in order. Summing its inequalities cancels intermediate reserve states to give $v+l\ge w+l'$. Hence

$$
 u+k+l\ge w+k'+l'.
$$

Use a pair of states, or the Minkowski sum of menus with a fixed decomposition at each step when the translators are valid from every pair. Atomwise correctness composes by the factorization argument. The construction is effective and works on every prefix of a stream. Mutually translating libraries are thus equivalent for these local simulations. This is a preorder before identifying mutual simulations.

On Boolean primitives, cap one preserves feasibility. At cap two an atom of value one must have exactly one private lift, and zero must have none. It follows by multiplying the unique choices for each original assignment that the **unclipped** number of solutions is preserved on all finite diagrams. Consequently mutual simulation transfers decision and exact counting classifications under the corresponding reductions, for the fixed public setting, ordinary explicit encodings and the same treatment of original variables. For finite quantifier games with a conjunction of Boolean atoms and a last existential block, put all new witnesses in that block. At every complete original play the matrix has the same truth value after that existential projection. Induction over the original prefix preserves truth without adding an alternation. A final universal block does not justify the same move without further argument.

These implications supply both directions when a comparison library has a known classification. They do not say every efficient reduction must be a local translator, or that failing a translator test proves a separation of time classes.
