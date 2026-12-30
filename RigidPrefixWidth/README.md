# Exponential partial-map lists even with adaptive ordering

**Status.** AI-assisted informal proof for review. This bounds a particular way of searching for certificates. The general UP question remains open.

## Theorem

There are rigid colored graphs of order $n$ with bounded color multiplicity and a constant $\gamma>0$ for which **every** list of between $\gamma n$ and $2\gamma n$ distinct vertices has exponentially many different image lists passing the following tests together in a self-comparison.

* The bijective pebble game with the list pinned and linearly many further pebbles.
* Consistent distributions on maps of linearly many vertices, including nonnegative doubly stochastic tuple intertwiners for coordinate replacements and atomic colors.
* Absence of a refutation up to a fixed positive linear degree in real sum of squares and in polynomial calculus over any field of characteristic different from two.

Only the identity list extends to an automorphism. The exception can be changed to characteristic three on a separate family. The bound applies even if the next source point is chosen adaptively from previous images.

The [degree proof and transfer](Transfer.md) give a corresponding lower bound on actual negative prime-shift instances, with exponent depending on the size of the prime. The model retains every passing extension modulo genuine target automorphisms. Symbolic sets of maps and other pruning rules are outside the bound.

## Local solution spaces

Use the [sparse matrices and translation graphs of Lemma 3](../PrimeShiftCertificates/Rigidity.md) for $q=2$ or $3$. The matrix $M$ on $s$ variables has a constant number of partitions into rows of size seven, full column rank over $\mathbb F_q$, and
$$
 |\operatorname{supp}(M^\top w)|\ge3|\operatorname{supp}w|
 \quad\text{when }|\operatorname{supp}w|\le R=\lfloor\delta s\rfloor .
$$
Each variable $j$ has three separate colors indexed by $a\in\mathbb F_q$ along paths $x_{j,a},y_{j,a},z_{j,a},x_{j,a+1}$. Row $i$ has a separate color for assignments of sum $b_i$ on its variables, joined to the seven indicated $x$ vertices. Compare right side zero with $b$. All isomorphisms are translations satisfying $Mt=b$, so the graphs are rigid. For self-comparison set $b=0$.

For $|I|\le R$ take the witnesses $w$ of weight at most $R$ with $M^\top w$ supported on $I$. Each has weight at most $|I|/3$. They form a vector space since adding two stays within the cutoff. Its dimension is at most $|I|/3$ since a subspace of dimension $d$ contains a vector of weight at least $d$ by prescribing ones on pivot coordinates. Their images $W_I$ under $M^\top$ have the same dimension by expansion.

Let $V_I$ consist of the assignments $t$ on $I$ satisfying
$$
                 (M^\top w)\cdot t=w\cdot b
$$
for every such witness, using just the coordinates in $I$. These consistent affine spaces have dimension at least $2|I|/3$ by injectivity. For $I\subseteq J$ of permitted size the restriction $V_J\to V_I$ is onto. Indeed $W_J$ intersected with the vectors supported on $I$ equals $W_I$ by the common cutoff. Taking annihilators proves surjectivity for the direction spaces, and the affine image is nonempty and contained in $V_I$.

Each vertex touches its variable or its seven row variables. For $r$ distinct pins with union of touched variables $I$, when $7r\le R/2$ we have
$$
                  r/(3q+q^6)\le |I|\le7r .
$$
There are at most $|I|/3$ rows contained in $I$ since their unit witnesses are independent. This proves the first inequality. Choose $\gamma$ so $14\gamma n\le R/2$ for large members, possible since $n$ is a constant multiple of $s$.

Each $t\in V_I$ translates the pins. Row sums hold by unit witnesses and shared coordinates ensure partial isomorphism. Distinct $t$ give distinct lists since every touched coordinate can be read from an image. Hence there are $q^{\Omega(s)}$ lists in different target orbits.

## Games and distributions

With $k=\lfloor R/14\rfloor$ additional pebbles the total touched set has size at most $R$. Maintain a common vector in the corresponding $V_J$ extending $t$. Restrict on removal. Before each new point is chosen, extend separately for each color to include that color's touched set. Use that translation as the bijection on the color. The union is a bijection respecting the retained pairs. Whichever point is played, use the extension for its color. This works in both directions and for arbitrarily many rounds.

On any tuple of length at most $k$, take the uniform lift of $t$ to the space on $I$ and the touched variables. Translate entries jointly. Deletion marginals agree since restriction is surjective with equal-size fibers. On each pattern of vertex colors the matrix is an average of bijections, hence doubly stochastic. The reverse uses the negatives of the same displacements, so reverse marginals agree as well. Equality, adjacency and pin labels are preserved. The operators permuting coordinates commute with these transports. For the operator summing over replacements of coordinate $i$, either composition has entry equal to the transition probability with that coordinate deleted, using forward and reverse consistency respectively. Atomic color projections can be imposed on both sides.

## Orders and trees

For an adaptive deterministic choice of the next fresh point, start with mass one. Divide the mass of a node equally among the extensions from $V_I$ to the next $V_J$. The new images distinguish all $q^{\dim V_J-\dim V_I}$ extensions. Mass telescopes to $q^{-\dim V_J}$. At the stated depths each node therefore has exponentially small mass. A partial map determines its history by replaying the choice rule. Thus exponentially many nodes are necessary even with adaptive choices. Any binary tree of singleton leaves also has a node in the stated size interval by descending through larger children. All restrictions of our assignments pass on the corresponding sublists.

This strengthens the ordering example in [the prefix method](../PrimeShiftCertificates/Prefixes.md) and applies to [explicit tree lists](../IsomorphismOnOverlaps/Tree.md). For related individualization lower bounds see [Neuen and Schweitzer](https://arxiv.org/abs/1705.03283). The bounded colors still permit a polynomial comparison by [symbolic local cosets](../PrimeShiftCertificates/Verifier.md).
