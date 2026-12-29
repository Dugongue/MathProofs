# Nonlinear companion diagrams on prescribed towers

The ground fields in this theorem are fixed before the sets and the maps. Ramification is unrestricted.

**Theorem.** Let $M/K$ be a finite Galois extension of global fields of degree a power of two, with group $P$, possibly nonabelian. Let $\mathcal D$ be an intersection-closed family of normal subgroups including $1$ and $P$. Assume that for each $D\in\mathcal D$ there is an element $a_D\in D$ belonging to no strictly smaller member contained in $D$.

There is a biquadratic extension $N/K$ disjoint from $M$ such that the following holds for *every* diagram of finite pointed sets on the fields $M^D$, with arbitrary pointed maps for inclusions respecting identities and composition. One smooth projective geometrically integral curve over $K$ realizes it as the entire diagram of everywhere locally isomorphic forms, with maps given by extension of scalars. Its geometric automorphisms act freely, have class at most two and exponent dividing four, and have exact field of definition $MN$. The genus can be arbitrarily large. The relative splitting degree four over $M$ is best possible uniformly.

In particular this works on **every chain** of intermediate Galois fields in a Galois extension of degree a power of two, and on the product grid of chains for any collection of jointly linearly disjoint such extensions. For a chain take an element outside the preceding subgroup, and for a product take these elements coordinatewise. This includes all intermediate fields of a prescribed cyclic extension of degree $2^n$, and the Boolean lattice of the composita of any prescribed independent quadratic extensions.

The comparison point is *Prescribing companions of a curve over every intermediate field*, Theorem 2, which gives abelian labels and homomorphisms over all intermediate fields of any finite abelian extension. Here there is a restriction on the subgroup family and the degree, but the maps may be nonlinear. The construction uses the degree-four enlargement idea from that theorem and the quadratic lifting argument of *Arbitrary diagrams of companions of a smooth projective curve*, cited below as the curve lemma. We give the modifications in detail because cyclic local tests and commutativity both require care.

## Local subgroups

Put $T=C_2^2$. Construct $N$ by the two successive single-place quadratic extensions in §5 of the curve lemma, starting with $M$ as previous compositum. Require splitting at all places ramified in $M$, all archimedean places, and at the second step the place ramified in the first quadratic extension. The new ramified places split completely in the previous compositum. This gives
$$
 L=MN,\qquad Q=\operatorname{Gal}(L/K)=P\times T.
$$
Every decomposition group is cyclic or lies in $P\times1$, by considering unramified places, the two new ramified places, and the old ramified places separately.

Call a subgroup small if it is cyclic or lies in $P\times1$. This collection is closed under conjugation and taking subgroups. Call $H=D\times T$ with $D\in\mathcal D$ selected. For a finite $Q$-group $A$, write $\mathcal K(H,A)$ for the classes in $H^1(H,A)$ trivial on all small subgroups of $H$, and $\mathcal L(H,A)$ for the classes trivial on all cyclic subgroups. On identifying everywhere locally trivial classes over $L^H$ with finite cocycles as in §1 of the curve lemma, we have
$$
 \mathcal K(H,A)\subseteq \{\text{everywhere locally trivial classes}\}
 \subseteq\mathcal L(H,A).
$$
We will make the two endpoints coincide.

## Linear presentation

Over $k=\mathbf F_2$ linearize each selected pointed set by taking its nonbasepoint elements as a basis, sending the basepoint to zero. Denote the spaces by $V_H$ and the restrictions by $r_{HJ}$. Enlarge the family by all small subgroups with zero spaces. For a selected $H$ let $P_0$ have one summand $k[Q/H]$ per basis element, taking the direct sum over all selected $H$. For each family member $J$ map $P_0^J$ onto $V_J$ by $\pi_J$, sending singleton orbits from $H$ to the corresponding restricted element and larger orbit sums to zero. A singleton requires $J\le H$ by normality. These maps respect restriction by parity of orbits and conjugation by normality of selected groups.

For all family members $J$ take a summand $k[Q/J]$ in $P_1$ per basis vector of $\ker\pi_J$. Map its generating coset to that vector by $u:P_1\to P_0$. Then
$$
 u(P_1^H)=\ker\pi_H
