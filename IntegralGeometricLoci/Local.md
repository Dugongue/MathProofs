# Strong approximation at every finite place with undecidable integral attainment

Fix an integer $r\ge 2$ and a computably enumerable complete set $E\subset\mathbb N$. There is a smooth affine hypersurface family $\mathcal X\to\mathbb A^1_{\mathbb Z}$ with geometrically integral rational fibres and the following properties. Write $\mathcal X_e$ for its integral fibre at an integer parameter and $X_e$ for its generic fibre over $\mathbb Q$.

1. For $e\ge0$, $\mathcal X_e(\mathbb Z)\ne\varnothing$ if and only if $e\in E$.
2. The family has a section over the parameter line after extending scalars to **any** subring of $\mathbb Q$ strictly containing $\mathbb Z$.
3. For every integer $e$, every number field $K$ and every finite set $S$ of places of $K$, $X_e$ has strong approximation off $S$ exactly when $S$ contains a finite or complex place. Here this means density of $X_e(K)$ in the restricted product of the $X_e(K_v)$ over $v\notin S$, using integral points at almost all finite places.
4. The space $X_e(\mathbb C)$ is $(2r-2)$-connected. The geometric étale fundamental group is trivial and the cohomological Brauer group over any number field $K$ consists precisely of the classes from $K$. Even the étale Brauer–Manin condition on the generic fibre removes no adelic points.
5. The same schemes are the normalized full-subrank certificates for one fixed-format integer tensor with **one varying entry**. Its integral subrank takes two consecutive values according to membership in $E$.

For example, fix a modulus $m$, any solution modulo $m$, a prime $p\nmid m$ and a nonempty open subset of $X_e(\mathbb R)$. There is a solution over $\mathbb Z[1/p]$ reducing to the prescribed solution and lying in the chosen real open. This holds for every input, even when no integral point exists. Indeed smoothness lifts the residue solution at the primes dividing $m$, and assertion 3 with $S=\{p\}$ then applies. The constraint on denominators outside $S$ is essential here.

**Relation to earlier work.** [Ganz, Smooth Quartics with Arbitrary Integral Images](https://hexagonmath.org/2612.06331v1) already gives strong approximation at finite and complex places, failure on omitting a real place, and descent results for another family. Here the extra feature is simultaneous control of arbitrarily many low homotopy groups, an exact shift of the remaining reduced homology, and recovery of all odd-prime local zeta functions of the input hypersurface from the smooth output. These properties pass to one-entry normalized tensor witnesses. The present equation has no degree-four requirement.

## 1. The family

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.1070/IM1971v005n01ABEH001004) choose $P(e,x)$ with integer coefficients such that solvability of $P(e,x)=0$ in integers represents $E$, using sums of four squares for nonnegative variables. Put
$$
 D=v(v+1)+\sum_{j=1}^4 b_j^2+(2w-1)^2,\qquad
 A=P(e,x)D,\qquad W=(2y-1)A.
$$
Use the equation
$$
 \mathcal X: \qquad t(t+1)+\sum_{j=1}^{2r}u_j^2+W^2=0. \tag{1}
$$
Over the integers $D>0$, $2y-1\ne0$ and all terms in (1) are nonnegative. Hence $P(e,x)=0$ is necessary and suffices by taking $t=u_j=0$.

Projection onto the base coordinates $(e,x,v,b,w)$ is smooth. In characteristic two the $t$ derivative is one. Otherwise a common zero of the $t,u$ derivatives on (1) would have $t=-1/2$, $u=0$ and $W^2=1/4$, giving nonzero $y$ derivative $4WA$. In characteristic two the change $t'=t+\sum u_j$ gives $t=(t')^2+W^2$. Take $t',u_1,\ldots,u_{2r-1}$ free with the base coordinates and $y$, then solve the defining change for $u_{2r}$. This gives affine space. In odd characteristic, if $A$ is identically zero on the base at the chosen parameter, one has a product of affine space with a smooth affine quadric. Otherwise on $A\ne0$ use $W$ instead of $y$. Again there is a product with a smooth affine quadric, and the open is schematically dense after every field extension by monicity in $t$. In each case the quadric has geometrically irreducible homogenization of rank at least three and is rational by projection from the origin. This proves the fibre claims.

## 2. Moving the allowed denominators

