# Terminal singularities of spaces of binary parametrizations

Let $Y\subset\mathbf P^{n-1}$ be a smooth cubic over an algebraically closed field of characteristic zero, $n\ge9$. For every $e\ge0$ the full affine coefficient scheme
$$
 Z_e=\{x\in k[S,T]_e^n:f(x)=0\}
$$
has **terminal singularities**. All its ordinary jet schemes are normal. The projective coefficient scheme and $\operatorname{Hom}_e(\mathbf P^1,Y)$ also have terminal singularities.

We use the [binary coefficient theorem](../BinaryCubicMaps/README.md) and the [cubic path estimate](../CubicPathJets/README.md). In particular $Z_e$ is an integral complete intersection of dimension $D=n(e+1)-(3e+1)$, and its jets of length $N$ are integral complete intersections of dimension $ND$. We will prove that jets centred in the singular locus have dimension at most $ND-2$.

## 1. Good points and incident directions

First work in nine variables. Write $X$ for the affine cone on $Y$ and $T$ for the symmetric trilinear form of $f$, with binary variables understood from context. At a nonzero $p\in X$ set $H_p=\ker df_p$. Call $[p]\in Y$ good if at every projective point $[p']\in Y$ with the same tangent hyperplane, the rank of $T(p',-,-)$ on $H_{p'}/kp'$ is at least six.

The complement of the good locus is closed of dimension at most five. In fact the projective gradient is finite. Its restriction to $Y$ is the Gauss map, whose differential rank is the indicated rank by differentiating the gradient modulo its value. The rank-at-most-five locus has dimension at most five, since on each reduced irreducible component the restricted Gauss map is finite onto its image and has generic differential rank equal to the component dimension by separability. Taking the image and then the preimage under the finite Gauss map preserves that dimension bound. In particular a general point of every divisor on $Y$ is good.

At a good $p$ consider the affine scheme of incident vectors
$$
 I_p=\{q:T(p,p,q)=T(p,q,q)=f(q)=0\}.
$$
It spans $H_p$ and all its ordinary jet schemes are integral of expected dimension. To prove this, in $H_p=kp\oplus E$ write $q=zp+v$. Put $Q(v)=T(p,v,v)$ and $C(v)=f(v)$. Since $f(zp+v)=3zQ(v)+C(v)$ there, $I_p$ is an affine line times
$$
 B=\{Q=C=0\}\subset E,\qquad \dim E=7 .
$$
The quadric has rank at least six and is irreducible. The cubic cannot be divisible by it, since then the tangent section $3zQ+C$ would have a positive-dimensional projective singular locus. Any singular point of the tangent section lies in the finite Gauss fibre. Thus $B$ is a complete intersection of dimension five.

At any nonzero singular point $v$ of $B$, one equation is smooth, and on its smooth zero set the other equation has quadratic rank at least four at that point. When $dQ(v)=0$, observe that $dC(v)$ cannot vanish as well, since otherwise the whole line spanned by $p,v$ would be singular in the tangent section. Restricting the quadric to the tangent hyperplane of $C$ drops rank by at most two. When $dQ(v)\ne0$, the relation $dC(v)=-3z\,dQ(v)$ gives a singular point $[zp+v]$ of the tangent section. On a projective chart with one coordinate of $v$ normalized, use $Q$ as a local coordinate $u$. The tangent-section equation becomes $3zu+C(u,y)$. Shifting $z$ by a function of $u,y$ splits off a nondegenerate quadratic pair, leaving $C(0,y)$. By goodness the original rank at this contact point is at least six. Thus the rank on the residual equation is at least four. Restoring the radial variable does not lower it.

Over smooth centres the cost of jets of $B$ in the seven-space at length $N$ is $2N$. Over nonzero singular centres one smooth equation costs $N$. On the resulting six-space use the local splitting lemma to write the remaining equation as
$$
 y_1^2+\cdots+y_4^2+G(w).
$$
A singular centre requires all four $y_i$ to vanish at the centre. If $N\le2$ this alone costs at least $N+2$. Otherwise write $y=t y'$ and fix $w$. The remaining equation on $y'$ costs at least $N-2$ by taking the highest homogeneous parts. Indeed a nondegenerate quadric in four variables costs the full length, by smooth lifting away from zero and induction after extracting $t^2$ at zero. Thus the total cost over nonzero singular centres is at least $2N+2$. This local count can be made étale locally by completing squares with unit coefficients, or analytically over the complex numbers.

At centre zero, stratify by the order $r\ge1$ of the vector, capped at $N$. After dividing out $t^r$, the two lengths are $(N-2r)_+$ and $(N-3r)_+$. Use induction on $N$ for the entire scheme at common length $(N-2r)_+$, with cost zero at length zero. Dropping the excess homogeneous equations loses at most their number in cost. Thus at the vertex the cost is at least
$$
 7r+(N-2r)_++(N-3r)_+\ge 2N+2r.
$$
Here $b_+=\max(0,b)$. This proves the bounds for all lengths. At length one they give singular codimension at least two, so the connected complete intersection $B$ is normal and integral. At every length the estimates exclude components over singular centres and the complete intersection is generically smooth, proving integrality of the jets. As the homogeneous ideal of $B$ is radical and generated in degrees two and three, $B$ spans $E$. This proves both claims about $I_p$.

## 2. One strict edge estimate

Take any primitive vector $p(t)$ of length $N$ whose centre $p$ represents a good point of $Y$. Let $W\subset k^9$ be a closed cone with $I_p\not\subset W$. In an unrestricted vector $q(t)$ of length $N$, impose equations
$$
 T(p(t),p(t),q(t)),\qquad T(p(t),q(t),q(t)),\qquad f(q(t))
$$
of lengths $l,u,v$ between zero and $N$. Together with $q(0)\in W$ these cost at least
$$
 l+u+v+1 .
$$
For equal lengths $N$, specialize the preceding vector to the constant vector $p$ by $p(t)\mapsto p(\lambda t)$. At nonzero $\lambda$ the corresponding change on $q(t)$ is invertible. The centre restriction is unchanged. All equations are homogeneous in the coefficients of $q(t)$, so the dimension in the special fibre bounds the original one from above by projectivization. At the constant vector the equations give exactly the ordinary jets of $I_p$, an integral scheme of codimension $3N$. The centre restriction is proper since constant jets exist at every point. This proves the improvement by one. Dropping homogeneous equations to the prescribed lengths preserves this improvement, since every component before completion contains zero. No smooth lift assumption on $p(t)$ is needed.

## 3. Propagating an endpoint condition through a path

Fix a prime divisor $D_0$ on $Y$ and write $\widehat D_0$ for its cone. Consider a path of length $e\ge1$ in the sense of §7 of the cubic path estimate, with vectors $x_i(t)$ of length $N$. Require
$$
 x_0(0),x_e(0)\in\widehat D_0.
$$
We show that the cost is at least $(3e+1)N+2$.

First construct closed cones $W_i$ backwards for $1\le i\le e$. Put $W_e=\widehat D_0$. Given $W_{i+1}$, take $W_i$ to be the set of vectors $p$ for which the three equations in §2 at **constant** $p$, all of length $N$, with centre condition $q(0)\in W_{i+1}$, cost less than $3N+1$. Include zero as well. This is a closed cone in the full nine-space by projectivizing the homogeneous system in $q$ and using upper semicontinuity. The argument of §2 then proves the strict edge estimate with restriction $W_{i+1}$ for **every** preceding vector whose centre lies outside $W_i$. In particular this implication also applies to preceding centres outside $X$.

Each $W_i$ intersects $X$ only in $\widehat D_0$ and the cone over the bad locus. Indeed at any good $[p]$ outside $D_0$ the fibre $I_p$ contains $p$ itself. Induct backwards using §2. Moreover if $[p]$ is a good smooth point of $D_0$ then $I_p$ is not contained in $W_1$. Otherwise by irreducibility and the preceding containment it would be contained in $\widehat D_0$, since it contains $p$ and $p$ is good. For every $q\in I_p$ the entire affine line $p+\lambda q$ is in $I_p$, by trilinearity. Thus containment would put the span $H_p$ inside the tangent space of $\widehat D_0$ at $p$, impossible by dimensions. Consequently §2 gives the strict edge estimate with restriction $W_1$ from every such initial point.

Now stratify by the orders $r_i$ of the path vertices as in the cubic path estimate, retaining free lifts in $x_i=t^{r_i}p_i(t)$ with $p_i(t)$ primitive. Let $h_i$ denote the second Smith order attached there to $p_i(t)$. We record the accounting to handle possible internal vertices of positive order.

* One can start the path count at any vertex $j$ and orient both branches outward. The initial cost beyond its cubic length is at least $6h_j$, by §7 of the path estimate. Each edge from $i$ to $k$ gives at least $h_k-h_i$ beyond its two polar lengths and the cubic length of $k$, since the first $h_k$ layers cost at least $7h_k$ and the fixed-prefix loss is at most $6h_k$. These inequalities apply with the two polar rows interchanged if needed. Summing over either branch telescopes, so the total gain from these terms is at least $4h_j$.
* Each order $r_i$ costs $9r_i$. The shortening of its own cubic costs at most $3r_i$ and that of the two polar equations on each incident edge costs at most $3r_i$ attributable to this vertex. Thus there is no net loss from orders and the two endpoints together give at least $3r_0+3r_e$ in excess.

It suffices therefore to consider all $h_i=0$ and $r_0=r_e=0$. Count from vertex zero. Its centre in $\widehat D_0$ costs one beyond the cubic length, and if it fails to represent a good smooth point of $D_0$ it costs at least two, since the bad locus has dimension at most five and the divisor is generically smooth. This uses smooth lifting at the nonzero initial centre.

In the one remaining case, the final normalized centre lies in $W_e$ since $r_e=0$. Let $i\ge1$ be the first index for which $p_i(0)\in W_i$. If $i=1$ use the strict edge estimate just proved for the initial vertex. Otherwise the preceding normalized centre lies outside $W_{i-1}$, giving that estimate by construction. Since all $h_i$ vanish, this gains one over the unmodified edge count. Together with the initial gain this proves the asserted excess of two. This argument does not require an internal normalized centre to be on the cubic when its shortened cubic length is zero.

## 4. Applying the estimate to singular maps

By the binary coefficient theorem the jets centred at tuples with a common zero have dimension at most $ND-2$. If $e=0$ the cone is smooth away from the zero tuple, so we may take $e\ge1$. On the open set of tuples without common zeros, every reduced irreducible component of the singular locus evaluates into a proper closed subset of $Y$ at $[1:0]$, by the generic smoothness and freeness argument of that theorem. Its evaluation has the same image at $[0:1]$. Indeed the connected group $\mathrm{GL}_2$ preserves each component, since the closure of its action on the component is irreducible and contains that component.

If the closure of this image has codimension at least two, the initial endpoint bound in the binary coefficient argument gives excess at least two. Explicitly, $r_0>0$ or $h_0>0$ already suffices by the order accounting above, and otherwise smooth lifting at a nonzero initial centre pays the full codimension. In the remaining case the image closure is a prime divisor $D_0$. Both endpoint restrictions are homogeneous and are preserved by the path degeneration with coefficient weights $i^2$. The last coefficient scales by a scalar, which preserves its closed cone. Thus §3 gives excess at least two also for the original jet equations. This proves the desired bound in nine variables.

For $n>9$ restrict every coefficient to a general nine-dimensional linear subspace. The restricted cubic is smooth projectively. The centre Jacobian rank deficiency persists on restriction, and the defining equations and rank minors are homogeneous. The homogeneous dimension comparison therefore transfers the same codimension lower bound, as in the binary coefficient theorem.

The jets are smooth over the smooth locus, and complete intersections. The bound over singular centres proves normality by Serre's criterion. [Ein and Mustaţă, Theorem 1.3](https://arxiv.org/pdf/math/0301164#page=1) now gives terminal singularities of the full coefficient scheme. The punctured coefficient cone is locally a product over the projective coefficient scheme with a smooth one-dimensional torus. Terminality descends through these products by taking products of resolutions and comparing discrepancies. It restricts to the open morphism scheme as well.
