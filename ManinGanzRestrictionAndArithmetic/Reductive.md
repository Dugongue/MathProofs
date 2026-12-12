# A root-system dichotomy for arithmetic in group cores

## From one reflection operation to arbitrary affine schemes over the integers

Let $G$ be a fixed split connected reductive group scheme over $\mathbb Z$. A **core equation** is

$$
c=a*b,\qquad a*b=ab^{-1}a .
$$

A finite diagram consists of such equations, equalities and pinned constants in $G(\mathbb Z)$. Variables can occur repeatedly, including on both sides of equations. We study the scheme of solutions inside a power of $G$. In particular we keep the auxiliary variables in the solution scheme. The input syntax does not supply arbitrary group multiplication, conjugation or coordinates of a variable.

**Theorem A.** If the root system of $G$ has an irreducible component of rank at least two, there is a fixed finite pin set and a closed copy $d: \mathbb A^1_{\mathbb Z}\hookrightarrow G$ with the following properties.

1. Every affine scheme of finite type over $\mathbb Z$ is isomorphic over $\mathbb Z$ to a core diagram. The conversion has linear size in an arithmetic circuit presentation with shared wires and constants $0,1,-1$.
2. The variable for each scalar $x$ is $d(x)$. All other variables are determined uniquely by the inputs on every commutative ring with identity. This works even over nonreduced rings, with no inversion of primes.
3. Each allowed relation can equivalently be implemented by one comparison
   $$
   \pi(b,a)=\pi(a,c),\qquad \pi(g,h)=(g^{-1}h,hg^{-1}).
   $$
   Thus all the results also apply to the larger language permitting arbitrary equalities between two such ordered pairs.

**Theorem B.** For core diagrams over $G(\mathbb Z)$, with integral constants allowed, the following dichotomy holds.

* If every component has type $A_1$, including the case of an empty root system, satisfiability is decidable. For any fixed finite set of pins it is in PSPACE.
* If some component has rank at least two, satisfiability is computably enumerable complete under computable many-one reductions, already for the fixed finite pin set of Theorem A.

The same alternatives hold for equality of invariant pairs. The rank is the rank of an individual simple component. In particular products of arbitrarily many rank-one groups remain on the decidable side. The phenomenon is specific to allowing pins. With no pins, a constant assignment solves every diagram.

**Theorem C (indistinguishable finite counts).** On the hard side there is a fixed integer $N$ and a computable family $X_k$ of core diagrams for which deciding $X_k(\mathbb Z)\ne\varnothing$ is computably enumerable complete. All of the following hold simultaneously for **every** $k$.

* The scheme $X_k$ is smooth over $\mathbb Z$. Its fibres, including the generic one, are geometrically integral of dimension $N$ and rational over their residue fields.
* $X_k$ has a point over **every** ring $R$ with $\mathbb Z\subsetneq R\subseteq\mathbb Q$, in particular over $\mathbb Z[1/p]$ for each prime $p$ separately. Thus the structure map has sections Zariski locally on the base. There are points over $\mathbb R$ and every $\mathbb Z_p$.
* For every finite commutative ring $A$ with identity, $|X_k(A)|=|A|^N$. This includes all prime powers and all finite extensions of residue fields.
* In the relative Grothendieck ring of varieties over $\operatorname{Spec}\mathbb Z$, using reduced closed strata, $[X_k]=\mathbb L^N$ with $\mathbb L=[\mathbb A^1_{\mathbb Z}]$. Each finite-field fibre has the same zeta function as affine $N$-space.

The theorem also holds as an assertion about one hypersurface family, independently of group theory. More precisely, for **any** polynomial $P(x)$ in $m$ variables over $\mathbb Z$ we construct a smooth morphism $X\to\mathbb A^m_{\mathbb Z}$ of relative dimension ten whose image on integer points is exactly the zero set of $P$. On points over every proper overring of $\mathbb Z$ in $\mathbb Q$ the map is surjective. On points over every finite ring $A$ each fibre has cardinality $|A|^{10}$. Its mechanism is a divisibility test on two consecutive integers. The count over a field is compensated exactly on the locus where the equation ceases to solve for its last coordinate. Smoothness then forces the counts over all finite rings.

These are written proofs. The consequences for compatible families, simultaneous bilinear systems, integral local tests and counting are in §6.

### Context and inputs

