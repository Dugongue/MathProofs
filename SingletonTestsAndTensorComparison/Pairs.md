# Finding a second point using independent pairs

Consider $m_0$ Boolean quadratic equations in $n$ bits. A dimension $d>0$ is given. The promise is either one supplied point or that point together with a disjoint affine $d$-flat. We also allow the analogous empty-versus-flat promise. Neither the offset nor the direction of the extra flat is supplied.

**Theorem 1.** Suppose the polar space has a supplied spanning list of rank-two alternating forms, given as combinations of equation polars. Zero polars may be ignored. Write $r$ for its noncommutative rank and $\delta=n-r/2-d$. If $\delta<0$ the large case is impossible. Otherwise there is a deterministic decision and point-finding algorithm in time
$$
                  2^{O(\delta^2)}(n+2)^{O(\delta)}\operatorname{poly}(N),
$$
where $N$ is explicit input length. In particular constant deficiency suffices. More generally, given $m$ independent coordinate pairs as defined below, arbitrary additional quadratics are allowed with the same time bound using $t=n-m-d$ in place of $\delta$.

We prove a one-sided search guarantee. If the algorithm succeeds it has at least $2^d$ distinct solutions and can obtain one outside a specified singleton. If a solution $d$-flat exists, it succeeds. Its auxiliary trials are deterministic enumeration. They need not be unique.

## 1. Many independent pairs

