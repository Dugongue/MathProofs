# A kernel covering theorem for affine rank loci

Let $\mathcal A=A+E$ be a real affine space of symmetric forms on a finite-dimensional vector space $V$, with $\dim E=t$. Set
$$
 K_*=\bigcap_{M\in\mathcal A}\ker M,\qquad n_*=\dim V-\dim K_*.
$$
Thus $n_*$ is the dimension of the sum of all image spaces, which can exceed the maximum rank in the pencil. A change of coordinates acts by congruence.

**Kernel covering theorem.** Let $L$ lie on an $f$-dimensional twice continuously differentiable submanifold of $\mathcal A$ of positive semidefinite forms of constant rank $l$. Write $T\subset E$ for its tangent space at $L$. For **every** list $D_1,\ldots,D_c$ spanning $E$ modulo $T$,
$$
 \ker L\ \cap\bigcap_{j=1}^c\ker D_j=K_*.
$$
Equivalently, the image of $L$ together with the images of any such list spans the image space of the whole pencil.

Two consequences are a sharp dimension bound and rigidity of the families attaining it. The theorem generalizes [rank drop versus Gram correction dimension](../GramDimensionRigidity/README.md). It does not require the parameters to change individual entries, or even the directions to have low rank. The proof uses only second-order variation. A signed version below controls ranks in the presence of negative directions.

## 1. Proof

Split off $K=\ker L$ and choose any complement on which the matrix of $L$ is $H>0$. For $B\in T$ take a curve through $L$ with first derivative $B$ and second derivative $C\in E$. The Schur complement on $K$ vanishes identically near the initial point since the rank is constant. Thus in complement and kernel coordinates
$$
 B_{22}=0,\qquad C_{22}=2 B_{12}^{\mathsf T} H^{-1}B_{12}.
$$
In particular every tangent form restricts to zero on $K\times K$.

Let $x\in K$ be killed by all $D_j$. The form $C$ is a tangent form plus a linear combination of the $D_j$, so $C(x,x)=0$. The second identity forces $B_{12}x=0$. Together with $B_{22}=0$ this gives $Bx=0$. As $B$ was arbitrary in $T$, every element of $E$ kills $x$. Since $L$ also does, $x\in K_*$. The reverse inclusion follows by taking differences in the pencil. $\square$

## 2. Dimension from the supports of directions

Take any finite generating list $\mathcal D$ of directions for $E$ and let
$$
 h(j)=\max_{S\subseteq\mathcal D,\ |S|\le j}
       \dim\sum_{D\in S}\operatorname{im}D .
$$
For any nonempty positive semidefinite locus of rank at most $r$ and dimension $f$,
$$
 h(t-f)\ge n_*-r .
$$
Indeed take a smooth stratum of dimension $f$ with constant rank $l\le r$, using real semialgebraic stratification. Choose from the list a basis of $E/T$ and apply the theorem. More precisely, at every such point the images of any chosen quotient basis still span dimension $n_*-l$ **modulo** the image of $L$.

Examples and consequences follow.

- For directions of rank at most $b>0$, $f\le t-\lceil(n_*-r)/b\rceil$. For unequal bounds, the sum of the $t-f$ largest ranks must reach $n_*-r$.
- For a partial symmetric matrix, let the allowed edits be edges and loops of a graph. The codimension inside the parameter space is at least the fewest edges and loops needed to meet $n_*-r$ vertices, when this difference is positive. Here $n_*$ is the number of incident vertices plus the rank of the projection of $\operatorname{im}A$ on the other coordinates. For bipartite support with matching number $a$ on the editable pairs, $h(j)\le j+a$ because $j$ edges covering $u$ vertices contain a matching of size at least $u-j$. One can see this by taking one edge per nontrivial connected component of the selected graph. The same bound holds for general loopless graphs.
- The rank bound is attained for all $b\ge1$ and every required effective deficit $q$ between zero and $bt$. On separate $b$-dimensional blocks take independent multiples of the identity, allowing one direction per block. Setting $\lceil q/b\rceil$ blocks to zero and the others positive gives the claimed dimension at rank cap $bt-q$.
- The effective dimension matters even for a pencil with no high-rank member. For the span of off-diagonal star edges on $n\ge3$ vertices every matrix has rank at most two, whereas $n_*=n$. The covering bound for rank zero requires all $n-1$ directions.

