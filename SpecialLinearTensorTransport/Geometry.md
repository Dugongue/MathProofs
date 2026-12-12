# Projective correspondences at arbitrary Frobenius shifts

**Result.** A deterministic polynomial-time Turing reduction to ordinary TI over a fixed finite field computes the simultaneous determinant triples on the class in Section 1. This extends the two-dimensional pencil test of [Tensor Determinants Beyond Triangular Labels, GL2](../TensorDeterminantsBeyondTriangularLabels/GL2.md). In particular, the algorithm can combine two shifts even when **each** of their fixed fields is superpolynomial in size. This is an informal proof for a restricted class of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135).

## 1. Statement

Write $k=\mathbb F_q$, $q=p^e$. Consider $A,B:V\to\operatorname{Hom}_k(X,Y)$ and comparisons

$$
 h A(v)=B(fv)g,\qquad f\in f_0\Lambda^\times.
$$

Here $\Lambda\subseteq\operatorname{End}_k(V)$ is a supplied unital algebra and $f_0$ is a fixed isomorphism. Absorb $f_0$ into $B$ and restore its determinant at the end. Write $I=\operatorname{rad}\Lambda$. Allow any number of field factors and matrix factors of bounded $k$-dimension in $\Lambda/I$, and any number of additional factors $\operatorname{Mat}_2(E)$ with $E=\mathbb F_{q^d}$ of arbitrary degree. On each additional factor take a natural module $E^2$ inside $\{v:Iv=0\}$ with the other factors acting by zero. Such copies may be supplied or found by matrix units. One may try polynomially many choices. The same copy is used at both ends.

Over $E$, label the components of this module by embeddings $i=0,\dots,d-1$ in cyclic order. Choose bases successively by Frobenius. Write $A_i(x)$ for the pencil on component $i$, with $x$ a column of length two. The action of the factor matrix $F\in\mathrm{GL}_2(E)$ is $F^{[q^i]}$ on component $i$, where brackets denote entrywise powering.

For $1\le j<d$ take either stack

$$
 \binom{A_0(x)}{A_j(y)},\qquad
 \begin{pmatrix} A_0(x)& A_j(y)\end{pmatrix}
$$

with independent $x,y\in\mathbb P^1$. Its correspondence is the geometric locus of rank strictly below generic rank, taken with reduced structure in $\mathbb P^1\times\mathbb P^1$. A comparison carries this locus to its target counterpart by $(F,F^{[q^j]})$. Indeed the two pencils are related by the same changes on $X,Y$, repeated on the separated side of the stack.

**Theorem.** Suppose that for every additional factor, at least one of the following tests succeeds on the source.

1. An individual pencil has rank drops, or a nonempty correspondence is different from a single curve
   $$
   y^{[p^v]}=C x^{[p^u]}\quad\text{projectively},\qquad
   C\in\mathrm{PGL}_2(E),\quad u,v\ge0,\quad\min(u,v)=0.
   $$
2. For the available single curves of this form, the projective semilinear maps in Section 3 generate a subgroup with nontrivial kernel on field automorphisms.
3. There is at least one such curve, and for some fixed $c$ and total input length $N$,
   $$
   p^r\le (N+2)^c,\qquad
   r=\gcd\big(ed,\{ej+v-u\}_{\text{available curves}}\big).
   $$

Then the full set of $(\det_k f,\det_k g,\det_k h)$ is computable in deterministic polynomial time using ordinary TI over $k$. For a bounded number of additional factors no oracle is required. All three tests are effective in deterministic polynomial time. Neither the dimensions of $X,Y$ nor $q^j$ are bounded by the hypotheses.

## 2. Extracting a finite set of lines from a correspondence

A nonempty finite set of geometric lines, permuted in the prescribed way by every comparison, suffices for each factor. We keep points in individual residue fields. A mark on the second coordinate is converted into one on the first by inverse $q^j$-Frobenius, since the second coordinate transforms by $F^{[q^j]}$. An individual pencil gives its usual finite rank-drop set by factoring and testing one generic maximal minor.

For a stack, compute the curve components and isolated points as follows. On each of the four affine charts choose a nonzero minor of generic rank by elimination. If the generic rank is zero there is no drop. Factor the minor over $E$. Along each irreducible divisor test the rank over its function field. A drop gives a curve component. Otherwise a maximal minor nonzero modulo this divisor cuts it in finitely many points containing all the desired points on it. Intersect by resultants, solve the univariate fibers, and check actual ranks. In the case of a vertical divisor solve directly on its fibers. Remove points on curve components and identify duplicates after projective closure. This procedure includes isolated points on the chart boundaries by use of all four charts. No list of all maximal minors is needed.

