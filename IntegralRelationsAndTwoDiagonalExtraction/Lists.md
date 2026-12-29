# Why even very accurate lists may have to be replaced

Let $X_D$ be the product of two identity wires of size $D$ on four labeled legs. Take as fixed supply the common four-leg label of size $2^{20}$. Its $n$-th power has size $D^{20}$ for $D=2^n$. It supplies $X_D$ exactly by one product of ternary matrices, simply by indexing its terms by pairs.

**Theorem.** For all large $n$ there are polynomial-size lists of ternary images of this same powered supply with all the following properties.

1. For each distinguished leg, the least length of an integral annihilator of the list slices detecting the slices of $X_D$ is finite and at least $2^{n^2}$.
2. For every fixed integer base $q\ge2$ and precision $c\ge1$, the list gives $X_D$ up to a **pure** error divisible by $q^{cn}$ and also up to a separate **pure** error of sup norm at most $q^{-cn}$. For each fixed $q,c$ these hold eventually with scalar combinations of height $O_{q,c}(n)$ bits. For $q=2$ these are two-error witnesses with either error zero at will.
3. Let $Z$ be the direct sum of the entire list, retaining all four local copies of the list index. Even over $\mathbb C$, the **border** copy cost of $X_D$ from $Z$ is at least $D^{2/3-o(1)}$. A single copy of $Z$ cannot even give $X_{\lceil n^5 D^{1/3}\rceil}$ in the border sense.

These are simultaneous assertions at one block length, with fresh lists possible at every length. They do not prohibit an asymptotic conversion from powers of a fixed block. A different list of length one works exactly from the original supply.

## 1. Integral chains

Put $h=n^2$, $H=2(n-1)h$, and $B=D^{12}$. For $2\le q\le n$ choose two chains of arrays $R_0^\pm,\ldots,R_h^\pm$ in the output format, with the initial arrays both equal to $X_D$. The positive-index entries are independent parameters in $\{0,\ldots,B-1\}$, with fresh chains for each $q$. The list contains
$$
     W_j^+=R_j^+-qR_{j+1}^+,\qquad
     W_j^-=qR_j^- -R_{j+1}^-,\qquad 0\le j<h .
$$
Every block uses at most $(n+1)BD^4$ signed coordinate terms and hence is a single ternary image of the stated supply. Stack the blocks on the first leg, giving $W$ of shape $(HD,D,D,D)$. Its entries are an invertible affine change of the $N=HD^4$ parameters.

The sum of the first $p$ positive blocks with weights $q^j$ is $X_D-q^p R_p^+$. The first $p$ negative blocks with weights $q^{-j-1}$ give $X_D-q^{-p} R_p^-$. Take $p=cn$ or $p=(c+13)n$ respectively, rounding upward if needed. For the length lower bound take $q=2,p=h$ in the positive identity. Pairing each slice with an integral list annihilator shows every target pairing is divisible by $2^h$. Each target entry is zero or one. Infinite length would mean exact capture of all slices, hence exact restriction from $Z$ by freely combining the slices on the distinguished leg, which the next section excludes.

## 2. Avoiding even limiting maps

We prove a slightly stronger version useful for [adding a prescribed incidence scheme](Incidence.md). One may append $d_0=O(1)$ fixed additional first-leg slices to the stack, of arbitrary fixed content for this $n$. Denote the extended tensor by $\widetilde W$. The original theorem uses $d_0=0$. A product map on the direct sum of the $H$ blocks gives a sum of $H$ product maps on the stack, by selecting one block on the first leg at a time. All statements continue to hold on taking closures.

Consider $J$ product maps from $\widetilde W$ to four legs of dimension $m\le D$, with
$$
            p=Jm(HD+d_0+3D)
$$
complex scalar parameters. Let $\Phi$ be their sum as a linear operator. We will exclude $X_m$ in the closure of these outputs whenever
$$
                     J^3 D H=o(m^3).
$$
Only finitely many specified sequences of $m,J$ are needed, so the estimates below can be applied jointly.

Group one end of each wire on each side of a matrix flattening, with the extended first leg on the left. Thus $X_m$ is the identity of size $m^2$. If $\Phi(\widetilde W)$ is within $1/2$ of this identity in Frobenius norm, project the first **output** leg off the images of its additional $d_0$ input coordinates under all $J$ maps, losing at most $Jd_0=o(m)$ dimensions. This kills the extra contribution. On the grouped left use an orthonormal quotient to dimension $d\ge m^2/2$ and on the grouped right the corresponding isometric inclusion, so the compressed target is $I_d$. One can always take exactly $\lceil m^2/2\rceil$ rows. The resulting operator on the original variable stack is a sum of $J$ left and right multiplications.

By the [stable rank lemma](Pencils.md) the uncompressed operator on that stack has at least
$$
                  R=\left\lfloor\frac{m^4}{64J^2}\right\rfloor
$$
singular values bounded below by a positive constant depending on the fixed problem size and stack, uniformly in the maps. The same holds after precomposition with the invertible linear part of the chain change, with a possibly smaller positive constant. In other words write the output as $A(\xi)g+b(\xi)$, where $g$ is the grid parameter vector and $\xi$ the $p$ map parameters. The entries of $A,b$ are polynomials of degree at most four in $\xi$. Along any approximating sequence for fixed $g$, the $R$-th singular value of $A$ stays bounded below.

Choose a maximal absolute $R$-minor of $A$. Its inverse has bounded entries along the sequence. Indeed all cofactors are bounded by the norm of $\wedge^{R-1} A$, and the chosen determinant is at least the norm of $\wedge^R A$ divided by the square root of the number of minors. Their ratio is controlled by the reciprocal $R$-th singular value. Pass to a subsequence with fixed pivot rows and columns. Fixing the $N-R$ nonpivot grid parameters, solve the pivot equations for **exact** right-hand side $X_m$ on these rows. The corresponding rational functions of $\xi$ tend to the actual $R$ pivot entries of $g$, by the inverse bound. Their common denominator and numerators have degree at most $4R$. This argument applies to complex border restriction, since the image of the polynomial parameter map is constructible and its complex Euclidean closure equals its Zariski closure.

## 3. Counting by interpolation

For a fixed pivot choice and fixed nonpivot data, at most
$$
                    \binom{p+4R^2 B}{p}
$$
different pivot grid vectors are limits of these rational functions. For each such vector compose its grid indicator polynomial, of degree at most $R(B-1)$ by coordinate Lagrange interpolation, with the rational functions. The compositions are linearly independent, as seen by taking the realizing limits. Clearing a common denominator proves the bound by the dimension of a polynomial space.

There are at most $(m^4 N)^R\le(HD^8)^R$ pivot choices. Thus the fraction of bad grid points is at most
$$
       \left(\frac{HD^8}{B}\right)^R\binom{p+4R^2 B}{p}=o(1).
$$
Indeed $p=o(R)$ by hypothesis and the logarithm of the binomial is $O(p\log D)$, while the first factor saves $(4-o(1))R\log D$ bits. This is an existence proof over the integer grid.

For $m=D$ use $J=\lfloor D^{2/3}/n^2\rfloor$, then divide the forbidden count by $H$ to allow full direct-sum copies. For $m=\lceil n^5D^{1/3}\rceil$ take $J=H$. Both meet the hypothesis. The union of the two exceptional fractions still tends to zero. $\square$
