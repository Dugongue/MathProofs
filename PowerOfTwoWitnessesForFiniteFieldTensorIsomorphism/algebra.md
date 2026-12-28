# Classical components in defining characteristic

## 1. What is certified

Let $p$ be the characteristic of the input matrix field $k$, and $q=p^f$. Write $\mathbf G$ for a split simply connected simple algebraic group over $\overline{\mathbb F}_p$ in pinned coordinates. Use
$$
 F=\gamma\,{\rm Fr}_q,\qquad L=\mathbf G^F,\qquad S=L/Z(L),
$$
where $\gamma$ is a diagram symmetry. We treat classical types of rank $r\ge9$, including $\!{}^2A_r$ and $\!{}^2D_r$. Use $C_r$ for the common finite type $B_r=C_r$ in characteristic two. Only a trivial or involutory symmetry occurs here. For bounded rank including triality see the [companion construction](circuits.md).

The following statements concern a **framed** component. The homomorphism from $L$ is part of the frame. Different homomorphisms with the same image need not have the same certificate.

**Theorem.** For a based $k$-space $V$ of dimension $n$, a tuple of matrices in $\mathrm{GL}(V)$ on a fixed generating list for $L$ admits a polynomially verifiable certificate for extending to a nontrivial semisimple representation $\rho$ of $L$. There is exactly one successful certificate for each such tuple. There is no restriction on highest weights, multiplicities or fields of definition of the simple constituents. The following operations also have polynomial cost with unique verifiable transcripts.

* Use a faithful matrix model of $S$ and of $\operatorname{Aut}(S)$ with representatives modulo inner automorphisms.
* Evaluate $\rho$ on a chosen lift of any element of $S$, and on all central elements. Evaluate precomposition by the lift of a specified automorphism of $S$.
* For each sufficiently large prime $\ell\ne p$, give independent multiplicative coordinates of a Sylow $\ell$-subgroup of $S$ and the decomposition of $V$ into its character spaces, with the characters specified in these coordinates.

Costs are polynomial in $r,f,n$ and the field description length. Both $r$ and $f$ are polynomially bounded in the bit length of any ambient group order divisible by $|S|$, by the defining part of the order. Use fixed tie orders, unique padding and the [field transcripts](../TensorIsomorphismSPPAudit/fields.md) for arithmetic, complete factorizations of polynomials of polynomial degree, splitting products of fields and compatible models in each operation. A field containing $k$ and $\mathbb F_{q^2}$ needs degree at most $2f[k : \mathbb F_p]$ over the prime field. Different components need no common splitting field.

For root subgroup relations, Bruhat decomposition, generation by opposite fixed unipotent groups and orders see [Steinberg, Lectures on Chevalley Groups, Theorems 4', 8, 33 and 35 and Lemma 64](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf). For the tensor product and finite restriction theorems including diagram twists see [the same lectures, Theorems 41 and 43](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=237). In these ranks $L$ is the universal perfect central cover and the outer automorphisms are diagonal, field and graph products by [the multiplier and automorphism tables, Table 5](https://gaetan.chenevier.perso.math.cnrs.fr/ALG1/ATLAS.pdf#page=15) and [Steinberg's automorphism theorem](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/automorphisms-of-finite-linear-groups/16023F257E0F21D57873B1450E9F15E4). A nontrivial homomorphism has central kernel since $L$ is perfect and $S$ is simple. Its image center is the image of $Z(L)$.

## 2. The finite group model

Use the natural matrix realization of dimension $d$, equal to $r+1,2r+1,2r,2r$ in types $A,B,C,D$ respectively. In the orthogonal types this is the map from the spin group onto the connected special orthogonal group over the algebraic closure. Its kernel has at most two points. Use the quadratic form itself for type $D$ in characteristic two. Take paired coordinates in reverse order so positive roots are upper triangular. Store a projective matrix by conjugation on $M_d$. To recover a representative, check the matrix-unit multiplication rules and the identity, take a nonzero vector in the image of the first diagonal idempotent, and apply the images of the first column of matrix units to it. The result implements the action uniquely up to scalar. Normalize at its first nonzero entry. The projective kernel on $L$ is exactly its center. Restrict scalars to the prime field for a uniform matrix model.