We use the classical theorem on strong approximation for affine quadrics in [Colliot-Thélène and Xu, Proposition 3.2](https://arxiv.org/abs/1112.2991). For a nondegenerate quadratic form in at least four variables over a number field, a nonzero level with a rational point has strong approximation off any finite set containing a place of isotropy. All forms used below are sums of at least five squares after an invertible change of coordinates. These are isotropic at every complex and finite place. For an elementary verification at odd residue characteristic, two squares represent $-1$ in the residue field by intersecting the set of squares with its translate reflected about $-1/2$. Lift a nonsingular solution. Over $\mathbb Q_2$, $-7$ is a square since it is $1$ modulo $8$, and $-7+2^2+1^2+1^2+1^2=0$. This suffices for all dyadic extensions.

First take $D=0$. Multiplying by four and completing the square gives a sum of six squares equal to one, with a rational point at $w=1/2$, $v=b=0$. At odd finite places this is integral in the original coordinates. At dyadic places take $w=0$, $b_1=1$, the other $b_j=0$, and solve $v(v+1)+2=0$ by Hensel lifting from zero modulo two. Thus strong approximation off any single finite place gives a point integral at all other finite places. In particular for each rational prime $p$ there are constants in $\mathbb Z[1/p]$ with $D=0$. Taking $t=u=0$ and $x=y=0$ supplies the claimed section independently of $e$. Every strict overring inside $\mathbb Q$ contains such a localization by Bézout's identity.

Now fix $e$ and project (1) onto $B=\mathbb A^{\dim(x)+6}_K$ with coordinates $(x,v,b,w)$, writing $\dim(x)$ for the number of variables in $x$. Every fibre over a $K$-point has a point with $y=1/2$, $t=u=0$. If $A\ne0$ the equation in the fibre is
$$
 (2t+1)^2+\sum_j(2u_j)^2+\big(2A(2y-1)\big)^2=1.
$$
If $A=0$ omit the last square and keep $y$ as a free variable. Hence all these fibres have strong approximation off $S$ as soon as $S$ contains a finite or complex place, using also additive strong approximation for affine space.

Here is the passage to the total space. In a nonempty basic open off $S$, retain the prescribed local opens at a finite set $T$ disjoint from $S$, enlarged to include all remaining archimedean and dyadic places. Elsewhere require integrality. Smoothness of the projection implies that the images of these local opens are open by the local implicit function theorem. Choose a $K$-point of $B$ in the images at $T$ and integral outside $S\cup T$, using additive strong approximation. Its fibre meets all the prescribed opens. At every other place outside $S\cup T$ the point $y=1/2$, $t=u=0$ is integral. Strong approximation on the fibre completes the proof of density. A change of coordinates over $K$ in this argument preserves the restricted product topology since it and its inverse are integral away from finitely many places.

Conversely suppose $S$ contains only real places, possibly none. Require integrality at every finite place and $|t|<1$ at all complex places. At one place above three further require $0<|t|_v<1$. This open is nonempty. At that place take $y=1/2$, $u_1=3$, all other $u_j=0$, and lift the root near zero of $t(t+1)+9=0$. At other finite places use the integral local solutions from the sections above, choosing a denominator prime different from the residue characteristic. At archimedean places take $y=1/2$, $t=u=0$. But any global point satisfying these conditions would have nonzero algebraic integer $t$ of norm divisible by three. At every real embedding, even at the omitted places, equation (1) forces $-1\le t\le0$. The absolute norm would be at most one, a contradiction.

## 3. Connectivity and arithmetic tests

Over $\mathbb C$ pair up the $u$ coordinates by $a_j=u_{2j-1}+i u_{2j}$, $c_j=u_{2j-1}-i u_{2j}$. Equation (1) becomes
$$
 \sum_{j=1}^r a_jc_j=-t(t+1)-W^2.
$$
Where $a\ne0$, projection forgetting $c$ is an affine bundle over the product of $\mathbb C^r\setminus0$ with affine space. Its total space has the homotopy type of $S^{2r-1}$. For instance use the continuous section with $c$ equal to the right side times $\overline a/\|a\|^2$ and contract each fibre linearly. The omitted locus $a=0$ is smooth of complex codimension $r$. The remaining equation $t(t+1)+W^2=0$ is smooth by the same $t,y$ derivative argument as before, and $c$ is free. By transversality to this submanifold of real codimension $2r$, every map from a sphere of dimension at most $2r-2$ can be deformed off it and then contracted. Connectedness also follows from smoothness and geometric integrality. For a broader setting for such hypersurfaces see [Asok, Dubouloz and Østvær, Geometric models for algebraic suspensions](https://arxiv.org/abs/2112.08241).

For any finite discrete Galois module $M$ over a number field $K$, pullback gives
$$
 H^j(K,M)\ \simeq\ H^j_{\mathrm{\acute et}}(X_{e,K},M)
 \qquad (0\le j\le 2r-2).
$$
Indeed comparison with singular cohomology and invariance under algebraically closed extensions give geometric vanishing in the indicated positive degrees. The Hochschild–Serre spectral sequence then has only the base row in these total degrees, with no possible incoming differentials to it. Geometric simple connectedness in the étale sense follows by comparison of finite covers. See [Milne, Lectures on Étale Cohomology](https://jmilne.org/math/CourseNotes/LEC210.pdf) for the comparison and cohomological tools.

Take $M=\mu_n$. The Kummer sequence surjects from degree two onto the $n$-torsion of the cohomological Brauer group. Thus every such class is constant, and the rational point splits pullback. We use the torsion convention for the Brauer group. By reciprocity every adelic point is orthogonal to this group. Furthermore every torsor under a finite étale $K$-group comes from the base by the exact sequence of fundamental groups. Twisting by its base torsor gives a section, so every adelic point lifts to a point on the twist orthogonal to its Brauer group by functoriality. This proves the étale Brauer–Manin assertion. In particular one may impose all finite integrality conditions on these adelic points and still obtain a nonempty set on every fibre.

## 4. Exact homology shift and recovery of local counts

These statements apply to any integer polynomial $P(e,x)$ in the construction. In particular the input may be a single arbitrary affine hypersurface equation independent of $e$.

Write $Z$ for the complex hypersurface $t(t+1)+W^2=0$ in $(x,v,b,w,y,t)$ at fixed $e$. Then
$$
 \widetilde H_j(X_e(\mathbb C),\mathbb Z)
 \simeq\widetilde H_{j-2r}(Z,\mathbb Z)
$$
with negative groups read as zero. Indeed the complement of the open $U$ given by $a\ne0$ is $Z\times\mathbb C^r$. Its oriented real normal bundle has rank $2r$. Tubular excision and the Thom isomorphism identify $H_j(X_e(\mathbb C),U)$ with $H_{j-2r}(Z)$. In degree $2r$ the boundary to $H_{2r-1}(U)=\mathbb Z$ sends each component generator to the same generator. A normal disk is obtained by fixing a point of $Z$, setting $c=0$ and varying $a$ in a small ball. Its boundary projects with degree one onto the sphere in the $a$ coordinates. The long exact sequence gives the formula.

If $P(e,x)$ is nonzero as a polynomial over $\mathbb C$, $Z$ is connected. Indeed on $A\ne0$ it is a product with the irreducible affine conic $t(t+1)+W^2=0$, and this open is dense by monicity. Thus $X_e(\mathbb C)$ is even $2r$-connected by Hurewicz. This stronger conclusion can be imposed at every integer parameter by using $P(e,x)^2+s^2$ with one new variable $s$ in place of $P$. The replacement preserves integral solvability. For the following count identity one uses the actual chosen polynomial, without this replacement if one wants the original point counts.

Let $q$ be an odd prime power, $\epsilon$ the quadratic character of $-1$ in $\mathbb F_q$, $d$ the length of $x$, $N=d+6$, and
$$
 L=\#\{x:P(e,x)=0\},\quad B_0=\#\{(x,v,b,w):A=0\},
 \quad Z_0=\#\{(x,v,b,w,y,t):t(t+1)+W^2=0\}
$$
over $\mathbb F_q$. Then
$$
\begin{aligned}
 q^N-B_0&=(q^d-L)(q^6-q^5+\epsilon^3 q^2),\\
 Z_0&=(q-\epsilon)q^N+(q+\epsilon)B_0,\\
 \#\mathcal X_e(\mathbb F_q)
 &= q^{N+2r+1}+\epsilon^r q^{r-1}(q Z_0-q^{N+2}).
\end{aligned}
$$
All three steps are invertible over the rationals. Thus the point counts of the smooth family recover the entire local zeta function of the input at each odd prime, by applying the identities to all its residue field extensions.

To check these counts, a pair of squares represents any nonzero value in $q-\epsilon$ ways, by the split product or the norm from the quadratic extension. The zero value has $q+(q-1)\epsilon$ representations. Convolving gives the number of ways to represent $s$ by $2h$ squares as
$$
 q^{2h-1}+\epsilon^h q^{h-1}(q\,\mathbf 1_{s=0}-1).
$$
Indeed the function $q\,\mathbf 1_{s=0}-1$ has sum zero and convolution square equal to $q$ times itself. The six-square equation for $D=0$ gives the first identity by separating the independent variables. For the second, $A=0$ gives two choices for $t$ with $y$ free. Otherwise completing the square gives two squares representing one. The last identity sums over the $2r$ remaining squares. In characteristic two the fibres are affine spaces, so the count alone loses the input there.

## 5. A single entry in the subrank problem

We give the translation explicitly to distinguish integral linear restriction from tensor isomorphism. This uses the slice construction from the full-subrank certificate theorem and the method of [Ganz, Universal computation in tensor rank and subrank over subrings of the rationals](https://hexagonmath.org/2612.03148v1).

Give (1) a presentation $f_\ell(s)=0$ of degree at most two by introducing variables for successive products. Include one variable $s_1$ with equation $s_1-e=0$, and use $s_1$ in place of $e$ everywhere else. These auxiliary variables are uniquely determined over every ring, so this preserves the whole scheme. Let $I$ consist of two indices $i,\bar i$ per variable and one index $z_\ell$ per equation. Use matrix positions $0,I$ and one additional position $h_j$ per $j\in I$. Write $n=1+2|I|$.

The tensor's third slices parametrize matrices with symmetric central block $M$ on $0,I$ and free outer entries at $(h_j,j),(j,h_j)$, all other outer entries zero. On $M$ impose
$$
 M_{0\bar i}=-M_{0i},\quad M_{\bar i\bar i}=-M_{ii}-2M_{i\bar i},
 \qquad M_{0z_\ell}=0,\quad M_{z_\ell z_\ell}=-f_\ell[M],
$$
where the bracket substitutes $M_{00},M_{0i},M_{ij}$ for $1,s_i,s_i s_j$. Use the free upper triangular central entries and the free outer entries as parameters. The pivots are distinct and unused on right sides, so this parametrization is split injective. The parameter $e$ occurs in exactly one coefficient, the coefficient of $M_{00}$ in the pivot for $s_1-e=0$.

A restriction to the unit diagonal of width $n$ amounts to $n$ matrices $a_j b_j^{\mathsf T}$ in this slice space with both lists bases. Indeed the two square mode maps in a restriction must be invertible, since the target matrices $E_{jj}$ together provide right inverses. Taking inverse columns gives the asserted pairs and conversely, with third-mode coefficients recovered uniquely from the free entries.

Over a local ring select a unit determinant term in each basis, marking one entry in each column. Give positions $h_j,0,I$ weights $2,1,0$ respectively. The two marks for each matrix have total weight at most two by support. All attain equality since the sums over the two bases total $2n$. Rescale each column on each side to make its mark one.

* Marks $0,0$ force all outer coordinates to vanish by support. Central symmetry equates the two vectors. The pivot equations give entries $1,s_i,-s_i,0$ in groups $0,i,\bar i,z_\ell$ and impose exactly $f_\ell(s)=0$.
* Marks $h_j,j$ force the right vector to be the $j$th coordinate vector. The left vector can only have one additional coordinate at $j$ by support and symmetry. This too vanishes since a central matrix supported only at $(j,j)$ must be zero by its corresponding diagonal constraint. The transposed case is identical.

All outer pairs occur once and exactly one pair has marks $0,0$. Conversely these pairs give bases for every solution, by triangularity after ordering. The marks are intrinsic since in either vector the marked coordinate is the unique nonzero position of highest weight. This description glues. Indeed the unit determinant choices hold on an open cover, where uniqueness makes the orderings and rescalings agree on overlaps. Thus after removing the simultaneous permutations and the independent column rescalings, the full certificate scheme is exactly $\mathcal X_e$. Without normalization one gets its product with the permutation and rescaling group, so the connectivity assertion is specifically for the normalized scheme.

The outer pairs alone give a restriction of width $n-1$ by discarding position zero and permuting the remaining coordinates. Therefore integral subrank equals $n$ on $E$ and $n-1$ otherwise for nonnegative $e$. The congruence lifting statement applies to the normalized witnesses in the fixed tensor format. No claim about deciding ordinary tensor rank or tensor isomorphism is required.
