# Recovery over arbitrary fields with corrupted sites

The rank-sensitive recovery argument can be made independent of field size. There are two distinct issues. A current span can miss a row because an earlier representative was inaccurate on a few common columns, or because the row contributes a new dimension. Small inconsistent subsystems handle the first case over any field. For the second case a random pivot suffices, with a certificate that makes even an unsuccessful guess harmless whenever the branch finishes.

## 1. Small obstructions to fitting a row

**Lemma 1.** Let $U$ be a linear space of functions on a finite set $W$ over any field, with dimension at most $k$. Suppose every element differs from $x$ on more than $t$ coordinates. Then the same failure occurs on some subset of at most $(k+1)(t+1)$ coordinates. The bound is attained over every field.

*Proof.* Choose an inclusion-minimal failing subset $J$. For each $j\in J$ some $x-u_j$ has weight at most $t+1$ on $J$ and is nonzero at $j$, by minimality. Their restrictions span a space of dimension at most $k+1$. A basis selected from them covers $J$ by its supports. This proves the bound.

For equality use $k+1$ disjoint blocks of size $t+1$. Let $U$ consist of block-constant vectors whose $k+1$ values sum to zero. Let $x$ be one on the first block and zero elsewhere. A discrepancy on at least one whole block is forced, and one can confine it to any prescribed block. The example works even over a two-element field. $\square$

A feasibility test branches on a minimal inconsistent subsystem of ordinary linear equations for the coefficients, of size at most $k+1$ by elimination. Each solution with at most $t$ errors misses at least one equation there. Drop it and recurse with budget one smaller. This takes $(k+2)^{O(t+1)}$ times polynomially many field operations. Greedily removing coordinates while failure persists finds the lemma's witness.

### Invariant choices

**Lemma 2.** For a failing row and $B\ge1$ there is a canonical set $P$ of size at most $B(k+1)^2(t+1)^2$ meeting every deletion set of size at most $B$ that makes the row feasible. It takes $(k+2)^{O(t+B+1)}$ times polynomially many field and bit operations.

*Proof.* Enumerate all inclusion-minimal discrepancy supports of size at most $B+t$. The same inconsistent-subsystem search suffices, stopping at the first consistent system along each path. Every minimal support occurs, by following removals inside it and using minimality at termination. Remove duplicates and nonminimal supersets. From each support take all subsets obtained by removing exactly $t$ positions. All supports have size greater than $t$. The resulting family consists of feasible deletion sets and every feasible deletion set of size at most $B$ contains one. Indeed its union with the at most $t$ additional errors contains a minimal discrepancy support.

Write $l=(k+1)(t+1)$. While the family is nonempty mark all coordinates occurring in at least a $1/l$ fraction of its members. Remove every member hit. At most $Bl$ coordinates are marked per round by incidence counting. Every member meets the witness of Lemma 1. Hence at least one new witness coordinate is marked each round and at most $l$ rounds occur. The union is canonical even though the search used to list the family may break ties arbitrarily. $\square$

## 2. A robust recovery theorem

Let $A$ be a symmetric matrix on $n$ sites. An explanation consists of a set $O$ of at most $p$ sites and a symmetric ideal $L$ of rank at most $r\ge1$. Off $O$ the off-diagonal discrepancies form a $d$-degenerate graph. Entries touching $O$ and all diagonal entries are unrestricted. The ideal need only be defined away from $O$, since it can be extended by zeros. Put $t=4d+1$ and $b=p+rt$.

**Theorem 3.** Given the three bounds, one can produce a symmetric $M$ such that for **every** explanation there is a set of $O(b)$ sites, containing its corrupted sites, outside which $M=L$ on the whole principal submatrix. The same $M$ works simultaneously, with representation-dependent exceptions.

- A Las Vegas algorithm takes $2^{O(b\log(b+2))}n^{O(1)}$ expected operations on promised inputs. Its output law is equivariant under permutations. Every output satisfies the guarantee.
- A deterministic equivariant algorithm takes $2^{O(b\log(b+2))}n^{r+O(1)}$ operations.
- A second deterministic equivariant bound over $\mathbb F_q$ is $2^{O(b\log(b+2)+rb\log q)}n^{O(1)}$, using the center construction below.

