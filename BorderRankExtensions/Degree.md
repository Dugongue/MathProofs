# A single tensor entry forces high-degree equations for border rank

**Written proof for review.** This note uses the elementary extension theorem and finite-section test proved in [Sections](Sections.md). The result is unconditional. The lower bound concerns equations sufficient to define the entire locus, and more precisely equations separating a specified exterior point. There are also low-degree equations vanishing on the locus.

## Main theorem

For every $r\ge19$ let $k$ be the largest positive integer with $9k(k+1)+1\le r$. Over the complex numbers let $V_r$ denote the tensors of border rank at most $r$ in format $r\times r\times r$. There is an explicit rational tensor $P_r$ of **rank and border rank exactly $r+1$** such that every polynomial $F$ vanishing on $V_r$ with $F(P_r)\ne0$ has degree at least $2^k$ **in one specified entry alone**. The same holds for the border cactus rank locus, with the same point. The slices can be symmetric, the entries can be taken from a fixed finite alphabet of integers, and the lower bound applies on the partially symmetric subspace as well.

Consequently the set-theoretic defining degree of $V_r$ is at least $2^k$ with
$$
 k=\left\lfloor\frac{\sqrt{4r+5}-3}{6}\right\rfloor .
$$
In particular this degree grows at least as $2^{\sqrt r/3-O(1)}$. This rules out every polynomial upper bound in $r$. The locus is also the orbit closure of the order-three diagonal unit tensor of dimension $r$, since arbitrary triples of linear maps are limits of invertible triples and their images of the unit tensor are precisely sums of at most $r$ simple tensors.

The same pencil gives $2^k$ isolated real parameter values with optimal real rank, while every other value has real border rank $r+1$. Over every algebraically closed field of positive characteristic we obtain the same degree lower bound for ordinary three-way border rank and border cactus rank. In characteristic two we allow nonsymmetric slices.


## The pencil

First work in characteristic different from two. Use symmetric matrices with indices $0,1,\ldots,k,*$. Write $A(t)$ for the linear space given by
$$
 \begin{aligned}
 M_{ii}&=2M_{0,i+1}+8M_{00} &&(1\le i<k),\\
 M_{kk}&=8M_{00},\\
 M_{*i}&=0 &&(0\le i\le k),\\
 M_{**}&=2M_{01}-tM_{00}.
 \end{aligned}
$$
The free coordinates are $M_{00}$ and the $s=k(k+1)/2$ off-diagonal entries in the first $k+1$ indices. The hyperplane $K$ given by $M_{00}=0$ is independent of $t$. Its coordinate basis matrices have rank at most three. Each consists of a symmetric off-diagonal pair and at most one additional diagonal entry. Let $H(t)$ have free coordinates $M_{00}=1$ and all off-diagonals zero. It varies in exactly one entry, by $-t$ there.

The projective rank-one points of $A(t)$ are easy to read. For a square $xx^{\mathsf T}$ with $x_0=0$, all $x_i^2$ and $x_*^2$ vanish. Otherwise normalize $x_0=1$. Then $x_*=0$, $2x_1=t$, and writing $u_i=x_i/2$ we have $u_1=t/4$. For $f(u)=u^2-2$ we must have
$$
 u_{i+1}=f(u_i)\quad(1\le i<k),\qquad f(u_k)=0 .
$$
Thus a point exists exactly when $f^{\circ k}(t/4)=0$. It is then unique and reduced by the same chart equations. There are $2^k$ distinct roots over the algebraic closure. Indeed $0\mapsto-2\mapsto2\mapsto2$ never returns to zero, so the derivative of the iterate cannot vanish at a root. Over the reals the roots are
$$
 8\cos\left(\frac{(2j+1)\pi}{2^{k+1}}\right),\qquad 0\le j<2^k,
$$
by the double-angle identity.


Apply the extension of [Sections](Sections.md) with the smaller configuration $l=3$ to the fixed basis of $K$. Here we use the lifting identities directly, since the general sufficient size bound in Sections is conservative. Order the columns by the positive triples first and then the negative triples, with lexicographic order on $(i,j)$ starting at zero within each half. In the two rows of the off-diagonal pair, followed by the row for the extra diagonal if present, use the following rows for $X=X'$ and take all other rows zero.
$$
\begin{pmatrix}
0&0&0&0&0&0&-1&1&0&0&0&0&-1&1&0&0&0&0\\
0&0&0&1&0&0&0&0&-1&0&0&0&1&0&0&0&0&-1\\
0&-1&0&0&1&-1&0&0&1&0&0&-1&0&0&0&0&0&1
\end{pmatrix}.
$$
Direct multiplication gives $XJY^{\mathsf T}=0$, and the signed Gram matrix of the three rows has off-diagonal entries one in positions $12,21$, diagonal entry two in position $33$, and zero elsewhere. This is exactly the required lift, with the third row omitted when unnecessary.

