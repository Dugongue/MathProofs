# PSPACE-complete dimension bits on irreducible secant equations

The construction in [RankBits](RankBits.md), extending [Huang's reduction](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md), can be required to vanish on a prescribed tensor secant cone. Fix a power of two $k\ge4$. On a single sparse homogeneous multilinear polynomial with coefficients $\pm1$ over any fixed field the following three bits all encode the same PSPACE computation, with numbering from zero.

* Bit 1 of the derivative dimension at the specified order $m+1$.
* Bit 3 of the derivative dimension at the middle order.
* Bit 2 of the total derivative dimension.

The polynomial is absolutely irreducible and vanishes on tensors of border rank at most $k-1$. Every derivative matrix is totally unimodular. Thus each bit problem is PSPACE-complete under logspace many-one reductions, with hardness on this restricted family. This also works for growing powers of two with $k!$ polynomially bounded and $k$ logspace computable, for example the largest such power with $k!\le n$ on sufficiently long inputs. We do not assert polynomial sparse output for arbitrary $k$.

## 1. Construction

Use the notation of [RankBits](RankBits.md), with tape length $m$ a power of two at least $16k$, $D=2m+2$ and $l=m+1$. Take ten disjoint variable blocks. In the first use $f_2$, in the next seven use copies of $f_1$, and in the last two use individual square-free monomials of degree $D$. Call these forms $g_i$. In each block add a fresh $k$ by $k$ matrix and let $d_i$ be its determinant. Output
$$
 P=\sum_{i=1}^{10}d_i g_i .
$$
Use distinct entries of a generic three-tensor for all variables, with each matrix occupying a square submatrix of one slice. Enlarge the format with unused entries if needed. On the stated secant cone every such minor vanishes by flattening rank. This is a polynomial identity over the algebraic closure, including for finite fields. The output is nonzero and absolutely irreducible by the disjoint-block argument in RankBits. Enumerate determinant terms by permutations. Storing a permutation takes $O(k\log k)=O(\log n)$ bits in the growing case, and the number of terms is polynomial.

## 2. Convolution and integrality

The order-$j$ derivative matrix of a determinant, after deletion of zero rows and columns, splits by choices of row and column sets of size $j$. Within each choice the permutation signs factor into a fixed shuffle sign and independent signs on the selected and complementary matchings. Thus the blocks are rank one, with entries $\pm1$, and
$$
 h_j(d_i)=\binom kj^2,\qquad H(d_i)=\binom{2k}k.
$$
For disjoint products, the matrices split by derivative allocation into Kronecker products. Here tensoring by each determinant block only duplicates rows and columns up to signs, so total unimodularity persists. Interior orders of disjoint sums are direct sums, and endpoint matrices are single rows or columns.

Write $G_s=\sum_i h_s(g_i)$, extending by zero outside $[0,D]$. For interior orders $a$ of $P$,
$$
 h_a(P)=\sum_{j=0}^k\binom kj^2G_{a-j},\qquad
 G_s=\Delta_s+8h_s(f_1)+2\binom Ds.
$$
The second equality holds also at endpoints. Symmetry gives $G_{l-u}=G_{l+u}$.

## 3. Low bits

By RankBits, $\Delta_l\equiv2\chi\pmod4$, so $G_l\equiv2\chi\pmod4$ since $\binom{2l}l$ is even. For every $2\le u\le k$,
$$
 G_{l-u}\equiv0\pmod8 .
$$
Indeed set $s=m+1-u$. In the lower-order formula for $\Delta_s$ all lower indices $s,s-1,s-2$ are strictly below $m$ and within $k+1$ of it. For $b=m,2m$ use $\nu_2\binom bj=\nu_2(b)-\nu_2(j)$ for $0<j<b$, since $\binom{b-1}{j-1}$ is odd. Each relevant $j=m-v$ with $1\le v\le k+1$ has $\nu_2(j)\le\log_2 k$. Thus all required coefficients are divisible by eight. The same applies to $\binom{2m+2}s$ by expanding $(1+X)^{2m}(1+X)^2$.

At order $l$ only $j=0,k$ survive modulo four, giving $2\chi$. At the middle order $l+k/2$ the central term contributes $\binom{k}{k/2}^2 G_l\equiv8\chi\pmod{16}$ because the binomial has valuation one. Pairing equal terms at offsets $u\ge2$ gives zero modulo sixteen by the preceding estimate. At offset one the index $k/2-1$ is odd, so its squared coefficient is divisible by sixteen. This proves the middle-bit assertion.

Finally the two single monomials correct the endpoint count. Each product contributes two endpoints before summing, but the sum retains only two. Hence
$$
 H(P)=\binom{2k}k\big(H(f_2)+7H(f_1)+2\cdot2^D\big)-18.
$$
The parenthesis is $2-2\chi$ modulo four by the lower-order parity sum and middle difference in RankBits. Since $\binom{2k}k$ has valuation one, the result is $2+4\chi$ modulo eight. This proves the total-bit assertion. Membership follows from the general matrix algorithm in RankBits.

The hardness is for measuring the derivative dimensions given an equation. A circuit-size lower bound for the equation itself would be a different assertion.
