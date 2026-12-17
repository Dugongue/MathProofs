# All symbolic orders of a flagged block matrix ideal

Fix a field and independent variables in the matrix

```math
 X=\begin{pmatrix}D&Y\\ Z&A\end{pmatrix}
```

with row blocks $m,t$ and column blocks $n,t$. Write $R_0=S_0=0$ and let $R_i$ for $1\le i\le m$ and $S_j$ for $1\le j\le n$ increase weakly in steps of zero or one. Put $r=R_m,s=S_n$ and assume $r+s\le t$.

Let $Q$ impose $D=0$, rank at most $R_i$ on the first $i$ rows of $Y$, rank at most $S_j$ on the first $j$ columns of $Z$, and rank at most $t$ on all of $X$. The equations use the corresponding minors.

**Claim.** This ideal is prime. For every antidiagonal order and every $f\ge1$,

```math
 \operatorname{in}(Q^{(f)})=(\operatorname{in}Q)^{(f)} .
```

Moreover a Gröbner basis, allowing redundant elements, consists of products of the following factors of total weight at least $f$:

| Factor | Weight |
|---|---:|
| Entry of $D$ | $1$ |
| Size $k$ minor in the first $i$ rows of $Y$ | $(k-R_i)_+$ |
| Size $k$ minor in the first $j$ columns of $Z$ | $(k-S_j)_+$ |
| Size $k$ minor of $X$ | $(k-t)_+$ |

Only products minimal under deletion of factors are needed, so the basis can be finite. The weight options for a factor are alternatives, never added on the same occurrence.

## Identify the first-order ideal

Use the partial permutation with rooks as follows. At each jump $R_i=u$ put a rook in $(i,n+u)$. At each jump $S_j=v$ put one in $(m+v,j)$. Finally put rooks in $(m+s+k,n+r+k)$ for $1\le k\le t-r-s$.

In the northeast and southwest blocks the northwest rank table of these rooks is $\min(R_i,\beta)$ and $\min(S_j,\alpha)$ respectively, where $\alpha,\beta$ count rows and columns past the first blocks. Inside the southeast block the rank table is

```math
 \min(\beta,r)+\min(\alpha,s)
  +\min((\alpha-s)_+,(\beta-r)_+,t-r-s)
 =\min(\alpha+\beta,r+\alpha,s+\beta,t).
```

The latter bounds follow respectively from the zero block, the top row bound, the left column bound and the total bound. The same implications hold ideal-theoretically by Laplace expansion: a minor longer than $r+\alpha$ requires more than $r$ top rows on the top side after expansion, and similarly for the other bounds. Modulo the zero block no nonzero term of size above $\alpha+\beta$ survives. Conversely the specified conditions occur in the rank table by taking full widths and heights and the final corner. Thus this is precisely the matrix Schubert ideal.

We use the antidiagonal theorem of [Knutson and Miller, Theorem B](https://annals.math.princeton.edu/wp-content/uploads/annals-v161-n3-p04.pdf) and the usual prime description by northwest minors. For clarity the partial permutation version follows by filling unused original rows with new columns in order and unused original columns with new rows in order. The resulting square permutation has the same table on the original rectangle. On corners extending right of it the rank is bounded by the old full-width rank plus the extra columns, capped by the row count, with equality by construction. The downward version is identical. At doubly extended corners the rank equals the original rook count plus both extra lengths. Laplace expansion therefore gives the extended ideal from the old one. At the level of initial monomials a violating antidiagonal loses at most the number of extra rows and columns on restriction, so still contains a violation in the original rectangle. It suffices to restrict one antidiagonal order from the completed square. For any other antidiagonal order on the rectangle, the same monomial ideal is contained in the initial ideal by the northwest minors, and equality follows by the common Hilbert function.

## The faces of the squarefree initial ideal

Order matrix cells by strictly increasing row and strictly decreasing column. Thus chains are antidiagonals. The cells of $D$ are forbidden. For the other cells assign the intervals

```math
 Y_{i,\beta}:[1,R_i],\qquad
 A_{\alpha,\beta}:[1,t],\qquad
 Z_{\alpha,j}:[t-S_j+1,t].
```

Remove cells with empty intervals as forbidden variables. Both endpoints increase weakly along chains. A chain that stays in $Y$ has capacity the bound at its last row, one staying in $Z$ has capacity the bound at its first column, and every other chain has capacity $t$. In fact once a chain has entered $Z$ it cannot leave, and a chain entering $Y$ must have begun there.

A face is precisely a support satisfying all these chain tests. The tests are necessary by the given minors. They suffice by the rank table: inside a southeast corner at most $\alpha$ cells lie below the top block and at most $\beta$ to the right of the left block. Thus the length is bounded by all four terms of the minimum. The other corners give just the two stated flag tests and the forbidden variables.

## Higher orders

A minor of size $k$ on a matrix of residue rank at most $u$ belongs to the $(k-u)_+$ symbolic power by pivoting over the local ring at the prime and expanding the determinant. Products in the table therefore have the stated lower orders.

For the reverse bound, let $g\in Q^{(f)}$ have initial monomial $x^a$. Every Hasse derivative of $g$ of order below $f$ lies in $Q$: clear a denominator outside $Q$, apply the Taylor product formula and induct on order. Given a face of $\operatorname{in}Q$, differentiate away all exponents outside it. The leading term survives with coefficient one relative to its old coefficient, since each differentiated variable is removed completely. All other surviving monomials stay smaller by multiplicativity. If fewer than $f$ factors were removed, this gives an element of $Q$ with leading monomial supported on the face, impossible. The identical face inequalities describe $(\operatorname{in}Q)^{(f)}$ because each minimal prime of the squarefree ideal is generated by the variables outside a facet.

Finally suppose a monomial satisfies these inequalities. Each occurrence of a forbidden variable contributes one. On the remaining support, [the chain lemma](Chains.md) packs chains with total excess equal to the minimum weighted deletion cost to reach a face. Each positive-excess chain is the antidiagonal of a minor from the indicated table, with weight equal to that excess. The product of these minors and forbidden variables has leading monomial dividing the original monomial, and has total weight at least $f$. This proves both the identity of initial ideals and the asserted generating result in every characteristic.
