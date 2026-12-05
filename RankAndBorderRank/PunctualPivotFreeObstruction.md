# A punctual obstruction to pivot-free row determinants

Let $K$ be algebraically closed, of any characteristic, and fix $n\ge12$. Put $m=n-1$, $d=n-3$, $C=2^m$, and distinguish the $nk$ row factors of $P_n^{\otimes k}$. Consider $d$ admissible row matrices in each copy. In a selected row the two diagonal covectors have nonzero coefficient on the selected label and the upper-right covector has zero coefficient there. These conditions apply in any label basis used by the triangular row-matrix test. The other entry can be an arbitrary covector of that row. Each matrix is evaluated in any affine row chart containing the scheme.

**Theorem.** There are inclusion-minimal punctual Gorenstein apolar schemes of length $r$ with

$$
C^k\le r\le C^k+\Gamma^k,\qquad \Gamma=2+(n+1)\bigl(d(n-2)+s\bigr)<C,\qquad s=\left\lceil\frac{3d^2}{4}\right\rceil,
$$

such that, for every allowed choice of row matrices and every evaluating functional, the image dimension of the Kronecker-product map on the evaluation algebra is at least

$$
\left(\frac{s}{8}\cdot2^d\right)^k=\left(\frac{s}{32}\right)^k C^k.
$$

The Boolean scheme is an invariant replacement of length $C^k$. The initial scheme is punctual and is obtained from functionals in two different degrees.

## Choosing auxiliary coefficients

In one copy write $x_{r,h}$ for the affine non-anchor variables, where $r\in[n]$ and $h\in[m]$. Set $Z=d(n-2)$, $B_*=d(4n-11)$, $L=Z+s$ and $T=n+2$. Choose $L$ vectors $c_\ell=(c_{r,h,\ell})_{r,h}\in K^{nm}$ with all entries nonzero. We impose three generic conditions.

First, for each physical row, any nonzero homogeneous quadric in at most four linear forms on the non-anchor variables vanishes at at most $4m-7$ of the projective projections $[c_{r,1,\ell}:\cdots:c_{r,m,\ell}]$, and any nonzero linear form vanishes at at most $m-1$ of them. The projective family of the quadrics in question is closed and has dimension at most $4(m-4)+9=4m-7$. It is the image of the projective bundle of quadratic forms on the tautological rank-four subspace over the Grassmannian, whose fibers have dimension nine. A nonzero member cuts out a subset of dimension at most $m-2$ in $\mathbb P^{m-1}$. The incidence of a quadric with $4m-6$ specified projected points has dimension strictly less than $(4m-6)(m-1)$. Its image is closed because the quadric parameter space is projective. Excluding these incidences for finitely many subsets of the points and for every row gives the quadric condition. The argument for the linear condition uses the projective space of hyperplanes, of dimension $m-1$.

Second, evaluation on the $c_\ell$ sends the span of the monomials $x_{r,h}x_{s,h}$ with fixed-label repetitions onto $K^L$. This space has dimension $m\binom{n+1}{2}\ge L$.

Third, consider all choices of $m$ distinct physical rows. For each such choice take the products involving one non-anchor variable from each of the $m$ rows in which the first two rows use the same label. Evaluation on the $c_\ell$ of their span is onto $K^L$. The space has dimension $n m^{m-1}\ge m\binom{n+1}{2}\ge L$.

For the second and third conditions, independent polynomial functions on affine space over an infinite field have evaluations that span the dual of their function space. Thus the required maximal evaluation ranks are nonempty open conditions. The parameter space of the coefficient vectors is irreducible, so all three conditions and the nonzero coordinate requirements hold simultaneously.

## The punctual scheme

In each copy introduce the algebra $G_b$ obtained by taking the fiber product over $K$ of the $L$ algebras $K[t_\ell]/t_\ell^{T+1}$ and identifying their socle generators $t_\ell^T$ to a common element $y_G$. Its dimension is $2+L(T-1)=\Gamma$. Positive-degree elements in different chain summands have zero product. The map $x_{r,h}\mapsto\sum_\ell c_{r,h,\ell}t_\ell$ specifies the auxiliary row evaluations. Its top functional reads the coefficient of $y_G$.

Let $B$ be the Boolean algebra on $km$ variables, one for each non-anchor label in each copy, with each row variable mapped to its label variable and the anchor mapped to one. Let $G=\bigotimes_{b=1}^kG_b$, with rows mapped as above and anchors mapped to one. Write $R$ for the polynomial ring on all non-anchor row variables and $\pi_B,\pi_G$ for its maps to the two algebras. Define

