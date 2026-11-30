# Flat degeneration, term orders, and Taylor complexes in pseudo-ASLs

These informal results concern [Grochow and Natarajan, *Gröbner Bases Native to Term-ordered Commutative Algebras, with Application to the Hodge Algebra of Minors*, §9.2](https://arxiv.org/pdf/2510.11212#page=94). They disprove the flatness conjecture as stated, answer the parent-order extension question, construct a Taylor complex for every monomial pseudo-ASL over a field, and rule out a pseudo-ASL term order on standard bipermanents over characteristic zero.

## 1. Killing products can prevent a flat degeneration

**Counterexample to Conjecture 9.3.** Parts (2), (4), and (5) fail over \(\mathbb C\). In part (4), the zero-product sets are nested even for all pairs of abstract monomials and both algebras have the same graded dimension. Nevertheless there is no flat degeneration in the asserted direction, even if the markings are discarded.

Let \(k=\mathbb C\) and take the ten-dimensional vector space
\[
A=k\cdot 1\oplus E\oplus F\oplus W,\qquad E\simeq F\simeq k^3,\quad W\simeq\bigwedge\nolimits^2 k^3.
\]
Give it its unit \(1\). All products between the last three summands are zero except the \(E\)-with-\(F\) products. For these set \(e_i f_j=b_i\wedge b_j\), where \(b_i\) is the \(i\)-th standard basis vector of \(k^3\). The product is commutative and every triple product in \(E\oplus F\oplus W\) vanishes, so it is associative. For \(W\), use the basis \(w_1=b_2\wedge b_3\), \(w_2=b_3\wedge b_1\), \(w_3=b_1\wedge b_2\).

Use the nine basis elements of \(E\oplus F\oplus W\) as generators \(H\), with every abstract monomial of length at least two declared nonstandard. Thus \(1\) and those nine generators form the standard monomial basis. The order
\[
1<e_1<f_1<e_2<f_2<e_3<f_3<w_3<w_2<w_1
\]
is a pseudo-ASL term order. To see the strict multiplication condition, give \(E\oplus F\) grade one and \(W\) grade two. The order compares grades first. If both products are nonzero and at least one factor grade increases, their grades strictly increase. When the factor grades agree and one factor is the unit, the claim reduces to comparing the other factor. The remaining case compares two surviving cross-products of grade-one elements. Their outputs lie in \(W\), and \(e_i f_j\) with \(i\ne j\) has leading monomial \(w_{6-i-j}\). Weak increases in both input positions weakly increase the sum of indices. If that sum is unchanged, both indices are unchanged. A strict comparison then has to switch one factor from \(e_i\) to \(f_i\). For both products to be cross-products, the other factor would switch from \(f_j\) to \(e_j\), which is a decrease. Hence surviving products in the strict multiplication axiom have strictly increasing leading monomials. Since the basis is multiplicative up to scalars or zero, \(A_{\rm gen}=A\) with this marking.

Let \(A'\) have the same basis and products except that \(e_3 f_2\) is set to zero. The same triple-product argument gives associativity. It is an algebra of leading terms for \(A\) by Definition 4.23. The zero-product sets satisfy \(Z_A\subset Z_{A'}\). For products of abstract monomials, this inclusion also holds because these are products of the generators. Any such product involving at least three nonunit factors is zero in both algebras. Thus the only new vanishings occur when the pair of generators whose product was removed is used.

Consider the projective locus of elements whose square is zero. In either algebra the scalar coordinate of a square-zero element vanishes, since its square is the scalar coordinate of the square. The \(W\)-coordinate of the element is arbitrary. Write \(x=(x_1,x_2,x_3)\) for its \(E\)-coordinate and \(y=(y_1,y_2,y_3)\) for its \(F\)-coordinate. In \(A\), the square vanishes exactly when \(x\wedge y=0\), since the cross-products contribute twice their value. The pairs \((x,y)\) with this property have dimension four. For \(x\ne 0\) there are three coordinates for \(x\) and one scalar specifying \(y\), while the subset \(x=0\) has dimension three.

