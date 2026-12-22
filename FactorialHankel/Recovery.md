# Recovering polynomial relations from synchronized factorial moments

This informal proof assumes Theorem 6.2 of Sayed Barez, [The Factorial Conjecture in all dimensions, version 1](https://hexagonmath.org/2612.05689v1). Neither the preprint nor this deduction is verified here in Lean.

## Simultaneous recovery

Write $L(x^a)=\prod_i a_i!$ and extend linearly over the complex numbers. Fix positive integers $n,s,h,d,k$ and an integer $t\ge0$. Consider $k$ systems. Each consists of between one and $h$ polynomial maps $F_u$ from complex $n$-space to complex $s$-space, with a nonzero polynomial $g_u$ on each source. All coordinate and weight degrees are at most $d$.

For each system put

$$
M_m(P)=\sum_u L(g_u^m P(F_u)),\qquad
I=\{P: P(F_u)=0\text{ for all }u\}.
$$

Thus $I$ defines the Zariski closure of the union of the images. Write $V_j$ for target polynomials of degree at most $j$ and $H=\dim(V_t/(I\cap V_t))$.

**Theorem.** There are integers $B,W$ depending only on the displayed bounds. In every interval of $W$ consecutive nonnegative integers there is a single $m$ for which, simultaneously in every system,

$$
\ker\big[V_t\longrightarrow V_B^*,\quad
 P\longmapsto (Q\mapsto M_m(PQ))\big]=I\cap V_t.
$$

Each system admits a fixed choice of $H$ monomial rows and $H$ monomial columns whose minor is invertible at all the selected indices. The choices can depend on the maps. The width bounds are existential.

### Proof

By the cited Theorem 6.2, a nonzero sequence $\sum_i L(q_i f_i^j)$ with all bases nonzero has a nonzero entry in every window of a fixed length depending only on the number of variables, number of terms and degree bounds on weights and bases. Take maxima over smaller positive term counts as needed.

First test at exponent zero. For $P\in V_t$ outside $I$, discard the components on which $P(F_u)$ is identically zero. On the remaining components the sequence

$$
c_j=\sum_{u\text{ retained}} L(P(F_u)^j)
$$

starts at the positive number of retained components. With unit weights and base degrees at most $dt$, let $U$ be the window length from the input theorem. Some $1\le j\le U$ has $c_j\ne0$. Since $j$ is positive, restoring the discarded terms leaves this value unchanged. Hence $M_0(P P^{j-1})\ne0$. Take $B=t(U-1)$. The reverse inclusion in the kernel identity holds for every exponent by substitution.

Choose monomials $p_i$ representing a basis of the quotient in degree at most $t$. The preceding injection gives monomials $q_j$ of degree at most $B$ such that

$$
D(m)=\det[M_m(p_i q_j)]_{1\le i,j\le H}
$$

has $D(0)\ne0$. Make this selection once per system.

Take the product $A(m)$ of these determinants over the systems. Expand each determinant by permutations and each row by its component choice. Give every row in every system a separate variable block $x_r$. For each resulting term the base is

$$
G=\prod_r g_{u_r}(x_r)
$$

and the weight is the product, with the permutation signs, of the factors $(p_i q_{\sigma(i)})(F_{u_r}(x_r))$ for the corresponding rows and systems. The factorial functional on disjoint blocks multiplies on separated products, directly from the monomial formula. Thus the term equals $L(Q G^m)$ for that weight $Q$. Each base is nonzero.

With $N=\binom{s+t}{t}$ there are at most $nkN$ variables, $(N! h^N)^k$ terms, base degree at most $dkN$ and weight degree at most $d(t+B)kN$. Since $A(0)\ne0$, a second application of the input theorem gives $W$. At any witness every chosen minor is invertible. The maps already kill the relations, so their ranks are exactly the respective quotient dimensions. This proves the theorem.

## Three consequences

**Recovery with errors.** Stack all tests from a window by mapping $P$ to the tuple of its images. The kernel is exactly $I\cap V_t$, since all slices kill it and one suffices. Only target moments through degree $t+B$ are used. In $2e+1$ disjoint windows of length $W$, even if up to $e$ entire slices are arbitrarily corrupted, a polynomial belongs to the relation space exactly when it fails at most $e$ slice tests. Indeed a nonrelation fails at least once in each uncorrupted window. This is an exact membership criterion with no numerical stability claim.

**Border cubature.** At each common witness, representing $M_m$ through degree $t+B$ requires at least $H$ complex point evaluations per system, even in the closure of such representations. An evaluation at $z$ contributes an outer product of the vectors of row and column values at $z$, scaled by its coefficient. A sum of fewer than $H$ terms therefore has zero chosen determinant, a polynomial equation preserved under both ordinary and Zariski closure. For a dense image this gives $\binom{s+t}{t}$.

**Transcendental determinant series.** If every $g_u$ in at least one system is nonconstant, every expanded base $G$ is nonconstant because that system contributes at least one independent row block. By Proposition 5.1 of the same preprint, $\sum_{m\ge0} A(m)z^m$ is transcendental over $\mathbb C(z)$, since its constant coefficient is nonzero and there are no cube variables.

For example, take the union of the coordinate axes parametrized by $(x,0)$ and $(0,x)$. The quotient basis consists of $1$ and the two pure powers in each degree from $1$ through $t$, giving $H=2t+1$. Even with weights $1+x$ and $1-x$, the same windows recover precisely the multiples of the product of the two target coordinates in degree at most $t$.
