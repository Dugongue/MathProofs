# The finite-list threshold for sparse Gram correction

Let $A$ be real symmetric of rank $N$. A correction changes at most $t\ge1$ unordered pairs of distinct scalar coordinates, keeps the diagonal and produces a positive semidefinite matrix of rank at most $r$.

**Theorem.** Suppose $N-r\ge 2t-1$. Then there are finitely many corrections, at most
$$
 3\binom{N}{2t}.
$$
Every correction uses a matching of size $t$. At one fixed set of $2t$ endpoints there are at most three corrected matrices, even allowing the pairing to vary. The local bound three is sharp for every $t\ge2$ on rational unit-diagonal observations. For $t=1$ the sharp local bound is two. At $N-r=2t-2$ a single fixed matching can already support a continuum of corrections.

At $N-r=2t$ the [extremal list theorem](../ExtremalGramLists/README.md) gives a sharper global bound and its equality cases. Here the new case is one less than that maximal drop. The proof describes the lists using at most quadratic radicals. For rational input in the new case, existence is equivalent under parameterized reductions to clique with parameter the edit budget.

## 1. Saturation up to one dimension

Write the correction as $L=A-D$, so $\operatorname{rank}D\ge 2t-1$. Disjointness is forced. Indeed fewer than $2t-1$ incident vertices give insufficient rank. With $2t-1$ incident vertices there must be a path of length two and otherwise disjoint edges. The path block has rank two, again giving rank at most $2t-2$. Thus $D$ has rank $2t$ on the coordinate span $V$ of a matching. The restriction of its inverse form in those coordinates is a direct sum $J$ of hollow two-by-two matrices with nonzero off-diagonal entries.

Put $U=\operatorname{im} A$ and use the inverse pairing $Q(Ax,Ay)=x^{\mathsf T}Ay$. Then $V\subseteq U$. To see this, view $A-D$ as a map on the dual of $U+V$ by restricting a functional to each summand and subtracting the two representing vectors. The kernel injects into $U\cap V$ by their common value. Hence
$$ \operatorname{rank}(A-D)\ge N+2t-2\dim(U\cap V). $$
Losing even one dimension of $V$ would make the required drop impossible.

Let $\nu$ be the negative index of $A$ and $E$ the matrix of the selected coordinate units in a basis of $U$. Denote $E^{\mathsf T}QE$ by $Q_V$. Take the two Schur complements of
$$
 \begin{pmatrix}Q^{-1}&E\\E^{\mathsf T}&J\end{pmatrix}.
$$
Eliminating $J$ gives the middle matrix of $L$ in the ambient basis matrix for $U$, with the same nonzero inertia as $L$. Eliminating $Q^{-1}$ gives $S=J-Q_V$. Since $J$ has inertia $(t,t)$,
$$
 \operatorname{rank}L=N-2t+\operatorname{rank} S,\qquad
 n_-(L)=\nu-t+n_-(S).
$$
Thus if the requested drop exceeds $2t$ there is no solution. Otherwise, subject to the rank cap, the possibilities are exactly
$$
 S=0\quad(\nu=t),\qquad
 S=zz^{\mathsf T}\quad(\nu=t),\qquad
 S=-zz^{\mathsf T}\quad(\nu=t-1),
$$
with $z\ne0$ in the last two cases. Conversely any such choice for which $J=Q_V+S$ is supported exactly on a perfect matching with zero diagonal gives a valid solution by taking reciprocals on that matching. The rank-one possibilities require the extra unit of rank allowance.

## 2. Why three is the limit

Fix the endpoints. A zero diagonal of $Q_V$ forces the corresponding coordinate of $z$ to be zero. If every diagonal entry vanishes only $S=0$ is possible, giving at most one correction. Otherwise the sign $\sigma$ in $S=\sigma zz^{\mathsf T}$ is forced and all absolute values of $z_i$ are fixed by $z_i^2=-\sigma(Q_V)_{ii}$. Write $B$ for the support of $z$.

Any two sign choices on $B$ differ by switching a subset $X$, up to the irrelevant global sign. Every pair between $X$ and $B\setminus X$ then has different entries in the two matrices $J$. The complete bipartite cut is contained in the union of two perfect matchings. Thus for distinct solutions both parts have size at most two. In particular there is uniqueness when $|B|\ge5$.

For $|B|\le2$ there are at most two choices up to global sign. For $|B|=3$ any switch changes a two-edge star. Its center must be matched to different leaves in the two matchings. The third vertex must then be matched outside $B$, but all entries touching the outside are fixed, a contradiction. For $|B|=4$ any nontrivial switch changes a four-cycle. Its four vertices must be paired internally in two different ways. There are just three internal matchings and two solutions cannot have the same one. This proves the local bound. The endpoints have to lie among at most $N$ labels with coordinate units in $U$, giving the global estimate.

For sharpness take four labels, diagonal one and every other entry minus one, so $A=2I-J_4$ with $J_4$ all ones. For each of three perfect matchings change the matched entries to plus one. The result is a rank-one sign Gram matrix and the rank drop is three. For larger $t$, adjoin $t-2$ independent copies of the three-site unit-diagonal example with off-diagonals minus one. Each copy has rank three and changing a fixed pair to plus one gives rank one. The endpoint set is still fixed. For $t=1$, the two-dimensional identity admits either sign as a rank-one corrected off-diagonal.

For the continuum take $t-1$ such three-site examples with fixed changes, and an additional two-dimensional identity block. On the final pair any nonzero real off-diagonal value of absolute value less than one preserves rank two and positivity. The combined drop is $2t-2$ with exactly $t$ changes. This proves the threshold.

## 3. Decision complexity

For rational input at required drop $2t-1$, form an auxiliary graph for the sign test of Section 1. Only labels with $e_i\in U$ are used. Reject impossible negative indices. When $\nu=t$ use $\sigma=+1$ and allow $z=0$, and otherwise use $\sigma=-1$. A vertex is a pair with a choice of the two endpoint values solving the diagonal equations and making $J_{ij}\ne0$. Two vertices are adjacent if their endpoints are disjoint and all four cross entries of $Q_V+\sigma zz^{\mathsf T}$ vanish. All tests are rational calculations and signed square-root comparisons, using signs and squares. Rational elimination and inertia have polynomial bit complexity. A clique of size $t$ gives exactly the required data and conversely every solution supplies such a clique. The graph is for decision: multiple choices of global sign may represent one answer.

For hardness take the hollow inverse construction of [Section 4 of the extremal list theorem](../ExtremalGramLists/README.md), **before** the unit-diagonal augmentation. A clique instance with parameter $h\ge2$ there gives a nonsingular rational observation $A_0$ of negative index $h$ whose inverse is hollow. Existence of $h$ induced matched pairs of nonzero inverse entries is equivalent to the given clique question.

Adjoin an independent identity of size two to $A_0$ and take $t=h+1$ and target rank equal to the new order minus $2t-1$. The negative index is $t-1$, so $S=-zz^{\mathsf T}$ with $z\ne0$. Only the two new labels can have nonzero coordinates of $z$, and no matched edge can join one of them to an old label since the corresponding inverse and product entries vanish. Thus both new labels must be used, paired together. They can be given $z_i=1$ on both, making the new matching entry minus one. The old labels must yield precisely the original induced matching. This is a polynomial reduction with parameter increase one. The hardness assertion here concerns unrestricted rational symmetric observations. $\square$
