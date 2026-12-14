# Finite lifts of elliptic integer codes cannot read multiplication

**Scope.** ProofAtlas #276 asks whether one can decide solvability of an arbitrary polynomial over $\mathbf Z[t]$ in $K=\mathbf C(t)$, with $t$ named. This note proves an obstruction to one approach. The decision problem remains open here. The results are structural and need no conjectural height bounds. No priority claim is made.

The question with $t$ omitted is different. A solution of equations with integer coefficients in $K$ can be specialized at any complex number avoiding its poles. With $t$ named this loses information. See [Poonen's Arizona Winter School notes](https://math.mit.edu/~poonen/papers/aws2003.pdf) and [*The decidability frontier of Diophantine problems*, §5 and p. 177](https://hexagonmath.org/pdf/2612.00860v1).

## 1. What the obstruction excludes

Take a complex elliptic curve $E:y^2=F(x)$ with $\operatorname{End}(E)=\mathbf Z$, where $F$ is a separable cubic. One can use $F=x^3-x+1$ over $\mathbf Q$ since its $j$-invariant is a nonintegral rational number. Write $D/K$ for the smooth projective twist

$$
F(t)Y^2=F(X).
$$

Over $\mathbf C(E)=\mathbf C(t,u)$ with $u^2=F(t)$ it becomes $E$ by $(X,Y)\mapsto(X,uY)$. A point in $D(K)$ is a morphism $E\to E$ commuting with negation. Indeed the rational map extends by properness and equivariance is Galois descent. By rigidity such maps are $z\mapsto [n]z+T$ for $n\in\mathbf Z$ and $T\in E[2]$. Write $P_n$ for the code with $T=0$. If a definable domain is desired, doubling $D(K)$ gives exactly the $P_{2n}$, with addition. This is the elliptic device of J. Denef, *The Diophantine problem for polynomial rings and fields of rational functions*, Trans. AMS **242** (1978), 391–399.

**Theorem 1.** Fix a separated quasi-finite morphism of finite type over $K$

$$
W\longrightarrow D^r\times\mathbf A_K^s .
$$

At $(P_{n_1},\ldots,P_{n_r},c)$, with $n\in\mathbf Z^r$ and $c\in\mathbf C^s$, count the distinct $K$-points in the fibre. Each level set of this count is a finite union of rectangles

$$
L\times U,
$$

where $L$ is a Boolean combination of cosets of subgroups of $\mathbf Z^r$ and $U$ is complex constructible. The same description applies to formulas built from these tests using Boolean operations and arbitrary quantification over the integer and complex constant sorts. Fixed bounds on the degrees of numerators and denominators of additional rational functions may also be imposed when those functions are treated as parameters before testing quasi-finiteness.

Thus even auxiliary integers, arbitrary constants and finitely many successive algebraic root tests of unrestricted solution height cannot give multiplication this way. The word *quasi-finite* concerns geometric fibres. Merely having finitely many rational witnesses is a weaker hypothesis. A sharper conclusion for arbitrary witness spaces is given in §5.

The argument is related to the number-field problem of rational lifts through finite maps. Here passing to the splitting curve permits a geometric argument. We must retain both descent and the dependence on unrestricted constants. Discarding descent would test solutions over a larger field. Subtracting two existence indicators would give an incorrect treatment of open conditions.

## 2. A counting theorem on a fixed curve

Let $C$ be a smooth connected complex projective curve with base point $o$, Jacobian $J$, and Abel map $j(z)=[z-o]$. Let $A$ be an abelian variety and let a finite group $G$ act on $C$ and by group automorphisms on $A$. Put $\Lambda=\operatorname{Hom}_G(J,A)$, a finite-rank free abelian group. The action on $J$ is induced by pushforward of degree-zero divisors. Assume that the group fixes the base point.

For a projective complex variety $X$ with $G$-action and a finite equivariant morphism $f:X\to A$, define

$$
N_X(h,a)=\#\{p:C\to X\ \text{equivariant morphism}\mid f p=a+h j\},
\qquad (h,a)\in\Lambda\times A(\mathbf C).
$$

**Theorem 2.** Each level set of $N_X$ is a finite union of rectangles with the same description as in Theorem 1, using $\Lambda$ and $A$. One can also require the generic point of $p$ to lie in an invariant constructible subset of $X$.

**Two preliminaries.** Counts are uniformly bounded since a map is determined by its generic value and a finite morphism has bounded geometric fibre cardinality. At fixed $h$ the count is constructible in $a$. Indeed the graph of $p$ has fixed Hilbert polynomial for a product polarization using $f^*M$ on $X$ with $M$ ample on $A$. The degree of $(a+hj)^*M$ is independent of $a$ by algebraic equivalence. The corresponding Hom scheme is of finite type. Equivariance and the prescribed composition are algebraic conditions. The condition of having at least $d$ distinct maps is constructible by taking $d$ copies, removing pairwise diagonals and projecting.

We use two geometric results in the form of [Javanpeykar and Rousseau, Theorems 3.8 and 3.9 in the arXiv text](https://arxiv.org/pdf/2010.02913).

* By Kawamata, for integral normal projective $X$ finite over $A$ there is a connected finite étale Galois cover $\pi:X'\to X$ which is a bundle over a normal projective variety $Y$ of general type, with fibre an abelian variety $B'$ and structure group translations. The base admits a finite morphism to an abelian variety. See also [Kawamata, Theorem 23](https://www.numdam.org/article/CM_1981__43_2_253_0.pdf).
* Such a positive-dimensional $Y$ has maximal Albanese dimension. By Yamanoi's theorem in the cited form it is pseudo-algebraically hyperbolic. In particular there is a proper closed $Z\subset Y$ such that degrees against any fixed ample bundle of maps from smooth projective curves of bounded genus whose images are not contained in $Z$ are bounded. For a point base use $Z=\varnothing$ and degree zero.

## 3. Proof of Theorem 2

First treat normal integral $X$, permitting induction on proper closed subsets. Write $r:X'\to Y$ for the bundle. Its translation action by $B'$ satisfies

$$
f\pi(b+x')=f\pi(x')+v(b)
$$

for a homomorphism $v:B'\to A$. Indeed the difference on the left after subtracting $f\pi(x')$ is zero on $\{0\}\times X'$ and is independent of $x'$ by rigidity. The kernel is finite by finiteness of $f\pi$ and freeness on the fibres. Put $B=v(B')$.

**Translations descend.** For a deck transformation $d$ of $\pi$, the maps $(b,x')\mapsto\pi(b+d x')$ and $(b,x')\mapsto\pi(b+x')$ have identical composites with $f$. They agree when $b=0$. Over a dense open of $f(X)$ the map $X\to f(X)$ is étale, so equality holds on a nonempty open of $B'\times X'$ by the open diagonal there. It holds everywhere by irreducibility and separatedness. Thus we have an action on $X$. Choose an inverse up to multiplication for the isogeny $v:B'\to B$. This gives an action $\alpha$ of $B$ on $X$ inducing translation by $[m]b$ on $A$ for some positive integer $m$.

Let $H=(\bigcap_{g\in G}g B)^0$. On $H$ the action satisfies

$$
g\alpha(b,x)=\alpha(gb,gx).
$$

The same open-diagonal argument applies to these two maps on $H\times X$, since the composites agree and the maps agree for $b=0$. Set $\Lambda_H=\{h\in\Lambda\mid h(J)\subset H\}$. For $\ell\in\Lambda_H$, sending $p(z)$ to $\alpha(\ell j(z),p(z))$ gives a bijection with inverse obtained using $-\ell$. Consequently

$$
N_X(h+m\ell,a)=N_X(h,a).
$$

This is a global period for counts, including maps contained in the branch locus.

**Only finitely many slope classes outside a proper closed set.** Let $q:A\to A/B$ be the quotient. The composite $qf\pi$ is constant on the bundle fibres and thus factors through a morphism $b:Y\to A/B$. Put $W=\bigcup_{g\in G}g\pi(r^{-1}Z)$. This is invariant, closed and proper by finiteness and dimension. If $p(C)$ escapes $W$, choose a connected component $C'$ of the pullback of $\pi$ to $C$. Its map $s:C'\to C$ is finite étale of degree at most $\deg\pi$, so its genus is bounded. The lift to $X'$ induces $v':C'\to Y$ escaping $Z$. The degree of $b v'$ against a fixed ample bundle $M$ on $A/B$ is bounded, since $b^*M$ is bounded above in degree by a sufficiently high power of a fixed ample bundle on $Y$. But $bv'=qfp s$, and hence

$$
\deg (qh j)^*M=\deg (b v')^*M/\deg s.
$$

Only finitely many homomorphisms $qh:J\to A/B$ can occur. In fact this degree is a positive definite quadratic form on the real span of the homomorphism lattice. Integrate the pullback of a positive translation-invariant form along $C$. Its value is a squared norm of the differential restricted along $j(C)$, and the tangents of this curve span $\operatorname{Lie}(J)$ by the Abel map isomorphism on holomorphic one-forms. The real span embeds into the space of complex linear maps by the lattice description of complex tori.

The kernel of $h\mapsto qh$ on $\Lambda$ is exactly $\Lambda_H$, since $h(J)$ is connected and $G$-invariant. The relevant slopes therefore lie in a finite union $S$ of cosets of $\Lambda_H$. Each breaks into finitely many cosets modulo $m\Lambda_H$. On $S$ periodicity and fixed-slope constructibility prove the assertion. Off $S$ all maps land in $W$, so induction applies.

**Induction and open conditions.** For a reduced projective $X$ separate its irreducible components by removing their pairwise intersections and singular loci, a lower-dimensional invariant closed set $T$. A map whose generic point escapes $T$ must generically lie in a unique component, which must be invariant by equivariance. For each invariant component take its normalization, with the induced action. Maps generically outside $T$ lift uniquely by the isomorphism there and properness on the smooth curve. Their number equals the full count on that normalization minus the count on the preimage of $T$. Add the count on $T$ once. These operations use the normal integral case in the given dimension and the general case in smaller dimensions, which also covers the start at dimension zero. Nilpotents have no effect.

For an invariant locally closed condition take the difference between counts for its closure and its closed boundary. A finite invariant locally closed partition handles arbitrary invariant constructible conditions, by successively removing invariant dense opens in the closures. Bounded counts with the stated rectangle property are closed under these sums and differences by common refinement. This proves Theorem 2.

## 4. Descent and quantification

It suffices first to replace $\mathbf A^s$ by $L^s$ for any complex elliptic curve $L$. Pull back along the product of finite surjections $L\to\mathbf P^1$ above affine space and later project the constant sets by Chevalley's theorem. Compose the resulting quasi-finite morphism with the open immersion on the parameter side to work over all of $L^s$. Each complex parameter tuple lifts, and fixing any lift preserves the fibre. In particular this does not introduce a choice of a rational root in $K$ for a varying nonconstant parameter.

Over $\mathbf C(E)$ untwist to obtain a quasi-finite problem over $E^r\times L^s$. Spread out over a nonempty invariant open in the first factor of

$$
A=E\times E^r\times L^s,
\qquad \sigma=(-1,-1,\dots,-1,+1,\dots,+1).
$$

The first $r+1$ factors have sign minus. The spread is equivariant for the descent involution. Explicitly one can work on the double cover above an open of the $t$-line where the equation, the twist isomorphism and all finite-presentation data extend. Separatedness and quasi-finiteness can be arranged by first spreading a finite compactification and its open immersion over the $t$-line, obtained over $K$ by Zariski's main theorem.

The resulting space admits an equivariant open immersion into a variety finite over $A$. Indeed apply Zariski's main theorem to the composite quasi-finite separated map to $A$ and take both translates of that finite compactification in a fibre product over $A$, using the diagonal map of the original space. The involution permutes factors over its action on $A$. This diagonal map is locally closed, being a graph over the given open immersion in one factor. Take its reduced closure, so that the image is open there. We can reduce all spaces first.

For $d\in L^s(\mathbf C)$ the relevant curve in $A$ is

$$
z\longmapsto (z,[n_1]z,\dots,[n_r]z,d).
$$

Equivariant lifts with generic value in the open are precisely the desired $K$-points. In one direction extend the rational map from $E$ by properness, with equivariance following by uniqueness. In the other direction use the generic value and quadratic Galois descent. Apply Theorem 2 with $C=E$, $o=0$. The slope is an affine integral function of $n$, so pulling back any subgroup coset gives an empty set or a coset. The translations are algebraic functions of $d$. This proves the count assertion.

For clarity, projection on the integer side preserves the indicated Boolean algebra without adding an order relation. Write each piece as a coset minus finitely many subcosets. In a coordinate projection let $R$ be the kernel on the large coset's direction subgroup. The nonempty fibres are translates of $R$. Excluded subcosets meeting a fibre cut it in cosets of subgroups of $R$. Those of infinite index cannot exhaust any remaining finite-index class, by the elementary rank bound on lattice points in boxes. For the others intersect their direction subgroups in $R$ to form a common finite-index subgroup $R_0$, taking $R_0=R$ if the list is empty. Partition the large coset into translates of $m$ times its direction subgroup for $mR\subset R_0$. If the direction subgroup of the large coset is $H_0$, then $mH_0\cap R=mR$ since $H_0/R$ embeds in the target lattice. Within each piece, at a fixed projected value, each finite-index exclusion covers the entire fibre of that piece or misses it. Subtract the projections of the intersections with those exclusions from the projection of the piece. The discarded lower-rank exclusions cannot exhaust any surviving fibre. All projections used in this rule are cosets or empty. This also covers $R=0$. Complements and finite unions now give arbitrary quantification. On the constant side use constructibility under projection. A rational function of bounded degree is encoded by two bounded coefficient lists in the constant sort with denominator nonzero, using affine charts and clearing denominators. This proves Theorem 1.

## 5. Where an arithmetic witness must have room to move

**Corollary 3.** Any relation of Theorem 1 contained in $z=xy$ on $\mathbf Z^3$ is contained in finitely many rows $x=a$ and columns $y=b$. On $|x|,|y|\le N$ it consequently covers only $O(N)$ input pairs. A relation contained in $z=x^2$ on $\mathbf Z^2$ is finite.

Indeed a Boolean combination of cosets decomposes into finitely many pieces each dense in its affine span over $\mathbf C$. To see this, start with a coset minus finitely many subcosets. Split into finite-index classes to handle deletions of full rank. Each surviving class remains dense after lower-rank deletions since a lattice is Zariski dense in its complex span and the lower-rank spans form a finite union of proper closed subsets. If $z=xy$ holds on an affine space, the product of the linear parts of $x$ and $y$ vanishes as a polynomial there. One coordinate must be constant. For the parabola the same calculation forces $x$ constant.

Now allow an unrestricted separated finite-type witness space over $D^3\times D^r\times\mathbf A^s_K$. Suppose existence of a witness, after existentially quantifying the last $r$ integer codes and $s$ constants, defines multiplication exactly. The locus in the witness space where the projection is quasi-finite is open. Its contribution satisfies Theorem 1. Thus outside finitely many rows and columns **every** successful witness, even after fixing its auxiliary codes and constants, lies on a positive-dimensional geometric fibre through that witness. For squaring there are only finitely many exceptional inputs. The conclusion persists if any fixed number of further rational functions of bounded degree are first encoded by their coefficients. The exceptional sets can depend on the bound.

In particular a single unrestricted scalar witness over $K$ cannot suffice in such an existential definition, even with the two auxiliary sorts. For a constructible condition on one scalar split parameter space according to whether the geometric fibre is finite or cofinite. This partition is constructible by testing which of the finitely many polynomials in the scalar vanish identically, in affine charts. Cofinite fibres have a point over the infinite field $K$, so only a constructible parameter condition remains there. The finite case splits into disjoint locally closed quasi-finite tests. This argument also handles inequations.

One can see the missing operation explicitly. At the origin of $E$, let $s=-x/y$ be a local parameter and put $b_n=s([n]z)/s(z)$ as a function of $z$, taking $b_0=0$. The quotient is even, hence belongs to $K$, and its value at the place $t=\infty$ is $n$ by the tangent map of $[n]$. The predicate that $b_x b_y-b_z$ vanishes there reads multiplication. These functions are rational expressions in the codes and $t$ on the nonzero chart, since the splitting factor $u$ cancels. Thus even this restricted vanishing predicate cannot be assembled from the tests of Theorem 1. The general positive-dimensional problem remains.

For a fixed finite list of such tests at the level of Theorem 1, their finite descriptions would give an additive integer theory together with algebraically closed field tests. The geometric argument supplies no uniform procedure to recover the descriptions from equations. In particular it establishes neither decidability of the full input family nor impossibility of other interpretations of arithmetic.
