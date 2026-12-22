# From polynomials to fields in tensor factorizations of slopes

The following argument strengthens the polynomial conclusion for entrywise products. It also identifies a specific obstruction to doing the same for matrix multiplication. We include the proof of the rational-map avoidance theorem we use, so the argument is self-contained.

Fix an infinite $A\subset\mathbb R$ and any countable subfield $K\subset\mathbb R$. There is a Borel null $K$-vector space $G$ containing $K$ such that one compact subset of the unit interval of measure arbitrarily close to one excludes every $a+sA$ with $s\in G\setminus\{0\}$. The same $G$ enjoys the following property for **every** real tensor $T$ of finite format, including a single real scalar.

## Entrywise products

Fix $k\ge2$. At each nonzero entry $h$ write
$$
 T_h=\prod_{i=1}^k X_{ih}
$$
using nonzero real numbers. The choices can be made so that whenever a set of positions $J$ omits at least one factor at each entry,
$$
 K(X_{ih}:(i,h)\in J)\subseteq G .
 \tag{1}
$$
The missing factor can differ from entry to entry. All these field inclusions hold simultaneously. If $T$ has $m$ nonzero entries, in every open box of the $(k-1)m$ free nonzero factors the set of such choices has Hausdorff dimension $(k-1)m$. At zero entries set every factor zero. The all-zero case needs no parameters.

There is a more general version. For an integer exponent array $b$ on the active positions let $X^b$ denote the Laurent monomial. Write
$$
 \pi(b)=(b_{ih}-b_{kh})_{i<k,h}.
$$
For the same choices we have
$$
 K(X^b:b\in L)\subseteq G
 \tag{2}
$$
for every subgroup $L$ of the integer exponent lattice on which $\pi$ is injective. In particular $L$ may involve all factors. The kernel of $\pi$ consists of exponents constant down each column, whose monomials are fixed products of powers of target entries. This explains the restriction. For example, allowing the full kernel for arbitrary scalar targets would force $G=\mathbb R$.

### Proof

Use the rational-map assertion proved below. The entries with $i<k$ are independent variables, and the last entries are rational functions of them. Choose real numbers $w_{ih}$ for $i<k$ linearly independent over $\mathbb Q$ and set $w_{kh}=-\sum_{i<k}w_{ih}$. Simultaneously scale the entries by $z^{w_{ih}}$, $z>0$, preserving the target. The weight of $X^b$ is the dot product of $\pi(b)$ with the free weights.

Take a quotient $F$ of two finite $K$-linear combinations of monomials with exponents in a single such $L$. Combine equal exponents and assume a nonzero denominator. The weights of distinct monomials in $L$ are distinct, so the denominator does not vanish identically. Along the scaling with any fixed nonzero free entries, factor its unique lowest-weight monomial, including its coefficient. The remaining denominator has the form $1+H(z)$ where $H$ is a finite sum of terms of strictly positive weight.

Expanding $(1+H)^{-1}$ at $z=0$ gives an expansion of $F$ through weight zero with remainder $o(1)$. Only finitely many terms are needed because the numerator after division by the leading term has a finite minimum weight and every additional power of $H$ increases it by a fixed positive amount. If $H=0$ no expansion is needed. Every term still has exponent in $L$. Weight zero forces the exponent itself to be zero. Thus the coefficient $c_F$ of weight zero belongs to $K$ and is independent of the free entries.

Take the functions $F-c_F$ for **all** quotients of this kind. This is a countable list since only finite expressions in countably many monomials and coefficients are used. Their real span contains no nonzero constant. Indeed a finite identity can be tested along the same scaling for every summand. The denominators are nonzero for sufficiently small positive $z$. In a finite sum of distinct real powers through weight zero plus $o(1)$, successive division by the smallest remaining power and passage to the limit determines each coefficient uniquely. The constant coefficient of the identity must be zero.

