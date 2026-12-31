# Lie exponents of solvable and split semisimple groups

For the Lie exponent of [Blasiak, Cohn, Grochow, Pratt and Umans, Definition 4.1 and §5](https://arxiv.org/pdf/2204.03826#page=9), the unrestricted family question has an affirmative answer even among centerless solvable groups. For split semisimple groups of positive rank, finiteness holds exactly in ranks at least two.

| Group | Lie exponent |
| --- | --- |
| Real Heisenberg group of dimension $2k+1$, $k\ge 1$ | $2+1/k$ |
| Its centerless dilation extension below | $6(k+1)/(3k-1)$ |
| Split real semisimple group of rank $1$ | $+\infty$ |
| Split real semisimple group of rank $2$ | $6$ |
| Split real semisimple group of rank $3$ | $9/2$ |
| Split real semisimple group of rank $r\ge 4$ | At most $3r/(r-1)$ |

In particular $\mathrm{SL}(n,\mathbb R)$ has finite Lie exponent precisely for $n\ge 3$ among $n\ge 2$. Both solvable families have exponents tending to $2$. They fall strictly below $3$ for $k\ge 2$ and $k\ge 4$, respectively. The Heisenberg triple is due to Cohn and Umans.

The statements concern a dimension invariant. They give no bound on the ordinary matrix multiplication exponent. The [later framework of Blasiak et al., Theorem A and §1.2](https://arxiv.org/pdf/2410.14905#page=4) requires additional separation data to obtain algorithms. In fact the unrestricted implication asked about in Question 4.2 of the earlier paper is equivalent to the ordinary exponent being $2$. One direction follows by taking the limit in the first row. The converse follows from the packing inequality below.

## The invariant and a strict packing inequality

Let $G$ have real dimension $d>0$ and let $r$ be the real dimension of a Cartan subalgebra of its Lie algebra. A triple of nonempty smooth submanifolds $X,Y,Z$ has the triple product property (TPP) if

$$
q_X q_Y q_Z=1,\qquad q_M\in Q(M)=\{uv^{-1}:u,v\in M\}
\quad\Longrightarrow\quad q_X=q_Y=q_Z=1.
$$

For subgroups $Q(M)=M$. Write $S=\dim X+\dim Y+\dim Z$. The Lie exponent is the infimum of

$$
\frac{r}{S/3-(d-r)/2}
$$

over TPP triples with positive denominator, taking the empty infimum to be $+\infty$. Thus the largest attainable $S$ determines the answer.

Each pair, say $X,Y$, has an injective map $(x,y)\mapsto x^{-1}y$ into $G$, since equality of two values would give a common quotient of $X$ and $Y$. Hence $\dim X+\dim Y\le d$ by invariance of domain. If $\dim Z>0$ the inequality is strict. Indeed, at equality the image of

$$
(x,y)\longmapsto x_0x^{-1}yy_0^{-1}
$$

would be open, contain $1$, and lie in $Q(X)Q(Y)$. It would meet $Q(Z)^{-1}$ away from $1$, contradicting the TPP. Cyclic permutations give the other inequalities. This is the pairwise argument of [Blasiak et al., Proposition 4.3](https://arxiv.org/pdf/2204.03826#page=10). In particular $S\le 3d/2$, giving a lower bound of $2$ for the Lie exponent. When all three dimensions are positive,

$$
S\le \left\lfloor 3(d-1)/2\right\rfloor .
$$

If one vanishes, $S\le d$.

## Solvable examples attaining the integer bound

Use the [Cohn–Umans construction, Proposition 7.1 and Corollary 7.2](https://arxiv.org/pdf/math/0307321#page=9). On $H=\mathbb R^k\times\mathbb R^k\times\mathbb R$ put

$$
(x,y,t)(u,v,s)=(x+u,y+v,t+s+2u\cdot y).
$$

Bilinearity gives associativity. The subgroups

$$
X=\{(x,0,0)\},\qquad Y=\{(0,y,0)\},\qquad
Z=\{(z,z,\|z\|^2)\}
$$

have dimension $k$ each. Closure of $Z$ follows by expanding $\|z+w\|^2$. The set $XY$ has last coordinate zero, so $XY\cap Z=\{1\}$, and $X\cap Y=\{1\}$. This proves the TPP. The Lie algebra is two-step nilpotent, hence is itself a Cartan subalgebra, being nilpotent and self-normalizing. Thus $r=d=2k+1$. The Lie exponent here coincides with the Lie pseudo-exponent considered by Cohn and Umans. The packing inequalities give $S\le 3k$ even when one dimension vanishes, proving exactness.

Now let $G=H\rtimes\mathbb R$, with $a\in\mathbb R$ acting by

$$
(x,y,t)\longmapsto(x,e^a y,e^a t).
$$

The law shows this is an automorphism. The group is solvable. Any central element acts trivially on $H/[H,H]$, forcing its dilation coordinate to vanish. Indeed $[H,H]=Z(H)$ is the last coordinate line, as follows by comparing the two product orders. The only point of that line fixed by all dilations is the identity. This proves centerlessness.

In the Lie algebra the dilation generator $D$ acts by zero on the $x$ directions and by the identity on the $y,t$ directions. Thus the Lie algebra is nonnilpotent. The $x$ directions together with $D$ form an abelian subalgebra, and bracketing with $D$ shows its normalizer is itself. Consequently $r=k+1$ and $d=2k+2$.

Take $X\rtimes\mathbb R,Y,Z$, the latter two in $H$. In any product equal to $1$ the dilation coordinate must vanish, leaving exactly the Heisenberg TPP. The dimension sum $3k+1$ is optimal by packing, and substitution gives $6(k+1)/(3k-1)$.

## A single constraint on triangular matrices

For a square matrix $B$ of size $N$, let $\Delta_j(B)$ be its leading principal minor of order $j$ and set

$$
\chi(B)=\prod_{j=1}^{N-1}\Delta_j(B).
$$

This is a positive multiplicative character on lower triangular matrices with positive diagonal, since $\Delta_j(B)=\prod_{i\le j}B_{ii}$ there.

**Matrix observation.** Suppose $M$ is orthogonal, $U$ is upper unitriangular, and $B$ is lower triangular with positive diagonal and $\chi(B)=1$. If $MU=B$, all three matrices are the identity.

Indeed $\Delta_j(B)=\Delta_j(M)$ by upper unitriangularity. The first $j$ columns of $M$ are orthonormal. Projecting them onto the first $j$ coordinate directions gives vectors of norm at most one, so Hadamard's inequality gives $|\Delta_j(M)|\le 1$. Positivity and the product constraint force every proper leading minor to be one. Equality forces every projected column in each such block to retain its full norm. Thus $M$ preserves the entire coordinate flag and is diagonal by orthogonality. Its diagonal agrees with the positive diagonal of $B$, hence $M=I$, and then $U=B=I$.

For $G=\mathrm{SL}(n,\mathbb R)$ take $\mathrm{SO}(n)$, the upper unitriangular group, and the lower triangular group with positive diagonal, determinant one and $\chi=1$. The observation gives the TPP by taking $B$ to be the inverse of the third factor. Put $p=n(n-1)/2$. The dimensions are $p,p,p+n-2$. Indeed in logarithmic diagonal coordinates the two linear constraints have coefficient vectors $(1,\ldots,1)$ and $(n-1,n-2,\ldots,0)$, independent for $n\ge 2$. Thus $S=3p+n-2$ whereas $(d-r)/2=p$ and $r=n-1$.

The use of one weighted product is a modification of the triangular construction for direct powers in [Blasiak et al., Theorem 4.9](https://arxiv.org/pdf/2204.03826#page=12). For the role of leading minors as unitriangular invariants see also [their later Lemma 2.13](https://arxiv.org/pdf/2410.14905#page=23).

## Extension to split semisimple groups

Suppose the real Lie algebra $\mathfrak g$ of $G$ is split semisimple of positive rank $r$. We use the standard split root decomposition and Cartan involution (see [Etingof, Classification of Real Forms of Semisimple Lie Algebras](https://live.ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/mit18_755_s24_lec15.pdf)). In detail, take a split Cartan subalgebra $\mathfrak a$ and a Cartan involution $\theta$ acting as $-1$ on $\mathfrak a$. Write $K$ for the Killing form. The inner product is $-K(u,\theta v)$. The root spaces are real lines, exchanged in opposite pairs by $\theta$. Choose $H_0\in\mathfrak a$ on no root hyperplane and call a root positive if $\alpha(H_0)>0$. Let $\mathfrak n_\pm$ be the sums of the positive and negative root spaces, and $\mathfrak k$ the fixed space of $\theta$. If $p$ is the number of positive roots, then

$$
\dim\mathfrak k=\dim\mathfrak n_+=\dim\mathfrak n_-=p,\qquad d=2p+r.
$$

Indeed each opposite pair contributes one fixed direction, and $\mathfrak a$ contributes none.

By invariance of the Killing form the adjoint of $\operatorname{ad}(u)$ for this inner product is $-\operatorname{ad}(\theta u)$. Thus $\operatorname{ad}(\mathfrak k)$ consists of skew operators and the commuting operators $\operatorname{ad}(\mathfrak a)$ are self-adjoint. Order an orthonormal common eigenbasis by decreasing $\operatorname{ad}(H_0)$ eigenvalue. Bracketing with a positive root vector raises that eigenvalue wherever the bracket is nonzero. Hence $\operatorname{ad}(\mathfrak n_+)$ is strictly upper triangular and $\operatorname{ad}(\mathfrak n_-)$ strictly lower triangular.

Use small exponential patches at zero in $\mathfrak k$, $\mathfrak n_+$ and the following hyperplane in $\mathfrak a\oplus\mathfrak n_-$, respectively.

$$
\left\{u : \sum_{j=1}^{d-1}\sum_{i=1}^j
          \operatorname{ad}(u)_{ii}=0\right\}.
$$

The functional is nonzero at $H_0$. Its eigenvalue list is decreasing, nonconstant and of total sum zero by opposite pairing, so each proper prefix sum is positive. For the third patch the displayed functional equals $\log\chi(\operatorname{Ad}(\exp u))$, by exponentiating triangular matrices. The three patches therefore have adjoint images inside the three matrix subgroups of the observation, which also contain their respective quotients. The matrix observation makes every adjoint quotient in a TPP equation trivial. Since $\operatorname{ad}$ is injective by semisimplicity, $\operatorname{Ad}$ is injective on a sufficiently small identity neighborhood, and the original quotients are trivial as well.

This gives $S=3p+r-1$, hence the claimed upper bound $3r/(r-1)$ for $r\ge 2$. In rank one, packing gives $S\le 3p$, since $d=2p+1\le 3p$, and the denominator cannot be positive. In rank two, packing gives $S\le 3p+1$ since $d=2p+2\le 3p+1$. This proves exactness in both ranks.

## Excluding equality in rank three

The following differential argument concerns arbitrary smooth TPP submanifolds.

**Lemma.** Suppose $\dim G=2m+1$ with $m>1$. If a TPP triple has dimensions $m,m,m$, some nonzero covector $\lambda\in\mathfrak g^*$ has the property that

$$
B_\lambda(u,v)=\lambda([u,v])
$$

is nondegenerate on $\ker\lambda$.

**Proof.** Denote the tangent spaces of $X,Y,Z$ translated to the identity by right multiplication by $U_x,V_y,W_z$. On a product of nonempty open patches we may assume the three spaces are pairwise disjoint apart from zero at every triple. To see this, the injective pair map $(x,y)\mapsto x^{-1}y$ is immersive on an open dense set. Otherwise some open patch would have maximal differential rank below the dimension of its domain, and the constant rank theorem near a point attaining that maximum would contradict injectivity. Differentiation identifies the kernel with $U_x\cap V_y$ by simultaneous left multiplication of $x,y$ at first order. Intersect the three open dense conditions in the product and take smaller product neighborhoods.

For any base triple $(x,y,z)$ in these patches consider

$$
(x',y',z')\longmapsto x'x^{-1}y'y^{-1}z'z^{-1}.
$$

Its identity fiber is a singleton by the TPP. Its differential at the base triple has image $U_x+V_y+W_z$. This is proper because a submersion there would have a positive-dimensional identity fiber, as $3m>2m+1$. Every pair already spans a space of dimension $2m$. Consequently all three pair sums coincide in one hyperplane $L$. This hyperplane is constant across the patches, since changing any one base point leaves the other pair fixed.

Choose a nonzero covector $\lambda$ with kernel $L$. Its right-invariant one-form vanishes on each patch under pullback, hence so does its exterior derivative. On right-invariant vector fields that derivative at the identity is $\lambda([u,v])$. Thus all three translated tangent planes are isotropic for $B_\lambda|_L$.

Let $R$ be the radical of this restricted form, of even dimension $2a$. Each tangent plane intersects $R$ in dimension at least $a$, since its image in the symplectic quotient $L/R$ has dimension at most $m-a$. Pairwise disjointness forces every such intersection to have dimension exactly $a$.

Suppose $a>0$. The space $R$ is a Lie subalgebra. Indeed it consists of $u\in L$ with $[u,L]\subseteq L$, and closure follows from Jacobi. The distribution obtained by right translating $R$ has local leaves given by right cosets of the connected immersed subgroup with Lie algebra $R$. In a Frobenius chart the projection onto transverse coordinates restricts to each patch with constant rank $m-a$, by the intersection calculation. Its level sets inside that patch are therefore smooth slices of dimension $a$.

Take one slice through each base point and right translate by the inverse base point. These translations preserve the quotient sets of the slices. After shrinking, each translated slice lies in a local embedded chart of the immersed subgroup and the three form a TPP triple there. This uses only the local leaf through each point, so closedness of the subgroup is unnecessary. In the subgroup of dimension $2a$ two dimensions now sum to $2a$ while the third is positive, contradicting strict packing. Thus $a=0$, proving the lemma.

**Application.** In the split semisimple setting, every $B_\lambda$ has rank at most $d-r$. Indeed write $\lambda=K(h,-)$ using the nondegenerate Killing form. Invariance identifies the radical on $\mathfrak g$ with the centralizer of $h$. To see the rank bound everywhere, consider

$$
(g,H)\longmapsto\operatorname{Ad}(g)H
\quad\text{on }G\times\mathfrak a .
$$

At $(1,H_0)$ its differential has image $[\mathfrak g,H_0]+\mathfrak a=\mathfrak g$ by the root decomposition. Its image therefore contains a nonempty open set. Every point of this image centralizes a conjugate of $\mathfrak a$. The minors of size $d-r+1$ of $\operatorname{ad}(h)$ are polynomial in $h$ and vanish on that open set, so they vanish identically.

For $r=3$ we have $d=2p+3$. Packing gives $S\le 3p+3$, and equality would require three dimensions $m=p+1$, because then each pair sum must be $2p+2$. A vanishing dimension cannot give equality since $d<3p+3$. The lemma would give a form of rank at least $2p+2$, exceeding the bound $d-r=2p$. Thus $S\le 3p+2$, attained by the triangular construction. The Lie exponent is exactly $9/2$.

## Two extensions

**An abelian centralizer.** The same bounds and exact values through rank three hold for a nonzero real semisimple Lie algebra with a Cartan involution $\theta$ and a nonzero maximal abelian subspace $\mathfrak a$ of its negative eigenspace such that the centralizer $\mathfrak z$ of $\mathfrak a$ is abelian. For example, in $\mathfrak{sl}_n(\mathbb C)$ viewed over $\mathbb R$, take $\theta(u)=-u^\ast$ and real traceless diagonal $\mathfrak a$. Then $\mathfrak z$ consists of all traceless complex diagonal matrices, so $r=2(n-1)$.

Here are the changes to the proof. Use the commuting self-adjoint operators $\operatorname{ad}(\mathfrak a)$ as above, choosing $H_0$ off the finitely many nonzero weight hyperplanes. The zero eigenspace of $\operatorname{ad}(H_0)$ is exactly $\mathfrak z$. This abelian algebra is self-normalizing, since $[u,H_0]\in\mathfrak z$ implies $[u,H_0]=0$ by the eigenspace decomposition. Thus it is a Cartan subalgebra. It splits into $\mathfrak a$ and $\mathfrak z\cap\mathfrak k$ by maximality of $\mathfrak a$ and stability under $\theta$. Write $s=\dim\mathfrak a$. Opposite nonzero eigenspaces are exchanged by $\theta$, so their positive and negative sums each have dimension $p=(d-r)/2$. Now $\dim\mathfrak k=p+r-s$. The three patches have dimensions $p+r-s,p,p+s-1$, giving the same sum. The upper triangular and lower triangular inclusions use only the sign of the eigenvalue shift. In the centralizer dimension argument replace the domain $G\times\mathfrak a$ by $G\times\mathfrak z$ and use $[\mathfrak g,H_0]+\mathfrak z=\mathfrak g$. The packing and rank-three arguments apply unchanged.

**Rank four for Lie subgroups.** For split real semisimple $G$ of rank four, restricting the infimum to triples of open pieces of right cosets of Lie subgroups gives exactly $4$. This also holds for triples of whole connected Lie subgroups. The upper bound uses the construction above. Its three linear spaces are Lie subalgebras, since in the third case the constraint vanishes on all commutators of lower triangular matrices.

To justify the global version, take their connected analytic subgroups. Their adjoint images are generated by exponentials and lie inside the respective matrix subgroups of the observation. In the last two cases the adjoint map on the analytic subgroup has trivial kernel. Indeed the ambient group of lower triangular matrices with positive diagonal has exponential a diffeomorphism from lower triangular matrices. Given the target, take logarithms on the diagonal and solve for successively deeper subdiagonals. In the $(i,j)$ entry the new unknown has coefficient $\int_0^1 e^{(1-t)u_{ii}+tu_{jj}}\,dt>0$ by the exponential series, with other terms involving only earlier entries. The same applies to the upper triangular group. For either triangular Lie subalgebra its exponential image in matrices is a subgroup. In fact $\log(\exp u\exp v)$ belongs to that subalgebra near zero by the Baker–Campbell–Hausdorff formula, hence everywhere on the subalgebra squared by real analyticity and connectedness. The image is closed in the triangular group and simply connected by the diffeomorphism. The adjoint map onto it is a surjective local diffeomorphism of connected Lie groups, hence a covering and therefore injective. The first subgroup is the identity component of the inverse image of the orthogonal group, by its Lie algebra. Thus all three can be taken embedded, since the triangular images are closed in the general linear group and the corresponding analytic subgroups are identity components of their inverse images. In a product equal to the identity the matrix observation now forces the second and third elements to be trivial, and hence also the first.

Indeed $d=2p+4$. To exceed the constructed sum $3p+3$, the pair inequalities force dimensions $p+2,p+1,p+1$ in some order. The translated tangent spaces are constant. By injectivity of the pair maps and the constant rank argument in the lemma they are pairwise disjoint away from zero. They span a hyperplane $L$, since the largest pair spans dimension $d-1$ and a submersion would contradict the TPP. As above, the three spaces are isotropic for $B_\lambda|_L$ with $L=\ker\lambda$. Its radical has dimension $2a+1\ge3$ by the rank bound $d-4$. The symplectic quotient has dimension $2(p+1-a)$, forcing intersections with the radical of dimensions at least $a+1,a,a$. Disjointness forces equality. As in the lemma, slices in the radical subgroup would now give a TPP triple there with two dimensions adding to $2a+1$ and the third positive. This contradicts strict packing. The conclusion for general smooth submanifolds in rank four is left open.