$$
for every family member $H$. The summands for $H$ supply the relations. A singleton fixed by $H$ in another summand restricts a conjugated relation since $H\le tJt^{-1}$ for its coset $tJ$. A larger orbit sum gives zero on every fixed basis point by parity. In particular $u$ is onto.

Put $B=\ker u$. The connecting map sends the label $\pi_H(v)$ to the cocycle $z_g=ga-a$ for any $ua=v\in P_0^H$. It gives
$$
 V_H\simeq\mathcal K(H,B)=\mathcal L(H,B).
$$
Indeed each such cocycle is trivial on all small subgroups by the fixed-lift property, and every cyclically trivial class dies in $P_1$ by Shapiro for permutation modules. The kernel is exactly the relation space. The identifications are natural and conjugation on selected labels is trivial.

## A cyclic test of possibly large order

Fix a selected $H=D\times T$ and a basis-coordinate pair $i,j$ at $H$. Choose $t_0\ne1$ in $T$ and a character $\theta:H\to k$ through $T$ with $\theta(t_0)=1$. Put
$$
 U=\langle(a_D,t_0)\rangle.
$$
It is maximal among cyclic subgroups of $H$, since no square has nontrivial projection to $T$. No conjugate of $U$ lies in a proper selected subgroup of $H$, by normality and the hypothesis on $a_D$.

On the permutation basis of $P_0$ let $\lambda_i$ be coordinate $i$ of $\pi_H$ on fixed points and zero elsewhere. This agrees with that coordinate on $P_0^H$. Use the same convention for $j$, and set $w_i=\lambda_i u$, $w_j=\lambda_j u$. They are $H$-invariant and vanish on $P_1^H$ and on $B$.

Let $X$ be the basis of $P_1$. Mark the points whose stabilizer in $H$ is an $H$-conjugate of $U$, and let $\chi$ be their indicator. A point fixed by a conjugate of $U$ is marked or fixed by $H$. Indeed its stabilizer is the intersection of $H$ with a conjugate of a family member. The small members give the assertion by maximal cyclicity, and the selected members by intersection closure and the choice of $a_D$.

There is a bilinear $f$ on $P_1$ with
$$
 f(gx,gy)-f(x,y)
 =\theta(g) w_i(x)w_j(y)(\chi(x)-\chi(y))
 \quad(x,y\in X).
$$
When the coefficient of $\theta$ is nonzero, one point is marked and the unmarked one is not fixed by $H$. Their common stabilizer is a proper subgroup of a conjugate of $U$, hence killed by $\theta$ since all proper subgroups of a cyclic $2$-group consist of squares in that group. Thus the formula is consistent on each orbit of pairs, starting at zero on a representative. Set $s_i(x)=\chi(x)w_i(x)$ and similarly for $j$, extended linearly. We obtain
$$
 f(gb,gc)-f(b,c)=\theta(g)(s_i(b)w_j(c)-w_i(b)s_j(c)).
$$
In particular $E=B\times k$ with multiplication $(b,l)(c,m)=(b+c,l+m+f(b,c))$ is an $H$-group under the componentwise action with trivial second coordinate.

For a selected $J\le H$ take $v\in P_0^J$ and $ua=v$. As in §3 of the curve lemma, $z_g=ga-a$ lifts to the cocycle with central coordinate $k_a(g)=f(a,a)-f(a,ga)$. This follows by expanding the cocycle identity and using invariance of $s_i,s_j,w_i,w_j$. Other lifts differ by characters. For any small $R\le J$ choose $a_R\in P_1^R$ above $v$. The necessary correction for a coboundary on $R$ is
$$
 k_{a-a_R}(g)-k_a(g)
 =\theta(g)\big(s_i(a_R)w_j(a)-w_i(a)s_j(a)\big).
$$
Indeed the witness is $(a-a_R,0)$ and all witnesses above $z|_R$ yield the same coboundary because fixed differences have fixed lifts. The second term is the restriction of a single character on $J$.