The operation is the classical core quandle operation, up to the argument convention. See [Bergman, *On core quandles of groups*](https://arxiv.org/abs/2006.00641). In [Fei, *Cluster R-Matrices, Theta Bases, and Affine Coenergy*, Theorem 2.5 and §2.3](https://hexagonmath.org/pdf/2612.01375v1), the point map after the indicated colour correction is $(g,h)\mapsto(gh^{-1}g,g)$ for complex simply connected semisimple groups. The two coordinates of $\pi$ are unchanged by that map by direct calculation. Fei’s Theorem 2.7 on the full invariant algebra is unnecessary here. We use the formula over arbitrary rings, including for groups outside the hypotheses of the preprint.

For the language of **group** equations, [Bunina, Miasnikov and Plotkin, *The Diophantine problem in Chevalley groups*, §§4–6](https://arxiv.org/abs/2304.06259) prove an arithmetic interpretation based on double centralizers and treat symplectic exceptions. See also [Segal and Tent, *Defining $R$ and $G(R)$*](https://ems.press/content/serial-article-files/32918) for bi-interpretability. The point of Theorem A is to use the core alone, to keep the original solution scheme, and to handle all integral characteristics at once. An existential interpretation by itself allows many choices above a single scalar tuple. Here no such choices survive.

We use standard structure theory of split reductive groups as in [Conrad, *Reductive Group Schemes*, in particular §§1, 4–6](https://virtualmath1.stanford.edu/~conrad/papers/luminysga3smf.pdf). We recall the exact facts needed. Choose a split maximal torus and compatible Chevalley root maps $x_\alpha:\mathbb G_a\to G$. Each is a closed immersion. A positive unipotent subgroup has unique ordered root coordinates. Weyl elements have integral representatives permuting the root maps up to sign. In the commutator of two nonopposite distinct root elements, the possible factors have roots $i\alpha+j\beta$ with $i,j>0$. The coefficient of the first root $\alpha+\beta$, if present, is $\pm(p+1)st$ for arguments $s,t$, where $p$ is the length of the string backwards from $\alpha$ along $\beta$. See [the root-string formula](https://personal.math.ubc.ca/~cass/research/pdf/Chevalley.pdf). We use integral identities, so coefficients may vanish in small characteristics. For a closed long-root subsystem of type $A_2$ the commutator is exactly $x_{\alpha+\beta}(\pm st)$ if the sum is a root. Throughout, in a simply laced system all roots are called long.

## 1. What a core term can do

With $1$ pinned, inversion is $1*y$ and $S_a(y)=a*(1*y)=aya$. Use the convention $[a,b]=aba^{-1}b^{-1}$. Then

$$
S_a S_b S_{(ba)^{-1}}(y)=[a,b]\,y .
\tag{1}
$$

Composition is right to left. For each fixed element of the derived subgroup of $G(\mathbb Z)$ this implements left translation by a finite word of sandwiches, pinning the requisite integral constants. If $b$ is such a fixed element and $a$ is variable, we can first compute $ba$ by that translation. Thus (1) gives a term for left translation by $[a,b]$, including its value at $1$. Inverse translations are obtained by reversing the sandwiches and inverting their subscripts.

We will build a word $W(g)$ together with a sandwich circuit for the operator $L_{W(g)}:y\mapsto W(g)y$, and impose $W(g)=g$. Under this condition we can test commutation with **any** pinned element $h$, even when $h$ is outside the derived subgroup, by

$$
L_{W(g)}(h)=\big(L_{W(g)}^{-1}(h^{-1})\big)^{-1}.
\tag{2}
$$

Indeed the two sides are $gh$ and $hg$. Translations can be multiplied and inverted and can be conjugated by constants via

$$
S_v L_a S_v^{-1}=L_{vav^{-1}}.
\tag{3}
$$

All of these are circuits with unique intermediate values. Subscripts depending on a variable are ordinary outputs of earlier gates. We shall only need finitely many constants, depending on $G$. Finally, the first component of $\pi(b,a)=\pi(a,c)$ forces $c=ab^{-1}a$, and the second then holds identically. This also proves the equivalence of the defining ideals by functoriality on rings.

## 2. Long roots in all types other than $C$

Select one irreducible component of rank at least two. Handle $B_2=C_2$ in §4. For types

$$
A_\ell,\ D_\ell,\ E_6,\ E_7,\ E_8,\ B_\ell\ (\ell\ge3),\ F_4,\ G_2
$$

the long roots themselves form an irreducible simply laced system of rank at least two. In the last three cases it is $D_\ell,D_4,A_2$, respectively. Denote its highest root by $\theta$. This is also the highest root of the chosen full component. Each long root lies in a long $A_2$, so $x_\beta(1)$ for a long root is a commutator of integral points by the formula recalled above.

Choose a long $\beta$ with $\theta-\beta$ long in such an $A_2$. Define

$$
W(g)=[[g,x_{-\beta}(1)],x_\beta(1)]^{\epsilon}
\tag{4}
$$

where the sign is chosen so that $W(x_\theta(t))=x_\theta(t)$ by the two $A_2$ commutators. By (1) this word has the required left translations. Impose $W(g)=g$ and commutation of $g$ with the following pins from the chosen component.

* All $x_\alpha(1)$ for positive roots $\alpha$.
* All $x_\alpha(1)$ for negative long roots perpendicular to $\theta$.
* In $G_2$, also $x_{-a}(1)$ for the short simple root $a$.

These tests use (2). Every element of $U_\theta=x_\theta(\mathbb G_a)$ satisfies them. We prove that they cut out $U_\theta$ as a scheme. The proof explains why infinitesimal extra solutions do not occur.

### Geometric points

First work over an algebraically closed field. The central product of the simply connected simple factors and the connected central torus surjects onto $G$ on such points. Since (4) uses commutators with constants from just the chosen factor, a fixed point belongs to the image of that factor. We may reason inside its semisimple image. Alternatively, in a simply connected lift any commutation with a root element holds exactly, since a central scalar multiple of a unipotent element is unipotent only if the central factor is trivial on field points. This last assertion uses the multiplicative type of the center.

Let $B=TU$ be the chosen Borel subgroup in the factor. A point centralizing all positive root pins lies in $B$. Indeed $gBg^{-1}$ contains all positive pins, and the following Bruhat argument suffices. Write $g=b_1\dot w b_2$. For each simple $\alpha$, the element $b_1^{-1}x_\alpha(1)b_1$ is in $U\cap\dot w B\dot w^{-1}$ with nonzero simple $\alpha$ coordinate. The intersection has root coordinates only for positive roots whose $w^{-1}$ images are positive. Thus $w^{-1}$ sends all simple roots to positive roots and $w=1$. Comparing simple coordinates in $gx_\alpha(1)g^{-1}=x_\alpha(1)$ shows that the torus part of $g$ is central. It remains to analyze $u\in U$.

For a positive long root $\gamma$, if $\delta+\gamma$ is a root then $\delta-\gamma$ is not, by the length bound. Thus the first commutator coefficient has absolute value one. Among the factors of $u$ of least positive height still present, a factor $x_\delta(c)$ with $\delta+\gamma$ a root contributes $\pm c$ to the coordinate of height $\mathrm{ht}(\delta)+\mathrm{ht}(\gamma)$ and root $\delta+\gamma$ in $[u,x_\gamma(1)]$. Distinct $\delta$ give distinct roots, and cross terms have higher height. Consequently the least-height factors must all commute individually with every positive long pin. They can be removed and the argument repeated, ordering by height. The remaining roots are exactly those which cannot be raised by a positive long root. The only long one is $\theta$.

For clarity here is the short-root calculation, using the standard orthonormal coordinates and lexicographic positive roots in $B_\ell,F_4$. In those types $\theta=e_1+e_2$.

| Type | Short roots remaining after the positive long tests | Extra tests |
|---|---|---|
| $B_\ell$ | $e_1$ | $-e_1+e_2$ |
| $F_4$ | $e_1,\ (e_1+e_2+e_3\pm e_4)/2$ | $-e_1+e_2,\ -e_3-e_4,\ -e_3+e_4$ respectively |
| $G_2$, simple roots $a$ short and $b$ long | $\delta=a+b,\ \eta=2a+b$ | $\delta,\eta,a,-a$ |

Indeed any signed vector root other than $e_1$ can be raised by a positive long root, and for a half-sum a negative sign before the last position can be switched by adding a positive long root involving that position and a later one. In the first two rows each indicated extra pin raises just the corresponding candidate by addition, with first coefficient a unit, and commutes with the other candidates and $\theta$. The associated coordinate must vanish. In $G_2$ the positive long roots are $b,3a+b,3a+2b$. Listing the six short roots gives the two displayed survivors. The pair $\delta,\eta$ has commutator coefficient of absolute value 3 at $\theta$. Commuting with the two corresponding pins kills both parameters unless the characteristic is three. In characteristic three use $a$ to send $\delta$ to $\eta$ with coefficient of absolute value 2, and $-a$ to send $\eta$ to $\delta$ with the same absolute coefficient. In each case the other parameter cannot contribute to this coordinate. There are no short survivors.

We have shown that $g$ is central times $x_\theta(t)$. Formula (4) discards the central factor. Its fixed points under the stated tests are precisely the field points of $U_\theta$.

## 3. Tangents and the integral assertion

Let $C$ denote the closed subscheme cut out in §2. At a geometric solution $g=x_\theta(t)$ translate tangent vectors to the identity. The commutation equations imply that a tangent vector is fixed in $\operatorname{Lie}G$ by the adjoint actions of all the indicated pins, since the equations (2) agree with commutation on $W(g)=g$ even over dual numbers.

We spell out the tangent argument to avoid a smooth-centralizer assumption. For a positive long root $\gamma$, the action of $x_\gamma(1)$ on a root vector $e_\delta$ with $\delta\ne-\gamma$ adds at most one term, $\pm e_{\delta+\gamma}$ if the sum is a root. Indeed a string in the long direction outside the opposite pair has length at most two. On $e_{-\gamma}$ the change contains the coroot vector $h_\gamma$ with coefficient $\pm1$, and another term on $e_\gamma$. The coroot vector is nonzero in every characteristic in any isogeny type here, since a neighboring long root in an $A_2$ pairs with the coroot by $\pm1$. This is the only source of a toral change for the indicated pin. On a toral vector $h$ the change is $-d\gamma(h)e_\gamma$.

It follows that all negative long coefficients vanish, the toral part annihilates every long root, and every short coefficient raisable by a positive long root vanishes. Distinct first changes cannot cancel. The positive long coefficients except the highest one also vanish. The remaining short coefficients vanish by the same table: in $G_2$ the respective changes on $\theta$ from the two short pins have absolute coefficient 3, and in characteristic three the changes on $\eta,\delta$ from $\pm a$ have absolute coefficient 2. A toral term cannot affect these coordinates. Other components of the root system are untouched by these pins.

Thus a surviving tangent vector is a multiple of $e_\theta$ plus a vector centralizing every long pin of the selected component, including $x_{-\beta}(1)$ in (4). The latter summand also centralizes $g$ and both constants of (4), so the differential of $W$ kills it. The differential fixes the $U_\theta$ tangent. Hence $C$ has tangent dimension exactly one at every geometric point in every fibre.

Over each algebraically closed field the closed inclusion $U_\theta\subseteq C$ already exhausts the closed points. The local dimension at each such point is one, so the tangent calculation gives regular local rings there. The fibre is reduced and equals $U_\theta$. This gives equality on the generic and all prime fibres by descent. To pass to $\mathbb Z$, let $J$ be the kernel of $\mathcal O(C)\to\mathbb Z[t]$. The quotient is flat over $\mathbb Z$, so after tensoring with each residue field of $\mathbb Z$ the kernel is still $J$ tensored with that field, hence zero. At a prime over $p$ we now have $J=pJ$ locally and Nakayama’s lemma applies since the coordinate ring is Noetherian. At primes over zero use the generic fibre. Therefore $J=0$.

We can implement addition on $U_\theta$ by left translation, and negation by inversion. For multiplication, take long roots $\alpha,\gamma$ summing to $\theta$ in an $A_2$. Transport translations by $x_\theta(s),x_\theta(t)$ to translations by $x_\alpha(s),x_\gamma(t)$ using (3) and Weyl representatives, correcting signs by inversion. Their operator commutator at $1$ is $x_\theta(\pm st)$, completing the arithmetic in these types.

## 4. The symplectic component, including characteristic two

Suppose the selected component has type $C_\ell$, $\ell\ge2$. In the simply connected factor $\mathrm{Sp}_{2\ell}$ use the standard ordered basis $e_1,\ldots,e_\ell,f_1,\ldots,f_\ell$ with $\langle e_i,f_j\rangle=\delta_{ij}$. Write

$$
U(B)=\begin{pmatrix}I&B\\0&I\end{pmatrix},\qquad
L(A)=\begin{pmatrix}A&0\\0&A^{-t}\end{pmatrix},
$$

where $B$ is symmetric and $A$ invertible. Thus $L(A)U(B)L(A)^{-1}=U(ABA^t)$. Write $(a,b,c)$ for the symmetric block $\left(\begin{smallmatrix}a&b\\b&c\end{smallmatrix}\right)$ supported on positions 1 and 2, with all other entries zero. The arithmetic wire is

$$
d(t)=U(t,t,0).
$$

These symbols also denote their images in $G$. The notation $L(A)$ for a symplectic matrix is distinct from a left translation $L_g$.

### Three integral operators

We want the actions $B\mapsto ABA^t-B$ for $A=I+E_{12}, I+E_{21}$ and $A=\operatorname{diag}(1,-1,1,\ldots,1)$. For each there is a constant in the derived group inducing this difference by commutation with $U(B)$.

Here are details in the simply connected factor. Work temporarily in its integral abelianization. Put $u_i=U(E_{ii})$ and $v=U(E_{12}+E_{21})$. Swapping the first two basis pairs gives equal classes for $u_1,u_2$. Swapping $e_2,f_2$ up to sign by a quarter-turn conjugates $v$ into $L(I+E_{12})$ or its inverse. Swapping the first two basis pairs gives the corresponding relation for $L(I+E_{21})$. A diagonal sign change conjugates $v$ to its inverse. Finally

$$
[L(I+E_{12}),u_2]=u_1 v .
$$

The four classes of $u_1,v,L(I+E_{12}),L(I+E_{21})$ thus coincide and have order dividing two. The first two required constants can be taken as $L(A)u_1$. For the third, $L(A)$ is the square of a quarter-turn in the second symplectic plane. That quarter-turn is a product of three opposite elementary shears with parameters $\pm1$, by the two-by-two identity

$$
\begin{pmatrix}1&-1\\0&1\end{pmatrix}
\begin{pmatrix}1&0\\1&1\end{pmatrix}
\begin{pmatrix}1&-1\\0&1\end{pmatrix}
=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
$$

Each shear is conjugate to $u_2$ or its inverse. Hence the square is in the derived group. Their images in $G(\mathbb Z)$ are still in the derived group. Fixed commutator expressions are effective, for instance by enumerating products of integral symplectic commutators until the stated constant occurs.

Denote the resulting commutator words on an arbitrary argument $g$ by $P(g),Q(g),K(g)$, with the constant first. Their left translations are available by (1) and inversion. On the indicated symmetric block these words act by

$$
P(a,b,c)=(2b+c,c,0),\qquad Q(a,b,c)=(0,a,a+2b),\qquad
K(a,b,c)=(0,-2b,0).
$$

Define

$$
W(g)=P(Q(g))\,P(g)^{-2}\,K(g).
\tag{6}
$$

Its translation is a composition of available translations. On the block, (6) sends $(a,b,c)$ to $(3a-2b-2c,a-2c,0)$. Its fixed points are exactly $(t,t,0)$ over **every** ring, by reading the third and second coordinates first. In particular (6) never requires division by two.

### Excluding unintended inputs

Require $g=W(g)$, and require commutation by (2) with the transvections $\tau_v:z\mapsto z+\langle v,z\rangle v$ for

$$
v=e_i,\quad e_i+e_j\ (i<j),\quad f_k\ (k>2).
\tag{7}
$$

The wires satisfy these commutations. For the converse, over any ring we can work after a faithfully flat extension where $g$ lifts to the product of the simply connected semisimple factors and a central torus. This is the standard faithfully flat central covering of a split reductive group. All arguments below involve finite polynomial identities, and membership in a closed subscheme descends along such an extension.

Write $g_0$ for the symplectic factor of the lift. Commutation downstairs initially gives $g_0\tau_vg_0^{-1}=\lambda\tau_v$ with scalar $\lambda^2=1$. In fact $\lambda=1$. The matrix $g_0\tau_vg_0^{-1}-I$ has all two-by-two minors zero. In $\lambda\tau_v-I$ take the off-diagonal entry $\pm\lambda$ and the diagonal entry $\lambda-1$ at an index outside the row and column support of $\tau_v-I$ if such an index is available. The minor gives $\lambda(\lambda-1)=0$. Even for $e_1+e_2$ in dimension four the same minor works: use an off-diagonal entry in row $1$, column $\ell+1$, and the diagonal in row and column $2$. The entry in position $(1,2)$ is zero. More generally for $e_i+e_j$ take the diagonal at $j$. Thus the scalar disappears even with nilpotents.

The image of $\tau_v-I$ is the line spanned by $v$, since $v$ is unimodular here. Commutation gives $g_0 e_i=\lambda_i e_i$ with $\lambda_i$ a unit and $\lambda_i^2=1$ by the transvection formula. The $e_i+e_j$ tests make all $\lambda_i$ equal. Removing the common scalar, a symplectic matrix fixing each $e_i$ is exactly $U(B)$ with $B$ symmetric. The $f_k$ tests force $B e_k=0$ for $k>2$ by the same image-line argument. Only the stated two-by-two block remains.

The definition of $W$ forgets the scalar and all other factors of the lift, so $g=W(g)$ lies in the image of this symmetric block. The map on this block into $G$ is a closed immersion: these are root coordinates in a positive unipotent subgroup, on which the central covering is an isomorphism. Apply (6) again to read its fixed point coordinates. Thus $g=d(t)$ uniquely. This proves the claimed scheme equality also in all central quotients and products.

### Multiplication

Translations by $d(t)$ give addition, and inversion gives negation. Conjugating by a quarter-turn on the second pair with $e_2\mapsto-f_2$, $f_2\mapsto e_2$ sends $d(s)$ to

$$
Y(s)=U(sE_{11})L(I+sE_{12}).
$$

Swapping the two basis pairs sends $d(t)$ to $Z(t)=U(0,t,t)$. These conjugate translations are available by (3). Their commutator evaluated at $1$ is

$$
[Y(s),Z(t)]=U(2st+s^2t,st,0).
$$

For a third wire $d(w)$ test commutation of $[Y(s),Z(t)]d(w)^{-1}$ with $\tau_{f_2}$ by its available translation. The symmetric block of the difference has second column $(st-w,0)^t$. Commutation holds exactly when this column is zero, by the transvection argument above. Thus $w=st$ with no additional choice of witnesses. The gate here tests a proposed output, and that output is forced uniquely.

## 5. Assembly and the small components

For any selected component of rank at least two, the constructions define the input wires by equations, compute addition and negation and define the graph of multiplication. Pin $d(0),d(1)$ and the finitely many required group constants. Replace the arithmetic gates in topological order in the circuit. All intermediate term values are forced, as are all ring outputs. Reusing a value only repeats a variable name. For the wire test itself we first calculate the word $W(g)$ from its proposed argument, then test equality and perform the remaining checks. No arbitrary decomposition of a group element is requested of the solution.

These calculations give a natural isomorphism of solution functors on commutative rings. Each wire $d$ is a closed immersion in the indicated root coordinates, and the inverse recovers the original scalar at each input. Equivalently the maps are regular over the integers, so this is an isomorphism of affine schemes. This proves Theorem A. In the hard range, integral group points have a computable presentation by affine coordinates. Enumerating them gives semidecidability. The [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), using four squares to replace natural witnesses by integers, gives many-one completeness by Theorem A.

Suppose instead that the root system is $A_1^s$ with $s\ge0$. Write $T$ for a split maximal torus, $F=T(\mathbb Z)$, a finite group of signs. Let $\varphi_i: \mathrm{SL}_2\to G$ be the rank-one maps from the simply connected covering of the derived group. For each simple root put $\epsilon_i(t)=\alpha_i(t)\in\{\pm1\}$. Conjugation by $t$ on the $i$th factor lifts to conjugation by $\operatorname{diag}(\epsilon_i(t),1)$, by the action on the opposite root groups. There is a surjection

$$
\rho:\mathrm{SL}_2(\mathbb Z)^s\rtimes F\longrightarrow G(\mathbb Z),\qquad
(g_1,\ldots,g_s,t)\longmapsto\Big(\prod_i\varphi_i(g_i)\Big)t .
\tag{8}
$$

To see surjectivity, project to the adjoint group $\mathrm{PGL}_2^s$. Each integral adjoint point has a representative in $\mathrm{GL}_2(\mathbb Z)$ since $\operatorname{Pic}(\mathbb Z)=0$. Write it as a determinant-one matrix times $\operatorname{diag}(\pm1,1)$. Remove the determinant-one factors by the $\varphi_i$. The point left in $G(\mathbb Z)$ projects into the adjoint torus and hence lies in $T(\mathbb Z)$, since the inverse image of that torus is $T$. This proves (8) without assuming surjectivity on integral points of an arbitrary central isogeny.

In the kernel of (8), the determinant signs $\epsilon_i(t)$ are all positive, since changing an integral representative by an integral scalar unit cannot change its determinant. The $g_i$ are then scalar signs. Thus the kernel is finite and can be enumerated by testing sign tuples. An integral constant can be lifted by enumeration using (8), once for each fixed pin.

Expand each core or pair equation into a group word required to be $1$. Guess the $F$-coordinates for all variable lifts and a kernel value for each word. The semidirect product embeds into $\mathrm{GL}_2(\mathbb Z)^s\times F$ by

$$
(g_i,t)\longmapsto\big((g_i\operatorname{diag}(\epsilon_i(t),1))_i,t\big).
$$

Its image is exactly the tuples satisfying the indicated determinant signs. Check the finite equations in $F$. The remaining problems are independent systems of group equations in $\mathrm{GL}_2(\mathbb Z)$ with prescribed determinant signs. The latter are recognizable constraints from a finite quotient. The group is virtually free, since its subgroup $\mathrm{SL}_2(\mathbb Z)$ has index two and is virtually free. The [Diekert–Elder algorithm for virtually free groups](https://arxiv.org/abs/1701.03297) decides the constrained systems in polynomial space in word encoding. With fixed pins, each word conversion has bounded overhead per input operation and the finite guesses use polynomial space. Taking the disjunction preserves PSPACE. The torus-only case is finite from the start. This proves Theorem B.

## 6. Consequences of uniqueness

### A smooth family with the finite counts of affine space

Take an integral polynomial $P=P(k,x)$ with $x$ an $m$-tuple and $k\in\mathbb N$, such that $\exists x\in\mathbb Z^m,\ P(k,x)=0$ is computably enumerable complete. In fact any computably enumerable set can be used here by the same Diophantine theorem. Introduce coordinates $s_1,\ldots,s_8,z,w,v$. Define

$$
Q=\sum_{i=1}^{8}s_i(s_i-1)+8P(k,x)^2(2z-1)^2,\qquad H=Q(Q+1).
$$

The hypersurface, with parameter $k$ fixed, is

$$
\boxed{\quad H^2v+H-w^2=0 .\quad}
\tag{9}
$$

Put $N=m+10$. We verify all assertions for (9) before translating it to a diagram.

**Integral points.** At an integral point $Q\ge0$. If $Q>0$, then $Q^2<H<(Q+1)^2$. On the other hand $w^2=H(1+Hv)$ and $\gcd(H,1+Hv)=1$. Each prime divisor of $H$ therefore occurs with even valuation, so $H$ is a square, impossible. Hence $Q=0$. Since $2z-1$ is nonzero on integers and all terms of $Q$ are nonnegative, this forces $P(k,x)=0$. Conversely any such zero extends by putting all eleven added variables equal to zero.

**Points after inverting any prime.** In fact fix any $x\in\mathbb Z^m$ and write $A=P(k,x)$. Over $\mathbb Z[1/2]$ put $z=1/2$ and set the other added coordinates to zero. For an odd prime $p$, take $h=p^b$ large and prescribe

$$
q=\frac{(h-h^{-1})^2}{4},\qquad
w=\frac{h^2-h^{-2}}{4},\qquad z=v=0 .
$$

Then $w^2=q(q+1)$ and $w\in\mathbb Z[1/p]$ since $4\mid h^4-1$. To attain $Q=q$ we need eight odd squares with sum

$$
8L=4h^2(q-8A^2)+8h^2=(h^2-1)^2-32h^2 A^2+8h^2 .
$$

This is a positive multiple of eight for sufficiently large $b$. Write $L-1=\sum_{j=1}^4 a_j^2$ by Lagrange's four-square theorem. The eight odd integers $t_i$ in the four pairs $2a_j\pm1$ have the required square sum. Set $s_i=(h+t_i)/(2h)\in\mathbb Z[1/p]$. Since $4h^2s_i(s_i-1)=t_i^2-h^2$, these choices give $Q=q$ as claimed.

Any proper overring of $\mathbb Z$ in $\mathbb Q$ contains $1/p$ for some prime $p$, by Bézout applied to a nonintegral fraction in lowest terms. The opens $D(2),D(3)$ already cover the base, and for a point over $\mathbb Z_p$ we may invert any prime other than $p$. In particular even testing solvability over all the semilocalizations at finite sets of primes cannot distinguish the instances.

For a tuple $x$ in such an overring the same construction works. If $2$ is invertible use $z=1/2$ as before. Otherwise choose $h$ arbitrarily large among positive odd integer units of the overring clearing the denominator of $A=P(k,x)$. Such units exist by the same Bézout argument, multiplying a denominator by arbitrarily large powers of an inverted odd prime. The displayed formula for $8L$ is still a positive multiple of eight because $hA$ is integral. This gives surjectivity on all such tuples.

**Smoothness.** Where $H\ne0$ on a geometric fibre, the derivative with respect to $v$ is nonzero. At $H=0$ the differential of the left side of (9) is $dH$ since $w=0$, and $dH=(2Q+1)dQ$ with $Q=0$ or $-1$. In characteristic two $Q_{s_1}=1$. In other characteristics a common zero of all $Q_{s_i}$ and $Q_z$ would have all $s_i=1/2$ and $P^2(2z-1)=0$, hence $Q=-2$, different from both required values. The relative Jacobian criterion gives smoothness everywhere of relative dimension $N$.

**Geometric fibres.** Over any algebraically closed field the polynomial $H$ is nonzero, as one sees from its leading coefficient in $s_1$. As a polynomial in $v$, (9) has coprime coefficients $H^2$ and $H-w^2$, since $w$ is an independent variable. Primitivity and degree one over the fraction field prove irreducibility in the polynomial ring. On the nonempty open $H\ne0$ the variable $v$ is uniquely given by a rational expression. This open is isomorphic over the residue field to the corresponding principal open of affine $N$-space. In particular the fibres are geometrically integral and rational.

**Relative class.** Let $B=\mathbb A^{m+9}_{\mathbb Z}$ be the space of $x,s_1,\ldots,s_8,z$, and $D\subset B$ the reduced closed locus $H=0$. Over $B\setminus D$ equation (9) gives a product with the affine $w$-line. Over $D$ the scheme-theoretic inverse image has equation $w^2=0$ with $v$ free. Its **reduction** is the product of $D$ and the affine $v$-line. The cut-and-paste relation in the Grothendieck ring of reduced separated schemes of finite type over $\mathbb Z$ thus gives

$$
[X_k]=[B\setminus D]\mathbb L+[D]\mathbb L=\mathbb L^{m+10}.
$$

The same calculation holds relative to $B$ with its relative affine line. This statement does not identify the unreduced inverse image with a line. It also does not by itself imply any count over a nonreduced ring.

**Finite rings.** Over $\mathbf F_q$ each point of $B$ has exactly $q$ preimages, whether $H=0$ or not. Thus the zeta series of the fibre over $\mathbf F_q$ is

$$
\exp\left(\sum_{j\ge1}q^{jN}t^j/j\right)=(1-q^N t)^{-1}.
$$

For a finite local ring $A$ with maximal ideal $\mathfrak m$, lift from $A/\mathfrak m^j$ to $A/\mathfrak m^{j+1}$ for $j\ge1$. At each point arbitrarily lift all coordinates. The correction equation on $\mathfrak m^j/\mathfrak m^{j+1}$ is affine linear, since the ideal is square zero, with at least one invertible coefficient by smoothness on the residue field. There are exactly $|\mathfrak m^j/\mathfrak m^{j+1}|^N$ solutions. Multiplying over $j$ gives $|A|^N$, since the maximal ideal is nilpotent. Finite commutative rings are finite products of such rings and points respect products. This proves the finite-ring assertion separately from the class calculation.

The Jacobian calculation uses derivatives only in the eleven added coordinates, proving smoothness over the whole $x$-space. Fixing the tuple $x$ throughout the field count and the successive lifts replaces $N$ by ten. Thus the relative assertions hold as well.

Theorem A transports (9) with no change to any of these conclusions. The parameter uses one extra varying pin $d(k)$ if a fixed diagram shape is wanted. With fixed pins build that wire by binary doubling and addition. This proves Theorem C. The hypersurface and the circuit have fixed shape for a fixed polynomial with variable parameter. Their integral decision degree can therefore be prescribed as any computably enumerable many-one degree, using the corresponding polynomial in place of the complete example.

### Bilinear equations, finite rings and counting

For any fixed integral bilinear map $B$, each Manin row

$$
\sum_{i,j}a_{ij}B(x_i,y_j)=c
$$

expands coordinatewise using just addition, multiplication and the structure constants. Theorem A transports the **entire** system, including any shared variables or prescribed values, with unique extension. This direction needs no assumption about the decidability of the starting bilinear problem. Conversely a scalar bilinear language with pins can impose equality between a left scalar $x_L$ and a right scalar $x_R$ by $x_L1_R=1_L x_R$, and then imposes the arithmetic gates by sums of products. The coordinate ring of a fixed affine group scheme and its group law have finite polynomial presentations, so this also represents the original core diagrams by scalar bilinear rows.

For any fixed nonzero finite commutative ring $A$ on the hard side of Theorem B, solvability over $G(A)$ is NP-complete. Exact counting is #P-complete under polynomial-time Turing reductions and under parsimonious reductions if $A$ is local. To see this, require $x^2=x$ on each Boolean input of a circuit and implement AND and NOT by $xy$ and $1-x$, requiring the final output to be 1. In a local ring one of $x,1-x$ must be a unit, so the idempotents are exactly 0 and 1. The circuit has precisely one extension per satisfying Boolean input. In a product of $h$ nonzero finite local rings, a circuit with $b$ satisfying inputs gives exactly $b^h$ solutions by the product property. Taking the exact integer $h$th root recovers $b$ in polynomial bit time. Membership follows by guessing elements of the fixed finite group with one canonical encoding per element and verifying the diagram. This argument uses the usual completeness of Boolean circuit satisfiability and of counting satisfying inputs.

### Shift corollary

Let a finite template of polynomial equalities on scalar tracks be applied at all translates by $\mathbb Z$ or $\mathbb Z^j$, allowing a fixed finite offset set, constants and finitely many additional markings. Use separate copies of the arithmetic circuits at the translates and identify each input with its designated wire at the requested offset. Each copy has a bounded number of auxiliaries, and every arithmetic input wire is tested locally. This gives a fixed finite template of core gates on group-valued tracks, with only the original scalar markings translated to $d$-markings. In particular a prescribed raw scalar track $x$ is available as the track $d(x)$, without any choice of representatives. If the constants at markings vary, one can use the corresponding group pins. Equality constraints duplicate tracks without introducing further choices.

For any ring of scalars the maps between solution spaces in both directions have finite coordinate dependence, with the same rule at every unmarked translate. Thus they are inverse homeomorphisms for the product of discrete topologies. They commute with projection to any designated set of tracks after the coordinate change $d$ there. With computable coefficients and group operations and computable wire inverse, as over $\mathbb Z$, they are computable in both directions and preserve individual Turing degrees. The diagrams over a finite set of translated constraints also give isomorphic schemes, taking auxiliaries only for the included constraints. Consequently surjectivity of projection onto the designated wire space and existence of continuous, Borel or computable sections transfer by conjugating with these same homeomorphisms. The target of a scalar projection is its wire space, not the space of all arbitrary group coordinates.

### Examples

The dichotomy includes $\mathrm{PGL}_3$, $\mathrm{Sp}_4$, its adjoint form, split $G_2$ and split $E_8$ on the universal side. The same holds for a split group with one such factor and arbitrarily many central or rank-one directions. In contrast $\mathrm{GL}_2$ and products of copies of $\mathrm{SL}_2$ with a split torus satisfy the small-component hypothesis. Thus neither absence of a center nor high total rank is the criterion. No step uses an announced arithmetic conjecture.
