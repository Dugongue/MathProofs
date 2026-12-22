# Reading transporter determinants from small factors of large Pfaffians

For the finite-field question of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/abs/2306.03135), consider an ordinary three-tensor over a fixed $F=\mathbb F_q$. We use independent invertible maps in the three roles, with trilinear pullback convention. An auxiliary alternating-form pencil on an even-dimensional role is allowed when it can be built from raw coordinates and attached by polynomially many ordinary tensor, subspace and map constraints of bounded arity, with every transporter lifting and the map on the pencil uniquely induced. For a physical map $g$ and its pencil map $s$, write
$$
 g^\top A'(s x)g=A(x),\qquad P(x)=\operatorname{Pf} A(x).
$$
Then $P'(s x)=\det(g)^{-1}P(x)$. We assume $P$ is formally nonzero. No invertible base-field evaluation is required.

**Theorem.** Factor $P$ over $F$. For each irreducible factor whose multiplicity is not divisible by $q-1$, let $h$ be the dimension of the span of its Hasse derivatives of all orders, including order zero. Given an upper bound $H$ on these individual dimensions, prescribed determinant on this role reduces by bounded-error randomized Turing reduction to ordinary TI over $F$, in time polynomial in dense input size and $H$. This requires the bound only on the source. Use several pencils simultaneously for several roles. In particular, if every fully supported role has such a pencil, one obtains the full three-determinant test. A deficient role can always be corrected independently by scaling an unused direction.

More generally one can use any such linked character laws $P'(s x)=\chi(g)P(x)$ and recover the joint coset of those character values. All are over $F$, with no assumption that irreducible factors split geometrically. The aggregate calculation is deterministic once the factor markers below are supplied correctly.

The point is that a product can have exponential derivative dimension even with constant dimensions for the individual factors. The individual markers need not identify which polynomial was used. Their collisions are harmless for the product character.

## A marker for a polynomial line

We recall the construction in [divided-power apolar determinant pins](../DeterminantTensorRoutes/DividedPowerAppendix.md). For a nonzero homogeneous factor $f$ of degree $d$ on the parameter space $V$, let $D$ be the algebra of Hasse operators through total order $d$ with higher products zero. In a basis these operators extract coefficients in $f(x+y)$ in the variable $y$, and multiplication has the binomial coefficients from composition. Form
$$
 B_f=D/\operatorname{Ann}(f),\quad \ell_f(b)=(bf)(0).
$$
This algebra has dimension $h$ and is local with nilpotent maximal ideal $J$ from positive orders. The pairing $\ell_f(ab)$ is perfect because a nonzero $af$ has a coefficient detected at zero. Thus $\ell_f$ is injective on the socle $Z=\operatorname{Ann}(J)$, since multiplication of a socle element by any element acts by its residue scalar. The last nonzero power of $J$ is contained in $Z$, so equals this line.

Mark multiplication, unit, ideal and socle inclusions and the quotient $J/J^2$. For each $p^i\le d$ where $p$ is the characteristic, link the $i$th Frobenius twist of $V$ to $J/J^2$ by the coefficient of $t^{p^i}$ of formal translation by $tv$ modulo products of positive orders. In coordinates this is
$$
 v\mapsto\sum_j v_j^{p^i}[D_j^{[p^i]}].
$$
All mixed monomials vanish modulo $J^2$. The displayed maps span by Lucas' binomial formula, since any other positive monomial splits into a product with invertible coefficient. The twists are implementable by repeated pure-power subspaces of symmetric degree $p$, each coupled to the preceding space by the truncated symmetric algebra. All dimensions are polynomial at fixed $p$. A factor comparison can additionally mark the functional $a\ell_f|_Z$ for $a\in F^\times$.

If $f'(s x)=c f(x)$, transporting directions gives an isomorphism of unscaled marker algebras over $s$ with $\ell_{f'}\circ\phi=c\ell_f$. Moreover **any** marker automorphism over the identity of $V$ acts trivially on $Z$. It fixes $J/J^2$ pointwise and hence all successive powers modulo the next by multiplication. In particular the action on $Z$ over a specified parameter map is unique whenever a marker transport exists. We do not assert that such a transport implies polynomial equality.

