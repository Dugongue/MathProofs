# All tables with separated forbidden subcubes

**Theorem.** Boolean edge CSP is in deterministic polynomial time for every fixed finite library in which the forbidden words of each table are a union of coordinate subcubes at pairwise Hamming distance at least two. The subcubes can have unrelated sets of free coordinates. The graph may be any loopless multigraph. The algorithm also constructs a satisfying assignment when one exists.

One may simultaneously include any fixed family of delta-matroids jointly tractable with co-independent relations, pins and free ends, including witness construction. In particular one may mix these tables with all arity-four delta-matroids and the [earlier control tables](../MixedParityEdgeCSP/Controls.md). The mixed-parity result below uses no weighted blossom assumption.

Write $x+i$ for a flip. A coordinate subcube fixes specified bits and leaves the others free. An equivalent condition on a table $R$ is

* from every $z\notin R$ toward every $x\in R$, some differing single flip enters $R$.

Indeed if the condition holds, all subsets of directions taking an excluded word to excluded neighbors remain excluded when flipped together. Otherwise use that included word as target. The resulting squares show that adjacent excluded words have the same set of directions staying outside, by inclusion both ways. Thus each connected component of the excluded words under one flip is a subcube. Conversely a word in a forbidden subcube differs from a permitted word in some fixed bit of the subcube, and changing it cannot enter another forbidden subcube. The condition is preserved under unions of permitted sets.

The condition implies delta exchange for nonempty $R$. If a requested first flip fails, apply the condition from the failed word toward the target. It also characterizes when the relation with a new bit, free on its zero slice and imposing $R$ on its one slice, is a delta-matroid. Necessity follows by requesting a change from zero to one. For sufficiency use the condition to make this change. A core flip from the free side is immediate, and a core flip toward the free side can accompany dropping the bit. Within the restricted side use delta exchange. An empty table on an input vertex rejects immediately.

## 1. An exterior dichotomy

Put $Q=R^c$. For $z\in Q$ write
$$
                     I(z)=\{i:z+i\in Q\}.
$$
These are the free coordinates of its forbidden subcube.

**Lemma.** If a delta-matroid $M$ is contained in $Q$ and includes an edge $x,x+i$ of the Boolean cube, then $i\in I(z)$ for every $z\in M$.

Suppose otherwise. Among words $z\in M$ with $z+i\notin Q$ minimize the distance to the nearer end of that edge. Name this end $x$, so $x$ and $z$ agree in coordinate $i$. Exchange from $z$ toward $x+i$ at $i$. It must also flip a coordinate $j$ where $z$ and $x$ differ. The new word $w=z+i+j$ belongs to $M$. If $w+i=z+j$ were in $Q$, the three successive forbidden words $z,z+j,w$ would lie in a common coordinate subcube, forcing $z+i$ into it as well. Hence $w+i\notin Q$. But $w$ is closer to $x+i$ than $z$ was to $x$, a contradiction.

Every mixed-parity delta-matroid contains a cube edge. Exchange repeatedly toward a target of opposite parity. Since distance decreases and starts odd, some change must be a single flip. Consequently if $Y$ is a nonempty family of forbidden words with
$$
                         \bigcap_{z\in Y} I(z)=\varnothing,
$$
then every delta-matroid contained in $Q$ and containing $Y$ has constant parity.

## 2. Converting an exterior argument into a witness

Delete one vertex $v$. A word on its ports is witnessed if a labeling of the remaining graph realizes that word at the ends facing $v$, satisfying all remaining constraints and equalities. The whole exterior relation is a delta-matroid when nonempty, by composition. We need a constructive fact about any *known* set of exterior words with stored witnesses.

Given witnesses for $u,w$ and a prescribed bit in their difference, a witness for some permitted exchange from $u$ toward $w$ is available in polynomial time. Start at that dangling port in the first assignment. Exchange at the incident vertex toward its second-assignment row. A single flip completes the change. A second flip at another dangling port also finishes. At an internal edge the other end must still differ from the target. Continue there. Every changed incidence now agrees with the target, so no edge can be crossed twice. The total incidence distance decreases and all internal equalities hold when the walk ends.