The first two bounds are independent of field size. The model uses exact field operations and equality tests. All three algorithms only copy field values or use linear algebra and strict majorities. No ordering of field values is needed.

### A certified branch

For the first two bounds take $B=p+rt$. Begin with all sites active in $W$. Store up to $r$ inserted rows on their insertion domains, restricting them to the current $W$. Permit up to $B$ discards of individual sites.

1. Succeed as soon as $|W|\le4p$.
2. If any active rows fit the span of the stored rows on $W$ with at most $t$ discrepancies, peel all of them together. For each record the predictions of all fits with inclusion-minimal discrepancy support on $W$.
3. Otherwise there are two types of moves. Insert any active observed row, or discard a site as follows. For each active row obtain $P$ from Lemma 2 with the present $B$ fixed at its initial value. Allow any site appearing in at least $|W|/(4B)$ such sets. Respect both budgets and fail if no permitted move remains.

Recording all predictions is symbolic. List minimal supports by the search of Lemma 2 with discrepancy budget $t$. On the complement of a minimal support solve the affine system. Every solution has precisely that support by minimality. Testing constancy at a position uses a particular solution and a basis of its homogeneous space.

Predict zero on pairs touching discards or final leftovers. On other pairs, including the diagonal, use the earlier peeled endpoint's predictions at the other, using both for ties. Use the common value if unanimous and zero otherwise.

### Existence of enough good choices

Track independent full rows of $L$ corresponding to the inserted rows. Their restrictions agree with those observations outside a common column set $E$ initially containing $O$. Charge at most $t$ further columns to $E$ at each insertion. Along this argument only members of $E$ are discarded.

At a branching step $m=|W|>4p$. Among the uncorrupted active vertices at least half have induced discrepancy degree at most $4d$, by degeneracy. Thus more than $3m/8$ rows are uncorrupted and have at most $t$ errors away from $O$ on the active domain. Call these rows light.

If at least $m/8$ light rows have full ideals outside the tracked span, each is a valid insertion. It adds an independent ideal and at most $t$ new error columns on its active domain. Otherwise more than $m/4$ light rows have ideal in the tracked span. Each then fits after deleting $E\cap W$, so its marked set meets $E\cap W$. Some member occurs in at least $m/(4B)$ marked sets. Discarding that member is valid, since the cumulative number of charged sites is at most $B$ and no site is discarded twice. A peel always preserves the tracking condition.

There are at most $4B^2(r+1)^2(t+1)^2$ permitted discard choices per step by counting memberships. Try a random branch by choosing a move type uniformly and then uniformly among its choices, failing on an empty choice set. The tracking event has conditional probability at least $1/16$ in the insertion case and at least the reciprocal of twice the discard bound in the other case. At most $B+r$ choices occur. Restarts therefore give the stated expected cost, with a permutation-equivariant law. This uses only the promise to bound restart time.

For deterministic recovery enumerate the whole tree. Interleaving the move types costs at most $2^{B+r+1}$ and the insertions cost at most $n^r$. Use the entrywise strict majority among all successful leaves, with zero if none has a strict majority at that entry. Existence was just proved.

### Why every successful leaf is sound

Fix an explanation and any successful branch, without assuming its guesses were good. Extend each stored row by zero outside its insertion domain. The span of these extensions and the ideal rows has dimension at most $2r$. Put $c=2d+1$ and $D=t+4c+1$.

There is a set $S$ of at most $2rD$ uncorrupted columns with the following property on every active domain. If a vector of the span is nonzero at an active uncorrupted column outside $S$, it is nonzero at least $D$ times in the active part of $S$. Process uncorrupted columns in reverse disappearance order so each relevant domain is a prefix. Maintain $D$ lists of independent coordinate functionals on the span. Append a functional to the first list whose span does not contain it, marking the column for $S$. A skipped functional is in the earlier span of every list, proving the assertion by disjointness of the lists.

Among uncorrupted rows at most $|S|/3$ make more than $4c$ errors on $S$. Indeed errors on any uncorrupted rectangle $X\times S$ number at most $c(|X|+|S|)$ by counting the induced error edges twice and allowing the diagonal. Apply the estimate to the offending rows.