The root data have polynomial descriptions. Type $A$ uses $I+tE_{ij}$. With the partner of $i$ denoted by $-i$, differences act by $I+t(E_{ij}-E_{-j,-i})$. Sums use the two entries $E_{i,-j}$ and $E_{j,-i}$ with equal signs for symplectic and opposite signs for orthogonal matrices. Type $C$ has also $I+tE_{i,-i}$. For type $B$ with form $z^2+\sum x_i x_{-i}$ use the short-root shear
$$
 z\mapsto z+t x_{-i},\qquad x_i\mapsto x_i-2tz-t^2 x_{-i}.
$$
Take compatible opposite parameters in the rank-one groups, so that
$$
 w_\alpha(t)=x_\alpha(t)x_{-\alpha}(-t^{-1})x_\alpha(t),
 \qquad h_\alpha(t)=w_\alpha(t)w_\alpha(-1)
$$
give the reflection representative and coroot. One can fix signs at simple roots and transport to all roots by fixed reflection words of polynomial length. The constants in a two-root commutator can be read by triangular collection in the subsystem of rank at most two over formal parameters. Root groups and unipotent radicals embed in the natural realization even for the spin map. Thus this calculation determines the relations upstairs.

The type $A$ pinned symmetry is inverse transpose conjugated by an antidiagonal matrix $J$ with alternating signs. In type $D$ it interchanges the last coordinate pair. They permute the simple roots and act by signed permutations on all root parameters, with signs read in the matrices. Take generators in $U^F$ and $(U^-)^F$, the fixed positive and negative unipotent radicals. In increasing absolute height each layer is a direct sum of additive root spaces. Find a prime-field basis of its fixed points by linear equations over $\mathbb F_{q^2}$. Lift each through successive later layers. The error equation is additive of the form $(F-1)v=w$ on the next layer. It has a solution over the algebraic closure since the action cycles the coordinates with signed $q$-powering, reducing each cycle to a nonconstant polynomial equation. A corrected partial product is fixed by $F^2={\rm Fr}_{q^2}$ in that quotient. Uniqueness of ordered root coordinates places them in $\mathbb F_{q^2}$. Thus fixed-rule linear solving there suffices. The lifts generate by successive quotients and have explicit root words.

### Lifting a projective element

Rescale the normalized representative to the natural algebraic image. Try the roots of the determinant equation in type $A$ and the square roots of the inverse similitude multiplier in the formed cases. Check the claimed identities, including determinant one in odd orthogonal dimension. A fixed lift must have natural matrix over $\mathbb F_{q^2}$. This also bounds the field needed for the rescaling.

Factor the natural matrix in the form $u_1 t\dot w u_2$ with left positive roots sent negative by $w^{-1}$ and all positive roots on the right. Ordinary upper-triangular double-coset elimination uses the bottom nonzero pivot of the first column, clears entries above it and to its right, and recurses with its row and column omitted. It gives the permutation and a factorization. Put the left upper unitriangular factor in the prescribed inversion set by factoring it into inversion entries followed by the remaining entries, solving by increasing superdiagonal. The latter part moves to the right across the monomial. This gives the unique general linear factors in this convention. Use the signed Weyl representative given by the product of the simple $w_\alpha(1)$ along a fixed reduced word, absorbing the diagonal correction. Require a permitted Weyl permutation, in particular even sign-change parity in type $D$. The classical Bruhat form also has the indicated general linear form since the root entries have the appropriate inversion positions. Read the unipotent parameters in increasing height. A designated nonzero linear entry of each root reads its parameter after earlier heights are removed. Indeed torus weights on matrix entries force any nonlinear term there to have total root weight equal to that root, so it uses lower heights. In type $B$ the linear short-root entry exists since $p$ is odd. Verify by multiplication, including every diagonal coordinate after the torus lift.

Lift the diagonal in simple coroot coordinates. In type $A$ use all but the last diagonal coordinate, and in the paired cases use the first half. The integer matrix of the simple coroots has absolute determinant one in $A,C$ and two in $B,D$, by the difference basis and the final long or doubled coordinate. Successive substitution thus needs at most one square root. List all solutions, increasing the field by at most a quadratic extension when lifting algebraic elements. The root words and torus coordinates give every algebraic lift for that natural matrix.

