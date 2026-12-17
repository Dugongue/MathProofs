# Two marked points suffice for undecidable interpolation into one smooth hypersurface

**Theorem.** There exist a fixed smooth projective surface $X$ over $\mathbb Q$, a fixed smooth geometrically integral hypersurface $H\subset\mathbf P^N_{\mathbb Q}$ with ample canonical bundle, distinct points $A,B\in X(\mathbb Q)$, a point $C\in H(\mathbb Q)$ and a closed immersion $i:E\hookrightarrow H$ of an elliptic curve avoiding $C$, all defined over $\mathbb Q$. Fix a point $P\in E(\mathbb Q)$ of infinite order. For positive integers $n$ the problem
$$
 \exists g:X_{\mathbb C}\longrightarrow H_{\mathbb C}
 \quad\text{a morphism with}\quad
 g(A)=C,\qquad g(B)=i([3n]P)
$$
is computably enumerable complete. The following assertions hold simultaneously.

* Every such complex morphism is a closed embedding defined over $\mathbb Q$.
* Every input admits an interpolating rational map over $\mathbb Q$ regular off a single fixed rational point of $X$ different from both marks.
* One choice works for all computably enumerable subsets of $\mathbb N$. For each such set some progression $n=2^j(2m+1)$ gives exactly that set of successful $m\ge0$.

There is no degree constraint, no requirement to respect a projection, and no condition on any other value of the map. The theorem uses the simultaneous confinement theorem of Ganz, specified below. The preliminary construction with a possibly singular projective target is independent of that input.

## A surface and two independent constraints

Let
$$
 E \colon y^2+xy+5y=x^3,\quad T=(0,0),\quad P=(2,1)
$$
with origin $O$ at infinity. The tangent $y=0$ shows that $T$ has order three. The discriminant is $5^3(1-27\cdot 5)$ and $c_4=-119$, so the rational $j$-invariant is nonintegral. By integrality of singular moduli, $\operatorname{End}_{\mathbb C}E=\mathbb Z$. The tangent at $P$ has slope $11/9$, giving $x(2P)=-104/81$. In the coordinates $U=4x,V=8y+4x+20$ the equation is $V^2=U^3+(U+20)^2$. Putting $X'=9U+3,Y'=27V$ yields a short integral Weierstrass equation, and $X'(2P)$ is nonintegral. The Nagell–Lutz theorem gives the required infinite order.

Write $x,y$ henceforth for the two **points** of $E$ in the product $E^2$. Set
$$
 X=\operatorname{Bl}_{(O,O)} E^2,\qquad A=(T,T),\qquad B=(P,2T).
$$
Use coordinates $(p,q,u,v_1,\ldots,v_l)$ on $V_0=E^{3+l}$. At $A$ prescribe $(T,T,O,O,\ldots,O)$ and at $B$ prescribe $(P,2T,[3n]P,O,\ldots,O)$. The latter lies on a copy of $E$ obtained by varying $u$ freely.

Take the closure $V$ of the graph on the common domain of the three rational maps given by projecting to the indicated coordinates and lifting to the blowup of their common origin in that product:
$$
 (p,q),\qquad (p,u),\qquad (q,v_1,\ldots,v_l).
$$
Thus $V$ is a closed subvariety of $V_0$ times three blowups. It carries a morphism to $X$ from the first blowup. Above $p,q\ne O$ it is unchanged, so both prescriptions lift uniquely, including the full copy of $E$.

**Rigidity.** Every interpolating morphism $X_{\mathbb C}\to V_{\mathbb C}$ has coordinates
$$
 p=x+[a]y,\quad q=y,\quad u=[3n]p,\quad v_i=[3m_i]q
 \qquad (a\in3\mathbb Z,\ m_i\in\mathbb Z).
 \tag{1}
$$
Conversely all these formulas lift uniquely and their projections to $X$ are automorphisms.

Indeed each elliptic coordinate descends to $E^2$. It is constant on the exceptional line by Riemann–Hurwitz, and the reduced graph image over $E^2$ is finite birational over a normal variety, hence an isomorphism. By rigidity of abelian varieties each coordinate is a translation of an integral linear combination of $x,y$. Subtract the two prescribed values. For a row with coefficients $r,s$ the difference is $[r]P+[s-r]T$. Comparing the infinite-order and torsion parts and then substituting at $A$ gives zero translations and
$$
 p=x+[a]y,\quad q=[b]y,\quad u=[3n]x+[c]y,\quad v_i=[d_i]y,
 \qquad a,c,d_i\equiv0,\ b\equiv1\pmod 3.
$$

For two integral rows of nonzero determinant $D$, the resulting isogeny of $E^2$ has $D^2$ distinct kernel points by Smith normal form. If it lifts from $X$ to the blowup of the target origin, then $|D|=1$. Otherwise a kernel point away from the source origin has pullback ideal the maximal ideal of a smooth surface point, since the isogeny is étale. This ideal is not principal, whereas the transformed ideal on the blowup is locally principal. Applied to $(p,q)$ this gives $b=1$. For $(p,u)$ the determinant $c-3na$ is divisible by three, so it must vanish. This proves (1).

