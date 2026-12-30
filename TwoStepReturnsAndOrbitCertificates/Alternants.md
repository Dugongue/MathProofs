# Signed support counts retain all matching numbers

Let $F,H$ be simple graphs on $[n]$ for $n\ge1$ with $m$ edges each. Write $d_i=\deg_F(i)$ and $\vec E(H)$ for both orientations of all target edges. Use the Laurent polynomial
$$
P=\det[u_{ia}w_{ia}^{-(1+d_i)}]
\det[u_{ia}^{-1}w_{ia}^{-(1+d_i)}]
\prod_i\left(\sum_a w_{ia}^2\right)
\prod_{\{i,j\}\in E(F),\,i<j}
\left(\sum_{(a,b)\in\vec E(H)} w_{ia}^2 w_{jb}^2\right).
$$
Take $M=2n^2$ variables, absolute degree bound $D=1+6n+8m$ and mass bound $B=(n!)^2 n^n\max(1,2m)^m$. Write
$$
W(z)=\sum_\alpha [X^\alpha]P\,z^{|\operatorname{supp}\alpha|},
$$
where $X$ denotes all variables. Its constant term counts isomorphisms. Indeed zero $u$ charges force the same permutation in both determinants, then zero $w$ charges force every label to follow that permutation. The signs multiply to one.

**Theorem.** Unique evaluation of the signed support histogram, or of the Poisson flight below, is equivalent to $\mathrm{PP}=\mathrm{UP}$. Hardness already holds when $F$ is a perfect matching and $H$ is a 5-regular graph padded by isolated vertices. In this reduction even a single flight observation suffices. When $F$ is a perfect matching and $H$ a forest, the whole histogram is deterministically computable in polynomial time. Both upper bounds allow any division-free integer Laurent circuit representing the promised polynomial in the named variables with the stated bounds.

Start at the identity and independently multiply each coordinate by a uniform $(2D+1)$-st root of unity at each of a Poisson number of jumps of mean $k\log 2$, $1\le k\le M+1$. Take the expectation of the real part of $P$. Orthogonality kills a mode as soon as a coordinate of its support is touched. The expectation equals $W(2^{-k})$. Precision $kM+2$ in absolute binary digits recovers it by rounding on the grid of denominator $2^{kM}$. On the hard family $m=n/2$, so $B\le n^{7n/2}<2^M$ for sufficiently large $n$. Thus with $k=M+1$ the integer $2^{kM}W(2^{-k})$ recovers every signed coefficient by centered remainders in base $2^k$. Bounded sizes may be handled directly.

For general inputs, [bounded coefficient extraction and summation](../CountingAndUniqueCertificates/Counting.md) under $\mathrm{PP}=\mathrm{UP}$ recover the histogram. The exact rational flight values then give canonical approximations. For the lower bound we can construct the displayed circuit in polynomial time. For example, in computing a characteristic polynomial by adjoining a first row and column to a trailing matrix $R$, use
$$
\det(tI-A)=(t-A_{11})\det(tI-R)-b\,\operatorname{adj}(tI-R)c.
$$
Here $b,c$ are the off-diagonal blocks, and the adjugate is the polynomial part of $\det(tI-R)\sum_{j=0}^{n-1} R^j t^{-j-1}$. Work coefficientwise, reusing the trailing computations.

## Cancellation by the two signs

Suppose $F$ is a perfect matching, $n=2m\ge4$. Choose an oriented target edge independently for each source edge, allowing repetitions. Write $b_i$ for the label assigned to endpoint $i$. Define $H_r$ to count these assignments together with an $r$-element marked subset of endpoints on which the labels are distinct.

Let $\pi,\rho$ be the two determinant permutations. Fix their values and $b_i$ at row $i$, and sum over the singleton choice from $\sum_a w_{ia}^2$. Put
$$
A=1+(n-1)z^2,\qquad B_0=2z^2+(n-2)z^3,\qquad
C=2z^2+z^3+(n-3)z^4 .
$$
When $\pi_i=\rho_i$ the row contributes $A$ if $b_i=\pi_i$ and $B_0$ otherwise. When they differ the two $u$ charges contribute $z^2$, multiplied by $A$ if $b_i$ equals either label and by $C$ otherwise. For instance, in the last case the two choices equal to determinant labels leave two nonzero $w$ charges, the choice $b_i$ leaves three, and the others leave four.

Set
$$
h=z^2C,\qquad g=z^2(A-C),\qquad J=B_0-h,\qquad L=A-B_0-2g .
$$
Writing brackets for indicators, the row factor is
$$
h+g[\pi_i=b_i]+g[\rho_i=b_i]+[\pi_i=\rho_i]\big(J+L[\pi_i=b_i]\big).
$$
In an expanded term call a row free if it uses one of the first three summands. If two rows ignore $\pi$, exchanging the $\pi$ images cancels the term with its opposite sign. The same holds for $\rho$. Hence at most two rows are free. With two, they must use the two different $g$ terms.

With no free row the contribution is
$$
W_0=\sum_r (n-r)!\,H_r J^{n-r}L^r .
$$
With one free row the permutations still coincide, giving
$$
W_1=\sum_r(n-r)!\,H_r\big((n-r)hJ^{n-r-1}L^r+2rgJ^{n-r}L^{r-1}\big).
$$
In these formulas and below omit impossible choices, including terms with negative powers of $J,L$. With two free rows and equal permutations the contribution is
$$
W_{2,+}=g^2\sum_r(n-r)!\,r(r-1)H_r J^{n-r}L^{r-2}.
$$
Indeed the free rows are ordered by which permutation they constrain. All marked images are prescribed and the other images are arbitrary.

