# Extremal sets and face sums

These results describe the coefficients in [What a random zero count remembers](README.md).

## 1. The same energy governs random affine sections

Take $A\subseteq\mathbb F_2^d$ of cardinality $m>0$ and $F$ a uniform affine $k$-flat with $2\le k<d$. Such a flat arises by adding all combinations of $k$ independent directions to a uniform base point, with the directions sampled uniformly among linearly independent tuples. For $j=2,3$ put

$$
b_j=2^{k-d}\prod_{i=0}^{j-1}\frac{2^k-2^i}{2^d-2^i}.
$$

By counting ordered affine frames, a fixed affine $j$-flat is included with probability $b_j$. Write $(x)_4=x(x-1)(x-2)(x-3)$ and $E=m^3 e(A)$ for the ordered zero quadruple count. Then

$$
\mathbb E(|A\cap F|)_4=b_3(m)_4+(b_2-b_3)(E-3m^2+2m).
$$

Four distinct points have affine dimension two exactly when their sum vanishes, and otherwise have dimension three. The three pairings account for all repeated zero quadruples, counting constant quadruples three times. This proves the identity.

**Sharp stability.** Suppose $m$ is a power of two. Flats maximize $E$ at $m^3$, with equality only for flats, since closure under triple sums becomes additive closure after translation. If $\Delta=1-e(A)<1/9$, there is a flat of size $m$ missing $t\le 3\Delta m/2$ points of $A$, and

$$
m^3-E\ \ge\ 4t(m-t)(m-2t).
$$

For positive $t$ equality holds exactly when a coset of a subgroup of size $t$ inside the flat is exchanged for a coset of the same subgroup outside it.

**Proof.** Put $r_h=|A\cap(A+h)|$ and $l_h=m-r_h$. Symmetric difference gives $l_{u+v}\le l_u+l_v$. We have $\sum_h r_h=m^2$ and $\sum_h r_h l_h=\Delta m^3$. For $x,x+h,y\in A$ sum $l_h\le l_{x+y}+l_{x+h+y}$ over $x,y$. Each term sums to at most $\Delta m^3$, so $mr_h l_h\le2\Delta m^3$. Thus each $r_h$ is below $m/3$ or above $2m/3$. The high set $H$ is a subgroup by subadditivity and the gap. Outside it the total $r_h$ is at most $3\Delta m^2/2$, so $m/2<|H|<3m/2$. This forces $|H|=m$. The sum of squared occupancies of its cosets is $\sum_{h\in H}r_h$, so one occupancy is at least $(1-3\Delta/2)m$.

Translate this coset to $H$. Write $B=A\cap H$, $C=A\setminus H$, $|C|=t$. The defect counts ordered triples in $A$ whose sum misses $A$. With a specified outlier and one insider, at most $t$ choices of the second insider give a sum in $C$. This gives $3t(m-t)(m-2t)$ failures with exactly one outlier. For each missing point of $H$ and each first insider at least $m-2t$ second insiders force a third insider summing with them to the missing point. This adds $t(m-t)(m-2t)$.

Equality requires all sums with two outliers and an insider to succeed. In fact they land in $H$ when the two outliers belong to the same coset. If two outliers have sum outside $H$, translating $B$ by that sum would put $m-t>t$ points into $C$, impossible. Thus $C+C$ stabilizes $B$ by translation. Its elements belong to $K=\{h:B+h=B\}\subseteq H$. For $t>0$, $C$ lies in a single $K$-coset and $H\setminus B$ is a union of such cosets of total size $t$. Hence $|K|=t$ and both are full cosets. Conversely for such an exchange both counts above are exact. Indeed adding an insider to the missing coset gives a full insider coset, two outliers sum into $K$, and three sum into $C$.

**Second maximum.** For $m\ge64$ the largest energy among nonflats is $m^3-4(m-1)(m-2)$, attained precisely by one-point exchanges. Such exchanges attain the formula by the coset count with $t=1$. Any competitor at least as good has $\Delta<1/9$, hence $1\le t<m/6$. The function $x(1-x)(1-2x)$ has positive derivative there for $x=t/m$. This forces $t=1$. The exact gap in the fourth falling factorial moment is therefore $4(b_2-b_3)(m-1)(m-2)$.

## 2. Detecting sums of face functions

In a product of $d\ge2$ sets of sizes $n_i\ge2$, attach an independent uniform label in an abelian group of order $q>1$ to every tuple with one coordinate omitted, separately for each omission. A cell is marked if the sum of its $d$ labels equals its target $T(x)$. Write $H_T$ for the number marked, $N=\prod_i n_i$, $p=1/q$, $w=2^d$.