Conversely the shear $(x,y)\mapsto(p,q)$ induces an automorphism of $X$. The two remaining blowups lift by the principal ideals of $p=O$ and $q=O$, respectively. The resulting morphism lands in the graph closure by density and is unique by separatedness. After the shear, it is a section over $X$.

## Imposing any integer polynomial with a single missing point

Choose $f\in\mathbb Z[z,w_1,\ldots,w_l]$. We modify the target to allow exactly the rows in (1) satisfying $f(n,m)=0$. This step adapts the exceptional-divisor argument in [Undecidable existence of a global quotient in a smooth family of stable bundles, Sections 10–11](../UniversalRank/Geometry.md). Here the two separate row blowups make independent input and witness coefficients accessible at the same exceptional divisor.

Write $L\subset X$ for the exceptional line with homogeneous tangent coordinates $[p:q]$, using the same local parameter at $O$ on every copy of $E$. Over $L$ take the open charts of the last two blowups where the leading coordinates $p$ and $q$, respectively, give the distinguished generators of the blown-up ideals. More precisely, restrict first to neighborhoods of the origins in the $(p,u)$ and $(q,v)$ products with a common regular parameter on each factor vanishing only at $O$, then take these two blowup charts. On their intersection the regular ratios are
$$
 U=t(u)/t(p),\qquad V_i=t(v_i)/t(q).
$$
They are chart coordinates even above points where the denominators vanish. Every section (1) after reparametrization by the shear lies in these charts along the whole line $L$, including its two axial directions. In fact the ratios on the section are regular functions of $p$ or $q$ near $O$ with values $3n$ and $3m_i$ at $O$, by differentiation of integer multiplication.

Let $D$ be the inverse image of $L$ on $V$. It is an effective Cartier divisor because $V$ is integral and dominates $X$. Inside the indicated open charts take the closed subscheme of $D$ given by
$$
 f(U/3,V_1/3,\ldots,V_l/3)=0
$$
and let $W$ be its scheme-theoretic closure in $V$. Blow up $W$, writing $D'$ for the strict transform of $D$. Finally blow up the intersection of $D'$ with the inverse image of the point $R=[1:1]\in L$. Call the projective result $Z$. The two prescribed images and the entire varying elliptic curve remain in the unchanged open.

If $f(n,m)=0$, the section over $X$ pulls the ideal of $W$ back to the ideal of $L$. Indeed along $L$ the extra equation vanishes identically, and away from $L$ there is no centre. Thus the section lifts. Its lift misses $D'$ because the local equation of $D$ generates the pulled-back ideal, and on the corresponding blowup chart the strict transform of $D$ is absent. The last blowup changes nothing along the lift.

If $f(n,m)\ne0$, the section misses $W$ along all of $L$. Near the image of $R$ the first blowup is an isomorphism and $D'=D$. The last centre therefore has pullback the maximal ideal of $R$ on the smooth surface $X$. This excludes any lift. Conversely the section still lifts everywhere off $R$. For this last assertion one can always take $a=0$ and $m=0$, so the missing point is independent of $n$ even in the original source coordinates.

Every possible lift is unique by separatedness on the dense unchanged open. Its projection to $X$ is the shear automorphism. A section of a separated morphism is a closed immersion, so every interpolating morphism into $Z$ is a closed embedding. The integer formulas and the unique blowup lifts are defined over $\mathbb Q$.

## Passing to one smooth hypersurface

Embed $Z$ in projective space. Apply [D. Ganz, Stable maps of every degree and entire curves on a smooth hypersurface, Theorem 1.1(i)](https://hexagonmath.org/pdf/2612.01836v1#page=5) over $\mathbb Q$ with genus bound one and sufficiently large ambient space and degree. The preprint gives a smooth geometrically integral hypersurface $H$ with ample canonical bundle containing $Z$, in which every integral geometric curve of normalization genus at most one lies in $Z$. This is the only external hypersurface realization needed.

Every nonconstant morphism $X_{\mathbb C}\to H_{\mathbb C}$ factors through $Z_{\mathbb C}$. On the open product $(E\setminus\{O\})^2$ any two points can be connected by two coordinate elliptic curves on $X$ meeting there. Each nonconstant restriction has image in $Z$ by Riemann–Hurwitz and confinement. If some point of the open product maps outside $Z$, both curves through it must map constantly, and the same reasoning at the intermediate points forces constancy on the open product. Density gives the assertion, including scheme-theoretic factorization since $X$ is reduced. The two prescribed images are distinct, so this applies to every interpolating morphism.

Finally choose a universal enumerable list $(S_j)$ and apply the Davis–Putnam–Robinson–Matiyasevich theorem to
$$
 \{2^j(2m+1):m\in S_j\}.
$$
Use four squares to replace nonnegative existential witnesses by integer ones. This fixes one polynomial $f$ and all the varieties above. Existence of an interpolating morphism is exactly integer solvability of this polynomial at $n$. Enumeration of integer witnesses gives the upper bound, and the progressions give completeness.

The same equivalence holds for holomorphic maps between the complex projective manifolds by algebraicity of their graphs. In particular the decision problem stays unchanged if one requires a holomorphic embedding.