For membership in $S$, require a lift fixed by $F$. Check that $w$ is fixed by the diagram symmetry and both unipotent factors are fixed. The standard reflection representatives satisfy the braid relations, so their product on a reduced expression is independent of that expression and is fixed when $w$ is. Require the simple coroot coordinates to be fixed under the corresponding permutation and $q$-powering. These tests are necessary by Bruhat uniqueness upstairs and sufficient by multiplication. Take the first successful lift. This procedure also lists all of $Z(L)$ by using the identity projective matrix.

## 3. Unique certificates by restricted digits

Here the characteristic and the rank can both be large. Directly listing a basis of a high exterior power, or writing down all coefficients of a root polynomial of degree comparable to $q$, would not justify the stated cost.

Fix a field $B$ containing $k$ and $\mathbb F_{q^2}$ of the degree indicated above. Given the proposed matrices on the finite generators, form their unital span algebra $A$ over $B$ by closure under multiplication. Reject the trivial tuple. Require $A$ split semisimple. This has a unique test using its center and the [matrix-unit construction for semisimple algebras](../PowerOfTwoCountsForTensorStabilizers/algebra.md). Concretely, split the center by linear equations and field arithmetic, rejecting a nonsplit center, then require full systems of matrix units spanning the individual central factors, with the right multiplication and identity. On a genuine full matrix algebra these units are produced by the fixed rules of that construction. Verification of the final bases suffices for soundness even on arbitrary guesses.

For each $0\le i<f$ and each root $\alpha$ guess one matrix polynomial
$$
                    X_{i,\alpha}(t)\in A[t],
                    \qquad \deg X_{i,\alpha}\le 4(r+1)n .
$$
All coefficients are actual matrices on $B\otimes_k V$. The following tests are imposed.

