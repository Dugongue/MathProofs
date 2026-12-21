# Arbitrary block sizes and elimination of general tensor catalysts

Over the complex numbers let $[n]$ be an $n$ by $n$ identity matrix with third leg of dimension one. A list $P$ of positive integers denotes the direct sum of the corresponding blocks, with independent flags on the third leg. Block list product is multiset product. Define
$$
             h(s)=\sum_{a\in P}a^s-\sum_{b\in Q}b^s .
$$
We consider nonempty finite lists and exact three-leg linear restriction after tensoring both sides with the same nonzero finite three-tensor.

1. Identical lists convert. For different lists conversion requires $h(s)>0$ for every $0<s<1$ and $h(0),h(1)\ge0$.
2. If $h>0$ on $[0,1]$, conversion holds.
3. For different lists with $h(0)=0$, conversion holds precisely if $h(s)/s>0$ on the entire real line with its removable value at zero.
4. When $h(1)=0$, conversion holds precisely if some finite nonempty list $D$ permits a partition of the entries of $PD$ into groups having sums the entries of $QD$. Furthermore if a catalyst of first flattening rank $R$ works, one can take $\sum_{d\in D}d=R$.

In particular **every possible exact catalytic conversion admits a block catalyst**. Part 4 has an unbounded existential quantifier. No finite decision bound there is asserted. For powers of two [the polynomial criterion](Spectra.md) removes this quantifier. Compare [Fritz on comparison in preordered semirings](https://arxiv.org/abs/2003.13835) for general strict comparison methods.

## Strict necessity

Use $F_t(C)$ from [the slice-rank proof](Spectra.md). For a nonzero catalyst $C$, write $w(u)=e^u F_{\exp(-u)}(C)$. This is positive and equals a positive constant at the right end and a positive multiple of $e^u$ at the left end. By additivity, scaling and monotonicity,
$$
 v(x)=\sum_{a\in P}w(\log a-x)-\sum_{b\in Q}w(\log b-x)\ge0.
$$
For $0<s<1$ integrate against $e^{sx}dx$. The result is $h(s)\int w(u)e^{-su}du$. The second factor is finite and positive. If $h$ vanishes at an interior point then $v=0$ almost everywhere, hence $h$ vanishes throughout the interval. Linear independence of real exponentials gives equal multisets. Take limits for the endpoints.

## Strict sufficiency

Work in the polynomial algebra on prime variables, writing $X_n$ for the monomial encoding the prime factorization of $n$ and $X_1=1$. Set $H=\sum_P X_a-\sum_Q X_b$. Allowed differences are
$$
 X_n-X_m\quad(n>m),\qquad X_n+X_m-X_{n+m},\qquad 1 .
$$
They represent compression, identifying two flags to merge matrices, and discard. Multiplying a difference by a monomial implements the same move with all sizes scaled.

Every nonnegative real evaluation respecting these differences is $X_n=n^s$, $0\le s\le1$. Indeed $1\le X_n\le n$, and comparing $n^k$ with consecutive powers of two yields the assertion by taking logarithms and letting $k$ increase. Thus finitely many constraints suffice to ensure strict positivity of $H$ on their joint feasible set within the boxes $1\le X_p\le p$ for the primes $p$. Otherwise compactness of the product gives a counterexample satisfying all constraints. Include the finitely many relevant prime bounds as constraints. The upper bound $p-X_p$ is a sum of successive merge differences and the lower is compression.

Here is the coefficient argument in detail. Write $x_i$ for the finitely many variables. For each polynomial $P$ among $H$ and the selected constraints $G_j$ substitute $x_i=y_i/(1-y_i)$ and clear denominators by multiplying by $\prod_i(1-y_i)^{\deg_i P}$. Denote the resulting polynomial by $\widehat P$. On the closed cube, the constraints $\widehat G_j\ge0$ imply $\widehat H>0$ because the box constraints keep the feasible set in the interior. Thus for a sufficiently large constant $M$,
$$
 \widehat H-M\sum_j\max(0,-\widehat G_j)\widehat G_j>0
$$
throughout the cube, by compactness away from the open set of positivity of $\widehat H$. Approximate the nonnegative multipliers uniformly by polynomials $B_j$ with nonnegative rational Bernstein coefficients using Bernstein approximation and rounding. Retain strict positivity of the remainder.

A polynomial strictly positive on the closed cube has positive Bernstein coefficients in sufficiently high common degree in each variable. Indeed for a monomial $y^\alpha$ the coefficients at index $k$ in degree $n$ are $\prod_i(k_i)_{\alpha_i}/(n)_{\alpha_i}$ in falling factorial notation, uniformly within $O(1/n)$ of $(k/n)^\alpha$. Apply this to the remainder. Undo the substitution and multiply by a sufficiently large common power of $\prod_i(1+x_i)$. Each Bernstein basis term now contributes a nonnegative coefficient polynomial after denominators are cleared. Clearing rational constants gives
$$
                 H C=\sum_j A_j G_j + D
$$
with nonnegative integer coefficients in $A_j,C,D$, and $C,D\ne0$.

Regard these polynomials as block lists. A finite buffer $B$ suffices to carry out the indicated compression and merge moves from $PC+B$ to $QC+D+B$. For example preload the sum of all move inputs, then the coefficient equality gives the output after the moves. Here addition means concatenation. To eliminate the buffer take $k$ large enough that $k$ copies of $PC$ can produce $B$ by compressing to scalar blocks and merging. Start with $n+k$ copies of $PC$, use $k$ for this purpose, then process the other $n$ sequentially with the buffer. The $n$ copies of $D$ can similarly produce $k$ copies of $QC$ for large $n$. Discard $B$. This gives the required catalyst consisting of $n+k$ copies of $C$.

## Equal numbers of flags

If $h(0)=0$, the flag map is invertible after trimming. For a general catalyst record the dimension increments of the span of slices of rank at most $j$ as $j$ goes from zero to its maximum. Form a list $D$ containing each positive $j$ with multiplicity its increment. By direct sum additivity and multiplication of slice ranks, the lists for the products are $PD,QD$. As in [the endpoint argument](Spectra.md), the low-rank span can only increase. Thus the two sorted lists pair with every input size at least its output size. At least one comparison is strict when $P\ne Q$, since cancellation follows from multiplying the exponential sums. Taking powers at every real $s$, and logs at zero, gives the condition in part 3.

Conversely cancel common entries. The largest remaining size is on the input side and the smallest on the output side by the signs at infinity. For a sufficiently small $\delta>0$ round each input log down and each output log up to multiples of $\delta$. The signed sum of exponentials divided by $s$ remains strictly positive. On compact intervals including zero this follows by uniform convergence, since the counts agree. Outside a fixed compact interval the separated extreme logs dominate uniformly under small rounding.

Let $H_0(x)$ be the signed polynomial of rounded exponents in units of $\delta$. Then $H_0(x)/(x-1)>0$ on $(0,\infty)$ including the removable point. By the positive coefficient argument in [Spectra](Spectra.md), multiplying this quotient by $(1+x)^n$ for large $n$ gives nonnegative coefficients. Hence the partial sums of the coefficients of $H_0(x)(1+x)^n$ are nonpositive. We may therefore pair rounded input products with rounded output products in decreasing order, the former at least as large, using real catalyst sizes $e^{j\delta}$ repeated $\binom nj$ times. Unrounding preserves every comparison. These comparisons in the catalyst sizes are now linear inequalities with integer coefficients. Normalize the sizes to be at least one by common rescaling. A feasible rational polyhedron has a rational point, so clearing denominators gives positive integer sizes. Compression implements the paired comparisons.

## Equal total matrix sizes

For a catalyst $C$ trimmed on all three legs, view its slices as arrows of a two-vertex quiver from the second dual space to the first space. Decompose into indecomposables by Krull–Schmidt as in [Spectra](Spectra.md). If type $i$ occurs with multiplicity $m_i$ and has dimension $d_i$ at the first vertex, let $D$ contain $d_i$ entries equal to $m_i$. Its sum is the first flattening rank.

An $a$ block multiplies each multiplicity by $a$. Different flags use disjoint arrows, so no types of different blocks coincide. Trimming excludes summands on which all arrows vanish. Hence the input list is $PD$ and the target list is $QD$. Equality of matrix dimensions forces the first two leg maps to be invertible. Only the formation of linear combinations of arrows can alter the decomposition.

For clarity, index input types by $i$ with multiplicities $M_i$ and first dimensions $u_i$, and output types by $j$ with multiplicities $N_j$ and first dimensions $v_j$. One changed copy of input type $i$ splits into $a_{ij}$ copies of output type $j$. Uniqueness gives
$$
           N_j=\sum_i M_i a_{ij},\qquad u_i=\sum_j a_{ij}v_j .
$$
For each of the $v_j$ bins of size $N_j$, use $a_{ij}$ entries of size $M_i$ from each type. The second equality says this uses every input exactly once. Conversely any such partition is implemented by identifying all flags within each group. This proves part 4, including the size assertion. In particular the minimum largest flattening rank equals the minimum sum of a packing catalyst, since a block list has largest flattening rank equal to its sum.

**Example.** Take $a<b$, with $b$ input blocks of size $a$ and $a$ output blocks of size $b$. Conversion holds if and only if $a$ divides $b$, in which case no catalyst is needed. Indeed the gcd of $PD$ must divide the gcd of $QD$, and the common factor $\gcd D$ cancels. Thus $a=2,b=3$ fails even though the power sums satisfy strict comparison for every $s<1$ and strict reverse comparison for every $s>1$, with a simple contact at one. This is an arithmetic obstruction invisible to the order of contact alone.
