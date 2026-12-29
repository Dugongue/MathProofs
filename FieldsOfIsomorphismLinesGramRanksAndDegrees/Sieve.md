# Finite-field hypersurfaces preserving Hilbert functors in every dimension

## The statement

Let $S\subset\mathbf P^N$ be a closed subscheme over $\mathbf F_q$, with $N\ge2$. Write $S_a$ for the locally closed stratum of geometric tangent dimension $a$. Assume

$$
\max_a\{\dim S_a+a\}<N .
$$

A sufficiently large linear enlargement achieves this, independently of the degree bound and the Hilbert polynomials below. Fix $D\ge1$ and a finite list of positive-dimensional Hilbert polynomials.

**Theorem.** For every sufficiently large $d$ there is a smooth degree-$d$ hypersurface $H\subset\mathbf P^N$ containing $S$ with the following two properties.

1. Inclusion induces an isomorphism
   $$
   \overline{\mathcal M}_{g,n}(S,e)\longrightarrow\overline{\mathcal M}_{g,n}(H,e)
   $$
   simultaneously for $1\le e\le D$, all $g\ge0$ and all $n\ge0$. Degree uses the given hyperplane bundle. Domains are connected nodal curves. These are isomorphisms of stacks with their stabilizers and compatible evaluation maps.
2. For each listed polynomial, inclusion induces an isomorphism on the Hilbert subfunctors of flat families whose geometric fibers have no zero-dimensional associated points. This includes all pure positive-dimensional subschemes, with arbitrary nilpotents subject to that condition.

Both statements commute with arbitrary change of base. Among all forms in $H^0(\mathcal I_S(d))$ the proportion satisfying the two comparisons tends to one. With smoothness also required the limiting proportion is

$$
\zeta_{\mathbf P^N\setminus S}(N+1)^{-1}\prod_a\zeta_{S_a}(N-a)^{-1}>0.
$$