In additive notation for the dual group, let $a$ range over arrays with sum zero on each axis line. Expanding the indicators in characters and averaging the face labels gives

$$
\mathbb E(1+z)^{H_T}
=\sum_a\left(\prod_x a_x(-T(x))\right)(pz)^{|\operatorname{supp}a|}(1+pz)^{N-|\operatorname{supp}a|}.
$$

Here a zero character is evaluated as one. Each nonzero array uses at least two slices along every axis. By induction on dimension each active slice has size at least $w/2$ in support, starting with a zero-sum line. Thus below $3w/2$ the only nonzero arrays are full binary boxes with alternating nonzero character. Summing these characters yields

$$
\mathbb E\binom{H_0}w-\mathbb E\binom{H_T}w
=q p^w\,\#\{S \mid \partial_S T\ne0\}.
$$

All smaller binomial moments agree with independent trials. In two dimensions the character of the alternating sum is the product of two diagonal entries of the character matrix divided by the other two. This ratio is unchanged by multiplying rows and columns by phases.

Let $\delta$ be the proportion of binary boxes with nonzero alternating sum and $\rho$ the least fraction of cells that must be changed to make $T$ a sum of functions each omitting one coordinate. Then

$$
\delta/2^d\le\rho\le\delta\prod_i(1-1/n_i).
$$

Every bad box meets the changed cells, giving the first inequality by averaging. For the second choose a uniform anchor $y$. In the alternating sum on $(x_i,y_i)$ choose signs so $T(x)$ has positive sign. Moving all other terms to the other side defines a sum of face functions for fixed $y$. It agrees with $T(x)$ precisely when the alternating sum vanishes. For independent uniform $x,y$ this always holds on a coordinate collision and otherwise fails with probability $\delta$. Some anchor attains the bound. In particular equality of the single moment with that for zero targets implies equality of the full joint laws, by absorbing the face functions into the uniform labels.

## 3. All binomial moments through order fifteen for triangles

For zero targets let $A_s$ count arrays above of support size $s$. Then

$$
\mathbb E\binom{H_0}j=p^j\sum_{s\le j}A_s\binom{N-s}{j-s}.
$$

The following list supplies every $A_s$ for $s<2w$ in any dimension. Start with $A_0=1$ and $A_w=(q-1)\prod_i\binom{n_i}2$. For each nonempty subset $J$ of axes, put $m=|J|$, $b=w/2^m$ and

$$
L=3^m2^{m-1}\prod_{i\in J}\binom{n_i}3\prod_{i\notin J}\binom{n_i}2 .
$$

Add the following contributions, summing coincident sizes.

| Support size | Contribution |
|---|---|
| $2w-b$ | $L(q-1)(q-2)$, divided by three if $m=1$ |
| $2w-2b$ | Only for $m\ge2$. Add $L(q-1)$, divided by three if $m=2$ |

All other contributions vanish.

**Proof.** A nonbinary active axis uses three slices. At least two must be minimum slices, because a larger slice has size at least $3w/4$ by the preceding gap (also true for lines). The third slice is the negative sum of the other two. Their projected binary boxes must meet, since disjoint supports would give size $2w$. Lifting each minimum slice with its negative in the third slice expresses the array as the sum of two alternating boxes. They meet in a face of size $b$, where the alternating patterns agree up to the choice of starting character. Cancellation is therefore everywhere or nowhere on that face. For a fixed unordered pair there are $q-1$ cancelling assignments and $(q-1)(q-2)$ others. Cancellation for $m=1$ leaves a single binary box already counted.

To count pairs choose the active coordinate sets, the common value on each ternary axis, and one of the two remaining values on each such axis for the first box. Interchanging boxes halves the count, giving $L$. For no cancellation with $m>1$, the common slice on each ternary axis has size $w-b>w/2$. For cancellation with $m>2$ it has size $w-2b>w/2$. Thus the common values are identifiable. Restriction to the noncommon values gives the two opposite outer corners in the ternary coordinates and recovers the two boxes and their amplitudes. With just one ternary axis and no cancellation any of its three slices can be common. With two ternary axes and cancellation the support on those axes is a six-cycle in a three-by-three grid. Its three missing positions are precisely the possible common corners. For each, the two occupied positions outside its row and column fix the boxes and amplitudes uniquely, since the zero line sums force alternation around the cycle. This proves both divisors.