The construction can use an auxiliary finite extension $E$ for computational convenience, with all structures over $E$ and the maps required to be $E$-linear by marking the scalar actions in a fixed basis. Always use $V\otimes_F E$ with the map tied to the original $s$ by the base inclusion. Thus labels are still indexed only by $a\in F^\times$, although the socle is one-dimensional over $E$.

## Removing collisions

Write $P=b\prod_j f_j^{m_j}$ with one representative per distinct irreducible factor. Discard indices divisible in multiplicity by $q-1$. Within each remaining degree and multiplicity type take the labels $(j,a)$ with $a\in F^\times$. Identify two labels if their functional-marked algebras are isomorphic over the **identity** parameter map. This test uses ordinary TI with the pencil parameter basis fixed. The action scaling labels by $F^\times$ is free on these classes by socle rigidity. Each orbit has a weight equal to the number of factor indices contributing to it, with each such index contributing one representative to every class in that orbit.

For any ordinary transporter, actual factorization gives a permutation between source and target factors of each type with $f'_{\pi(j)}(s x)=c_j f_j(x)$. It thus induces a bijection of label classes
$$
 [j,a]\longmapsto [\pi(j),a/c_j].
$$
This is independent of representatives by composing marker transports over $s$ and its inverse. Conversely, for a fixed ordinary transporter, if one marked label can be transported over its parameter map to some target label, that target class must be the displayed class by the same composition. This argument also proves functoriality for successive transporters.

