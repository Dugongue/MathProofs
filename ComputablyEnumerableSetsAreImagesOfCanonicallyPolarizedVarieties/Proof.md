# Exact images of points on canonically polarized varieties

Fix a finitely generated field $F$ of characteristic zero. Let $r\ge1$ and identify $\mathbb Q^r$ with the standard affine rational points in $(\mathbb P^1)^r$.

**Theorem.** A set $S\subseteq\mathbb Q^r$ is computably enumerable if and only if there is a smooth projective geometrically integral $X/\mathbb Q$ with ample canonical bundle and a morphism $f:X\to(\mathbb P^1)^r$ over $\mathbb Q$ such that
$$
f(X(\mathbb Q))=f(X(F))=S .
$$
Here computability uses ordinary rational coordinates. Equality concerns the entire image, so there are no extra values at infinity or over the larger field. One can take $X$ to be a smooth ample hypersurface in a product of projective spaces and curves of genus at least two, with $f$ a coordinate projection. For $r=1$ all but finitely many geometric fibres are smooth, connected and canonically polarized.

**Fixed family consequence.** For a fixed $F$ there is one smooth projective morphism over a nonempty open $U\subset\mathbb P^1_{\mathbb Q}$ with geometrically integral canonically polarized fibres such that deciding the existence of an $F$-point on the fibre at an integer of $U$ is computably enumerable complete. This holds simultaneously over all intermediate fields $\mathbb Q\subseteq E\subseteq F$. The family and parameter encoding can be taken the same for all these fields.