For the first term, a nontrivial contribution requires $\theta|_R\ne0$ and an $R$-fixed marked point since larger orbits have even size. Hence $R$ must equal a conjugate of $U$, because it lies inside one and proper subgroups have trivial projection to $T$. In that case $s_i(a_R)=w_i(a_R)=\lambda_i(v)$ since all fixed points are marked or have zero weight. Thus if $J<H$ the first term vanishes on every small subgroup. For $J=H$ it gives on cyclic tests exactly the value $\lambda_i(v)\lambda_j(v)$ on generators of conjugates of $U$ and zero elsewhere. A nonzero such function is not a character. Its support lies over $t_0$, and every element above $t_0$ is a product of two elements over the other two nonidentity elements of $T$.

Consequently cyclically trivial liftability at $J=H$ requires $\lambda_i(v)\lambda_j(v)=0$. When this holds, or when $J<H$, a lift trivial on **all** small subgroups exists.

## Assembly for a nonabelian group

For every pair at every selected $H$ induce $E$ to $Q$ by functions $F(ht)=hF(t)$ with right translation on the argument, and similarly induce $B$. Pull back the product of these extensions along $b\mapsto(t\mapsto tb)$ in each factor, giving $A\to B$ with central kernel a sum of $k[Q/H]$ and an equivariant section as sets.

Here are the precise conjugations in the lifting test. For a selected $D'\le Q$ and representative $t$ of $H\backslash Q/D'$, set $J=D'\cap H$, normal in $Q$. Evaluation at $t$ of a $D'$-cocycle on $J$ uses the action of $g\in J$ through $tgt^{-1}$. Reparametrize by $h=tgt^{-1}$ to use the original action. On $B$ the evaluated cocycle is then
$$
 h\longmapsto t z_{t^{-1}ht}.
$$
For $z_g=ga-a$ this is $h(ta)-ta$, representing $\pi_J(tv)$, exactly the restriction of the original label.

For completeness, before reparametrizing, write $\alpha$ for a $J$-cocycle with the action through $t$. Choose representatives $d_x$ of $J\backslash D'$ with $d_J=1$. Reconstruct on the double coset by
$$
 c(g)(td_x)=\alpha(d_xg d_{xg}^{-1}),
$$
extending by left $H$-equivariance. The cocycle identity follows by factoring at the intermediate representative. Conversely one can normalize $c(d_x)(t)=1$ by changing by the cochain with value $c(d_x)(t)^{-1}$ at $td_x$, which forces this formula. On restriction to $R\le D'$, evaluation at $td_x$ on $R\cap J$ uses the conjugates $d_x g d_x^{-1}$ in $J$. Thus triviality of all component classes on small subgroups gives the same property upstairs, since smallness is preserved by conjugation and intersection. The same argument applies to cyclic tests alone. Necessity follows by evaluating at $t$ on the corresponding subgroups of $J$.

The assembly argument of §4 of the curve lemma now applies. Projected cocycles may be aligned exactly by lifting conjugating elements. On each test subgroup their coboundary witnesses may be aligned by left multiplication by lifts of fixed differences, using the equivariant sections. Two cyclically trivial lifts of the same class agree in cohomology, since after alignment their difference is a cyclically trivial cocycle in a central permutation module. Thus $\mathcal L(D',A)$ injects into $V_{D'}$. The pair tests there allow only zero and individual basis vectors. Each of these passes every test at smaller selected groups since restriction sends a basis vector to zero or one basis vector. All accepted classes lift with triviality on every small subgroup. This proves equality of the two local kernels and realizes the given diagram.

Finally adjoin the additive regular $k[Q]$ factor to obtain faithful action and apply the free curve realization in §5 of the curve lemma. Both the quotient and central kernel of the original extension are elementary abelian, so class and exponent have the asserted bounds. Choose a diagram with at least two elements at $M$. A Galois extension splitting the automorphism group scheme and containing $M$ with relative degree below four would have cyclic Galois group over $M$ and force a singleton there by Chebotarev, proving sharpness. The arguments of *Arbitrary companion diagrams inside one isogeny class of Jacobians* apply unchanged because the splitting group remains a $2$-group. Over number fields the cubic and duality-algebra conclusions of *Complete local genera of singular cubic forms* follow as well. $\square$