Delete these rows, $S$, $O$, discards and leftovers. For a remaining peeled row every fit differs from its ideal on at most $t+4c$ sampled active columns. The difference is in the span above. Therefore every prediction on every surviving active column is correct. This proves the simultaneous guarantee for each successful branch. For strict majority delete all sites deleted in at least one quarter of successful branches in this analysis. The cost increases at most fourfold and each surviving pair has a strict majority of correct answers. This argument includes diagonal entries.

### Finite-field improvement

Increase $B$ to $p+41rt$. Include the following extra discard option. On $m$ active rows count ordered pairs at distance strictly above $2t$ and at most $2t+p$ disagreeing in each column. Permit discarding any column of count at least $m^2/(128q^r\max(1,p))$. The total additional choices are at most $128q^r\max(1,p)(2t+p)$.

For insertions let $\alpha=1/(16q^r)$. A center has at least $\alpha m$ rows within distance $2t$. In the insertion case group the at least $m/8$ relevant light rows by full ideal. There are at most $q^r$ groups. If none of those rows is a center, the number of ordered same-group pairs at distance above $2t$ is at least
$$
 u^2/q^r-u\alpha m\ge m^2/(128q^r),
$$
where $u\ge m/8$ is the number of grouped rows. Every such pair is within $2t$ away from $O$, so contributes to the extra count at a corrupted column. In particular $p>0$ and some extra discard is valid. Otherwise a relevant light row is a center.

It remains to cover every center within $40t$ by an invariant family of at most $(q/\alpha)^{O(t)}$ vectors. Here is the center argument. Mark columns on which at least $\alpha^2 m^2/2$ ordered pairs at distance at most $24t$ disagree. There are at most $48t/\alpha^2$ marked columns. Two centers within $20t$ differ at most $8t$ times outside this set. Indeed pick a uniform neighbor within $2t$ of each independently. Their distance is at most $24t$. At an unmarked disagreement the neighbors differ with probability at most one half, forcing expected total deviations from their centers of at least one half there. Sum over the disagreements.

Group centers by restriction to marked columns and within each group connect those at distance at most $10t$. Component diameter is at most $8t$ by induction along paths, since one more step gives distance at most $18t$ and the preceding estimate applies. Use strict coordinate majorities with default zero. These differ from each member at at most $16t$ positions by averaging distances. To bound the family size, a maximal set of centers at mutual distances above $4t$ has size at most $1/\alpha$ by disjoint neighborhoods. Every restriction occurs within $4t$ of one of their restrictions, giving at most $(q/\alpha)^{O(t)}$ possibilities by the binomial bound on balls of radius $4t$ in length at most $48t/\alpha^2$. Per restriction there are at most $1/\alpha$ components by the same disjointness argument. Only occurring restrictions need be considered.

Insert the vector for the relevant center's component. It charges at most $41t$ differences outside $O$. The tracking proof therefore goes through. Soundness was independent of how the inserted vectors were chosen. The $r$ insertions and $B$ discards give the claimed finite-field time, with no $n^r$ term. $\square$

## 3. Optimality and scope

**Theorem 4.** For simultaneous recovery including diagonal entries, the worst-case deletion budget is $\Theta(p+r(d+1))$ when the order may grow. This holds even if the explanation-specific exception set is only asked to cover disagreements and need not include the corrupted sites by definition.

*Proof.* Use zero observed data. An ideal supported on $r$ disjoint all-ones square blocks of side $d+1$ is admissible. Comparing with the zero ideal forces the union of the two deletion sets to contain the full block union by the diagonal, including when $d=0$. An all-ones square on $p$ corrupted sites gives the same argument for $p$. The larger lower bound suffices. $\square$

The random algorithm supplies a certified error bound with an invariant distribution. A deterministic canonical output is a stronger requirement and uses the separate enumeration bounds. For an exact rank estimate, changing rows and columns on $z$ sites changes rank by at most $2z$, hence every returned matrix has rank $O(b)$.

The synchronized peeling idea is related to [Graph isomorphism parameterized by rank-width, treewidth and leafage](https://hexagonmath.org/pdf/2612.07401v1), contributed by R. Curticapean, Section 10. The shared-column sampling and center arguments are included in full to distinguish their roles from the small obstruction and corrupted-site arguments.
