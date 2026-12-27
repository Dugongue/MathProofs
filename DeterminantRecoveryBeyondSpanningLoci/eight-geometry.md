# Absolute simplicity with a near-full rank threshold for spanning

Fix $0<\epsilon<1$. Over $k=\mathbb F_3$ the unrestricted special-linear three-tensor problem reduces by at most seven nonadaptive tests to square trilinear forms of dimension $D$ with the following simultaneous properties in every mode.

* Each ordered pair is absolutely simple, meaning strict dimension expansion for every proper nonzero subspace under the labeled matrices, even after extending scalars.
* The minimum rank of a nonzero contraction is $\Theta_\epsilon(\sqrt D)$ both over $k$ and over its algebraic closure.
* The least rank threshold at which **rational** contraction vectors span is at least $(1-\epsilon)D$. In fact all vectors below this threshold lie in a subspace of dimension at most $\epsilon D$.

Here the output dimension is quadratic in the dimension of the intermediate one-vertex algebra. The result rules out extending the rational low-rank spanning criterion of *From determinantal equations to graph isomorphism inside absolutely simple tensor factors* to these outputs even with an unrestricted method for finding all points below the stated threshold. It gives no lower bound on arbitrary reductions to ordinary tensor isomorphism.

## Compressing the field blocks to one

We use the one-vertex reduction and the evaluation pairings of *Special-linear isomorphism reduces to absolute simplicity in every pair*. Recall that it suffices to handle trilinear forms $T$ on three spaces $V_i$ of a common even dimension $n$ for which all three signs of each transporter agree. These are obtained from the even-dimensional commutative local algebras in *One residue field and one constrained mode suffice over the ternary field*. In particular the product of the signs gives the required bit.

Take $m=cn$ with integer $c>\max(6,2/\epsilon)$. Each mode has the same decomposition $H\oplus R$, with
$$
R=\bigoplus_{a=1}^3\left(V_a^{\oplus(m+1)}\oplus (V_a^*)^{\oplus m}\right),\qquad r=\dim R=3n(2m+1).
$$
Call the copies positive and negative respectively. In each ordered pairing of two radicals let $L$ be the space with independent coefficients for all evaluations between opposite-sign copies of the same color $a$, identifying its coordinates for each of the three pairs in a fixed order. Put
$$
N=\dim L+2=6m(m+1)+2,\quad H=\mathbb F_{3^N},\quad D=N+r.
$$
Then $N>3r$, $r/D<\epsilon$. Unlike the many-block construction, we will use a single quotient $\pi:H\to L$ whose kernel has dimension two.

