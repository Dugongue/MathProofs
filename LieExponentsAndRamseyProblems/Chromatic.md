# A chromatic polynomial for isotropic direct sums

[Youming Qiao, §1.4.2](https://arxiv.org/pdf/2408.09963#page=6) asks for a linear-algebraic analogue of the chromatic polynomial based on decompositions into totally isotropic spaces. We give one for each fixed alternating matrix space. For a graphical space it specializes to the ordinary chromatic polynomial, with an explicit first correction determined by graphs on the same vertex set.

The correspondence between colorings and isotropic decompositions is due to Bei, Chen, Guan, Qiao and Sun, as discussed in [Qiao, §1.4.2](https://arxiv.org/pdf/2408.09963#page=6). See also [Qiao, §3](https://arxiv.org/pdf/2007.05108#page=5) for enumeration over all alternating matrix spaces with prescribed decomposition data.

## Ordered decompositions

Let $B$ be a space of alternating bilinear forms on $F^n$ over a field $F$, represented by matrices. A subspace is totally isotropic if every form in $B$ vanishes on all pairs of its vectors. For $0\le k\le n$, let $D_k(B)$ be the variety of ordered tuples of nonzero endomorphisms $P_1,\ldots,P_k$ satisfying

$$
P_i^2=P_i,\qquad P_iP_j=0\quad(i\ne j),\qquad
\sum_i P_i=I,\qquad P_i^{\mathsf T} A P_i=0\quad(A\in B).
$$

The final equations need only be imposed for a basis of $B$. The empty tuple is allowed exactly when $n=0$. The images give a direct sum decomposition into nonzero totally isotropic spaces, and conversely its projections are uniquely specified by an ordered decomposition. Changing basis conjugates the projections, so the construction is intrinsic.

Use the Grothendieck ring of varieties over $F$, with classes $[Y]$, the relation $[Y]=[Z]+[Y\setminus Z]$ for closed $Z\subseteq Y$, and multiplication by Cartesian product. Write $\mathbb L=[\mathbb A^1]$, so $[\mathbb G_m]=\mathbb L-1$. Define the formal binomial expansion

$$
C_B(X)=\sum_{k=0}^n [D_k(B)]\binom Xk .
$$

This means an element of the free module on the indicated binomial symbols, evaluated at nonnegative integers by the usual integer binomial coefficients. It requires no division in the coefficient ring. For $m\ge0$, $C_B(m)$ is the class of decompositions with $m$ labeled colors allowing zero spaces. In fact, we choose the $k$ used labels and take the corresponding projections in label order. Values at $0,\ldots,n$ determine all coefficients by the unit triangular binomial matrix.

Over $\mathbb F_q$, applying point count gives an ordinary polynomial $C_{B,q}(X)\in\mathbb Z[X]$. Indeed, permutation of the nonzero projections is a free action of the symmetric group, so $k!$ divides the point count of $D_k(B)$. At $m$ the polynomial counts the labeled decompositions above. In particular its first positive argument giving a positive value for $n>0$ is the minimum number of totally isotropic summands.

## The graphical specialization

For a finite simple graph $G$ on $[n]$, put $B_G=\operatorname{span}\{E_{ab}-E_{ba}:ab\in E(G)\}$ using the matrix units. Write $\chi_G$ for the ordinary chromatic polynomial. For each unordered pair of distinct vertices $\{a,b\}$, form three graphs, suppressing the dependence on the pair in the notation.

* $G_a$ is obtained by adding $ab$ and joining $a$ to every neighbor of $b$ outside the pair.
* $G_b$ is obtained by interchanging the roles of the vertices in this rule.
* $H_{ab}=G_a\cup G_b$.

Define

$$
T_G(X)=\sum_{a<b}\left(
\chi_{G_a}(X)+\chi_{G_b}(X)-\tfrac12\chi_{H_{ab}}(X)
\right).
$$

Here $\chi_{H_{ab}}/2$ has integral coefficients in the binomial basis. The coefficient of $\binom Xk$ in a chromatic polynomial counts surjective proper colorings with $k$ labels. In $H_{ab}$ the adjacent vertices $a,b$ have equal external neighborhoods, so interchanging their colors acts freely on these colorings. We take this integer half before passing to the coefficient ring.

**Theorem.** Coefficientwise in the binomial basis,

$$
C_{B_G}(X)\equiv\chi_G(X)+(\mathbb L-1)T_G(X)
\pmod{(\mathbb L-1)^2}.
$$

Consequently, counting points gives

$$
C_{B_G,q}(X)\equiv\chi_G(X)+(q-1)T_G(X)
\pmod{(q-1)^2}
$$

in the same basis. Over $\mathbb C$, compactly supported Euler characteristic gives exactly $\chi_G(X)$ since this additive and multiplicative invariant sends $\mathbb L$ to $1$. The finite-field statement concerns a polynomial in the number of colors for each field. It does not assume uniform polynomial dependence of the counts on $q$.

**Proof.** Fix the number $m$ of colors, allowing zero projections. Stratify the tuples by specifying which off-diagonal entries of every projection are nonzero. These finitely many locally closed strata are stable under simultaneous conjugation by invertible diagonal matrices, because diagonal changes of basis preserve the space $B_G$.

For one stratum draw a graph $J$ on the coordinates, joining $a,b$ when an entry in position $(a,b)$ or $(b,a)$ is nonzero in at least one projection. If $J$ has $c$ connected components, the stratum is isomorphic to

$$
(\mathbb G_m)^{n-c}\times Y,
$$

where $Y$ is a normalized subvariety. To see this, fix a rooted spanning tree of each component and for each tree edge select one prescribed nonzero entry in one projection. Under conjugation by $\operatorname{diag}(d_i)$ an entry in position $(a,b)$ is multiplied by $d_a/d_b$. Setting $d_i=1$ at each root determines unique other $d_i$ successively along the trees so that all selected entries become $1$. The normalized tuple belongs to $Y$, defined by those entries being $1$. All scalings and their inverses are regular on the stratum, as they use only products and inverses of nonzero entries. The inverse map conjugates a normalized tuple by the inverse of the chosen scaling.

Only $n-c=0,1$ can contribute modulo $(\mathbb L-1)^2$. In the first case all projections are diagonal. Each coordinate belongs to exactly one color by orthogonality, idempotence and the sum condition. Isotropy is precisely proper coloring, giving $\chi_G(m)$.

When $n-c=1$, the support graph consists of a single edge $ab$ and isolated vertices. Outside the pair each coordinate is assigned an individual color. On the coordinate plane for $a,b$ the projections split the plane into two distinct lines of different colors. A single two-dimensional color there would give only diagonal entries. At least one line is mixed, meaning that both of its coordinates are nonzero. Conversely these conditions give exactly this support graph. A color used for a line may occur on an outside coordinate precisely subject to the usual outside coloring constraints and exclusion of every outside neighbor of the support of that line. Indeed each graphical form tests a two-coordinate determinant. The line alone gives a zero determinant on the pair, and an outside coordinate of its color gives a nonzero determinant with the line exactly along an edge to its support.

If one line is mixed and the other is the coordinate line at $b$, assign the mixed line's color to $a$. The allowable labelings are exactly proper colorings of $G_a$. The mixed line has a nonzero slope and thus contributes $\mathbb L-1$. The opposite case contributes $(\mathbb L-1)\chi_{G_b}(m)$.

If both lines are mixed, allowable labelings are proper colorings of $H_{ab}$ up to interchanging the colors on the pair. Order those two color labels increasingly to assign their slopes. The distinct nonzero slopes contribute the class of $\mathbb G_m^2$ minus its diagonal, namely $(\mathbb L-1)(\mathbb L-2)$. These line parameters identify the corresponding varieties of projections because the change of basis to the two lines has nonzero determinant, and its inverse is regular on this open set. Conversely each image line is recovered regularly from its rank-one projector by using any nonzero column on the corresponding open chart.

The contribution for the pair is therefore

$$
(\mathbb L-1)\big(\chi_{G_a}(m)+\chi_{G_b}(m)\big)
+(\mathbb L-1)(\mathbb L-2)\frac{\chi_{H_{ab}}(m)}2 .
$$

Modulo $(\mathbb L-1)^2$, the factor $\mathbb L-2$ in the second term can be replaced by $-1$. Summing over pairs proves the formula at every $m$. Binomial inversion gives the claimed coefficientwise identity.
