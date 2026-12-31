# Compressing multiplicative equations to small permutation actions

## 1. Results

We treat the problem remaining after [rational descent on weight lines](../TensorStabilizersByFlagsAndWeights/Descent.md), with no bound on incidence. The central step is an integer projection with controlled denominators. The denominators can be large, but **every prime-power part is at most the square of the number of positions used in the projection**. After ordinary colors have been compared, each prime needs just one small cyclic group, regardless of the field or the original precision. We give the projection without knowing any automorphism group.

Use dense finite-field tensors on named spaces, in ordered slots including repetitions and duals. The explicit input charges the field presentation, dimensions, slots and all entries. Allow simultaneous conditions on products of determinant powers with signed binary exponents and prescribed nonzero values. Use the homogeneous equations for stabilizers. This includes ordinary and special-linear isomorphism, denoted by GL and SL. All counts include zero.

**Theorem 1 (arbitrary incidence).** Suppose the geometric stabilizer schemes of both objects are smooth and a maximal torus of each has one-dimensional weight spaces within each named space. There is no bound on field size, degree of the splitting field, support incidence, number of named spaces or tensor arity. The following assertions also hold on the explicit larger domain in Section 2.

1. The exact rational comparison count reduces to permutation String Isomorphism by polynomially many polynomial-size queries. Only complete finite-field polynomial factorizations are needed in addition to deterministic polynomial time. After finding the coset of unweighted support matches, one string transporter computation with generators suffices for **all** coefficient and Frobenius equations together. The group used is an extension of the support group by an abelian group with polynomial-size individual cyclic coordinates.
2. There is a quasipolynomial-time procedure with one successful transcript for the count. For polynomially bounded characteristic it is deterministic. In arbitrary characteristic there is also a zero-error randomized procedure of expected quasipolynomial time. In particular the two decisions have unambiguous quasipolynomial-time algorithms.
3. If permutation String Isomorphism belongs to $\mathsf{UP}\cap\mathsf{coUP}$ then the count here belongs to total $\mathsf{FUP}$, with both decisions in $\mathsf{UP}\cap\mathsf{coUP}$.

