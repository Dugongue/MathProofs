# Kreisel's conjecture under a restriction on overlapping term addresses

## Result

Use [Kleene's postulates](https://www.cs.cornell.edu/courses/cs5860/2014fa/documents/Kleene-Introduction%20to%20Meta%20Mathematics-pg%2082.pdf) for Peano arithmetic, counting lines. In particular induction is available and addition and multiplication are function symbols. Put $\bar n=S^n0$. Let $A(x)$ have only $x$ possibly free.

**Theorem.** Suppose every $A(\bar n)$ has a proof. Suppose further that for all sufficiently large $n$ there is such a proof with at most $k$ lines whose overlap height $h$, defined below, satisfies
$$
 h=o(\log\log n).
$$
Then $\mathrm{PA}\vdash\forall x\, A(x)$.

In particular it suffices that the overlap height be bounded. This allows arbitrary numbers of occurrences of a substituted variable and unbounded induction matrices. There is no bound on successor lengths. A simple special case is bounded binary depth of just the terms **inserted** in quantifier instantiations, with no corresponding restriction on matrix terms. The definition also allows unbounded binary depth of the inserted terms.

For fixed $k,h$ the set of $n$ having proofs within these bounds is ultimately periodic. There is a computable finite family of Presburger descriptions, depending on the bounds and $A$, from which this set is a union. We do not decide which descriptions actually occur. Fix a justification on each line, specifying the postulate or rule and the indicated premises.

This addresses a restricted case of Kreisel's question on [ProofAtlas](https://www.proofatlas.ai/open-problems/). For context see [Piazza on realization profiles](https://doi.org/10.1007/s00153-026-01029-z), [Krajíček and Pudlák on proof skeletons and unification](https://www.karlin.mff.cuni.cz/~krajicek/scan9.pdf), [Santos and Kahle on bounded provability](https://doi.org/10.1007/s11787-021-00278-1) and [Hrubeš on the minimality presentation](https://www.math.ias.edu/files/Hrubes_KCrevisited.pdf). We keep the realized formulas and binary trees. A path argument bounds the projected equations even when the original system has arbitrarily many rows. We have no general bound on the height in terms of the number of lines.

## 1. Comparing positions

Erase all successors in a term. Each node of the remaining ordered binary tree carries the length of the run of successors immediately above it, possibly zero. Addresses in such a tree are words in left and right, starting at the root. A suffix is obtained by deleting an initial segment of a word.

Use a separate vertex for each run position on each line. For every nonvacuous instantiation in postulate 10 or 11 also give the inserted term a separate tree of vertices, called its detached copy. A comparison joins positions as follows.

* Match copies of the same formula required by a logical postulate or inference. Match their run positions one to one. This includes the equal parts of the premises and conclusion in modus ponens and the corresponding parts in the quantifier rules.
* Compare a matrix to its instance at a substitution. All its run positions match their images, including a substituted leaf, which matches the root at that occurrence of the inserted term. Every **proper** descendant there matches the corresponding proper descendant of the detached copy. No edge from a merged root to the detached root is used.
* In induction compare the matrix with its copies and its instances at zero and at the successor of the induction variable. These two instantiations have no proper binary descendants to attach.

This gives an undirected comparison graph. Do not connect runs merely because they have equal lengths, and do not put edges to a common vertex for prescribed lengths. The fixed arithmetic postulates and the end formula will prescribe lengths separately.

For each connected component $D$ and each detached copy $T$, take the maximum number of its distinct proper addresses in $D$ that form a chain under the suffix relation. Use zero for an empty list. Sum these numbers over $T$ and take the maximum over $D$ to obtain $h$. Use zero if there are no vertices. In particular $h$ is at most the sum of the binary depths of all detached copies. It depends only on the comparisons and on the formulas, variable names and term trees with successors erased.

In a lone instance of universal instantiation with matrix $v=v$, both occurrences of each proper address of an arbitrarily deep inserted term are connected through the detached vertex for that address. No two different proper addresses are connected. One can also repeat this atom arbitrarily often in a conjunction. Thus neither binary depth nor number of sites can be bounded by overlap height.

## 2. A path bound

**Lemma.** For proofs of at most $k$ lines there is a computable $b=b(k)$ such that each simple path of the comparison graph contains at most $2^{b+h}$ vertices.

First consider a path without detached vertices. The address **within the individual term** is unchanged on this path. Its logical position consists of a line and a word of child indices leading to an atom, with the choice of side of the equality appended. View an equality as a node with two terminal children, ignoring their term contents. Thus the logical trees on the two sides of each comparison, starting at the subformulas compared, are identical. The comparisons include substitution, which changes no logical tree.

For each pair of subformulas compared use an auxiliary copy of their common logical tree. Subdivide the corresponding edges through this copy so that each half-edge just prefixes a word of child indices or deletes that prefix. For a substitution comparison use this only at positions surviving from the matrix. At fixed within-term address this subdivision preserves simplicity, since each comparison is one-to-one on its matched positions. There are at most $b(k)$ tree copies including lines and auxiliaries. Indeed each postulate and inference has a fixed finite list of subformula comparisons, independent of the formulas filling its places. For repeated places use comparisons to one representative. One may take $b(k)$ to be $k$ times one plus $k$ times the maximum list length.

Choose a vertex of shortest logical address on the subdivided path, say with address $\alpha$. All addresses on this path have suffix $\alpha$ because steps only add or delete prefixes. Removing that suffix throughout the path still gives corresponding logical **subtrees** of the same shape along every edge. In fact, the address in an auxiliary copy has length at least $|\alpha|$, so removing the suffix stays within the matched trees. Consequently the tree copy of the chosen vertex occurs nowhere else on the path. A second visit would either repeat the vertex or identify the whole finite tree with a proper subtree after suffix removal. Splitting there gives at most $2^b-1$ vertices by induction on the number of tree copies.

Now consider an arbitrary simple path. If it meets a detached root, it is a singleton. Otherwise, between two successive detached visits the within-term address on the intervening ordinary vertices is constant. At each end of this segment the detached address is a suffix of this constant address. Thus consecutive detached addresses are comparable as suffixes. A shortest detached address is consequently a suffix of **every** detached address along the path, by propagation in both directions. Split at a vertex with such a shortest address. In each remaining part the sum of maximum suffix-chain sizes, computed on the visited detached vertices alone, has dropped by at least one. In the selected copy its removed address could be appended at the short end of any remaining chain there, by simplicity. Induction with the preceding bound at height zero now gives at most $2^{b+h}-1$ vertices, proving the lemma.

## 3. Projection to a bounded number of variables

Keep $N$ for the final numeral and one $X_j$ for the root length of each nonvacuously inserted term. All unknowns are nonnegative integers. Each comparison edge prescribes the difference of the two run lengths. This is zero for an ordinary match, $X_j$ at a leaf merging with the inserted root in instantiation $j$, and one at a leaf merging with a successor in induction. Reverse orientations negate these weights.

Prescribe the runs of the arithmetic postulates literally, the detached roots by $X_j$, and those of the end formula by the fixed runs in $A$, adding $N$ at each substituted occurrence of $x$. A solution prints a proof of $A(\bar N)$ on the same lines, since the comparisons reconstruct the exact syntactic substitutions and preserve all variable and binding conditions. It also preserves $h$. Conversely the original proof gives one solution.

Choose a spanning tree in each component. Relative to a chosen vertex, each length is the same unknown base plus the signed sum of weights on its tree path. Require all remaining edges to agree. For components with prescribed values compute the base from one prescription, require all prescriptions to agree and all lengths to be nonnegative. For other components one can always choose a sufficiently large common base. This eliminates every local variable exactly, including over the integers.

Write $z=(N,X_1,\ldots,X_j)$, of dimension $d\le k+1$. By the lemma the resulting inequalities $Bz\le c$ have integer coefficients and right sides bounded in absolute value by
$$
 M=4(2^{b+h}+\#S(A)+2).
$$
Here $\#S(A)$ counts successor symbols. Each test uses at most two tree paths, a further edge and at most two prescriptions. Both signs of equalities are included.

There are only finitely many possible rows and hence finitely many possible systems for fixed $k,h,A$. Their existential projections to $N$ give the asserted finite family. Take exactly the union belonging to realized systems. This proves ultimate periodicity by Presburger arithmetic.

We need one further fact. For each realized proof, PA proves that any solution of the original equations implies $A(N)$, uniformly in its variables. Use fresh arithmetic parameters for the run lengths, replacing a run of length $r$ over the translated term $u$ by $u+r$. At a merger PA proves $(u+r)+s=u+(r+s)$. At an induction step it proves $u+1=Su$. Thus under the equations all required formula comparisons hold up to provable equivalence, by the equality theorem for each fixed formula. A translated substitution instance follows by instantiating with the translated detached term. The translated induction instance follows by induction on the translated matrix with the new parameters held fixed. The arithmetic postulates follow by the fixed lengths. The original generalization conditions persist because none of the old variables occur in the length constraints. This reproduces the proof under those constraints and gives $A(N)$ by the final prescriptions. No line bound is asserted for this new derivation.

The spanning tree elimination is provable in PA as well. Signed sums can be written as differences with negative terms moved to the other side. An unrestricted base can be taken to be the sum of the absolute values of all the offsets. In particular PA proves
$$
 \forall z\,(Bz\le c\ \longrightarrow A(N))
$$
for natural variables in each realized system.

## 4. Slow growth of the overlap height

Include nonnegativity as rows. Put $D=d! M^d$. If $n>D$ is a realized final numeral in this system, the rational polyhedron $Bz\le c$ is unbounded in the $N$ direction. Indeed it is pointed, and if the maximum were finite it would occur at a vertex. Cramer's rule at a vertex gives $N\le D$.

Its recession cone therefore contains a ray with positive $N$ coordinate. To see the quantitative bound, take an extreme ray increasing $N$ in the pointed cone, using the finite vertex and ray decomposition of a polyhedron. The active rows on the ray have rank $d-1$. The signed maximal minors of $d-1$ independent such rows, with overall sign chosen appropriately, give a nonnegative integral direction $w$ with $Bw\le0$ and $1\le w_N\le D$. In dimension one use the unit direction. From the known integer solution $z_0$ the progression $z_0+tw$ is certified by fixed linear inequalities, so PA proves
$$
 \forall t\,A(\bar n+\overline{w_N}\cdot t).
$$

Suppose the universal closure is unprovable and choose a model of PA with a counterexample $\xi$. All standard instances hold there, so $\xi$ exceeds every standard numeral. For each large standard integer $q$ let $L_q=\operatorname{lcm}(1,\ldots,q)$ and choose the standard $n$ in $(q,q+L_q]$ with the residue of $\xi$ modulo $L_q$. This is possible by division with remainder in the model. Since $L_q\le q!$, we have $\log\log n=O(\log q)$.

Take the hypothesized proofs along these values of $n$. Their bounds satisfy
$$
 \log D=O_{k,A}(1+h)=o(\log q).
$$
Thus $D<q<n$ for large $q$. The resulting step $w_N$ divides $L_q$, so the progression from $n$ contains $\xi$ in the model. This contradicts the proved progression statement. $\square$
