# Contact geometry and the triple product property

[Cohn and Umans, §8.1](https://arxiv.org/pdf/math/0307321#page=11) suggested studying compact Lie groups in the search for triple product sets. The construction here works locally in every Lie group. In particular it gives compact families with Lie pseudo-exponent tending to $2$. It also gives a finiteness criterion for the distinct Lie exponent of [Blasiak, Cohn, Grochow, Pratt and Umans, Definition 4.1 and §5](https://arxiv.org/pdf/2204.03826#page=9) throughout the real reductive case.

All dimensions are real. Let $G$ have positive dimension $d$ and Lie algebra $\mathfrak g$. A triple of nonempty smooth submanifolds $M_1,M_2,M_3$ has the triple product property (TPP) if

$$
x_1y_1^{-1}x_2y_2^{-1}x_3y_3^{-1}=1,\qquad x_i,y_i\in M_i
\quad\Longrightarrow\quad x_i=y_i\ \text{for every }i.
$$

Write $S=\sum_i\dim M_i$. Let $r$ denote the real dimension of a Cartan subalgebra. The Lie pseudo-exponent is the infimum of $3d/S$ for positive $S$ over such triples. The Lie exponent $\omega_L(G)$ is the infimum of

$$
\frac{r}{S/3-(d-r)/2}
$$

over triples with positive denominator, with value $+\infty$ if none exist.

**Reductive case.** Suppose $\mathfrak g$ is real reductive and nonabelian. Put $p=(d-r)/2$. For every partition $a_1+a_2+a_3=r-1$ into nonnegative integers there are TPP patches of dimensions

$$
p+a_1,\quad p+a_2,\quad p+a_3.
$$

The Lie exponent is infinite in rank one, equals $6$ in rank two and $9/2$ in rank three, and is at most $3r/(r-1)$ in larger ranks. No split or noncompact hypothesis is needed. Moreover $3p+r-1$ is an upper bound on $S$ for triples of Lie subgroups in every rank. The general construction uses submanifolds.

For instance $\mathrm{SU}(n)$ has $d=n^2-1$ and $r=n-1$. It admits triples with $S=3n(n-1)/2+n-2$, and one may take their dimensions within one of each other. Pairwise packing gives $S\le 3d/2$, so the Lie pseudo-exponent of this compact family tends to $2$. More generally this limit holds for nonabelian reductive Lie algebras with $d\to\infty$ and $r=o(d)$. For the Lie exponent the displayed construction gives an upper bound tending to $3$ as $r\to\infty$.

These statements concern dimension invariants. They supply no separating polynomials or bounds on the ordinary matrix multiplication exponent. For the additional separation requirements see [Blasiak et al., *Finite matrix multiplication algorithms from infinite groups*, Theorem A and §1.2](https://arxiv.org/pdf/2410.14905#page=4).

## Local construction

For $\lambda\in\mathfrak g^*$ define $B_\lambda(u,v)=\lambda([u,v])$. Let $\beta$ be the right-invariant form with value $\lambda$ at the identity. In right translation coordinates $d\beta$ equals $B_\lambda$, since right-invariant vector fields have bracket opposite to the Lie algebra bracket.

**Theorem.** Fix a nonzero $\lambda$ with $\operatorname{rank}(B_\lambda|_{\ker\lambda})=2k$. Let $b=d-1-2k$. For any nonnegative $a_i$ summing to $b$, every identity neighborhood contains TPP submanifolds of dimensions $k+a_i$ on which $\beta$ pulls back to zero. In particular $S=d+k-1$.

**Proof.** Right invariance makes the restricted rank constant. By the [Pfaff–Darboux theorem, as stated by Cavalcanti and Mărcuț, Theorem 5.3](https://research-portal.uu.nl/ws/portalfiles/portal/227766188/rnad280.pdf#page=7), take centered local coordinates $(x,y,z,w)$, with $x,y\in\mathbb R^k$, $z\in\mathbb R$, $w\in\mathbb R^b$, such that

$$
\beta=f\left(dz+\sum_{j=1}^k x_j\,dy_j\right)
$$

for a nowhere zero function $f$. One can center the chart by translating $x,y,w$ and adding a linear function of $y$ and a constant to $z$. Split the $w$ coordinates as a direct sum $W_1\oplus W_2\oplus W_3$ of dimensions $a_i$. Use the three local parametrizations

$$
\begin{aligned}
F_1(t,w)&=(t,0,0,w),& w&\in W_1,\\
F_2(t,w)&=(0,t,0,w),& w&\in W_2,\\
F_3(t,w)&=(t,t,-\|t\|^2/2,w),& w&\in W_3 .
\end{aligned}
$$

Each pulls $\beta$ back to zero. Here and below these coordinate tuples denote points of $G$.

We first control logarithms of right quotients **uniformly in both endpoints**. For any of the parametrizations $F$, put

$$
A(u,h)=\log(F(u+h)F(u)^{-1})
$$

in a fixed identity chart for the Lie group logarithm. As $u,h$ tend to zero,

$$
A(u,h)=D_h A(u,0)h+O(\|h\|^2),\qquad
\lambda(A(u,h))=O(\|h\|^3).
$$

Indeed $g(s)=F(u+sh)F(u)^{-1}$ is horizontal for $\beta$ by right invariance. Write $g(s)=\exp C(s)$, with $C(0)=0$. Its right logarithmic velocity is

$$
g'(s)g(s)^{-1}
=C'(s)+\tfrac12[C(s),C'(s)]+O(\|C(s)\|^2\|C'(s)\|).
$$

This notation denotes right translation of velocity to the identity in an arbitrary Lie group. The expression follows by differentiating the exponential, or the Baker–Campbell–Hausdorff formula for $g(s+\eta)g(s)^{-1}$ at $\eta=0$. At zero the velocity is $C'(0)$ and its derivative is $C''(0)$ because $[C'(0),C'(0)]=0$. Both are killed by $\lambda$. Thus the linear and quadratic terms of $\lambda(A(u,h))$ in $h$ vanish for every base point $u$. Smoothness on smaller relatively compact charts gives uniform Taylor bounds.

If no shrinking to the identity gave the TPP, there would be a sequence of nontrivial collisions with all six parameter points tending to zero. For each collision write the parameter pairs as $(u_i+h_i,u_i)$, denote the corresponding quotient logarithms by $A_i$, and let $\rho^2=\sum_i\|h_i\|^2>0$. Pass to a subsequence on which the tuple $(h_i/\rho)_i$ converges to a unit vector. Then $A_i/\rho\to v_i$, the images of the three limiting components under $DF_i(0)$ in $T_1G=\mathfrak g$. In particular they are not all zero.

The logarithm of the product is

$$
0=\sum_i A_i+\tfrac12\sum_{i<j}[A_i,A_j]+O(\rho^3).
$$

Division by $\rho$ gives $\sum_i v_i=0$. Since the three $W_i$ are independent, all limiting $w$ components vanish. In the coordinates at the identity we obtain

$$
v_1=(-t,0,0,0),\quad v_2=(0,-t,0,0),\quad v_3=(t,t,0,0)
$$

for some $t\ne 0$. If $k=0$ this is already impossible. Otherwise apply $\lambda$ to the logarithm and divide by $\rho^2$. The individual logarithms contribute zero in the limit by the uniform cubic bound. Using $v_3=-v_1-v_2$ leaves

$$
0=\tfrac12 B_\lambda(v_1,v_2)
=\tfrac12 f(0)\|t\|^2,
$$

where the last equality uses $d\beta$ on $\ker\beta$ at the origin. This contradiction proves the theorem.

## Two upper bounds

Write $2P=\max_{\mu\in\mathfrak g^*}\operatorname{rank} B_\mu$ on the full Lie algebra. For a nonzero $\lambda$ put $L=\ker\lambda$, $2k=\operatorname{rank}(B_\lambda|_L)$ and

$$
R=\{u\in L:[u,L]\subseteq L\}.
$$

This is the radical of the restricted form. It is a Lie subalgebra by Jacobi and has dimension $b=d-1-2k$. If $2P_R$ denotes the maximum full bracket-form rank on $R$, then

$$
k+P_R\le P.
$$

To see this, extend a covector realizing $2P_R$ to $\mu\in\mathfrak g^*$. In $L$ take a complement of $R$ and inside $R$ take a $2P_R$-dimensional subspace on which $B_\mu$ is nondegenerate. On their direct sum the determinant of $B_{\lambda+t\mu}$ has nonzero coefficient of $t^{2P_R}$, with all lower coefficients zero. Indeed one can factor $t$ from each row belonging to the second summand, leaving a block triangular matrix at zero with nondegenerate diagonal blocks. This proves the inequality.

**Sharpness for one fixed form.** Suppose $k=P$ and all three patches are horizontal for this same right-invariant $\beta$. Then $S\le d+P-1$, so the construction is sharp under this condition.

In fact $P_R=0$, so $R$ is abelian. For each tangent space translated to the identity on the right, its image in $L/R$ is isotropic because both $\beta$ and $d\beta$ pull back to zero. That image has dimension at most $k$. Therefore at least $\dim M_i-k$ tangent directions lie in the right translates of $R$. Slice each patch by a leaf of this distribution. More explicitly, the leaves are locally the right cosets of the connected immersed subgroup with Lie algebra $R$. In a Frobenius chart, project onto the transverse coordinates and choose an open patch of maximal differential rank for that restriction. The constant rank theorem gives a slice of dimension at least $\dim M_i-k$. Right translation by the inverse of a base point puts the slice in an identity chart of the subgroup, preserving its right quotient set. Shrinking handles immersed subgroups without any closedness assumption.

The resulting slices form a TPP triple in the abelian subgroup. Their three-factor product map is injective by commutativity and the TPP, so their dimension sum is at most $b$ by invariance of dimension. Thus $S\le 3k+b=d+k-1$.

**Lie subgroup bound.** For any triple of sufficiently small identity patches in Lie subgroups having the TPP, one has

$$
S\le d+\max(0,P-1).
$$

Here the assertion applies whenever the patches are relatively open neighborhoods in their respective subgroups. In particular it applies to triples of whole Lie subgroups.

We induct on $d$, starting with the trivial dimension. Suppose $S>d$. If the three Lie algebras spanned $\mathfrak g$, multiplication of their patches would be a submersion at the identity triple and its identity fiber would have positive dimension, contradicting the TPP. Choose a nonzero $\lambda$ annihilating their sum. The three subalgebras are isotropic in $L$ for $B_\lambda$, since each is closed under brackets. Their intersections with $R$ have dimensions at least $\dim M_i-k$. Small exponential neighborhoods in these intersections form a TPP triple inside the subgroup with Lie algebra $R$. Induction gives

$$
S\le 3k+b+\max(0,P_R-1)
\le d+k-1+P_R\le d+P-1.
$$

This proves the bound. It concerns subgroups even when no regular covector annihilates all three of their Lie algebras.

## Exact packing in odd dimension

For any TPP triple, $(x,y)\mapsto x^{-1}y$ on two factors is injective, so their dimensions sum to at most $d$. If the third dimension is positive, the inequality is strict. Indeed, at equality $(x,y)\mapsto x_0x^{-1}yy_0^{-1}$ is open by invariance of domain. Its image contains the identity and must then contain nontrivial inverses of right quotients from the third patch, a contradiction. Cyclic permutation allows each pair. This is the packing argument in [Blasiak et al., Proposition 4.3](https://arxiv.org/pdf/2204.03826#page=10).

**Criterion.** In dimension $d=2m+1$ with $m>1$, TPP patches of dimensions $m,m,m$ exist exactly when some right-invariant one-form is contact, meaning that $B_\lambda$ is nondegenerate on $\ker\lambda$ for some nonzero $\lambda$.

Sufficiency follows from the construction with $b=0$. For necessity translate tangents of the three patches to the identity on the right, denoting the resulting planes by $U_x,V_y,W_z$. We may shrink about suitable points to make all three pairwise intersections zero throughout the product of the smaller patches. Indeed each injective pair map $x^{-1}y$ is immersive on an open dense set. Otherwise on some open set a point of maximal rank would have a neighborhood of constant deficient rank, contradicting injectivity by the constant rank theorem. Its differential has kernel given by equality of the two right-translated velocities. Intersect the three open dense conditions in the full product and take product neighborhoods.

At each $(x,y,z)$ the map

$$
(x',y',z')\longmapsto x'x^{-1}y'y^{-1}z'z^{-1}
$$

has a singleton identity fiber. Its derivative there has image $U_x+V_y+W_z$, which must be proper since $3m>2m+1$. Each pair spans a hyperplane, so all three pair sums coincide. This hyperplane is constant because changing one point leaves the other pair fixed. Write it as $L=\ker\lambda$.

The three patches are horizontal for $\beta$ and the three planes are isotropic in $L$. If $\dim R=2a$, each plane meets $R$ in dimension at least $a$ by projecting to $L/R$. Pairwise disjointness makes each intersection exactly $a$. If $a>0$, the same Frobenius slicing argument as above gives TPP submanifolds of dimensions $a,a,a$ inside the immersed subgroup of dimension $2a$. Strict pairwise packing rules this out. Thus $R=0$, proving necessity.

## Application to all real reductive Lie algebras

Let $\mathfrak g$ be real reductive and nonabelian. Take a nondegenerate invariant symmetric bilinear form $K$ given by the Killing form on the semisimple summand and a positive definite form on the center, with the two summands orthogonal. We use the standard [Cartan and root decompositions for real semisimple Lie algebras](https://math.stonybrook.edu/~aknapp/pdf-files/1-27.pdf). For a real Cartan subalgebra $\mathfrak h$ of dimension $r$, its complexification is a Cartan subalgebra of the complexification. The root decomposition there has zero space $\mathfrak h_{\mathbb C}$ and the nonzero roots occur in opposite pairs. The form $K$ is nondegenerate on $\mathfrak h$ because its complexification pairs the Cartan subalgebra orthogonally to every nonzero root space.

Choose $H\in\mathfrak h$ avoiding the finitely many root kernels and the zero set of $K(H,H)$. The root decomposition gives $\ker\operatorname{ad} H=\mathfrak h$ and $[\mathfrak g,H]+\mathfrak h=\mathfrak g$. For $\lambda=K(H,-)$ the radical of $B_\lambda$ is exactly $\mathfrak h$ by invariance. Since $\lambda(H)\ne0$, the hyperplane $\ker\lambda$ maps onto $\mathfrak g/\mathfrak h$. The restriction thus still has rank $d-r=2p$.

This is the largest possible full rank. Indeed the map $(g,h)\mapsto\operatorname{Ad}(g)h$ from $G\times\mathfrak h$ to $\mathfrak g$ is submersive at $(1,H)$ by the displayed span. Every point in its image centralizes a conjugate of $\mathfrak h$. Thus the minors of size $d-r+1$ of $\operatorname{ad}(u)$ vanish on a nonempty open set of $u$ and hence identically, being polynomials. Using $K$ to identify all covectors with elements of $\mathfrak g$ gives $P=p$.

The construction now gives $S=3p+r-1$. The two upper bounds apply respectively to patches horizontal for the chosen form and to arbitrary Lie subgroup triples, giving the same bound on their sums. For $r\ge2$ the constructed denominator is $(r-1)/3$.

Finally, consider unrestricted smooth triples. If one dimension vanishes, $S\le d$. Otherwise strict pairwise packing gives $S\le\lfloor 3(d-1)/2\rfloor$. Since $p\ge1$, these inequalities give $S\le3p$ in rank one and $S\le3p+1$ in rank two. In rank three, $S\le3p+3$ and equality requires all three dimensions to equal $p+1$. The odd-dimensional criterion would then require a bracket form of rank at least $2p+2$, contradicting $P=p$. Hence $S\le3p+2$. Substitution yields the three exact values stated at the start.
