# Counting comparisons by the group on the slice space

**Theorem 1.** Both the fixed-slice family and the full recursive family of [Rational determinant images](Images.md) admit exact rational comparison counts in total $\mathsf{FUP}$, including zero. The counts can impose arbitrary simultaneous determinant equations with signed binary exponents and prescribed values. At polynomially bounded characteristic the algorithm runs in deterministic polynomial time. On failed domain tests return zero.

The [deterministic fixed-slice decisions](Determinants.md) require no factorization. For counting we allow complete finite-field polynomial factorization with its unique sorted transcript. We count ordinary comparisons first. Their determinant image was computed separately in [Images](Images.md). Section 5 shows how to combine these results.

## 1. The small algebraic group

Suppose the number $m$ of slices is fixed and let $P$ be the geometric image in $\mathrm{GL}_m$ of the ordinary stabilizer over $k=\mathbb F_q$. Use reduced varieties for geometric groups. The affine description $P^+$ of [Determinants, Section 3](Determinants.md) is an open subset of $P\times\mathbb A^1$ with a redundant inverse variable, surjecting onto $P$ geometrically. This remains true on intersecting $P$ with a closed subgroup of $\mathrm{GL}_m$ and imposing its equations in $P^+$. Thus geometric connected components on either side correspond, since components of an algebraic group are disjoint irreducible varieties. The same applies over finite extensions.

Compute the number $f$ of Frobenius-fixed geometric components of $P$ by the [component algebra construction](../DeterministicSliceComparisonAndGeometricComponents/Components.md). Write $L=P^\circ$. Then
$$
                         |P(k)|= f\,|L(k)|
$$
by Lang's theorem. Our main task is to compute $|L(k)|$. This calculation works more generally for any closed subgroup $P$ given by affine equations in a fixed matrix size, using a determinant inverse coordinate in place of the auxiliary presentation when appropriate.

We can describe $L$ by polynomial-size constructible conditions. Indeed the component algebra in the affine presentation is given with polynomial representatives. Evaluate it on the fiber above the identity, using one geometric sample. The component idempotent there is the unique element taking value one there and annihilating the kernel of this evaluation on the component algebra. This follows by extending the algebra to a product of geometric fields. The functional is defined over the coefficient field because the component above the identity is fixed. Linear algebra therefore gives this idempotent over the coefficient field. Impose its value one in the presentation and project. The same construction gives the identity component of any intersection with a specified flag stabilizer. We never count rational points of the auxiliary fibers.

## 2. Effective geometry used here

All geometric computations in this section have a constant total number of scalar variables and polynomial degrees and input lengths. We explain the effectiveness to distinguish fixed-dimensional operations from general rational point search.

* Boolean conditions can be expanded into polynomially many realizable zero patterns. For $s$ polynomials of degree at most $D$ in $b$ variables, the products of the polynomials nonzero in each realizable pattern are independent. Evaluate at realizing points ordered by size of nonzero set. The evaluation matrix is triangular with nonzero diagonal, since a product can survive only on a superset. Hence there are at most $\binom{b+sD}b$ patterns. Grow prefixes one test at a time, checking geometric feasibility by multiplying the required nonvanishings and adjoining one inverse, as in [Determinants, Section 2](Determinants.md).
* To project one coordinate from a conjunction, use a single inverse for the product of inequations. In the variable to be eliminated and that inverse, geometric infeasibility is membership of one in the specialized ideal. Fixed-variable membership bounds give a linear system whose consistency is tested by ranks, uniformly over all specializations. The polynomial rank tests of [Determinants, Section 3](Determinants.md) use only boundedly many formal compression variables at a time and output polynomially many coefficient polynomials. Take Boolean combinations and iterate. This gives quantifier elimination for the bounded number of coordinates used below, including universal quantifiers by complementation.
* The dimension of a nonempty constructible subset is the largest number of coordinates to which its projection is dense. For an irreducible closure this follows by taking a transcendence basis among coordinates, and finite unions take the maximum. Density of a constructible formula on affine space is tested at independent indeterminates. For a family with parameters the same test is a Boolean combination of coefficient conditions on the parameters, checking which polynomials vanish identically in the selected coordinates. Thus fiber dimensions are available as constructible conditions as well.
* To take a geometric sample, apply the finite reduced solution algebra construction of [Determinants, Section 2](Determinants.md) to a feasible pattern and select one field factor by a fixed rule using complete polynomial factorizations. All choices can be based on ordered coordinates and sorted factorizations. We use only a bounded number of successive field enlargements, so the extension degrees remain polynomial.