All these operations have polynomial cost. Minor degrees are bounded by matrix size. Rational elimination may use ratios of minors, also on a divisor by choosing pivots nonzero modulo it. Bivariate factorization reduces to univariate factorization over small extensions by [von zur Gathen and Kaltofen](https://users.cs.duke.edu/~elk27/bibliography/85/GaKa85_mathcomp.pdf), and deterministic univariate factorization is polynomial in fixed characteristic. Bézout bounds the number and residue degrees of isolated intersections polynomially. To split a curve geometrically, try the extensions of $E$ of degrees up to its total degree one at a time. An irreducible factor over $E$ splits into a single Frobenius orbit of geometric components, whose length is at most its degree. Thus the largest factor count attained for that factor realizes the full splitting. Pairwise intersections need only the compositum of two such fields.

Project isolated points if present. Vertical or horizontal components give marks by their constant coordinates. Two distinct components with positive bidegrees $(a,b)$ and $(a',b')$ meet in a finite nonempty set, since their intersection number is $ab'+a'b$. Take the union of intersections and project. In each case the construction is invariant under the two projectivities. Perform the same choice on the target and reject incompatible types.

It remains to consider one geometrically irreducible curve of strictly positive bidegree, with bihomogeneous equation $H$ over $E$. Write

$$
 H(x,y)=G(x^{[p^u]},y^{[p^v]})
$$

by stripping the largest common powers of $p$ from the exponents in each pair of variables separately. At least one of $u,v$ is zero by reducedness. These powers are unchanged by projective changes of coordinates, by applying the substitution and its inverse. Put $(a,b)=\operatorname{bideg}G$. If $b>1$, the binary discriminant in the second pair is a nonzero homogeneous form of degree $2a(b-1)$ in the first pair. Indeed over the first function field the binary form is irreducible and separable. An identically zero affine derivative would force the second exponents to be multiples of $p$ in that chart, and the leading monomial of degree $b$ is present by irreducibility, contradicting maximal stripping. Equivalently the discriminant tests repeated geometric roots, including the point at infinity. This applies also in characteristic two. Its projective zeros, pulled back by inverse $p^u$-Frobenius, give a nonempty finite set. Interchange the pairs if $a>1$. If $a=b=1$, the coefficient matrix is nonsingular by irreducibility, giving precisely the exceptional curve in Section 1.

## 3. Joint descent of the exceptional curves

Put $m=ed$ and let $\sigma$ be $p$-power Frobenius on $E$. For each available curve use the semilinear map on $E^2$

$$
 S=\sigma^{-u}(C^{-1})\,\sigma^{ej+v-u},
$$

where the first factor acts as a matrix and the second acts on column entries. We work modulo scalar matrices. Each comparison satisfies $S_B F= F S_A$ projectively. To see this, the curve match gives
$F^{[q^j p^v]} C_A=C_B F^{[p^u]}$ projectively. Apply $\sigma^{-u}$ and rearrange. The maps for different curves all use the same $F$.

Consider the group generated by the $S$ in $\mathrm{P}\Gamma\mathrm{L}_2(E)$ and its projection onto $\langle\sigma\rangle$. The projected order is $m/r$. By breadth-first traversal of this cyclic image compute one word $W_t$ over each exponent $t$, choosing the identity over zero. For each generator $S$ of exponent $s$ and each $t$, evaluate

$$
 W_{s+t}^{-1} S W_t.
$$

These are projective linear maps. If all are trivial then every product is its chosen representative by induction on words, using inverses in the generator list. Otherwise choose the first nonidentity product in a fixed ordering. Its one or two geometric eigenlines give finite marks. The corresponding product on the target is conjugate by $F$, so its eigenlines are matched. The calculation compares matrices over $E$ and extends the resulting linear conjugacy to the residue fields of the eigenlines. This proves test 2 with no restriction on $r$.

Suppose the kernel is trivial. For test 3 take $W_r$ with exponent reduced modulo $m$. Its lift $S$ is semilinear with automorphism $\sigma^r$, and for $l=m/r$ satisfies $S^l=c_0 I$ where $c_0\in E_0^\times$, $E_0=\mathbb F_{p^r}$. The scalar is fixed because $S^l$ commutes with $S$. Scale $S$ by an element of norm $c_0^{-1}$ from $E$ to $E_0$, giving $T^l=1$.

Here are explicit polynomial bounds for finding the scale. Put $Q=p^r$ and let $M$ be the part of $Q^l-1$ supported on the primes of $Q-1$. It is computed by trial division on $Q-1$ and division of $Q^l-1$ by the primes found. For each odd prime $s\mid Q-1$ the valuation is $v_s(Q-1)+v_s(l)$. For $s=2$, $Q$ odd, use $v_2(Q-1)$ for odd $l$ and $v_2(Q^2-1)+v_2(l)-1$ for even $l$. Thus $M\le (Q^2-1)l$. Factor $Z^M-1$ over $E$ and test its roots. One works since the norm is onto by cyclicity and the complementary part of $E^\times$ maps trivially to $E_0^\times$.

Solve $Tz=z$ by $\mathbb F_p$-linear algebra. The fixed vectors span $E^2$ over $E$. Indeed the vectors $\sum_{i=0}^{l-1}T^i(az)$ are fixed for every $a\in E$ and $z\in E^2$. An $E$-linear functional vanishing on them gives a dependence of the distinct powers $a^{Q^i}$ for all $a\in E$. The polynomial has degree below $|E|$, so its coefficients, including the functional on $z$, vanish. A fixed $E$-basis now shows the full fixed space is two-dimensional over $E_0$. In those coordinates the invariant projective $E$-lines of $S$ are exactly $\mathbb P^1(E_0)$. These $Q+1$ lines are intrinsic and matched, independently of how either scale was chosen. The proof includes $l=1$. Throughout this computation powers of Frobenius on field elements are evaluated by iteration.

## 4. Recovering the joint determinant set

We use the [mixed algebra theorem](../TensorDeterminantsBeyondTriangularLabels/Mixed.md) as an input. It computes the full joint determinant set in polynomial time when the allowed label maps are a translate of the units of an explicit algebra whose simple factors are fields of arbitrary degree or matrix algebras of bounded dimension over $k$. The radical can be noncommutative and arbitrarily large. The present argument does not require a witness for that algorithm.

First suppose that one source mark and its required image are specified on each additional factor. Requiring $F$ to carry one geometric line to its prescribed image gives linear equations over $E$ by expansion in the residue field. If the residue degrees differ there is no match. For degree one, adapted bases give a comparison and an upper triangular point stabilizer algebra. In degree two use a vector and its conjugate as basis, matching these conjugate bases to obtain a rational comparison. The point stabilizer algebra is the quadratic field acting diagonally in this basis by two conjugate scalars. In degree at least three the Frobenius conjugates give three distinct lines. The only endomorphisms preserving all three are scalars. A comparison, if invertible, is unique up to scalar and is found by solving the linear equations and testing a generator. If several line images are prescribed in a factor, the same cases apply to the entire union of lines and conjugates, using adapted bases for two rational points. With three or more distinct points the solution space has dimension at most one when an invertible comparison exists.

Lift the tuple of comparison matrices with identities on the unchanged factors by linear algebra along $\Lambda\to\Lambda/I$. Any lift of a unit is a unit since $I$ is nilpotent. Take the inverse image of the product of the point stabilizer algebras and unchanged factors. It has the required simple factors, since the kernel is nilpotent. The constrained label maps are exactly a translate of its unit group. Apply the mixed theorem, including the translating determinant. If the number of additional factors is bounded one can simply try every image for one selected line per factor and take the union of the answers.

For each residue degree use a common model over the factor field on both sides, including all conjugates as separate marks and using consistent embeddings for the field computations. For arbitrarily many factors take the disjoint union of the finite mark sets, retaining factor names. The following feasibility query suffices. Ask for a comparison subject to $f\in\Lambda^\times$ and any specified mark images. Force the action on $V^{\oplus n}$, $n=\dim V$, by a tensor product with a pinned space $k^n$. Preserve the subspace of columns of elements of $\Lambda$ in a fixed basis, by including an injection onto that subspace. This imposes $f\Lambda=\Lambda$, equivalent to the required unit constraint. For the marks take the direct sum of their individual residue fields as a pinned $k$-space and force the tensor product action with $V$. An injection onto the direct sum of the marked lines, viewed as $k$-spaces in the corresponding summands, imposes the images individually. Pin a basis by its first vector and a forward shift. The number of maps is constant and their orders are at most three. Thus [Chen et al., Theorem 4.1, restating Futorny–Grochow–Sergeichuk](https://arxiv.org/pdf/2306.03135) gives a polynomial-size ordinary TI query over $k$.

By these queries complete one feasible base matching one point at a time or reject. On the source, fixing successively longer prefixes pointwise, try each possible next image and complete one feasible permutation for each successful choice. These completed permutations generate the realized source permutation group by the stabilizer chain. Compute the determinant sets above the base matching, the source identity permutation and each of these generator permutations by the fixed-match procedure. Every source automorphism is a product of lifts of generators and an element fixing all points, so the source sets generate the full determinant subgroup. Translate it by any base determinant triple. This recovers exactly the simultaneous determinant set, using only polynomially many calls.

## 5. An example requiring two long shifts in the descent test

Fix an integer $a\ge4$, let $b=a+1$, $d=ab$, $E=\mathbb F_{q^d}$ and use $V_0=E^2$ over $k$. Allow the label action $\mathrm{GL}_2(E)$. For each $s\in\{a,b\}$ take separate input blocks $X_{s,i}$ of dimension two and output lines $Y_{s,i},Y'_{s,i}$, indexed by $i\bmod d$ over $E$. In component $i$, the slice at $x$ consists of

$$
 X_{s,i}\xrightarrow{x^{\mathsf T}}Y_{s,i},
 \qquad X_{s,i-s}\xrightarrow{x^{\mathsf T}}Y'_{s,i}
 \qquad (s=a,b)
$$

with other entries zero. This is defined over $k$. Explicitly on the two input copies $w_s\in E^2$ the outputs over $E$ before restriction of scalars are $x^{\mathsf T}w_s$ and $x^{\mathsf T}w_s^{[q^{d-s}]}$. The formula is bilinear over $k$, giving both data legs dimension $4d$.

Every individual pencil has constant rank four. For $j$ outside $\{\pm a,\pm b\}\bmod d$ and nonzero, the input supports of the two components are disjoint, and their output supports are always disjoint. Both stacks then have constant rank eight. This includes all shifts with $q^j$ at most any fixed polynomial in the explicit size for large $a$. At $j=a$ and $j=b$ the vertical stack has exactly one overlapping input block. Its two rows are proportional precisely when $x=y$ projectively. Thus the two correspondences are diagonal graphs. Their semilinear maps are pure $q^a$- and $q^b$-Frobenius. Separately the fixed fields have sizes $q^a$ and $q^b$. Together they give $r=e\gcd(d,a,b)=e$, yielding just $q+1$ marks. This demonstrates the gain within these stack tests.

One can make the label restriction intrinsic as in [the repeated-summand construction](../TensorDeterminantsBeyondTriangularLabels/Application.md). Use $V_0\oplus V_0$ and let the data depend on the first copy. Distinguish the two coordinate copies and the graphs of $1$ and $\xi$ between them, where $k[\xi]=E$. For each distinguished subspace $L$ add a separate number of copies of the elementary pencil $k\to V/L$, $z\mapsto z(v\bmod L)$, with multiplicities $i(4d+1)$ for $i=1,2,3,4$. Each is indecomposable since an endomorphism is forced by its scalar on the input. The ordered pencil determines the kernels and multiplicities by Krull–Schmidt, using the finite algebra algorithms in the cited construction. The original data contribute at most $4d$ to any such multiplicity. Thus all four subspaces are recovered and matched, even in unrelated bases. Preserving the coordinate copies gives a block diagonal map, preserving the first graph identifies the actions, and preserving the last graph enforces $E$-linearity. These give exactly the diagonal copy of $\mathrm{GL}_2(E)$. The same argument between presentations recovers coordinates by using the first graph for identification and the second for the action of $\xi$. Each elementary block restricts on the first copy either to zero or to an injective quotient map on label vectors. In the latter case different embedding components have disjoint images. Its contributions to individual and stacked ranks are constant, so the two diagonal correspondences persist. The algorithm applies to the entire tensor with its added summands.

The theorem leaves open factors on which no available correspondence is nonempty, and those for which all the observed graphs reduce to a cyclic semilinear action with a large joint fixed field and no other marks. It imposes no claim on general tensors without a suitable label algebra.