In the remaining case the two permutations differ by swapping the images of the two free rows $i,j$. The requirements $\pi_i=b_i$ and $\rho_j=b_j$ force $b_i=b_j$. Include $i$ in the marked set and leave $j$ out. Of the $(n-r)H_r$ choices of an extra endpoint $j$, exactly $(r+1)H_{r+1}$ have a new label. In every other choice the marked endpoint $i$ duplicating its label is unique. This gives
$$
W_{2,-}=-g^2\sum_{r=1}^{n-1}(n-r)!\big((n-r)H_r-(r+1)H_{r+1}\big)
J^{n-r-1}L^{r-1}.
$$
The sum of these four expressions is $W$. Since $J$ starts with $2z^2$, $L$ with one, and $h,g$ have orders four and two, the coefficient polynomial multiplying $H_r$ starts with
$$
2^{n-r}(n-r)!\,z^{2(n-r)}
$$
from $W_0$ alone. This holds also for the shifted index in the negative term. Reading degrees $0,2,\ldots,2n$ successively after subtracting known polynomials determines $H_n,H_{n-1},\ldots,H_0$. All integers have polynomial bit length by the formulas and the direct counts of choices.

## Matching inversion

Take $H$ to be a simple $d$-regular graph on $v$ vertices padded with isolates to $n=2m=dv$, with $d=5$. Write $M_j$ for the number of its matchings with $j$ edges and $(a)_l$ for a falling factorial. Then
$$
H_{2k}=\sum_{j=0}^k
\binom mj\binom{m-j}l\,2^l(2m)^{m-j-l}\,
2^j j! M_j (v-2j)_l\,d^l,\qquad l=2k-2j .
$$
Omit impossible terms. Mark both ends of $j$ source edges, a single end of $l$ others, and neither end of the rest. The fully marked edges go to a matching, ordered and oriented. Each singly marked edge uses a fresh marked vertex with $d$ independent choices of the unmarked neighbor. This proves the formula. For $0\le k\le\lfloor v/2\rfloor$ the coefficient of $M_k$ is nonzero, so we get all matching numbers, then their sum. Counting all matchings in simple 5-regular graphs is $\mathrm{\#P}$-complete by [Vadhan, Theorem 4.1(3)](https://salil.seas.harvard.edu/sites/g/files/omnuum4266/files/salil/files/complexity_counting_sparse_regular_planar_graphs.pdf). This finishes the lower bound via [unique counting](../CountingAndUniqueCertificates/Counting.md).

For arbitrary $H$ define
$$
\Psi_H(x,y)=\sum_{T\text{ matching}} x^{|T|}
\prod_{a\notin V(T)}(1+y\deg_H(a)).
$$
For $H_r$ use the same formula with $l=r-2j$ and replace $M_j(v-2j)_ld^l$ by $l![x^jy^l]\Psi_H$. Indeed the unoccupied vertices chosen for single marks contribute their degrees and may be ordered arbitrarily. For a forest compute $\Psi$ recursively. At a vertex $a$ take the product of child polynomials with factor $1+y\deg_H(a)$ for an unmatched vertex. Add the terms matching $a$ to one child, with factor $x$, using the product over that child's children in place of that child's polynomial. Always use the original degrees. Multiply the component polynomials. The tables have polynomially many entries of polynomial bit length. Thus all four sums for $W$ are accessible.

## Recovering the graphs from any promised circuit

This last upper bound also works without the original edge lists. Recover $n,m$ from $M,D$ and handle $m=0$ or $n\le2$ directly since the graphs are then determined. At a probe with all $w_{ia}$ in $\{1,2\}$, choose a permutation $r$ of $[n]$ and put $u_{ia}=X^{r_i a}$. The unique highest exponent of the two determinants together uses
$$
\pi_i=r_i,\qquad \rho_i=n+1-r_i
$$
by strict rearrangement. Removing its known sign leaves the singleton product times the edge product times
$$
\prod_i(w_{i,r_i}w_{i,n+1-r_i})^{-(1+d_i)}.
$$
This coefficient is accessible in polynomial time. Evaluate the entire circuit in
$$
(\mathbb Z/3^b\mathbb Z)[X]/(X^{2Dn^2+1}-1)
$$
where $3^b>2B\,2^{2D}$. Both $X$ and 2 are units. The final exponents lie between $-Dn^2$ and $Dn^2$, so the indicated coefficient is isolated. After multiplication by $2^D$ it is an integer of magnitude at most $B\,2^{2D}$ and centering recovers it. No intermediate degree or size bound is needed.

Set just $w_{i1}=2$ with the rest one. Taking the ratio between sign-corrected probes with $r_i=1$ and $r_i=2$ gives $2^{-(1+d_i)}$ since $n\ge3$. After learning all $d_i$, divide out the singleton and determinant factors and normalize the edge product by its all-one value $(2m)^m$. A probe at $i,a$ now gives
$$
(1+3\deg_H(a)/(2m))^{d_i}.
$$
Using an $i$ of positive degree determines all $e_a=\deg_H(a)$, for example by comparison over the possible degrees. For two probes at $i,a$ and $j,b$ with $i\ne j$, divide the normalized joint value by the product of normalized single values. The result is one for a source nonedge. For a source edge it is
$$
\frac{(2m)(2m+3e_a+3e_b+9[ab\in E(H)])}
{(2m+3e_a)(2m+3e_b)} .
$$
Taking $a=b$ of positive degree makes this strictly less than one, identifying every source edge. A known source edge now recovers the whole target by the same formula. In particular the matching and forest hypotheses can be tested from the circuit itself.

Finally the [clock identities](../CountingAndUniqueCertificates/Measurements.md) give the same certificate equivalence for the coupon, exponential, geometric, binary branching, two-stage gamma, minimum geometric, variable reproduction and maximum exponential observations there. Their specified tables recover the full signed histogram and conversely.