## 3. Borels and rational cells

Use the standard structure theory of connected linear algebraic groups, including Lie–Kolchin, conjugacy of Borel subgroups and the Bruhat decomposition. See [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2022.pdf), in particular Chapter 21 for the reductive case. We give the counting argument to include nonreductive and nonsplit groups.

Represent a full flag by a basis of the ambient space. Choose a geometric flag maximizing the dimension of its stabilizer in $P$, by the parameter test and sampling in Section 2. The identity component $B$ of this stabilizer is a Borel subgroup of $L$. Indeed it is connected solvable by triangularity, and every Borel of $L$ fixes some flag by Lie–Kolchin. The maximum dimension is therefore the Borel dimension. Construct $B$ by Section 1.

Let $F$ be ordinary $q$-Frobenius. Choose geometric $h\in L$ with $h F(B)h^{-1}=B$ by conjugacy and Section 2. The equations describing $F(B)$ simply have coefficientwise $q$th powers. No degree-$q$ equations are needed. Put $\Phi=\operatorname{Int}(h)\circ F$. By [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf), $h=a^{-1}F(a)$ for some $a\in L$, so $\Phi$ is conjugate to $F$ by a change of coordinates and is a Frobenius structure stabilizing $B$. In particular $|L^\Phi|=|L(k)|$. The algorithm never has to find $a$.

Enumerate the geometric double cosets $C=BxB$ inside $L$ by sampling a point outside all earlier cosets. Each coset is described by an existential formula and can be eliminated immediately. There are boundedly many cosets. Indeed $R_u(L)$ lies in every Borel, so the cosets correspond to the Weyl group of the reductive quotient by Bruhat decomposition. Its rank is bounded by $m$, since a maximal torus lifts and embeds in $\mathrm{GL}_m$. Its Weyl group has bounded order, for example by the classification of reduced root systems in bounded rank. Equivalently the Weyl group on a maximal torus of $L$ acts faithfully on that torus and permutes the weights of the faithful ambient representation, which separate torus points. For each coset compute its dimension and test $\Phi(x)\in C$ by powering the sampled point and conjugating. This tests $\Phi$-stability.

The order formula is
$$
                |L(k)|=|B^\Phi|
                    \sum_{\Phi(C)=C} q^{\dim C-\dim B}.                 \tag{1}
$$
Here are the details. A stable double coset is transitive geometrically under $B\times B$ acting on the left and by inverse on the right. It has a fixed representative by Lang in $B\times B$. At such a representative $x$ the stabilizer is isomorphic over the rational structure to $I=B\cap xBx^{-1}$. This group is connected and contains a maximal torus of $B$. Indeed after dividing by $R_u(L)$ this is the intersection of two reductive-group Borels, which after Bruhat reduction is a maximal torus times the common positive root groups. Taking the inverse image restores the connected unipotent radical. The map $I\to B/R_u(B)$ is onto with connected unipotent kernel, since a common maximal torus maps isomorphically to the quotient and the remaining group is unipotent. Thus Lang in $I$ gives transitivity on fixed points and the two groups $I,B$ have the same torus quotient over the rational structure. A connected smooth unipotent group over a finite field has order $q$ to its dimension, by its split filtration. Lang gives surjectivity on rational points for these quotient maps. Consequently
$$
           |C^\Phi|=|B^\Phi|^2/|I^\Phi|
                  =|B^\Phi|q^{\dim B-\dim I},
                 \qquad \dim C=2\dim B-\dim I .
$$
All arguments with intersections may use reduced groups over the perfect field. This proves (1).

## 4. Computing the torus contribution without choosing a rational flag

Let $\delta_1,\ldots,\delta_m$ be the diagonal characters of $B$ in the chosen geometric flag basis. The diagonal image $T$ realizes $B/R_u(B)$, since a maximal torus is represented faithfully on the successive lines and the kernel is the unipotent radical. The characters span its rational character space $V=X^*(T)\otimes\mathbb Q$, potentially with many dependencies.

Find a permutation $\pi$ such that
$$
                       \delta_i(\Phi(b))=\delta_{\pi(i)}(b)^q .
$$
Test the equivalent identities
$$
            \delta_i(hyh^{-1})=\delta_{\pi(i)}^{(q)}(y)
                             \qquad(y\in F(B)),
$$
where the superscript denotes a coefficient twist alone. Such a permutation exists since the two lists give the eigenvalues of conjugate matrices. More explicitly the two monic products of linear factors coincide as polynomials over the function field of the irreducible variety $F(B)$, giving one permutation valid identically. All permutations can be tried because $m$ is fixed.

