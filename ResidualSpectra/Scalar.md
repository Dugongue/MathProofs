# Scalarization in the defining characteristic by a square-zero element

For every prime $p$ there is one finitely generated residually $p$ group $G$ with square-zero elements $u_k\in\mathbb F_p[G]$, positive rationals $s_k$ and nonnegative rationals $b_k$ for $k\ge1$ such that any sequence $x_k\in[0,1]$ occurs as
$$
\lim_{n\to\infty} p^{-n}\dim\ker u_k(G/N_n)=b_k+s_k x_k .
$$
All $N_n$ belong to a single residual normal chain with $[G:N_n]=p^n$ for every $n\ge0$. In particular a scalar convolution on finite $p$-groups has an interval of limits in characteristic $p$, even with its square identically zero. The group and the operators precede the choice of real parameters.

## A finite identity

Let $M$ be any $m$ by $n$ matrix over the group algebra of a group $\Delta$ over $\mathbb F_p$, with positive dimensions. We construct a single square-zero element over a direct product with a finite $p$-group whose normalized rank on every product quotient is a fixed affine function of the normalized rank of $M$, with positive slope. Use the regular action as an algebra homomorphism. The superscript $\tau$ below transposes indices **without** applying inversion. This distinction matters over a noncommutative group ring.

Let $H$ be the unitriangular group of degree three over the prime field, $a=I+E_{12}$, $b=I+E_{23}$. Write $B=M^\tau$ and form the rectangular array
$$
C=\begin{pmatrix} B ab&B a\\ I_m b&I_m\end{pmatrix}
$$
over the product with $H$. Here $B$ is $n$ by $m$. Eliminate the identity corner. For $C$ the remaining corner is zero. For $C^\tau$ the remaining corner is $M(ab-ba)$, since the entries from the two factors commute. On a finite quotient $Q$ of $\Delta$ this gives
$$
\operatorname{rank} C=m|Q||H|,\qquad
\operatorname{rank} C^\tau=m|Q||H|+\operatorname{rank} M(Q)\cdot |H|(1-1/p).
$$
Indeed $ab-ba$ is a unit times a difference of an order-$p$ element and the identity, of nullity $|H|/p$. The last product of ranks follows by tensoring over the field.

Put $d=n+3m$, the sum of the row and column counts of $C$, adding dummy indices if needed so that $D=d(p-1)>4$. Adjoin $E=C_p^d$. Its group algebra is the truncated polynomial algebra on $z_i=g_i-1$ with $z_i^p=0$, and top monomial $\Omega=\prod_i z_i^{p-1}$. Use separate indices for rows and columns and set
$$
u=\sum_{i,j} C_{ij}\frac{\Omega}{z_i z_j}.
$$
The quotient notation means deletion of two distinct factors from a monomial. Degree $D-2$ gives $u^2=0$. Multiplication is zero above input degree two. From degree zero it has full column rank since a coefficient equals one. From degree two it has full row rank onto the top component for the same reason. From degree one to degree $D-1$, in the bases $z_i$ and $\Omega/z_i$, its matrix is
$$
\begin{pmatrix}0&C\\ C^\tau&0\end{pmatrix}
$$
with zero dummy rows and columns. Indeed each monomial coefficient can be multiplied only by one of its two missing variables. Different input degrees have disjoint output degrees. Consequently
$$
\frac{\operatorname{rank}u(Q\times H\times E)}{|Q||H||E|}
=\frac{2+2m+(1-1/p)\operatorname{rank}M(Q)/|Q|}{p^d}.
$$
This identity needs no assumption on $Q$.

## Simultaneous realization

Take the group $\Delta$ and matrices of [the pure tower theorem](Pure.md). To accommodate arbitrarily large $d$ use
$$
G=\Delta\times H\times(C_p\wr\mathbb Z).
$$
For each matrix use the first $d$ lamps to realize its copy of $E$. Use the given quotient chain on $\Delta$, keep $H$, and fold the last lamps onto cycles of length $p^j$. These are residual product quotients. For each fixed $d$ the indicated lamps embed at all sufficiently large levels. The regular representation restricts to copies of the subgroup regular representation, so the displayed identity holds with the same normalization. Subtract it from one, substituting the column count minus the normalized nullity for the normalized rank of $M$. This gives the claimed rational offsets and slopes, with $s_k=(1-1/p)p^{-d}$ for the corresponding matrix. Nonnegativity of the offset follows by choosing the zero target.

## No skipped indices

Include the whole group at the start. Between successive terms of any residual normal $p$-tower one may insert normal subgroups giving all intermediate powers of $p$ as indices. Indeed in the finer finite quotient each nontrivial normal subgroup meets the center in a subgroup of order at least $p$ by the class equation. Take a central subgroup of order $p$ there and iterate in the quotient.

Normalized kernel dimensions for **every** matrix are nonincreasing along this refinement. At an order-$p$ step let the kernel of the quotient map act by left translations commuting with the right regular equations. Its fixed solutions are the solutions downstairs. The generator minus identity has $p$-th power zero on the solution space, so its dimension is at most $p$ times the fixed dimension by Jordan form. Divide by the orders. Thus all former limits persist by squeezing, including for the matrices of the pure tower theorem. This is the fixed-space argument of [note 195](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails).
