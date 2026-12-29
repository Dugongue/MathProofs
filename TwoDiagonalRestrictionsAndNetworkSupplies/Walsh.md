# The three-copy controlled-sign question

[Eto, Appendix C, following Corollary C.6](https://arxiv.org/pdf/2612.39031#page=80) asks whether three copies of the controlled-sign tensor give wires of sizes four and five by exact rational restriction. **The answer is no**, even over the complex numbers. In fact we prove an infinite family of exclusions. For three copies the maximum product is at most 16 over the rationals and equals 16 over $\mathbb Q(\sqrt5)$.

Write $N=2^h$, index by the binary vector space of dimension $h$, and put $H_{xy}=\chi_y(x)=(-1)^{x\cdot y}$. The source is
$$
 T_{-1}^{\otimes h}=\sum_{x,y}H_{xy}e_x\otimes e_x\otimes e_y\otimes e_y.
$$
The target $X_{m,l}$ has the analogous formula with an all-ones $m$ by $l$ coefficient array. We allow one product of four local maps, with no additional tensor or degeneration. The arguments use characteristic zero.

## Equality in the dimension bound

If the restriction exists there are matrices $P_x,Q_y$ of ranks at most one with
$$
 \sum_{x,y}H_{xy}P_x\otimes Q_y=I_m\otimes I_l .
$$
Their respective span dimensions $r,s$ satisfy $r\ge m$, $s\ge l$ since the spans contain the identities. Flattening between the pairs gives rank one for a product of the two coefficient maps and the invertible $H$, so $r+s\le N+1$ by the matrix product rank inequality, as in Eto's Theorem C.3.

Suppose $m+l=N+1$. Then $r=m$, $s=l$. In a rank-one basis of the first span, the expression for the identity uses every basis element and both lists of factor vectors are bases. Absorb the coefficients, obtaining the identity as their sum. They are then dual bases, and conjugation takes the basis matrices to diagonal matrix units. Every nonzero $P_x$ is a multiple of one unit. The same holds on the other side. Equivalently, there are disjoint nonempty row groups with weight vectors $u_i$ and disjoint nonempty column groups with weight vectors $v_j$, allowing unused indices, such that
$$
                         u_i^t H v_j=1 \quad\text{for all }i,j .
$$
Every weight on its group is nonzero. Such data also suffice, by sending the corresponding labels to the two copies of the group index and including the weight on one leg. A rank-one array of nonzero block values suffices by rescaling.

## No half and half-plus-one split

**Theorem.** If $h\ge3$, then $X_{N/2,N/2+1}$ and its transpose are impossible.

There are at least two singleton column groups. Translate their labels to $0,d$ with $d\ne0$, absorbing the resulting row signs into the weights. Normalize all row sums to one. On every row group the weighted sum against $\chi_d$ is a common nonzero $c$.

If $c=\pm1$, every group needs at least one row of sign $c$, and the opposite-sign weights in each group sum to zero. There are exactly $N/2$ rows of the required sign, so each group has one. Each nonsingleton group uses at least two opposite rows, leaving at least $N/4\ge2$ singleton row groups. But two singleton rows likewise force every column group to contain a column with a prescribed sign for a nontrivial character. Only $N/2$ such columns exist.

If $c\ne\pm1$, each row group needs both signs. Hence each contains exactly one of each, of weights $(1+c)/2,(1-c)/2$. For any column other than $0,d$, the character sums to zero separately on each of the two parity classes. Summing over row groups therefore gives zero on each remaining column group, contrary to the nonzero constant block values. $\square$

## No three by six split at eight

Take $h=3,m=3,l=6$. We first prove that all three row group sizes are even. Let $V=\langle v_1,\ldots,v_6\rangle$. Then
$$
 HV^\perp=\left\{\sum_i t_i u_i\colon\sum_i t_i=0\right\}
$$
by inclusion using $H^tH=8I$, and equality of dimensions. In any basis of this plane, coordinate evaluations, up to nonzero scalar, give exactly three distinct projective points, with multiplicities the three row group sizes. Unused rows have zero evaluation.

The two dimensions of $V^\perp$ arise either from one triple of columns, or from two disjoint sets of size one or two. Indeed a group of size $s$ contributes $s-1$ and an unused column contributes one. In the triple case, division by the character of the first column shows the projective coordinates depend on at most two binary characters, so all multiplicities are even. The same argument applies whenever the union of the two sets has affine span of dimension at most two.

Otherwise both sets have size two and their internal differences $d,f$ and a difference $g$ between their first elements are independent. In the natural basis the coordinate pair up to scalar is
$$
              (1-c\chi_d,\ \chi_g(1-e\chi_f))
$$
for nonzero $c,e$. All eight sign combinations occur. If neither coefficient equals $\pm1$, finite nonzero slopes occur in opposite pairs, excluding three slopes. If both equal $\pm1$ we get both axes and a pair of opposite nonzero slopes. If only one equals $\pm1$, exchange coordinates so it is $c$. We get an axis and four distinct nonzero slopes $\pm(1+e)/2,\pm(1-e)/2$. This proves the parity claim.

Hence at least two row groups are doubles. There are at least four singleton column labels forming a set $Y$, again translated to contain zero, with every row group normalized to sum one. The row groups have identical nonzero Fourier values at each $y\in Y$. If $Y$ spans dimension two, it is that subspace. Fourier inversion there forces identical row weight sums on each coset of $Y^\perp$. A nonzero coset sum requires three distinct rows in a coset of size two.

If $Y$ spans dimension three, a double with labels $x,x+d$ and weights $a,1-a$ gives values
$\chi_y(x)(a+(1-a)\chi_y(d))$. They equal $\pm1$ precisely when $\chi_y(d)=1$. Thus two doubles have the same difference $d$, since $Y$ spans. Their representatives have character ratio one on $Y\cap d^\perp$ and a constant sign on the rest of $Y$, by equality and nonvanishing. Their difference is therefore zero or $d$, contradicting disjointness.

## Attainment over a quadratic extension

The dimension bound and the exclusions leave product at most 16. Here is an exact $4$ by $4$ construction. Choose a binary linear automorphism $A$ of order three on the two-dimensional binary space, so $A^2+A+I=0$. Group rows $(0,x),(1,Ax)$ and columns $(0,y),(1,A^{-t}y)$ for two-bit $x,y$. Give the first members weight one and the second members $u_x,v_y$. Set $t^2+t=1$, $u_0=0$, $v_0=-(1+t)/t$, and all other $u_x,v_y=t$. A zero weight means omission.

The block value is
$$
 (1-u_xv_y)\chi_y(x)+u_x\chi_y(Ax)+v_y\chi_y(A^2x).
$$
For nonzero $x,y$ the three characters sum to $-1$ and their coefficients are $t$. With row and column types zero and nonzero, the full table of values is
$$
 \begin{pmatrix}-1/t&1/t\\ t&-t\end{pmatrix}.
$$
All entries are nonzero and the table has rank one. Rescale as above. This proves the claim over the quadratic extension. Field descent at the level of asymptotic rates does not provide a one-copy rational construction. We leave rational attainment of 16 open, as well as the full asymptotic rate.