$$
F=\tau_B\pi_B+\tau_G\pi_G,
$$

where both functionals read their respective top coefficients. The $G$ part vanishes on every visible row word because each individual copy contributes at most $n$ non-anchor factors and $T>n$. Thus $F$ evaluates the external permanent.

Set $A=R/\operatorname{rad}H_F$, where $H_F(p,q)=F(pq)$. The pairing on $A$ is nondegenerate and its dimension is at most $C^k+\Gamma^k$ because $F$ factors through $B\oplus G$. The positive-augmentation ideal maps to nilpotent ideals in both algebras, so $A$ is local with residue field $K$. Its socle is one dimensional, since a socle element with zero value under $F$ pairs to zero with all of $A$. Thus the row coordinates define a punctual Gorenstein apolar scheme in the anchor charts.

There is a visible linear combination which spans the socle in $A$. In each copy choose one genuine degree-$m$ permutation word. Subtract a combination of the repeated-label words from the third generic condition to cancel its $G_b$ image. Interpolation applies because the components are degree-$m$ chain powers with coefficients given by evaluation at the $c_\ell$, and $m<T$. The Boolean image remains the Boolean socle generator of that copy. Taking the product of these visible combinations gives a visible combination whose Boolean image is the global socle generator and whose $G$ image is zero. Its $A$ image is a nonzero socle element with required evaluation one. Any nonzero ideal in a finite local ring meets the socle by taking its last nonzero multiple by powers of the maximal ideal. It follows that this scheme is inclusion-minimal. In other unit charts the same visible combination is divided by the product of the chart covectors and still evaluates to one. As an algebra element it changes by a nonzero scalar because it belongs to the socle. Consequently every evaluating functional is nonzero on the socle and has trivial associative pairing radical.

For the lower length bound, choose one representative row coordinate per label in each copy. In the evaluation pairing compare products on label subsets $S$ to products on the complements of label subsets $U$. The Boolean part is the identity matrix. The $G$ part can be nonzero only if the total degree is $Tk>mk$, hence only if $|S|>|U|$. In an order by cardinality the pairing matrix is lower triangular with diagonal one, giving $\dim A\ge C^k$. Finally $4\Gamma\le f(n)=7n^3-31n^2+16n+62$, and $f(12)=7886<4\cdot2^{11}$. Subtracting $f(n+1)$ from $2f(n)$ gives a strictly positive cubic for $n\ge12$, proving $\Gamma<C$ for all those $n$.

## Lower bounding the image with no unit pivot

It suffices to use the homogeneous row covectors as numerators in the original anchor charts. Changing the chart multiplies the Kronecker matrix by the inverse of the product of its chosen row anchor evaluations, a scalar unit of $A$. In each selected row the determinant numerator is a nonzero homogeneous quadric because the coefficient of the square of the selected label is the product of its two nonzero diagonal coefficients. Dehomogenize by the original anchor. At least one homogeneous component in the non-anchor variables of degrees zero, one and two is nonzero. The degree-two component is a polynomial in the linear parts of the four covectors. After setting $x_{r,h}=c_{r,h,\ell}t$, the determinant can vanish identically on at most $4m-7$ chains by the first generic condition. In addition, an individual matrix can vanish identically on at most $m-1$ chains. If a diagonal covector has nonzero constant component, the matrix never vanishes identically. Otherwise one diagonal covector gives a nonzero linear form subject to the first generic condition. Thus there are at most $B_*$ pairs of a selected matrix and a chain on which the determinant vanishes identically, and at most $Z$ individual chains on which some selected matrix vanishes identically.

Fix a chain with no zero matrix, and let $b$ denote the number of its matrices whose determinant vanishes identically. Over $K[[t]]$ each other matrix has two finite Smith exponents whose sum is at most two, since its determinant has degree at most two. Each of the $b$ remaining matrices has one finite exponent, at most one since its entries are affine linear in $t$. The Kronecker product has $2^{d-b}$ finite exponents with average at most $d$, given by the sums obtained by choosing one finite exponent per factor. On $K[t]/t^{T-3}$ a diagonal entry with exponent $e$ has image dimension $\max(T-3-e,0)\ge T-3-e$. The matrix image dimension over this truncated chain is therefore at least $2^{d-b}(T-3-d)=2\cdot2^{d-b}$.

