# Sharp Schatten norm bounds for all prefixes in one ordering

[MathOverflow 490183](https://mathoverflow.net/questions/490183/rearrangement-of-finitely-many-elements-in-schatten-p-classes) asks whether operators with disjoint left supports admit a single ordering in which every prefix satisfies either a square-root or a Schatten-$p$ power bound. The two exponents apply on opposite sides of $p=2$, and the applicable exponent is sharp. We read the displayed normalization as requiring the norm of the full sum to be one, as in the scalar model in the question.

## Theorem

Let $1\le p<\infty$ and $n\ge1$. Suppose $A_1,\ldots,A_n$ belong to the Schatten class $S_p$ of operators between two Hilbert spaces, with pairwise orthogonal ranges. There is a permutation $π$ of $\{1,\ldots,n\}$ such that for every $1\le k\le n$,

$$
\left\|\sum_{j=1}^k A_{\pi(j)}\right\|_{S_p}
 \le \left(\frac{k}{n}\right)^{\min(1/2,1/p)}
 \left\|\sum_{i=1}^n A_i\right\|_{S_p}.
$$

For each $p$ and $k$, equality can occur for every permutation. The same statement holds at $p=\infty$ with exponent zero, by monotonicity of the operator norm on positive operators.

## Proof

First work in finite dimensions. Put $B_i=A_i^*A_i$ and $q=p/2$. Orthogonality of the ranges gives $A_i^*A_j=0$ for $i\ne j$, so for every subset $J$,

$$
\left\|\sum_{i\in J}A_i\right\|_{S_p}^p=
\operatorname{tr}\left(\sum_{i\in J}B_i\right)^q.
$$

Fix a current subset $J$ of size $m\ge2$. Write $X=\sum_{i\in J}B_i$ and $Y_i=X-B_i$. Each $Y_i$ is positive semidefinite and $\sum_{i\in J}Y_i=(m-1)X$.

**Case $0<q\le1$.** Concavity of the scalar power gives concavity of the trace power on positive matrices. To see this directly, diagonalize an average $Y=\sum_i t_iY_i$. For a unit eigenvector $v$ of $Y$, scalar Jensen in the spectral expansion of $Y_i$, followed by scalar Jensen in the weights $t_i$, gives

$$
\sum_i t_i\langle v,Y_i^q v\rangle
\le\sum_i t_i\langle v,Y_i v\rangle^q
\le\langle v,Yv\rangle^q.
$$

Summing over an eigenbasis proves the trace claim. In particular,

$$
\frac1m\sum_{i\in J}\operatorname{tr}Y_i^q
\le\left(\frac{m-1}{m}\right)^q\operatorname{tr}X^q.
$$

**Case $q\ge1$.** For any $0\le Y\le X$ one has

$$
\operatorname{tr}Y^q\le\operatorname{tr}(Y X^{q-1}).
$$

For $q=1$ this is equality. For $q>1$, restrict to the support of $X$, which contains the support of $Y$, and put $C=X^{-1/2}Y^{1/2}$. The inequality $CC^*=X^{-1/2}Y X^{-1/2}\le I$ makes $C$ a contraction, and $C^*XC=Y$. For any unit vector $v$, the spectral coefficients of $Cv$ in an eigenbasis of $X$ have squared moduli summing to at most one. Add the missing weight at eigenvalue zero. Scalar convex Jensen gives

$$
\langle v,C^*XCv\rangle^q\le\langle v,C^*X^qCv\rangle.
$$

Sum over an eigenbasis of $Y$ and take the trace cyclically to obtain the asserted inequality. Consequently,

$$
\frac1m\sum_{i\in J}\operatorname{tr}Y_i^q
\le\frac1m\operatorname{tr}\left[\left(\sum_{i\in J}Y_i\right)X^{q-1}\right]
=\frac{m-1}{m}\operatorname{tr}X^q.
$$

In either case, at least one term of the average meets its upper bound. Delete that index, then repeat on the remaining subset until there is a singleton. Label the index deleted from the $m$-element subset $π(m)$ and the last singleton $π(1)$. Taking $p$-th roots of the bounds on each deletion and multiplying the resulting factors from $n$ down to $k$ proves the simultaneous prefix assertion.

For general Hilbert spaces, restrict the common input space to the closed span of the right singular vectors of the $A_i$, which is separable, and project onto an increasing sequence of finite-dimensional subspaces with dense union there. The operators $A_iP_d$ retain orthogonal ranges and converge to $A_i$ in $S_p$ by finite-rank approximation. Apply the finite-dimensional result to each family $A_iP_d$, with the common output restricted to the sum of their ranges. One of the finitely many permutations occurs along an infinite subsequence, and each norm inequality passes to the limit on that subsequence. At $p=\infty$ use $\sum_{i\in J}B_i\le\sum_iB_i$ directly.

## Sharpness

Take orthonormal $e_1,\ldots,e_n$ in the output space. If each $A_i$ maps a fixed common unit vector $f$ to $e_i$ and is zero on $f^\perp$, every subset of size $k$ has norm ratio $(k/n)^{1/2}$, because its sum has a single singular value $\sqrt k$. If instead $A_i$ maps the $i$-th member $f_i$ of an orthonormal input family to $e_i$ and is zero on $f_i^\perp$, the sum on a $k$-element subset has $k$ unit singular values. The ratio is $(k/n)^{1/p}$, with exponent zero at $p=\infty$. Selecting the larger ratio for each $p$ proves sharpness.

The square-root bound for $p>2$ can fail even when the common right support has dimension two and $n$ is arbitrarily large. For even $n$, map a unit vector $f_1$ to each of half of the $e_i$, and an orthogonal unit vector $f_2$ to each of the other half, one operator per $e_i$. The full sum has the two singular values $\sqrt{n/2}$, while each singleton has norm one, giving ratio $2^{1/2-1/p}/\sqrt n>1/\sqrt n$.

The related [MathOverflow 490128](https://mathoverflow.net/questions/490128/rearrangement-in-finite-dimensional-l-2-and-schatten-p-classes) credits te4 for the scalar square-sum ordering. The proof here uses scalar Jensen and spectral decompositions to give the simultaneous operator bound for every $p$.