1. In each digit verify the simply connected Chevalley presentation over the algebraic closure. Check additivity $X(s+t)=X(s)X(t)$ with $X(0)=1$, the commutator formulas for distinct nonopposite roots and the torus relations $h_\alpha(st)=h_\alpha(s)h_\alpha(t)$ for nonzero parameters using the displayed rank-one words. Include the Weyl conjugation identities as well. The first three sets of identities are precisely [Steinberg's relations (A), (B), (C), Theorem 8](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=73) for the universal algebraic group in these ranks. The identities are checked as polynomials or Laurent polynomials in at most two variables. Use additivity to express root inverses. Every substitution has bounded exponent and every relation has boundedly many root factors in these types, so all coefficient arrays have polynomial size. Check commutation between different digits coefficientwise.
2. For a finite generator expressed by the root words above, replace every $x_\alpha(t)$ by
$$
                         \prod_{i=0}^{f-1} X_{i,\alpha}(t^{p^i})
$$
and require equality with the proposed matrix. Only field elements are raised to the potentially large powers here.
3. For each simple module of the split algebra $A$ (one column ideal for each matrix factor), find the subspace fixed by all positive roots in all digits. Impose the coefficient equations saying that $X_{i,\alpha}(t)$ fixes a vector identically. Require a line. On this line require each simple $h_{i,\alpha}(t)$ to act by a single monomial $t^a$ with $0\le a<p$. This is again a Laurent coefficient test.

### Soundness and completeness

The first test gives rational representations of $f$ commuting copies of $\mathbf G$. Indeed on the open cell the opposite unipotent, torus and positive unipotent words are regular in the root and invertible torus parameters. Translates of the cell cover the group and the verified homomorphism property supplies regularity there too. The second test yields a genuine representation of $L$ using the diagonal with successive prime-power Frobenius twists. All coefficients belong to $A$. Conversely their algebra contains the proposed generators by evaluation. Thus the simple $A$-modules over the algebraic closure are simple for the product group. Equivalently an invariant subspace under all the root values is invariant under every coefficient by interpolation over the algebraic closure. Simple modules of a direct product are outer tensor products, as follows by restricting to the socle for one factor and using commutation on the multiplicity space. The last test says that each tensor factor has $p$-restricted highest weight. Finally the action of the finite group is semisimple by the test on $A$.

For a genuine semisimple tuple, extend scalars to the algebraic closure. Steinberg's restriction theorem gives each simple constituent a unique $q$-restricted highest weight, also for the two diagram twists. The tensor product theorem expresses its action as the required product with $p$-restricted digits. Take these digit actions identically on repeated copies. Every intertwiner for the finite group preserves this entire product-group action. Indeed inequivalent constituents have different weights and on each isotypic component the intertwiners act only on the multiplicity space. Hence the digit matrices are independent of all choices of decompositions and intertwiners. They belong to the finite span algebra over the closure by the full-matrix action on distinct simple constituents.

All simple constituents split over $B$. One way to see this is to apply $|B|$-power Frobenius to the root polynomial coefficients. The transformed rational module has the same highest weight and the finite generator parameters are fixed by that Frobenius. Thus each finite simple class is fixed. The semisimple finite span algebra over $B$ splits, since any field factor of its center of degree greater than one would give a nontrivial permutation of the absolute simple classes. Here scalar extension is separable and every finite division algebra is a field. The very same Frobenius fixes the digit matrices of the given tuple by their uniqueness, so all coefficients lie in $A$ over $B$.

For the size bound, a $p$-restricted highest weight $\lambda$ has simple coroot coordinates $a_j\le n-1$. Indeed the first $a_j+1$ vectors of the simple-root string of a highest vector are nonzero and of distinct weights. Applying the raising operator to successive ordinary lowering powers gives the factors $s(a_j-s+1)$ for $1\le s\le a_j<p$. No such factor vanishes. Every weight $\mu$ satisfies
$$
             |\langle\mu,\alpha^\vee\rangle|\le 4(r+1)n .
$$
Move the coroot or its negative by the Weyl group into the dominant chamber and use that weights are Weyl invariant as a set and bounded above by $\lambda$ in root order. A positive coroot in the classical systems has sum of coefficients at most $2r+1$, directly from the difference bases and the final simple coroot. In the action of a root the coefficient of $t^j$ moves weight $\mu$ to $\mu+j\alpha$ by torus conjugation. The coroot pairing increases by $2j$, giving the stated degree bound. Multiplicities and the other digits do not change it.

These observations prove existence and uniqueness of the successful coefficient tables. In particular equality on the original finite generators is sufficient for comparing frames. The root formulas allow evaluation on any prescribed algebraic lift, even one outside the finite group, by working in the extension containing its parameters. For a lift in $L$ the final matrix lies over $k$ since that group is generated by the original finite list.

## 4. Outer representatives and automorphism matrices

The pinned diagram automorphisms commuting with $\gamma$ and powers of prime-field Frobenius are explicit on roots. Use powers up to $2f-1$. Inner automorphisms use the lifts of Section 2. For diagonal automorphisms it suffices to take conjugation by algebraic torus elements $t$ with
$$
                        t^{-1}F(t)=z\in Z(\mathbf G).
$$
Indeed the inner-diagonal group is obtained from the fixed points of the adjoint algebraic group. Lift such a point to the simply connected algebraic group. The discrepancy is central, and division on the right by a torus solution with the same discrepancy makes the lift fixed. Conversely a torus solution normalizes $L$. The algebraic center here and below means geometric points. Enumerate it by lifting the scalar projective identity over the closure as in Section 2, omitting the fixed-point checks. Its order $m$ is at most $d+4$ and prime to $p$.

There is a polynomial construction of the required solutions. Write $z$ in simple coroot coordinates. On each diagram cycle of length $h=1$ or $2$, substitution expresses all coordinates in terms of one $u$ satisfying
$$
                           u^{q^h}=a u,\qquad a\in\mu_m .
$$
We need a nonzero solution. If $s$ is the degree of the field of all $m$th roots of unity over $\mathbb F_q$, then $s\le m$. Every nonzero solution is fixed by the $q^{hsm}$ power since after $s$ iterations the accumulated multiplier belongs to $\mu_m$ and repeats. Solve the linear equations over $\mathbb F_q$ in the field of degree $2sm$ and take the first nonzero basis solution. All cycles fit in this field. No generator of the full multiplicative group is needed. The word action of the resulting diagonal automorphism rescales each root by its character. These operations, including their inverses, can be applied directly to the root words of a chosen lift, so precomposition by an automorphism has specified values on the original tuple. Central ambiguities in the conjugating elements give the same action.

Take products in the usual inner-diagonal, field, diagram order. This gives a polynomial list covering the outer group, possibly with duplicates. To test whether a specified action on the fixed generators of $S$ is inner, recover the unique unipotent natural representatives of their images, rejecting when absent. Indeed a scalar multiple of a unipotent has just one eigenvalue, which can be read by factoring its characteristic polynomial. Solve the simultaneous linear intertwining equations for the natural matrices of the original unipotents and these new representatives. If an inner solution exists the solution space is a line, since the natural representation is absolutely irreducible by the restricted-weight theorem (use the natural highest weight in each type). Test its projective element for membership in $S$ as in Section 2, and verify the induced action on the list. This detects all inner maps and recovers their unique elements of $S$.

Apply this test to differences of candidate outer representatives and retain the first per class. Denote the list by $\eta_j$, taking identity first. Testing after each $\eta_j^{-1}$ gives coordinates for any automorphism supplied on generators, with final generator checks. It also computes products and inverses. In particular the size of $\operatorname{Aut}(S)$ is $|S|$ times the list size. To get a faithful matrix action induce the projective matrix representation of $S$ above, realized on the vector space $M_d$, from the inner subgroup. On the summand for $\eta_j$ write $\alpha\eta_j=\eta_i c_s$ by the same procedure and apply the matrix of $s$ to that summand sending it into summand $i$. This is a representation by the product rule. It is faithful since a kernel element must be inner by the summand permutation and trivial on the identity summand. Conversely the image of the identity summand and its block recover the coordinates, with equality on all blocks checked. This gives matrix membership and decoding also after restriction of scalars.

## 5. Large-prime Sylow coordinates

Take $\ell>\max(2d+4,f)$ prime, $\ell\ne p$. Put
$$
           e=\operatorname{ord}_\ell(q),\qquad
           a=\nu_\ell(q^e-1).
$$
In the nontrivial cases below $e\le 2d$ so one may simply try the bounded range and otherwise report a trivial subgroup. Also $a=\nu_\ell(p^{\operatorname{ord}_\ell(p)}-1)$ since $\ell>f$. The center does not affect this prime. We construct a Sylow group
$$
                              P\simeq(\mu_{\ell^a})^b
$$
with explicit independent coordinates. Here $\mu_{\ell^a}$ is the abstract subgroup of roots of unity inside the indicated fields. We never list its elements.

**Linear and unitary.** Put $\epsilon=1$ or $-1$ for the two types and $j=\operatorname{ord}_\ell(\epsilon q)$. The order of $L$ is
$$
             q^{d(d-1)/2}\prod_{i=2}^d(q^i-\epsilon^i).
$$
Thus $b=\lfloor d/j\rfloor-[j=1]$. Indeed a contributing degree is a multiple of $j$, and its valuation is exactly $a$ since the exponents in the order are prime to $\ell$ and $\ell$ is odd. Use cycles of length $j$ on diagonal coordinates and fixed leftover positions, with successive entries given by the $\epsilon q$ power. Each cycle has an initial parameter in $\mu_{\ell^a}$. If $j>1$ the geometric sum of exponents is zero modulo $\ell^a$, so the determinant is already one. When $j=1$ solve for the last entry by determinant one. Any unused entries are one. In the unitary case account for the index reversal in the pinned diagram action by composing the desired permutation with that reversal.

**Symplectic and orthogonal.** Put $j=e$ if $e$ is odd and $j=e/2$ otherwise. Let $\delta$ be the sign with $q^j\equiv\delta\bmod\ell^a$. In types $B_r,C_r$ use
$$
           |L|=q^{r^2}\prod_{i=1}^r(q^{2i}-1),\qquad b=\lfloor r/j\rfloor.
$$
In type $D_r^\epsilon$ with $\epsilon=1$ for split and $-1$ for twisted, use
$$
             |L|=q^{r(r-1)}(q^r-\epsilon)\prod_{i=1}^{r-1}(q^{2i}-1).
$$
Start with $b=\lfloor r/j\rfloor$ and subtract one exactly when $j\mid r$ and $\delta^{r/j}\ne\epsilon$. These formulas follow by the same valuation check. In the $r$ paired coordinates take $b$ signed cycles of length $j$ and sign $\delta$, all inversions placed at the last step of a cycle. Use successive $q$ powers of each initial parameter in $\mu_{\ell^a}$ and the reciprocal coordinates on the opposite half. In type $D$ arrange total sign $\epsilon$ by inverting an unused coordinate if needed, assigned the value one. The subtraction rule always leaves such a coordinate when required. Removing the action of the pinned twist now gives an even signed permutation, hence a Weyl element.

In each case we have specified a Weyl element $w$ so that the indicated diagonal matrices $t$ satisfy
$$
                       \dot w F(t)\dot w^{-1}=t .
$$
Orient the cycles according to this equation. The parameters are independent by their initial positions and give the full $\ell$-part by the orders above. Lift the coordinates into the simply connected torus by the coroot equations of Section 2, now in exponents modulo $\ell^a$. The determinant of that coordinate matrix is a unit modulo $\ell^a$. The twisted fixed-point equation persists by uniqueness of the $\ell$-primary lift.

### A fixed conjugating matrix

We need the Sylow group inside the specified finite group, with no choice of conjugator counted. We construct an algebraic natural matrix $g$ with
$$
                            F(g)=g\dot w
$$
in the natural image. Any lift $\widetilde g$ to $\mathbf G$ differs in this equation from an exact solution by a central element. Consequently $\widetilde g t\widetilde g^{-1}$ is fixed by $F$ for every lifted torus parameter above.

All monomial matrices in the construction have signs as nonzero entries. Their relevant permutation cycles have lengths bounded by $2j$ and dividing $2j$ after incorporating the diagram action, apart from fixed or paired unused coordinates. In the unitary calculation below the permutation of $\dot w F(\dot w)$ is the square of the prescribed permutation, since $F$ on monomials conjugates their permutations by reversal. Thus a field such as $\mathbb F_{q^{8j}}$ suffices for the following linear systems. We may omit this construction for $b=0$.

* In split type $A$ solve for a basis of rows $v^{[q]}=v\dot w$, stacking them into $g$. Here $[q]$ denotes entrywise powering. Take an $\mathbb F_q$-basis of the solutions, which is also independent over the closure. Indeed on a signed cycle of length $h$ the first entry solves $u^{q^h}=\pm u$, with $q^h$ solutions, and the others are forced. For independence, in a shortest dependence normalized to have one coefficient one, apply the semilinear operator fixing the rows and subtract. This forces all coefficients into $\mathbb F_q$. The determinant is fixed since $\det\dot w=1$, so rescale the first row to make it one.
* For symplectic and orthogonal groups let $R$ implement the twist by conjugation, identity except for the last pair swap in the minus case. Solve
$$
                         R g^{[q]}=g\dot w R .
$$
Take bases of the fixed spaces of $R{\rm Fr}_q$ and $\dot w R{\rm Fr}_q$ on columns by the signed cycle calculation. The forms restrict to nonsingular $\mathbb F_q$-forms there. They are isometric. Indeed the [Lang-Steinberg theorem](https://www.math.rwth-aachen.de/~Gerhard.Hiss/Preprints/StAndrewsBath09.pdf#page=6) for the connected classical algebraic group with Frobenius $F$ gives a solution over the closure, which identifies the fixed spaces. Construct a fixed-rule isometry from the second fixed space to the first, then extend scalars. If its orthogonal extension is outside the connected group, correct on the left by a rational reflection of the first space in a vector of nonzero quadratic value. This includes the orthogonal symmetry in even characteristic. It changes the component, as one sees over the closure by taking the vector in one hyperbolic plane and interchanging the two paired lines. Membership of the connected group is tested by determinant in odd dimension and by the Weyl condition in even dimension.
* For the unitary case work first in $\mathrm{GL}_d$, where $F(x)=J(x^{[q]})^{-t}J^{-1}$. Solve $g_0^{[q^2]}=g_0\dot w F(\dot w)$ by the row procedure with $q^2$ in place of $q$. Put $h=g_0\dot w F(g_0)^{-1}$. Then $hF(h)=1$, hence $F^2(h)=h$ and $hJ=J(h^{[q]})^t$. Thus $hJ$ and $J$ are nonsingular forms over $\mathbb F_{q^2}$ with the same Hermitian or skew-Hermitian symmetry. Choose $B$ over that field with
$$
                           B h J (B^{[q]})^t=J .
$$
It follows that $g=B g_0$ satisfies the required equation. Its determinant has norm one. Left multiply by a fixed-point unitary matrix of inverse determinant, obtained by scaling one orthogonal basis vector in diagonal coordinates. This gives determinant one.

Here all form operations admit fixed choices with the stated transcripts. Alternating forms use paired elimination. In odd characteristic diagonalize a quadratic form and sort square classes by square-root tests. Two equal nonsquare entries can be replaced by two ones using a representation of a prescribed scalar as a sum of two squares and the two perpendicular columns $(x,y),(-y,x)$. If $-1$ is square, solve using the split linear factors. Otherwise use the quadratic field norm. For Hermitian forms multiply both skew-Hermitian forms by the same nonzero trace-zero scalar when necessary. Diagonalize and solve quadratic field norms. At a step without a visible nonisotropic basis vector, sums of pairs with coefficients from a field basis suffice by nondegeneracy of trace. For a norm target $c$ a square root in the base field works. Otherwise a square root in the quadratic extension has norm $-c$. To correct the sign start at $-1$ and take successive square roots while possible in the extension. This gives an element of full two-primary order, whose norm has full two-primary order in the base by cyclicity. A power has norm $-1$.

In characteristic two split a nonsingular even-dimensional quadratic form into planes using its polar form. In each plane choose a nonisotropic vector, scale its value to one, and take a partner pairing to one. Replacing the partner by itself plus a multiple of the first vector changes its quadratic value by $t^2+t$. This linear map over the prime field has image the absolute trace-zero subspace. Thus every plane is hyperbolic or has the one fixed trace-one coefficient, chosen by linear equations. Two copies of the latter plane split, since the diagonal of their sum is a totally singular half-space. Extend its basis to paired coordinates, clearing partner quadratic values and mutual pairings by adding multiples of the original basis. This supplies compatible isometry routines in all cases. Every tie uses the first ordered choice.

### Evaluating weights

Lift $g$ by Section 2 over a further extension of degree at most two. In the split torus use its simple coroot coordinates. For each such coordinate and each digit the action on $V$ is a Laurent matrix with polynomially bounded exponents from Section 3. Its coefficients are pairwise orthogonal projection matrices summing to one. Indeed compare coefficients in $h(st)=h(s)h(t)$. All these projectors commute. Intersect their images successively, retaining at most $n$ nonzero summands. On each summand multiply each digit exponent by $p^i$ for its digit $i$, add in each coroot coordinate, and substitute the linear exponent expressions from the Sylow coordinates modulo $\ell^a$. Transport the resulting spaces by the evaluated product of digit actions at $\widetilde g$ and merge equal characters. This computes exactly the decomposition on the original space after scalar extension. The input tuples are over $k$, so there is no further choice of a comparison with an abstract isomorphic module.

The same substitution on ratios of natural diagonal entries gives the characters for conjugation on $M_d$. Restriction of scalars adds the prime-field twists. For the induced automorphism model the restriction to $S$ on the summand indexed by $\eta_j$ is the same representation precomposed by $\eta_j^{-1}$. On a split torus and its conjugator these outer representatives act by the explicit root, diagram and field formulas of Section 4. Apply the formulas to the torus exponents and to the conjugating element separately. All required field degrees for one operation are polynomial, since the parameters are in degree at most $2j$ over $\mathbb F_q$, the conjugator uses degree dividing $16j$, and a diagonal representative uses the polynomial degree from Section 4. Joint calculations may use separate coordinates per component.

For the [frame normalization step](structure.md) one also needs the absolute field degree for the weight calculation to be prime to $\ell$. Increase the large-prime cutoff to exceed $[k : \mathbb F_p]$ as well. The weight spaces of $V$ can be calculated over the field of absolute degree
$$
                  h=\operatorname{lcm}([k : \mathbb F_p],16jf).
$$
Indeed this contains the digit coefficients, the torus parameters and the lifted conjugator. When $b>0$, $j\le d$, so $h$ is prime to $\ell$. It is a multiple of $\operatorname{ord}_\ell(p)$, hence $\nu_\ell(p^h-1)=a$. All choices of the Sylow subgroup above depend on the abstract model and the prime alone. On precomposing the frame by one of its Sylow elements the evaluated action on that subgroup stays fixed since it is abelian. Thus the character spaces in their original based coordinates remain unchanged.

This proves the theorem. The certificate applies after a semisimple action has been specified. It does not by itself prove that an arbitrary action of a hidden component is semisimple, or remove the multiplicity of choosing the frame.
