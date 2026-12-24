# One structure for all finite types and a transfinite extension

Work in ZFC with full external semantics. Write $`H_\rho`$ for sets whose transitive closures, including the set itself, have size below $`\rho`$. Put $`\beth_0=\aleph_0`$, take power set cardinality at successors and suprema at limits. Let $`\theta`$ be the first fixed point of this normal function on ordinals.

**Theorem.** Start with three incomparable points. At successors take all downsets in inclusion order, embedding each old point as its principal ideal. Take direct limits at limits. Stop at the first uncountable limit stage whose order has as many elements as there are preceding stages, and take downsets once more. Each of the following theories admits effective translations in both directions with the first-order theory of this single pure order.

* First-order truth in $`(H_{\theta^+},\in)`$.
* Full second-order truth in $`(V_\theta,\in)`$.
* First-order truth in $`(V_{\theta+1},\in)`$.

There is also a single simple undirected graph with this property, even requiring connectedness and vertex transitivity. Every vertex has a neighborhood whose induced graph already has the same strength. Two other realizations use only the commutation of retractions with exactly two values, or only disjointness of weakly closed convex subsets of a Hilbert ball.

| Construction | What recovers arbitrary relations |
| --- | --- |
| [Three starting points](ThreePoints.md) | Meets with two markers in a direct limit |
| [A connected Cayley graph](Symmetry.md) | Compatibility of partitions inside a neighborhood |
| [A commutation graph](Commutation.md) | A change from one to two inputs in a containment test |
| [A Hilbert ball](Ball.md) | Intersections with open segments |

These are equivalences by translations of sentences. Where the interpretation first chooses a tuple of parameters, the tuple satisfies a fixed first-order test, exists, and every permitted choice works. One existential quantifier block around the entire translated sentence removes the parameters. No canonical identification between unrelated choices is required. The size of a structure can be large even when its language is tiny.