Apply this operation whenever the stored set fails some exchange, adjoining the new witnessed word. This produces a delta-matroid of witnessed words containing the starting set. At fixed arity the number of additions is bounded by a constant. The set need not be the full exterior relation.

In particular, if $Y$ satisfies the empty-intersection condition and all its words have the same parity, any one further witnessed word of opposite parity suffices to find a solution at $v$. Close these witnesses under exchange. The result has both parities, so by Section 1 it contains a word of $R$. Inserting that row completes the assignment. This argument works with any other delta-matroid tables at the remaining vertices.

## 3. Eliminating a coordinate or a whole parity

Induct on the maximum arity of the separated-subcube tables outside the fixed base library. Include in the base all tables with no adjacent forbidden words. These are co-independent and are covered by [Kazda, Kolmogorov and Rolínek, Proposition 52](https://arxiv.org/pdf/1602.03124#page=26). For the mixed-library assertion use the assumed joint algorithm at this base step.

Use the [mixed exterior procedure](Components.md#2-adaptive-replacements) to impose edges in succession. At a stage with one disagreement let $f_v$ be the reference row and $Y_v$ the stored exterior words at $v$. They are all forbidden of parity opposite to $f_v$ unless we have already solved the stage. At the untouched vertices of the base library use their original tables. At each vertex of the highest arity outside that library do the following.

**A common direction.** If $Y_v$ is empty choose any coordinate $i$. Otherwise choose $i$ in the intersection of the $I(z)$ over $z\in Y_v$, when possible. Use as replacement $H_v$ the projection of $R_v$ deleting $i$, with a free port restored there. This means allowing a word if it or its $i$-flip belonged to $R_v$. It includes the reference and excludes every recorded word. For a neighbor $z+j$ of a recorded word, if $z+j$ is forbidden then $z,z+i,z+j$ belong to the same forbidden subcube and $z+j+i$ is forbidden too. This includes the case $j=i$ by cancellation. Thus the replacement agrees on the required neighborhoods.

The projected table still satisfies the subcube condition. Its forbidden words are projections of exactly the forbidden subcubes free in $i$. Indeed both extensions of a forbidden projected word must have been in a single component. Dropping a common free axis preserves the distances between those subcubes. The replacement is therefore a smaller table with a separate free unary vertex.

**No common direction.** Change the current table at this one vertex by allowing *all* words of the reference parity in addition to its actual rows. Record the old table and all the exterior witnesses in $Y_v$. Restart the single-disagreement procedure on the enlarged instance with the same reference assignment and fresh lists. The new table is co-independent. Every former solution still works. From any new solution using a newly admitted word we obtain a witness for that word in the instance with $v$ removed. Section 2 restores a solution to the previous instance, since the new word has parity opposite to the saved words.

Do not change two tables at once in the latter operation. Undo these enlargements in reverse order on obtaining a solution. At each undo the exterior is exactly the one in which the saved witnesses were obtained. An infeasibility conclusion on an enlarged instance already implies infeasibility before the change.

## 4. Cost and the base library

At a given stage each enlargement moves a highest-arity vertex permanently to the co-independent class for that stage. Between restarts the exterior procedure makes polynomially many queries with replacements of strictly smaller arity or base tables. The number of stages is at most the number of edges. There are only a fixed number of levels of arity induction. This proves the polynomial bound and gives witnesses by the reverse reconstruction.

Taking just the KKR library proves the first theorem. For the mixed-library assertion start with the given joint algorithm for the base and the co-independent tables of the finitely many arities in use. The proof above never requires solving a network of the new types by the base algorithm.

The [boundary lemma](Contact.md) extends the argument to tables whose forbidden words need not form separated subcubes.
