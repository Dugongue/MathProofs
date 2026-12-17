# Undecidable image membership on a fixed smooth hypersurface

**Theorem.** Fix a suitable smooth geometrically integral projective threefold $M$, a smooth geometrically integral hypersurface $H$ with ample canonical bundle, a closed immersion $i:E\hookrightarrow H$ of an elliptic curve, a point $P\in E(\mathbb Q)$ of infinite order, and $b\in M(\mathbb Q)$. All the data are over $\mathbb Q$. Set $h_n=i([3n]P)$.

On positive integer inputs $n$ the following equivalent questions are computably enumerable complete.

1. Is $h_n$ in the image of **any nonconstant morphism** $M_{\mathbb C}\to H_{\mathbb C}$?
2. Does $H_{\mathbb C}$ contain a closed subvariety through $h_n$ isomorphic to $M_{\mathbb C}$?
3. Is there a closed embedding over $\mathbb Q$ taking $b$ to $h_n$?

Every nonconstant complex morphism whose image contains $h_n$ is a closed embedding. Its image is defined over $\mathbb Q$. The set of such images is in bijection with the full integer witness set of a fixed universal Diophantine equation at $n$. One can choose the data so that every computably enumerable subset of $\mathbb N$ occurs as the successful indices along some progression $n=2^j(2m+1)$.

For every input, a rational map over $\mathbb Q$ taking $b$ to $h_n$ exists, regular outside a fixed smooth curve disjoint from $b$. There is no computable upper bound on the least hyperplane degree of a successful image on positive instances.

The sole hypersurface input is the genus confinement theorem of Ganz cited below. The image test uses no source mark, prescribed projection, degree bound or lower bound on the dimension of the image. In particular, maps with curve or surface image must be ruled out.

## The surface construction and its symmetry

We use the projective target before hypersurface confinement in [Two marked points suffice for undecidable interpolation into one smooth hypersurface](../DirectExposureAndTwoPointInterpolation/Moduli.md). Here are its construction and the precise properties needed. Throughout, integer coefficients in elliptic coordinates mean group multiplication.

Use the elliptic curve
$$
 E \colon y^2+xy+5y=x^3,\qquad T=(0,0),\quad P=(2,1).
$$
As verified in the linked proof, $T$ has order three, $P$ has infinite order and $\operatorname{End}_{\mathbb C}(E)=\mathbb Z$. Write $O$ for the identity and $X=\operatorname{Bl}_{(O,O)}E^2$. Denote the exceptional line by $L$.

For an integer polynomial $f(z,w_1,\ldots,w_l)$ start with $V_0=E^{3+l}$ in coordinates $(p,q,u,v_1,\ldots,v_l)$. Form the graph closure of the three projections lifted to the blowups of the respective origins in
$$
 (p,q),\qquad(p,u),\qquad(q,v_1,\ldots,v_l).
$$
Call it $V$. It maps to $X$ via $(p,q)$. Write $D_0$ for the inverse image of $L$. Use an odd uniformizer $t$ at $O$ on all factors, obtained from any uniformizer by subtracting its pullback by negation and dividing by two. Shrink to an invariant neighborhood where its only zero is $O$. In the last two blowup charts with distinguished generators $t(p),t(q)$ put
$$
 U=t(u)/t(p),\qquad V_i=t(v_i)/t(q).
$$
Blow up the scheme closure of the locus in $D_0$ on these charts defined by $f(U/3,V_1/3,\ldots,V_l/3)=0$. Then blow up the intersection of the strict transform of $D_0$ with the inverse image of $R=[1:1]\in L$. Write $Z$ for the result. It is unchanged above $p,q\ne O$. Simultaneous negation induces an involution $\sigma$ of $Z$ over negation on $X$, since it fixes the ratios and acts trivially on $L$.

We recall two elementary consequences.

* For integral $n,m_i$, the graph
$$
 (p,q)\mapsto(p,q,3np,3m_1q,\ldots,3m_lq)
 \tag{1}
$$
on $X$ lifts to $Z$ exactly when $f(n,m)=0$. The projection is then a left inverse, so the lift is a closed embedding. It is equivariant and defined over $\mathbb Q$. In all cases it lifts off $R$.
* Suppose two elliptic coordinates of a morphism from $X$ are integral rows in the source variables plus translations, with nonzero determinant $d$, and the pair lifts to the blowup of the origin of $E^2$. Then $|d|=1$ and both translations vanish.