The input and field are fixed in this limit. [Gunther, Theorem 1.1](https://arxiv.org/pdf/1510.04733#page=1) and [Wutz, Theorem 1.2](https://arxiv.org/pdf/1611.09092#page=2) give the smoothness factor. We prove the comparisons.

The comparison for arbitrary positive-dimensional Hilbert polynomials in characteristic zero appears in [Ganz, *Stable maps of every degree and entire curves on a smooth hypersurface*, Chapter 7](https://hexagonmath.org/pdf/2612.01836v1#page=39). [Chapter 8, Theorem 8.1](https://hexagonmath.org/pdf/2612.01836v1#page=44) of that work already proves a stronger map comparison over finite fields after linear enlargement, allowing arbitrary covers of bounded-degree images and an image bound growing with $d$. Its proof also uses rational functions to recover random coefficients. Earlier genus-zero and curve comparisons appear in [Ganz, Theorem 7.1 and Corollary 8.2](https://hexagonmath.org/pdf/2612.00619v1#page=28), and a block argument for lines appears in [Schemes of lines over finite fields and over Dedekind bases, §1](../LineSchemeUniversalityOverFiniteFields/Proof.md).

The contribution here is the finite-field Hilbert comparison in all dimensions, with the tangent-stratum hypothesis above. We give a common proof with a bounded-total-degree version of the map comparison. A finite algebra quotient over a rational function field detects a section even when its support is nonreduced or has large dimension. Recording extra sections as coordinates of an auxiliary image keeps the parameters for maps bounded even when the source genus is unbounded.

## A sieve for polynomial relations

Choose $\ell\ge1$ and forms $G_1,\ldots,G_s$ of degree $\ell$ generating $\mathcal I_S(\ell)$ as a sheaf. We may increase $\ell$ before making this choice. For $m=d-\ell$ take independent uniform degree-$m$ forms $L_i$ over $\mathbf F_q$ in $x_0,\ldots,x_N$ and set $h=\sum_i G_i L_i$. Serre vanishing on the kernel of the generating map gives the uniform distribution on $H^0(\mathcal I_S(d))$ for large $m$.

Set $K=\overline{\mathbf F}_q$. Fix bounds $R,B$ independent of $m$. Consider matrices $M_a$ of size $b\le R$ and column vectors $v_i$ of length $b$ over $K(t)$ with a common nonzero polynomial denominator $Q(t)$. All numerator and denominator degrees are at most $B$. For any pair of coordinates, relabeled $0,1$, impose $M_0=tI$ and $M_1=I$. Require some $v_i\ne0$.

**Lemma.** Except with probability $O((m+1)^P q^{-\lfloor(m+1)/(P+1)\rfloor})$ for a fixed $P$, no such data satisfy
$$
\sum_i L_i(M_0,\ldots,M_N)v_i=0.
$$
We can even allow noncommuting matrices, evaluating monomials in a fixed order.

**Proof.** Use the coefficients of the numerators and denominator as parameters, putting $M_0,M_1$ in the prescribed form. Stratify by the coordinate pair, matrix size, a nonzero coordinate of some $Qv_j$, and its order $a$ at zero, as well as $c=\operatorname{ord}_0 Q$. These are finitely many open subsets of linear loci with at most $P$ parameters for some fixed $P$.

Fix one stratum. Condition on all random coefficients except $r_u$, the coefficient of $x_0^u x_1^{m-u}$ in $L_j$ for $0\le u\le m$. Multiply the relation by $Q^{m+1}$ and take the chosen coordinate. The multiplier of $r_u$ is $t^u Q^m$ times the chosen coordinate of $Qv_j$. Its lowest power is $a+mc+u$ with nonzero coefficient everywhere on the stratum. All coefficient equations have degree at most $m+1$ in the parameters.

Partition the first $(P+1)b'$ indices into $P+1$ consecutive blocks of size $b'=\lfloor(m+1)/(P+1)\rfloor$. At each step expose one block and impose the equations at powers $a+mc+u$ indexed by that block. Later random coefficients cannot change these equations. At any fixed geometric point the new equations are an invertible triangular system, so the probability of vanishing there is at most $q^{-b'}$, even when the point is defined only over $K$.

Conditioned on the past, the current locus has $O((m+1)^P)$ geometric irreducible components. Indeed apply hypersurface Bézout to each component, leaving components contained in an equation unchanged. The sum of $\deg Z\cdot(m+1)^{\dim Z}$ over components cannot increase in one step. Passing to the open stratum can only discard components. Choose one geometric point per component before exposing the block. By a union bound, outside the stated error the dimension drops strictly at each nonempty step. After $P+1$ steps the locus is empty. The number of strata is fixed.

## Why only bounded matrices occur

Consider finitely many finite-type parameter families of affine schemes, with regular functions $t,y_0,\ldots,y_N,w_1,\ldots,w_s$. Work over a Noetherian base, allowing $\operatorname{Spec}\mathbf Z$. Over a field-valued parameter point with field $K$ write $A$ for the affine coordinate algebra of the fiber. Put
$$
A(t)=A\otimes_{K[t]}K(t).
$$
Whenever a designated $w_j$ survives in $A(t)$, there is a finite-dimensional quotient algebra of $A(t)$ retaining $w_j$ in which the multiplication matrices of $y_a$ and vectors for $w_i$ have uniformly bounded sizes and common numerator and denominator degrees. No dimension bound on $A(t)$ is needed.

To prove this, take affine parameter charts with finite presentations and include the specified functions as algebra generators. Reduce the parameter space, take one irreducible component at a time and first work at its generic point with field $F$. If $w_j=0$ after passage to $F(t)$, the finite identity expressing this vanishing spreads to a dense open. Indeed clear denominators and shrink so each inverted polynomial in $t$ remains nonzero in every fiber.

Otherwise choose a maximal ideal of the generic $A(t)$ containing the annihilator of $w_j$. The element survives in the local ring there. By Krull intersection it survives modulo a sufficiently high power of the maximal ideal. The quotient is finite dimensional over $F(t)$ by the finite residue field extension and the filtration by powers of the maximal ideal.

Choose a basis, and record the matrices for all algebra generators and the vector for $1$. The matrices commute and obey the finite defining relations. The matrix for $w_j$ sends the vector for $1$ to a nonzero vector. The vector for $1$ is cyclic, witnessed by finitely many monomials whose values form a basis. All identities and nonvanishings persist over a dense open, by clearing denominators and keeping the relevant polynomials in $t$ nonzero. After specialization this still gives a finite quotient. Indeed the cyclic module is the algebra modulo the annihilator of its cyclic vector. The finite list of rational matrices and vectors has bounded numerator and denominator degrees, also after specialization. Noetherian induction on the complement gives the uniform bound. This argument allows nilpotents in the fibers and extension-field parameters.

### Maps

Let $f:C\to\mathbf P^N_K$ be any map of degree $1\le e\le D$ from a connected nodal projective curve. Put $A=f^*\mathcal O(1)$. Suppose
$$
\sum_i L_i(f)u_i=0,\qquad u_i\in H^0(C,A^\ell)
$$
with some $u_i\ne0$. The tuple is nonzero on some positive-degree component. Otherwise zero propagates across contracted components, where each section is constant after trivializing by the image point. On the normalization of such a positive-degree component use the projective map given by all degree-$\ell$ monomials in the coordinates of $f$, followed by the sections $u_i$. The monomials guarantee no common zero. The reduced image $T$ is an integral projective curve of degree at most $\ell D$, by the pullback degree and generic finiteness.

All such images lie in finitely many Hilbert schemes. Indeed an integral projective curve of degree $\delta$ has arithmetic genus between $0$ and $(\delta-1)(\delta-2)/2$. For the upper bound a general hyperplane meets the smooth locus transversely in $\delta$ distinct points and misses the singular points, by the dimension count for tangent hyperplanes. The homogeneous coordinate ring of these points has dimension at least $\min(j+1,\delta)$ in degree $j$, by choosing a ratio of linear forms separating the points and using its powers. The first differences of the Hilbert function of the curve are at least these dimensions, by the nonzerodivisor hyperplane equation and the surjection onto the saturated section ring. Summing through large degree gives the bound.

Choose the coordinate pair so $t=x_0/x_1$ is nonconstant on this component. On the affine chart of $T$ with monomial $x_1^\ell$ nonzero, $y_a=x_a/x_1$ is the ratio using $x_a x_1^{\ell-1}$ and $w_i=u_i/x_1^\ell$ is also a regular coordinate. The alleged relation holds there after division by $x_1^{m+\ell}$, by dominance from the component. Some $w_i$ remains nonzero over $K(t)$. Apply the boundedness argument to these charts of the universal curves and apply the lemma to their multiplication matrices and vectors. This excludes the relation simultaneously for all such maps with probability tending to one. The argument uses neither separability nor a genus bound.

### Embedded subschemes

Take $\ell$ large enough that for each listed universal Hilbert family the pushforward of $\mathcal O_Z(\ell)$ is locally free and commutes with base change, by relative Serre vanishing and flatness. Parameterize arbitrary tuples $u_i$ by the direct sum of $s$ copies of this vector bundle. Assume the geometric fiber $Z$ has no zero-dimensional associated point. Equivalently its structure sheaf has no nonzero subsheaf supported on a finite set. This equivalence follows from existence of associated primes for nonzero finite modules and the definition of an associated prime. It also holds after twisting by an invertible sheaf.

If some $u_j$ is nonzero, the support of the subsheaf generated by it has a positive-dimensional irreducible component. Choose $t=x_0/x_1$ nonconstant on the reduction of such a component. In the chart $x_1\ne0$ the section $w_j=u_j/x_1^\ell$ remains nonzero after passage to $K(t)$, because every nonzero polynomial in $t$ is a unit in the local ring at the generic point of the chosen support component. These affine charts over the tuple parameter spaces have the regular functions $w_i=u_i/x_1^\ell$ and $y_a=x_a/x_1$. Use the finite-dimensional quotient just proved, retaining $w_j$. Since $y_0=t$ and $y_1=1$, the lemma excludes $\sum_i L_i u_i=0$ for every nonzero tuple. In particular this detects sections supported on the infinitesimal structure of a double line.

The associated-point hypothesis matters. If a projective subscheme of $S$ acquires an additional disjoint point lying on $H$ outside $S$, the resulting subscheme lies on $H$ and escapes $S$. A zero-dimensional component cannot be tested by a nonconstant rational function.

## Recovering the functors

Fix a choice avoiding the finitely many bad parameter families above. The absence of relations holds over every algebraically closed extension of the ground field. Indeed any solution of one of the finite-type matrix conditions over such an extension already yields a geometric solution over $K$.

Take a map or an admissible embedded subscheme over a local Artinian base with image in $H=V(h)$. Over the residue field use $u_i=G_i(f)$ in the preceding assertion, after extension of scalars. Thus all $G_i$ vanish. Induct on the length of the base through a small extension with kernel $J$ killed by the maximal ideal. If the $G_i$ vanish modulo $J$, flatness identifies their pullbacks with sections in
$$
J\otimes H^0(C_{\rm res}, A_{\rm res}^{\ell}),
$$
where the tensor is over the residue field and the subscript denotes the special fiber. This uses the kernel sheaf of reduction and left exactness of global sections, with no cohomological base-change assumption on maps. Since $h$ vanishes, projection to each coordinate of $J$ gives the forbidden relation with the $L_i$ evaluated on the special fiber. Every section is zero. This finishes the induction.

On a locally Noetherian parameter scheme, apply the argument modulo all powers of the maximal ideal at each base point. Krull intersection in each local ring of the source kills every $G_i(f)$. This proves factorization through $S$ on locally Noetherian charts. It suffices to apply this to the universal families on the ambient Hilbert schemes and on finite-type charts of stable maps in each fixed genus, degree and marking number, locally around each fiber satisfying the hypothesis. At such a base point the argument gives factorization at every point of the fiber. Properness then removes the image of the closed support of the pullback ideal and gives factorization over a neighborhood. Equivalently one can descend families of finite presentation locally to Noetherian bases. Factorization through a closed immersion is unique, is preserved by base change and does not change the automorphism functor. This proves the assertions on all test schemes. The standard moduli input here is the algebraic stack of stable maps, allowing finite non-étale stabilizers in positive characteristic. See [Abramovich and Oort, *Stable maps and Hurwitz schemes in mixed characteristic*](https://arxiv.org/abs/math/9808074).

Finally the proportion of smooth forms lost to failed comparisons is bounded by the probability of a bad tuple, tending to zero. Applying the cited finite-field Bertini theorem proves the statement.

## What can be uniform in the field?

Fix $S\subset\mathbf P^N_{\mathbf Z}$ and the other inputs, with the tangent dimension condition in every geometric fiber. There is a **finite set of degrees** from which one can select a successful degree over every finite field. We give the details since uniformity in this sense uses weaker quantifiers than an asymptotic in two variables.

First work over the rationals. Use the same $\ell$ for the Hilbert families in every characteristic, by relative Serre vanishing on their finite-type parameter spaces over $\mathbf Z$. The generators of $\mathcal I_S(\ell)$ on the total space restrict to generators of the fiber ideals by right exactness. The boundedness proof for matrices works over $\mathbf Z$ by the same finite stratification, so there is a single pair of bounds $R,B$. At any fixed parameter point in characteristic zero the bad relation cuts out at least $m+1$ independent linear conditions on the coefficients, by triangularity. When $m+1>P$ the bad incidence has image of dimension smaller than that of coefficient space. A general choice is also smooth. Off $S$ first jets can be prescribed using a nonvanishing generator and arbitrary linear jets in its multiplier. On $S_a$ the differentials of the generators span a space of dimension $N-a$, greater than $\dim S_a$. The two singular incidences thus have images of smaller dimension. Choose one sufficiently large degree and rational coefficients outside the bad closures, and clear denominators.

The failure conditions for this **fixed** choice are constructible over $\operatorname{Spec}\mathbf Z$, by the finite-type matrix equations and the singularity incidence. They miss the generic point, so occur at finitely many primes. At each exceptional prime take a successful hypersurface over the prime field by the theorem above. Its comparisons persist over all extensions. This gives the asserted finite set. The argument does not prove that every degree beyond a single threshold works over all finite fields.

For example, apply the theorem to the projective bundle in [Families](Families.md) over any fixed finite field. A further smooth hypersurface then retains all its positive-degree stable maps through the chosen bound, in all genera. Taking $S=W\times\mathbf P^k$ directly with a sufficiently high weight on $W$ gives the same stable-map products on a smooth hypersurface. In both descriptions the ambient smoothness requirement is imposed on the final hypersurface.
