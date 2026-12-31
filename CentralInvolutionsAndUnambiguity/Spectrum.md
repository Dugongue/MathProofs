# From a Boolean moment space to an exact rank distribution

Let $k=\mathbb F_2$. Use Boolean polynomial equations of degree at most two, including gates and a true output as needed. Write $c$ for the number of solutions in all variables. Let $D\ge2$ and introduce one coordinate $y_A$ per squarefree monomial $x_A$ through degree $2D$, including the constant. Extend $y$ linearly to these polynomials. Impose all equations $y(x_A g)=0$ for defining polynomials $g$ with $|A|+\deg g\le2D$. Multiplication throughout uses $x_i^2=x_i$. Consider the linear space of symmetric matrices

$$
 M_D(y)_{A,B}=y_{A\cup B},\qquad |A|,|B|\le D .
$$

Different $y$ give different matrices since every index is a union. Write $M_s$ for a principal truncation. The flat-extension principle has an extensive history. Compare [Laurent and Mourrain](https://arxiv.org/abs/0812.2563). The following proof is algebraic over the binary field.

## The small-rank range

**Theorem 1.** For each $2\le s\le D$ put

$$
 L=\sum_{i=0}^{\min(s,D-s)}\binom si.
$$

For $0\le r<L$ the number of rank-$r$ matrices in this space equals $\binom cr$. The matrix is the sum of evaluation outer products of a unique subset of $r$ solutions. That subset is recoverable deterministically in polynomial time in the explicit matrix and equation data. Moreover $y_\varnothing=r\bmod 2$.

**Forcing flatness.** Suppose the rank grows from $M_{s-1}$ to $M_s$. Then some row indexed by an $s$-set $A$ of $M_s$ is independent of the lower rows. Otherwise, by symmetry, both rows and columns would be generated from the lower block with no rank increase. Take a column combination represented by a polynomial $b$ of degree at most $s$ annihilating all lower rows and giving one at $A$.

Use columns represented by $b x_U$ and rows $x_{A\setminus U'}$, for subsets $U,U'$ of $A$ of size at most $D-s$. Their pairing is one exactly when $U'\subseteq U$. Indeed in that case the product with $b$ uses all of $A$, and otherwise a proper subset. Ordered by size this inclusion matrix is triangular with unit diagonal. Thus $\operatorname{rank} M_D\ge L$. It follows that in the asserted range $M_s$ is flat.

**Splitting the flat quotient.** On the space of polynomials of degree at most $s$, quotient out the radical of $(p,q)\mapsto y(pq)$. Call the resulting nondegenerate space $U$. Flatness permits every class to be represented through degree $s-1$. Define $T_i[p]=[x_i p]$ using such a representative. If $p$ of degree at most $s-1$ represents zero, test $x_i p$ against any representative $q$ of degree at most $s-1$. The pairing is $y(p x_i q)=0$, so the definition is independent of the choice. Each $T_i$ is self-adjoint. For low representatives,

$$
 \langle T_iT_j[p],[q]\rangle=y(x_j p x_i q).
$$

This proves commutation and, using the Boolean identities, idempotence. Split successively into images and kernels. Every nonzero joint eigenspace is one-dimensional because $[1]$ is cyclic. Indeed, products through degree $s$ applied to it give all monomial classes, and products act by scalars on each joint eigenspace. Distinct spaces are orthogonal. The component of $[1]$ in each is nonzero with self-pairing one by nondegeneracy and the binary field.

Thus $y$ through degree $2s$ is a sum of distinct point evaluations, one per nonzero joint space, by pairing monomial classes. All these points satisfy every defining equation $g$. Test $g$ against a degree-at-most-$(s-1)$ representative of the component of $[1]$ for one point. Its value is one at that point and zero at the others. The moment constraints apply because $\deg g\le2$ and $s\ge2$. The resulting pairing is the value of $g$ at that point and must vanish.

**Higher degrees.** Let $r=\operatorname{rank}M_D<L$. There are at most $r$ points so far. Subtract their evaluations from $y$. If the difference first becomes nonzero at a set $A$ of size $k_0>2s$, use the $\lfloor k_0/2\rfloor$-subsets of $A$ as rows and their respective complements as columns. Both degrees are at most $D$. The difference matrix has an identity minor there, by minimality. Its rank is at least

$$
 \binom{k_0}{\lfloor k_0/2\rfloor}
 \ge \binom{2s+1}s >2^{s+1}>2r .
$$

The strict binomial inequality starts at $s=2$ and the successive ratio exceeds two. This contradicts subadditivity of rank. Thus all moments agree. The number of decoded points is exactly $r$ by the two rank bounds. Linear algebra constructs the quotient, the operators and each joint space, with at most $\dim U$ nonzero branches per split.

**Converse.** Evaluation columns of any fewer than $2^s$ distinct points are independent through degree $s-1$. In fact a nonempty binary dependence annihilating degree through $j$ requires at least $2^{j+1}$ points. For $j=0$ use the constant. Otherwise split on a varying coordinate, which exists since a single point cannot annihilate the constant. Multiplication by that bit and its complement shows each part annihilates degree through $j-1$. This proves the claim by induction. Therefore for an $r$-subset in range its evaluation matrix $V$ has full column rank already through degree $s-1$. The sum $VV^t$ has rank $r$ since $V^t$ is onto and $V$ is injective. The evaluation map identifies the flat quotient with $k^r$, so the splitting just proved returns exactly this subset. The constant moment gives the parity assertion, also for $r=0$. This completes the proof.

## Consequences for the group construction

At $D=2s$ the formula holds simultaneously at every rank less than $2^s$. For fixed $D$ the entire linear description has polynomial size. On any constant bound $r$ within range the low ranks are therefore controlled by solution subsets, independently of the number of other moments or their ranks.

Use this matrix space in place of the wire pencil of [Kernels](Kernels.md). Coordinate zero is the empty-set monomial, and $a$ is its basis vector modulo the common radical. The equation $M(x,x)=M(a,x)$ holds by the Boolean indexing and characteristic two. If evaluation at $(a,a)$ vanishes throughout the space there is no solution, since every solution gives a normalized outer product. Handle this case directly, without a replacement pencil for a claim about higher ranks. Otherwise the group construction works unchanged. Indeed a nonzero rank-one point is normalized by the diagonal identity. Each entry of its evaluation vector indexed by a monomial is then the product of its singleton entries, by successively moving a variable to the opposite index using the union identity. Thus the gate constraints hold even when the stated range ends below rank one. At ranks below $L$ the linear functionals on $Z$ with $\lambda(z_*)=1$ give exactly the odd subsets of the indicated sizes. Even subsets give $\lambda(z_*)=0$. Here a linear functional corresponds to its matrix via the double dual, and taking the quotient by the common radical preserves ranks.

For an isomorphism circuit with unique encodings of its maps and uniquely computed internal wires, $c$ is exactly the transporter count. For an $M$ row it is exactly the row population. If a nonzero matrix of rank below $L$ is supplied, one can extract actual witnesses and recheck them. The theorem counts and decodes these matrices. It does not require a procedure for finding a low-rank point in an arbitrary linear space.

