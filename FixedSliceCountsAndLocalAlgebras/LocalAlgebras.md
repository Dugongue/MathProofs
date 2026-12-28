# Local symmetric algebras realizing finite étale obstruction sets

Let $K$ be a global field and $A$ any finite étale group scheme over $K$, possibly noncommutative. Write $\Sha^1(K,A)$ for the pointed set of classes trivial over all completions.

**Theorem.** There is a split local symmetric Frobenius algebra $R$ with radical $J$, $J^4=0$ and $J^3$ one-dimensional, with the following properties over every finite extension $B/K$.

* The genus of $R_B$ for algebra isomorphism and the full genera of its multiplication tensor for ordinary and special-linear independent changes all identify naturally with $\Sha^1(B,A)$. The special-linear assertion uses all three determinants. Tensor targets need not be supplied with an algebra structure.
* In characteristic different from two the algebra can be chosen commutative. In characteristic two the construction uses a cyclic multiplication law.
* For the normalized representatives constructed below, an ordinary comparison, when it exists, has a simultaneous algebra isomorphism preserving the Frobenius pairing and of determinant one. In odd characteristic it can also be required to have trivial spinor norm in the indicated hyperbolic coordinates.

Here a genus means the global classes equivalent to the base object at every completion. The spinor assertion concerns the normalized representatives. It does not classify arbitrary tensor targets with additional metrics.

If $a=|A(\bar K)|\ge2$ one can take $\dim R=12a+26$. For fixed splitting extension and exponent, a commutative $A$ of generator number $r$ also admits $\dim R=O(1+r^2)$ with the constants of *Small tensors for abelian Galois modules*.

## 1. Three recognizable modes

Use the simplex tensors of *Exact finite étale stabilizers in three consecutive dimensions* and *Small tensors for abelian Galois modules*. Over a separable closure the trilinear form is
$$
T(x,y,z)=\sum_{i=1}^n x_i y_i z_i+z_0\sum_{i=1}^n w_i(x)y_i,
\qquad \sum_i x_i=0,
$$
where $w_i$ is independent of $x_i$ on the hyperplane. The spaces $X,Y,Z$ have dimensions $n-1,n,n+1$ with $n$ even. The form is concise. Its independent exact stabilizer is the direct product of the scalar tuples of product one and $A$, with $A$ acting by determinant-one matrices on all three spaces. For the linear bound use $n=2a+4$ over infinite fields when $a\ge2$. The trivial group has the separate tree construction. Passing from tensor factors to the dual input spaces is understood. All three spaces descend separately over $K$.

Set $U=X\oplus Y\oplus Z$, $h=3n$. Extend $T$ to a cyclic trilinear form $C$ on $U$ by taking its three cyclic placements and zero elsewhere. In odd characteristic we can instead take all six placements, giving a symmetric form. These are trilinear forms, including in characteristic three.

**Claim.** The group scheme of maps $g\in\mathrm{GL}(U)$ satisfying $C(gu,gv,gw)=c C(u,v,w)$ for some $c\ne0$ is $\mathbf G_m^3\times A$. The multiplier is the product of the three scalars.

The block diagonal part has this description by absorbing $c$ on one mode. For the cyclic version the infinitesimal equation on a triple with a repeated mode isolates each off-diagonal block. For example to test a map from $X$ to $Y$, use $(X,X,Z)$. Replacing the second $X$ gives the sole cyclic placement. Permuting the test order covers both directions for each pair. Conciseness forces zero.

In the symmetric version an off-diagonal map $D$ would make the trilinear form zero upon using the same vector as the source and its image as the destination, with arbitrary third vector. Indeed the two equal derivative terms add with coefficient two. We check all directions over the algebraic closure.

* From $X$ to $Y$ or conversely the $z_i$ coefficients force each coordinate of the image times the corresponding input coordinate to vanish identically.
* From $Z$ to $X$, comparing $y_i$ gives $z_i (Dz)_i+z_0 w_i(Dz)=0$. At $z_0=0$ this forces $Dz=0$ there. Substituting $Dz=z_0 u$ then forces $u=0$.
* From $Z$ to $Y$, at $z_0=0$ one has $\sum x_i z_i(Dz)_i=0$. Thus all $z_i(Dz)_i$ on this hyperplane are the same polynomial. It is divisible by every $z_i$ and has degree two, so is zero. Again $Dz=z_0u$ and the $z_0z_i$ terms give $u=0$.
* From $X$ to $Z$, the equations are $x_i(Dx)_i+w_i(x)(Dx)_0=0$. Independence forces every $x_i$ to divide $(Dx)_0$, so all coordinates vanish.
* From $Y$ to $Z$, using $y=e_i$ gives $(De_i)_i=(De_i)_0=0$ by independence. Taking $y=e_i+e_j$ then kills the two off-diagonal entries since $x_i,x_j$ are independent.

