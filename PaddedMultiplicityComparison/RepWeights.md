# Occurrence in the full determinant closure when the determinant size grows quartically

Over $\mathbb C$ let $\Omega_n$ be the affine orbit closure of the determinant of size $n$ under all linear changes of its $n^2$ variables. We label polynomial representations on the coordinate ring using positive weights, so its degree-$d$ piece is a quotient of $\operatorname{Sym}^d(\operatorname{Sym}^n V)$ with $\dim V=n^2$. For a partition $\lambda$ of $nd$ write $\mu=(\lambda_2,\lambda_3,\dots)$ and $S=|\mu|$.

**Theorem.** Let $r\ge2$ and $n\ge161r^2$. Suppose $\lambda$ has at most $r+1$ parts.

1. If $S\le n$, the determinant closure has the entire ambient multiplicity of $\lambda$.
2. If $S>n$ and $3S\le rd$, then $\lambda$ occurs on the determinant closure, even without assuming ambient occurrence.

Consequently for $m\ge3$ and $n\ge161m^4$, every irreducible representation occurring in the coordinate ring of the orbit closure of **any** form $L^{n-m}f$ with $f$ of degree $m$ using at most $m^2$ variables and $L$ linear also occurs on $\Omega_n$, in the same degree. The padding variable may be independent or internal. In particular this applies to the permanent. For the permanent of sizes one or two padded to any larger degree the inclusion is immediate by an actual determinant representation.