Each rank-two alternating form has the shape $a\wedge b$, with $a,b$ linearly independent covectors, by elimination. A matching is a collection of pairs whose combined list of covectors is independent. Compute a maximum matching in deterministic polynomial time by [linear matroid parity](https://arxiv.org/abs/1905.13371). Denote its size by $m$. For the broader connection of this problem to noncommutative rank see [Oki and Soma](https://arxiv.org/abs/2207.07946).

Suppose a solution flat has direction $L$. Every listed pair restricts on $L$ to a pair of rank at most one, by isotropy. For each nonzero restriction of the associated map $L\to V^*$, change the two covectors within their plane so that $a_i$ vanishes on $L$ and $\beta_i=b_i|_L$ is nonzero. Then the restricted map is $a_i\otimes\beta_i$. Write $I$ for the remaining indices of nonzero maps.

In a block blow-up of block multiplicity $h$ achieving rank $hr$, restricting the domain to $L^h$ costs at most $h(n-d)$ in rank. For any $J\subseteq I$ the restricted rank is at most
$$
            h\big(\dim\langle a_i:i\in J\rangle+
                         \dim\langle\beta_i:i\in I\setminus J\rangle\big)
$$
by bounding the first part on its image side and the rest on its input side. By the linear matroid intersection min-max theorem there is a common independent selection of at least $r-(n-d)$ indices. For these indices the original planes form a matching. Indeed restriction to $L$ first proves independence of the $b_i$ modulo the annihilator, then independence of the $a_i$ finishes. Consequently
$$
                       0\le t=n-m-d\le 2\delta.
$$
The left inequality holds because each chosen pair contributes at most one dimension to the projection of $L$. Failure of either bound excludes the large case with the stated spanning hypothesis. With arbitrary additional polars we just use the left inequality and the actual $t$.

## 2. Coordinates and exceptional blocks

Extend the matching to coordinates. Include a corresponding combined equation for every matched polar. It has the form $x_{j1}x_{j2}$ plus an affine function of all bits. There are $m$ pair blocks, and the remaining $n-2m$ bits are singleton blocks. Write $k=n-m=d+t$ for the number of blocks.

Each projection of the true flat lies in an affine line on its block, allowing an arbitrary line through a constant projection. A singleton block has just one possible line. In the product of these lines there are $d$ blocks giving independent coordinates on the flat, called free blocks. Enumerate the other $t$ blocks and their affine lines. Substitute these lines on the exceptional blocks, writing $R$ for their joint direction, of dimension $t$. The other blocks are still unrestricted, with ambient spaces $E_j$. In a correct trial the flat direction is a graph, with a basis of columns
$$
                           w_j\in E_j\oplus R
$$
one per free block, each projecting nontrivially to $E_j$. Throughout the proof polars and equations are pulled back under all substitutions, and affine equations used for substitution are enforced.

## 3. Reducing exceptional coordinates

For the argument on a correct trial put
$$
         R_0=\{r_0\in R:B_i(r_0,L)=0\text{ for every }i\}.
$$
The linear tests $B_i(-,w_j)|_R$ have joint kernel $R_0$. At most $t$ columns $w_j$ suffice to obtain that kernel by selecting a basis of the tests. Enumerate the column indices and their values in $E_j\oplus R$. For each trial compute the common kernel on $R$ of all tests with those columns. Impose on an unknown solution $x$ the equations
$$
                       B_i(x,w_j)=q_i(w_j)+q_i(0)
$$
for these selected columns. They hold throughout the true flat. Use independent rows on $R$ to determine its coordinates modulo $R_0$ as affine functions of free blocks. Keep any remaining tests as equations.

Let $R_1$ be the common radical on $R_0$ of all polar restrictions to $R_0\times R_0$. For $s\in R_0$ each $B_i(x,s)$ is constant on the true flat. Choose tests on a basis of $R_0$ whose restrictions span the dual of $R_0/R_1$ and enumerate their constant bits. This determines the rest of the exceptional coordinates modulo $R_1$ affinely. Inconsistent choices may be discarded.

We now have free block variables $u$ and residual variables $v\in R_1$. There are no quadratic terms solely in $v$. For a free pair $j$ its matched equation remains
$$
           u_{j1}u_{j2}+\lambda_j(u)+\ell_j(v)+c_j=0                 \tag{1}
$$
with linear $\lambda_j,\ell_j$. In a correct trial the flat still projects to the product of $d$ affine lines. Its graph directions in these coordinates have the form $(l_j,v_j)$ with $l_j$ nonzero on just block $j$. Every polar pairs $R_1$ trivially with these directions, by $R_1\subseteq R_0$ and the choice of $R_0$.

## 4. Determining all lines that interact with residual variables

Call a free block touched if a polar on $R_1\times E_j$ is nonzero. For a correct trial the vectors $l_j$ are in the common kernel in $E_j$ of all these pairings, because all polars vanish on $R_1\times R_1$. A touched singleton or a zero common kernel is impossible. On a touched pair the one-dimensional direction and its nonzero vector $l_j$ are therefore known.

For such a pair, the derivative of (1) for another pair $k'$ along $(l_j,v_j)$ gives
$$
                      \ell_{k'}(v_j)=\lambda_{k'}(l_j).
$$
If $\ell_j$ is spanned by the other matched forms, this determines $\ell_j(v_j)$. Otherwise enumerate this one bit. There are at most $\dim R_1$ indices requiring enumeration since their forms are independent. The derivative of the matched equation at $j$ now fixes its line via
$$
          u_{j1}l_{j2}+u_{j2}l_{j1}
              =l_{j1}l_{j2}+\lambda_j(l_j)+\ell_j(v_j).
$$
This uses that the correct direction can be added at every point of the flat. Restrict each touched block to its determined affine line. All remaining occurrences of $v$ are now linear with constant coefficients.

Choose free pairs whose forms $\ell_j$ make a basis of the span of **all** matched forms on free pairs. For any chosen pair whose line has not yet been fixed, enumerate that line too. These chosen matched equations are now affine since each chosen pair has only one bit. Use them to express $v$ modulo the common kernel of the $\ell_j$ by affine substitution. The remaining kernel coordinates occur only in equations other than the free matched equations and only linearly. Eliminate them by linear row operations. This projection is exact, since every accepted point of the projected system has a lift obtained by a linear solve.

## 5. Finishing at equality

Suppose $h$ free pairs still have two unrestricted bits. All other free blocks have one. The projected system has $d+h$ bits and $h$ matched equations with polar sum of rank $2h$. The free matched equations survived because they did not involve the last kernel coordinates. A correct trial retains a solution flat of dimension $d$, exactly the upper bound from this polar.

Apply the [algorithm for a specified polar](../RankOnePopulationsAndUniqueMaxima/Flats.md) to find such a projected flat. This also covers $h=0$, where the full ambient space is tested. Every point lifts. Two distinct points suffice to avoid the anchor, since their lifts are distinct. The lifts need not form a flat for soundness. Conversely the trial following any actual solution flat passes all steps.

The exceptional block indices and at most $t$ graph column indices cost $(n+2)^{O(t)}$. Each chosen graph column takes $O(t+1)$ bits. The remaining line choices and constants cost $O(t+1)$ bits altogether. All other operations are polynomial. This proves the theorem.

## 6. Dense linear dependencies

Here is a variant with no input-size exponent depending on $t$. Suppose a witnessing flat admits choices of the block lines with these two properties for $0<\gamma\le1$.

1. In the $k$ line coordinates, every nonzero linear functional annihilating the direction has support at least $\gamma k$.
2. For the choice of exceptional blocks in any valid coordinate basis as in Section 2, every $s\in R\setminus R_0$ has some nonzero pairing $B_i(s,w_j)$ for at least $\gamma d$ different indices $j$, allowing $i$ to depend on $j$.

The running time can then be bounded by
$$
                  2^{O(t^2+t\log(1/\gamma))}\operatorname{poly}(N)
$$
for $t\ge1$. To see this, for a universe of size $M$ produce a polynomial list of samples of size at most $s=\lceil 4\cdot2^t/\gamma\rceil$. If $s\ge M$ take the universe. Otherwise use a field of power-of-two size between $M$ and $2M$, evaluate all affine maps on $s$ distinct inputs and ignore outputs outside the universe. Under a uniform map the evaluations are pairwise independent. A set of size at least $\gamma M$ has expected hit count at least $\gamma s/2$ and variance at most the mean. The probability of missing it is at most $2/(\gamma s)$. Hence some listed sample meets any given family of at most $2^t$ such sets simultaneously.

Apply this first to the nonzero dual supports in property 1. The sampled coordinates support a full set of pivot columns for the $t$ independent relations, so some choice of exceptional blocks among them works. For that choice apply the same reasoning to the nonzero pairing supports in property 2. Some sample suffices to determine $R_0$, and at most $t$ columns in it suffice. Enumerating the two index lists only within these samples gives the bound. For $t=0$ Section 5 suffices directly. No promise verification is required for soundness.