Thus the tangent dimension is three, exactly that of the contained scalar torus. The group is smooth and the torus is its identity component. Every geometric element normalizes the torus, hence permutes its three weight spaces. Distinct dimensions make it block diagonal. This proves the scheme claim by descent.

## 2. From the cyclic law to a symmetric algebra

On $R=K1\oplus U\oplus U^*\oplus K s$ use the indicated degrees zero through three. The unit is $1$. Set $uv=C(u,v,-)$ for $u,v\in U$ and $u\eta=\eta u=\eta(u)s$ for $\eta\in U^*$. All other positive degree products are zero. Associativity on three degree-one elements is exactly cyclic symmetry. Projection to the coefficient of $s$ is a Frobenius functional with symmetric perfect pairing, pairing degrees zero and three, and one and two. Conciseness gives $U U$ spanning $U^*$, so the grading by powers of the radical has the indicated layers. The algebra is local and the symmetric version of $C$ makes it commutative.

Every field-valued algebra automorphism preserves the radical filtration. On the associated graded it acts as $1,g,cg^{-\mathsf T},c$ with $g$ a similitude of $C$ of multiplier $c$. Conversely all these graded maps act. The kernel on the graded has the form
$$
u\mapsto u+D(u)+b(u)s,\qquad
\eta\mapsto\eta+\ell(\eta)s,\qquad s\mapsto s
$$
where $D:U\to U^*$, $b:U\to K$, $\ell:U^*\to K$ are linear and
$$
D(u)(v)+D(v)(u)=\ell(C(u,v,-)).
$$
Indeed this is exactly preservation of degree-one products. The allowable $(D,\ell)$ form a vector space, and $b$ is a central vector kernel for the projection to those pairs. Both spaces are stable under the graded group.

For descent over imperfect fields we also need preservation of the filtration on tangent vectors. If a derivation has scalar part on $U$ given by a linear functional $a$, then for any two vectors $u,v$ in one of $X,Y,Z$ their zero product gives $a(u)v+a(v)u=0$ in degree one. Each mode has dimension at least two, forcing $a=0$. Hence derivations preserve $J$ and its powers. The filtration-preserving automorphism group is smooth by the explicit vector parameters and the graded description. It has all geometric points and the full tangent space of the automorphism group, so the latter is smooth and equals it.

The split projection to the graded group induces a bijection on first cohomology. In every graded twist the kernel still has the two vector layers above, whose first cohomology vanishes by additive Hilbert 90. Explicitly lift a graded cocycle by the section, compare any other lift in the twisted kernel, kill the vector quotient by a coboundary and then the central vector kernel. The split torus contributes nothing. Thus over any field extension of $K$ the forms of $R$ are classified by $H^1(-,A)$, and representatives can be obtained by twisting just by $A$.

## 3. All ordinary multiplication targets

Write $M_R$ for the multiplication tensor. An ordinary autotopy consists of invertible linear maps $u,v,w$ with $u(x)v(y)=w(xy)$. Put $a=u(1),b=v(1)$. Evaluation at the unit makes left multiplication by $a$ and right multiplication by $b$ invertible, hence $a,b$ are units. Then
$$
\phi(x)=a^{-1}w(x)b^{-1},\qquad
u=L_a\phi,\quad v=R_b\phi,\quad w=L_aR_b\phi
$$
give a unital algebra automorphism and conversely. These formulas apply over test rings too, since invertible left or right multiplication gives a two-sided inverse. Thus the autotopy group is a split extension of the algebra automorphism group by two unit groups, one opposite. It is smooth. This description uses the convention of two input changes and one output change; dualizing input coordinates preserves determinant-one constraints.