[Bürgisser, Ikenmeyer and Panova, Theorem 1.4](https://arxiv.org/abs/1604.06431) already treated occurrence in the full closure for internal padding at $n\ge m^{25}$. Their tableau method is the starting point. The small-tail argument below is the trace stable range, as in [Multiplicity gaps and degree bounds, Section 11](https://hexagonmath.org/pdf/2612.00479v1). The main construction here assigns distinct transverse degrees to entire rows at once. It handles all parities together and uses only linearly many coefficient slots per block of quadratic weight. This statement concerns occurrence. Except in the small-tail range it does not compare multiplicities or individual equations.

## Why these weights suffice

Forms with at most $m^2+1$ essential variables have only partitions with at most that many rows in their orbit-closure coordinate rings. Indeed a highest-weight polynomial is a linear combination of products of flag minors on polarized slots, alternating in each column. With too few variables the longest column vanishes under every substitution. Also an evaluation on $L^{n-m}f$ expands into terms with $d(n-m)$ identical vectors $L$. A nonzero term requires separate columns for these, giving $\lambda_1\ge d(n-m)$. Thus $S\le md$. Take $r=m^2$ and apply the theorem. Here highest-weight vectors lift from the quotient by complete reducibility. The column description follows by applying Young symmetrizers to tensor powers and symmetrizing within and between the $d$ groups of size $n$.

## Small tails

Take coordinates $t,y_1,\ldots,y_r$. Every polynomial of the weight in question only uses coefficients of monomials in these variables. On setting the leading coefficient of $t^n$ to one, a homogeneous polynomial of coefficient degree $d$ remains nonzero if it was nonzero, since the missing exponent is uniquely determined. Give the coefficient of $t^{n-j}y^\alpha$, $|\alpha|=j$, weight $j$. The resulting polynomial has weighted degree $S$.

Evaluate on
$$
           \det(tI+\sum_i y_i X_i)
$$
for arbitrary $n$ by $n$ matrices $X_i$. These polynomials belong to $\Omega_n$ since linear substitutions are limits of invertible ones. Newton identities give an invertible weight-preserving triangular change from coefficients of the determinant to coefficients of
$$
             \operatorname{tr}\big((\sum_i y_i X_i)^j\big),
                \qquad 1\le j\le n.
$$
Here the change is performed on formal coefficient variables before evaluation. In weighted degree $S\le n$ the trace monomials are independent. To see this polarize the occurrences of every $X_i$ separately to obtain $S$ distinct matrices. Different trace monomials of the same multidegree give disjoint sums of permutation contractions. A permutation recovers the multiset of color multiplicities on its cycles, which specifies the trace monomial. Coefficients are positive integers. The contractions are independent, since assigning matrix units $E_{a,\pi(a)}$ at the positions $1\le a\le S$ detects exactly the contraction following the cycles of $\pi$. This proves the first assertion, including the trivial case $S=0$.

## A block of quadratic weight

Consider a partition $\nu$ with at most $r$ positive parts and
$$
                 80r^2\le W=|\nu|\le161r^2.
$$
We will realize it as the tail of a highest weight on $\Omega_n$ at some degree $D\le3W/r$. Use the diagram of $\nu$ below the top row. The following labeling of its boxes is useful.

* Every label occurs a distinct number $\beta$ of times, with $\beta\ge r$. There are at most $2r$ labels.
* In the first $h$ rows, where $\nu_i\ge20r$ precisely for $i\le h$, each label occupies boxes in at most one such row. For $j>h$ each positive row $j$ is assigned its own label. All occurrences of that label outside row $j$ are in columns of height at most $h$ in $\nu$.

Indeed, $h\ge1$. Give the short positive rows distinct target counts in the interval $[21r,22r]$. For row $j$ augment its label by $\beta-\nu_j$ boxes from a single long row, always retaining at least $20r$ boxes in that row. Use the rightmost unused boxes. Note that the total space used by short labels, **including** their short rows, is at most $22r^2$. Thus the long rows together still have at least $58r^2$ boxes and some has at least $58r$. The boxes taken lie beyond all short rows. Finally split the remaining length $b\ge20r$ of each long row into two new labels with distinct counts $c,b-c\ge r$ avoiding every count used so far. Of the $b-2r+1$ choices at most $4r+1$ are forbidden by previous counts or equality. This proves the labeling claim.

Put one new top-row box above every column of $\nu$. Partition these $\nu_1$ boxes into groups of size at most $r-1$, using $\lceil\nu_1/(r-1)\rceil$ fresh labels, one per group. The total number $D$ of labels is at most
$$
             2r+\lceil\nu_1/(r-1)\rceil\le 3W/r.
$$
Extend each label to $n$ copies by appending singleton columns on the right, which is possible since every count is at most $W\le n$. This gives shape $(Dn-W,\nu)$.

## Noncancellation

For each column take the alternating tensor of the first basis vectors up to its height, in top-to-bottom order. Group boxes by label and contract against $D$ copies of the same symmetric $n$-tensor. The result is a highest-weight polynomial of the displayed shape if nonzero. Indeed the alternating tensor on an initial segment is fixed by the upper unitriangular group and has the indicated diagonal weight.

For every lower-diagram label $u$ put $M_u=\prod y_i$, taking one factor for each of its boxes in row $i$ of $\nu$, and write $\beta_u=\deg M_u$. Test on
$$
             t^n+\sum_u z_u t^{n-\beta_u} M_u .
$$
Consider the coefficient of $\prod_u z_u$. The singleton columns can only receive $t$. A term with transverse degree $\beta_u$ can therefore be assigned only to a label with at least $\beta_u$ boxes in nonsingleton columns. The top-row labels all have fewer than $r$. The other capacities are the distinct $\beta_u$ themselves, so all assignments are forced by decreasing size. The top-row labels receive pure $t$.

For a short row $j$ all occurrences of $y_j$ in its assigned monomial must go to its own row boxes, since the added positions are in columns too short to use $y_j$. The remaining positions of this label all belong to one long row and carry its variable. The labels confined to a single long row also receive precisely its variable. Thus each contributing term uses the row order in every column. There is a contribution and none has negative sign, proving nonvanishing.

These test polynomials are determinants. Use a matrix with $t$ on the diagonal and directed cycles of lengths $\beta_u$ sharing one central vertex and otherwise disjoint. Give each cycle edge a linear entry so that the signed product around the cycle is $z_uM_u$. This uses $1+\sum_u(\beta_u-1)\le W\le n$ vertices, and extra vertices carry diagonal entries only. A permutation contributing to the determinant uses at most one of the cycles. Its expansion gives the claimed form. Thus the highest weight occurs on $\Omega_n$.

## Assembly

For $S>n$ group columns of $\mu$ greedily, finishing a group when its area first reaches $80r^2$. Each column has height at most $r$. Attach any final remainder to the last completed group. Every group then has area between $80r^2$ and $161r^2$, and the group partitions sum rowwise to $\mu$. Multiply the highest-weight polynomials just constructed. Since $\Omega_n$ is irreducible their product is nonzero on it. Its degree is at most $3S/r\le d$. Multiply by the required power of the leading coefficient of $t^n$ to reach degree $d$, changing only the first row. This proves the second assertion.

The proof is uniform in the coefficient degree. In particular no upper bound on a hypothetical occurrence witness degree is required.
