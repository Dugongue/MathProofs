# Universal realization of mapping degree sets

**Theorem.** There is a single closed oriented connected smooth aspherical ten-manifold $N$ such that for every computably enumerable $A\subseteq\mathbb Z$ containing zero there is a closed oriented connected smooth ten-manifold $X$ with $D(X,N)=A$. One can require every degree to be realized by a map surjective on fundamental groups.

The conditions are necessary since the constant map gives zero and simplicial approximation and enumeration of simplicial maps on subdivisions enumerate all degrees between finite triangulated manifolds.

We extend the principal bundle method of [D. Ganz, *The decidability frontier of Diophantine problems*, §10.5](https://hexagonmath.org/pdf/2612.00860v1). First we construct the common target and a ten-manifold $M$ with $D(M,N)$ equal to the squares. Crucially, the parameter being squared is recorded on specific loops. We then use surgery to prescribe relations among the images of those loops in several copies of $M$. Only the sources depend on the set.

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

For a direct check, let $U_0$ be the sum of the six permutations of $012$ and put $D_j=(S_j^{\otimes3}-I)C_j$. Expanding the table yields

$$
\begin{aligned}
D_1&=U_0-022+132+212-220+221-222+421,\\
D_2&=-U_0+022-023+113+131-132-212\\
 &\hspace{2em}{}+220-221+222+311-313-423,\\
D_3&=023-113-131-311+313-421+423 .
\end{aligned}
$$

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

## 4. The common part of the bundle groups

Fix $\Gamma=\pi_1N$ and $G=\pi_1M$. Identify the two bundle fibers with the same lattice $C\cong\mathbb Z^3$. Both inject on fundamental groups. For $N$ this follows from asphericity of the base. For $M$ the Euler classes on $P\times Y$ vanish on $\pi_2$, being sums of classes on an aspherical factor and products of degree-one classes. Hence the connecting map from $\pi_2$ of the base to $\pi_1$ of the fiber is zero.

Let $B_P$ be the fundamental group of the restriction of either bundle to $P$. These restrictions are the same bundle with Euler classes $\beta_i$. It embeds in both groups as the full inverse image of $\pi_1P$ under projection to the base group. Likewise let $B_Y$ be the inverse image of $\pi_1Y$ in $G$ and $B_T$ the inverse image of $\mathbb Z^4$ in $\Gamma$. The groups $B_P$ and $B_Y$ commute in $G$ and intersect in $C$, and the analogous statement holds for $B_P,B_T$ in $\Gamma$. Indeed, the mixed components of the Euler classes are zero, so lifts of loops from different factors commute by the commutator formula on the product of those loops. Each full group is generated by its two indicated subgroups since they already generate the base and contain the kernel.

In $B_T$ write the torus projection of an element $g$ as $(s(g),t(g))\in\mathbb Z\oplus\mathbb Z^3$. Use $[g,h]=ghg^{-1}h^{-1}$ and choose the basis $c_1,c_2,c_3$ of $C$ as the commutators of a lift of the first coordinate vector with lifts of the next three. These form a basis by the Euler classes. In these coordinates

$$
[g,h]=s(g)t(h)-s(h)t(g)\in C. \tag{4}
$$

Fix a loop in $Y$ whose homology class is dual to $a_1$ in the stated degree-one basis, and choose any lift $L$ to $B_Y$. Such a loop exists since the abelianization of $\Pi$ is free on the nine specified generators.

**Compatibility of several copies.** Consider finitely many homomorphisms $\phi_\ell:G\to\Gamma$ agreeing on $B_P$. They classify maps $M\to N$ because $N$ is aspherical. Suppose at least one of these maps has nonzero degree. Then all have the following properties.

* They induce the identity on $C$ and send $B_Y$ into $B_T$.
* For each $\ell$ there is an integer $n_\ell$ such that $\deg\phi_\ell=n_\ell^2$ and $t_1(\phi_\ell(L))=n_\ell$.

Here all degrees use the original orientation of $M$. To prove this, apply Section 3 to a nonzero-degree copy. Its restriction to $C$ is the identity, its $B_P$ image projects onto $\pi_1P$, and its torus characters vanish on $B_P$. All copies share these facts. Each $B_Y$ commutes with $B_P$, so it has trivial projection to $\pi_1P$ by the trivial centralizer of that group in itself. Each map therefore descends on the fundamental groups of the bases. Homotopy lifting as in Section 3 gives a fiber-preserving representative. The base projection to $P$ is homotopic to the first projection, and the torus characters come from $Y$ alone. The fiber matrix is the identity. Transgression now gives $yx_i=\eta_i$ on every copy, **even if its degree vanishes**. Section 2 gives the asserted square and the coefficient of $a_1$ in $x_1$ is $n_\ell$, which is precisely the value of $t_1$ on the lifted loop.

Conversely, given any list of integers $n_\ell$, we can realize the formulas of Section 2 on each copy with a common restriction to $B_P$. Take the identity on $B_P$. On $B_Y$ take the bundle map of the restricted bundles $Y\to T^4$ with the prescribed characters and the identity on fibers, possible by the equality of Euler classes. The homomorphisms combine since the two subgroups commute, generate the whole group, and agree on their intersection $C$. Base points may be chosen over the base points using translations of the tori. The image of $L$ in these realizations has torus projection $(0,n_\ell e_1)$, where $e_i$ are the standard vectors of $\mathbb Z^3$.

## 5. Imposing arithmetic relations

Choose a polynomial system over $\mathbb Z$ whose integer solutions project onto the set

$$
\left\{(k_1,\ldots,k_8)\in\mathbb Z^8:
\sum_{\ell=1}^4 k_\ell^2-\sum_{\ell=5}^8 k_\ell^2\in A\right\}.
$$

This set is c.e., so the Davis–Putnam–Robinson–Matiyasevich theorem supplies the system. One may pass from natural to signed inputs by taking differences of nonnegative variables, representing nonnegativity by four squares. Introduce one variable for each circuit wire to write the system with constants, additions, multiplications and equalities.

Start with the free product of eight copies of $G$ and identify their copies of $B_P$ on a finite generating set. Denote the copies of the lift $L$ by $L_\ell$. Adjoin new generators $Z,B_1,B_2,B_3$ and for each arithmetic variable $r$ a pair $U_r,V_r$. Require all new generators to commute with the common $B_P$ on its generators. Impose

$$
[Z,B_i]=c_i,\qquad [B_i,B_j]=1 \quad(1\le i,j\le3).
$$

Write $E_r=[U_r,B_1]$. Impose for each variable and input respectively

$$
[V_r,B_1]=1,\qquad [Z,V_r]=E_r,\qquad
E_{k_\ell}=[Z,L_\ell].
$$

Finally use the following group relations for the arithmetic system.

| Arithmetic equation | Group relation |
|---|---|
| $r=m$ for a constant $m$ | $E_r=c_1^m$ |
| $r=s$ | $E_r=E_s$ |
| $r=s+t$ | $E_r=E_s E_t$ |
| $r=st$ | $E_r=[U_s,V_t]$ |

Call the resulting finitely presented group $\Lambda$.

Consider a homomorphism $\Lambda\to\Gamma$ whose restriction to at least one copy of $G$ has nonzero degree. Suppress the homomorphism from the notation. The compatibility result applies, and each new generator lies in $B_T$ because it commutes with the common $B_P$ image. By (4), if any $s(B_i)\ne0$ then the three torus vectors of the $B_j$ are rationally proportional since the $B_j$ commute. Their commutators with $Z$ could not then be the three independent vectors $c_j$. Hence $s(B_i)=0$ for every $i$. The equations $[Z,B_i]=c_i$ force

$$
s(Z)=\delta\in\{1,-1\},\qquad t(B_i)=\delta e_i.
$$

Consequently $E_r=c_1^{m_r}$ with $m_r=\delta s(U_r)$. The equations for $V_r$ give $s(V_r)=0$ and $t(V_r)=\delta m_r e_1$. Thus $[U_s,V_t]=c_1^{m_s m_t}$. The table holds precisely as the indicated arithmetic equations on the $m_r$, since $c_1$ has infinite order.

For the inputs, we need the first torus coordinate of each $L_\ell$ to vanish. This also follows from Section 2. Indeed $\eta_i y=0$ for each $i$ since $\eta_i=y x_i$. Evaluating against each $a_j$ gives $A(y)=0$ by the alternating formula there. Hence $s(L_\ell)=0$. Equation (4) now gives the first central coordinate of $[Z,L_\ell]$ as $\delta n_\ell$. It follows that $m_{k_\ell}^2=n_\ell^2$ for every $\ell$. The signed sum of degrees therefore belongs to $A$.

Conversely any solution of the arithmetic system gives a homomorphism $\Lambda\to\Gamma$. Use the compatible realizations of Section 4 for the eight input integers. For $Z,B_i$ take lifts of $(1,0),(0,e_i)$ in $B_T$. For the variable with value $m_r$ take $U_r=Z^{m_r}$ and $V_r=B_1^{m_r}$. These commute with $B_P$ and satisfy the equations by (4). This homomorphism is onto since its image contains $B_P$ and projects onto the full torus, and $B_P$ already contains $C$.

## 6. Surgery and the total degree

Form the connected sum of four copies of $M$, four copies of $-M$, and one copy of $S^1\times S^9$ for each new generator. Its fundamental group is the relevant free product before imposing the relators of Section 5. The natural quotient map to $\Lambda$ gives a classifying map into $B\Lambda$. Perform surgeries on disjoint embedded circles representing all additional relators, including the identifications of $B_P$. The oriented normal bundles over circles are trivial. Since the dimension is ten, van Kampen gives fundamental group exactly $\Lambda$ after surgery. Each prescribed loop is null in $B\Lambda$, so the classifying map extends over the surgery traces. Thus the resulting smooth closed connected oriented manifold $X$ has the same fundamental class image in $H_{10}(B\Lambda;\mathbb Z)$ as the original connected sum.

For any homomorphism $\Lambda\to\Gamma$, compose the classifying map with the induced map to $B\Gamma=N$ up to homotopy. All maps $X\to N$ are accounted for this way because $N$ is aspherical. By the equality of fundamental class images, their degrees can be calculated before surgery. There the map factors up to homotopy through the pinch onto the wedge of the summands, since that pinch induces an isomorphism on fundamental groups. The extra $S^1\times S^9$ summands contribute zero since their maps factor through circles. The total degree is exactly the signed sum of the eight degrees used in Section 5.

If all eight degrees vanish this gives $0\in A$. Otherwise Section 5 puts the total degree in $A$. Conversely every element of $A$ is a difference of two sums of four squares by Lagrange's theorem. Choose the corresponding inputs and a solution of the arithmetic system. The surjective homomorphism constructed above realizes the required degree, also when it is zero. This proves the theorem.