The $18s$ auxiliary slices are fixed, independent and rank one. Take $H(t)$ as the remaining slice, padded by zero on auxiliary coordinates. The matrix size $k+2+9s$ is at most the number $r_0=18s+1$ of slices. Add $r-r_0$ rank-one slices on separate fresh diagonal coordinates, then pad the matrix dimensions by zeros to $r$. The independent slices now form the tensor $T(t)$.

The extra diagonal summands contribute just their own reduced points. In a rank-one chart with a pivot in any one block, all other vector entries are zero by the vanishing cross-block entries. Thus the complete projective rank-one section consists of $r-1$ specified points and one additional point precisely at the roots. That point has $00$ entry one and the slice coefficient of $H(t)$ is one, since it belongs to $A(t)$ and the remaining part of its expansion lies in $K$. In particular the $r$ points are independent. For clarity, the $00$ entry alone need not vanish on the auxiliary slices.

At a root, a rank-one basis gives an exact decomposition of length $r$. Away from the roots the reduced section has only $r-1$ points. The finite-section test rules out border cactus rank $r$ or less. On the other hand, for any one root $\alpha$,
$$
 T(t)=T(\alpha)-(t-\alpha)\, e_*\otimes e_*\otimes e_{r_0},
$$
numbering the original final slice by $r_0$. Thus all four ranks are exactly $r+1$ off the roots. This also proves the real statement. The upper bounds use equal first two factors and the lower bounds allow all factors to vary.

All auxiliary entries are in $\{-1,0,1\}$. The only additional constant needed for $H(t)$ is eight. The pencil can be constructed deterministically in polynomial time.


In characteristic two replace the recurrence by $M_{ii}=M_{0,i+1}$ for $i<k$ with $i\ge1$ and $M_{kk}=M_{01}$. Keep the starred cross terms zero and use $M_{**}=M_{01}-tM_{00}$. The condition becomes $t^{2^k}=t$, with $2^k$ distinct roots. The basis element at $01$ may now have rank four. With $l=3$ the nondegenerate quotient in Sections has dimension at least four, so we can choose four independent classes and their duals. Use its two-sided lift over the prime field. Take an exterior parameter in the algebraic closure. If a prime-field exterior point is wanted instead, replace $M_{kk}=M_{01}$ by $M_{kk}=M_{01}+M_{00}$. This gives $t^{2^k}=t+1$ with distinct roots and exterior point zero.

## Consequences for equations

In characteristic zero take $P_r=T(0)$ without further scaling. Any separating polynomial restricts to a nonzero polynomial in $t$ vanishing at all $2^k$ roots. Since only one entry varies, its degree in that entry is at least $2^k$. The same argument works in the other characteristics. On the partially symmetric subspace in characteristic zero the same conclusion applies to the closure using only sums with equal first two factors, since the positive instances have such decompositions.

* Some equation of any set-theoretic defining family, finite or infinite, must separate this point. This includes ideal generators. The bound concerns the maximum required degree, not the least degree of a nonzero equation.
* A matrix test using minors of size at most $b$ and entries of degree at most $d$ cannot separate this point if $bd<2^k$ and all its test minors vanish on the locus. In particular any complete collection of such necessary tests must reach this product bound somewhere.
* In characteristic zero, even the restriction of a separator to the pencil needs at least $2^{k-1}+1$ monomials by Descartes' rule of signs applied to a nonzero real or imaginary part. There are $2^{k-1}$ positive roots. Since the varying entry has zero constant term, this requires that many distinct exponents of the entry in the original polynomial. High degree and many monomials do not imply large unrestricted arithmetic circuits.

* For every fixed positive $a$, at the grouped power $P_r^{\otimes a}$ any polynomial separating from border rank at most $r^a$ has total degree at least $2^k/a$. Indeed the power pencil has degree at most $a$ and the finite-section product rule keeps the exterior point outside even the border cactus locus.
* For each order $d\ge3$ one can tensor the pencil with fixed nonzero vectors in the remaining modes. Contraction back and extension by these vectors preserve ordinary and border rank. With standard basis vectors the variation is still in just one entry.
* Over the reals a quantifier-free Boolean formula in signs of polynomials defining real border rank at most $r$ must have sum of degrees at least $2^k$. On the pencil ignore polynomials identically zero there. At an isolated accepted parameter at least one remaining polynomial vanishes, since otherwise all signs are locally constant.

For comparison, the exponential degree here comes from a one-dimensional section with many distinct points. The hardness of deciding a threshold and conditional lower bounds on circuit sizes of separating equations in [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1) concern different measures. We use no separation assumption on complexity classes.