Here the oracle problem takes a permutation group specified by generators and two explicit strings on its domain. It asks if a group element takes the first string to the second. This is more general in its formulation than ordinary graph isomorphism. We use [Babai's quasipolynomial algorithm, Theorem 1.1.1](https://arxiv.org/abs/1512.03547), with the [correction](https://people.cs.uchicago.edu/~laci/update.html). The usual reduction to a decision oracle for obtaining transporters and generators is recalled below.

**Theorem 2 (reduction to graph isomorphism).** There is a sufficient condition involving only the coefficient incidence matrix $B$ in weight lines, **before** adding Frobenius and determinant equations. Its columns are lines, its rows are nonzero tensor entries. Each entry of $B$ counts primal minus dual appearances of that line in that row. Let
$$
          e(B)=\exp\big(\operatorname{sat}(\operatorname{im}_{\mathbb Z} B)/
                                    \operatorname{im}_{\mathbb Z} B\big),
$$
with the trivial group assigned exponent one. Saturation means intersection of the rational span with the ambient integer lattice. Write $N$ for input length and $m$ for the number of coefficient rows plus the number of lines on one input. Fix a constant $c$. It suffices that
$$
      s^{v_s(e(B))}\le N^c
        \quad\text{for primes }s\le 4m^2
                    \text{ different from the field characteristic}.       \tag{1}
$$
The bound holds, in particular, if the geometric diagonal stabilizer for the tensor equations alone is connected. It does not bound the exponent of the rational diagonal group.

Under (1), replace the String Isomorphism oracle of Theorem 1 by ordinary GI. More precisely, after field arithmetic the permutations satisfying the geometric coefficient and corrected Frobenius equations are exactly the restrictions of the isomorphisms of **one pair of polynomial-size colored graphs**. Simultaneous determinant equations can then be imposed by polynomial-time group calculations on the projected coset. In the absence of determinant equations, including when testing ordinary GL comparison, existence needs just the one graph comparison. For SL one can likewise obtain one graph comparison for existence when some additional sign conditions are automatic, but the general assertion here uses the coset.

Consequently on this class, at polynomially bounded characteristic both the GL and SL decisions are GI-hard and polynomial-time Turing reducible to GI. Over arbitrary characteristic the equivalence of the following unambiguous placements still holds.

* $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.
* Ordinary comparison on this class is in $\mathsf{UP}\cap\mathsf{coUP}$.
* Special-linear comparison on this class is in $\mathsf{UP}\cap\mathsf{coUP}$.
* The exact counts for this class, including prescribed determinant products, belong to total $\mathsf{FUP}$.

These results leave the first placement open. In Section 7 we give an unconditional polynomial-time application under a different structural test that does not require bounded incidence.

## 2. Interface supplied by geometric descent

Use [Descent, Sections 2–3 and 7–8](../TensorStabilizersByFlagsAndWeights/Descent.md), omitting the degree test. We record exactly which conclusions are used. The algorithms for constructing tori, testing tangent curves, finding connected reflection representatives and correcting Frobenius do not invoke the bounded-incidence permutation step. On the larger test domain we require that the splitting procedure reach line weights and that the curve tests of Section 8 there succeed. The smoothness and weight hypotheses of Theorem 1 guarantee these tests. On failing inputs define the total count to be zero. In Theorem 2 also test (1) on both objects and use the same default. Scalar tables of order zero are checked separately. Use fixed choices in the preprocessing. The total default need not identify the true answer outside the tested domain.

On each side there are line vertices with space names, nonzero coefficient rows with tensor names and ordered slots, and a permutation $\tau$ on the lines. It is Frobenius corrected by a connected normalizing representative. It permutes the coefficient rows as well, since the representative stabilizes the tensor and the original Frobenius preserves it. Call the resulting permutation on those rows $\rho$. The unweighted match must preserve all names, slots and directed arrows $i\to\tau i$. It need not respect the uncorrected Frobenius. The colors distinguish types. Each line matching induces at most one matching of all rows and slots. The incidence data are explicit, also for unbounded arity.

For a proposed match $\pi$ of lines pull the target rows back to the source. For every line there is a variable $t_i\in\bar k^\times$, where $k=\mathbb F_q$. On the coefficients the multipliers have matrix $B$. On the arrows the parameters act by
$$
                   t_i\longmapsto t_{\tau i}t_i^{-q}
$$
in the sense that the multiplier in row $i$ is the expression on the right. With $(P_\tau v)_i=v_{\tau i}$ the resulting integer matrix and its commutation rule are
$$
               A=\binom{B}{C},\qquad C=P_\tau-qI,\qquad
               BC=C'B,\qquad C'=P_\rho-qI .
$$
The permutation convention in the last equality follows by applying the two sides to a column vector. Character equations are left out for now. Include every arrow, even when $\tau i=i$. Each row constant is a product of explicitly known nonzero scalars in fields of individual polynomial degree. The source and target values need not be in the same individual field. The counting step first asks which matches admit the multipliers.

Let $V=\mathbb Z^m$ on all rows, $K=V\cap\operatorname{im}_{\mathbb Q} A$ and $Q=V/K$, a free group. The graph matches transport these lattices. If the two sides have incompatible formats one may return zero immediately. Choose $L$ the least common multiple of the unit orders of the individual fields, including both objects. Its bit length is polynomial. All constants lie abstractly in $\mu_L$. In cyclic coordinates a row ratio can be realized by the monomial map over $\bar k$ exactly when its exponent vector belongs to $K\bmod L$. Indeed, Smith form over $\mathbb Z$ puts the map into independent powers and trivial coordinates. Every nonzero power is onto over the closure, even in the characteristic dividing that power. Thus this is an intersection with a geometric image, not a demand that the variables lie in $\mu_L$. This distinction is necessary even in one variable.

For background on the algebraic group inputs to descent see [Milne, *Algebraic Groups*](https://www.jmilne.org/math/Books/iAG2022.pdf). The normal form operations, including lattice bases and transformations of polynomial bit size, use [Kannan and Bachem](https://doi.org/10.1137/0208040).

## 3. A projection without generators

The following lemma works for arbitrary integer matrices, without the form in Section 2. Use both matrices at once. Assume $m\ge 1$, the empty case being immediate.

**Lemma 3.** One can construct integer endomorphisms $F$ of the row lattices on the two sides and the same positive integer $D$ on both sides, equivariantly for every matching between or within the sides, satisfying
$$
                F K=0,\qquad (D I-F)V\subseteq K,\qquad
                s^{v_s(D)}\le 4m^2 \quad\text{for every prime }s.
$$
The construction is deterministic polynomial time. It does not require a matching or any permutation group generators.

**Proof.** Work on the disjoint union of rows and columns of both systems. Initially color ordered pairs by the row or column types of the endpoints, equality, whether they belong to the same input, and the relevant matrix entries in each orientation. Do not distinguish left input from right input by a color. Refine the colors by retaining the old color and adjoining, for each ordered pair of colors $a,b$, the number of intermediates giving colors $a,b$ on the two successive pairs. Keep transpose colors as well. Stop when the partition no longer splits. Its cell matrices span a rational algebra $\mathcal A$ containing the identity, closed under transpose. Indeed the counts express products of the cell matrices as linear combinations of cell matrices. This is the elementary coherent-configuration construction, as in the [Weisfeiler–Leman algorithm](https://arxiv.org/abs/1002.1183). At most quadratically many refinements are needed.

The orthogonal projection onto this matrix algebra for the entrywise inner product is cell averaging $E$. For $U,W\in\mathcal A$ it satisfies
$$
                  E(UXW)=U E(X) W .
$$
In fact the residual $X-E(X)$ is orthogonal to every $U^{\mathsf T} Z W^{\mathsf T}$ with $Z\in\mathcal A$. Work in the row corner of the algebra. The orthogonal projection $\Pi$ onto the complement of the rational column image of the combined block diagonal matrix belongs to this corner. The block matrix is available from the initial colors, so the product with its transpose is in the corner. Projection onto its kernel is a rational polynomial in that product by removing the zero factor from its minimal polynomial and normalizing the remaining polynomial at zero. For a nonsingular product use zero.

On each side choose **any** integral splitting $f$ annihilating $K$ and inducing the identity on $Q$. Such a splitting is given by an integral basis extending a basis of the saturated sublattice. Take their block sum. Then
$$
                   f\Pi=f,\qquad \Pi f=\Pi .
$$
Consequently $E(f)\Pi=E(f)$ and $\Pi E(f)=\Pi$. The same-side color keeps all cross entries zero. Every within-side automorphism and every exchange by a matching and its inverse preserves all the colors, so the averaged maps are equivariant. Let $D$ be the least common multiple of the sizes of cells on row pairs, each of size at most $(2m)^2$. Set $F=D E(f)$ on each diagonal block. This is integral. The two projection identities give the required kernel and image assertions, using saturation to return from rational membership to integer membership. Each prime-power part of the least common multiple occurs in a single cell size. Its bit length and the bit lengths of all outputs are polynomial. $\square$

For comparison, if a permutation group on a single row set were already supplied, one could average a splitting over that group. Even there the relevant denominators divide the lengths of orbits on ordered pairs. Using the full group order instead would lose the bound needed below.

## 4. Reducing the precision in one step

Factor $L$ only at primes dividing $D$, by trial division up to $4m^2$. The remaining part $L_0$ is coprime to $D$. On that part equality of classes in $Q/L_0 Q$ is exactly equality of their $F$-images modulo $L_0$, as $F$ kills $K$ and induces the unit $D$ on the quotient. Each output row is an ordinary color. Compute its value as a product of powers in the primary hosts described below. There is no need to choose a generator of the large cyclic group.

Now take $s\mid\gcd(L,D)$, $a=v_s(L)$, $b=v_s(D)$, $h=s^b$. The original modulus $s^a$ can be enormous, while $h\le4m^2$. Write $x\in V$ for any integral lift of an input vector of exponents on this part. Compute
$$
             z(x)=\operatorname{res}_{s^a}\big((D/h)^{-1} F x\big)
$$
where inversion is modulo $s^a$ and the result uses least nonnegative residues coordinatewise. Add $z(x)$ to the ordinary colors. In the free group $Q$, denoting classes by brackets, define the residual class
$$
                  u(x)=\frac{h[x]-[z(x)]}{s^a}\pmod{h Q}.
$$
The numerator is divisible by $s^a$ because $F$ induces multiplication by $D$. Changing the lift of $x$ changes the quotient by a multiple of $h$. Compute any representative $r(x)\in V/hV$ by Smith coordinates. Choices of sections for these representatives need not be equivariant.

**Lemma 4.** For a proposed match $\pi$ and input vectors $x,y$, one has
$$
       \pi[x]=[y]\pmod{s^a Q}
       \quad\Longleftrightarrow\quad
       \pi z(x)=z(y)\ \ \text{and}\ \
       r(y)-\pi r(x)\in K_y\bmod h .
$$
Indeed a class match forces the color equality by Lemma 3. Under that equality the difference of the residual classes is $h([y]-\pi[x])/s^a$. It vanishes modulo $h$ exactly for a match, by torsion freeness of $Q$. This includes the case $a<b$. The proof uses no bound on $a$. $\square$

Here are the field details for implementing the tests. Use the compatible finite fields and host construction of [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md). In summary, use towers of prime-power extension degrees, tensoring the parts of coprime degrees. The degree-$d$ and degree-$f$ fields intersect in the degree-$\gcd(d,f)$ field with the indicated compatible inclusions. Split $L_0$ into coprime pieces each dividing a single participating field order. For remaining modulus $R$ and an order $H$ take the piece
$$
                R/\gcd\big(R,(R/\gcd(R,H))^{1+\lceil\log_2 R\rceil}\big).
$$
It takes exactly the entire prime powers of $R$ attained in $H$. Remove it and continue through the fields. To project an individual unit onto a piece, take its power given by the Chinese remainder projection on its own group order. Transport through the intersection to the host. For a product of constants project each factor independently. This makes the $F$-tests ordinary ordered lists of comparable field elements even when $\pi$ changes field degrees.

For a prime $s\mid\gcd(D,L)$, use one common host for its full power. The prime is at most $4m^2$ and differs from the characteristic. Choose an order-$s$ root from the complete factorization of the prime cyclotomic polynomial and successively take an $s$-th root inside the host until reaching order $s^a$. Each step has degree at most $4m^2$. Use a fixed ordering. The elementary cyclic coordinates on this part are recovered one digit at a time. After dividing out the known lower digits of a unit, raising to $s^{a-i-1}$ gives the $i$-th digit by comparison with the $s$ powers of the same order-$s$ root. There are only polynomially many digits. All the calculations here concern the explicit coefficients of tensor comparison. Only the small-prime part needs these coordinates.

Sorted complete finite-field factorizations admit one verified transcript by product checks and the Frobenius irreducibility test. The cited field construction uses just such factorizations and deterministic linear algebra. For polynomially bounded characteristic use the deterministic fixed-space procedure there. Alternatively use [Cantor and Zassenhaus](https://doi.org/10.1090/S0025-5718-1981-0606517-5) with verification and sorted output for expected polynomial time at arbitrary characteristic.

## 5. One string transporter after support matching

Use GI to obtain an unweighted match and generators of the unweighted automorphism group, or certify absence. Colored graphs encode each ordered slot by a position vertex between the row and the line. Directed arrows use distinct endpoint colors. GI reduces to strings on ordered pairs under the induced symmetric group. Pull back the target by the chosen match. Let $P$ be the resulting permutation group of the common support, with its faithful action on the lines and induced actions on rows.

Use a fiber of $h=s^{v_s(D)}$ points over each row for each prime treated by Lemma 4. Its labels are $\mathbb Z/h$. On these fibers allow the group $K\bmod h$ of translations given by an integral basis of $K$ reduced modulo $h$. Use the independent product for the different primes. Lift $P$ by permuting fibers with unchanged internal labels. The translations are normalized by $P$ since $P$ preserves the rational column space of $A$ and hence its saturation. All generators are explicit permutations of polynomial degree. Include the lines, ordinary colored row points and all the fibers. For each fiber mark the single point indexed by its residual representative $r(x)$ or $r(y)$. A group element transports the two strings exactly when it matches the ordinary colors and sends the marked points to the required positions.

By Lemma 4 the permissible line permutations are precisely those admitting geometric scalar solutions of all rows of $A$. The translation vector for a successful permutation is forced by the markings. Only the projected permutation coset is needed, obtained by restricting a representative and generators of the output string coset.

A string decision oracle gives a representative by testing candidate images under successive point stabilizers, translating the target by the inverse of a coset representative and choosing the first feasible image. Apply the same process to the source string for every possible next image at each level of its pointwise stabilizer chain. Only a single extension per feasible image at each level is needed for generators and order. Use [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) for permutation group operations. Individualization works similarly for colored GI.

### Restoring determinants and the rational count

Use [Descent, Section 5](../TensorStabilizersByFlagsAndWeights/Descent.md) with the extra arrow rows of Section 7.3 there. Pull back by a representative, using actual frame determinants. The normalized geometric columns on each original Frobenius cycle have a basis determinant relative to a rational basis whose $q$-th power is that determinant times the cycle sign. This determinant therefore has degree at most two. Include this degree in the host construction.

Append one row for each determinant product. Use its monomial on the line scalars and the sign character from permutations on the source lines. Recompute saturation for the augmented exponent matrix. On the quotient of row values by this geometric monomial image, let $[x],[y]$ be the augmented source and pulled-back target classes, adjusting targets by the characters of the base frame matching. On the residual permutation group let $\eta(g)$ be the signs on the new rows in additive notation. Then
$$
               c(g)=g[x]-[x]+\eta(g),\qquad d=[y]-[x]
$$
are supported modulo the image on the determinant rows alone, by feasibility on all earlier rows. That subgroup is fixed pointwise, so $c$ is a homomorphism. The final permutation test is $c(g)=d$.

These values have representatives in the finite hosts. The finite quotient by the saturated image injects into the geometric quotient. At primes larger than the permutation degree the homomorphism is zero by coprimality. Test the discrepancy by integer Smith rows evaluated as power products. At the remaining primes the elementary coordinates of Section 4 give a finite abelian group with explicit Smith coordinates. Solve for the required generator powers by linear congruences. For the kernel take the normal closure of commutators and the words from a lattice basis of all homogeneous relations on generator images, since the abelianized free group on the generators is free abelian. Adjoin missing conjugates under generators and their inverses and compress by permutation membership. Every strict enlargement at least doubles the order. See also [Selection, Lemma 3](../TensorStabilizersByFlagsAndWeights/Selection.md).

Each successful permutation contributes the same number of scalar solutions, the product of the prime-to-characteristic parts of the Smith invariants of the **unsaturated** augmented matrix, of full column rank by the arrow rows. Multiply by the number of successful permutations. By [Descent, Sections 4 and 7](../TensorStabilizersByFlagsAndWeights/Descent.md), the result counts aligned fixed comparisons, converted to the rational count by the factor
$$
              q^{u+l}\frac{\sum_{w\in W^\tau}q^{\ell(w)}}{|W^\tau|}.
$$
Here $u$ is the unipotent radical dimension, $l$ the number of positive roots of the reductive quotient, $W$ its Weyl group and $\ell$ absolute length. All data and the factor are computed there independently of valence. Each stable component contributes the order of the corrected rational normalizer to the aligned count and the order of the rational identity component to the original count.

This proves the oracle assertion of Theorem 1. Guessing complete sorted field factorizations and then using deterministic quasipolynomial string comparison gives exactly one completed computation. Alternatively use the two field algorithms of Section 4. For a decision oracle in $\mathsf{UP}\cap\mathsf{coUP}$, guess the answer bit and require the corresponding positive or negative verifier. Exactly one continuation survives. Induction on adaptive queries gives the total $\mathsf{FUP}$ conclusion and both decisions by testing the count for zero.

## 6. Replacing translation generators by a graph

A high-order obstruction to writing the translations by the given columns can persist even when the variables are only needed modulo $h$. The following lifting argument explains why condition (1) can use $B$ alone and can ignore arbitrarily large orders coming from the Frobenius equations.

**Lemma 5.** For a prime $s$, take $h=s^b$ and $w=s^{v_s(e(B))}$. With source data as in Section 2, a pair $(x,y)$ of residual vectors on the coefficients and arrows belongs to $K\bmod h$ if and only if there are lifts $X,Y$ modulo $h w^2$ reducing to this pair, and a vector $v$ modulo $h w^2$, such that
$$
               Bv=wX\bmod h w^2,\qquad
               BY=C'X\bmod h w .
$$

**Proof.** Work over $\mathbb Z_{(s)}$, the rationals with denominators prime to $s$. Let $U$ be the saturated image of $B$ over this ring. Then $wU\subseteq\operatorname{im} B$. The localized $K$ consists of pairs with $X\in U$ and $BY=C'X$ exactly. Indeed $C$ and $C'$ are invertible over the rationals and the equality gives $X=BC^{-1}Y$. Reduction of the localized lattice gives the same residues as the integral lattice.

An exact pair has the required witnesses by $wU\subseteq\operatorname{im}B$. Conversely take integer representatives of the witnesses and put $X'=Bv/w$. This is integral at $s$, belongs to $U$, and agrees with $X$ modulo $hw$. Thus $BY-C'X'$ is in $h w U$, since $C'$ preserves the rational image of $B$ and $U$ is saturated. It is $h Bz$ for some integral-at-$s$ vector $z$. The pair $(X',Y-hz)$ is exact and has the requested residues. $\square$

We give a graph construction using **translations** as the unknowns. Include the colored support graph with vertex types for every line, row and ordered slot. Encode a variable of modulus $t$ by a directed cycle of length $t$, attached as a fiber over its specified position. Internal translations are precisely the allowed maps of a colored directed cycle. Give distinct roles different colors. Use a singleton when $t=1$. A reduction of residues from one modulus to a divisor can be enforced by the graph of that map. Addition is imposed by the ternary relation of all triples $(a,b,c)$ with $a+b=c$ on three specified fibers of equal modulus. Its preservation is equivalent to the same equation on the three translating offsets, by applying it to any one triple and then to all triples. Likewise for multiplication by a specified integer using the graph of that endomorphism. Use the same relations on both sides.

For every small prime in Lemma 4 provide the variables $X,Y,v$ of Lemma 5 as fibers at the corresponding rows and lines. Add projected residue fibers modulo $h$ at the rows. Mark the single point given by the computed representative on each source residue fiber, and likewise in the target. A map over $\pi$ has the prescribed residual differences as offsets on these projected fibers. Use the homogeneous equations of Lemma 5 on the larger offsets, with the appropriate modulus projections. Each sum in $B$ is given by the ordered slots of a single coefficient, so use a succession of ternary additions along this fixed order, with negation for dual slots. The two terms of $C'$ use the row and its designated successor. These operations introduce no arbitrary ordering of the many rows meeting a line. Intermediate values use fibers attached to the specified row and stage. The equations on offsets have exactly the required existential meaning, since any offsets fulfilling the relations translate all tables correctly. Include also the ordinary colors from Section 4.

All tables have polynomial size by (1) and $h\le4m^2$. Relations have bounded arity and can be converted to colored graphs by one vertex for each relation tuple with separately colored position vertices. Include links to the corresponding base row or stage wherever a relation is local. This ensures that an isomorphism restricts to a single consistent support permutation. Conversely any such permutation and compatible offsets extend on all these tables. One may remove vertex colors by a pendant path encoding together with enough leaves to identify the original vertices. Project all resulting generators to the original lines. Auxiliary graph maps may have multiplicity, which is why the true count is computed from the projected group and the Smith invariants instead of the graph group order.

By Lemmas 4 and 5 these graph isomorphisms project exactly onto the permutations required at the start of the determinant step. A preliminary GI test on the support is unnecessary, since Lemma 3 was simultaneous on both inputs. Section 5 now proves the reduction and the forward implication for unambiguous complexity.

For the reverse implications use [Descent, Section 9](../TensorStabilizersByFlagsAndWeights/Descent.md). The incidence tensor on the augmented graph has a row for every incident vertex-edge pair, with a private line in its third slot. Those columns give an identity submatrix of $B$, so $e(B)=1$. The degree-three and degree-four vertices permit adjustment of all three determinant signs over every finite field, and the stabilizer schemes for both actions are smooth with line weights. The graph reduction therefore lies inside (1) for both actions. Positivity of a total unambiguous count and its complement are unambiguous decisions. This proves Theorem 2.

## 7. Tests independent of the torsion exponent

For each $h=s^b$ of Lemma 4 let $K_h=K\bmod h$ and $U_h=K_h^\perp$ under the usual pairing on $(\mathbb Z/h)^m$. Then $U_h^\perp=K_h$ by Smith form.

### Ordered tuples of rows

Fix $t\ge 0$. Give the unweighted structure all the ordinary colors of Section 4. For each ordered tuple of at most $t$ row positions distinguish the tuple in order and perform ordinary color refinement. Use distinct colors for roles, ordered incidence positions and distinguished indices. Take the partition of row positions into final colors in invariant order, obtained by repeatedly sorting old colors and neighbor count lists. A color match carrying this tuple must identify these partitions in order.

For this tuple take the submodule of $U_h$ of vectors constant on each final color class. In the smaller list of class coordinates compute its canonical generators by taking the Hermite basis of the inverse image lattice modulo $h$ and reducing the basis. Use the class membership matrix and the equations defining $U_h$. The result is canonical under any match of the tuples, since these equations define the same submodule in the ordered coordinates. Lift each vector back to row coordinates. Color the tuple by the ordered list of the pairings of these vectors with $r(x)$ modulo $h$. Include class sizes and the list of class-coordinate generators. These colors are independent of the choice of representative $r(x)$ since each functional kills $K_h$.

**Proposition 6.** Suppose on each object the lifted test vectors across all tuples generate $U_h$ for every residual prime. Then exact coefficient matching including corrected Frobenius is equivalent to preserving all the ordinary and tuple colors on the unweighted structure. This gives the graph conclusions of Theorem 2 on this domain.

Indeed for a color match the differences in Lemma 4 annihilate the generated module and so belong to $K_h$. Conversely all colors are necessary. Generation is checked by Smith form. The number of tuples and extra vertices in the colored graph is polynomial.

### Sums with many orders

There is another test with the same conclusion. It uses the actual projection $F$ of Lemma 3. For a residue vector $v$ modulo $h$ one has
$$
        v\in K_h\quad\Longleftrightarrow\quad
        \exists V'\equiv v\pmod h\quad F V'=0\bmod h^2 .
$$
In one direction take an exact lift in $K$. In the other, passing to $Q$ gives $D[V']=0\bmod h^2$, so $[V']=0\bmod h$ by the precise $s$-valuation of $D$ and the freeness of $Q$.

For each output position $i$ we need to impose the sum on just the set $J_i$ of nonzero entries of its row of $F$ modulo $h^2$. Suppose we can give a nonempty polynomial-size list of orders of each $J_i$ carried to the corresponding lists by every ordinary color match. For instance, distinguish $i$ and each ordered tuple of at most a fixed number of other vertices in turn. Use every resulting color refinement that separates the members of $J_i$ to order them, and remove duplicates. The empty set admits the empty order. The entries of $F$ and all sets $J_i$ are equivariant under the structural matches by construction.

Use fibers modulo $h^2$ for $V'$ and projected marked fibers modulo $h$ as in Section 6. For each order on the list impose the same weighted sum in that order, using a separate chain of addition tables. Attach the order as an ordered tuple to the corresponding output position, and give each stage its position number. Empty sums require no conditions. A zero output can be enforced by marking zero on an output fiber. Since all orders are included, no true match is lost. Since at least one is included, each row equation holds. The displayed equivalence gives the graph reduction without (1).

The tests can be chosen independently at each prime, with the same choice on both sides. Any criterion using both inputs is checked in the actual joint construction. These give algorithms on passing pairs, with the same zero convention on failure.

### A polynomial-time consequence without a graph oracle

**Proposition 7.** Use ordinary colors and tuple colors as above, without assuming the tuple tests generate $U_h$. Repeat the tuple procedure a polynomial number of times, retaining earlier colors, with a fixed bound on tuple lengths and tuples always chosen from the original row positions. At each round a tuple is attached to the row positions by an ordered relation. Duplicate occurrences of a tuple can be represented by its single vertex with a list of colors. Apply the graph test of [Weights, Sections 3–5](Weights.md) to the enriched colored incidence graph, treating arrow and position data as in Section 5. If the test reaches discreteness on both sides, the true rational count is computable with a unique polynomial-time transcript, deterministically for polynomially bounded characteristic. No bound on $e(B)$ or incidence is needed.

Every feasible match respects the enrichment by induction. In particular these colors need not be invariant under all unweighted symmetries. The resolution test gives disjoint cases of candidate permutations with bounded nonabelian composition factor orders. Keep tuple and position vertices forced by their ordered incidences. Apply Section 5 separately in these cases after pulling the target back by a representative. Each string group still has bounded nonabelian factor orders because the translation kernel is abelian. String comparison and stabilizers in these groups are deterministic polynomial time by [Weights, Section 2](Weights.md), or by bounded-factor permutation color transport. Merge the nonempty coefficient cosets by including their source generators and relative representatives, since the feasible coefficient permutations themselves form a coset. Then impose determinants and perform the rational count conversion. In repeated enrichment use one color for the entire previous data on a tuple before adding the next list, retaining equality information by joint sorting across both inputs. This keeps all bit lengths polynomial.

As a simple illustration, take one space with basis $e_i$ and two marked operators on its tensor square. One projects onto the span of the $e_i\otimes e_i$ and the other is diagonal with nonzero entries $c_{ij}$ at $e_i\otimes e_j$. The monomial stabilizer description and smoothness for GL and SL are proved in [Graph, Section 8](Graph.md). In these frames the unweighted support has every permutation. Each operator coefficient row has zero exponents, so the single-row functional is in $U_h$ and is detected by the tuple test with one marked row. Together with the ordinary colors it recovers equality of these entries across a match: the projection and residual identities of Lemma 4 apply on every zero row separately. Thus even if each row of the coefficient matrix has a different multiset of values, no distinction in the support is needed. With pairwise distinct row multisets, the coefficient colors separate all the lines by refinement. To apply the resolution test directly, include the diagonal projections of the stable vertex colors after refinement, an equivariant choice. Once the lines are distinguished, all ordered rows and auxiliary positions are distinguished. This provides a dense example with full symmetric unweighted action.

Neither this example nor the reduction to string comparison gives unrestricted two-sided unambiguous polynomial time.