The rational-map assertion therefore places all the centered values in $G$ on a full-dimensional set. We may exclude the zero sets of the countably many denominators, after clearing Laurent powers. These are proper polynomial zero sets. Adding back $c_F$ proves (2). For (1) take the exponent lattice supported on $J$. A vector there that is constant down every column must be zero.

This gives a contraction description at every tensor rank. For instance write any finite decomposition of $T$ into simple tensors, arrange all their vector coordinates as one array and apply (1) to that array. The original tensor is obtained by multiplying the resulting entries and contracting with the fixed equality and summation tensors of the decomposition. All scalar entries from any proper subfamily of factor arrays jointly generate a field in $G$. No rank bound on the starting decomposition is needed.

## Ordinary matrix multiplication has a different obstruction

For any scalar $t$ consider the shear
$$
 \begin{pmatrix}1&t\\0&1\end{pmatrix}=XY.
$$
If the two fields generated over $K$ by the entries of $X$ and $Y$ separately lie in $G$, then $t\in G$. Indeed choose a column $j$ with $X_{2j}\ne0$. Left multiplication of $X$ by the inverse shear gives $Y^{-1}$, so
$$
 t=\frac{X_{1j}}{X_{2j}}-
 \frac{(Y^{-1})_{1j}}{(Y^{-1})_{2j}} .
$$
Both ratios belong to $G$. The same argument applies to any number of factors by grouping all but the last. Thus the field assertion for all ordinary matrix products is impossible for this null space. Proving the corresponding unrestricted exclusion of every such difference of slopes would already settle Erdős similarity. This is where the entrywise argument stops.

## Rational-map avoidance theorem used above

Fix an infinite $A\subset\mathbb R$ and any countable subfield $K\subset\mathbb R$. There exists a Borel null $K$-vector space $G\subset\mathbb R$ containing $K$ with the following properties.

1. For every $\eta>0$ there is one compact $E\subset[0,1]$ of measure greater than $1-\eta$ containing no $a+sA$ for any $a\in\mathbb R$ and $s\in G\setminus\{0\}$.
2. Let $f_1,f_2,\ldots$ be any countable list of real rational functions of $d\ge1$ variables whose real linear span contains no nonzero constant. In every nonempty open box in $\mathbb R^d$, the set of points where all functions are defined and all $f_j(x)$ belong to $G$ has Hausdorff dimension $d$.

A nonzero polynomial zero set has dimension at most one less than the ambient dimension. At each zero a derivative vanishes with a nonzero gradient, by stepping back from a first nonvanishing derivative. Use the implicit function theorem and countably many charts.

## The synchronization group

For bounded $A$ pass to distinct points approaching an accumulation point from one side. After translation and possible reflection let their positive distances form a sequence tending to zero. A compact set containing a copy contains its limit as well. If $A$ is unbounded, avoidance is automatic and we can use any auxiliary sequence tending to zero.

Take finite blocks of these distances $u_1>\cdots>u_N>0$ with indices restarted in each block. Put $\|y\|=\operatorname{dist}(y,\mathbb Z)$ and
$$
 D_B(s)=\max_{i<j}\|s u_i/u_j\|
$$
for block $B$. At stage $n\ge2$ take $P_n=n^4$ blocks of length $N_n=\lceil2^{n^2}\rceil$. Write $\epsilon_n=N_n^{-4}$. Always require $u_1<2^{-n}$ and $u_{i+1}/u_i<\epsilon_n^2$. Stronger separations will be chosen below.

Let $G_0$ consist of $s$ such that for every $\epsilon>0$ the fraction of stage $n$ blocks with $D_B(s)>\epsilon\epsilon_n$ tends to zero. This Borel additive group uses just countably many tests by taking rational $\epsilon$. It is null. On any bounded interval the measure where a single block passes with $\epsilon=1$ is $O(\epsilon_n)$ by the first pair of distances and periodicity. Integrating the fraction of passing blocks proves nullity by Fatou's lemma. Define
$$
 G=K+\bigcap_{c\in K}\{s:cs\in G_0\}.
 \tag{2}
