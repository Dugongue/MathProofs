# How much ambiguity can a recursive description tolerate?

Let $A$ be the zero-diagonal adjacency on an internal set $I$ and let $W$ be a relation on two copies of $I$ given by the [recursive generation theorem](Derivations.md). Define
$$
 r=|I|-\dim \pi_1 W,\qquad
 t=\dim\{v+Au:(u,v)\in W\}.
$$
The first number counts missing input directions. The second counts independent equation errors, including any ambiguity at zero input. There is no bound on the number of wrong equations or the Hamming weight of an error.

**Theorem.** In a nonuniversal host there is a supplied matrix $T$ of bounded width with $\operatorname{rk}(A+T)\le r+t$. Moreover for some diagonal $\Delta$ the entries of $(T+\Delta)^{-1}$ are supplied by fixed ordinary MSO tests. The tests are independent of $r,t$.

**Proof.** Let the two row blocks of the supplied bounded-width generator matrix $L$ be $X,Y$. Select a set $J$ of columns giving a basis of the columns of $X$, and a set $D$ of rows for which $X[D,J]$ is invertible. Use unary marks. Put
$$
 T=Y[:,J]X[D,J]^{-1}\pi_D .
$$
Here the colon denotes all rows and $\pi_D$ is coordinate restriction. On the input domain of $W$ we have $(u,Tu)\in W$. Thus the error on that domain has rank at most $t$. Extending across a complement adds at most $r$ to its rank. The construction includes the empty basis.

A binary diagonal $\Delta$ making $T+\Delta$ invertible exists since the determinant as a polynomial in diagonal bits is multilinear with nonzero full monomial. To query entry $i,j$ of the inverse test feasibility of
$$
 X[D,J]v+x_D=0,\qquad Y[:,J]v+\Delta x=e_j,\qquad x_i=1 .
$$
The first two equations have a unique solution before imposing the bit. To query $T[i,j]$ itself instead use $X[D,J]v=(e_j)_D$ and test the $i$-th bit of $Y[:,J]v$.

Here are details for the ordinary MSO step. The bipartite graph of variables against equations uses marked restrictions of $L$, identity edges and marked diagonal edges. It has bounded width by [joint width](../SeeseOneSided/Covers.md) with the copy links. Use its supplied expression tree and the [two-mark table argument](../SeeseLinks/Sparse.md). In the first system equation leaves contribute no selected bit and check the neighboring parity against zero, toggled at the marked equation $j$. Variable leaves may be selected freely except for the forced bit at $i$ and have no parity constraint. In the second system include all output equations but check only the one at $i$, for parity one. If $j$ is outside $D$ skip the right-hand-side mark. At each node store feasibility by label parities of selected variables and by possible exterior parities at equation labels. At a join, guessing total child parities determines exterior contributions for a child from its own parity vector and the total. The allowed vectors combine by set addition in a finite binary group. Thus their aggregate is a finite commutative monoid calculation. Default child type counts truncated with eventual periods and two extra places suffice to remove up to two affected children, just as in the cited proof. Store unmarked tables and these counts once by unary advice. Recompute only along the two marked ancestor paths. Hence the two predicates use common advice for every query. The interpretation giving $T$ also gives bounded width. $\square$

## Terminal extraction

Suppose $I$ is the interior of a [minimal linkage](../SeeseLinks/Critical.md) of order $k$. All internal diagonals preserve invertibility of the mixed terminal matrix. Use $\Delta$ as the internal diagonal and $C=(T+\Delta)^{-1}$. Then
$$
 \operatorname{rk}\big(1+(A+\Delta)C\big)\le r+t.
$$
If $r+t\le ck$ for a fixed $c$, the [approximate inverse theorem](../SeeseLinks/Sparse.md) supplies partial matchings of unbounded size between the shores as $k$ grows. Its matching formula is independent of $c$. The matrix $T$ need not be symmetric. The inverse regularization in that theorem uses symmetry only of the target $A+\Delta$.

Equivalently,
$
 r+t=|I|-\dim(W\cap\Gamma_A)+\dim\ker(\pi_1|_W),
$
where $\Gamma_A$ is the graph of $A$. Indeed $t=\dim W-\dim(W\cap\Gamma_A)$ and $r=|I|-\dim W+\dim\ker(\pi_1|_W)$. This expresses the budget in terms of exact agreement and vertical ambiguity, without choosing preferred derivations.

## Uniform consequence

In the [simultaneous reduction](../SeeseLinks/Tower.md) fix any finite menu of these recursive descriptions before the selection of the failing matching size. In addition to the conclusions there one can require that **every** allowed description on every inherited minimal sublinkage of order $k$ above the threshold has $r+t>hk$, for any prescribed $h$ in that theorem. The stable families used for emissions must have fixed descriptions and stability bounds across the selected instances.

Indeed for the fixed distance the distant graph and all induced sublinkages are supplied by a bounded number of marks. Include the inverse procedures of the finite menu in the original matching test. The nonuniversal host provides all background width bounds before choosing the failure size. Once it and the distance deletion bound are fixed, choose $h$. The terminal extraction just proved contradicts failure for every sufficiently large inherited order if any procedure meets the error budget. The threshold may grow with $h$. Parameters need only succeed on the chosen sublinkage.
