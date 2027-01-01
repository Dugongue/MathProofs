# Dimensions, truth and the evaluation of earlier stages

Use $\beth_0=\aleph_0$, $\beth_{\alpha+1}=2^{\beth_\alpha}$ and the supremum at nonzero limits. At stage $\alpha$ take the full graph of [Support](Support.md) on dimension $\beth_\alpha$. Put

$$
M_\alpha=H_{(\beth_\alpha)^+},\qquad D_\alpha=\operatorname{Th}(M_\alpha,\in).
$$

By [Frames](Frames.md) and [Diagrams](Diagrams.md) this truth set and the graph truth set translate effectively to one another, uniformly in the stage. We use membership syntax for the actual bits throughout.

## An intrinsic choice of the next dimension

Start at countably infinite dimension. At each successor choose a largest-cardinality family of orbits such that every pair of distinct orbits is completely joined. Use the orbits in that family as orthonormal coordinate names. At limits take the Hilbert direct sum. The [maximum separation theorem](Separation.md) says precisely that the successor dimension is the power set cardinality. At limits the sum of the preceding dimensions is their supremum since $|\alpha|\le\beth_\alpha$ by strict growth. Thus the construction gives exactly the indicated dimensions. One need only specify the isometry type at each step. No choice of representatives spanning a proper class is needed.

At finite $n$, $D_n$ is equivalent to full arithmetic of order $n+2$. Type zero consists of integers and each further type is the full power set of its predecessor. The domains through type $n$ are sets in $M_n$, and each individual subset of type $n$ is present. Conversely on the type-$n$ domain of size $\beth_n$ one can code arbitrary finitary relations by type $n+1$. Pair integers arithmetically, then pair two subsets by tagging their elements with distinct fixed tags using the preceding pairing. This supplies injections for tuple codes at all finite types. The rooted collapse argument of [Frames](Frames.md) now interprets $M_n$. The translations are uniform in $n$.

## Uniform internal evaluation

In $M_\beta$ the largest cardinal is $\beth_\beta$. Cardinal comparisons on ordinals in that structure are correct because every individual bijection is present. The beth list through that cardinal exists there, since its length and the sizes of its entries are at most $\beth_\beta$ in cardinality. Every required power set up to that step fits, and all its subsets in the sense of elements of that power set are present. Strict growth specifies the index $\beta$ uniquely. This does not use an inverse to cardinal exponentiation.

For each $\alpha<\beta$, $|M_\alpha|=2^{\beth_\alpha}$ by the rooted relation codes and the subsets of $\beth_\alpha$. Thus $M_\alpha$ itself belongs to $M_\beta$. Its internal description by hereditary size at most $\beth_\alpha$ is correct, by transitivity and the presence of every needed injection. The satisfaction table on finite formulas and finite assignments in $M_\alpha$ has size at most $\beth_\beta$ and belongs to $M_\beta$. Its Boolean and quantifier clauses specify it uniquely by induction on syntax. Consequently **one formula** with input $\alpha$ evaluates every earlier structure, including formulas with assignments there.

At a successor the preceding index is definable, so $D_{\alpha+1}$ computes the ordinary halting jump of $D_\alpha$. More generally, for any parameter-free uniformly definable list of earlier indices in $M_\beta$, $D_\beta$ computes the jump of their uniform join. Express a finite halting transcript using the uniform evaluator. Halting relative to an oracle strictly exceeds it by the diagonal program that on its own index would halt precisely when predicted not to. In particular $D_\omega$ strictly exceeds the combined truth of all finite orders.

At arbitrary limits, an external earlier ordinal need not be definable in the later domain. [Returns](Returns.md) proves that whole earlier theories can agree with the present one and gives an obstruction to naming the returning indices.

## A different choice at fixed points

For $\theta=\beth_\theta$, the graph with **strict** support bound $\theta$ on $\theta$ coordinates interprets exactly $H_\theta=V_\theta$, where $V_\theta$ is the cumulative hierarchy up to rank $\theta$. Indeed $|V_\delta|\le\beth_\delta$ by induction, so each lower rank has size strictly below $\theta$. Conversely the membership rank of a set of infinite hereditary size $\mu$ is below $\mu^+$ by well-founded induction, since a union of at most $\mu$ ordinals of cardinality at most $\mu$ still has cardinality at most $\mu$. Finite hereditary size gives finite rank. This proves equality.

The full graph on the same coordinates interprets $H_{\theta^+}$. The latter contains the set $V_\theta$ and its entire first-order satisfaction table, since $|V_\theta|=\theta$. The former's theory therefore has its ordinary jump computable in the latter's theory. This change needs **no increase in dimension**. [Ordinal games](OrdinalGames.md) use the strict bound for their terminal graphs.