In every algebra twist from Section 2 the units project to $\mathbf G_m$ with kernel $1+J$ filtered by $1+J^i$ with vector quotients. They have trivial first cohomology by Hilbert 90 and successive lifting through this filtration. Consequently the ordinary autotopy group has first cohomology $H^1(-,A)$, by the same split-extension argument. Rational ordinary orbits in the geometric orbit give all these classes since the ambient product of general linear groups has trivial first cohomology. Concretely a geometric transporter yields its Galois cocycle, separable points exist by smoothness, and ambient Hilbert 90 recovers a rational target from the cocycle. Thus even an arbitrary tensor locally equivalent to $M_R$ has a global ordinary representative given by a twisted multiplication. Local equivalence implies geometric equivalence by the transporter equations. Taking local kernels gives the ordinary genus assertion.

## 4. Independent determinant constraints

Normalize the twists using bases with the descended volumes on $X,Y,Z$, their direct sum, the dual bases on $U^*$, and $1,s$. This is possible since the finite factor has determinant one on every mode. Any matching of the $A$-cocycles then descends a simultaneous algebra comparison of determinant one. In particular every class of $\Sha^1(B,A)$ has a normalized representative locally special-equivalent to the base multiplication.

It remains to check that passing to the special genus does not split such an ordinary class. Write $e=h+1$, so $e$ is odd, and $N=2e=\dim R$. Over any field of definition of a normalized twist the exact determinant triples of its autotopies in input-output convention are
$$
(xy,zy,xzy),\qquad x,z\in(F^\times)^N,\qquad y\in(F^\times)^e ,
$$
where $F$ denotes that field. Indeed multiplication by a unit of residue $t$ has determinant $t^N$ by the filtration. Every algebra automorphism has determinant $c^e$ on the displayed graded layers. Every $c$ occurs by scaling just one of the three degree-one modes and extending as in Section 2, since those modes remain individually defined in every normalized twist. Scalar units give independent choices of $x,z$. A triple $(d_1,d_2,d_3)$ determines $x=d_3/d_2$, $z=d_3/d_1$, $y=d_1d_2/d_3$.

For a global field, a unit in the field that is locally a $k$-th power everywhere is a global $k$-th power when $4\nmid k$. To see this, separate prime powers. For odd prime powers prime to the characteristic the cyclotomic group is cyclic. A locally trivial Kummer class dies over the cyclotomic field by Chebotarev for the resulting homomorphism. On the cyclic quotient a Frobenius generator tests the entire cocycle, so it is trivial. The prime-to-characteristic factor two is immediate by the same argument. In characteristic $p$ a local $p$-th power from the global field is already a global $p$-th power: a uniformizer from the global field is a $p$-basis in both the function field and its completion. Both fields have degree $p$ over their $p$-th powers, by the finite degree formula over a rational function field and the Laurent series description respectively. Compare the expansions and iterate.

If two members of a rational ordinary orbit are locally special-equivalent, the determinant triple of an ordinary transporter lies locally in the autotopy determinant image. For the normalized representative the preceding criterion applied to $e,2e$ places it in that image globally. Correcting by an autotopy gives a global special transporter. This proves injectivity as well as surjectivity. The proof avoids any smoothness assumption on the determinant-one kernel.

## 5. Spinor comparison on normalized models

The common metric is hyperbolic on $(K1\oplus U)\oplus(Ks\oplus U^*)$. The comparison descended from a matching of $A$-cocycles has form $\operatorname{diag}(P,P^{-\mathsf T})$ with $P=1\oplus g$ of determinant one. Its spinor norm in odd characteristic is trivial. Indeed $\mathrm{SL}$ in this dimension is generated by elementary matrices, each a commutator using a third index. The hyperbolic embedding is a homomorphism and the spinor target is abelian. Conversely a multiplication comparison with this additional condition is still an ordinary isotopy and forces agreement of the classes by Section 3. This confirms the comparison without identifying a spinor genus for arbitrary supplied pairings.

Thus every commutative coefficient diagram in *Exact local genera with a prescribed splitting extension* also occurs as the based genera of local symmetric algebras and their three-mode special-linear multiplication tensors. Its transfers are those on cocycles. The method combines the simplex relation with the graded-algebra and sign questions of *Self-injective algebras and spinor comparison*. For background on descent see J.-P. Serre, *Galois Cohomology*.