Indeed (1) lifts to the three graph factors by the identity on $X$ and the two principal ideals of $p=O$ and $q=O$. Along $L$ the ratios are the derivatives $3n,3m_i$. If the equation holds, the first additional ideal pulls back to the ideal of $L$. On the resulting lift the equation of $D_0$ generates the transformed ideal, so the strict transform is missed. Otherwise the first additional centre is missed and the last ideal pulls back to the maximal ideal of $R$, which is not principal. This proves the first assertion by the universal property of a blowup and uniqueness on the dense open. For the second assertion the translated isogeny has $d^2$ distinct preimages of the origin by Smith normal form. Any preimage other than the source origin gives a nonprincipal maximal ideal at a point unchanged in $X$. Thus the only preimage is the origin, proving both claims.

## A cover that removes translations

Let $C$ be the smooth projective model of $y^2=x^8+3$ and $\tau(x,y)=(-x,-y)$. This involution is free. It exchanges the two points at infinity and fixes no affine point. The quotient $D=C/\langle\tau\rangle$ has genus two since $C$ has genus three and the cover is étale. Fix $c_0=(1,2)$ and let $d_0$ be its image.

**Lemma.** Every morphism $C_{\mathbb C}\to E_{\mathbb C}$ is constant.

Indeed, let $J$ be the Jacobian of $C$ and $W=\operatorname{Hom}(J,E)\otimes\mathbb Q$ over $\mathbb C$. Pullback of a fixed nonzero invariant differential identifies $W\otimes_{\mathbb Q}\mathbb C$ with a subspace of the holomorphic differentials of $C$. To see injectivity, decompose $J$ up to isogeny into $E^r$ times a factor with no homomorphisms to $E$ by complete reducibility. Since $\operatorname{End}(E)=\mathbb Z$, the $r$ projections give independent differentials. The automorphism $x\mapsto\zeta_8 x$, $y\mapsto y$ acts on $W$ by a rational matrix. On the differentials $x^j dx/y$, $j=0,1,2$, its eigenvalues are $\zeta_8,\zeta_8^2,\zeta_8^3$. None of their complex conjugates occurs. A rational characteristic polynomial therefore forces $W=0$. The universal property of $J$ proves the lemma.

Take the simultaneous quotients
$$
 M=(X\times C)/\langle(-1,\tau)\rangle,\qquad
 Y=(Z\times C)/\langle(\sigma,\tau)\rangle.
$$
Both are projective, and $M$ is smooth because the actions are free in characteristic zero. They fibre over $D$ and trivialize over $C$. The fibre at $d_0$ is identified using $c_0$. Take $b$ in this fibre of $M$ to be $(P,T)$, and in the corresponding fibre of $Y$ embed $E$ by
$$
 w\longmapsto(P,T,w,O,\ldots,O).
$$
The whole curve lies in the unchanged locus. This defines the required $i$ before embedding $Y$ into $H$.

## Extracting the two rows from one image point

Let $g:M_{\mathbb C}\to Y_{\mathbb C}$ be nonconstant with $h_n$ in its image. Its projection to $D$ factors through a map $\alpha:D\to D$. Indeed a map $X\to D$ is constant on the two coordinate families of elliptic curves by Riemann–Hurwitz, hence constant on $X$. Over $C$ the factorization follows by restricting to a constant section of $X\times C$ and then descends.

If $\alpha$ is constant, the map goes to the fibre $Z$ at $d_0$. Every map from $M$ to $E$ is constant. Pulling back to $X\times C$ eliminates the $C$ variable by the lemma. A map $X\to E$ descends to $E^2$ since the exceptional line contracts, and is a translation of a homomorphism by rigidity. For descent, the reduced graph image over $E^2$ is finite birational over a normal variety. Invariance under negation kills the homomorphism. Thus the composite to $V_0$ is constant, forcing $g$ constant because the prescribed point is in the unchanged locus. This excludes constant $\alpha$.

Now $\alpha$ is an automorphism by Riemann–Hurwitz. Pull the target cover back to $C$ by $C\to D\xrightarrow{\alpha}D$, obtaining an étale double cover $C'\to C$. If it is connected, trivialize the target over $C'$ and consider the coordinate maps $X\times C'\to E$. Each is an integral row on $E^2$ plus a translation depending on $C'$. Indeed after subtracting the value at the origin on each fibre the row is constant in a connected family, for example by its action on integral first homology. The deck involution negates every row while leaving $X$ unchanged. Hence all rows vanish. Over the nonempty open where $p,q\ne O$, the entire map is then independent of $X$. By separatedness it is independent of $X$ everywhere, so $g$ factors through $D$. Composing the resulting map $D\to Y$ with $\alpha^{-1}$ gives a section. Its pullback to $C$ has constant elliptic coordinates by the lemma, necessarily two-torsion by equivariance, contradicting $p=P$ at the prescribed point.

