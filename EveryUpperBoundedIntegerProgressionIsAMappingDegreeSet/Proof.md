# A single aspherical target for bounded progressions

For closed connected oriented $n$-manifolds write $D(X,N)$ for the set of degrees of continuous maps $X\to N$. We build smooth closed connected oriented ten-manifolds $N,M$ such that

$$
D(N,N)=\{0,1\},\qquad D(M,N)=\{n^2:n\in\mathbb Z\}.
$$

The target $N$ is aspherical. These two equalities suffice to realize $\mathbb Z_{\le1}$, and a scaling argument gives the general progressions containing zero. We use the principal bundle method of [Ganz, *The decidability frontier of Diophantine problems*, §10.5](https://hexagonmath.org/pdf/2612.00860v1), with a four-dimensional source for the cup-product calculation.

## 1. A four-manifold carrying the required classes

We construct a closed connected oriented smooth four-manifold $Y$ with nilpotent fundamental group. Its integral $H^1$ will have basis

$$
Y_1,Y_2,Y_3,\quad a_i,b_i\quad(1\le i\le3).
$$

Juxtaposition denotes cup product. For each $i$ we require the integral relations

$$
Y_1 a_i=Y_2 b_i,\qquad Y_2 a_i=Y_3 b_i,\qquad Y_3 a_i=0. \tag{1}
$$

Specify the degree-four evaluations by alternation. Only expressions with one $Y_j$ and one letter from each pair $(a_i,b_i)$ can be nonzero. In the displayed order their values are

$$
\langle Y_j u_1 u_2 u_3,[Y]\rangle
=\begin{cases}
1&\text{if exactly }j\text{ of the }u_i\text{ equal }b_i,\\
0&\text{otherwise},
\end{cases}
\quad u_i\in\{a_i,b_i\}.\tag{2}
$$

Here it matters that the nonzero number is exactly one.

### A torus bundle and an integral cycle

Use three copies of a free lattice $V$ of rank five, with basis denoted by digits $0,1,2,3,4$. Let $L=V_1\oplus V_2\oplus V_3$. Define commuting automorphisms $S_1,S_2,S_3$ acting in each copy by the following table. The last three basis vectors are fixed, and the entries give the increments on the first two.

| Automorphism | Increment on basis vector $0$ | Increment on basis vector $1$ |
|---|---|---|
| $S_1$ | vector $2$ | zero |
| $S_2$ | vector $3$ | minus vector $2$ |
| $S_3$ | vector $4$ | minus vector $3$ |

Let $B$ be the flat torus bundle over $T^3$ with fiber $T^{15}$ obtained by these identifications around the three base generators. It is aspherical since base and fiber are. Its group $\Pi$ is the semidirect product of $L$ by $\mathbb Z^3$ with these shears, up to simultaneously inverting the shears according to the convention for mapping tori. It is nilpotent of class two. Its commutator subgroup is exactly the sum of the last three coordinate lattices in the three copies. Write $Y_j$ for the base characters and $a_i,b_i$ for the characters on the first two coordinates of copy $i$. These form a basis of $H^1(B;\mathbb Z)$.

Relations (1) hold already on $B$. In coordinates $(v,t)$ the group product is $(v+S^t v',t+t')$, where $S^t$ is the product of the three powers. The coboundaries of the three last-coordinate functions in each copy, viewed as integer group cochains, are up to overall sign the three expressions
$Y_1a_i-Y_2b_i,\ Y_2a_i-Y_3b_i,\ Y_3a_i$.
Indeed each shear increment is linear in $t$ and the first two coordinates of $v'$. This proves the integral assertions for either convention.

Use the sublattice $V_1\otimes V_2\otimes V_3$ of $H_3(T^{15};\mathbb Z)=\bigwedge^3 L$, writing $ijk$ for the elementary wedge in that order, one vector from each copy. Consider

$$
\begin{aligned}
C_1&=001+010+100-020-102+130+401,\\
C_2&=011+101+110-020-113+201+211-310-311+413,\\
C_3&=111-021+131 .
\end{aligned}
$$

They satisfy the integer identity

$$
\sum_{j=1}^3 (S_j^{\otimes3}-I)C_j=0. \tag{3}
$$

For clarity, the following finite expansion verifies (3). An empty list of increments leaves a basis vector unchanged. The triples in the certificate are read as strings, including leading zeros.

~~~text
Set each of the 125 coefficients to zero.
For each signed triple in C_j with sign s
    for each digit of the triple make a list containing (digit, +1)
    append the signed increment from row j when it is nonzero
    take the Cartesian product of the three lists
    for each choice other than the three original digits
        add s times its three signs to the coefficient of its digit triple
All 125 coefficients are zero.
~~~

Represent $C_j$ by integral 3-cycles in the fiber and sweep each along the positively oriented $j$th coordinate loop, with interval coordinate first and the endpoint glued by $S_j$. The sum of the boundaries is a 3-cycle in the initial fiber, null-homologous there by (3). Subtract a bounding 4-chain in that fiber. This produces a class $c\in H_4(B;\mathbb Z)$.

The map to $T^9$ given by the three base and six first-coordinate characters forgets the last three coordinates in each copy. It is just a product projection in each bundle chart with trivial gluing on the retained fiber coordinates. On the swept chains the evaluations with one base character and three retained fiber characters are the corresponding coefficients of the $C_j$, giving (2). Two base characters give zero since the sweeps lie over coordinate loops. To check pure fiber evaluations, the swept chains project in the fiber coordinates through their 3-cycle factors. The bounding 4-chain could contribute a pure fiber class. Subtract from $c$ an element of $H_4(T^{15};\mathbb Z)$ in the initial fiber mapping to that pure fiber component of its image in $H_4(T^9;\mathbb Z)$. Such a lift exists by the coordinate splitting, and leaves all evaluations involving base characters unchanged. Keep the notation $c$ for this adjusted class.

### Realization by a manifold

The orientation map $\Omega^{SO}_4(B)\to H_4(B;\mathbb Z)$ is onto. In the oriented bordism Atiyah–Hirzebruch spectral sequence the term $(4,0)$ has no incoming differentials and the outgoing differentials vanish because oriented bordism in dimensions one through three vanishes. Thus some closed oriented smooth four-manifold maps to $B$ with fundamental class going to $c$. Join components by tubes over paths in $B$. Add copies of $S^1\times S^3$ mapping through circles to obtain a surjection on fundamental groups without changing $c$.

The kernel is finitely normally generated since both fundamental groups are finitely presented and the map is onto. Represent normal generators by disjoint embedded circles. Their oriented normal bundles are trivial. Surgery along the circles preserves the fundamental class over $B$ since the maps extend across the surgery traces. Removing the circles in codimension three does not alter the fundamental group and the surgeries kill exactly the specified normal subgroup. The result is a connected $Y$ mapping to $B$ with isomorphic fundamental group and prescribed fundamental class image. This proves (1), (2), and the assertion about the entire first cohomology group.

## 2. The sign and the square

Put $\eta_i=Y_1 b_i$ on $Y$. Consider all $y,x_1,x_2,x_3\in H^1(Y;\mathbb Z)$ satisfying

$$
y x_i=\eta_i\quad(1\le i\le3).
$$

Their evaluations $\langle y x_1 x_2 x_3,[Y]\rangle$ are exactly the squares.

In fact, define $A_j(u)$ to be the coefficient of $a_j$ in $u$. Formula (2) gives

$$
\langle \eta_i u v,[Y]\rangle
 =\sum_{j,k=1}^3\varepsilon_{ijk} A_j(u) A_k(v)
$$

where $\varepsilon_{123}=1$ and $\varepsilon$ is alternating. Since $\eta_i x_i=0$, testing against each $a_k$ shows that the vector $A(x_i)$ has only its $i$th coordinate possibly nonzero. Write it as $n_i e_i$. The relation $\eta_i x_j=-\eta_j x_i$, tested on the remaining $a_k$, forces $n_i=n_j$. Therefore the required evaluation is $n_2 n_3=n^2$. The squares of degree-one classes vanish integrally since these classes come from circles.

Conversely choose

$$
y=Y_1-nY_2+n^2Y_3,\qquad x_i=n a_i+b_i.
$$

Expanding and using (1) gives $yx_i=Y_1b_i$ for all $i$, as required.

## 3. One rigid target

Choose a closed oriented hyperbolic three-manifold $P$ with trivial isometry group and $b_1(P)\ge3$. We use the construction in [Ganz, Lemma 10.17](https://hexagonmath.org/pdf/2612.00860v1) from Belolipetsky–Lubotzky. To spell out the minor increase in the Betti number, the groups there are $B'=AC\le\Delta C$ with $M_0\le A\le\Delta$, $\Delta/M_0=F_l$ free of rank $l\ge2$ and $(\Delta C)/M_0=(\Delta/M_0)\times(C/M_0)$. Thus $B'$ surjects onto $A/M_0$ of index $[\Delta C:B']$ in $F_l$. The indices are unbounded in that construction, so the ranks $1+(l-1)[\Delta C:B']$ are unbounded as well.

Write $\beta_1,\beta_2,\beta_3$ for integral degree-two classes on $P$ independent over $\mathbb Q$. Let $s,t_1,t_2,t_3$ be the oriented basis of $H^1(T^4;\mathbb Z)$. Define $N$ to be the principal $T^3$-bundle over $P\times T^4$ with Euler classes $\beta_i+s t_i$. Define $M$ similarly over $P\times Y$ with Euler classes $\beta_i+\eta_i$. Orient the total spaces using base and fiber, with the base products in the displayed order. They are closed smooth ten-manifolds. In particular $N$ is aspherical by its homotopy sequence.

We give the bundle calculation for both $M$ and $N$ as source. Denote the four-dimensional source factor by $X$, and the source classes on it by $\theta_i$, so $X=Y$ or $T^4$.

A nonzero-degree map has finite-index image on fundamental groups by lifting to the cover of its image. In the target the centralizer of any finite-index subgroup equals the fiber $\mathbb Z^3$. Indeed the base is aspherical, and the target group is a central extension of $\pi_1P\times\mathbb Z^4$ by the fiber. The projection of a centralizing element to $\pi_1P$ is trivial since a nonidentity element there has cyclic centralizer. Its torus coordinate pairs trivially against a finite-index sublattice under each alternating form $s\wedge t_i$, by the commutator formula for a central torus extension. This formula follows by pulling the bundle back along coordinate 2-tori, where the commutator of the two lifted generators is the Euler vector. The three forms have zero common radical. Thus the element is in the fiber.

The central source fiber therefore maps to the target fiber. Composing with the target projection induces on fundamental groups a map factoring through the source base. As the target base is aspherical, this composition is homotopic to a map through the base, and homotopy lifting makes the original map fiber-preserving. Write $g$ for its base map and $K$ for the integral matrix on the fibers. Naturality of transgression of the three fiber characters gives

$$
g^*(\beta_i+s t_i)=\sum_j K_{ij}(\beta_j+\theta_j).
$$

The total degree is $\det K\cdot\deg g$ by fiber integration. Conversely such a base map and matrix give a bundle map by classification of principal tori, applying the structure homomorphism $K$ to the source bundle.

The projection of $g$ to $P$ has finite-index image on fundamental groups. The image of $\pi_1X$ is nilpotent and normal in this image. It is trivial, since a nontrivial nilpotent subgroup has a nontrivial central element and hence is cyclic here, and a torsion-free cocompact hyperbolic three-manifold group has no nontrivial cyclic subgroup normal in a finite-index subgroup. For the last point the normalizer would preserve the pair of endpoints of a hyperbolic isometry and be virtually cyclic. Thus the projection is homotopic to $\sigma\circ\operatorname{pr}_P$. A nonzero base degree requires $\deg\sigma\ne0$, by pulling back the product orientation. Simplicial volume gives $|\deg\sigma|=1$. Such a map induces a surjection, hence an automorphism by Hopficity of finitely generated linear groups. Mostow rigidity and the choice of $P$ give $\sigma\simeq\operatorname{id}$.

Write the torus pullbacks as $u+y$ and $v_i+x_i$ with $u,v_i$ on $P$ and $y,x_i$ on $X$. Nonzero base degree implies independence of $y,x_1,x_2,x_3$ over $\mathbb Q$. The mixed components of the Euler equations give $u\otimes x_i-v_i\otimes y=0$, forcing $u=v_i=0$. Restriction to $P$ now gives $K=I$, and restriction to $X$ gives $yx_i=\theta_i$. Conversely, any such classes define a map to the torus, and using the identity on $P$ and $K=I$ gives a map of the specified degree. Thus

$$
D(\text{source},N)=\{0\}\cup
\{\langle y x_1 x_2 x_3,[X]\rangle: yx_i=\theta_i\}.
$$

For $M$ these are exactly the squares by Section 2. For $N$, a nonzero degree requires $y$ to lie in the intersection of the three planes spanned by $s,t_i$ over $\mathbb Q$, by the equality of nonzero decomposable exterior products. Hence $y=k s$ and the integral equations force $k=\pm1$ and $x_i=k t_i+\lambda_i s$. The degree is one. This proves the two assertions.

## 4. Bounded progressions

For an aspherical target $N$, degree sets add under connected sum of sources in dimension at least three. Indeed a map up to homotopy corresponds to a fundamental group homomorphism up to conjugacy, and any such homomorphism factors through the pinch to the wedge of the source summands. The pinch sends the fundamental class to the sum. Conversely one may combine arbitrary maps by the same pinch after choosing base points.

By the four-square theorem, the source $N\#(-M)\#(-M)\#(-M)\#(-M)$ gives exactly $\mathbb Z_{\le1}$. Replacing the $N$ summand by $q$ copies gives all integers at most $q$ for every $q\ge0$, using no copies when $q=0$.

Finally, for any such source $X$ and positive $d$, take the connected sum of $d$ copies of $X$ over $B\pi_1X$, with the same classifying map on each summand. The resulting map is onto on fundamental groups. As in Section 1, surgery on finitely many circles makes it an isomorphism on fundamental groups and preserves the image of the fundamental class, which is $d$ times the original image. Since $N$ is aspherical the same homomorphisms classify the maps and every degree has been multiplied by $d$. This gives all progressions $d(q-\mathbb N_0)$, and orientation reversal gives the opposite ones. These are exactly the respective one-sided integer progressions containing zero.
