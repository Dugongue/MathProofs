# What coefficient restrictions can prove about Deligne's conjecture

## The question

Let $E$ be a number field, $L\subset\mathbb C$ its normal closure, $G=\operatorname{Gal}(L/\mathbb Q)$, and $X=\operatorname{Hom}(E,L)$. A vector $z=(z_x)_{x\in X}$ is diagonal if it is $(x(a))_x$ for one $a\in E$. For a pure motive with coefficients in $E$ at a critical integer $n$, take $z$ to be the vector of finite values divided by the determinant of the plus comparison for the twist by $n$. In the notation of [Deligne, §§1–2](https://publications.ias.edu/node/379) the denominator is $(2\pi i)^{nd_\epsilon}c^\epsilon$ with $\epsilon=(-1)^n$. Rational coefficient bases are fixed. A change of bases multiplies $z$ by a diagonal unit.

We give a complete converse for the use of products over embeddings. This is a theorem about which observations force the period law. The counterexamples to detection below are algebraic vectors, with no claim that they occur as values of motives.

## A sharp integral criterion

Write $P=\mathbb Z[X]$ with basis $e_x$. Choose a finite list of nonzero nonnegative integral vectors $u$ in $P$, including every $G$-translate of each. For each orbit choose a representative $u$, put $K_u=L^{\operatorname{Stab}(u)}$ and prescribe the following test:
$$
\text{there exists }a_u\in K_u\text{ with }
z^{gu}=g(a_u)\quad(g\in G),\qquad z^v=\prod_x z_x^{v_x}.
$$
A zero exponent contributes one. Write $R$ for the integral span of the list and $C=P/R$.

**Theorem 1.** On nonzero coordinates, the tests force diagonality of $z^m=(z_x^m)_x$ for every passing vector if and only if $mC=0$. This holds for each positive integer $m$. In particular the least uniform power is the exponent of $C$ if finite, with exponent one for the trivial group. No such power exists in positive free rank. Failure can always be witnessed with algebraic coordinates respecting complex conjugation and positive at all real embeddings.

On arbitrary vectors one must additionally require that for **each** nonempty proper $S\subset X$ there be a tested orbit with some support contained in $S$ and some support not contained in $S$. This condition is necessary and sufficient to rule out mixed zeros. It is automatic if the list contains a positive multiple of a single basis vector.

**Proof of sufficiency.** For $v\in R$, express $v$ as an integral sum of tested vectors. With nonzero coordinates this gives $z^v\in L^\times$ and $z^{gv}=g(z^v)$, by multiplication and division of the tests. Apply this to $v=me_x$. The stabilizer fixes the answer and transitivity supplies every embedding. The mixed-zero test follows by taking $S$ to be the nonzero support. A field element cannot have just some conjugates zero. Conversely an undetected support gives the passing vector equal to one there and zero elsewhere.

**Proof of sharpness.** Suppose $me_x\notin R$. Choose a homomorphism $C\to\mathbb Z/q$ nonzero on its class, for some $q>1$. This is possible by the elementary divisor theorem, also for a free component. Write $w_y\in\{0,\ldots,q-1\}$ for the resulting coordinates. Then
$$
\langle w,v\rangle\equiv0\pmod q\quad(v\in R),\qquad
m w_x\not\equiv0\pmod q .
$$

Choose a rational prime splitting completely in $L$ and a prime $\mathfrak p$ above it. By weak approximation choose $\pi\in L^\times$ with valuation one at $\mathfrak p$, valuation zero at the other primes over that rational prime, and positive at every real embedding. Pick $q$-th roots $r_g$ of $g(\pi)$ in $\mathbb C$. If $L$ is totally real use positive roots. Otherwise complex conjugation $c$ acts freely by left translation on $G$, so take $r_{cg}=\overline{r_g}$ on its pairs. Set
$$
z_y=\prod_{g\in G} r_g^{\,w_{g^{-1}y}} .
$$
These coordinates have the asserted reality and positivity. For $v\in R$ one has
$$
z^v=\prod_{g\in G}g(\pi)^{\langle w,g^{-1}v\rangle/q}.
$$
The exponents are integral, and relabeling proves the required equivariance, hence all tests. But $z_x^q$ has valuation $w_x$ at $\mathfrak p$ since the decomposition group is trivial. If $z_x^m$ belonged to $L$, then $m w_x$ would be divisible by $q$. This contradiction proves sharpness. In particular the lattice must be used integrally, even with real positivity and algebraicity available.

The forward argument uses the familiar mechanism of group-ring norm relations. See Biasse, Fieker, Hofmann and Page, [Norm relations and computational problems in number fields](https://arxiv.org/abs/2002.12332), and [Computing class groups by induction with generalised norm relations](https://arxiv.org/abs/2411.13124). The converse above realizes every missing power by an explicit failure of simultaneous coefficient descent.

For a transitive $X$ the mixed-zero condition is equivalent to having some singleton support. Indeed apply it to $S=\{x\}$ and use translation. In particular, even perfect integral recovery of units does not by itself treat arbitrary vanishing. This distinction matters because the critical-value conjecture does not assume nonvanishing.

## The motivic tests, including fields external to the coefficient field

We explain when the products are themselves Deligne tests. The comparison is made on the two equal-dimensional spaces of the critical twist. Suppose a coefficient motive and all its indicated summands have the compatible realizations and finite values required for the question. For each field $F\subseteq L$, form $E\otimes_\mathbb Q F$ and take one of its field factors $J$. Base change the coefficient action to $J$ along the corresponding embedding of $E$, then forget coefficients to $F$. This is restriction of **coefficients**, keeping the base variety over $\mathbb Q$. The factors are indexed by orbits $O$ on $X$ of $H=\operatorname{Gal}(L/F)$. Indeed the embeddings over $F$ of one factor restrict to the members of that orbit, once each, since the images of $E$ and $F$ generate the factor.

At an embedding $g|_F$ the normalized value of the resulting $F$-object, with induced bases, is
$$
\prod_{x\in gO} z_x .
$$
The finite local determinants multiply after splitting the coefficient algebra, including inertia invariants, and so do the continued values by uniqueness with compatible continuation. The Betti sign spaces and filtration quotients commute with this splitting. To expand the two bases over $F$ use the same $F$-basis of $J$ on both sides. The change to embedding coordinates then contributes the very same determinant raised to the same dimension on each side and cancels. This is why comparisons of *unnormalized* values do not suffice. The same conclusion up to a diagonal $F^\times$ holds for any choices of rational bases.

Consequently the coefficient assertion for this auxiliary motive gives exactly the orbit test of Theorem 1 for $u=\sum_{x\in O}e_x$. Even if $H$ is smaller than the setwise stabilizer, an element of $F$ giving the product is fixed by that stabilizer since its conjugate coordinates there coincide. Conversely the orbit test implies the coefficient assertion. Direct sums allow nonnegative integral combinations of these rows. For $F\subset E$ and the orbit of the inclusion this is the usual relative norm. The orbit construction also permits fields outside $E$.

**Corollary.** Suppose the values are known to vanish together or to be all nonzero. For example this holds on summands of first cohomology of abelian varieties under [OpenAI, Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture](https://github.com/openai/math/blob/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/paper.pdf), Theorem 7.2 and Corollary 7.3. If the auxiliary assertions hold for a family of orbits spanning $P$ integrally, the original assertion follows. More generally they force exactly the powers in Theorem 1 as a formal implication on nonzero vectors.

One may take all smaller coefficient fields without a search through infinitely many extensions. For any number field $F'$ in the fixed algebraic closure, the image of its absolute Galois group on $L$ is $\operatorname{Gal}(L/(F'\cap L))$. Thus the orbit supports are the same as for $F'\cap L$. A diagonal answer in $F'$ for one such orbit lies in the intersection, because automorphisms fixing $L$ preserve all labels and hence the corresponding coordinate. Here the equality concerns the permutation of the labels of the tested product, with no action assumed on its transcendental factors. Thus the exact row lattice from every test of degree less than $[E : \mathbb Q]$ is generated by the orbit sums of subgroups $H$ with $[G:H]<|X|$. This concerns the operations of scalar extension, selection of a field factor and coefficient restriction. It imposes no limitation on unrelated motivic comparisons.

## Examples

**Involutions.** Suppose $E$ is Galois with group $G$ and use the fixed fields of all involutions. Identify $X$ with $G$. Each relation sets $[g t]=-[g]$ in the quotient for every involution $t$. If the involutions generate, every class is a signed copy of the identity class. If no character to $\{\pm1\}$ sends all involutions to $-1$, some odd word in them is the identity and the quotient is killed by two. In that case the field fixed by any odd-order subgroup of order greater than one kills the quotient: every odd-order element has an even word representative by squaring a power of itself, and the norm relation gives an odd multiple of the identity class. In particular a finite nonabelian simple group of even order meets the conditions. Its involutions generate by normality, there is no sign quotient, and it cannot be a group of order a power of two by the center theorem. Thus in this case coefficient descent of nonzero values reduces to fields of degree at most half the original degree. It does not follow that the auxiliary assertions are already proved.

**The missing power.** For $G=S_3$ imposing every proper-subfield norm gives precisely $\mathbb Z/3$ as quotient. The transpositions identify all classes up to the sign character. The subgroup of order three imposes three times the remaining generator. Sending the classes to their signs modulo three shows nothing further is killed. Thus cubing is optimal, including under positivity when $E$ is totally real. For cyclic $G$ of order greater than one a faithful complex character kills every nontrivial subgroup sum, so no positive power is forced.

**A nonnormal limitation.** Let $E$ have degree $n\ge5$ with normal closure group $S_n$ in its natural action. Every subgroup of index less than $n$ contains $A_n$: its coset representation cannot be faithful by the order bound and every nontrivial normal subgroup contains $A_n$. Hence all smaller-field tests, even the external ones, give only the total product. No power can be recovered in this way.

## Including the division algebra in degree one

Here is the precise change to the tests for simple abelian factors. Let $B/\mathbb Q$ be simple, $D=\operatorname{End}^0_{\mathbb Q}B$ with center $E$ and $[D:E]=d^2$. Use homology, or equivalently $H^1(B)(1)$ via a polarization, transporting endomorphisms accordingly. The plus homology and Lie space are free left $D$-spaces of the same rank, by equality of their rational dimensions. Fix $D$-bases and write $p_x$ for the reduced norm at $x$ of the comparison matrix in the endomorphism algebra of the free module. This is the determinant on a single matrix row after splitting. Let $z_x$ be the value at one of the corresponding untwisted row divided by $p_x$. We assume compatible finite functions and continuation as above. Matrix units identify all rows at the same embedding, including their local factors.

For $F,O,J$ as above let $b$ be the index of $D\otimes_E J$, so this algebra is a matrix algebra of size $d/b$ over a division algebra of degree $b$. Apply a primitive diagonal matrix idempotent in this factor of $D\otimes_{\mathbb Q}F$ to the coefficient extension of $B$. Its normalized test has row
$$
b\sum_{x\in O}e_x .
$$
Indeed after splitting, the idempotent selects $b$ rows in each block over the orbit. The finite functions multiply with those multiplicities. For periods take the identical $F$-basis of the selected part of the free module in the two fixed identifications. The determinant in split coordinates then equals the original determinant because the coordinate changes cancel. In each block this gives $p_x^b$, and at any other embedding the blocks are simply relabeled. This proves the formula. Every idempotent in the factor selects a multiple of this many rows by linear algebra over the division algebra.

Thus the sharp test for such comparisons uses the **weighted** lattice in Theorem 1. In particular even having the full center as coefficient field may give only a $d$-th power when using projectors defined over that field. The theorem locates what these comparisons would force if the auxiliary value laws were proved. It neither supplies those laws nor excludes further dependencies peculiar to actual motivic values.