Consequently $\alpha$ lifts to an automorphism $\beta:C\to C$ commuting with $\tau$. Indeed a section of $C'\to C$ supplies the lift and degrees give degree one. Choose the lift taking the chosen representative of a preimage of $h_n$ to $c_0$. In this trivialization the map on $X\times C$ has elliptic coordinates independent of $C$ by the lemma. They are integral rows plus translations, each translation killed by two by equivariance. The map to $Z$ itself is independent of $C$ by density of the unchanged locus in the source. Write it as $G:X\to Z$.

The rows $p,q$ must be independent. Otherwise an integral relation evaluated at $(P,T)$ must have zero coefficient on $P$ because its right side is two-torsion. As the $p$ row is nonzero, dependence forces the $q$ row to vanish, impossible since $T$ has order three. By the second blowup observation, $(p,q)$ is an integral automorphism with zero translations, hence acts on $X$. Use it to reparametrize the source.

Now $u=ap+cq+\epsilon$ with $2\epsilon=O$. Evaluating at $(P,T)$ gives $a=3n$, $3\mid c$ and $\epsilon=O$. The pair $(p,u)$ lifts to the blowup of the origin, so its determinant $c$ must vanish since no nonzero multiple of three has absolute value one. Each $v_i$ likewise has zero $p$ coefficient, zero translation and $q$ coefficient divisible by three, since its value there is $O$. This is precisely (1). Thus $f(n,m)=0$.

Conversely each such tuple gives an equivariant embedding (1), hence by descent a closed embedding $M\to Y$ over $\mathbb Q$ taking $b$ to $h_n$. Every map above is this embedding precomposed with the automorphism induced by the integral change of rows and $\beta$. Different tuples have different images since their graphs differ over the unchanged open. Taking all $m_i=0$ always gives a rational interpolant off the image of $\{R\}\times C$, a smooth copy of $D$.

## Smooth hypersurface and degree

Apply [D. Ganz, Stable maps of every degree and entire curves on a smooth hypersurface, Theorem 1.1(i)](https://hexagonmath.org/pdf/2612.01836v1#page=5) to the projective scheme $Y$ over $\mathbb Q$, with genus bound three. This gives a fixed smooth geometrically integral hypersurface $H$ of ample canonical class containing $Y$ in sufficiently large projective space. Every geometric integral curve of normalization genus at most three in $H$ lies in $Y$.

Every nonconstant morphism $M_{\mathbb C}\to H_{\mathbb C}$ factors through $Y$. Pull back to $X\times C$. On the dense open $(E\setminus\{O\})^2\times C$ one can join any two points by a chain of three coordinate curves of genera one, one and three. Nonconstant restrictions have image in $Y$ by Riemann–Hurwitz and confinement. From a point outside $Y$ every link would have to be constant. This forces constancy on the dense open if any of it maps outside $Y$. Reducedness gives scheme-theoretic factorization.

Fix the polynomial by applying the Davis–Putnam–Robinson–Matiyasevich theorem to $\{2^j(2m+1):m\in S_j\}$ for a universal enumerable list $(S_j)$, using four squares for nonnegative witnesses. This proves completeness and the progression assertion.

Finally pull the hyperplane bundle back to $Z\times C$, where it is ample by finiteness. Some fixed positive power is the tensor product of an ample bundle and the pullback under $(p,q,v_i,c)$ of a product polarization on $E^3\times C$, for each $i$. Use degree-one bundles on the curves. On the graph upstairs the latter bundle comes from $E^2\times C$ with factor degrees $1,1+9m_i^2,1$, since the elliptic degree of multiplication by $3m_i$ is $9m_i^2$. Its cube is $6(1+9m_i^2)$ by birational pullback. All mixed terms with the ample summand are nonnegative. Thus for a fixed power $k$ the image degree $d$ downstairs satisfies
$$
 2k^3d\ge 6(1+9m_i^2)
$$
for every witness coordinate. A computable bound on the least successful degree would give a finite computable witness search deciding the universal set, a contradiction.
