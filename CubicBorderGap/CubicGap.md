# Constant-factor gaps for binary symmetric cubics

This note uses the diagonal invariant $b$, the fixed rational six-row table $P$, its leading block $B$ and the constants $v,\lambda$ from [the complete cubic proof](CubicDiagonal.md). The diagonal choices in the affirmative case will be real, with no deletions. The negative lower bounds allow arbitrary complex diagonal choices and deletions.

**Theorem.** There is a constant $\gamma>1$ such that the following distinction is NP-hard. The input is a fully specified symmetric zero-one three-tensor and an integer $r$.

* Its real Euclidean symmetric border rank is at most $r$.
* Its ordinary complex border rank is greater than $\gamma r$.

The negative conclusion includes complex border cactus rank by [Ganz's common-subspace theorem](https://hexagonmath.org/pdf/2612.02657v1#page=10). The same gap therefore applies to complex symmetric border rank. The input tensors have the form associated to

$$
 \sum_{i=1}^N x_i^3+6z\sum_{\{i,j\}\in E} x_i x_j
$$

for simple graphs of uniformly bounded degree. The coordinate $z$ is shared over the whole graph. Here the gap concerns ranks on the exact input. A perturbation claim would need a separate argument.

## A sparse array of binary decisions

Use the bounded-occurrence satisfiability gap in [Feige, *A threshold of ln n for approximating set cover*, Theorem 1](https://thibaut.horel.org/submodularity/papers/feige1998.pdf#page=7). For some constants $D_0$ and $\eta>0$ it is NP-hard to distinguish satisfiable instances of bounded-occurrence 3-CNF from ones where every assignment violates at least $\eta m$ of the $m$ clauses. Write a literal as $b_i$ or $1-b_i$ for a Boolean unknown $b_i$. Replace each clause by the equation saying the sum of its literals is $1+s+t$, where $s,t$ are fresh Boolean variables. This has a solution in the two new bits exactly when the clause holds. We obtain $m$ equations

$$
 \sum_i a_{ji} b_i=t_j
$$

of bounded support $s_0$, bounded coefficients and bounded occurrences $D$. Zero coefficients can be omitted. Every assignment to the enlarged variable set still violates at least $\eta m$ equations in the negative case. Discard unused variables.

Use one independent copy of $B$ per unknown and two probe indices $X_j,Y_j$ per equation. For a probe $p$ put a column $c_{ip}v$ on block $i$, where $c_{iX_j}=1$ and $c_{iY_j}=a_{ji}$ if $a_{ji}\ne0$, with both zero otherwise. Prescribe

$$
 Q_{X_jY_j}=\lambda\sum_i a_{ji}-t_j .
$$

These probe pairs are called the equation pairs. For each other unordered pair $p,q$ and each original bit $i$ with $a=c_{ip}c_{iq}\ne0$, install one additional copy of $B$ with probe coefficients $1,a$ at $p,q$ respectively and zero at every other probe. Prescribe

$$
 Q_{pq}=\sum_i c_{ip}c_{iq}(2\lambda-1)
$$

over original bits. All distinct five-row blocks are mutually uncoupled. The diagonal entries of $Q$ may be zero throughout. Write $M$ for the total number of blocks. Since each original bit touches at most $2D$ probes and each probe sees at most $s_0$ original bits, $M=O(m)$, the off-diagonal support has bounded degree, and only a fixed finite set of rational entries occurs.

For a satisfying assignment give block $i$ the completion with sixth diagonal $\lambda-b_i$. For each additional block associated with $i,p,q$ use the complementary bit $1-b_i$. The two contributions to that off-diagonal entry sum to $a(2\lambda-1)$. The prescribed equation pairs are correct by the equations. Thus all probes extend inside the column spaces, since their diagonals can be filled with the values of their prescribed linear combinations. This gives rank $3M$.

## Quantitative recovery

Let the complex diagonal and deletion cost be $3M+h$. We recover an assignment violating at most $C h$ equations, for a constant $C$ independent of $m$. First separate the surviving probe rows from the old rows and write the completion as

$$
 \begin{pmatrix}A&L\\L^\top&C_0\end{pmatrix},\qquad
 A=\bigoplus_i A_i.
$$

Here $A_i$ retains the diagonal completion after any deletions on its five-row block. With $d_i$ local deletions, $d_i+\operatorname{rank} A_i\ge3$ by the lemma on the fixed table. Consequently at most $h$ blocks exceed their floor and at most $h$ probes are deleted.

On each block choose a symmetric generalized inverse $G_i$ with $A_iG_iA_i=A_i$, by congruence to a nonsingular part and a zero part. Set $G=\bigoplus_iG_i$. Subtract $GL$ times the old columns from the probe columns, with the matching operations on rows. The probe matrix becomes

$$
 C'=C_0-L^\top G L.
$$

The remaining coupling $L'=(I-AG)L$ lies in the chosen complement to the image of $A$; take $G_i$ from the congruence decomposition with inverse on the nonsingular block and zero on the rest. In these bases the nonsingular part splits off, leaving a matrix with blocks $0,L', (L')^\top,C'$, up to the invertible change of basis on the old rows. In particular

$$
 \operatorname{rank} C'\le h,\qquad \operatorname{rank}L'\le h.
$$

Both matrices have a constant bound $D_1$ on the number of nonzero columns per row. Indeed the inverse operation is within blocks of size five, and a nonzero entry in the correction can connect only two probes touching a common block. A matrix of rank at most $h$ with at most $D_1$ entries per row has at most $D_1 h$ nonzero columns, by taking a row basis.

Discard equations with a deleted probe or a nonzero probe column in $L'$ or $C'$. Discard also those touching an original block exceeding its floor. This removes at most $(1+2D_1+D)h$ equations. For any remaining occurrence of an original bit $i$, the column at $X_j$ ensures the retained part of $v$ is in $\operatorname{im} A_i$. Appending the sixth index inside the column span as in [the completion lemma](CubicDiagonal.md) forces $d_i=0$ and $v^\top G_i v=\lambda-b_i$ for a well-defined bit $b_i$. It is one and the same value at all surviving occurrences. Set any remaining unassigned bits arbitrarily. On each surviving equation pair, $C'_{X_jY_j}=0$ and none of the additional blocks touches both of these probes. Hence $\sum_i a_{ji} b_i=t_j$.

This proves $b(Q)\ge3M+\eta m/(1+2D_1+D)$ on negative instances. There is no condition-number assumption in this exact argument.

## Removing signs and weights

First clear a common fixed denominator by multiplying $Q$ by a nonzero integer. This changes neither $b(Q)$ nor the existence of the real rank-$3M$ completions. We give an exact replacement for a unit of integer off-diagonal weight between two old indices. Multiple replacements between the same pair use distinct private triples.

To contribute $-\sigma$ with $\sigma\in\{1,-1\}$, use three new indices with all off-diagonal entries $\sigma$ between them. Join each by entries $1$ to both old indices and zero elsewhere. Suppose $R$ denotes the matrix after removing that unit of weight from the old pair. The enlarged invariant equals $1+b(Q)$, where $Q$ denotes the matrix before the replacement. The rationale is that the private rank-one block $\sigma\mathbf1\mathbf1^\top$ contributes the Schur correction $-\sigma ww^\top$, with $w$ the indicator of the two endpoints. Any diagonal change on the old indices is free.

For the upper bound use precisely that rank-one completion and whatever deletions and diagonal corrections the old problem requires. To prove the reverse bound, fix all deletions and diagonal entries of the enlarged problem. On the private triple let $j$ be the number deleted and $A$ the remaining block. Its cost $j+\operatorname{rank}A$ is at least one, with equality only for the stated full rank-one completion. This follows from the three off-diagonal entries, which determine the diagonal of a rank-one symmetric matrix by taking two cross entries and dividing their product by the third.

Write $u$ for the all-ones column on the retained private indices and $w$ for the retained endpoint indicator. If $u\in\operatorname{im}A$, elimination gives the old retained block $R'$ corrected by $-\beta ww^\top$, for some scalar $\beta$. Here $R'$ includes its chosen diagonal. At private cost one, $\beta=\sigma$. Otherwise the rank difference from using $-\sigma ww^\top$ is at most one and is paid for by the excess private cost. The case $w=0$ is immediate without requiring $u\in\operatorname{im}A$.

If $u\notin\operatorname{im}A$ and $w\ne0$, eliminate the nonsingular part. The remaining coupling to the private radical has rank one and gives a nonsingular two-by-two pivot on a radical direction and a single old direction off $\ker w^\top$. The residual on $\ker w^\top$ is the original restriction of $R'$, since the pivot has a zero diagonal entry on the radical direction and the other old directions couple only to its partner. This gives rank

$$
 \operatorname{rank} A+2+\operatorname{rank}(R'|_{\ker w^\top}).
$$

The rank of $R'-\sigma ww^\top$ is at most the same final two summands by restoring one row and column. Thus every case pays at least one plus the original optimum, including the costs of the original deletions.

Replace every integer edge by the required number of these triples, leaving the original pair entry zero. The only resulting negative entries are edges of a private negative triangle. Replace each such negative edge once more using a positive triangle. The final off-diagonal entries are all zero or one. With $g$ triples used the invariant has increased by exactly $g$. All affirmative real completions lift with no deletion. Both dimension and support are still linear in $m$ and maximum degree stays bounded because each of the two stages has uniformly bounded expansion. Denote the final zero-diagonal adjacency matrix by $Q'$ and its size by $N$.

## The cubic

Use $F_{Q'}$ and $r=N+3M+g+2$. On affirmative instances the upper half of (1) in [the complete cubic proof](CubicDiagonal.md) applies over the reals with a rank-$3M+g$ completion. On negative instances the lower half gives at least

$$
 N+3M+g+\frac{\eta m}{1+2D_1+D}.
$$

Since $r=O(m)$, some fixed $\gamma>1$ works for all sufficiently large instances. The finitely many smaller instances may be excluded by taking a fixed number of disjoint copies of the formula at the outset, preserving its gap. The tensor entries are zero or one in the symmetric array convention. All three slots participate in one tensor and the negative bound allows arbitrary, even nonsymmetric, approximating terms.
