# Sharp thresholds for iterated jets of very general homogeneous complete intersections

Work over an algebraically closed field of characteristic zero. Write $J_A(X)$ for the scheme of maps $\operatorname{Spec} A\to X$ for a finite local algebra with residue field the ground field. Its projection to $X$ takes the residue point. Let $r\ge2$ and $d_i\ge2$ for $1\le i\le c$. Put
$$
                N=\sum_{i=1}^c d_i^r,\qquad
                U=\sum_{i=1}^c\ \sum_{s\in\{0,\ldots,d_i-1\}^{r-1}}\max_j s_j .
$$

**Theorem 1.** For a very general homogeneous complete intersection $X$ of these degrees in affine $n$-space, $n>c$, the following threshold is sharp.

* If $n\ge N$, every $J_A(X)$ for $\operatorname{embdim} A\le r$ is an integral complete intersection of dimension $(n-c)\dim A$. The fibre over zero has codimension at least $U$. In particular these schemes are normal if $U\ge2$.
* If $n<N$, even pure dimensionality of all $r$-iterated jets fails. This implication holds for any such complete intersection with nonempty smooth locus.

Here very general means outside a countable union of proper closed coefficient loci. The positive statement holds at the geometric generic point, in particular for algebraically independent coefficients over $\mathbb Q$. For each fixed upper bound on the length of $A$ a single nonempty Zariski open suffices.

**Theorem 2.** For a homogeneous hypersurface of degree $d\ge2$ smooth away from zero the positive conclusion holds for **every** defining form if
$$
                   n\ge {d^r+d-2\choose d-1}.
$$
This includes the sharp range $n\ge2^r$ for all quadrics. In the positive cases every $J_A(X)$ with embedding dimension at most $r-1$ has rational singularities.