In \(A'\), the square-zero equations on \((x,y)\) are
\[
x_1y_2-x_2y_1=0,\qquad x_1y_3-x_3y_1=0,\qquad x_2y_3=0.
\]
Their solution set has dimension three. On the branch \(x_2=0\), if \(x_1\ne 0\) then \(y_2=0\) and \(y_3=x_3y_1/x_1\), leaving three parameters. If \(x_1=0\) then \(x_3y_1=0\), and either subcase has dimension three. On the branch \(y_3=0\), if \(y_1\ne0\) then \(x_3=0\) and \(x_2=x_1y_2/y_1\), again leaving three parameters. If \(y_1=0\) then \(x_1y_2=0\), and either subcase has dimension three. Adding the independent \(W\)-coordinates increases both affine dimensions by three. Projectivization then gives dimension six for \(A\) and dimension five for \(A'\).

This dimension cannot drop from a generic to a special fiber of a flat degeneration. Here is the finite freeness detail for an algebra over a discrete valuation ring \(R\) with uniformizer \(t\). If the algebra is flat and both fibers have vector-space dimension ten, lift a basis of the special fiber. The ten lifts are linearly independent over the fraction field, since a relation over \(R\) with at least one unit coefficient would contradict independence modulo \(t\). They are therefore a generic basis. If the coordinates of any element in this basis had a pole, scaling the element by a positive power of \(t\) would give an element in \(tA_R\) whose normalized coordinates include a unit, again contradicting the special basis. The algebra is free on the lifts even without assuming it was finite as an \(R\)-module. Its projective square-zero locus is closed in the projective bundle of that free module. Upper semicontinuity of fiber dimension for this proper scheme rules out the asserted degeneration.

Taking \(A_{\rm lt}=A\) and \(A'_{\rm lt}=A'\) refutes part (4). Since \(A=A_{\rm gen}\), it also refutes the first assertion of part (2), and taking \(I=0\) refutes part (5). A nonzero-ideal example for part (5) follows by adjoining to each algebra one independent standard generator \(z\) annihilated by the whole positive-grade part and by itself, and using \(I=kz\). Place \(z\) as the largest element of grade two. Its only surviving products involve the unit, so the order remains valid. The leading ideal of \(I\) is \(kz\), and the quotients return \(A\) and \(A'\).

Under the ordinary unmarked meaning of flat deformation, part (3) also fails. Use \(A'\) as above and \(A''\) obtained from \(A\) by killing \(e_2 f_3\) instead. Exchanging \(e_i\) with \(f_i\) and sending each \(w_i\) to \(-w_i\) gives an isomorphism \(A'\to A''\), so constant families give flat deformations in both directions. The identity between their marked standard bases does not preserve the two products in question.

## 2. Weight descriptions of pseudo-ASL orders

**Answer to the parent-order extension question in Footnote 12 and Open Question 9.4.** A pseudo-ASL term order need not extend to a term order on the parent polynomial ring. In particular, additive lexicographic weights on the parent exponents do not describe all such orders. There is an intrinsic finite-rank lexicographic weight representation for every pseudo-ASL domain.

For the counterexample, use variables \(a<b<c<d<e<f\). In the parent polynomial ring, kill all cubic monomials and all quadratic monomials except
\[
ae,\quad bd,\quad cd,\quad af,\quad bf,\quad ce.
\]
The standard basis consists of the surviving monomials. Order by degree and use the displayed order from smallest to largest on the surviving quadratics. To verify the strict multiplication axiom it is enough, when both products have degree two and both factors have degree one, to check the coordinatewise comparisons between the ordered factor pairs
\[
(1,5),\ (2,4),\ (3,4),\ (1,6),\ (2,6),\ (3,5).
\]
All coordinatewise strict comparisons point forward in this list. Sorting the two factors preserves coordinatewise comparisons, so the check also covers the exchanged factor order. Other nonzero comparisons follow from degree or from multiplication by the unit. Hence this is a pseudo-ASL term order.

If a parent term order restricted to this order, it would have \(ae<bd\), \(bf<ce\), and \(cd<af\). Multiplying the three comparisons would give \(ae\cdot bf\cdot cd<bd\cdot ce\cdot af\). Both monomials equal \(abcdef\), a contradiction. The same comparison rules out additive lexicographic weight vectors on the exponent vectors of these standard monomials.

For domains, there is a class-wide positive statement independent of these examples. Let \(M\) be the set of standard monomials and define \(u*v=\operatorname{LM}_{\rm sm}(uv)\). Products in \(A\) are nonzero, so Proposition 4.5 gives an associative commutative product on \(M\). Its identity is \(1\), and the term order is strictly preserved under translation. Thus \(M\) is cancellative, and the order extends by translation to its group completion \(G\). The standard monomials are products of the finitely many generators \(H\), so \(G\) is finitely generated. An ordered group is torsion-free, hence \(G\) is a finite-rank free abelian group.

The convex subgroups of a totally ordered abelian group form a chain. Every quotient by a convex subgroup is an ordered group, so strict inclusion of convex subgroups strictly increases rational rank. The chain is therefore finite in \(G\). Successive quotients have no proper nonzero convex subgroup, and are Archimedean: if \(a,b>0\) with every \(na<b\), the elements bounded in absolute value by a multiple of \(a\) give such a subgroup. Hölder's theorem embeds each quotient in the additive ordered group of the reals. Extend its real-valued homomorphism to the rational vector space of the full group by linear algebra. List these homomorphisms from the largest quotient to the smallest. The first nonzero coordinate on an element determines its sign, which is the required lexicographic weight representation. One needs at most \(\operatorname{rank}G\) weights. These weights are additive for the intrinsic leading-product monoid. On an abstract standard monomial the weight is the sum of its generator weights, counted with multiplicity. Thus in a domain they also yield an order on the parent polynomial monomials by using an ordinary monomial order to break equal-weight ties. All generators have positive lexicographic weights, and distinct standard monomials have different weights, so this parent order restricts to the given order.

## 3. A Taylor complex with principal intersections

**Answer to Open Question 9.5.** Every finitely generated standard monomial ideal of a monomial pseudo-ASL over a field has an explicit Taylor-type differential graded algebra resolution by principal intersections. Applying a canonical bar construction to the intersection terms gives a free module resolution in general. Over a polynomial ring the intersection complex is exactly the ordinary Taylor resolution.

Let \(A\) be a monomial pseudo-ASL over a field \(k\), let \(u_1,\ldots,u_r\) be standard monomial generators of \(I\), and put \(J_S=\bigcap_{i\in S}(u_i)\) for each nonempty subset \(S\subseteq [r]\). Put \(J_\varnothing=A\). A product of standard monomials is zero or a nonzero scalar times another standard monomial. Therefore each \(J_S\) is spanned by those standard monomials it contains. Over \(k\) this follows first for the principal ideals by expanding the multiplier in the standard basis, and then by taking intersections of subspaces spanned by subsets of a common basis.

Let \(E\) be the exterior algebra over \(k\) with generators \(e_1,\ldots,e_r\) of degree one and differential \(d(e_i)=1\). Inside \(A\otimes_k E\), take the submodule
\[
T_q=\bigoplus_{|S|=q}J_S e_S.
\]
It is closed under the differential, since deleting an index gives the inclusion \(J_S\subseteq J_{S\smallsetminus\{i\}}\) with the exterior boundary sign. It is closed under multiplication because \(J_SJ_T\subseteq J_{S\cup T}\) and exterior products with repeated indices vanish. Augment \(T_0=A\) to \(A/I\). For each standard monomial \(m\in I\), the \(k\)-linear strand with coefficient \(m\) has one basis vector for each subset of \(\{i:m\in(u_i)\}\), including the empty subset. It is the shifted augmented simplex complex on that nonempty set and is contractible by inserting a fixed vertex with the exterior sign. For \(m\notin I\), the strand has only the degree-zero vector, which the augmentation maps isomorphically to its class in \(A/I\). Thus \(T_\bullet\to A/I\) is exact. When each \(J_S\) is generated by one regular standard monomial, taking that monomial as an \(A\)-basis exhibits a free Taylor resolution. For a polynomial ring these generators are the ordinary least common multiples, and the inclusion coefficients are exactly the ordinary Taylor quotients.

For the general free resolution, one can apply the left bar resolution to every \(T_q\). The component in bar degree \(p\) is \(A\otimes_k A^{\otimes_k p}\otimes_k T_q\), free as a left \(A\)-module. The bar differential combines adjacent algebra factors with alternating signs and uses the action on \(T_q\) for the last face. Its augmented complex resolves \(T_q\), with the usual \(k\)-linear contracting homotopy inserting the unit at the left. The Taylor differential consists of \(A\)-linear maps, so it commutes with the bar differential and the sign \((-1)^p\) on the Taylor differential gives a total complex. Taking homology first along bar degrees leaves only \(T_\bullet\), whose homology is \(A/I\) in degree zero. This is a first-quadrant complex with finitely many Taylor columns, so the total homology gives a free resolution of \(A/I\). This construction uses the principal intersections even when a pair has several minimal common multiples or none. Generalized Taylor constructions for affine semigroup rings already use principal intersections. The argument here works as well for zero products and for scalar factors in a monomial pseudo-ASL. [Lars Kastner, *Ext on affine toric varieties*, §3.1](https://refubium.fu-berlin.de/bitstream/handle/fub188/1045/thesis.pdf?sequence=1)

A free resolution cannot always have bounded length, even for one generator. For \(A=k[x]/(x^2)\) and \(I=(x)\), the multiplication-by-\(x\) complex with one copy of \(A\) in every nonnegative degree resolves \(A/I=k\), because the image and the kernel of multiplication by \(x\) both equal \((x)\). Tensoring with \(k\) yields zero differentials and nonzero \(\operatorname{Tor}_i^A(k,k)\) in every degree. Hence no finite-length free complex can resolve this quotient.

## 4. Standard bipermanents do not admit a term order in characteristic different from two

**Answer to Open Question 9.6.** In characteristic different from two, standard bipermanents on a generic \(2\times4\) matrix cannot support a pseudo-ASL term order. The same obstruction applies if there are at least two rows and at least four columns, or to the transposed sizes. This disproves the proposed construction already over characteristic zero. Here standard bipermanents are obtained from standard bitableaux by replacing each determinant factor with the corresponding permanent. [Grochow and Natarajan, Definition 7.3 and Open Question 9.6](https://arxiv.org/pdf/2510.11212) In characteristic two this replacement leaves every polynomial unchanged, and the bideterminant pseudo-ASL term order in Theorem 7.14 gives the construction.

Suppose such a term order exists in characteristic different from two. The polynomial ring is a domain. Use the ordered group \(G\) of the intrinsic leading-product monoid from Section 2. For a nonzero polynomial \(h\), write \(\omega(h)\in G\) for the group element of its leading standard monomial and \(\ell(h)\) for its leading standard term viewed in \(A_{\rm gen}\). Distinct standard monomials have different group elements. The leading-product identity in Proposition 4.5 gives
\[
\omega(hg)=\omega(h)+\omega(g),\qquad
\ell(hg)=\ell(h)\ell(g).
\]
If two summands have unequal weights, their sum has the larger weight. If they have the same weight and their sum has smaller weight, their leading terms cancel. The algebra \(A_{\rm gen}\) is a domain: in the product of two nonzero linear combinations of basis elements, the product of their largest basis elements is nonzero and is strictly larger than every other product.

Write \(a_i=x_{1i}\), \(b_i=x_{2i}\), and \(p_{ij}=a_i b_j+a_j b_i\) for \(i<j\). Put \(\alpha_i=\omega(a_i)\), \(\beta_i=\omega(b_i)\), and \(\delta_i=\alpha_i-\beta_i\). Under the standard bitableau rule, \(p_{ij}\) and \(a_i b_j\) are distinct standard monomials for \(i<j\). The factors of \(a_i b_j\) form a chain in the order of Definition 7.3. If \(\delta_i>\delta_j\), the diagonal summand \(a_i b_j\) has larger weight than \(a_j b_i\), forcing \(p_{ij}\) to have the weight of \(a_i b_j\). This contradicts distinctness. Thus \(\delta_1\le\delta_2\le\delta_3\le\delta_4\).

Now take \(i<j<k\). If \(\delta_i<\delta_j\), then both sums \(p_{ij}\) and \(p_{ik}\) have larger weight on their antidiagonal summands, so
\[
\omega(a_k p_{ij})=\alpha_k+\alpha_j+\beta_i
=\omega(a_j p_{ik}).
\]
Both products are standard. In each case the size-two factor precedes the size-one factor in the minor order of Definition 7.3, since the first row index is one and the first column index \(i\) is at most \(j\) and \(k\). They are distinct, a contradiction. Using the triples \((1,2,3)\) and \((2,3,4)\) proves \(\delta_1=\delta_2=\delta_3\).

For each pair \(1\le i<j\le3\), the two summands of \(p_{ij}\) now have equal weight. The weight of \(p_{ij}\) is strictly less, since it cannot equal the weight of the distinct standard monomial \(a_i b_j\). Leading terms therefore cancel:
\[
\ell(a_i)\ell(b_j)=-\ell(a_j)\ell(b_i).
\]
In the fraction field of \(A_{\rm gen}\), the three nonzero ratios \(\ell(a_i)/\ell(b_i)\) are pairwise negatives. This is impossible in characteristic different from two. The obstruction uses only standard products from the chosen rows and columns, so it persists in larger rectangles.
