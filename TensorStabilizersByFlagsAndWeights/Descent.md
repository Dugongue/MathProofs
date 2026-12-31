# Counting by permutations of geometric lines

**Correction to the polynomial curve test.** In Section 8 the directed graph in Section 3 must use every coefficient of each tested curve. The derivative alone need not detect its entries in positive characteristic. The cycle argument below includes this correction. [Contractions, Sections 2–5](../TensorComparisonBeyondBoundedIncidence/Contractions.md) gives an alternative finite-group proof that dispenses with curve testing once suitable line data have been obtained.

We combine [the torus method](Components.md) with [the multiplicative quotient method](Selection.md). We need no fixed bound on the characteristic, the splitting degree, or the number of connected components. In particular the common field of definition of a frame can have superpolynomial degree. The groups need not have a torus as their identity component. The method allows nontrivial Weyl corrections.

**Main result (Sections 7–8).** For both GL and SL, if the stabilizer schemes are smooth with maximal-torus weight multiplicities one and bounded incidence degree of the nonzero coefficients in a weight basis, we obtain the exact number of rational comparisons by a polynomial-time computation with one successful transcript. The field and the orders of the tensors can vary. For polynomially bounded characteristic the computation is deterministic. Explicit sufficient tests give a total language as well. No torus, stabilizer generators or orders are part of the input. Section 9 shows that allowing arbitrary incidence degree would encompass graph isomorphism for both actions.