These answer the very general part of [Mustaţă, Question 5.10](https://arxiv.org/abs/1404.7731) and give a sufficient range for arbitrary smooth projective hypersurfaces. We do not establish the entire isolated-singularity case in higher degree or one open at the sharp bound simultaneously for every order. For the earlier very general result with two iterations see [Ishii, Sannai and Watanabe](https://arxiv.org/abs/1109.5321). The necessity argument below follows Mustaţă's Proposition 5.8 with different vanishing orders for different equations.

For comparison the [earlier general estimate](../GeneralizedJetDimensions/) gives irreducibility for every smooth projective hypersurface when $n\ge 2r+r!(d-1)^r$. This may be stronger than the restriction bound for $d>2$. The sharp assertion here concerns very general forms and all quadrics.

## 1. The dimension test

Write $l=\dim A$. The equations in $A$ give $cl$ scalar equations on $nl$ coefficients. Over the smooth locus of the base the projection is smooth of relative dimension $(n-c)(l-1)$, by lifting along successive one-dimensional socle extensions, each giving a torsor under the tangent bundle pulled back from the base. Thus when $X$ is integral and smooth off zero it suffices to bound the origin fibre by
$$
                         (n-c)l-U.                         \tag{1}
$$
Indeed $U\ge1$. Each component has dimension at least $(n-c)l$, so must meet the smooth open, which is irreducible. Expected codimension gives a complete intersection with no embedded primes. Generic smoothness there gives reducedness. The normality assertion follows by Serre's criterion. At $n\ge N$ a general projective complete intersection is smooth and integral by Bertini, and a hypersurface smooth off zero is integral in the stated range by projective intersection.

To prove (1) it suffices to use monomial quotients in $r$ variables. Present $A$ by generators of its maximal ideal modulo the square, padding with zeros. Its ideal contains all monomials of degree $l$. Degenerate to a monomial ideal by a weight separating monomials below this degree, using the induced filtration on the quotient. The associated graded has a basis of surviving monomials, a finite down-set. The constant coordinate still reads the residue, since the ideal has no constant terms and weights may be chosen positive.

In detail, take the increasing filtration by bounded weight and an adapted monomial basis. A product of basis elements of weights $a,b$ has its coefficient at weight $e$ multiplied by $t^{a+b-e}$ in the rescaled basis. The exponent is nonnegative whenever the coefficient is nonzero. At zero this gives the graded multiplication, and at nonzero parameters the algebra is unchanged up to isomorphism. The origin-fibre equations are homogeneous in all jet coordinates. Projectivization and upper semicontinuity of fibre dimension thus bound the original dimension above by the special one, with the empty projectivization interpreted as the origin alone. The same argument applies below to varying equations.

## 2. Splitting the coefficients by residues

For a single degree $d$ use exactly $d^r$ variables and the special form
$$
                 f_*=\sum_{s\in\{0,\dots,d-1\}^{r-1}}\prod_{j=1}^d X_{s,j}.
$$
For several equations take separate blocks and leave any remaining variables free. The special form need not have an isolated singularity.

Write the monomial basis as $z^\alpha u^b$ where $z$ comprises the first $r-1$ parameters and $0\le b<h_\alpha$. Heights are weakly decreasing in the coordinate order, and their sum is $l$. Write
$$
 X_{s,j}=\sum_{\beta} z^\beta X_{s,j,\beta}(u),\qquad
 \deg X_{s,j,\beta}<h_\beta .
$$
Give every coefficient in this last polynomial weight
$$
 |\beta-o_{s,j}|^2,\qquad
 (o_{s,j})_i={\bf1}_{j\le s_i}-s_i/d.
$$
The offsets sum to zero over $j$. Clear denominators for a weight degeneration.

For $\sum_j\beta_j=\alpha$, the sum of the weights in one product is at least $|\alpha|^2/d$, with equality precisely when every $\beta_j-o_{s,j}=\alpha/d$. Writing $\alpha=dq+s$ with least nonnegative residues, integrality forces exactly this block $s$, and then
$$
                 (\beta_j)_i=q_i+{\bf1}_{j\le s_i}.
$$
These indices are at most $\alpha$ coordinatewise, hence each height is at least $h_\alpha$. Thus the minimum-weight part of the equations at $\alpha$ is exactly
$$
               \prod_j X_{s,j,\beta_j}(u)=0\pmod {u^{h_\alpha}} .
$$
Every required coefficient has terms of this weight, with no cancellation since the factors have distinct names. Crucially the variables in these products are disjoint for distinct $\alpha$. Indeed a factor name gives $s,j$ and its index gives $q$.

This degeneration only requires the listed equations. Substitute the weight-scaled coordinates, divide each equation by its minimum parameter power and set the parameter to zero. No Gröbner basis assertion is needed. Impose all constant-coordinate vanishings for the origin fibre separately throughout. The new product condition has codimension $h_\alpha$ before these vanishings. With orders capped at $h_\alpha$, it is a union of coordinate subspaces on which the sum of orders is at least $h_\alpha$, and order bounds with exactly that sum are possible. Thus the total codimension so far is $cl$.

For block $s$, each $j\le\max_i s_i$ has a strictly positive coordinate in every selected $\beta_j$. Hence the constant coefficient of $X_{s,j,0}$ is entirely unused. Setting these unused coordinates to zero costs $U$ further dimensions, proving (1). For quadrics in the form $\sum_s x_s y_s$ it suffices to set just the residue of $x_s$ to zero for $s\ne0$ to get this saving for monomial algebras. It follows for arbitrary $A$ too by the same filtered degeneration.

For each fixed monomial quotient, (1) holds on a nonempty open in coefficient space by projectivizing again. There are finitely many relevant down-sets of each length, proving the simultaneous very general assertion. An iterated ordinary jet uses the quotient by individual powers of the parameters by the functor of points. Moreover every ordinary jet of $J_A(X)$ for embedding dimension at most $r-1$ is obtained by tensoring $A$ with a one-variable truncation. Hence all these ordinary jets are irreducible, so $J_A(X)$ has rational singularities by the locally complete intersection criterion in [Mustaţă, Theorem 4.13](https://arxiv.org/abs/1404.7731).

## 3. Necessity

Let $D=\max_i d_i$, $A=k[t_1,\dots,t_r]/(t_1,\dots,t_r)^{Dj}$ and $b(m)=\binom{m+r-1}{r}$. Require all coordinates to vanish to order at least $j$. This costs $n b(j)$ dimensions. The equations now cost at most $\sum_i(b(Dj)-b(d_i j))$ more. Thus if $n<N$, for large $j$ the dimension exceeds the smooth dimension $(n-c)b(Dj)$ since $b(d_i j)/b(j)\to d_i^r$. The pure-dimensional equivalence for graded algebras in [Mustaţă, Proposition 5.4](https://arxiv.org/abs/1404.7731) proves the claim for iterated jets.

## 4. Removing genericity by linear restriction

Let $f$ be as in Theorem 2 and put $m=d^r$ and $b=\dim\operatorname{Sym}^{d-1}(k^m)^*$. For $n\ge b$ the map
$$
             T\in\operatorname{Hom}(k^m,k^n)\longmapsto f(Tz)
$$
is dominant onto the space of degree-$d$ forms.

In fact the restrictions of the $n$ first partials span all degree-$(d-1)$ forms at a general $T$. Fix a nonzero projective functional $\lambda$ on that space. Choose a linear form $a$ with $\lambda(a^{d-1})\ne0$, possible by polarization. Split $Tz=T'z+v a(z)$ with $T'$ running through a linear complement of dimension $nm-n$. For fixed $T'$, the equations $\lambda((\partial_i f)(Tz))=0$ in $v$ have leading forms $\lambda(a^{d-1})(\partial_i f)(v)$. These have no common projective zero by Euler's identity and smoothness off the origin. The affine solution set is finite since its projective closure misses infinity. Consequently the incidence of bad pairs $(T,\lambda)$ has dimension at most $nm-n+b-1<nm$. The differential of restriction at a good $T$ is surjective by multiplying the restricted partials by arbitrary linear forms. This proves dominance.

For each monomial algebra choose an injective $T$ meeting the open of §2 for that algebra. Restricting all coefficients of the jet to its image costs at most $(n-m)l$ dimensions on the origin fibre, since every component of this homogeneous fibre contains the origin. Its intersection is precisely the origin fibre for $f(Tz)$. Bound (1) therefore holds for $f$ itself, and §1 finishes the proof. For $d=2$ the special split quadric in §2 is already nondegenerate, giving the sharp conclusion directly.