$$
This is a Borel null $K$-vector space containing $K$. For the rational-map assertion it suffices to prove it for $G_0$, since we may include all $K$-multiples in the list without changing its real span.

## Blocking the synchronized slopes

Fix $b=2^z$ with $z$ an integer and $c\in K$. In a block write $N=N_n$. Observe a point $y$ by the word of $N$ cell indices of
$$
 y/(4b u_j)\pmod1
$$
in eight equal half-open cells. We wish to exclude $x+s u_i$ for all $i$ together with $x$, when
$$
 b\le |s|\le2b,\qquad D_B((s-c)/(4b))\le\epsilon_n.
$$
For each $i$ and $j\ne i$ take the predicted cell from $x/(4b u_j)$, adding $c u_i/(4b u_j)$ if $i<j$. Delete as centers the $x$ within circle distance $2\epsilon_n$ of any boundary in these predictions. This costs $O(N^2\epsilon_n)$ for sufficiently late stages by covering the unit interval by periods of length at most one. Then the actual cells of $x+s u_i$ agree with the predictions away from coordinate $i$, by synchronization for $i<j$ and small scale ratio for $i>j$. At coordinate $i$ the circular displacement is between $1/4$ and $1/2$ in magnitude, so the index differs from that of $x$.

Independently mark words with probability $p=N^{-1/14}$. Delete points having marked words, at expected cost $p$. For a fixed remaining candidate center, each $i$ has seven possible words obtained by filling the missing cell differently from the center. These lists are disjoint, since the first change relative to the center occurs at $i$. Delete as centers all $x$ for which no list is completely marked. The additional expected cost, estimated without conditioning on the mark of the center, is at most $(1-p^7)^N\le e^{-\sqrt N}$. Cell tests are measurable. The resulting total cost bound is summable even after multiplying by $P_n$ and a deterministic choice attains it in each block.

Assign summable positive budgets totaling less than $\eta$ to the countably many pairs $(b,c)$. For each pair use every block in a sufficiently late tail. If $s\in G$ is nonzero, choose its band and a representation (2). Then $(s-c)/(4b)\in G_0$, and a passing block exists in that tail. Thus no compact subset of the complement can contain the copy. Reflection is harmless because $G$ is a group. Take a compact subset of the required measure by inner regularity.

## Constructing the blocks

The difficulty is to choose the distances before the rational functions are known. A combination of functions with bounded integer coefficients might be extremely close to zero. We arrange disjoint ranges of troublesome sizes across the blocks of a stage. Linear dependence bounds the number of blocks lost, independently of the real coefficients.

### Uniform oscillation

Use the maximum absolute coefficient norm on polynomials in a fixed monomial basis. At stage $n$ allow dimensions $1\le d\le n$, polynomials of degree at most $n$ and cubes in $[-n,n]^d$. For a common denominator $Q$ of norm one let $V$ be a linear space of numerators with
$$
 \operatorname{dist}(Q,V)\ge1/n.
$$
On cubes where $|Q|\ge1/n$, for norm-one $P\in V$ the integrals
$$
 \int_C \exp(2\pi i\, w P(x)/Q(x))\,dx
 \tag{3}
$$
tend to zero uniformly as $|w|\to\infty$. Otherwise take a convergent subsequence of the coefficients and cube endpoints. A limiting cube of zero volume is harmless. On a positive-volume limiting cube the denominator stays away from zero and the limit quotient is nonconstant since $\operatorname{dist}(Q,\mathbb RP)\ge1/n$. Its critical set has measure zero by the polynomial zero-set argument above. Cover all but arbitrarily small volume of the interior by finitely many disjoint boxes up to boundaries, each with one partial derivative bounded away from zero. This can be done by subdividing into dyadic cubes. The bounds persist for the sequence and second derivatives are bounded on these boxes. One integration by parts along the selected direction gives convergence on each box. The changing boundary contributes vanishing volume. This proves (3).

