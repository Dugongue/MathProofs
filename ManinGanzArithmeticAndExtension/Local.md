# Natural local equivalence and the exact finite descent set of a smooth integral family

## 1. The question and the answer

For any polynomial $P$ over $\mathbb Z$ in $m$ variables $x$, take the scheme $\mathcal X$ over $\mathbb A^m_{\mathbb Z}$ with eleven additional coordinates $s_1,\ldots,s_8,z,v,w$ and one equation.
$$
Q=\sum_{i=1}^8s_i(s_i-1)+8P(x)^2(2z-1)^2,\quad H=Q(Q+1),\qquad w^2=H(1+Hv).
\tag{1}
$$
The starting example in [*A root-system dichotomy for arithmetic in group cores*, Theorem C](https://github.com/Dugongue/MathProofs/blob/9685fd7e5f4bf3146dc3b2672ed7d83790c6e4e8/ManinGanzRestrictionAndArithmetic/Reductive.md) has the point counts of affine space over every finite ring. We ask whether these bijections can be made natural and how much of the integral image survives descent. We include the arguments needed from the starting example.

Write $X=\mathcal X_{\mathbb Q}$ and $\mathcal D=\{Q=w=0\}\subset\mathcal X$, with $v$ free. For a condition $C$ on adèles let $I(C)$ be the finite components of adelic points in $C$ integral at every finite place. The real component may vary. Torsors, twists and Brauer groups in the descent conditions are taken over the **generic fibre**. Finite descent requires an adelic lift to some global twist of each finite étale torsor. For étale Brauer–Manin descent the adelic lift must also be orthogonal to the Brauer group of that twist.

**Theorem.** The morphism $\mathcal X\to\mathbb A^m_{\mathbb Z}$ is smooth of relative dimension ten with geometrically integral rational fibres.

1. Its integral image is exactly $P(x)=0$. It is surjective on points over every proper overring of $\mathbb Z$ in $\mathbb Q$.
2. Its functor of points on finite commutative rings with identity is **naturally isomorphic over the base** to that of a trivial affine ten-space bundle. This also works on henselian local rings with local homomorphisms.
3. There is an equality of sets including all auxiliary coordinates,
$$
I(\text{étale Brauer–Manin})=I(\text{finite descent})
=I(\text{finite metabelian descent})=\prod_p\mathcal D(\mathbb Z_p).
\tag{2}
$$
   The third test uses only finite group schemes whose geometric groups have abelian commutator subgroup. The right side projects onto every $x\in\widehat{\mathbb Z}^{\,m}$.
4. The geometric étale fundamental group of $X$ is the profinite completion of the infinite dihedral group. Its geometric Brauer group vanishes. Ordinary Brauer–Manin together with **all** finite abelian descent and any fixed finite list of additional finite torsors tested for adelic lifts admits strictly more finite points than (2).
5. One double cover suffices for equality in (2) if one tests the **algebraic Brauer group upstairs** on the lifts to global twists. This degree is minimal.

The last assertion does not include a further Brauer test upstairs on each lift. All statements apply also to $m=0$ with $P$ an integer, allowing a fixed integer input. For background see [Colliot-Thélène and Xu on integral points](https://arxiv.org/abs/0712.1957), [Stoll on finite descent](https://arxiv.org/abs/math/0606465) and [Colliot-Thélène and Skorobogatov on Brauer groups](https://wwwf.imperial.ac.uk/~anskor/brauer.pdf).

## 2. The integral image

For integer inputs $Q\ge0$. The factors $H,1+Hv$ are coprime, so if $H>0$ and their product is a square then $H$ is a square. This contradicts $Q^2<H<(Q+1)^2$. Hence $Q=0$, forcing $P(x)=0$ because $2z-1$ is odd. Conversely set all extra coordinates zero.

If 2 is a unit, take $z=1/2$ and the other extra coordinates zero. Otherwise put $A=P(x)$ in the proper overring. A fraction in lowest terms generates the inverse of its denominator by Bézout, so there are arbitrarily large odd positive integer units $h$ with $hA$ integral. Put
$$
q=(h-h^{-1})^2/4,\quad w=(h^2-h^{-2})/4,\quad v=z=0.
$$
Then $w^2=q(q+1)$ and $w$ lies in the ring since $4\mid h^4-1$. Choose $h$ large enough that $8L=(h^2-1)^2-32(hA)^2+8h^2$ is positive. It is divisible by eight. Write $L-1$ as a sum of four integer squares $a_j^2$. The eight numbers $t_i=2a_j\pm1$ have sum of squares $8L$. Setting $s_i=(h+t_i)/(2h)$ gives $Q=q$ by $4h^2s_i(s_i-1)=t_i^2-h^2$.

Use the $v$ derivative for smoothness off $H=0$. At $H=0$ the relative differential of $H(1+Hv)-w^2$ is $(2Q+1)dQ$. In characteristic two the $s_1$ derivative of $Q$ is one. In every other characteristic simultaneous vanishing of the $s_i$ and $z$ derivatives forces $Q=-2$, distinct from both $0$ and $-1$. This proves smoothness. On each geometric fibre the equation is primitive of degree one in $v$, since $H^2$ and $H-w^2$ are coprime polynomials. The chart $H\ne0$ gives rationality with coordinates $s,z,w$.


## 3. Natural isomorphism on local rings

Write $u=(s_1,\ldots,s_8,z)$ and fix $x$. The input is $(u,t)$ over a henselian local ring $R$. Put $h=H(x,u)$. For $h$ a unit return $u,w=t,v=(t^2-h)/h^2$. This part is inverted by forgetting $v$.

Otherwise take the first coordinate $j$ of $u$ where the partial derivative of $H$ is a unit, which exists by §2. Put $w=h$ and $v=t$. Solve
$$
H(x,u')+tH(x,u')^2=h^2
$$
by altering only coordinate $j$, keeping its residue unchanged. The prescribed residue is a simple root, so there is a unique solution by Hensel's lemma. Return $(u',v,w)$.

Conversely, given a point with $H(x,u')$ reducing to zero, $w$ also reduces to zero. Use the same first unit derivative and solve $H(x,u)=w$ in coordinate $j$ with the prescribed residue. Set $t=v$. Uniqueness makes these maps inverse. The residues determine both the case and the chosen coordinate, and local homomorphisms induce injections of residue fields. Thus all choices commute with local homomorphisms.

Every finite ring is a product of local Artin rings. A homomorphism to a local factor selects exactly one source factor by idempotents, and the resulting map is local since the source maximal ideal is nilpotent. Applying the construction on factors gives naturality for **all** morphisms of finite rings. The zero ring gives a singleton on both sides.

In particular the functors have the same diagrams of congruence reductions, extensions of scalars and actions of automorphisms of finite rings. Over complete discrete valuation rings the bijections preserve congruence in both directions at all levels. The construction works universally in $P(x)$ as a parameter. Its branching depends on the residue, and does not give a scheme isomorphism.


## 4. Two meridians

Put $B=\mathbb A^{m+9}_{\mathbb Q}$ with coordinates $x,u$. Write $D_0,D_{-1}$ for the disjoint smooth divisors $Q=0,-1$ in $B$. Complete the squares over $\mathbb C$. Each level has equation
$$
u_1v_1+u_2v_2+u_3v_3+u_4v_4=f(x,z)
$$
in new hyperbolic coordinates obtained from the eight squares. Its chart $u_1\ne0$ is a product of $\mathbb G_m$ and affine space. Its complement is an irreducible reduced divisor by the three remaining pairs, using primitivity in $v_2$. The same argument proves irreducibility of the whole level. A meridian of $u_1=0$ generates the fundamental group of the chart and dies in the level. Thus each level is simply connected, as the chart surjects on fundamental groups by general position. Its geometric Picard group vanishes since the chart is factorial and the missing divisor is principal. Its geometric Brauer group vanishes by injection into that of the chart, which is zero by Kummer and comparison. The only geometric units are constants by the same chart and divisor. These arguments work also after adjoining a free variable and over $\overline{\mathbb Q}$ by étale comparison and the same charts. In particular they apply to $D=\mathcal D_{\mathbb Q}$.

Off $H=0$ we have $U=(B\setminus(D_0\cup D_{-1}))\times\mathbb A^1_w$. Its complex fundamental group maps isomorphically by $Q$ onto that of $\mathbb C\setminus\{0,-1\}$. Indeed the chart $u_1\ne0$ has coordinates $u_1,Q$ and free affine coordinates. Its fundamental group surjects onto that of $U$. The $u_1$ loop dies in $U$ since one can take $v_1=0$, use the second pair to fix $Q$ and let $u_1$ run over a disk. The remaining free group on two generators maps isomorphically to the fundamental group of the twice-punctured line.

In $X$ the missing reduced divisors are $D_i\times\mathbb A^1_v$. Near each, $w$ is a parameter normal to it and $Q-i$ is $w^2$ times a unit. Its meridian thus maps to the square of a puncture loop up to conjugacy. Transversality of loops and nullhomotopy disks shows that adjoining the two divisors quotients the fundamental group by exactly the normal closure of their meridians. Consequently
$$
\pi_1(X(\mathbb C))\simeq \langle a,b\mid a^2=b^2=1\rangle.
$$
Riemann existence gives the profinite assertion. The geometric Brauer group of $U$ vanishes by the residue sequence on affine space with these two smooth disjoint levels removed. The geometric residue groups $H^1(D_i,\mathbb Q/\mathbb Z)$ vanish by simple connectivity. Equivalently use finite-coefficient Gysin and Kummer. Hence the geometric Brauer group of $X$ vanishes as well.


## 5. A metabelian family of tests

The finite torsor $T\to X$ is
$$
a^2=Q,\quad b^2=Q+1,\quad c^2=1+Hv,\quad abc=w.
$$
Any two signs act on $a,b$, with their product acting on $c$. At most one of the three squares vanishes. Locally the other two roots are étale choices and the third is determined by the product. Thus this is a $(\mu_2)^2$-torsor. Its two characters are independent by the two meridians in §4. It realizes the full geometric abelianization.

There is a unit $t=b+a$ on $T$ with inverse $b-a$. For $n\ge1$ form $T_n$ by adjoining $s^n=t$. This gives a finite torsor over $X$ with geometric transformations
$$
(a,b,c,s)\longmapsto
(\epsilon a,\delta b,\epsilon\delta c,\zeta s^{\epsilon\delta}),
\qquad \epsilon,\delta\in\{\pm1\},\quad \zeta^n=\delta.
$$
Indeed $t$ goes to $\delta t^{\epsilon\delta}$. These transformations are closed under composition and Galois action and act simply transitively on geometric fibres. The group scheme is an extension of $(\mu_2)^2$ by $\mu_n$, hence metabelian.

Suppose an integral adelic tuple passes all of these tests. For each $n$ choose a lift to a global twist. Its projection to a twist of $T$ has equations
$$
Q=d a'^2,\qquad Q+1=e b'^2,\qquad 1+Hv=de c'^2,\qquad de a'b'c'=w
$$
for global square classes $d,e$. At any finite prime the three left sides are pairwise coprime in the sense that at most one is a nonunit. The other two being units forces the valuations of both $d,e$ even, including when one left side is zero. Thus we may take $d,e=\pm1$ and the primed variables integral everywhere finite. At 2 the integer $Q$ in $\mathbb Z_2$ is even by its definition. The square-class equation forces $4\mid Q$, so $e=1$ by reduction of $Q+1$ modulo four.

Put $L=\mathbb Q(\sqrt d)$, either $\mathbb Q$ or $\mathbb Q(i)$. Over $L$ the two sign characters of the twisting cocycle are trivial. Its restriction takes values in $\mu_n$, so Kummer theory gives $r\in L^\times$ such that at all finite places $\nu$ of $L$
$$
b'+\sqrt d\, a'\in r L_\nu^{\times n}.
$$
Here the primed coordinates at $\nu$ come from the chosen lift at the underlying rational prime. Explicitly, untwist the two signs by the global square roots. In the last coordinate the only twisting left over $L$ is multiplication by roots of unity, which changes the $n$th-power equation by one global factor. Replacing that factor by its inverse amounts to the opposite twisting convention.

The displayed local elements are units since their inverses are $b'-\sqrt d\,a'$. Hence the fractional ideal of $r$ is an $n$th power. Both rings of integers are principal ideal domains. Absorb an $n$th power into the local factors and take $r$ to be a global unit $u$. In these two fields the unit group is finite.


Take $n=j!$ and an infinite subsequence with $d$ and $u$ constant. Fix a finite place $\nu$. There are at most four choices of $b'+\sqrt d\,a'$ there for the fixed underlying point. One choice occurs infinitely often and must equal $u$. In fact its ratio to $u$ is a unit and a $j!$th power for arbitrarily large $j$. Reduction in each finite local unit quotient forces that ratio to be one. Consequently at every finite place
$$
Q=\left((u-u^{-1})/2\right)^2 .
$$
This is either $0$ or $-1$, the latter excluded by evenness at 2. Thus $Q=w=0$ at every finite place. We have proved the upper inclusion in (2) using just these specific towers.

## 6. Sufficiency and the gap at the abelian level

The variety $D$ has a rational point at $s=0,z=1/2,v=0,x=0$. Its geometric simple connectivity implies that any finite torsor restricted to $D$ is pulled back from the ground field. A twist therefore admits a section on all of $D$. Moreover $\operatorname{Br}D=\operatorname{Br}\mathbb Q$ by §4 and Hochschild–Serre, using constant geometric units and vanishing Picard and geometric Brauer groups. Any family in $\prod_p\mathcal D(\mathbb Z_p)$, completed by the real component of the rational point, lifts under that section to an adelic point orthogonal to every Brauer class upstairs by reciprocity. This proves the other inclusion. Every prescribed $p$-adic $x$ admits a point on this stratum. At odd primes use $z=1/2$ with the other extra coordinates zero. At 2 use $z=0$ and solve $s_1(s_1-1)=-8P(x)^2$ by the simple root zero modulo two, setting the remaining coordinates zero.

We next check that every Brauer class on $X$ pulls back to a constant on $T$. In $U$ the geometric Picard group is zero since the coordinate ring is a localization of a polynomial ring. The geometric units split as constants times the free group on $Q,Q+1$, and the geometric Brauer group vanishes by §4. Hochschild–Serre thus writes every class on $U$ as a constant plus cyclic classes
$$
(\chi_0,Q)+(\chi_1,Q+1)
$$
for characters of the absolute Galois group of $\mathbb Q$ with values in $\mathbb Q/\mathbb Z$. Indeed each free unit contributes $H^2(\mathbb Q,\mathbb Z)=H^1(\mathbb Q,\mathbb Q/\mathbb Z)$ via the usual boundary, evaluated on that unit. If the class extends to $X$, its residues at the two reduced divisors vanish. These residues are the restrictions of $2\chi_i$ since each function has order two along its own divisor and zero along the other. Each divisor is geometrically integral, so the restriction of constant characters to its function field is injective. Thus $2\chi_i=0$. Both functions are squares upstairs. Injectivity into the function field on the smooth connected torsor $T$ gives the assertion everywhere.

Every finite abelian torsor on $X$ also becomes geometrically trivial on $T$ by the abelianization calculation. Its pullback there is therefore constant as a torsor. An adelic point lifting to $T$ itself passes all abelian descent tests and ordinary Brauer–Manin simultaneously.

Take the adelic point of §6 on $D$ with $x=0$ and with $v=w=0$ everywhere. It lifts to $T$ with $a=0,b=c=1$. At one odd prime change only that local point. Take $h$ arbitrarily close to 1 with $h\ne\pm1$, and put
$$
a=(h-h^{-1})/2,\quad b=(h+h^{-1})/2,\quad c=1,\quad w=ab.
$$
Keep $v=0,z=1/2$. Solve $s_1(s_1-1)=a^2$ near zero and set the other $s_i$ zero. This is still integral there and lifts to $T$, but $Q$ is nonzero there. A fixed finite collection of other finite torsors has twists admitting lifts at the original tuple by the sections on $D$. The local maps of those twists are étale, so the same twists admit local lifts after a sufficiently small perturbation. All other places are unchanged. This proves the strictness assertion.

## 7. Consequences

The integer image can be any prescribed polynomial zero set. Applying the Davis–Putnam–Robinson–Matiyasevich theorem and four squares, take $P(k,x)$ representing any computably enumerable set by existential integer $x$. Holding $k$ fixed produces a family of one dimension independent of $k$. Existence of an integral point has precisely the chosen decision problem. For every $k$ the finite-ring functor agrees naturally with that of affine space of that dimension and the integral étale Brauer–Manin set projects onto every profinite input. In particular no algorithm decides integral solvability in this class, even with all these promises.

There is a distinction between two ways of adding local information. The full diagram of finite-ring points has lost the equation. Metabelian descent on the generic fibre still detects the exact closed stratum $Q=w=0$ at all finite places. Even this stronger restriction leaves all profinite $x$ available. The final restriction on a single integral $x$ comes from nonnegativity and discreteness of the integers in the real field. No announced arithmetic estimate is needed.

## 8. A single double cover and its algebraic Brauer group

Quotient $T$ by simultaneous sign change of $a,b$. The resulting double cover $C$ has $u=ab,\gamma=c$ and equations
$$
u^2=H,\qquad \gamma^2=1+Hv,\qquad u\gamma=w.
$$
One of the two radicands is always nonzero. Both meridians map to the nonidentity element of the two-element group, so the geometric fundamental group upstairs is procyclic by §4. Write the twists as
$$
d u^2=H,\qquad d\gamma^2=1+Hv,\qquad d u\gamma=w.
$$
Suppose an integral adelic tuple on $X$ lifts to some such twist $C^d$ with the lift orthogonal to $\operatorname{Br}_1 C^d$, the kernel of restriction to the geometric Brauer group. At each finite prime at least one radicand is a unit, so we may take $d=\pm1$. Both coordinates of the lift are then integral at all finite primes.

Over $L=\mathbb Q(\sqrt d)$ there is an invertible regular function on the twist,
$$
t=2Q+1+2\sqrt d\,u,\qquad t^{-1}=2Q+1-2\sqrt d\,u.
$$
For every finite order Galois character $\chi$ of $L$, use the class
$$
\operatorname{Cor}_{L/\mathbb Q}(\chi,t)\in\operatorname{Br}_1 C^d .
$$
It is defined everywhere since $t$ is a unit and becomes trivial over the algebraic closure. Evaluation commutes with corestriction. By compatibility of local invariants with corestriction and the cyclic algebra formula for local reciprocity, the idèle obtained by evaluating $t$ at the base change of the lift pairs trivially with every such $\chi$.

Every finite component of this idèle is a unit. If $L=\mathbb Q$, multiply by a global sign to make its real component positive. The infinite component is now in the identity component in either field. For every finite modulus $\mathfrak m$, reciprocity for the ordinary ray class field makes the finite unit tuple trivial in the ray class group. By the ray class exact sequence its image in $(\mathcal O_L/\mathfrak m)^\times$ therefore lies in the image of $\mathcal O_L^\times$. The group of global units is finite, so one and the same unit agrees with the tuple everywhere, by taking common multiples of moduli. Undoing any sign change preserves this conclusion. For the reciprocity input see [Milne, *Class Field Theory*, Chapter V](https://www.jmilne.org/math/CourseNotes/CFT.pdf).

Thus $Q=(t+t^{-1}-2)/4$ has one value at all finite places, among $0,-1,-1/2$. The last two are excluded in $2\mathbb Z_2$. This proves necessity. Sufficiency follows from the section $u=0,\gamma=1$ over $D$ and the reciprocity argument of §6. Degree one gives just the algebraic Brauer test on $X$, which fails by §6.

Even on this double cover any fixed finite list of classes on the untwisted cover can be kept orthogonal along the perturbation in §6. Project its lifts from $T$ to $C$ and use local constancy of the evaluations at the perturbed prime. Initially every class is orthogonal by the section over $D$. Thus there is a sharp distinction between the degree of a cover and the number of Brauer classes used on it.