To ask whether prescribed images of any list of classes are simultaneously possible, choose representatives and attach independent copies of the corresponding paired markers to the two original inputs along the same parameter spaces. Each isomorphism must use its indicated partner and preserve the scaled functional on the socle. The preceding paragraph proves both directions, even if representatives for different tests repeat the same algebra. These are polynomial-size systems of labeled linear maps and bounded-order tensors, compiled by the [Grochow–Qiao tensor and partition reductions](https://arxiv.org/abs/2306.16317). As usual fixed scalar ports can be provided by a one-dimensional unital algebra and linear data can be encoded by their graphs. No nonlinear constraint on the entries of a transporter is assumed in these tests.

First test ordinary equivalence. On a positive comparison find one class bijection greedily by extending an attainable prefix one class at a time. For the source compared to itself take each successive point stabilizer in a fixed class order. For every possible next image, find one complete bijection realizing it while fixing the preceding points if possible. These representatives generate the image on classes by successively removing coset representatives. All constructions require only polynomially many ordinary queries on polynomial data, even for simultaneous lists of pencils.

Given one realized bijection, match the indices of each source orbit to the indices of its image orbit in any order. For each matched $j,k$ read the unique $c_j$ for which $[k,1/c_j]$ is the image of $[j,1]$. The product of these scalars on the orbit is independent of the matching. Indeed permuting the target indices changes the scalars by ratios of their coordinates in one free $F^\times$-orbit, whose product telescopes. Thus
$$
 \chi(g)=(b'/b)\prod_j c_j^{m_j}.
$$
Discarded factors contribute one. Compute this tuple for the initial bijection and every source generator, then take the coset of the generated subgroup. This gives all attainable values by functoriality. For the three physical characters the ambient group has constant size.

## Construction from raw entries

Use a division-free Pfaffian circuit, for example [Przezdziecki](https://arxiv.org/abs/2302.12081), and Kaltofen's straight-line factorization theorem for multivariate polynomials of polynomial total degree over fixed finite fields. The reference intended here is E. Kaltofen, [Factorization of Polynomials Given by Straight-Line Programs](https://users.cs.duke.edu/~elk27/bibliography/89/Ka89_slpfac.pdf), in *Randomness and Computation*, 1989, pp. 375–412. In positive characteristic the returned programs may represent powers of factors with exponent a power of $p$. Evaluate the factors themselves by inverse Frobenius in the extension field. Use division-free evaluations, or remove divisions by truncated expansion at a regular point and translate back. For the latter, interpolate the homogeneous expansion along the line from the regular point to the argument through the known degree bound, using power series division with nonzero constant term. A common regular point can be selected by random evaluation with the degree bounds of the factorization algorithm, enlarging the extension when needed. For $s$ arithmetic gates the unreduced numerator and denominator degrees at each gate are at most $2^{s+1}$ by induction. For regularity use a separate computational extension of cardinality exceeding $2^{s+2}(s+1)$ times the reciprocal error budget, of polynomial extension degree, constructed by random irreducible polynomials with irreducibility tests. The Taylor evaluations at probes in the smaller common extension below lie in that smaller field and are projected back by linear algebra. Obtain $b$ by evaluating at a random point where $P$ is nonzero. The leading scalar for a chosen tuple of representatives is independent of that point and belongs to $F^\times$.

Here are details of the subsequent evaluation procedure. Take a common extension of polynomial cardinality sufficiently large relative to the number of factors, variables, degree and $H$. Translations of a factor span its Hasse derivatives by coordinatewise interpolation. Begin with the identity translation. Close the retained list under shifting by each of $d+1$ distinct multiples of each coordinate vector, retaining only independent translates. Test independence on each candidate list by evaluating at fresh random points. For $k$ independent polynomials of degree at most $d$, the failure probability on $k$ points is at most $kd/|E|$: conditional on previous successful rows a remaining nonzero polynomial annihilated by them witnesses the bound for the next row. Stop on exceeding $H$. Conditional on success, at most $(H+1)\dim V(d+1)$ tests per factor suffice. Use full-rank probes on a final basis to solve for the product of two translates by adding their shifts. Compute the functional by evaluating at zero, the radical by translation differences from the identity, and the twist maps by univariate interpolation. This constructs all markers in polynomial time, with the total failure probability reduced by a union bound and the factorization error parameter. The initial ordinary test makes a promise on the target unnecessary: after a positive test all factor dimensions agree up to permutation.

## Raw three-mode application with unbounded factor degrees

Take square matrix slices $M(x)$ of size $2r$, with transporter convention $P^\top M'(s x)Q=M(x)$. Suppose the right multipliers $B$ with $M(x)B$ alternating form a line containing an invertible matrix. Recover one generator on each side by linear equations. For every transporter
$$
 B'=\alpha Q B P^{-1}
$$
for some $\alpha\in F^\times$. Enumerate these constants and impose this linear intertwining with the scaled target generator. Then $P^\top M'(s x)B' P=\alpha M(x)B$, so the character comparison above, using the target pencil divided by $\alpha$, reads $\det P$. The determinant of $Q$ follows from the same displayed intertwining. Here one uses the source self-comparisons with $\alpha=1$ after finding a positive test in a given branch. If the label mode is deficient its determinant is freely correctable. More generally the label mode can have another independently readable character. This gives a raw full three-determinant reduction in particular for the deficient-label case.

For explicit examples over $\mathbb F_3$ let $r=kd$ and $d=3^e+1$ for $e\ge1$. Use the alternating pencil
$$
 \begin{pmatrix}D&M\\-M^\top&0\end{pmatrix}
$$
where $D$ runs over all alternating matrices of size $r$, and $M$ is block diagonal with $k$ blocks of size $d$. Block $i$ is diagonal with entries $x_i,\ldots,x_i,y_i$, plus $z_i$ times a cyclic shift. Add one unused label. All variables in different blocks are disjoint.

The multiplier line is scalar. Indeed, varying $D$ forces the upper-right multiplier block to vanish and the upper-left block to be scalar. For the latter, multiplying by every elementary alternating matrix on the left forces all off-diagonal entries to vanish by the zero diagonal condition, then all diagonal entries agree. Taking $M=I$ forces the lower-right block to be the same scalar and the lower-left block $N$ to be alternating. Every $MN$ must be alternating. Block identity projections force $N$ block diagonal. In each block the last coordinate projector forces the last row of $N$ to vanish. For cyclic shift $C$ one has $CN=NC^\top$, so this zero row propagates around the cycle.

The Pfaffian up to sign is
$$
 \prod_{i=1}^k(x_i^{3^e}y_i-z_i^{3^e+1}).
$$
Indeed the entire second half must be matched to the first, giving the determinant of $M$. Each factor is irreducible by primitivity and linearity in $y_i$. Each has Hasse derivative span of dimension at most eight, by expanding translations using the Frobenius power. The product has dimension at least $2^k$ because the derivative spans multiply on disjoint variables. Moreover the squarefree part still has $2^k$ separate monomials. This comparison of representation sizes is in the displayed coordinates, while the individual derivative dimensions are invariant under arbitrary invertible scrambling. Even when $k,d$ grow together the new parameter stays bounded. The reduction does not use the displayed block decomposition, and it does not resolve the unrestricted problem.
