# Rational pairing maps, finite patterns and orbit heights

**Status.** Informal deductions from [OpenAI, *Vojta’s conjecture and strong Bombieri–Lang*, Theorems A and C](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The pairing construction below is an effective variant of Poonen’s argument. Its degree is a sufficient bound. There is no claim of minimality, priority or independent verification of the input proofs.

## Consequences in the literature

Theorem C for empty boundary gives weak Bombieri–Lang over every finitely generated field of characteristic zero. In particular the [Caporaso–Harris–Mazur theorem](https://doi.org/10.1090/S0894-0347-97-00195-1) with its [corrections](https://arxiv.org/abs/2012.14461) supplies $B(g,K)$, a bound on the number of $K$-points of a smooth projective geometrically connected curve of genus $g\ge2$ over a fixed number field $K$.

1. **Polynomial injections.** [Poonen, Theorem 1.1 and Remark 1.2](https://arxiv.org/pdf/0902.3961) give a polynomial injection $K^2\to K$ over every number field. His surface input is non-density of rational points on $F(x,y)=F(z,w)$ for a suitable homogeneous binary form.
2. **Failure of polynomial bijectivity.** [Bresciani, Theorem C](https://arxiv.org/pdf/2101.01090) excludes a polynomial bijection $k^2\to k$ for every finitely generated field $k$ of characteristic zero.
3. **Hilbert irreducibility with larger fibers.** [Bresciani, Theorem A](https://arxiv.org/pdf/2101.01090) gives non-surjectivity $X(k)\to\mathbb P^1(k)$ for $X$ of finite type over such a field if the morphism has no generic section and every subvariety of its geometric generic fiber is of general type.
4. **Curve bases.** [Bresciani, Theorem B](https://arxiv.org/pdf/2101.01090) gives non-surjectivity after some finite extension of $k$ when the base is a geometrically connected curve, under the same generic hypotheses.
5. **Rational Diophantine tuples.** [Dujella, Kazalicki, Mikić and Szikszai, introduction](https://arxiv.org/pdf/1507.00569) bound a set of distinct nonzero rationals with every distinct-pair product plus one a square by $5+B(2,\mathbb Q)$. Five fixed elements $a_i$ give the genus-two curve $y^2=\prod_{i=1}^5(a_i x+1)$, and every additional element is an $x$-coordinate.
6. **Multiple offsets.** [Dujella and Petričević, introduction](https://arxiv.org/pdf/1902.00777) bound the number of integers $n$ making all six pairwise products of a fixed quadruple of distinct nonzero integers into squares upon adding $n$, by an absolute constant. Indeed there are at least four distinct products. An equality between products must pair disjoint edges, and three such equalities would force three distinct numbers with the same absolute value. For four distinct products $b_1,\ldots,b_4$, put $x^2=n+b_1$. The genus-two curve $y^2=\prod_{j=2}^4(x^2+b_j-b_1)$ suffices, giving the bound $B(2,\mathbb Q)$.
7. **Matching sum-product.** [Alon, Angel, Benjamini and Lubetzky, Corollary 4](https://arxiv.org/pdf/0905.0135) give $\Omega(n^{4/7})$ for the maximum of the numbers of distinct edge sums and edge products in every injective integer labeling of an $n$-edge matching.
8. **Distinct pairs.** [Shkredov and Solymosi, Theorem 3](https://arxiv.org/pdf/2005.11559) obtain $\#\{a_i+b_i\}+\#\{a_i b_i\}\gg n^{3/5}$ for $n$ distinct integer pairs. Unlike a matching labeling, the pairs can share coordinates.
9. **Higher powers in progressions.** [Shkredov and Solymosi, Theorem 2](https://arxiv.org/pdf/2005.11559) give a saving over $\sqrt N$ for the number of distinct integer $k$-th powers in a length-$N$ arithmetic progression at fixed $k>3$, with a factor of the form $\exp(-c_k(\log N)^{1/3})$.
10. **Cuboids.** [Garcia-Fritz and Urzúa, introduction and Theorem 1.2](https://arxiv.org/pdf/1804.07671) discuss the general-type surface of cuboids. Up to projective scaling its rational points lie on finitely many curves of genus at most one and a finite point set. Each such curve contains at least two of the 48 singularities. The assertion neither constructs nor rules out a perfect cuboid.

The next applications use Theorem A with empty boundary, or the usual fixed-field proximity inequality obtained by replacing the truncated count by the full count and using the first main theorem. For fixed base field, absolute and relative normalized logarithmic discriminants differ by a constant in the convention that divides by the absolute field degree.

11. **Height bounds in families.** [Ascher and Javanpeykar, Theorem 1.1](https://arxiv.org/pdf/1609.05091) give $h_X(P)\ll h_Y(f(P))$ for rational points above a constructible set of smooth hyperbolic fibers of a proper surjective morphism of proper varieties over a number field with ample base height normalized to be at least one. Here hyperbolicity means all geometric subvarieties are of general type. Their more general stack formulation includes a discriminant term.
12. **Greatest common divisors of dynamical sequences.** [Huang, Theorem 2.9](https://arxiv.org/pdf/1702.03881) gives $h_{\rm gcd}(f^n(a)-\alpha,g^n(b)-\beta)=o(d^n)$ for rational maps of equal degree $d\ge2$ over a number field, with points and targets in that field. Require each target to have infinite backward orbit and the pair sequence to meet every proper closed subset of $\mathbb P^1\times\mathbb P^1$ only finitely often.
13. **Heights of subschemes.** [Matsuzawa, Theorem 1.6](https://arxiv.org/pdf/2012.04693) gives $h_Y(f^n(x))/h_H(f^n(x))\to0$ for a generic orbit under a surjective endomorphism of a smooth projective geometrically irreducible variety over a number field, with $H$ ample and $Y$ of codimension at least two. Retain the condition $e(Y)<\alpha_f(x)$ comparing the backward multiplicity growth in that paper to arithmetic degree.
14. **Local approach to divisors.** [Matsuzawa, Theorem 1.7](https://arxiv.org/pdf/2012.04693) gives the corresponding vanishing ratio for a local height at a fixed place, under the same genericity and multiplicity conditions, allowing $Y$ to be a divisor.

## Computing a homogeneous degree-fifteen injection over the rationals

**Theorem.** For a number field $K$, choose an odd integer $d\ge5$ and an odd prime $p$ such that taking either $d$-th or $p$-th powers is injective on $K$. There is an algorithm using Theorem A to produce a homogeneous polynomial of degree $dp$ inducing an injection $K^2\to K$. The choices $d=5,p=3$ work over $\mathbb Q$. Clearing coefficients gives an integral polynomial in this case.

**Idea and prior work.** [Poonen, Lemma 2.1](https://arxiv.org/pdf/0902.3961) pulls back curves by coordinate powers and a change of basis. We first choose two linear forms, then leave one common scalar undetermined. Comparing the two directions cancels this scalar. A cyclic cover bounds the possible collisions independently of the scalar, so a single final choice can remove them.

**Step 1. Compute a closed set of possible collisions.** Choose $c\in K^\times$ for which $-c$ is not a $d$-th power, for example by prescribing valuation one at a finite prime. Put $F(s,t)=s^d+ct^d$. This form has no nonzero $K$-rational zero. The surface
$$
X=\{F(s,t)=F(u,v)\}\subset\mathbb P^3
$$
is smooth by the partial derivatives, hence geometrically integral since distinct projective hypersurface components would intersect. Adjunction gives $K_X=\mathcal O_X(d-4)$. In Theorem A take empty boundary, degree one, $A=K_X$, tolerance $1/2$ and identical nonnegative projective presentations on both sides. Prescribe a constant less than minus the logarithmic root discriminant of $K$. The inequality cannot hold at any $K$-point. Thus the algorithm returns a proper closed $Z$ containing $X(K)$. Apply the same argument whenever needed on a smooth projective curve of genus at least two, using its globally generated canonical bundle. The returned exceptional subset of that curve is zero-dimensional and its rational points can be computed.

**Step 2. Separate unequal directions.** At a $K$-point of $X$ both pairs $P=(s,t)$ and $Q=(u,v)$ are nonzero. Equal projective directions imply $P=Q$ by injectivity of $d$-th powers and nonvanishing of $F$. We therefore need to treat only points with unequal directions.

Decompose $Z$ into geometric components over a computable finite splitting field. Retain isolated points, singularities and pairwise component intersections for separate finite checks. On the normalization $C$ of each curve component meeting the open set of nonzero pairs with unequal directions, the directions give morphisms $f,g:C\to\mathbb P^1$ which are not identical. For any constant direction record it for avoidance. Where both are nonconstant choose a common pair of distinct directions $a,b\in\mathbb P^1(K)$ with these properties on every such component.

* Both values avoid all branch values of $f$ and $g$.
* The four fibers $f^{-1}(a),f^{-1}(b),g^{-1}(a),g^{-1}(b)$ are pairwise disjoint.
* Neither value equals any previously recorded constant direction or a direction at a retained point with nonzero pairs.

These are finitely many nonempty open conditions on the pair. In particular $f=g$ occurs at only finitely many points of $C$, and the pairs $(a,b)$ or $(b,a)$ in the image of $(f,g)$ form a proper closed condition. The same choice works if there are no components with two nonconstant maps. Enumerate $K$-pairs and test these conditions by algebraic operations. Write $T=L_1/L_2$ for an invertible linear fractional map with zero $a$ and pole $b$.

**Step 3. List the possible collisions independently of the scalar.** For $\lambda\in K^\times$ let $M_\lambda$ be the invertible matrix with rows $\lambda L_1,L_2$. Consider the homogeneous form
$$
H_\lambda(x,y)=F\big(M_\lambda^{-1}(x^p,y^p)^{\mathsf T}\big).
$$
A collision of two distinct inputs determines a $K$-point of $X$ with unequal directions. Indeed the intermediate column pairs are nonzero because $F$ has no nonzero rational zero, and equal columns imply equal inputs by injectivity of $p$-th powers. For both corresponding directions $f,g$ we would have $\lambda T(f)$ and $\lambda T(g)$ in $K^{\times p}$ whenever finite and nonzero.

On components with a constant direction, its value under $T$ is already finite and nonzero. Record this value. For the other curves the chosen disjointness ensures at most one of the two transformed directions can be zero or infinite at any point. Include the finitely many points in these four fibers in the separate checks. Elsewhere a necessary condition is
$$
w^p=T(f)/T(g).
$$
The right side has $2(\deg f+\deg g)\ge4$ distinct simple zeros and poles in total. Its smooth projective cyclic cover is geometrically irreducible by the simple valuations. Riemann–Hurwitz gives
$$
2g_{\rm cover}-2=p(2g_C-2)+2(\deg f+\deg g)(p-1)\ge2p-4>0.
$$
Compute its points over the splitting field by Step 1. This finite list suffices because at smooth $K$-points of the component the normalization lifts over the splitting field, and $w$ for a collision is the quotient of the two input ratios. Project down and retain $K$-points. At each of these and each separately checked $K$-point with unequal directions record one finite nonzero transformed direction. The choices above guarantee at least one exists. Constant-direction components were handled directly, even if they contain infinitely many points.

**Step 4. Choose the scalar.** All recorded nonzero values lie in a number field. Choose a prime of $K$ unramified in the splitting field, excluding primes under any zero or pole of a recorded value. Choose $\lambda$ of valuation one there. At every prime above it all recorded $\lambda T$ values now have valuation one and cannot be $p$-th powers. This rules out every collision. The required prime and element can be found by enumeration and ideal arithmetic. $\square$

**Decision consequence.** For each $m\ge1$ pair the inputs along a balanced binary tree, padding to a power of two with zeros. This gives an effective homogeneous injection $K^m\to K$ of degree at most $(dp)^{\lceil\log_2 m\rceil}$. It vanishes exactly at the zero tuple. Applying it to $m$ equation residuals compresses a system to a single equation with exactly the same solution set in the original variables, without introducing auxiliary variables.