We first treat a case where the permutations alone suffice for descent. Sections 7–8 remove the diagonal component restriction by recovering scalar coefficients of connected reflection representatives and give the general smooth guarantee. We use the algebraic group facts cited in [Components](Components.md), including [Milne, *Algebraic Groups*](https://www.jmilne.org/math/Books/iAG2022.pdf) on torus centralizers, triangularization and root subgroups, and [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) for rational points.

## 1. A first theorem using only the reflection permutations

Use the explicit dense systems and prescribed determinant products of [Components, Section 1](Components.md), now over arbitrary finite fields $k=\mathbb F_q$ of characteristic $p$. Positive-dimensional named spaces and ordered tensor slots are charged to the input. Remove zero spaces, compare scalar entries separately and use any given signed binary exponents. Use the homogeneous equations for all stabilizers. Throughout, geometric points are over $\bar k$. Write $H$ for the reduced geometric stabilizer, $C=H^\circ$, $F$ for Frobenius. We distinguish $H$ from the possibly nonsmooth scheme of the input equations.

**Theorem.** Fix a valence bound. The following tests on each object and the comparison count on passing inputs have a total polynomial-time procedure with one successful transcript. Use zero for the count if either object fails. Thus ordinary and special-linear isomorphism, as well as comparison with prescribed determinant products, restricted by these tests give total languages in $\mathsf{UP}\cap\mathsf{coUP}$. For polynomially bounded $p$ the tests and count are in deterministic polynomial time.

1. The splitting procedure below reaches a rational maximal torus $T$ of $C$ whose geometric weight spaces in each named space are lines.
2. For a basis in each nonzero weight of the infinitesimal equations, the polynomial curves of Section 2 pass the indicated identity tests. This test always passes if $p>r(n-1)$ where $r\ge 1$ bounds the arity and $n$ is the maximum named dimension.
3. For the corrected permutation $\tau$ of Section 3, the endomorphism induced by $d\mapsto \tau(d^q)$ on the finite geometric diagonal component group has no nonidentity fixed point. In particular this holds if the geometric diagonal stabilizer is connected.
4. The colored graph of nonzero geometric coefficients on the lines, with arrows for **$\tau$** in place of the original Frobenius, has bounded valence in the convention of [Selection, Section 1](Selection.md). Arbitrarily many connected components are allowed.

On two passing inputs the answer counts **all** rational comparisons in the original frames. The tests use fixed deterministic choices after field factorizations. If a test fails, the default zero makes no assertion about isomorphism of the underlying objects. We do not require that test failure be invariant. There is also a promise version. When the stabilizer schemes are smooth and $p$ is odd, test 2 can be omitted. For smooth stabilizers with line weights, the splitting procedure always reaches the required torus. On this promise test 4 is intrinsic since all maximal tori are geometrically conjugate and adding permutation arrows adds exactly two incidences per line.

## 2. Constructing and certifying the weight data

Use [Components, Section 2](Components.md) without the bound on the splitting field. In brief, on the current blocks form the group of blockwise operators preserving every nonzero projected tensor up to a scalar, with the scalars and determinant values required to belong to the image torus of the block scalings. Use the full integral relation lattice before differentiation. Split by a nonscalar semisimple tangent element of this auxiliary group, found over $k$ by the bracket algorithm there. At termination take the connected reduced intersection of the block scalings with the stabilizer, checking the distinct characters and line dimensions. The maximality proof and the guarantee for smooth schemes in that section are geometric, apart from the field bound, which we now justify replacing.

Maintain each block by a reduced basis matrix over the field of its Frobenius orbit. That orbit has length at most its named dimension. When a rational matrix splits a block, its eigenvalues also have degrees at most the named dimension. Work in the compositum of the block field and one eigenvalue field at a time. These degrees multiply to at most $n^2$. Reduce the resulting subspace to its least field by Frobenius on the unique reduced matrix. A block projection along all the other blocks is defined over its block field. For example one can construct the dual subspace by requiring vanishing on every other block, expanding each condition from a pairwise compositum over the chosen field. The solution pairs perfectly with the given block by descent, since the sum of the other blocks is Frobenius stable over that field. Use the inverse pairing to form the projector. For a tensor coordinate on a tuple of blocks use the least common multiple of their degrees, bounded by the dense table length.

There is a further issue when differentiating a relation involving many projected tensors. A sum of elements in many different fields may have large degree. Use the compatible field towers of [Selection, Section 4](Selection.md). At each prime-power step choose a basis extending the previous $k$-basis, starting with $1$. For a composite degree use the product bases with the $1$ coordinates implicit. These are subsets of a common basis in the abstract compositum, by linear disjointness of the different prime-power towers. Label a basis element by its nontrivial coordinates. Collect a linear relation only on the union of the lists actually used. Their total size is polynomial, and no other coordinate can occur in a sum. In particular use logarithmic derivatives of the scalar equations at the identity, which are integral linear combinations of the scalar derivatives. This solves the rational Lie equations exactly. The same convention applies to linear equations for rational blockwise matrices. All component fields and factorizations used individually have polynomial degree.

In the final line frames let $D$ be the geometric diagonal stabilizer and $T=D^\circ$, using reduced groups. Determine the weights by the integer matrix of nonzero coefficients and determinant rows. A primal slot contributes its line exponent, a dual slot its negative, and a determinant contributes its exponent on every line of its space. The character lattice of $T$ is the free quotient by the saturation of the row lattice. Weight coordinates and exact rational linear operations use polynomial bit size by integer normal forms.

Compute the Lie equations of the **original** stabilizer scheme on each nonzero weight $\alpha$ for conjugation by $T$. Matrices at that weight send a weight $\chi$ to $\chi+\alpha$ and therefore are nilpotent. All equations for this weight can be solved over a single polynomial-degree field even when its entries involve many different lines, as follows. In the original rational bases compute the ordinary linear tangent equations. Each weight is a difference of two line characters, so its Frobenius orbit has length $f\le n^2$. The weight subspace of ambient matrices is defined over $k_f$. In original coordinates its projector is
$$
           Z\longmapsto \sum_{\chi_j-\chi_i=\alpha} E_j Z E_i
$$
in each space, with $E_i$ the line projectors. Group terms in Frobenius-to-the-$f$ orbits. Each orbit sum belongs to $k_f$ and is computed in the compositum of $k_f$ and the two line fields for one of its terms. Indeed the other terms are its translates. Impose this projector and the rational equations over $k_f$. A basis so obtained is also a geometric basis.

For each basis matrix tuple $X$ test the polynomial curve
$$
             E_X(t)=\sum_{j=0}^{p-1} t^j X^j/j!
$$
componentwise, truncating at $n-1$ if smaller. Test that it preserves every tensor identically in $t$. It is unitriangular in weight order, hence automatically has every determinant one, and its inverse is polynomial by the adjugate formula. All degrees and arithmetic sizes are polynomial. A successful curve lies in $C$ as it begins at the identity and the affine line is connected. Its tangent is $X$. In particular all nonzero weight spaces of the tangent equations then coincide with the corresponding spaces of $\operatorname{Lie} C$. For $p>r(n-1)$ these curves are ordinary truncated exponentials of nilpotents of index at most $n$. On each tensor product, including duals, the action is the exponential of the sum of the slot actions, by the multinomial formula since the total degree is below $p$. The slot sum kills the tensor. This proves the automatic test.

The zero-weight part needs no smoothness of the equations. The connected centralizer $Z_C(T)$ preserves all weight lines, so is exactly $T$. It is smooth by the torus centralizer theorem. Thus $\dim C$ is the rank of $T$ plus the sum of the computed nonzero weight dimensions. Extra infinitesimal diagonal directions of the input equations are ignored.

## 3. Reading the Weyl group without lifting its elements

For each rational direction of nonzero weight differences, let $S$ be the kernel in $T$ of its primitive character. Form a directed graph on the lines, separately on each named space. For every computed tangent weight along the direction, of either sign, use the tested curves from its basis. Draw an arrow $i\to j$ for every nonzero $(j,i)$ entry in **any positive-degree coefficient matrix of any such curve**, in the geometric line frames. Each entry is computed over the compositum of its coefficient field and the two line fields. For exponentials it suffices to include only first-order arrows, since a nonzero entry of a power follows a directed path. For the smooth odd-characteristic option without curves, use just the basis matrices of the tangent spaces, by the separate bracket argument below.

**Cycle criterion.** The direction is a root direction of the reductive quotient $C/R_u(C)$ if and only if some directed graph for that direction contains a directed cycle.

Indeed $L=Z_C(S)$ is connected and its reductive quotient has semisimple rank zero or one, as proved in [Components, Section 4](Components.md). Its tangent consists of $\operatorname{Lie} T$ and exactly the tangent weights along the direction. In rank zero $L$ is solvable. By the Lie–Kolchin theorem it preserves a complete flag on each space, and every such flag is a coordinate flag in the weight lines by $T$-invariance. This excludes all cycles, since the curves themselves respect these flags and hence so do all their coefficients. Conversely if there are no cycles, choose topological orders so all arrows are strictly triangular. The subgroup generated by $T$ and the tested curves of these weights lies in $L$, since each curve commutes with $S$. Its reduced Zariski closure has tangent containing all of $\operatorname{Lie} L$. Here it matters that the displayed curves are actual curves in that closure, not just infinitesimal solutions. Reduced algebraic groups over the perfect field are smooth, so the closure has dimension $\dim L$. It equals $L$ by connectedness. The closure is triangular, which proves rank zero.

For the smooth odd-characteristic promise one may argue directly without the curves. In rank one the differential to the reductive quotient maps the two opposite root spaces onto the corresponding spaces downstairs. Their bracket downstairs is the differential of the coroot up to a nonzero scalar, by the rank-one root homomorphism. It is nonzero since pairing with the root gives $2\ne0$. The lifted bracket lies in $\operatorname{Lie}T$, so is diagonal and nonzero. Two strictly triangular matrices in the same ordering cannot have such a bracket. This proves the criterion in that case too.

A root reflection acts by reversing each ordered affine line of weights parallel to its direction, since it preserves that affine line and has slope minus one on it. Thus we know all reflections as permutations. The torus is faithfully represented, so its weights generate the character lattice. Recover the actions on the lattice and choose positives as in [Components, Section 5](Components.md). With $\sigma$ the original Frobenius action on weights, compute the Weyl element $w$ returning the Frobenius chamber to the chosen one, and set $\tau=w\sigma$. Only permutations are needed. The procedure does not enumerate the Weyl group $W$.

For the proof choose any geometric representative $n_0\in N_C(T)$ of $w$ and put $\gamma=\operatorname{Int}(n_0)F$. Lang's theorem conjugates this endomorphism of $C$ back to ordinary Frobenius. On diagonal coordinates it acts by $d\mapsto \tau(d^q)$. The finite group $D/T$ has character group the prime-to-$p$ torsion of the quotient by the **unsaturated** row lattice. This follows by Smith form over $\mathbb Z$ and the orders of roots of unity in $\bar k$. On this group test invertibility of $\gamma^*-1$ by integer normal form, with $\gamma^*$ the pullback of the displayed power-permutation map. Removing the $p$-part costs only division by $p$. Invertibility is equivalent by duality to test 3. The answer is independent of the choice of representative.

## 4. Rational descent and the order formula

Let $Y$ be the geometric comparison set between objects $x,y$, imposing the prescribed character values already. Count the permutations $\pi$ of lines from source to target satisfying the following conditions, and call the result $a$.

* The permutation respects names, support, and $\pi\tau_x=\tau_y\pi$.
* Some **geometric** linear comparison in $Y$ takes lines according to $\pi$.

No rationality condition on that lift is imposed. To prove the count formula put
$$
            \mathcal D(g)=n_{0,y} F(g)n_{0,x}^{-1}.
$$
A line-bijecting comparison identifies the two tori, since in each case the torus is the connected diagonal stabilizer. The fiber of a feasible permutation in $Y$ is a torsor under $D_y$ by left multiplication. It is stable under $\mathcal D$ exactly when the permutation intertwines the two corrected actions. In a stable fiber the adjustment equation to get a fixed point is a Lang equation in $D_y$ for $\gamma_y$. The map $d\mapsto d^{-1}\gamma_y(d)$ is onto on $T_y$ by Lang and bijective on $D_y/T_y$ by test 3. It is therefore onto on $D_y$, with kernel $T_y^{\gamma_y}$. Each counted permutation thus contributes exactly $|T_y^{\gamma_y}|$ fixed aligned comparisons.

For clarity, on the components of $Y$, $\mathcal D$ acts as $F$ since the two corrections are connected. In each stable component conjugacy of maximal tori and simple transitivity on chambers give one coset of $Z_{C_y}(T_y)=T_y$ of aligned maps taking the chosen chamber to the chosen chamber. This coset is stable under $\mathcal D$, so has a fixed point. All fixed aligned maps in that component form a translate of $N_{C_y}(T_y)^{\gamma_y}$, whereas all rational comparisons there form a translate of $C_y(k)$ by Lang. An unstable component contributes nothing. This proves rational existence exactly when $a>0$.

Use the target data and put $u=\dim R_u(C)$, $l$ equal to the number of positive roots and
$$
             P(z)=\sum_{v\in W^\tau} z^{\ell(v)}
$$
with absolute length and $\tau$ acting by conjugation. We have $u=\dim C-\dim T-2l$. By the rational Bruhat and normalizer counts in [Components, Section 7](Components.md),
$$
   |Y(k)|=a\,|T^\gamma|\,
             \frac{|C(k)|}{|N_C(T)^\gamma|}
          =\boxed{\,a\,|T^\gamma|\,q^{u+l}\frac{P(q)}{P(1)}\,}.
$$
That section evaluates both polynomial values without listing $W$. The torus factor is $|\det(\gamma^*-1)|$ on the free character lattice. All these numbers have polynomial bit length. In particular no division by the size of an unknown group of components remains.

## 5. Counting the permutations without a common field

Choose geometric frames of the lines, using deterministic reduced columns and their dual rows. In a proposed line permutation the free variables are one scalar in $\bar k^\times$ per source line. In these variables the coefficient rows are monomials with integral exponent matrix $A$. An exponent is the number of primal occurrences minus the number of dual occurrences on that line. In this section all variable groups are over $\bar k$, even when the data happen to lie in small fields.

Here is the quotient calculation that permits a change of Frobenius. A permutation respecting the corrected arrows need not preserve the **original** degrees of the fields of the rows. Let $L$ be the least common multiple of the multiplicative orders $q^d-1$ of the individual fields used for source and target constants. It has polynomial bit length. With $m$ rows, identify all constants abstractly as elements of $\mu_L^m$ in the algebraic closure. The monomial image over $\bar k$ meets this group in the part described in additive exponent coordinates by
$$
                K_L=(\operatorname{sat}_{\mathbb Z}
                       \operatorname{im}_{\mathbb Z} A)\bmod L
                   \ \subseteq\ (\mathbb Z/L)^m.
$$
Indeed unimodular row and column changes give Smith form, in which every nonzero diagonal exponent gives the whole multiplicative group over the closure. This proves the formula also for inseparable powers. Merely reducing the original image modulo $L$ could lose solutions.

Use the coprime pieces $M$ of $L$ in [Selection, Section 4](Selection.md), each hosted in a polynomial-degree field. For every row, use Frobenius-compatible intersections to map its $M$-part into that host, regardless of its original degree. All rows for this piece are now in the **same** group $\mu_M$. The submodule used in the quotient tests is the reduction of the saturated image modulo $M$. These facts justify the following application of [Selection, Sections 3 and 5](Selection.md). Only equality modulo a permutation-stable submodule is used there. The calculations take place in the full ambient module on the rows. The origin of the submodule as a parameter image is irrelevant to the permutation algorithm. There is no finite parameter-kernel factor to include here, since we are counting permutations, not their geometric lifts.

First ignore the determinant rows. On each connected component of the support graph with corrected arrows, use the disjoint rooted permutation cosets of [Selection, Section 2](Selection.md). A permutation of source lines preserving the colored support permutes the coefficient rows and preserves their saturated parameter image by relabeling variables. For a base matching, pull back the coefficient array of the target by the pure permutation of frames. Apply the quotient tests to obtain precisely the coset of successful permutations in each rooted case. Empty coefficient arrays require only the permutation test. Merge successful cosets and compare the components as in [Selection, Section 8](Selection.md). This yields a representative and generators for all feasible line bijections before determinant tests, or emptiness. In this first theorem the support includes the corrected arrows but there are no scalar equations from those arrows. Section 4 is the reason they are unnecessary.

Finally impose all determinant equations together. Determinants here are in the **original bases**. Compute the determinant of the chosen pure frame matching by the signs of its permutations and the ratios of the two frame determinants. To compute a frame determinant up to sign, order the columns in Frobenius orbits, using a frame with successive columns the Frobenius translates of an initial vector. Within an orbit of length $d$, choose a rational basis of its sum by descent. The determinant of its $d$ columns in that basis belongs to $k_d$ and its $q$-th power is $(-1)^{d-1}$ times itself. Thus it lies in $k_{\gcd(2,d)}$. Use the prescribed ordering signs, the product of these determinants and the determinant of the concatenated rational bases. A rational basis can be found by solving the fixed equations on the sum, or using the explicit orbit sums from [Selection, Section 7](Selection.md). It follows that all frame determinant ratios are available in $k_2$. Include that degree in $L$ when needed. Divide each target value by its character on the chosen matching.

Append one row per character to the exponent matrix, recomputing the saturation for **all** rows jointly. On the remaining source permutation group $P_0$, the change in the determinant of a pure line permutation is just its sign on each named space. In the quotient of the augmented row group by the geometric monomial image, let $[x]$ be the source class with character entries one and $[y]$ the pulled-back target class with adjusted character entries. Permute only coefficient rows. For $g\in P_0$ put
$$
        c(g)=g[x]-[x]+\eta(g),\qquad d=[y]-[x],
$$
where $\eta$ inserts the character signs on the extra rows, using additive notation for the quotient. Both elements lie in the image of the pure character rows over $\bar k$, because the coefficient match lifts geometrically. That image is pointwise fixed. Hence $c$ is a homomorphism and $c(g)=d$ is precisely the augmented lift test. All actual differences are represented by constants in $\mu_L$, even if an expression using pure character rows alone requires a larger field. The finite quotient by $K_L$ embeds in the geometric one by the intersection formula, so the homomorphism identity holds already in this finite quotient. Apply the unrestricted permutation-group kernel procedure of [Selection, Lemma 3](Selection.md) with this submodule. It returns the number $a$ of successful permutations. This proves the missing algorithm for Section 4.

Only sorted complete finite-field factorizations need unambiguous verification. All fields, bases, orderings and subsequent operations use fixed rules, with the arithmetic and characteristic bounds proved in [Selection, Section 4](Selection.md). Use one encoding for each choice and zero padding. Invalid inputs and failed tests return the default value. This proves the theorem.

## 6. An example outside bounded splitting degree

Use the summand construction in [Components, Section 8](Components.md) with $b=1$ and a simple cycle on $s\ge 5$ vertices. Thus on a sum of $s$ two-dimensional spaces mark the projections on ordered pairs of equal and of adjacent summands in the tensor square. Give this system the rational form in which Frobenius cyclically rotates the summands, taking the two basis vectors of each to the corresponding ones of the next. The marked tensors descend. Explicitly on each orbit of basis vectors the fixed vectors have entries $c,c^q,\ldots,c^{q^{s-1}}$ for $c\in k_s$, and a $k$-basis of these gives a geometric basis by independence of field automorphisms.

Geometrically the ordinary identity component is $\mathrm{GL}_2^s$. With a determinant-one condition it is the kernel of the product of the determinants, also smooth and connected. Both claims follow from the projection computation there, or by noting that the determinant map on a single factor has a section and surjective differential. In either case every maximal torus has two lines per summand. The diagonal stabilizer in those lines is connected, and the only nonzero tangent weights occur on single off-diagonal units within the two-dimensional summands. Their elementary curves pass in every characteristic. The two projection tensors have bounded support valence in any such frames, since each summand meets only itself and its two neighbors. But every orbit of weight lines under the original Frobenius has length divisible by $s$. This gives passing examples in unbounded splitting degree, with a nontrivial Weyl group and noncommuting infinitesimal symmetries. The simultaneous commutative algebra test of Selection alone would not recover these lines.

The theorem imposes substantial restrictions, in particular one-dimensional geometric weights and bounded support valence. It is independent of the proposed unrestricted unique-maximum result.

## 7. Removing test 3 by recovering the scalar coefficients of reflections

**Stronger theorem.** In the total theorem of Section 1 omit test 3 entirely. In its place there is no restriction on the finite diagonal component group. Retain the polynomial curve test 2, automatic in the indicated high characteristic. Keep tests 1 and 4. The same exact count and complexity conclusions hold. No smoothness promise is required.

The proof goes further than determining the reflection permutations. It recovers monomial lifts in the **connected** group by triangular factorization. Individual entries of a product of lifts are stored as products of scalars from separate small fields. This avoids a common splitting field for the lifts. The smooth odd-characteristic variant that omits test 2 in Section 1 still uses test 3.

### 7.1. A connected lift from one opposite element

Fix one detected root direction. Write $L=Z_C(S)$ as in Section 3, $V=R_u(L)$, and let $\bar L=L/V$. The map to $\bar L$ identifies $T$ with a maximal torus there. Each named space is a direct sum along the affine lines of weights parallel to the direction. On each affine line, order weights in a common orientation. Let $P_+,P_-$ be the two contraction subgroups of $L$, with the first upper unitriangular and the second lower unitriangular on these ordered lists. Write $V_\pm=V\cap P_\pm$. By [Components, Section 4](Components.md), the two groups map onto the opposite rank-one unipotent groups $\bar P_\pm$, and
$$
                          V=V_+V_- .
$$
Indeed $Z_V(T)=1$ since $Z_C(T)=T$, so the central factor in that section disappears. The factorization holds on geometric points by working over sufficiently large finite extensions in the split coordinates, or directly by the calculation over every common finite field of definition there. Fix for the proof a representative $n_*$ of the reflection in $N_L(T)$. Such a representative exists by the same section. Its monomial permutation is reversal $R$ on every list.

Given $a\in P_-$ with nonidentity image in $\bar P_-$, rank-one Bruhat decomposition gives
$$
                   a n_*^{-1}\in P_+\, T\, P_- .
$$
For the details, downstairs $\bar a$ is outside the upper Borel, so $\bar a\bar n_*^{-1}\in\bar P_+\bar T\bar P_-$. Lift the three factors. The residual element of $V$ can be put between the two unipotent factors, to the left of the torus, by normality. Use $V_+V_-$ and normalize $V_-$ by the torus to absorb both factors. This proves the inclusion upstairs.

In the ordered line bases try the factorization
$$
                        a R^{-1}=U_+\, D_0\, U_-,
$$
where $R$ now denotes the pure permutation matrix, $U_\pm$ are upper and lower unitriangular, and $D_0$ is invertible diagonal. Use separate lists. The factorization is unique when it exists, by intersection of opposite triangular groups. It is found by eliminating from the last diagonal pivot to the first, with no exchanges. For the preceding $a$ it always exists. Indeed $n_* R^{-1}$ is diagonal. By uniqueness, the monomial matrix $D_0 R$ is in $T n_*$, since inserting that diagonal factor only rescales the lower unitriangular factor and multiplies the middle torus element by $n_*R^{-1}$. In particular this recovers a representative in $L$, not merely in the full stabilizer.

**Excluding a false lift.** If $a\in V$, this factorization is impossible. Suppose it exists. Since $R n_*^{-1}$ is diagonal, $a n_*^{-1}$ has an upper-diagonal-lower factorization on the same lists. Take an $L$-composition series in each named space. It is a flag of coordinate subsets since it is $T$-stable and the weights are distinct. The group $V$ acts trivially on every factor. Indeed a connected unipotent group has a nonzero fixed vector on a nonzero module and its fixed space is $L$-invariant by normality. The permutation of $n_*$ preserves every subset in the flag, so some factor sees a nonidentity permutation.

The upper and lower factors of $a n_*^{-1}$ preserve each of these subsets too. In elimination, an entry from column $j$ to row $i$ can be changed only using a product of entries from $j$ to a pivot and from the pivot to $i$. The allowed pattern for preservation of a coordinate flag is transitive. Dividing by nonzero diagonal pivots preserves it as well. Consequently on every successive quotient there is an upper-diagonal-lower factorization in the induced orders. But there $a n_*^{-1}$ acts as the monomial $n_*^{-1}$. A monomial matrix admitting that factorization must be diagonal, since the final pivot forces the last letter fixed and one continues by induction. This contradicts the moved letter. The exclusion concerns the entire module, including possible nontrivial extensions between composition factors.

For $a$ try $E_X(1)$ from test 2 for each basis element on the lower side of this direction. All these curves lie in $P_-$, since their off-diagonal powers are strictly lower on each list. At least one basis vector maps nontrivially to $\operatorname{Lie} \bar P_-$ by the tangent surjection of the contraction groups. That curve is nonconstant in the quotient. It has nonidentity image at $1$, because conjugation by $T$ takes $E_X(1)$ to every $E_X(t)$ with $t\ne 0$, the weight being a nontrivial character over $\bar k$. Thus at least one attempt succeeds. The exclusion just proved ensures that the first success gives a genuine connected lift. This argument includes characteristic two and makes no normalization assumption on a coroot differential.

### 7.2. Field degrees of the entries

Let the weight of the attempted matrix have Frobenius orbit length $f$. The matrix in rational coordinates is over $k_f$. Frobenius to the power $f$ preserves the oriented direction, hence permutes the ordered affine lists in each named space by order-preserving bijections. Each list returns after at most $n$ such steps. An order-preserving permutation of a finite ordered set is trivial. Thus for a list returning after $j$ steps all its normalized columns and dual rows are in $k_{fj}$, with $fj\le n^3$. The elimination on that list costs polynomial time in that field. This argument uses only that the attempted weight lies along the direction, is nonzero and is fixed by this field power.

Multiply the reflection representatives in the word for $w$ in Section 3. A product of monomial matrices has one product of entries per nonzero position. Keep these as lists of factors, each in its individual polynomial-degree field. The word length is bounded by the number of positive roots. Thus we obtain the corrected semilinear operator on lines, with
$$
       A_x e_i=a_i e_{\tau_x i},\qquad A_y e'_j=b_j e'_{\tau_y j},
       \qquad A_x=n_{0,x}F,\quad A_y=n_{0,y}F .
$$
The normalized columns are Frobenius compatible, so the original Frobenius contributes no extra scalars. The coefficients $a_i,b_j$ are retained as products. An empty correction word gives all coefficients one.

### 7.3. Arrow equations and the exact count

Now count fixed aligned comparisons themselves. A map $g e_i=t_i e'_{\pi i}$ intertwines the corrected semilinear operators exactly when $\pi\tau_x=\tau_y\pi$ and
$$
             b_{\pi i}= a_i\, t_{\tau_x i}\,t_i^{-q}
                         \qquad\text{for every source line }i .
$$
Indeed these are the two sides of $gA_x=A_y g$ on a column. Add one row for each corrected directed arrow, with constants $a_i,b_j$ and the displayed exponents, to the coefficient rows of Section 5. These rows stay within components, and their exponent image is invariant under all allowed source permutations. They include the case of a loop with exponent $1-q$.

Use the same permutation calculation with these additional rows. In the least common multiple $L$ include the unit orders of the fields of all the **individual factors** of the new constants. For each coprime piece project every factor separately to the host and multiply there. This is exact since the projection is a homomorphism on the abstract cyclic group of $L$-th roots. Thus every ratio, color test and sign calculation of Section 5 is still available. Saturation is still needed for testing geometric liftability. Denote the resulting count of admissible permutations by $a'$.

For each such permutation the number of scalar solutions equals the size $h_0$ of the geometric kernel of the full monomial map, including both arrows and determinant rows. The arrow equations alone give $t_{\tau_x i}=t_i^q$ in the kernel, hence finitely many possibilities on each cycle. Accordingly the **unsaturated** exponent matrix has full column rank. The product of the prime-to-$p$ parts of its nonzero Smith invariants is $h_0$. It is independent of the permutation, since the target is pulled back to the fixed source rows. The number of fixed aligned comparisons is exactly $a'h_0$. No scalar solution has been chosen as a witness.

The argument on components in Section 4 applies verbatim to fixed aligned comparisons, independently of test 3. Only the conversion from permutations to fixed aligned comparisons has changed. Thus in the notation there the true rational count is
$$
                    \boxed{\quad |Y(k)|=a'h_0\,
                              q^{u+l}\frac{P(q)}{P(1)}.\quad}
$$
All bit lengths are polynomial by the field and normal form bounds, and all choices are deterministic once the sorted field factorizations are fixed. This proves the stronger theorem. In particular a finite, possibly disconnected group fixing every line creates no additional ambiguity here.

## 8. A curve test that always succeeds for smooth stabilizers

**Final theorem.** In the stronger theorem of Section 7 replace the exponential test by the following polynomial curve test. The total conclusions are unchanged. The test succeeds for **every smooth stabilizer scheme in every characteristic**. In particular, on pairs of smooth input schemes with maximal-torus weight multiplicities one and bounded support valence, the exact rational comparison count including zero is in unambiguous polynomial time, deterministically so for polynomially bounded characteristic. Neither a torus nor a field splitting the torus is supplied. Here the multiplicities refer to each named space separately. There is no restriction on the number of components or the torsion of the diagonal stabilizer.

First accept the exponential curve for an individual basis vector if it passes. Otherwise, for its nonzero weight $\alpha$ and that basis vector $X$, seek
$$
        B_X(t)=I+tX+\sum_{j\ge 2} t^j X_j,\qquad
        X_j\text{ of matrix weight }j\alpha .
$$
This expression is finite. Only use indices for which $j\alpha$ is a difference of two weights within one named space. There are polynomially many distinct indices, obtained by exact integer proportionality in the free character lattice. They have polynomial **bit length**, which need not give a polynomial bound on the indices themselves. Since $\alpha$ has Frobenius orbit length $f$, the same holds for $j\alpha$. Compute the spaces of candidate coefficient matrices in rational frames over $k_f$ by the projector of Section 2.

In increasing order of the listed indices $j\ge2$, require the coefficient of degree $j$ of every tensor equation to vanish. It is linear in the new variable $X_j$ with a known inhomogeneous term, since the constant matrix tuple is the identity. Take the first linear solution by fixed elimination, failing the test if none exists. After the last step check **all** equations identically, including degrees absent from the list. Matrices of positive multiples of the same weight shift the lines strictly in the same order, so each tuple has determinant one identically and is invertible for every $t$.

Here are two details of this procedure.

* To avoid expanding powers up to the largest exponent, use the tensors as maps from the tensor product of the underlying spaces of the dual slots to the tensor product of the primal slots. Write the intertwining equations with matrices on the left and on the right, without inverses. The coefficient of any matrix entry of the full tuple can have many different exponents in the original frames. Nevertheless a partial tensor product matrix has only polynomially many potentially nonzero degrees. Over the weight lines, a term in a particular entry of that product can occur only at degree $j$ with $j\alpha$ equal to the total output weight minus the total input weight, by addition of the slot differences. This includes exponent zero. The number of such weight pairs is at most the square of the dense table length. Changing back to the original bases cannot introduce additional degrees. Therefore ordinary sparse polynomial addition and multiplication on successive partial tensor products, combining equal exponents at each step, have polynomial cost. This argument also applies when higher coefficients are provisionally zero. Compute the known term with $X_j=0$ and add the linear tangent contribution for $X_j$. The equations on characters are automatic.
* To see why arbitrary linear choices work on a smooth scheme, argue over $\bar k$. The stabilizer scheme is acted on by $T$ by conjugation. At the identity of a smooth scheme its complete local ring is a formal power series ring on parameters which can be chosen as weight vectors. Indeed the maximal ideal and its square are stable, and the cotangent basis can be lifted homogeneously from their quotient by the character decomposition of the affine coordinate ring. Smoothness makes the lifts formal coordinates. Equivalently the weight of a coordinate function is specified here by its scaling on conjugating the argument. A truncated solution through degree $j-1$ of the indicated weight form is an equivariant jet for the action $t\mapsto\alpha(s)t$ of $s\in T$. In the homogeneous coordinates each parameter is a multiple of the unique permissible monomial, if present, and zero otherwise. Keep all existing coefficients and extend by zero in these coordinates. This gives a formal equivariant solution extending the jet. When returned to ambient matrix coordinates, its next coefficient has weight $j\alpha$. If this weight is absent the coefficient must be zero.

For the second argument start with the prescribed tangent $X$, a solution modulo $t^2$. After any successful choice the result is again an equivariant jet. The extension argument proves inductively that all intervening absent indices give true equations and that the linear system at the next listed index is consistent. The system has coefficients in $k_f$, so geometric consistency gives consistency there. After the last listed index any equivariant formal extension is exactly the polynomial already constructed, since the matrix coordinates admit no higher weights of this form. This proves success on smooth schemes without doing a computation at each absent index.

On arbitrary inputs the final identity check suffices for soundness. Every successful curve lies in $C$, has the prescribed derivative, and satisfies
$$
          s B_X(t)s^{-1}=B_X(\alpha(s)t)\qquad (s\in T).
$$
Along its direction it belongs to the appropriate triangular contraction. For Section 3 also use every positive-degree coefficient in drawing the directed graph. The sparse expansion above permits this in polynomial time. Acyclicity now triangularizes the curves themselves. To see why the derivative alone would be insufficient, consider opposite elementary substitutions on quadratic binary forms in characteristic two. Under $y\mapsto y+tx$ the monomials $xy,y^2$ acquire $t x^2,t^2x^2$ respectively. The opposite substitution interchanges the roles of $x$ and $y$. Both derivatives point from $xy$ to the squares with no return path. The two quadratic terms give a cycle between the squares. These are the coefficient properties required in Section 3. The arguments of Sections 2 and 7 use the derivative, the equivariance and the triangular ordering along a single oriented ray. In particular the proof at $t=1$ only needs transitivity of the weight scalings on $\bar k^\times$, not an additive group law for the curve. The argument of Section 7.2 applies to its value there. The test is deterministic after the same field factorizations. This proves the final theorem.

For the smooth guarantee, line multiplicities and support valence without the permutation arrows are independent of the choice of geometric maximal torus, by conjugacy in $C$. The corrected permutation adds two incidences at each line. Section 2 supplies the maximal torus under precisely the smoothness and line assumptions just stated. The full test therefore works on this entire family. On the larger domain of successful tests, smoothness itself need never be decided.

## 9. What widening the support would include

**Proposition.** Over every fixed finite field, dropping just the bounded-valence requirement from the smooth family of Section 8 gives a GI-hard decision problem for **each** of ordinary and special-linear comparison, already on concise three-tensors with split maximal tori. The same pairs give both reductions. All graph isomorphisms lift in the special-linear case.

Given a simple graph $G$, form the disjoint union with three isolated vertices and three single edges, then join three new universal clique vertices. Call the resulting graph $B$. Its universal vertices are exactly the three new ones. Removing them and canceling the extra components recovers $G$ up to isomorphism. The minimum degree is at least three. Degrees three and four each occur on at least three vertices.

Write $I,J$ for the vertices and edges of $B$. Use the tensor
$$
                   \sum_{i\in j} u_i\otimes v_j\otimes w_{ij}.
$$
As proved in [Components, Section 8](Components.md), it is concise and its ordinary stabilizer scheme is a split torus extended by the constant graph automorphism group. Comparisons induce graph isomorphisms. The diagonal parameters are $a_i,b_j,(a_i b_j)^{-1}$ on the three sets of lines. Their determinant map has the three rows
$$
       (\mathbf 1,0),\quad (0,\mathbf 1),\quad
                         (-\deg,-2\mathbf 1)
$$
on the exponent lattice. The columns of a degree-three vertex, a degree-four vertex and any edge form a unimodular minor. Thus the map onto the three-dimensional determinant torus has a split section over the base field, with connected smooth kernel, including in characteristics two and three. In particular one can correct the three permutation signs of every graph match using rational scalars. The special-linear stabilizer is smooth, a union of translates of this kernel.

On that kernel the vertex characters are still distinct. A vertex difference would otherwise be a rational linear combination of the constant vector and the degree vector. Evaluating away from its two distinguished entries at vertices of degrees three and four forces both coefficients zero. An edge difference cannot be constant on the edges. For two incidence characters with different edges, the difference on edges likewise cannot be constant. With the same edge the vertex argument applies. These lattice arguments concern geometric characters, so they apply in every characteristic. Consequently the connected group still has weight lines and the torus is split. The ordinary case has independent vertex and edge characters and the same conclusion directly. The tensors use polynomially many entries. This proves the proposition.

In particular an extension of the two-sided unambiguous result to arbitrary support on these smooth inputs would already imply $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$. The proposition does not preclude such an extension.
