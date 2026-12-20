# From a launch classifier to an engine

## Extracting the grade from finite menus

In [the launch family](Classification.md) the recovered prefix is a word over E and A for existential and universal quantification. Use the empty word for ground evaluation. Merge runs of identical letters to obtain block depth and starting polarity. These measurements classify whole input families. The cost of deciding any particular instance does not follow from its prefix alone.

Give each item in a finite menu a monotone set of enabling inventories in $\mathbb N^d$, specified by its minimal vectors. An item grants all launches of one fixed block pattern with unbounded block widths. One may also allow the full unrestricted family. For each inventory ask the distance question with membership in the union of the enabled languages. Test every item's permission on the decoded pattern, with no menu index embedded in the launch.

**Theorem.** The following rule gives exact completeness classifications for each fixed inventory.

* Unrestricted permission gives PSPACE-completeness.
* If only ground inputs are allowed, evaluation is in P.
* Otherwise take the largest enabled positive depth $j$. If it has one polarity, its class is complete for the union. If it has both polarities, the union is complete for the tagged sum of a $\Sigma_j^P$-complete and a $\Pi_j^P$-complete language.

Here completeness for a tagged sum means equivalence under polynomial many-one reductions. To see this, recognize the pattern first. Lower depths embed in either higher polarity by adding vacuous blocks. Route each allowed pattern to its corresponding complete problem, sending malformed or disabled launches to a fixed no instance. Conversely use the grammar to produce the requested starting polarity with exactly the enabled block count. Disjoint decoded patterns preserve each yes and no. The same proof gives a uniform compiler when a target menu supplies the required polarities or higher depths at every stock. The proof makes no claim that a missing permission rules out every conceivable reduction between classes.

For each pattern the activation frontier for syntactic availability is the minimal union of the enabling lists granting it. Shared conjunction takes minimal pairwise coordinate maxima, independent consumption takes minimal pairwise sums, and alternatives take minimal union. These follow by choosing the two required witnesses. For source list $F$ and desired list $G$, an additional uniform stock $z$ supplies the desired permission exactly when
$$
 z\in\bigcap_{g\in G}\uparrow\{(f-g)_+ : f\in F\}.
$$
Testing the minimal obligations proves necessity and upward closure proves sufficiency. Intersect across all requested permissions to minimize any monotone cost by finite enumeration of minimal reserves.

## A tensor implementation of the menu

Each upward stock predicate can be tested by a static family of placed equality tensors. For a finite minimal list, failure is a finite union of downward boxes. Indeed choose for each minimal recipe one coordinate that fails it and intersect those coordinate bounds. For a box with finite bounds $b_i$ on coordinates in $I$, form a direct sum of equalities of sizes
$$
 2^{M(L-b_i+x_i)},\quad i\in I,
$$
where $L$ dominates every finite bound and $2^M>d$. The rank of the sum is below $2^{M(L+1)}$ exactly inside the box. Connect these stages in series. The largest endpoint equality dimension is the minimum stage rank by a cut and by routing matching basis labels at internal sites. Handle constant predicates by fixed ranks. Stock specifies separate bundles, not copies of an unknown state.

This realizes every finite frontier of **permissions** using tensor operations. The program decoder supplies the other direction, taking a recognized launch to the specific permissions it needs. The tensor stage only tests eligibility. Actual prediction is still a separate computational problem. The angular-momentum tensor in [the controlled experiments](Controls.md) plays a different role, evaluating a bilinear interaction in the dynamics itself.

## What transfers to other systems

Let $C$ be a polynomial-time launch compiler for a class of quantified formulas into a decision observable with the correct truth value, with polynomially bounded source length in output length. If a polynomial-time measurement returns the prefix and random access to the word of (30)–(34) for the grammar above, and frame equivalence is polynomially checkable and preserves the answer, the same proof gives the entire hierarchy on its frame closure. The recovered lengths determine the syntax, leaf probes recover the atoms, and regeneration tests validity. No gravitational property enters this last step. The required forward and inverse maps are proved for the chosen Newtonian construction in the cited source and [the inverse chapter](Inverse.md), respectively. Qualitative chaos alone supplies neither map.