## 3. Rigidity for indefinite directions

Suppose $E$ has a basis of rank-at-most-$b$ directions, each direction of rank exactly $b$ in this basis being indefinite. Suppose a smooth connected constant-rank piece attains
$$ n_*-l=b(t-f). $$
Then the piece is relatively open in a translate of a coordinate subspace in this basis. Its image space is constant. The $t-f$ frozen directions have rank $b$ and their images are independent modulo that common image space. Every other direction has its image inside the common space.

To prove this, set $c=t-f$ and choose a quotient basis $D_1,\ldots,D_c$ from the specified basis. The covering identity and equality force each to contribute its full $b$ dimensions modulo $\operatorname{im}L$, in direct sum. Restriction of their image covectors to $K$ is therefore jointly injective on their sum. Writing each $D_i$ as $U_i J_i U_i^{\mathsf T}$ with $U_i$ a basis of its image and $J_i$ invertible, we see that the restrictions of the $D_i$ to $K$ are independent indefinite forms carried by disjoint coordinate groups in suitable coordinates. In particular their span contains no nonzero positive semidefinite form, and a combination with $j$ nonzero coefficients has rank $bj$ on $K$.

Section 1 now forces $C_{22}=0$ along every curve, since it is positive semidefinite and in that span. Hence every tangent direction kills $K$. Any original basis direction $D$ is tangent plus a combination of the $D_i$. Its rank bound allows at most one nonzero coefficient by restriction. If such a coefficient occurs, $D$ and a nonzero multiple of $D_i$ have identical columns on $K$, with a common restriction of rank $b$ there. These data determine the entire rank-$b$ form: take a nonsingular principal $b$-minor in kernel coordinates and use the vanishing Schur complement. Thus $D$ is that multiple, possible only for the selected basis element itself.

All other basis elements are tangent, so the tangent space takes only finitely many coordinate values. Continuity and connectedness make it constant. Local openness follows by the inverse function theorem. Differences along the piece belong to the common tangent space and kill the kernel at every point, proving constant kernel and image. This includes the off-diagonal equality theorem with $b=2$.

## 4. Signed extension

Allow the constant-rank piece to have inertia $(p,q)$, and put $w=\min(p,q)$. Given any spanning list modulo the tangent space as in Section 1, let
$$
 K_0=K\cap\bigcap_j\ker D_j,\qquad e=\dim K-\dim K_0.
$$
Then **every** $M\in\mathcal A$ satisfies
$$ \operatorname{rank} M\le l+e+w. $$
The integer $e$ measures the dimension of the supplemental images modulo $\operatorname{im}L$.

Indeed now $H$ is only assumed invertible. For a tangent $B$, the image $B_{12}K_0$ is totally isotropic for $H^{-1}$ by the same second derivative identity, including mixed values on $K_0$. Its dimension is at most $w$. On $K_0$ the map $M$ agrees with some tangent $B$, by writing $M-L$ modulo the supplemental directions. Thus $M$ has rank at most $w$ there. The complementary input dimension is $l+e$, proving the assertion.

The additive term cannot be omitted. In blocks of size $w$ consider
$$
 M(x,y)=\begin{pmatrix}
 0&I&xI\\
 I&yI&0\\
 xI&0&0
 \end{pmatrix}.
$$
The line $y=0$ has constant inertia $(w,w)$ with nullity $w$. At the origin choose the $y$ direction as supplement, so $e=0$. For $xy\ne0$ the full rank is $3w$, attaining the estimate. $\square$
