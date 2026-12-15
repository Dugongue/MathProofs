# Full diagonal degeneration and large border rank in every large restriction

A binary tensor can degenerate to the full diagonal even when **every exact restriction of large slice rank has large border rank**. For a third-order example of side $n$, every restriction of slice rank $s\ge C\sqrt n$ costs at least $c s^2$ in border rank. For $q\le n$, turning an exact restriction into a diagonal of size $q$ requires an error of slice rank at least $q-C\sqrt n$. The same array works over all fields at once.

We give an unconditional counting theorem and a conditional density theorem for arrays obtained from the Liouville function. All constants below depend only on the fixed order $d\ge3$.

## 1. Definitions and results

Over a field $K$, write $D_q=\sum_{j=1}^q e_j^{\otimes d}$. A restriction applies an arbitrary linear map in each mode. The subrank $Q_K(T)$ is the largest $q$ for which $D_q$ is a restriction. For geometric border subrank $\underline Q(T)$ we allow the Zariski closure of restrictions over an algebraic closure. Geometric border rank $\underline R(S)$ is the least $r$ for which $S$ belongs to the Zariski closure of restrictions of $D_r$. A slice factors as a vector in one mode times an arbitrary tensor on the remaining modes. Write $\operatorname{sr}_K$ for the minimum number of slices in a sum.

Use indices $0\le i_1,\ldots,i_d<n$, with weight

$$
w(i)= i_1+\cdots+i_{d-1}-(d-1)i_d.
$$

Put ones on the diagonal, independent fair bits at positive weights, and zeros elsewhere. Let $\alpha=1/(d-1)$.

**Theorem 1.** There are constants $c,C>0$ such that for all sufficiently large $n$, with probability at least $1-\exp(-c n^{1+\alpha})$, all the following conclusions hold simultaneously over every field $K$.

1. Every restriction $S$ of $T$ with $s=\operatorname{sr}_K(S)\ge Cn^\alpha$ satisfies $\underline R(S)\ge c s^{d-1}$. In particular $\underline R(T)\ge c n^{d-1}$.
2. For $1\le q\le n$ the best possible slice rank of an error in extracting $D_q$ satisfies
   $$
   (q-Cn^\alpha)_+
   \ \le\ \min_{A_1,\ldots,A_d}\operatorname{sr}_K\!\left(D_q-(A_1\otimes\cdots\otimes A_d)T\right)
   \ \le\ (q-c n^\alpha)_+,
   $$
   where $A_j:K^n\to K^q$ and $x_+=\max(x,0)$. Thus $Q_K(T)=\Theta_d(n^\alpha)$.
3. $\underline Q(T)=n$, and the asymptotic subrank over $K$ equals $n$.

In fact the lower bound on exact subrank and statement 3 hold for every assignment of the bits, using the general comparison cited below for the lower bound. Section 5 gives a variant with an elementary explicit extraction, so the examples and all three conclusions can also be obtained independently of that comparison.

