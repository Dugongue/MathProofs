# A dimension rule that survives quotienting and fixed precision

Start at $H_0=\ell^2(\mathbb N)$. At each successor use as the new orthonormal coordinate set the vertices of $G(H_\alpha)$. At each nonzero limit take the Hilbert direct sum of the preceding spaces. Write $D_\alpha^*$ for the sentence truth of the graph at stage $\alpha$. Only the final simple graph is presented to the observer.

**Dimension law.** At every ordinal the dimension is $\beth_\alpha$, starting at $\aleph_0$, taking power set cardinality at successors and suprema at limits. The following choices of coordinates at any successor give the same space up to linear isometry.

1. All vertices.
2. One coordinate per orbit under abstract graph automorphisms.
3. Any family maximal by inclusion with pairwise distance at least $\eta/3$ after allowing independent affine isometries of the input and optional complementation of the output. Here $\eta$ is the absolute constant of [Packing](Packing.md).

Indeed at dimension $\kappa$ the first two cardinalities are $2^\kappa$ by that theorem. The infimum of uniform distances over the allowed transformations is a pseudometric by the group law. Maximality in the third version puts each point within $\eta/3$ of a representative, so distinct members of the separated family of size $2^\kappa$ need distinct representatives. Maximal families exist by unions of chains. At a limit $\lambda$ the sum of the dimensions is their supremum since $|\lambda|\le\beth_\lambda$ by strict growth. This proves the law even with choices varied at every step. Precision here affects the construction of the next coordinate set. The final graph still uses exact adjacency.

## Exact finite levels

By [Frames](Frames.md), $D_\alpha^*$ is equivalent by effective sentence translations to membership truth on $H_{(\beth_\alpha)^+}$. At finite $n$ this is exactly full arithmetic of order $n+2$. Use type zero for integers, type one for sets of integers, and so on. Order $r$ permits types through $r-1$.

For one direction the type domains through $n$ are available as sets and every subset of the last belongs to the hereditary domain. Arithmetic and membership are the intended ones since the domain is transitive and contains every subset in question. For the reverse direction use type $n$ for the base of size $\beth_n$ and type $n+1$ for relations. Pairing at type zero is arithmetic. At each higher type pair subsets by tagging their elements with two distinct fixed tags via the preceding pairing. These are definable injections, sufficient for coding every finitary relation on the base. The rooted collapse in [Frames](Frames.md) now applies. The translations are uniform in finite $n$.

In particular the graph after one step has full third-order truth. After two it has full fourth-order truth. These conclusions refer to ordinary first-order sentences in one undirected edge relation.

## Strictness at successors and limits

If $\mu$ is infinite and $2^\mu\le\kappa$, the entire set $H_{\mu^+}$ has size $2^\mu$ by the rooted relation codes and the subsets of $\mu$. It and its membership structure therefore belong to $H_{\kappa^+}$. The internal description by hereditary size at most $\mu$ is exact since every needed injection is present. A satisfaction table for all finite formulas and finite assignments in the smaller structure has size at most $\kappa$. The usual clauses for atomic formulas, connectives and existential witnesses specify it uniquely by finite syntax induction. Thus **one formula** in the larger domain evaluates the smaller theory given $\mu$ and the sentence code. Use [Frames](Frames.md) for the graph translation. There is no analogous internal evaluation of the entire larger domain in this argument.

For a successor dimension the preceding infinite cardinal need not be identifiable from the largest cardinal by taking an inverse power set. Instead, in the beth sequence the ordinal index of the largest cardinal is uniquely recovered by the strictly increasing beth recursion, beginning at $\aleph_0$. The list of initial ordinals through that index has size at most the largest cardinal. Each power step below or reaching it uses the genuine power set, whose size at that step fits. Bijections and witnesses to cardinal comparison fit as well. Hence the description works through any given stage, including fixed points, without any continuum hypothesis.

It follows that $D_{\alpha+1}^*$ computes the ordinary halting jump of $D_\alpha^*$. Translate each finite oracle transcript by the preceding truth predicate. The jump is strictly higher, since a hypothetical decision procedure using the oracle itself could be made to halt on its own index exactly when predicted not to halt.

More generally, at any stage $\lambda$ the same strict comparison holds over the **uniform join** of any integer-indexed family of earlier stages whose indices are uniformly definable there without parameters. The definition must select a unique earlier ordinal for each integer. The one satisfaction formula evaluates the family, and the same transcript argument gives its jump. In particular

$$
\bigoplus_{n<\omega}\mathrm{Truth}_{n+2}
\ <_T\ D_\omega^* .
$$

This is stronger than having every finite level separately. The restriction on indexing matters. Arbitrary external lists can carry unrelated information.

## A single graph past transfinite hierarchies

Let $\theta$ be the least ordinal with $\beth_\theta=\theta$. Starting with $\delta_0=\omega$ and taking $\delta_{n+1}=\beth_{\delta_n}$ gives a strictly increasing sequence whose supremum is $\theta$ by continuity and minimality. Equivalently stop the dimension construction at the first uncountable limit where dimension equals the cardinality of the index. Equality forces the index itself to be an initial ordinal since $\beth_\alpha\ge\alpha$. The graph there computes the jump of the join of all $D_{\delta_n}^*$ by the preceding argument.

There is a stronger uniform assertion. For every $\alpha<\theta$, inside $H_{\theta^+}$ take $M=H_{(\beth_\alpha)^+}$. Over any well-founded relation on a subset of $M$, assign to each point the whole first-order satisfaction table of $M$ with one additional predicate for the tables at its predecessors. Use codes for finite tuples in $M$, and answer false outside the specified predecessor rows. Every relation, all its subsets needed for well-foundedness tests, and the full table on all points and finite assignments have hereditary size at most $\theta$. Existence is by well-founded recursion and uniqueness by induction on the relation and syntax. A single formula checks these clauses for all input codes. This covers every countable ordinal and much longer recursions. Integer lists given uniformly in the larger domain again admit the jump comparison.

Nothing requires stopping there. For example let $\theta_n$ enumerate the first $\omega$ beth fixed points in increasing order. A next one exists by the same countable iteration starting above the last one. At their supremum a single graph computes the jump of the join of their graph theories. This construction uses sets at every stated stage and asserts no set coding truth for the universe.