Let $z\le Z$ count the chains on which at least one matrix vanishes identically. The sum of the $b$ counts on the other chains is at most $B_*-z$. By convexity of $2^{-x}$, the sum of their rank factors $2^{-b}$ is at least

$$
(L-z)2^{-(B_*-z)/(L-z)}\ge s\,2^{-(B_*-Z)/s}\ge s/16.
$$

The first inequality follows because $u\mapsto \tfrac12u\,2^{-(B_*-L)/u}$ is increasing for $u>0$, using $B_*\ge L$. The second uses $B_*-Z=3d^2$ and $s\ge3d^2/4$.

To see these ranks inside the image over $A$, the second generic condition gives, for each copy and chain, a polynomial with zero Boolean image and $G_b$ image exactly $t_\ell^2$. Multiplication by a row coordinate having nonzero coefficient on that chain then gives the higher powers up to nonzero scalar. Test the Kronecker map using input polynomials and dual readout polynomials supported on each chain in degrees $2,\dots,T-2$, tensored across copies. Multipliers from different chain choices have zero cross-pairings in $G_b$, and the Boolean part of every pairing is zero. For equal chain choices in a copy, the block entries read the coefficient of $t^T$ after input and readout each contribute $t^2$ times a polynomial. This is the top pairing of $K[t]/t^{T-3}$ on its matrix map, so its rank is the image dimension just computed. These restricted blocks provide a lower bound on the full image dimension on $A$ since their pairings factor through that image. Summing the diagonal blocks over chain tuples and multiplying the ranks across the copies gives at least $(2^d s/8)^k$. This proves the theorem. $\square$

## Punctual witnesses with arbitrary $n\ge4$

For every fixed $n\ge4$ a single chain in each copy gives an explicit scheme with exponential overhead. Choose integers $0=a_0<a_1=1<a_2<\cdots<a_m=A_*$ whose unordered pairwise sums, allowing repeats, are all distinct. One choice is $a_j=3^{j-1}$ for $j\ge1$. For $n=4$ use $(0,1,4,6)$. In copy $b$ send $x_{r,h}$ to $c_{r,h}t_b^{a_h}$ in $K[t_b]/t_b^{T+1}$. All scalars $c_{r,h}$ are one except for $c_{1,1}\ne0,1$. Send each anchor to one. The auxiliary algebra $G$ is the tensor product of the $k$ chains, and $B$ is the same Boolean algebra as above. Use the sum of the top functionals. Taking $T=nA_*+1$ makes the auxiliary top moment of each visible word zero.

The images of the row coordinates generate the full fiber product of $B$ and $G$ over $K$. Indeed the difference of the first-label coordinates in rows one and two generates the pure auxiliary element $t_b$ up to nonzero scalar in each copy. Subtracting the corresponding pure powers then gives the Boolean generators. The radical of the sum of top pairings on this fiber product is the line spanned by the difference of the two normalized socle generators. To check this, test against each positive-degree ideal separately. The annihilator of the positive-degree ideal under each perfect top pairing is the corresponding socle line. A final test against the common unit says the two top coefficients sum to zero. Thus the evaluation algebra has exact length $C^k+(T+1)^k-2$ and a one-dimensional shared socle. In each copy choose two genuine words differing by swapping the first label and the anchor between rows one and two. Their Boolean images agree, and their auxiliary images differ by the factor $c_{1,1}$. A linear combination therefore gives the Boolean socle generator with zero auxiliary image and prescribed visible value one. The product of these combinations proves inclusion-minimality and nondegeneracy for every evaluating functional in every chart, as above.

Each determinant numerator is a nonzero homogeneous quadric, and its ordinary monomials give distinct exponents after substitution of the scaled powers of $t_b$. It therefore remains nonzero as a polynomial of degree at most $2A_*$. Each pair of Smith exponents has sum at most $2A_*$, so the $2^d$ Kronecker exponents in one copy have average at most $dA_*$. Here input and readout can both be supported in the pure auxiliary ideal using $t_b$ instead of $t_b^2$. Their restricted pairing is the top pairing for $K[t_b]/t_b^{T-1}$, and its image rank is at least $2^d(T-1-dA_*)$. Tensoring across the copies gives image dimension at least $(3\cdot 2^d A_*)^k$ for the stated $T$, which exceeds the length by an exponential factor since $3\cdot2^d A_*>nA_*+2$ and $3\cdot2^d A_*>C$. In particular, for $n=4$ the exact length is $8^k+26^k-2$, and every allowed image dimension is at least $36^k$.