For context, [Derksen, Makam and Zuiddam](https://arxiv.org/abs/2205.15168) studied subrank of generic tensors. [Chen and Ye, Theorem 1.3](https://arxiv.org/pdf/2510.27387) establish that geometric rank is $O_d(Q_K^{d-1})$ over arbitrary fields. The exponent in the resulting upper bound on border subrank is therefore attained here even for a single binary array viewed in all characteristics. The restriction statement also controls targets far beyond the diagonal. The power $d-1$ in statement 1 cannot be raised, since any tensor of side $n$ is a sum of at most $n^{d-1}$ simple tensors.

**Theorem 2.** Index the free positions by fixed integral affine forms $L_i(h)=a_i h+b_i$ of positive slope and pairwise distinct rational roots. For sufficiently large positive $h$ put

$$
T_i(h)=\frac{1-\lambda(L_i(h))}{2}
$$

at those positions, as an integer before passing to $K$. Here $\lambda(m)=(-1)^{\Omega(m)}$ counts prime factors with multiplicity in the exponent. Assume the primitive Dirichlet GRH hypothesis of Vlado Vojdanovski, [Ordinary Chowla correlations of all orders](https://hexagonmath.org/2612.02033v2), Theorem 1, formal statement `OrdinaryChowla.affine`. Then the starts $h$ satisfying all conclusions of Theorem 1 have ordinary density at least $1-\exp(-c n^{1+\alpha})$, also relative to each fixed progression of positive modulus.

This includes consecutive bits read at the free positions. The result holds simultaneously for every $n$ in a fixed finite range $N\le n\le M$ with exceptional density at most $\exp(-c' N^{1+\alpha})$, allowing arbitrary overlaps across sizes. Indeed the indicator of each pattern is a product of factors $(1\pm\lambda(L_i(h)))/2$. After expansion, the affine correlation theorem with periodic weight removes all nonconstant products. Each pattern therefore has relative density $2^{-m}$ for $m$ free bits. Apply Theorem 1 and sum the exceptional probabilities over sizes. This argument takes the cutoff in $h$ to infinity with sizes fixed. It gives no bound on the first good start and no estimate uniform in sizes growing with the cutoff.

## 2. A counting lemma simultaneous in the characteristic

Let $P=(P_1,\ldots,P_m)$ be an integer polynomial map in $p$ variables of degree at most $d$, with each coefficient absolute sum at most $H\ge1$. Let $B=\binom{dm+p}{p}$. The number of binary points in the Zariski closure of the image over **at least one** algebraically closed field is at most

$$
B\bigl(1+B(\log_2 B+m\log_2(1+H))\bigr). \tag{1}
$$

For $u\in\{0,1\}^m$ form the polynomial

$$
f_u=\prod_{j:u_j=1}P_j\prod_{j:u_j=0}(1-P_j).
$$

Write their coefficient vectors as the rows of an integer matrix on the $B$ monomials of degree at most $dm$. An attainable point $u$ forces its row to be outside the span of the other rows over that field. Indeed any row relation pulls back a polynomial vanishing on the image. Evaluation on its closure at $u$ gives the coefficient of this row, which must vanish. In each characteristic there are at most $B$ such indispensable rows.

Let $b$ be the rational rank. Choose a nonzero $b\times b$ minor of determinant $D$. If $b=0$ there are no attainable points. Off the prime divisors of $D$, the same $b$ rows span in every characteristic, since all larger minors vanish integrally. Only these rows can be indispensable there. Each entry has absolute value at most $(1+H)^m$, so $\log_2|D|\le B(\log_2 B+m\log_2(1+H))$. This bounds the number of exceptional primes and proves (1).

In particular if $H$ is polynomial in $m$ with fixed exponent, then for some sufficiently small $\delta_d>0$, $p\le\delta_d m$ implies the count is at most $2^{m/2}$ for all large $m$. Indeed $\log_2 B\le p\log_2(e(dm+p)/p)$, whose ratio to $m$ tends uniformly to zero with $p/m$.

## 3. The restriction argument

Fix a field and a restriction $S$ with slice rank $s$. In each output mode change basis so the nonzero rows of its map form a reduced row echelon matrix, removing the zero rows. Order **input columns** by decreasing mode weight, using $i_j$ in modes $j<d$ and $-(d-1)i_d$ in the last. These operations preserve slice rank and geometric border rank, since the reduced output and original output are restrictions of one another.

Each nonzero row has a pivot of weight at least that of every column it uses. Thus an output tuple can have a nonzero entry only when the sum of its pivot weights is nonnegative. For every integer $t$ with $d(t-1)<s$, all modes have at least $t$ rows. The box on the first $t$ rows in every mode has **all** pivot sums nonnegative. Otherwise the tuple $(t,\ldots,t)$ has negative sum, as does every tuple with all row indices at least $t$ in one-based numbering. The support would be covered by the first $t-1$ slices in each mode, contradicting the definition of $s$.

Of the $t^d$ pivot tuples in this box, at most $t^{d-1}$ have weight zero, since fixing the first $d-1$ determines the last. Let $J$ denote the positive ones and $m=|J|\ge t^d-t^{d-1}$. Fix the selected pivot columns and expose every input bit except those $m$ bits. For the restricted output box write
$$
S_{\rm box}=X+F(A).
$$
Here $X$ consists of the unexposed bits at the corresponding positions, extended by zero. Each selected pivot column is exactly a coordinate vector on these rows. The contribution $F$ from all other input entries is a degree-at-most-$d$ polynomial in the $dnt$ entries of the selected rows $A$. Its coefficients are integers independent of the hidden bits, and the coefficient absolute sum in each coordinate is at most $n^d$. This exposure argument fixes a potential pivot choice before inspecting the bits. Dependence of the actual maps on those bits is harmless.

If $\underline R(S)\le r$, the vector of unexposed bits belongs to the Zariski closure of the image of
$$
(A,U)\longmapsto
\left(\sum_{\ell=1}^r U_{1\ell}\otimes\cdots\otimes U_{d\ell}-F(A)\right)\bigg|_J,
\qquad U_{j\ell}\in K^t.
$$
Indeed the box inherits the border rank bound, and translation by the fixed actual $F(A)$ followed by projection preserves membership in the corresponding image closure. We may allow all $A$ in the displayed map, dropping pivot constraints. The number of variables is $dt(n+r)$ and the coefficient absolute sum is at most $n^d+r$.

Take $t\ge C_0 n^\alpha$ and $r=\lfloor\varepsilon t^{d-1}\rfloor$. For large $C_0$ and small $\varepsilon>0$ depending only on $d$, we have $dt(n+r)\le\delta_d m$ and $n^d+r$ is polynomial in $m$. Section 2 bounds the conditional probability of this event in any field by $2^{-m/2}$. There are at most $n^{dt}$ choices of pivots. Since $t^{d-1}\ge C_0^{d-1}n$, the logarithm of that count is $o(t^d)$ uniformly. Summing over $t\le n$ gives exceptional probability at most $\exp(-c n^{1+\alpha})$. Taking $t=\lceil s/d\rceil$ proves assertion 1 for restrictions. The slice rank of the input itself is $n$ as shown next.

## 4. Degeneration, powers and the error bound

We recall the elementary diagonal slice rank argument. A sum of $b_j$ slices in mode $j$, summed over all modes, vanishes on the product of annihilator spaces of codimensions at most $b_j$. If $\sum b_j<q$, the diagonal form cannot vanish there. In the first $d-2$ spaces successively choose vectors retaining at least $q-\sum_{j\le d-2} b_j$ common nonzero positions. Indeed projection to the surviving coordinates loses at most the codimension, and assigning one to each pivot coordinate in the projected space gives the needed vector. The resulting diagonal matrix has rank exceeding $b_{d-1}+b_d$, so it cannot vanish on the product of the last two spaces. Thus $\operatorname{sr}_K(D_q)=q$.

Scale each input basis vector by $z$ raised to its mode weight. The product action sends $T$ to $D_n$ plus positive powers of $z$, proving full border subrank. In the grouped $a$-th tensor power, retain in each mode the strings with one common prescribed sum of indices. Every surviving entry has total weight zero, hence is diagonal in every copy. The largest such level gives
$$
\frac{n^a}{a(n-1)+1}\le Q_K(T^{\boxtimes a})\le n^a,
$$
proving the asymptotic claim directly in all characteristics.

For clarity, full slice rank of $T$ also follows by a leading-coordinate argument. If $T$ vanishes on a product of subspaces of total codimension below $n$, take echelon bases of these spaces with leading columns in decreasing mode weight. Their pivot sets have a common index because fewer than $n$ indices are missing in total. The vectors with this pivot have contraction one, since every other term has strictly negative weight. This contradiction proves full slice rank.

For $S=(\bigotimes_j A_j)T$, let the error $D_q-S$ have slice rank $b$. Quotient each output mode by the span of the vector factors of error slices in that mode. The sum of the dimensions lost is at most $b$. The resulting image of $S$ equals the image of $D_q$ and has border rank at most $q$. Its slice rank is at least $q-b$, since removing $b$ coordinates across all modes loses at most $b$ slices, after suitable basis changes. Assertion 1 therefore gives $q-b\le C'n^\alpha$ for $q\le n$. Conversely an exact diagonal of size $u$ can be truncated or padded with zeros, yielding error at most $(q-u)_+$.

For the general lower bound on $u$, geometric rank is the codimension of the vanishing locus of the contraction in the first $d-1$ modes over an algebraic closure. The diagonal has geometric rank $n$ by its $n$ disjoint monomial equations. This rank cannot increase under the displayed degeneration. Indeed the homogeneous contraction equations define a closed family in projective space and fibre dimension is upper semicontinuous. Thus the original geometric rank is at least $n$. Theorem 1.3 of Chen and Ye cited above gives $Q_K(T)\ge c n^\alpha$. This finishes the proof.

## 5. An elementary variant with explicit extraction

Fix all entries of weight one to be one and keep the remaining positive-weight bits free. The proofs in Sections 2 and 3 still work, with $m\ge t^d-2t^{d-1}$, since each of the two weight levels removes at most $t^{d-1}$ coordinates. The same density statement follows with forms only for the remaining free bits.

Put $k=d-1$ and $u=\lfloor(n/k)^{1/k}\rfloor$. In each of the first $k$ modes select the $u$ indices
$$
i_j=k u^{j-1} a_j+\mathbf 1_{j=1},\qquad 0\le a_j<u.
$$
These lie below $n$ for large $n$. The $u^k$ resulting last-mode vectors are linearly independent over every field. For $b=\sum_j u^{j-1}a_j$, the entry at last index $b$ has weight one and all entries at larger indices have negative weight. The vectors therefore contain a triangular matrix with unit diagonal. Map them linearly to $e_{a_1}$ when all digits agree and to zero otherwise. This extracts $D_u$ exactly. Together with Section 4 this proves every conclusion for this variant without the external geometric rank bound.