The interpretation of set theory in algebraic structures has classical precedents, including Shelah's work on endomorphisms and [Tolstykh's theorem on free group automorphisms](https://arxiv.org/abs/math/9712249). We give the particular constructions and reductions here without a priority claim.

## Common proof of the set-theoretic interpretation

Let $`\rho`$ be uncountable. Suppose that, in a single choice of coordinates, first-order formulas give domains of all sizes below $`\rho`$, each of size below $`\rho`$, all subsets of each domain, and every binary relation on a domain or between two domains. Subsets and relations may have many names and are read extensionally. It suffices to have a base of size $`\lambda`$ with all its subsets and binary relations when $`\rho=\lambda^+`$. A matched disjoint copy of the base suffices for binary relations if arbitrary relations between the two copies are available. The matching itself is just one such relation satisfying the bijection clauses.

Use a nonempty domain $`D`$, a relation $`E`$ on it and a root $`r`$. Regard $`uEv`$ as membership from child to parent. Require the following.

1. Every nonempty subset has an $`E`$-minimal element.
2. Distinct elements have distinct sets of children.
3. Every subset containing the root and closed under children is all of $`D`$.

All are first-order tests on the codes. The third test also defines the descendants of any vertex, including itself, by intersecting all such closed subsets containing that vertex. Well-founded recursion gives
```math
c(v)=\{c(u):uEv\}.
```
This map is injective. Induct on the rank of a common value of two vertices. Equality matches every child with a child of the same smaller value, hence by induction the very same child. Extensionality now identifies the vertices. The image is exactly the transitive closure of the singleton of the root value. Thus equality is rooted isomorphism, expressible using a cross relation. Membership is isomorphism with the restriction rooted at a child. Conversely transport the actual membership relation on the transitive closure of any singleton of hereditary size below $`\rho`$ to a domain. This proves the interpretation of $`H_\rho`$, including at singular $`\rho`$. With domains of all set sizes, each individual domain a set, the same proof interprets the universe formula by formula.

## What the height gives

Put $`\delta_0=\omega`$, $`\delta_{n+1}=\beth_{\delta_n}`$. Strict increase and continuity give $`\theta=\sup_{n<\omega}\delta_n`$ by comparison with every fixed point. This singular strong limit requires no large cardinal assumption. For every ordinal $`\alpha`$, the level $`V_{\omega+\alpha}`$ has cardinal $`\beth_\alpha`$ by induction. In particular $`|V_\theta|=\theta`$ and $`V_\theta=H_\theta`$. For the reverse inclusion in this last equality a well-founded relation on an infinite set of size $`\mu<\theta`$ has all ranks below $`\mu^+`$ by regularity, and $`\mu^+<\theta`$. Finite domains are immediate.

In $`H_{\theta^+}`$ the largest cardinal is $`\theta`$. Cardinal comparisons between ordinals present there are correct since all relevant bijections belong. The hierarchy through $`V_\theta`$ exists there as a sequence, of hereditary size $`\theta`$. All finite-arity relations on $`V_\theta`$ belong individually. Relativizing first-order quantifiers to $`V_\theta`$ and relation quantifiers to these relations gives the forward simulation of full second-order semantics. All subsets of $`V_\theta`$ also belong individually, giving first-order semantics on $`V_{\theta+1}`$.

Conversely, full second-order variables on $`V_\theta`$ give the domains and relations for the collapse proof. Within $`V_{\theta+1}`$ the same codes work, since finite tuples of elements of $`V_\theta`$ are in $`V_\theta`$. The domain $`V_\theta`$ is definable there as the union of the universe, meaning the elements belonging to some element. This proves both converse translations. The collection of all subsets of $`V_\theta`$ has size greater than $`\theta`$ and is absent as a single member of $`H_{\theta^+}`$.

## One formula for varying types and formulas

Start at $`\mathbb N`$, take all subsets at a successor and a tagged disjoint sum of preceding domains at a limit. Through every stage $`\alpha<\theta`$ the tower, with its membership and tag relations, belongs to $`V_\theta`$. Indeed the stage sizes are $`\beth_\alpha`$ by induction, and a whole initial segment through $`\alpha`$ has hereditary size at most $`\beth_\alpha`$. Finite products and full spaces of functions between earlier types are available by ordinary set coding. The collection through all stages below $`\theta`$ has hereditary size $`\theta`$. Every subset of this combined domain is available individually.

There is a uniform satisfaction formula in the interpreted membership language. For a set structure whose data have hereditary size at most $`\theta`$, quantify a table on subformulas and assignments, impose the atomic clauses, complement for negation, intersection for conjunction and existence of an assignment extension for existential quantification. For ordinary finite first-order syntax the full table has hereditary size at most $`\theta`$ using just variables occurring in the formula. Correctness and uniqueness follow by induction on subformulas. This handles variable type bounds, including the combined many-sorted structure with sorts below $`\theta`$, using tags and relativization.

Even well-founded infinitary syntax of hereditary size below $`\theta`$ works on structures in $`V_\theta`$. Allow conjunctions and blocks of variables of size below $`\theta`$, with the stated bound on the whole syntax tree. Take an infinite $`\mu<\theta`$ bounding the hereditary sizes of structure and syntax. All assignments together number at most $`2^\mu`$. Even full second-order assignments to finite-arity relations fit this bound since $`(2^\mu)^\mu=2^\mu`$. The recursively specified table therefore belongs to $`H_{\theta^+}`$. The same local clauses with quantification over the indicated blocks define it. The whole-tree size hypothesis matters at this singular cardinal.

## A strict jump over cofinally many truth sets

Let $`J`$ be the set of pairs $`(n,e)`$ with $`e`$ the code of a true full second-order sentence of $`(V_{\delta_n},\in)`$. Then
```math
J <_T \operatorname{Th}(H_{\theta^+},\in).
```
In fact the right side is not even arithmetical in $`J`$. The sequence of the $`\delta_n`$ and the indicated rank segments are uniformly definable inside $`H_{\theta^+}`$ by the recursions above. At each step all required powersets are present as sets. The table construction thus defines $`J`$ there without parameters. Substituting numerals gives a many-one reduction. If truth on the right were arithmetical in $`J`$, replacing the predicate for $`J`$ by its definition would give an internal parameter-free definition of truth for that very structure, whose natural numbers are standard. The diagonal sentence asserting that its own code fails this definition yields a contradiction. The same proof applies to the joint truth set of all ordinary finite types over arithmetic. Effective translations transfer the strict separation to every structure in the theorem.

This distinction explains the two uses of truth here. There is one formula evaluating lower structures from their codes. At the full strength of the ambient structure there is a translation of each sentence, with no internal truth predicate asserted. The proper-class variants in the graph proofs likewise give a scheme for individual formulas. A quotient of finite tuples from a set cannot have the entire proper class of sets as its range.

## Iterating truth beyond the type indices

There is a further uniform interpretation in the same fixed structures. For every $`\alpha<\theta^+`$ choose any well-order $`W`$ of type $`\alpha`$ on a subset $`I`$ of $`V_\theta`$, with the field specified separately to include the one-point case. Every such choice belongs to $`H_{\theta^+}`$ and well-foundedness is correctly tested there by quantifying over subsets. With $`I,W`$ as inputs, a single formula evaluates the following iterated truth hierarchy. At $`i\in I`$ put
```math
M_i=(V_\theta,\in,I,W,T_{<i}),\qquad
T_i=\{(e,s):M_i\models e[s]\}.
```
Here $`e`$ ranges over first-order formulas in this fixed expanded language and $`s`$ over finite assignments to their free variables. The ternary predicate $`T_{<i}(j,e,s)`$ means $`j\,W\,i`$ and $`(e,s)\in T_j`$. All entries of these triples are elements of $`V_\theta`$, including the finite assignments.

Carry out well-founded recursion along $`W`$, using ordinary satisfaction at each step. There are at most $`\theta`$ stages, each with at most $`\theta`$ entries, all drawn from finite tuples over a transitive set of size $`\theta`$. The entire table has hereditary size at most $`\theta`$. Quantify this table once and check the satisfaction clauses at each index, looking up earlier rows for the added predicate. Induction first along $`W`$ and then on syntax proves uniqueness. The same formula works for every input order, including orders longer than $`\theta`$.

The increase is strict even for definability with parameters. In $`M_k`$ with $`i\,W\,k`$, the row $`T_i`$ is definable using $`i`$, and restriction recovers $`T_{<i}`$. In $`M_i`$ its own satisfaction relation $`T_i`$ is not definable even with a finite parameter tuple $`p`$. If a formula $`D(e,s,p)`$ defined it, the diagonal lemma with free variables $`v`$ for that tuple would give a formula $`\psi(v)`$ asserting the failure of $`D`$ on the code of $`\psi`$, the assignment of $`v`$ to its given values, and those same values as parameters. Substitution of $`p`$ contradicts satisfaction. The needed syntax operations are definable on the standard natural numbers of $`V_\theta`$. Thus one structure handles strictly increasing definability hierarchies of every length below $`\theta^+`$. The well-order is input data, and a well-order of length $`\theta^+`$ cannot fit on this base.
