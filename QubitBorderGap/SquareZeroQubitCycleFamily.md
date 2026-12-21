# Square-zero boundaries of qubit cycle tensor networks in every matrix size

**Theorem.** Let $K$ be any field and $n\ge2$. Put $m=n^2$ and $k=\lceil\log_2m\rceil$. There is an explicit binary tensor $T_n$ on a cycle of $3k$ qubit sites with exactly $2m-1$ nonzero coefficients such that:

1. $T_n$ lies in the algebraic border of the periodic matrix-product-state realization set with bond $n$ between three consecutive $k$-site blocks and internal bond
   $b_j=n\min(2^j,2^{k-j})$ after site $j$ within each block, for $1\le j<k$.
2. $T_n$ has no exact realization with these bonds even over an algebraic closure of $K$.

For $n=2^r$, no binary padding is needed: $k=2r$, the largest internal bond is $n^2$, and the cycle has $6r$ sites. At $n=2$ this is a six-qubit tensor with seven ones and alternating bonds $4,2,4,2,4,2$. The algebraic border means the Zariski closure of the parameter-map image after base change to an algebraic closure. The degeneration is defined over $K[t]$; over $\mathbb R$ or $\mathbb C$ it is an ordinary coefficientwise limit.

**Construction.** Let $V$ have dimension $m-1$, and let $A_0=K1\oplus V$ be the unital algebra with $V^2=0$. In its basis $e_0=1,e_1,\ldots,e_{m-1}$ the multiplication tensor has entries
$$
 T_{000}=1,\qquad T_{0jj}=T_{j0j}=1\quad(1\le j<m),
$$
and zero elsewhere. Thus it has exactly $2m-1$ ones. Embed each of its three $m$-dimensional factors in $(K^2)^{\otimes k}$ by mapping $e_j$ to the $k$-bit word for $j$ and setting all other coefficients to zero. The resulting $3k$-qubit tensor is $T_n$.

**Border membership.** Take the basis of $\operatorname{Mat}_n(K)$ consisting of $I$ and all matrix units $E_{ab}$ except $E_{nn}$. For a parameter $t\ne0$, identify $1$ with $I$ and the $m-1$ basis vectors of $V$ with $tE_{ab}$ for $(a,b)\ne(n,n)$, then pull matrix multiplication back to the fixed vector space $K1\oplus V$. This is an invertible basis change for every $t\ne0$. The structure constants are polynomial in $t$: products involving $1$ stay fixed; a product of two scaled matrix units has coefficient divisible by $t$ in each $V$ direction and by $t^2$ in the unit direction. At $t=0$ the law is exactly $A_0$. Hence the multiplication tensor of $A_0$ lies in the algebraic closure of the three-factor orbit of the matrix-multiplication tensor.

The triangle graph with bond $n$ on every edge and physical dimension $m=n^2$ at every vertex has the matrix-multiplication tensor as its graph tensor, up to transposing the third physical factor. In indices, the cycle triples $(a,b),(b,c),(c,a)$ become multiplication triples $(E_{ab},E_{bc},E_{ac})$. Thus every nonzero-$t$ law has an exact triangle realization.

Binary-expand the three physical factors. Replace each triangle vertex by a chain of $k$ qubit vertices, retaining bond $n$ at the two external ends of the chain. An arbitrary local array belongs to
$K^n\otimes(K^2)^{\otimes k}\otimes K^n$. Across the internal cut after qubit $j$, its matricization has at most $n2^j$ rows and $n2^{k-j}$ columns, hence rank at most $b_j$. Successive rank factorizations over $K$ therefore give a chain realization with the stated internal bonds. Conversely contracting a chain recovers a triangle local array. Every nonzero-$t$ triangle tensor consequently has a realization on the $3k$-qubit cycle, and these tensors converge algebraically to $T_n$. This proves border membership.

**Exact exclusion.** The multiplication tensor of any unital $m$-dimensional algebra has all three flattening ranks $m$: left and right multiplication are injective because evaluating at the unit recovers the argument, and products span the output because $x\cdot1=x$. If $A_0$ had an exact triangle realization with bond $n$, its three local maps from $K^{n^2}$ to $K^m$ would all be invertible. Hence the law of $A_0$ would be isotopic to $\operatorname{Mat}_n(K)$.

For clarity, if $h(x*y)=f(x)g(y)$ is such an isotopy between unital algebras, with invertible linear $f,g,h$ and source unit $e$, then $h(x)=f(e)g(x)=f(x)g(e)$. Therefore $f(e)$ and $g(e)$ are invertible matrices, and $\phi(x)=f(x)f(e)^{-1}$ satisfies $\phi(e)=I$ and $\phi(x*y)=\phi(x)\phi(y)$. The isotope is an isomorphic algebra. But $A_0$ is commutative and $\operatorname{Mat}_n(K)$ is not for $n\ge2$, over any field. Thus $A_0$ has no exact triangle realization, even after extending $K$.

Finally, if $T_n$ had an exact realization on the qubit cycle, contract each $k$-site chain to a triangle vertex and project its padded physical output onto the first $m$ basis words. This would give an exact triangle realization of the multiplication tensor of $A_0$, a contradiction. The same argument works after any field extension.

The theorem supplies an explicit all-characteristic family of border/exact gaps. Nonclosedness of cyclic tensor-network state sets is known more broadly; see [Ye and Lim, Tensor network ranks](https://arxiv.org/abs/1801.02662). No minimality of support, cycle length, or bond dimensions is asserted.