Write $l=N/2=3m(m+1)+1$, odd and coprime to three. Take a generator $\gamma$ of the field $\mathbb F_{3^l}$ over $k$ and take $i^2=-1$ in $H$. Put $\alpha=\gamma(1+i)$. The conjugate over the degree-$l$ subfield is $\gamma(1-i)$, so their sum is $2\gamma$ and their product is $2\gamma^2$. In particular $k(\alpha)=H$, since the conjugate is a power of $\alpha$ and the sum recovers $\gamma$. Choose any surjection $\pi$ with kernel $K=\langle1,\alpha\rangle_k$. These choices have deterministic polynomial cost by [Shoup's irreducible polynomial construction](https://www.shoup.net/papers/detirred.pdf) for the degree-$l$ field, then a quadratic extension and ordinary linear algebra.

**Rigidity of the kernel.** If $u\sigma(K)=K$ for $u\in H^\times$ and $\sigma\in\operatorname{Gal}(H/k)$, then $\sigma=1$ and $u\in k^\times$. Indeed $\sigma(\alpha)$ must be a fractional linear transformation of $\alpha$ over $k$. Since these transformations commute with $\sigma$, the order of $\sigma$ divides both $N$ and $|\mathrm{PGL}_2(3)|=24$ by generation of $H$. The common divisor is two. In the involution case, a relation
$$
(c'\alpha+d')\bar\alpha=a'\alpha+b'
$$
would imply $2c'\gamma^2+2d'\gamma-(a'+d')\alpha-b'=0$. Independence of $1,\alpha$ over the subfield and the degree of $\gamma$ force all four coefficients to vanish. Thus $\sigma=1$, and multiplication preserving $K$ is scalar since $1,\alpha,\alpha^2$ are independent.

## The tensor and its rank gap

Use $\operatorname{Tr}_{H/k}(xyz)$ on three heads. With one head $x$ use the pairing $\pi(x)$ on the other two radicals. With two heads and one radical use zero. On three radicals use $T$ on the first positive copy of color $j$ in mode $j$.

A pure radical contraction has rank at most $2r$ because the head-head block vanishes. Any rational vector with nonzero head has rank at least $N$ by the nonsingular trace block. Consequently $R$ is intrinsic and all rational vectors of rank below $N$ lie in $R$. This proves the spanning bound.

Over the algebraic closure, a nonzero radical component still yields rank at least $m$: restrict to the block with one head argument and one radical argument, and vary the opposite copies against a nonzero component. The resulting $m$ or more functionals of the head are independent by surjectivity of $\pi$. In fact the two off-diagonal blocks each have rank at least $m$ for a pure radical vector. A pure negative vector in just one copy has rank $2(m+1)$ since the three-radical term vanishes. For a pure head outside the extended kernel, at least one evaluation block is a nonzero multiple of an identity of size $n$. Inside the extended kernel, the split field coordinates of a nonzero vector are $a+b\alpha^{3^j}$ for $0\le j<N$, with at most one zero by distinctness of the conjugates. The diagonal trace block therefore has rank at least $N-1$. These estimates prove both minimum-rank assertions.

## Transporters

The proof of head-shift elimination in *Special-linear isomorphism reduces to absolute simplicity in every pair* uses only surjectivity of $\pi$ and at least two copies of each sign. Explicitly, write the images of the heads as graphs of shifts into $R$. Test two such graph vectors against one negative copy in the third mode. The three-radical term is zero. If the first head label vanishes in the column paired with this negative copy, varying the second head forces the first shift's positive components of the tested color to vanish. The kernels for two different columns sum to $H$ since the columns are independent. Thus all positive shifts vanish. Testing positive copies now gives the same conclusion for the negative shifts.

The maps on the heads preserve the trace form and hence are $u_j\sigma$ for a common field automorphism and $\prod u_j=1$. This follows by trace duality and evaluation of the resulting multiplication isotopy at the units. Each preserves $K$ by the one-head equations, so each is a scalar $\lambda_j$ by kernel rigidity. Their determinants are one by even $N$. As in the earlier construction, independent opposite-copy evaluations force the maps in mode $j$ on every positive and negative copy of color $a$ to be $\lambda_j g_a$ and $\lambda_j g_a^{-t}$, respectively. Indeed the individual kernels force separate maps on all copies, and each pair of opposite maps in distinct modes has transpose product $\lambda_k^{-1}I$ for the remaining mode $k$. The product of the $\lambda_j$ is one, so the remaining equation is precisely transport of $T$ by $(g_a)$. Conversely these maps lift with identity heads. Even $n$ and the odd total copy count give determinant $\prod_a\det g_a$ on each mode, as required.

## Absolute simplicity

For a fixed ordered pair and a nonzero source subspace $X$ over $k$, let $Y$ be its total image in the target dual. Put $A=X\cap R$, $B=\operatorname{pr}_H X$, $a=\dim A$. The pure head labels applied to $A$ yield in $Y\cap R^*$ a space of dimension at least $a-3n$. Indeed if the positive and negative coordinate spans of $A$ for color $j$ have dimensions $u_j,w_j$, these evaluations span dimension $\sum_j(mu_j+(m+1)w_j)$, while $a\le\sum_j((m+1)u_j+mw_j)$. For $B=0$ the head projection also has dimension at least $m$ from a nonzero radical vector. This gives strict expansion.

If $B\ne0$, the head projection of $Y$ is full by the trace pairing. Failure of strict expansion forces $d=N-\dim B\le3n$. Then $X\cap H$ is nonzero since its codimension in $H$ is at most $d+r<N$. Thus pure head labels give the entire pure head dual inside $Y$. The projection onto $R^*$ is also full. Otherwise test an annihilator against negative labels. Any nonzero positive part forces at least $m$ independent equations on $\pi(B)$ by varying the opposite copies, impossible since $\operatorname{codim}\pi(B)\le d<m$. Once the positive part vanishes, positive labels kill the negative part in exactly the same way. In both tests the three-radical term vanishes. Hence $Y$ is full and failure requires $X$ full.

For absolute simplicity consider an endomorphism pair $C,D'$ satisfying $F_T(Cx,y,z)=F_T(x,D'y,z)$ for every triple in the chosen order. Every nonzero such pair is invertible by applying strict expansion to kernel and image of the intertwining maps $C,(D')^t$ and adding dimensions. It preserves the radicals by the rank gap. On the head quotients the two maps are multiplication by a common $u\in H$, by the trace block. To see $uK\subseteq K$, take the second argument in $K$, the first in $R$ and the third in a negative copy. The first side vanishes, as does the three-radical term on the second side. This tests the coordinates of $\pi(uy)$ involving negative third arguments. To test the remaining coordinates keep the second argument in $K$, choose a negative first argument and a positive third argument. Again the three-radical term vanishes. Thus $u$ is a ground-field scalar by kernel rigidity. Subtracting that scalar identity gives an endomorphism with singular head quotient, necessarily zero.

The scalar endomorphism conclusion implies absolute simplicity here. A positive maximum deficiency after extending scalars would give a unique largest maximizing space by submodularity, descending by Frobenius. With nonnegative expansion established, a proper nonzero tight space of least dimension instead gives a simple tight subrepresentation. Its Frobenius translates span a tight subrepresentation by the dimension formula, hence the full tuple by descent. Their sum is direct after omitting redundant terms, since each intersection with a preceding partial sum is tight, hence zero or the entire new simple summand. Projection onto a proper summand contradicts the scalar endomorphism equations, which retain their solution dimension under extension of scalars. This proves the assertion for every ordered pair.


## A sublinear exceptional dimension

There is a further tradeoff. Fix an integer $q\ge2$ and use $m=7n^q$ instead. The arguments above require only $m>3n$, $N>3r$ and the stated arithmetic of $N/2$, all still valid. Now $D=\Theta(n^{2q})$ and $r=\Theta(n^{q+1})$. Every rational vector of rank below $D-r$ is confined to the $r$-space in its mode. Thus for any fixed $\delta>0$ the exceptional dimension can be made $O(D^{1/2+\delta})$ at polynomial cost by taking $1/(2q)\le\delta$. The geometric minimum rank in this variant is at least $n$ by the same block estimates. The square-root minimum-rank assertion above concerns the original linear choice of $m$.