The arithmetic input is the rational predicate and number-field theorem of [Jaswal–Ryan, Lemma 2.10(b) and Theorem A](https://hexagonmath.org/pdf/2612.01489v1), with the preprint dependencies of those results, including the abc input for general number fields. The arithmetic appendix gives the passage to $F$. We also use [Poonen, *Existence of rational points on smooth projective varieties*, Theorem 1.3](https://arxiv.org/abs/0712.1782).

## 1. Affine equations with rational witnesses

The converse direction of the theorem is immediate by enumeration of rational projective coordinates and evaluation of $f$. For the forward direction let $K$ be the number field of constants in $F$. The appendix constructs a polynomial over $\mathbb Z$ defining $\mathbb Z$ inside $F$ with integer witnesses on integers.

Represent $S$ by its computably enumerable set of numerator and nonzero denominator tuples over $\mathbb Z$, using one denominator per coordinate. By the Davis–Putnam–Robinson–Matiyasevich theorem this set is a projection of an integer polynomial zero set over $\mathbb Z$. Constrain every integer variable in that representation using the appendix polynomial. Add equations $d_j t_j=n_j$ and $d_j h_j=1$ for each coordinate. This gives a closed affine scheme $V\subseteq\mathbb A^m_{\mathbb Q}$ whose projection onto the first $r$ coordinates has image $S$ over both $\mathbb Q$ and $F$. In particular every desired tuple has rational witnesses, and every solution over $F$ has a desired tuple as its projection.

## 2. Keeping points away from infinity

We construct a projective map $g:G\to\mathbb P^1$ over $\mathbb Q$ with
$$
\mathbb A^1(\mathbb Q)\ \subseteq\ g(G(\mathbb Q)),\qquad
\infty\notin g(G(F)).
$$
We need only rational lifts. Asking for lifts of arbitrary elements of $F$ would be a different requirement.

Take a smooth geometrically integral projective $K$-model $M$ of $F$, allowing $M=\operatorname{Spec}K$ for transcendence degree zero. A closed point gives a finite extension $L/K$ with $M(L)\ne\varnothing$. Poonen's theorem applied to the affine line inside the projective line over the number field $L$ gives a projective morphism $h:H\to\mathbb P^1_L$ with $h(H(L))=\mathbb A^1(L)$. Put
$$
G=\mathbb P^1_{\mathbb Q}\times_{\operatorname{Res}_{L/\mathbb Q}\mathbb P^1_L}
\operatorname{Res}_{L/\mathbb Q}H,
$$
using the diagonal map and the Weil restriction of $h$. This is projective, as one sees after a finite Galois extension splitting the restrictions by descending the exterior product of conjugate ample bundles. Every rational affine input has an $L$-lift, hence a $\mathbb Q$-lift in $G$.

An $F$-lift of infinity would give a point of $H_\infty$ over $F\otimes_{\mathbb Q}L$ and therefore over its quotient $F\otimes_K L=L(M_L)$, a field by geometric integrality. A rational map from $M_L$ to the proper $H_\infty$ implies an $L$-point of $H_\infty$ by Lang–Nishimura, since $M_L$ has a smooth $L$-point. Equivalently one may take a smooth curve through this point meeting the domain of the map and extend along the curve by properness. This contradicts Poonen's property.

Take the closure $\overline V$ in $(\mathbb P^1)^m$ and form
$$
W=\overline V\times_{(\mathbb P^1)^m} G^m.
$$
Over $F$ every coordinate lies in the affine chart, where the defining equations are precisely those of $V$. Conversely every rational solution lifts coordinate by coordinate. So $W$ is projective with the two required images under projection to the first $r$ projective lines. It can be singular and disconnected.

## 3. Smoothness and ampleness without changing the two images

We prove a general replacement statement. Embed $W$ by its graph as a closed subscheme of
$$
A=(\mathbb P^1)^r\times\mathbb P^a,
$$
where we may enlarge $a$ to be at least two. We will replace $W$ by a smooth ample hypersurface in $A\times B$ whose points project exactly to $W$ on both fields. The auxiliary variety $B$ will be a product of curves with only finitely many $F$-points.

First define $W$ set-theoretically by finitely many multihomogeneous equations over $\mathbb Q$ of the same positive multidegree, by multiplying each by all monomials needed to reach a common multidegree. Such a list exists, for example by twisting the ideal sheaf by a sufficiently high power of a very ample bundle. Include zero equations if necessary. These equations can be combined into one form $H_0$ of arbitrarily large positive multidegree with the same zero set on $F$-points. Indeed choose a prime $p$ unramified in $K$. It is not a square in $F$, since a square root would be algebraic over $\mathbb Q$ and $p$ has valuation one at primes above it in $K$. Pad the list to a power of two and replace pairs $(U,V)$ by $U^2-pV^2$ until one form remains, then raise to a high power. This works also on $\mathbb Q$-points. Let $\mathcal H$ be the resulting very ample line bundle, chosen with $\omega_A\otimes\mathcal H$ ample. The zero form is permitted when $W=A$.

Now choose a smooth projective geometrically integral curve $C/\mathbb Q$ with a rational point and genus greater than both one and the genus of a general complete intersection curve on $M$ when $\dim M>0$. For $\dim M=1$ use the genus of $M$ itself. For instance take the smooth model of $y^2=x^{2h+1}-1$ for sufficiently large $h$. We have $C(F)=C(K)$, since a nonconstant rational map $M\dashrightarrow C$ restricts to a nonconstant map from a general complete intersection curve, contrary to Riemann–Hurwitz. The restriction argument is given in the appendix. Hence $C(F)$ is finite by Faltings.

Put $B=C^b$ for $b>\dim A$, and let $T\subset B$ be the finite reduced closed subscheme over $\mathbb Q$ consisting of the images of all $K$-points, including the rational base point. Thus every $F$-point of $B$ factors through $T$. Choose a sufficiently high power $\mathcal M$ of an ample bundle on $B$. Consider sections of $\mathcal H\boxtimes\mathcal M$ whose restriction to $A\times T$ is $H_0$ times a chosen trivializing section of $\mathcal M|_T$. Such sections exist over $\mathbb Q$ by Serre vanishing. Moreover first derivatives in all $b$ directions of $B$ can be freely prescribed as sections of $\mathcal H$ at the geometric points of $T$, by surjectivity of restriction to the first infinitesimal neighbourhood of $T$. These derivative statements are in local trivializations, with values fixed beforehand.

A general such section cuts out a smooth divisor $X$. Off $A\times T$, variations through zero restrictions generate the line bundle since $\mathcal I_T\otimes\mathcal M$ is globally generated. Bertini applies there to the linear system spanned by one prescribed section and these variations, normalizing the coefficient of the prescribed section to one when its restriction is nonzero. On each slice over $T$, for a fixed geometric $a_0\in A$, vanishing of all $b$ normal derivatives imposes $b$ independent conditions, since $\mathcal H$ is globally generated. As $b>\dim A$, incidence dimension shows that a general choice avoids such vanishing everywhere on the finitely many slices. This argument also covers $H_0=0$. All required conditions are open and can be met over $\mathbb Q$ by density.

The divisor is ample and geometrically connected by connectedness of ample divisors in dimension at least two. Smoothness makes it geometrically integral. Adjunction makes $\omega_X$ ample by the choices of $\mathcal H,\mathcal M$. Every $F$-point projects to a zero of $H_0$ and hence belongs over $W(F)$. Conversely pairing any point of $W$ with the fixed rational point of $B$ gives a point of $X$ over the same field. This proves equality of point images for both fields, including if $S$ is empty.

## 4. A fixed family

For $r=1$, projection to $\mathbb P^1$ is surjective since the restricted bundle on every ambient fibre $\mathbb P^a\times B$ is ample, so a restricted section cannot be nowhere vanishing. By generic smoothness and properness, after removing finitely many geometric parameters the morphism is smooth. Its fibres there are ample divisors in $\mathbb P^a\times B$, hence geometrically connected, smooth and geometrically integral. Their canonical bundles are ample by adjunction.

Take $S$ to be a computably enumerable complete subset of $\mathbb N$. Removing finitely many parameters preserves many-one completeness. Explicitly replace each excluded integer in a reduction by a fixed permitted yes or no instance according to its membership, using a finite table. For all intermediate fields the image equality is forced by the two endpoint equalities. Thus the same parameter set and the same reduction work simultaneously. This is an existence statement for fixed $F$, without claiming a uniform algorithm for finding the finite table or the model as $F$ varies.

## Appendix. The arithmetic passage to function fields

We give the argument for rational witnesses, which suffices here. In Section 1 rational witnesses for membership in $\mathbb Z$ are enough, since the inputs and numerators take integer values. An optional final step gives integer witnesses as well.

**Odd poles.** By [Jaswal–Ryan, Section 2.4, Lemma 2.10(b)](https://hexagonmath.org/pdf/2612.01489v1), the following existential test $\Phi(b)$ admits rational witnesses when $0<b<1$ is rational with square reduced denominator, $v_2(b)\ge4$ and $v_p(b)\ge2$ at $3,5,7,17$. Choose $\epsilon$ from $\{1,2,3,5,6,7,10,14\}$ or its multiple by $17$. With $B=\epsilon b$ and $H=B(B-b^2)$ require $BrH\omega\ne0$ and that
$$
B(B-r)(B+r),\qquad B(B\omega^2-rH)(B\omega^2+rH)
$$
be squares for some $r,\omega$. At a valuation trivial on $\mathbb Q$, this excludes negative odd valuation of $b$. Otherwise $v(B)=v(b)$ and $v(H)=3v(b)$, so exactly one of $r,rH$ has even valuation. Take $(X,L)=(B,r)$ or $(B\omega^2,rH)$ accordingly, multiplying the second square by $\omega^2$ if needed. Then $X(X-L)(X+L)$ has odd valuation $v(X)+2\min(v(X),v(L))$, impossible.

**Constant points.** In positive transcendence degree write $g$ for the genus bound on the curve sections of $M$ used above. Choose $4g+1$ elliptic curves
$$
E_i \colon\quad d_iY^2=X^3-X
$$
with different square classes of $d_i$ over $K$ and infinite-order rational points. Take $d_i=p^3-p$ for successive primes unramified in $K$ avoiding previous $d_j$. The valuation above $p$ distinguishes the new class. The points $(p,1)$ become $(p,\sqrt{p^3-p})$ on $E:Y^2=X^3-X$ and only finitely many are torsion by Northcott's theorem for the canonical height and bounded degrees.

On any smooth projective geometrically integral curve $D/K$ of genus at most $g$, some $E_i$ has only constant $K(D)$-points. Otherwise mapping $D$ nontrivially to every $E_i$ gives nonzero homomorphisms $J_D\to E$ over $\bar K$ transforming by distinct quadratic characters. These are linearly independent over $\mathbb Q$ by character projection for the finite multiquadratic Galois group. But the rational homomorphism space has dimension at most $4g$, by the action on first rational homology after embedding in $\mathbb C$.

**An existential set between $\mathbb Q$ and $K$.** Choose even $\nu>4g+4$, $m_0=3570=2\cdot3\cdot5\cdot7\cdot17$ and put $D_s=m_0\prod_{j=0}^{\nu-1}(s-j)$. Require $D_s\ne0$ and, for every $i$, an affine point of $E_i$ with
$$
y_i=1/X_i,\quad u_i=D_s/(D_s+y_i^2),\quad
b_i=2D_s/(D_s+u_i^2)^2,\quad \Phi(b_i).
$$
Call this test $T(s)$ and require all denominators nonzero.

Over $K(D)$ choose the index with only constant points. Its $y_i$ is a geometric unit. An odd-order zero of $D_s$ would force $u_i$ and $D_s+u_i^2$ to have that same order and $b_i$ to have a negative odd valuation. Thus every zero of every $s-j$ has even order. A nonconstant $s$ of degree $n$ gives ramification at least $\nu n/2$ over those $\nu$ values, exceeding $2g-2+2n$ by the choice of $\nu$. Hence $s\in K$.

The same holds over $F$. Restrict a putative nonconstant function and witness tuple to a general smooth geometrically integral complete intersection curve over $K$ by Bertini. On a dense open the witnesses are regular and nonvanishings hold. A general section curve meets this open and preserves nonconstancy. In fact choose two different geometric values attained there. The closures of corresponding fibre divisors each meet a general section curve by positivity of degree, and their boundaries of codimension at least two are avoided. These open conditions admit hyperplanes over $K$ by density. This also proves the restriction assertion in Section 3 for maps to a curve. When the model has dimension one no slicing is needed.

For each $a\in\mathbb Q$ choose $s=N+1/m_0^h$ with $h$ large enough for $v_p(s)<\min(0,v_p(a))$ at $p\mid m_0$ and $N$ large enough that both $D_s,D_{s+a}>2$. For either $z=s,s+a$ put $D'=D_z$. Choose for each $i$ a nonzero multiple of its infinite-order rational point sufficiently close to the identity at every prime where $v_p(D')>0$ that $v_p(y_i)>v_p(D')$ there. This is possible by compactness of the finite product of local elliptic groups and the vanishing of $1/X$ at the identity. A nonzero multiple is affine and cannot have $X=0$ since that gives torsion.

Then $0<b_i\le2/D'<1$. Where $v_p(D')>0$, $u_i$ is a unit and $b_i$ integral. At $p\mid m_0$ the valuation $A=v_p(D')=1+\nu v_p(z)$ is negative odd, so $v_p(b_i)=v_p(2)+A-2\min(A,2v_p(u_i))\ge v_p(2)+\nu-1$. At remaining primes $v_p(D')$ is even because its negative values away from $m_0$ are $\nu v_p(z)$. Thus all poles of $b_i$ have even order. The rational input above applies simultaneously. We have shown that
$$
D_0=\{a : \exists s,\ T(s)\land T(s+a)\}
$$
contains $\mathbb Q$ with rational witnesses and is contained in $K$ over $F$. If $F=K$ simply take $D_0=F$.

**Integers.** Take the Diophantine definition of $\mathbb Z$ in $K$ from Jaswal–Ryan Theorem A. Replace every witness by a linear combination of a rational basis of $K$ with variable coordinates, leaving the input $x$ as a scalar formal variable. Expand the polynomial over this basis and require all coordinate polynomials to vanish. At integer $x$ there are rational coordinates by basis independence. Conversely, for $x$ and coordinates in $K$, their simultaneous vanishing implies the original equation by summing against the basis. Require $x$ and all coordinates in $D_0$. This defines $\mathbb Z$ over $F$ with rational witnesses at all integers.

Turn nonvanishing into inverse equations and finite disjunctions into systems using idempotent branch selectors summing to one. Clear denominators and combine equations as in Section 3. For integer witnesses choose distinct primes $p,q$ unramified in $K$ with $p\equiv1\bmod 8$, $q\equiv1\bmod 8p$ using Dirichlet. Then $\Gamma(t)=(t^2-p)(t^2-q)(t^2-pq)$ has no root in $F$ by the valuations in $K$ but has a root modulo every positive integer. At odd primes away from $pq$ at least one unit is a square, at $p,q$ use reciprocity, and at two use $p\equiv1\bmod 8$. Hensel lifting and the Chinese remainder theorem give the assertion. For the resulting equation $G(x,w)=0$, replace it by $\Gamma(t)^e G(x,A/\Gamma(t))=0$ where $e$ is its total degree in $w$. Take integral $t$ with $\Gamma(t)$ divisible by a common denominator of a rational witness and put $A=\Gamma(t)w$. Conversely division is always allowed over $F$. This proves the promised arithmetic input.