### A finite Fourier test

Put $N=N_n$ and $\delta=\epsilon_n^2$. For any $m'\le nN$ on the torus of dimension $m'$ use the product of the tents
$$
 \psi(y)=\max(1-\|y\|/\delta,0).
$$
Its Fourier coefficients are nonnegative with sum one and constant coefficient $\delta^{m'}\ge\beta_n=\delta^{nN}$. Indeed the one-dimensional tent is the periodic convolution of the indicator of $[-\delta/2,\delta/2]$ with itself divided by $\delta$, and its coefficients decay quadratically. Choose a common integer cutoff $H_n\ge1$ so that discarding modes with any coordinate larger in magnitude leaves absolute tail below $\beta_n/8$. All choices so far depend only on $n$.

For a given list of functions, consider each prefix of length $l\le n$. Form a common denominator and numerators $f_i=P_i/Q$, normalizing $Q$ to norm one. Use a fixed representation per prefix. Call the prefix eligible on a parent cube if the dimension, domain and degrees satisfy the bounds for (3), all numerator norms are at most $n$, $V=\operatorname{span}_{\mathbb R}(P_1,\ldots,P_l)$ satisfies the distance bound, and $|Q|\ge1/n$ throughout the cube. The empty prefix is always allowed.

### Frequency selection and small divisors

We process successive blocks and, within a block, successive denominators $u_j$ for $2\le j\le N$. Each such step has a prescribed parent side $\ell>0$ inherited from the previous step, initially one. At the start of each block fix a positive threshold $b_B\le1$. Within this block, make successive ratios $u_{i+1}/u_i$ so small that for every eligible prefix and **any** vectors $v_i\in\mathbb Z^l$ with $\|v_i\|_\infty\le H_n$, the following holds. Write
$$
 W_i=\sum_{a=1}^l v_{ia}P_a .
$$
If $i_*$ is the first index with $\|W_i\|_{\rm coeff}\ge b_B$, the sum of $u_iW_i$ for any later indices has norm at most $u_{i_*} b_B/2$. This follows from $\|W_i\|_{\rm coeff}\le n^2 H_n$ and a geometric series.

After $u_1,\ldots,u_{j-1}$ have been fixed, choose $u_j$ small enough for (3) on the middle half of every eligible parent of side $\ell$, with absolute integral at most $\beta_n/8$ times its middle volume whenever $|w|\ge b_B u_{j-1}/(2u_j)$. This is a uniform requirement and uses only the already known parent side. Additional smallness requirements on $u_j$ will be specified below.

After completing the block put $F_B=u_1/u_N$ and choose a positive $a_B<b_B$ so small that
$$
 N F_B C_n a_B<1/10,
$$
where $C_n$ bounds $|P/Q|$ on the allowed domain for polynomials $P$ of norm one with the denominator bounds above. Within the stage take the next $b_{B'}$ smaller than $a_B/(2nD_n)$, with $D_n=n! (1+H_n)^n$. Start the stage with threshold one.

For a fixed prefix call a block bad if some integer vector $v$ of maximum norm at most $H_n$ has
$$
 a_B\le\left\|\sum_a v_a P_a\right\|_{\rm coeff}<b_B .
$$
There are at most $l$ bad blocks for this prefix. Otherwise, among witnesses from distinct bad blocks, one vector lies in the span of later ones. Express it using an independent subset of those later vectors. By a nonsingular coordinate minor and Cramer's rule the coefficients have absolute value at most $D_n$, since the determinant is a nonzero integer. The norm of the earlier combination is then less than $a_B/2$, impossible. Mark bad blocks for every prefix of length at most $n$, even ineligible ones, using the same fixed representations. At most $n(n+1)/2$ blocks are lost among $n^4$. The bad blocks depend on the list, but the distances do not.

### Retaining a definite fraction on each parent

On a good block, use the longest eligible prefix on each parent. In its middle half test the phases
$$
 (u_i/u_j) f_a(x),\qquad i<j,\quad 1\le a\le l
$$
by the product of tents. In a retained Fourier mode the coefficient vectors indexed by $i$ produce the polynomials $W_i$ above. Each has norm either below $a_B$ or at least $b_B$. If they are all small, the phase in cycles has magnitude at most $NF_B C_n a_B<1/10$, so its exponential has positive real part. Otherwise the sum of the large terms in the numerator, after weighting by $u_i/u_j$, has norm at least $b_B u_{i_*}/(2u_j)$ by dominance. The small terms before the first large one need some care. To avoid losing the oscillatory estimate, impose also
$$
 2\pi N F_B C_n a_B<\beta_n/8
$$
when choosing $a_B$. Dropping all small terms costs less than $\beta_n/8$ pointwise in the exponential. The large terms alone have normalized integral at most $\beta_n/8$ in absolute value by (3), after dividing the numerator by its norm and putting that norm in $w$.

The constant term, positivity for all-small modes, the tail estimate and the bound for the other modes give average at least $\beta_n/2$ on the middle half. Thus a fraction at least $\beta_n/2$ there has all phase distances at most $\delta$. On a bad block or for an empty prefix impose no conditions.

### Nested cubes and dimension

Index all denominator steps consecutively by $h=1,2,\ldots$, with stage $n=n(h)$. At step $h$ choose the new side $\ell_h$ to be a sufficiently small fixed multiple, depending only on $n$, of $u_j$. The uniform derivative bound on eligible functions and $u_i\le1$ ensure that on each cube of side $\ell_h$ centered at a successful point all tested phase distances are at most $2\delta$. Indeed each derivative is multiplied by at most $1/u_j$. Require $\ell_h\le\ell_{h-1}/100$, with $\ell_0=1$.

By a maximal separated selection in the middle half of the parent we obtain at least
$$
 c_n(\ell_{h-1}/\ell_h)^d,\qquad c_n=\beta_n/100^{n+1},
$$
children separated by gaps of at least $\ell_h$. For example take centers at pairwise sup distance at least $3\ell_h$ and cover the successful set by cubes of radius $3\ell_h$ about them. The same bound holds when skipping tests. Shrink $u_j$ as needed to ensure at least two children. To control all intermediate scales also require
$$
 \log(1/\ell_h)\ge h^2
 \left(1+\sum_{v=1}^{h+1}\log(100^{n(v)}/c_{n(v)})\right).
 \tag{4}
$$
The step counts, stage sizes and constants here were fixed before any distances. Thus this only requires a smaller next distance from a sequence tending to zero. The thresholds $a_B$ are chosen after these choices and affect only subsequent blocks.

For any given list and open box in dimension $d$, start sufficiently late with one cube of the prescribed preceding side inside a bounded subbox, with stage at least $d$. Give children equal shares of their parent's mass. For a test cube of side $z$ between $\ell_h$ and $\ell_{h-1}$, separation bounds the number of stage-$h$ cubes it meets by $(5z/\ell_h)^d$. Multiplying the child mass estimates gives an upper bound
$$
 C z^d\prod_{v\le h}(100^{n(v)}/c_{n(v)})
$$
for its mass, with a constant for the starting cube. By (4) at step $h-1$ this is $O_\sigma(z^\sigma)$ for every $\sigma<d$. The mass distribution principle gives dimension $d$.

Discard the countably many denominator zero sets, each of dimension at most $d-1$. At a remaining point every fixed prefix is eventually eligible along the containing cubes. Its polynomial data are fixed, its denominator is nonzero there, and its numerator span has positive distance from the denominator since no nonzero constant belongs to the span of the functions. Thus for each fixed function, at all sufficiently late stages every good block satisfies $D_B(f_i(x))\le2\epsilon_n^2$. The bad fraction tends to zero. This proves the rational-map assertion for $G_0$ and finishes the theorem by (2).