Let $\sigma$ be the induced action of this permutation on $V$, so pullback by $\Phi$ on characters is $q\sigma$. We explain how to discard all dependencies. Put $l=\operatorname{ord}(\pi)$. For each divisor $d\mid l$ compute the dimension of the image of $B$ under the tuple of characters
$$
                       \prod_{j=0}^{l/d-1}\delta_{\pi^{dj}(i)}
                                  \quad(1\le i\le m).
$$
This uses only bounded products and Section 2. The dimension equals the rank of their character span since the map factors through a torus. Their rational span is exactly $V^{\sigma^d}$ by the averaging operator. If the characteristic polynomial of $\sigma$ has cyclotomic multiplicities $c_e$, these dimensions are $\sum_{e\mid d}\varphi(e)c_e$, so all multiplicities are determined recursively. This works even when the characteristic divides $l$, because the averaging assertion is on a rational character space.

Now
$$
                  |B^\Phi|=q^{\dim B-\dim T}\,
                             |\det(q\sigma-I\mid V)|.
$$
Indeed the torus fixed points are the kernel of its Frobenius minus identity homomorphism. Its integer character map has that determinant up to sign, prime to the characteristic since it is congruent to $\det(-I)$ modulo $p$. Smith form over the geometric torus computes the number of kernel points. The unipotent factor and surjectivity follow as in Section 3. This completes the effective group order calculation with no rational Borel basis or rational transporter as input.

## 5. Restoring all maps and applying determinant constraints

For a fixed-slice source, the kernel above the identity slice change is $E^\times$ for the strict endomorphism algebra of the diagram. It is connected as an open subset of a vector space. Every rational point of $P$ has a rational lift by Lang in this kernel. With $J$ the radical and $E/J=\prod_i M_{r_i}(\mathbb F_{q^{e_i}})$ the ordinary stabilizer order is
$$
                 f\,|L(k)|\,q^{\dim J}
                         \prod_i|\mathrm{GL}_{r_i}(\mathbb F_{q^{e_i}})|.
$$
Compute the radical by [Determinants, Section 3](Determinants.md) and split the reduced center by minimal-polynomial factorizations. Each field degree gives $e_i$ and the square root of the dimension over that field gives $r_i$ by the structure of semisimple algebras over finite fields. The general linear orders follow by counting successive independent columns. The ordinary comparison count is zero on a negative decision and this stabilizer order on a positive decision.

Carry this count through the recursion in [Images](Images.md).

* At a pair of zero tensors use the product of the three general linear orders. At support restriction from dimension $n$ to $r$, multiply by $q^{r(n-r)}|\mathrm{GL}_{n-r}(k)|$ for each slot, from the arbitrary complement action and off-diagonal block.
* For injective castling, the maps on the two continuing modes determine the remaining map uniquely on each side of the transformation. Thus the count is unchanged. At full slice space use the product of the other two general linear orders.
* For each pair of field blocks sum the ordinary counts over compatible field isomorphisms, because each actual comparison determines its twist uniquely by conjugating the intrinsic field action. Distinct blocks have nonzero spaces, so field actions are faithful. For a matched type with $r$ rational blocks on each side, all pair counts equal the same positive number $A$ by composition. Use $r!A^r$ and multiply independently over types. Unequal type multiplicities give zero.

Use the same cached pair states as for the determinant image. All these integers have polynomial bit length, bounded on each pair by the product of the ambient group orders.

Finally write the parametrization of the nonempty rational determinant image as $d_0\psi(C)$ with $C$ a product of the cyclic parameter subgroups from [Images, Section 4](Images.md). Every determinant triple in this image has the same number of preimages under that parametrization, and the same number of comparisons realizing it by the coset property. Multiply the ordinary comparison count by
$$
  \frac{|\{z\in C:d_0\psi(z)\text{ satisfies the prescriptions}\}|}{|C|}.
$$
The numerator uses the feasibility test there. When feasible it equals the homogeneous kernel size. With the parameter order equations included as rows, the kernel size for $s$ multiplicative variables is $(q-1)^s$ divided by the size of the image of the exponent matrix modulo $q-1$. Compute that image size by integer normal forms, for instance as the index of the annihilator lattice from the same test. Thus the fractional formula returns an exact integer, even with redundant parameters or repeated constraints. Sorted factorization certificates and fixed geometric sampling rules give a unique completed computation on every input, proving the theorem.

