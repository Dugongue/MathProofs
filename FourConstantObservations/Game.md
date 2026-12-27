# A nested rational game for the real Grothendieck integral

The [analytic integral theorem](Integral.md) uses linear programming as one route to the real Grothendieck constant $K$. Here is a direct input with a fixed arithmetic expression, dispensing with vertex enumeration and machine simulation. This construction uses enormous parallel integers. Its advantage is that one can specify the integral using only a few families of comparisons.

## The rational games

For $n\ge0$ put
$$
 d=2^{n+4},\qquad D=d^2,\qquad N=(4D)^d,\qquad M=dN^2.
$$
Consider integer arrays $a_{ij}\in[-M,M]$, $x_{ir},y_{jr}\in[-D,D]$ with $0\le i,j<N$, $0\le r<d$. Demand
$$
 \sum_r x_{ir}^2\le D^2,\qquad
 \sum_r y_{jr}^2\le D^2,\qquad
 \sum_{ij} a_{ij}s_i t_j\le M
$$
for every row, column and pair of sign lists. Write $P_n$ for the largest integer score $\sum_{ijr}a_{ij}x_{ir}y_{jr}$ and $l_n=P_n/(MD^2)$.

**Claim.** $1\le l_n\le l_{n+1}\le K$ and $K-l_n=O(2^{-n})$.

Indeed a single nonzero matrix entry suffices for one. The sign and norm constraints give the upper bound by padding the vectors in separate orthogonal directions. On doubling $d$ the new $D,M$ are multiples of the old ones. Scale each array by its denominator ratio and pad by zeros.

For the error bound use the normalized Gaussian projection proved in the [integral article](Integral.md), which loses at most $2/d$ of the unrestricted vector score. Rounding each coordinate toward zero to multiples of $1/D$ loses at most another $2d^{-3/2}$ of that score by the unit-ball bound. There are at most $(2D+1)^d\le N$ different vectors per side. Merge rows and columns with equal vectors and normalize the matrix by its original sign optimum. The merged matrix $A$ has sign optimum at most one, so every entry has absolute value at most one by averaging against the corresponding sign product.

Now round $(M-N^2)A$ entrywise toward zero to integers. The sign optimum increases over the scaled one by at most $N^2$. The normalized vector score loses at most $N^2/M=1/d$ in this rounding, since each normalized inner product has absolute value at most one. Taking a supremum over the starting matrices yields
$$
 l_n\ge (1-1/d)(1-2/d-2d^{-3/2})K-1/d .
$$

## Arithmetic evaluation without optimization gates

Below is a fixed list of array operations. Its translation to ordinary arithmetic is given in the next section. Use the fact $K\le2$ from the integral proof. Thus $P_n$ is the number of thresholds $1\le u\le2MD^2$ attained or exceeded by at least one feasible score.

Represent an integer in $[-L,L]$ by a sum of $L$ differences of two bits. No ordering of these bits is required. Use one integer $X$ of
$$
 H=2N^2 M+4NdD
$$
bits to list all the arrays. With bit zero the least significant, use these addresses for the two channels $\epsilon=0,1$, taking channel zero minus channel one.
$$
\begin{aligned}
 a &: 2((iN+j)M+p)+\epsilon,\\
 x &: 2N^2M+2((id+r)D+q)+\epsilon,\\
 y &: 2N^2M+2NdD+2((jd+r)D+q)+\epsilon .
\end{aligned}
$$
Here $0\le p<M$, $0\le q<D$. For a second vector factor use a fresh slot $q'$ in the same range. Encode the two sign lists by a $2N$-bit integer $Y$ with sign bits at $i,N+j$, respectively, using one for negative.

Use axes in this order, from fastest to slowest,
$$
 i,j,r,p,q,q',Y,X,u-1
$$
with lengths $N,N,d,M,D,D,2^{2N},2^H,2MD^2$. A sum over an axis broadcasts the result back to the whole axis. Use pointwise Boolean operations on flags.

1. To test each row norm take the four channel products of two $x$ bits at $q,q'$ using AND. Sum over $r,q,q'$ and add equal-channel terms on the positive side, unequal-channel terms on the negative side. Compare the positive side to the negative side plus $D^2$. Sum violations over $i$ and test for zero. Repeat with $y,j$.
2. For each $a$ channel its negative sign is the XOR of $\epsilon$ and the two sign bits. Separate the bit into positive and negative contributions using this flag. Sum over $i,j,p$ and compare the positive side to the negative side plus $M$. Sum violations over $Y$ and test for zero.
3. For the score take the eight channel products of $a,x,y$ at $p,q,q'$ by AND. Separate by parity of the channel sum and sum over $i,j,r,p,q,q'$. Test whether the positive side is at least the negative side plus $u$.
4. Intersect all four success flags. Sum over $X$ and test for a positive count. Sum that flag over $u-1$. All cells now contain $P_n$. Multiple encodings of one candidate do not affect existence.

## Translation to scalar gates

Let $V$ be the product of the nine axis lengths and use base $B=2^{16V}$. Store a tensor as one integer with a digit for each cell in the indicated mixed-radix order. For each axis of length $l$ and stride $s$ (product of preceding lengths) put
$$
 G(x,l)=(x^l-1)\div(x-1),\qquad J(x,l)=((l-1)x^{l+1}-lx^l+x)\div(x-1)^2 .
$$
The product over axes of $G(B^s,l)$ is the all-ones word $R$. Replacing one factor by $J(B^s,l)$ gives that index in every cell, including $X$ or $Y$. All addresses above have the form $b+\sum c_i z_i$ for axis digits $z_i$ and nonnegative coefficients. The product
$$
 2^b\prod_i G(B^{s_i}2^{c_i},l_i)
$$
therefore gives the single-bit mask for that address in each cell. AND with the appropriate index and test nonzero.

For comparisons let $Z=B/2$. The word
$$
 ((ZR+A-C)\mathbin{\mathrm{AND}}(ZR))\div Z
$$
tests $A\ge C$ digitwise for nonnegative digits below $Z$. Subtract a flag from $R$ for negation. In particular compare with $R$ to test nonzero. For a sum along one axis let $R_0$ be $R$ with that geometric factor omitted. Compute
$$
 \left(\left((A G(B^s,l))\div B^{s(l-1)}\right)
 \mathbin{\mathrm{AND}}((B-1)R_0)\right)G(B^s,l).
$$
At axis index zero after the shift, exactly the original digits with the other indices fixed have contributed. The last multiplication replicates this sum. The shifts are exact at the digit level. Ordinary intermediate counts, including the convolution before masking, are at most $16V^2$ since each partial sum uses distinct axes on bit products, with at most eight channels. Index values are below $V$ and address masks have digits at most $2^H$ or $2^{2N}$, both at most $V$. Thus no unintended carry enters a neighboring cell. Take the final low digit modulo $B$.

All formulas have fixed size since the number of axes and channels is fixed. Expand bit operations as in the integral proof. For $l_n-1/16$ use numerator $16P_n-MD^2$ and denominator $16MD^2$. This specifies a positive analytic integral for $K$ without knowing any maximizing matrix or the value of $K$. It remains a general encoding of finite observations.
