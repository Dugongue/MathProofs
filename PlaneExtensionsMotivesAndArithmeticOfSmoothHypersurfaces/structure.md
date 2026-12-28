# Chow motives, finite monodromy and varieties of lines in the four-column family

## Results and conventions

Let $k$ have characteristic $p>0$, let $m\ge 4$, put $D=m-1$, and write $Z,Y$ for columns of length $m$. For any form $R$ of degree $p+1$ over $k$ set

$$
 X_R=V\left(R(Z)+(Z^{[p]})^tY-Z^tY^{[p]}\right)
                   \subset\mathbf P^{2m-1}_k .
 \tag{1}
$$

Brackets on an exponent denote entrywise powers. These varieties are smooth of dimension $2D$ since the $Y$ derivatives force $Z=0$ at an affine critical point and the $Z$ derivatives then force $Y=0$. They are geometrically integral by projective intersection and are Fano if $2m>p+1$. The [four-column examples](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md) have $m=2n$ and

$$
  Z=(x,u),\qquad R_P(Z)=P(x)+(x^{[p]})^t u .
  \tag{2}
$$

**Main results.** We use Chow motives with coefficients $\Lambda=\mathbb Z[1/p]$. The modified Grothendieck ring identifies universally homeomorphic varieties, as in [Nicaise and Sebag, Section 3](https://arxiv.org/pdf/0912.4887#page=3).

1. The Chow motive of (1) is a direct sum of Tate motives and a single twist of a summand of the motive of a finite étale scheme. Explicit linear spaces give the correspondences. This works over arbitrary $k$ of characteristic $p$.
2. Over a finite field the first two extension counts suffice to classify the motives at fixed $m,p$, even as algebra objects with the hyperplane class and trace. They also classify the classes of (1) in the modified Grothendieck ring. For (2) with all coefficients in $\mathbb F_p$ all these invariants are independent of $P$.
3. For the universal family (2) as $P$ varies, the geometric monodromy on middle $\ell$-adic cohomology, $\ell\ne p$, is elementary abelian of rank $2\binom{n+p}{p+1}-n^2$. Thus constancy of the individual motives on prime-field parameters coexists with substantial variation of the family.
4. For the binary cubics (2) the smooth varieties of lines themselves have the same Chow motive over $\mathbb F_2$ with coefficients $\mathbb Z[1/2]$ and the same class in the modified Grothendieck ring, with no inversion of the Lefschetz class in that ring. In particular the entire line-count sequence is fixed. Compare the [variation in counts of higher curves](../UniversalIncidenceOnSmoothFanoHypersurfaces/matrix.md).

The motivic statements below use explicit cycles. Equality of point counts by itself would supply neither the correspondences nor the assertions about multiplication. The distinction between the ordinary and modified Grothendieck rings remains essential.

## 1. Projection and the exceptional finite cover

Write $V=\mathbf P(Y)\subset X_R$. Projection away from $V$ maps $X_R\setminus V$ to $\mathbf P^D$ with coordinates $[Z]$. Let $E$ be the finite étale subscheme fixed by the coordinatewise $p^2$-power map of this projective space. Its geometric points are $\mathbf P^D(\mathbb F_{p^2})$. Use the first nonzero coordinate equal to one on each component of $E$. Put

$$
         \pi:I_R\longrightarrow E,\qquad c^p-c=R(Z).
 \tag{3}
$$

This is a finite étale cover of degree $p$. Over $E$ the equation in the chart with $Z$ normalized is exactly (3) for $c=(Z^{[p]})^tY$. Indeed $Z^{[p^2]}=Z$. The corresponding locally closed subset of $X_R$ is an affine $D$-space bundle over $I_R$. The closures of the individual geometric fibers are linear $D$-planes

$$
          A_{Z,c}=\{[\lambda Z:Y] \mid (Z^{[p]})^tY=c\lambda\}.
 \tag{4}
$$

The family of these planes is defined over $I_R$. For any geometric $Z\in E$ there is a Chow identity with $h$ the hyperplane class,

$$
                   [V]+\sum_c [A_{Z,c}]=h^D .
 \tag{5}
$$

Intersect with the linear space where the first column lies in the line spanned by $Z$. The restricted equation is $\lambda$ times the product of the $p$ distinct linear factors in (4), up to sign. This works relatively over $E$.

Over $U=\mathbf P^D\setminus E$ make the finite flat radicial base change $Z=W^{[p]}$ of degree $p^D$ from another copy of $U$. Normalize one coordinate of $W$ to one. The pulled-back hypersurface is an affine $D$-space fibration, Zariski locally trivial, given by

$$
              W^tY=t,\qquad (W^{[p^2]})^tY=t^p-R(W^{[p]}) .
 \tag{6}
$$

Indeed the two rows are independent, so one may take $t$ and $m-2$ entries of $Y$ as free coordinates on each minor chart. The inverse formulas are regular there.

With $\mathbb L$ the affine line class we obtain in the modified Grothendieck ring

$$
 [X_R]=[\mathbf P^D]+\mathbb L^D\big([\mathbf P^D]-[E]+[I_R]\big)
       =[\mathbf P^{2D}]+\mathbb L^D(1+[I_R]-[E]).
 \tag{7}
$$

Here (6) gives a partition into affine-space products after the indicated universal homeomorphism. This proves a cut-and-paste description up to those homeomorphisms. Claiming the ordinary class formula would require a further argument.

## 2. The Chow motive, including its pairing

Write $\mathbf L$ for the Lefschetz motive and $M(-)$ for the Chow motive. On $M(I_R)$ set

$$
          e=1-p^{-1}\pi^*\pi_* .
$$

This is self-adjoint and idempotent since $\pi_*\pi^*=p$. Use $\operatorname{Aug}(I_R/E)$ for its image. We claim

$$
 M(X_R)\simeq
 \left(\bigoplus_{j=0}^{2D}\mathbf L^j\right)
 \oplus\mathbf L^D
 \oplus\big(\operatorname{Aug}(I_R/E)\otimes\mathbf L^D\big).
 \tag{8}
$$

In particular over a splitting field the motive is Tate. We use the standard localization, homotopy invariance, projective bundle and excess intersection formulas for Chow groups (Fulton, *Intersection Theory*, Chapters 1, 3, 6 and 8), and the correspondence formalism in [the Stacks Project, Chow motives](https://stacks.math.columbia.edu/tag/0FG9), with the coefficient ring specified above.

**Generators with a test factor.** For every smooth projective $T/k$ use the following correspondences to generate $\mathrm{CH}^*(T\times X_R;\Lambda)$.

* The classes $h^a$ and $h^a[V]$ for $0\le a\le D$, multiplied by arbitrary classes from $T$.
* The family (4), applied to classes in $e\,\mathrm{CH}^*(T\times I_R;\Lambda)$ by pullback to the plane bundle and pushforward into $T\times X_R$.

To prove generation, restrict first to the inverse image of $U$, with $T$ carried along throughout. After the base change in (6) every Chow class comes from $T\times U$ by flat pullback. In fact this surjectivity for a Zariski locally trivial affine-space fibration follows by trivializing over an open set and using localization and induction on the complementary closed set. Flat pullback commutes with proper pushforward in the resulting squares. The projective bundle formula and localization show that powers of the base hyperplane class with coefficients from $T$ suffice. The pullback of $h$ to (6) equals $p$ times that base hyperplane class, since on the original open $h$ is the class from the projection. Push down and divide by $p^D$ to obtain the first list on the open.

Over $E$ the affine-space bundle gives the classes from $T\times I_R$, which lift by the closures (4). Their averaged component $p^{-1}\pi^*\pi_*$ contributes only classes from the first list, by (5) and pushforward from $T\times E$. Finally the part supported on $T\times V$ is generated by the projective bundle formula. This proves the assertion, also when the ground field is imperfect.

**Duality.** Over a splitting field, two of the indicated $D$-planes meeting in a linear space of dimension $j$, allowing self-intersection $j=D$, have intersection number

$$
         I_j=[H^j]\frac{(1+H)^{j+1}}{1+(p+1)H}
             =\frac{1-(-p)^{j+1}}{p+1}.
$$

Indeed the intersection is clean, and the excess bundle on the intersection has total Chern class given by the displayed quotient, by the tangent sequences. For the two middle generators $h^D,[V]$ the intersection matrix and determinant are

$$
           \begin{pmatrix}p+1&1\\1&I_D\end{pmatrix},
           \qquad -(-p)^{D+1}.
$$

The two planes in (4) with distinct $Z$ meet in dimension $D-2$. For the same $Z$ but distinct $c$ they meet in dimension $D-1$. Every one meets $V$ in dimension $D-1$ and has degree one. Hence the augmented part is orthogonal to both middle generators and has pairing $I_D-I_{D-1}=(-p)^D$ times its ordinary coordinate pairing. These identities descend as identities of correspondences between finite étale schemes because the cycle maps on such schemes to a splitting field are injective. Outside the middle the powers $h^a$ for $a<D$ are dual to $h^{D-a}[V]$.

The pairing thus gives an inverse on the left to the proposed correspondence (8) over $\Lambda$. Surjectivity with $T=X_R$ gives an inverse on the right by expressing the diagonal, proving (8). No division by the size of a splitting field or by $p+1$ is needed.

**Multiplication.** An isomorphism of the covers (3), allowing an automorphism of $E$, identifies (8) for the two inputs as algebra objects, preserving $h$ and integration. To check this it suffices to split the covers. Indeed scalar extension on maps between the resulting summands of twists of finite étale motives is injective, including on maps out of tensor products. On the split Chow groups all products of middle classes are given by the pairing. Multiplication by $h$ kills the augmented part, because $h[A_{Z,c}]$ is the class of a hyperplane of $V$ by cutting with $\lambda=0$. Above the middle $h^{D+j}=(p+1)h^j[V]$ for $1\le j\le D$ by pairing with the complementary power of $h$. Together with degree considerations these rules determine the ring. The Chern classes of the tangent bundle are also preserved by its normal sequence.

In particular for any product of these varieties over a finite field, and every $\ell\ne p$, the cycle class map in each codimension $i$ gives an isomorphism

$$
 \mathrm{CH}^i(\textstyle\prod X_R)\otimes\mathbb Z_\ell
 \ \simeq\
 H^{2i}_{\mathrm{\acute et}}\big((\textstyle\prod X_R)_{\bar k},
              \mathbb Z_\ell(i)\big)^{\operatorname{Gal}(\bar k/k)} .
$$

This follows from (8) by tensoring. For finite étale summands the map simply sends closed points to sums over Galois orbits and split projectors commute with taking invariants. The geometric odd cohomology vanishes. These integral assertions away from $p$ include all powers, without an appeal to a general Tate conjecture.

## 3. Finite-field classification

Let $k=\mathbb F_q$ with $q$ a power of $p$. At fixed $m,p,q$ the following conditions on two inputs are equivalent.

* Their point counts agree over $k$ and $\mathbb F_{q^2}$.
* Their covers (3) are isomorphic over some $k$-automorphism of $E$.
* Their classes agree in the modified Grothendieck ring.
* Their Chow motives over $k$ with coefficients $\Lambda$ are isomorphic.
* Their Chow motives as in (8) are isomorphic compatibly with the multiplication, unit, trace and hyperplane class.

In fact (7) recovers the first two point counts of $I_R$. The components of $E$ have degrees one and two only. Over each residue field the cover is either split or a field of degree $p$, since Frobenius translates the roots by a constant of $\mathbb F_p$. The first count determines the number of split degree-one components. The second determines the contribution of the degree-two components after subtracting that of all degree-one components, including the nonsplit ones when $p=2$. This determines the cover up to permutations of isomorphic components. Equations (7), (8) and the pairing give the forward implications. Conversely the modified class recovers the counts by the point-count measures. The motive does so by the étale realization and the Grothendieck–Lefschetz trace formula.

**Common class for (2).** For $P$ over $\mathbb F_p$ the first two counts of the cover are independent of $P$. Over $K=\mathbb F_p,\mathbb F_{p^2}$ normalize a nonzero $x$ by one pivot equal to one. As $u$ varies, $R_P(x,u)$ takes every value of $K$ equally often. When $x=0$ it is zero. This proves the claim by (3), including independence over every finite base extension of the prime field. In particular (8) with its multiplication holds in common for all these examples. For general coefficients over larger finite fields one should use the actual cover test.

More precisely the two $X_R$ in the classification admit finite stratifications with corresponding strata isomorphic after finite universal homeomorphisms. Use $V$, the affine bundles over the matched covers, and a common partition of the $W$ charts in (6) trivializing both fibrations. Here the qualification on the morphisms is part of the conclusion. The argument supplies no square-zero class, zero divisor, or inequality of ordinary Grothendieck classes.

## 4. Monodromy of the full coefficient family

Now let the coefficient vector of $P$ in (2) vary in affine space $\mathcal B$ over $\mathbb F_p$. There are $M=\binom{n+p}{p+1}$ coordinates. Fix $\ell\ne p$. For the smooth proper family $f: \mathcal X\to\mathcal B$ the geometric monodromy image on $R^{2D}f_*\mathbb Q_\ell(D)$ is

$$
                           (\mathbb Z/p)^{2M-n^2}.
 \tag{9}
$$

In the relative description the planes (4) are algebraic families over the finite étale cover (3) of $E\times\mathcal B$. Their cycle classes give maps of local systems by smooth proper base change and the relative cycle classes, as is seen also by trivializing the finite cover étale locally. The two fixed middle classes and the augmented part give an isomorphism on every geometric stalk by (8). Thus it suffices to compute the simultaneous translations in (3). The translation action on the augmented subspace of each set of $p$ roots is faithful.

Pass to $\overline{\mathbb F}_p$. Index the roots by the points $[x:u]$ of $E$ and choose the same normalizations as in Section 3. The constant terms of the Artin–Schreier equations can be dropped over this field. The linear parts are evaluation at $x$, and the rank of the translation image is the dimension of the $\mathbb F_p$-span of these linear forms. Indeed a relation is precisely an $\mathbb F_p$-combination whose Artin–Schreier equation has a root in the rational function field of $\mathcal B$. No nonconstant linear polynomial is of the form $g^p-g$ there, by the order of its pole at infinity. This proves the rank description by taking the annihilator of the translation image.

The normalizations allow all $x\in\mathbb F_{p^2}^n$, since rescaling multiplies evaluation by a norm in $\mathbb F_p^\times$. Restriction of scalars from $\mathbb F_{p^2}$ gives a matrix of these evaluations with two columns over $\mathbb F_p$ per monomial. After scalar extension to $\mathbb F_{p^2}$ its column span is generated by the monomial functions $x^\alpha$ and their $p$-th powers, using the two embeddings of the quadratic field. All degree-$(p+1)$ monomials have individual exponents less than $p^2$, so are independent as functions. For the $n^2$ monomials $x_i^p x_j$ the powers give $x_i x_j^p$ again. Every other monomial has individual exponents less than $p$ and gives a distinct monomial of total degree $p(p+1)$ with individual exponents still less than $p^2$. The combined list therefore has $2M-n^2$ distinct members. Independence follows from univariate interpolation in each coordinate. This proves (9).

## 5. The variety of lines for binary cubics

Let $X$ be a smooth cubic hypersurface of dimension $s\ge3$ and $F=F_1(X)$ its variety of lines. We recall the incidence argument behind [Galkin and Shinder](https://arxiv.org/abs/1405.5154) and give the summand argument explicitly with the coefficients and characteristic needed here. See also [Laterveer on the Chow motive of the variety of lines](https://arxiv.org/abs/1611.08818).

The variety $F$ is smooth of dimension $2s-4$ wherever nonempty. On a line in $X$ the first normal derivatives of its cubic equation are base-point-free quadrics by smoothness. Over an algebraic closure two independent combinations have no common zero, by choosing the second to avoid the roots of the first. Their linear multiples span all binary cubics, by coprimality. Thus the restriction section of the rank-four bundle of binary cubics on the Grassmannian is transverse. This proof works in characteristic two.

Write $H=X^{[2]}$ for the Hilbert scheme of length two. A length-two scheme has a unique span line. Above a line contained in $X$ the possible subschemes form a projective plane of binary quadrics. Above the same line the possible marked points form a projective line. For lines not contained in $X$ the two data are equivalent by taking the residual divisor in the cubic. Counting over every finite field $K$ of size $Q$ therefore gives

$$
 |H(K)|=|X(K)|\,|\mathbf P^s(K)|+Q^2|F(K)| .
 \tag{10}
$$

If $N=|X(K)|$ and $N_2$ counts points over the quadratic extension, then $|H(K)|=(N^2+N_2)/2-N+N|\mathbf P^{s-1}(K)|$ by separating distinct pairs and double points with a tangent direction. Thus equality of all extension counts of $X$ implies that of $F$.

### Motives

On the Grassmannian let $S$ denote the rank-two tautological bundle. In the projective bundle $B=\mathbf P(\operatorname{Sym}^2 S^\vee)$ of lines of quadrics, multiplication by the tautological quadric gives a subbundle

$$
       K_0=\mathcal O_B(-1)\otimes S^\vee
                       \subset\operatorname{Sym}^3 S^\vee .
$$

The zero scheme of the cubic in the quotient is $H$. Indeed containment of the length-two divisor is exactly divisibility by its quadric. The span is functorial, since evaluation of linear forms on a length-two subscheme is fiberwise surjective and defines the rank-two quotient. On $H$ the cubic is therefore a section of $K_0$ whose zero scheme is $J=B|_F$, a projective plane bundle $g:J\to F$.

For clarity, $H$ is smooth of dimension $2s$ also in characteristic two. Near distinct points this follows from the ordered étale cover. At a double point use étale coordinates whose first coordinate spans the selected cotangent quotient. On affine space the quotient algebra is free with basis $1,t$, where $t$ is that first coordinate, with a monic quadratic relation for $t$ and each other coordinate affine-linear in $t$. There are $2s$ free parameters. These formal neighborhoods lift uniquely through the chosen étale coordinates by the infinitesimal lifting property. Thus $j:J\hookrightarrow H$ has codimension two and normal bundle $K_0|_J$. By self-intersection,

$$
                    g_* j^* j_* g^* = 1
$$

on Chow groups, also with any smooth projective test factor. Indeed the pushforward of the second Chern class of the normal bundle is one by restriction to each projective plane. Hence $M(F)\otimes\mathbf L^2$ is a direct summand of $M(H)$.

The blowup of $X\times X$ along its diagonal maps generically two-to-one to $H$. The secant to two distinct points extends over the blowup since the wedge coordinates of their span generate the diagonal ideal on common affine charts. The two points on this line define their sum as a degree-two divisor on it, including when equal. It lies in $X$ by closedness and density. Every tangent direction is realized on the exceptional divisor. Push-pull for this proper morphism between smooth projective varieties gives multiplication by two, also with test factors. Thus with two inverted the motive of $H$ is a summand of the blowup motive, which by the blowup formula is a sum of $M(X\times X)$ and twists of $M(X)$.

For (1) in characteristic two over $\mathbb F_2$, (3) splits over $\mathbb F_{16}$, by the degrees of the base points and fibers. It follows from (8) that $M(F)$ with $\Lambda=\mathbb Z[1/2]$ coefficients is a sum of twists of summands of finite étale motives split by $\mathbb F_{16}$. Moreover the isomorphism type of this motive is determined by its extension counts. Here are details needed for the coefficient assertion.

Finite étale correspondences between such objects identify with equivariant matrices on their geometric points for the cyclic group $C_4$ of order four. Indeed an orbit of pairs gives exactly its orbit matrix. The identification is fully faithful also on summands, and there are no maps between distinct twists. For a fixed twist every resulting module is a direct summand of permutation modules over

$$
 \Lambda[C_4]\simeq\Lambda\times\Lambda\times\Lambda[\sqrt{-1}].
$$

This follows by the Chinese remainder theorem since two is invertible. The three factors are principal ideal domains, the last by the Euclidean property of the Gaussian integers before localization. The modules are therefore determined by their three ranks. The trace sequence of Frobenius powers on the twisted modules recovers these ranks by the independence of the exponential sequences with distinct bases $2^j\zeta$ for $\zeta^4=1$ and distinct twists $j$ (Vandermonde). All realizations are in even degrees. Thus (10) and Section 3 prove the asserted common motive for the varieties of lines of (2). The integral cycle isomorphism away from two extends to products including these varieties of lines by the same summand argument. No compatibility with multiplication on $M(F)$ is required or asserted.

### The modified Grothendieck class of the line variety

One cannot simply cancel the factor $\mathbb L^2$ in a motivic version of (10). Instead we stratify by the vector rank of the projection of a line to $Z$. We work over $\mathbb F_2$ and use reductions of locally closed strata in the modified ring. For two inputs $R$ with equal counts as in Section 3 the answer will be the same.

**Rank zero.** The stratum is the Grassmannian of lines in $V$.

**Rank one.** Its data are the point $[Z]$, a line of vectors $\langle b\rangle$ in $Y$ and a lift $(Z,y)$ modulo $(0,b)$, with the usual normalization of $Z$. Use $Z=W^{[2]}$ as before. The equations on $b$ reduce to

$$
                  W^t b=(W^{[4]})^t b=0 .
$$

The lift satisfies (6) modulo $b$. Off $E$ the choices of the direction form a projective $(m-3)$-space bundle and those of the lift then form a locally trivial affine $(m-2)$-space fibration, by solving on minor charts in the quotient. Over $E$ the directions give a projective $(m-2)$-space and the lifts give an affine $(m-2)$-space over each label in (3). On $E$ the change of base is an automorphism. These classes are independent of the input under the stated hypothesis.

**Rank two.** The data are a two-space of first columns and a graph into $Y$. On the Grassmannian make the finite radicial base change from a two-space $W$ by taking its coordinate square. For a local frame $w_1,w_2$ use graph vectors $(w_i^{[2]},y_i)$. Put

$$
         a_{ij}=w_i^t y_j,\qquad b_{ij}=(w_i^{[4]})^t y_j .
$$

Write $R_{ij}$ for the coefficient of $t_i^2t_j$ in $R(\sum t_i w_i^{[2]})$. These four monomials exhaust binary cubics. Restriction of (1) gives

$$
                         b_{ij}=a_{ji}^2-R_{ij}.
 \tag{11}
$$

If $\dim(W+W^{[4]})=4$, the four row evaluations on each $y_j$ are independent. The four $a_{ij}$ are free, the $b_{ij}$ are prescribed and the other coordinates are free, giving an affine $(2m-4)$-space on each minor chart.

If this dimension is three, there is a unique line $L\subset W$ with $L^{[4]}\subset W$. To use it algebraically take the incidence of $(W,L)$ with this property, projected to the rank-three stratum. The projection is projective with one geometric point in each geometric fiber, hence finite, surjective and radicial. It is allowed in the modified ring.

* If $L^{[4]}\ne L$, take $w_1$ generating $L$ and $w_2=w_1^{[4]}$. The only row dependence gives $b_{1j}=a_{2j}$. Thus $a_{21}=a_{11}^2-R_{11}$ and $a_{22}=a_{21}^2-R_{12}$, leaving two free $a$ coordinates.
* If $L^{[4]}=L$, take $w_1$ normalized so that $w_1^{[4]}=w_1$ and complete it to a frame. Now $b_{1j}=a_{1j}$, so the first equation is $a_{11}^2-a_{11}=R_{11}$, the label from (3) at $[w_1^{[2]}]$. The second gives $a_{12}=a_{21}^2-R_{12}$. Again two $a$ coordinates are free after the label. For each fixed $L$ the possible $W$ are the projective space of lines in the quotient by $L$, minus the fourth-power fixed locus there. Indeed $W$ contains $L$ and must not itself be fourth-power fixed. This description is uniform over $E$, as a basis over $\mathbb F_4$ with first vector $w_1$ can be chosen separately on each component over its residue field, including over $\mathbb F_2$ for rational components. Thus the parameter class with the label depends only on the matched cover.

In each case of dimension three, (11) determines the other two $b$ coordinates. Solving the three independent rows on each $y_j$ contributes $2(m-3)$ additional free coordinates, locally on minor charts.

Finally, when $W=W^{[4]}$ the base is finite étale. On each component take a frame over its residue field fixed by fourth powers. Equation (11) becomes $a_{ij}=a_{ji}^2-R_{ij}$. Its solutions form a finite étale scheme of degree sixteen over the component, since the diagonals are two Artin–Schreier equations and the off-diagonal pair reduces to a monic separable equation of degree four. Let $J_R$ denote the resulting total finite étale scheme over the ground field. The $y_j$ then have $2(m-2)$ remaining free coordinates. The contribution is $[J_R]\mathbb L^{2m-4}$.

All other strata have already been matched. By (10) the extension counts of the whole varieties of lines agree. Since the finite-field measures respect universal homeomorphisms, the extension counts of $J_R$ agree as well, after dividing integers by the nonzero field-size power. For a finite étale scheme over a finite field these counts determine the scheme, by recovering the number of Frobenius orbits of each length recursively. Thus the final contributions agree in the modified ring. This completes the proof without cancelling any class in a Grothendieck ring.

## Scope

The calculations identify exact invariants lost on passing from the hypersurfaces to their motives and to the modified Grothendieck ring. They do not show that every cohomological enrichment, deformation problem or parameter scheme is constant. They also give no general implication from point counts to motives outside the families treated here. The full coefficient family in Section 4 already demonstrates why fiberwise and relative statements require separate arguments.
