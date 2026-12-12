# Relative determinant signs and magnitudes in ordinary rational TI

## 1. Results

This is a written reduction for trilinear comparisons
$$
 B(g_1x_1,g_2x_2,g_3x_3)=A(x_1,x_2,x_3)
 \tag{1}
$$
over $\mathbb Q$. Use the input bases for the three determinants. All dimensions are positive and corresponding dimensions agree. The endpoint is **one ordinary three-tensor isomorphism decision over $\mathbb Q$**. No factorization of integers, conjecture on primes or change of ground field is required.

**Sign theorem.** Suppose each mode has corresponding decompositions into blocks over explicit number fields $F$, with a specified identification between the two copies of each field. A comparison must match the blocks by $F$-linear maps. Arbitrary determinant signs on the three rational modes can be imposed in one ordinary TI comparison if each block has dimension at most $C\log_2(N+2)$ **over its field**, with $N$ the input bit length. There is no bound on the Galois groups of the fields. One can impose the sign of the relative determinant at any one real place independently of its other signs.

**Special-linear theorem.** Give positive definite rational scalar products in the three source and three target spaces. Require each tensor to be balanced for its scalar products. This means that in orthonormal bases the three flattenings $M$ satisfy $MM^t$ scalar. Suppose that in each mode we have corresponding self-adjoint rational operators $D_i,D'_i$ whose intertwining is required. Use their irreducible spectral factors to obtain the number field blocks of the sign theorem. Impose the same logarithmic bound on their multiplicities. Under the polynomial-time trace test of Section 5, all three conditions $\det g_i=1$ can be imposed in one ordinary rational TI comparison.

The trace test always succeeds when the dimension of the space of simultaneous geometric block traces of the symmetric infinitesimal stabilizer commuting with the operators is bounded by a fixed constant. This includes tensors with zero **traceless symmetric** infinitesimal stabilizer and allows noncompact stabilizers. The test also permits unbounded trace dimension. No bounds on denominators of comparison maps are needed.

These statements concern the indicated marked comparisons. They apply to the ordinary unmarked inputs whenever every desired comparison necessarily respects the marks. In the special-linear theorem the scalar products are for calculation only. The output comparison need not preserve them. Section 3 gives a way to produce operators directly from balanced input tensors, for example with the usual dot products.

The distinction between measurements at one embedding and over all embeddings was suggested by OpenAI's [Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) and [Adelic comparison for tensors and Hodge filtrations](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). Here the local measurement for the sign theorem is a quaternion norm condition. For magnitudes we combine only products that descend to rational lines. This differs from constructing a full field norm in [Cyclic](Cyclic.md) and from the lattice bound in [ArithmeticGeometry](ArithmeticGeometry.md). We use no arithmetic estimate from the December manuscripts. The unrestricted question of [Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/html/2306.03135v2#S1.SS5) remains open.

## 2. Reading signs without a large splitting field

We describe all constraints as spaces with vectors, linear arrows and bilinear maps over $\mathbb Q$, together with (1). A space called fixed has its basis prescribed. A first basis vector and forward shift suffice. Polynomially many spaces and maps can be packed in a constant number of tensors of order at most three by indexed direct sums, distinguishing occurrence slots by a fixed coordinate algebra and linking them to the corresponding spaces by identity blocks. Use [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) for one ordinary TI instance.

For a block $F^t$ use the field as a fixed algebra and mark the module actions. This enforces $F$-linearity. Choose explicit bases over $F$ on both sides. Attach the successive spaces $\bigwedge_F^j F^t$ with the bilinear maps adjoining one vector by exterior multiplication. Since each multiplication spans its target, the induced map on the last line is forced to be multiplication by $x=\det_F g_{\rm block}$. Conversely every allowed block map extends. The total rational dimension is at most $2^t[F :\mathbb Q]$. These constructions use rational structure constants. A moving copy of the regular $F$-module always acts by a nonzero field multiplier.

Products of multipliers are implemented by field multiplication between moving modules. For an embedding $\rho:F\to K$, include the rational map $\rho$ between moving lines with actions of the two fixed fields. This forces the new multiplier to be $\rho(x)$. An inverse is imposed by requiring product one. A fixed multiplier $u$ on a moving module can be forced by marking the vector $1$ on the source and $u$ on the target. Thus powers with polynomial bit length are available by addition chains without writing down large numerical powers.

Fix a real embedding $\sigma:F\to\mathbb R$. Find $a\in F$ negative at $\sigma$ and positive at every other real embedding. For example isolate the corresponding real root of a primitive element $\theta$ by rational endpoints $l,r$ and take $a=(\theta-l)(\theta-r)$. Consider the quaternion algebra $(-1,a)_F$ with reduced norm
$$
                 P(v)=v_1^2+v_2^2-a(v_3^2+v_4^2).
$$
Its only ramified real place is $\sigma$. For a multiplier $y\in F^\times$, impose on an auxiliary $F$-linear map $L$ the relation
$$
                        P(Lv)=yP(v).
$$
Use the polarized bilinear form into the moving line of multiplier $y$. Evaluating at the identity shows that $y$ is a reduced norm of a unit. Conversely left multiplication by such a unit works. By [Voight, Main Theorem 14.7.4, Hasse–Schilling](https://jvoight.github.io/quat-book.pdf#page=246), this is equivalent to $\sigma(y)>0$. There is no finite-place condition, even if the quaternion algebra has finite ramification.

Now choose a moving rational line of multiplier $\epsilon_\sigma$ and force $\epsilon_\sigma^2=1$. Use the preceding condition with $y=\epsilon_\sigma x$. It forces exactly $\epsilon_\sigma=\operatorname{sgn}\sigma(x)$ and always permits the correct choice. Multiply these rational lines over all real embeddings and blocks of a mode. Complex pairs contribute positive norms. Include the sign of the known change between the rational input bases and the bases obtained by expanding the block bases. The product is exactly the sign of the determinant over $\mathbb Q$. This proves the sign theorem.

All real-root isolations have polynomial bit cost. For instance count the roots on each side of a rational cut $b$ by the signature of the trace form $(z,w)\mapsto\operatorname{Tr}_{F/\mathbb Q}((\theta-b)zw)$ and the total real count from the ordinary trace form. Each complex pair contributes signature zero. Use bisection, keeping intervals with roots and separating any exact rational root. The coefficient root bound and the nonzero discriminant of a cleared squarefree polynomial give polynomial bit bounds for root magnitudes and separation. Signatures use rational symmetric elimination.

## 3. Balancing and the dual tensor

Write $H_i,H'_i$ for the rational Gram matrices. All balance conditions and squared norms are rational tests, contracting covariant slots with inverse Gram matrices. Reject if exactly one tensor is zero. If both vanish, the argument starting at (3) still applies, since the polar logarithms then automatically stabilize zero.

For nonzero tensors first **rescale the first target scalar product** by the positive rational number $\|B\|^2/\|A\|^2$ calculated with the initial scalar products. This makes the two norms equal because the squared tensor norm uses the inverse Gram in that slot. It preserves balance and self-adjointness and does not change the comparison problem or the input bases for the determinant constraints. Use the rescaled $H'_1$ in every further calculation, including the construction of operators. This normalization is essential when the input scalar products have different volumes. A special-linear map in the original bases need not have determinant one in orthonormal bases.

Work temporarily in real orthonormal bases and write the three polar decompositions of a comparison as $g_i=o_i\exp(u_i)$, with $u_i$ symmetric. Put $n_i=\dim V_i$,
$$
 v_i=u_i-\frac{\operatorname{tr}u_i}{n_i}I,\qquad
 s=\sum_i\frac{\operatorname{tr}u_i}{n_i}.
$$
In orthonormal eigenbases of the $v_i$, with eigenvalue lists $\alpha,\beta,\gamma$, define
$$
 F(t)=\|A\circ(\exp(tv_i))_i\|^2
      =\sum_{ijk}|A_{ijk}|^2
             \exp(2t(\alpha_i+\beta_j+\gamma_k)).
$$
Balance gives $F'(0)=0$ by the three trace-zero conditions. From (1) one has $A\circ(\exp(-v_i))_i=e^s B\circ(o_i)_i$, so balance of $B$ similarly gives $F'(-1)=0$. The second derivative is a sum of nonnegative terms. Thus every occupied exponent vanishes. In particular $\|A\|=e^s\|B\|$. By the normalization, every ordinary comparison has $s=0$, hence
$$
              A\circ(\exp(tu_i))_i=A\quad(t\in\mathbb R).
 \tag{2}
$$
With $g_i^\dagger=H_i^{-1}g_i^tH'_i$ we have $g_i^\dagger g_i=\exp(2u_i)$ in the original coordinates. The triple of inverse adjoints therefore also transports $A$ to $B$ in the convention of (1).

This supplies operators for use on unmarked inputs. Write $A^\sharp=(\bigotimes_i H_i^{-1})A$ for the tensor with all indices raised, and similarly $B^\sharp$. By (2), $(\bigotimes_i g_i) A^\sharp=B^\sharp$. Contract copies of $A$ against copies of $A^\sharp$, matching only slots of the same mode, leaving a lower and an upper slot of one mode free. The resulting endomorphism intertwines under every comparison by cancellation on the contracted slots. Its adjoint does also, using transport by the inverse adjoints. Thus one may take sums with adjoints and any fixed rational linear combinations, using the same rules on both inputs. Any fixed finite list of fixed-size contractions can be tried in polynomial time. A scalar result need not yield a useful decomposition.

When the operators intertwine, self-adjointness implies $g_i^\dagger g_i$ commutes with $D_i$, and so does $u_i$ by real spectral calculus. In particular $(u_i)_i$ belongs to the real extension of the following **rational linear space** $\mathfrak p$ of triples $(v_i)_i$,
$$
 v_i^\dagger=v_i,\quad [D_i,v_i]=0,\qquad
 A(v_1x_1,x_2,x_3)+A(x_1,v_2x_2,x_3)+A(x_1,x_2,v_3x_3)=0 .
 \tag{3}
$$
No trace restrictions are included. Here the adjoint on endomorphisms uses the source scalar product twice.

## 4. Effect of a positive stabilizer element on field determinants

Factor the characteristic polynomials of $D_i$ over $\mathbb Q$, rejecting a mismatch with the target. Use [Lenstra, Lenstra and Lovász](https://www.math.cmu.edu/~af1p/Teaching/AdditiveCombinatorics/LLLL.pdf) for polynomial-time factorization. Self-adjointness gives semisimplicity and all roots real. Each irreducible factor $p_j$ gives an orthogonal block $V_j$ over the totally real field $F_j=\mathbb Q[t]/p_j$, with $t$ acting as the operator. Index blocks across all modes by $j$. Use the identical field on the target and choose bases of the two blocks over $F_j$. Intertwining is precisely the matching $F_j$-linear condition from Section 2.

There is a nondegenerate symmetric $F_j$-bilinear form $G_j$ on the block with rational trace equal to the given scalar product. Compute it by
$$
 \operatorname{Tr}_{F_j/\mathbb Q}(aG_j(v,w))=H_i(av,w)
                        \quad (a\in F_j).
$$
Trace duality gives uniqueness, and self-adjointness of every element of $F_j$ gives bilinearity. At every real embedding the form is positive definite by orthogonal splitting over $\mathbb R$. Use the same construction on the target. With $x_j=\det_{F_j} g_j$ for the block map, Section 2 therefore gives a moving multiplier
$$
         y_j=\frac{\det_{F_j} G'_j}{\det_{F_j} G_j}\, x_j^2
              =\det_{F_j}(g^\dagger g)_j .
 \tag{4}
$$
The last equality follows from trace duality for the adjoint. It is important to use the determinants over the field before taking any rational norm.

Compute the linear maps
$$
 \lambda_j: \mathfrak p\to F_j,\quad v\mapsto\operatorname{tr}_{F_j}(v|_{V_j}),
 \qquad
 \tau_i: \mathfrak p\to\mathbb Q,\quad v\mapsto\operatorname{tr}_{\mathbb Q}v_i.
$$
Use their real-linear extensions when evaluating on $u$. For every real embedding $\sigma:F_j\to\mathbb R$,
$$
 \log\sigma(y_j)=2(\sigma\lambda_j)(u),\qquad
 \exp(2\tau_i(u))=\frac{\det H'_i}{\det H_i}(\det g_i)^2.
 \tag{5}
$$
These identities follow from the real exponential of the self-adjoint logarithms. The algorithm never evaluates a logarithm.

## 5. A rational trace test using small sets of embeddings

Fix a positive constant $b$. For every list of at most $b$ field blocks, with repetitions allowed, form the tensor product over $\mathbb Q$ of the corresponding fields and decompose it into a product of fields. For each field factor $K$ write $\rho_a:F_{j_a}\to K$ for the embeddings of the listed factors. All data have polynomial length for fixed $b$. For example, a primitive element of the product algebra can be found by trying sums of the field generators with coefficients $1,t,t^2,\ldots$ for successive small integers $t$. A pair of distinct complex points agrees on the sum for at most $b-1$ values, because the generator tuples distinguish the points. A polynomial number of trials therefore gives a generator, detected by the rank of the power basis. Factor its squarefree minimal polynomial and use the Chinese remainder projections. Powers, basis changes and factorizations have polynomial bit size. All fields $K$ are totally real.

By rational elimination find a basis of the rational coefficient lists $(a_l)_l$ satisfying
$$
       \sum_l a_l\,\rho_l\lambda_{j_l}(v)\in\mathbb Q
                            \quad\text{for every } v\in\mathfrak p .
 \tag{6}
$$
Test on a rational basis of $\mathfrak p$, setting the coefficients off $1$ in a field basis to zero. Clear denominators separately in the basis lists. Retain each resulting **integer** list with the rational functional $\ell: \mathfrak p\to\mathbb Q$ it computes. The test is that each of $\tau_1,\tau_2,\tau_3$ belongs to the rational span of all retained functionals.

For a retained list construct the moving multiplier
$$
                       w_\ell=\prod_l \rho_l(y_{j_l})^{a_l}
                          \quad\text{in }K^\times.
$$
For every actual comparison with the given marks, this is a positive **rational** number. Indeed, applying any real embedding of $K$ and (5) gives the same logarithm $2\ell(u)$ by (6) and real linearity. All conjugates therefore agree. Attach a moving rational line by the inclusion $\mathbb Q\to K$ to record $w_\ell$. This adds no restriction to any comparison being considered.

When the test succeeds write $m_i\tau_i=\sum_\ell b_{i\ell}\ell$ with integers $m_i>0$ and $b_{i\ell}$. Require on the rational lines
$$
              \prod_\ell w_\ell^{b_{i\ell}}
                   =(\det H'_i/\det H_i)^{m_i}.
$$
By (5) this says precisely $|\det g_i|=1$. The positive signs from Section 2 finish the proof. Rational elimination gives exponents of polynomial bit length. Construct powers on **both** sides by multiplication chains, so numerical expansion of the powers is unnecessary. Every auxiliary condition extends a genuine special-linear comparison. Conversely the underlying maps of any solution of the single ordinary TI instance satisfy (1) and all three determinant conditions.

### Why bounded geometric trace dimension suffices

List the real functionals $\sigma\lambda_j$ separately for every embedding of every block. Their joint image on $\mathfrak p_{\mathbb R}$ is a subspace of a real coordinate space spanned by rational vectors. To see this directly, for any one $v\in\mathfrak p_{\mathbb R}$ simultaneously diagonalize $v_i,D_i$ in orthonormal bases, since they commute and are self-adjoint. The allowable diagonal entries of an operator in these bases satisfy the rational linear equations that the three entries sum to zero at each nonzero tensor coefficient, by (3). Every solution gives an element of $\mathfrak p_{\mathbb R}$. The block traces in these bases are sums of entries. Consequently the trace vector of $v$ lies in a subspace spanned by rational vectors contained in the joint image. Varying $v$ proves the assertion. No eigenbasis of $v$ needs to be computed.

If the image has dimension at most $b$, choose at most $b$ coordinate projections giving an injection on it. All other coordinate projections there are rational combinations of these, by the rational spanning property. Each $\tau_i$ is a sum of geometric coordinate projections. Thus it is a rational combination of the selected projections. The selected embeddings together give a map from the corresponding tensor product of fields into $\mathbb R$ factoring through one of the enumerated $K$. On every rational $v$ the combination equals the rational number $\tau_i(v)$ under this embedding of $K$, hence already in $K$. It satisfies (6), so the algorithm succeeds. If the traceless symmetric infinitesimal stabilizer is zero, the map $(\tau_1,\tau_2,\tau_3)$ on (3) is injective and $b=3$ suffices.

The test can also succeed with many more trace directions. When all spectral polynomials split over $\mathbb Q$, every individual trace already qualifies in (6) with $b=1$. In contrast, an arbitrary trace from a large field with freely varying independent real coordinates need not be available from any fixed number of embeddings. Neither balancing nor the logarithmic multiplicity condition alone guarantees success.

## 6. Additional ways to obtain the operators

A tuple of transported endomorphisms in Section 3 can be useful even when a particular contraction has large eigenspaces. Include the adjoints in the tuple. In each mode solve for one invertible simultaneous intertwiner $f_0$ between these tuples. This is ordinary [module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf), or a linear solve when the commutant is scalar. Failure excludes comparison. The adjoint equations imply $f_0^\dagger f_0$ belongs to the source commutant $C$. Every true comparison in this mode belongs to $f_0 C^\times$.

One may therefore take **any** rational self-adjoint source operator $D$ commuting with $C$ and set $D'=f_0 D f_0^{-1}$. The latter is self-adjoint since $D$ commutes with $f_0^\dagger f_0$. For scalar $C$ choose distinct rational entries in an orthogonal rational basis. More generally the self-adjoint elements of the center of $C$ form a commutative algebra, computed by linear equations. One may take an element separating all its joint eigenspaces. Indeed its members commute and are simultaneously diagonalizable over the reals. Use the power-coefficient search of Section 5 on any basis of this algebra, testing whether the powers span it. In this application the irreducible spectral factors may have high degree even when the multiplicities are small. These procedures are optional sufficient tests on raw inputs.

For clarity, the cited module algorithm counts arithmetic operations. One bit-complexity implementation over $\mathbb Q$ starts with a basis $B_j$ of the linear intertwiner space cleared to integer matrices of polynomial bit length. Try polynomially many small primes $p$ larger than the mode dimension $n$, skipping any where the reduced basis fails to be a basis of the reduced equations. The number skipped is bounded by the combined bit lengths of nonzero maximal minors of the cleared system and basis matrix, polynomial by Hadamard. If the determinant polynomial of $\sum t_j B_j$ is nonzero and all entries have absolute value at most $M$, then some nonzero coefficient has absolute value at most $n!(rM)^n$ where $r$ is the number of basis elements. That coefficient vanishes modulo at most $\log_2(n!(rM)^n)$ primes. Use more primes than these two bounds combined, with $r=0$ handled separately. Such primes can be listed by polynomial-time sieving by the prime number theorem. For at least one retained prime the determinant polynomial is nonzero and takes a nonzero value by $p>n$. Apply the module algorithm to the reduced tuples and express any resulting isomorphism in the reduced basis. Lift its coefficients to integers in the original basis to obtain an invertible rational intertwiner.

## 7. Example with noncompact stabilizer

Here is a family of **marked** inputs illustrating the trace test for arbitrary totally real fields. Let $F=\mathbb Q(\theta)$ be totally real of degree $d\ge5$. Use the trace scalar product on $F$ and let $R x=x-(2/d)\operatorname{Tr}(x)1$ be the orthogonal reflection reversing the constant line. In each mode take $F\oplus F$, with the operator multiplication by $\theta$ on both copies. Define
$$
 A(x,y,z)=\operatorname{Tr}\big((R x_0)(R y_0)(R z_0)
                  +x_0y_1z_1+x_1y_0z_1+x_1y_1z_0\big).
$$
In real embedding coordinates ordinary trace multiplication is the diagonal tensor, balanced with flattening Grams equal to identity. Each of the four displayed blocks has this same property by orthogonal invariance. In any flattening the two copies in a mode have disjoint supporting pairs of other copies, giving Gram matrix $2I$.

Every symmetric infinitesimal triple commuting with the marks acts independently on the two-dimensional spaces at each embedding. For three distinct embedding indices $i,j,k$, the tensor on that rectangle has only the $000$ entry, of value $4/d^2$ by expanding the reflection. The infinitesimal equation kills the off-diagonal terms at every embedding. It also says that the three $0$-coordinate diagonal values sum to zero whenever the indices are distinct. Varying one index at a time makes each such value constant within its mode. At a common embedding the $011,101,110$ equations force the differences between the $1$ and $0$ values to have pairwise sums zero, so all differences vanish. Thus the geometric trace dimension is two.

Now tensor this form with $(P,Q,S)\mapsto\operatorname{tr}(PQS)$ on $r$-by-$r$ rational matrices, $r\ge2$ fixed, using Frobenius scalar products. Extend each mark by the identity. The matrix tensor has flattening Grams $rI$, so balance is preserved. The marked multiplicity is $2r^2$. For any symmetric infinitesimal triple commuting with the new marks, take the partial trace over each matrix space divided by $r^2$. The resulting triple belongs to (3) for the original form. Indeed contract its infinitesimal equation in the matrix indices against the matrix tensor itself. Each term takes a partial trace with the same factor $r$ by the flattening identity. The geometric block traces before this operation are $r^2$ times the corresponding traces afterwards. Their image therefore still has dimension at most two. Yet $(P,Q,S)\mapsto(PU,U^{-1}Q,S)$ for $U\in\mathrm{SL}_r(\mathbb R)$ supplies noncompact special-linear stabilizers. This example requires neither a splitting tower for $F$ nor a discrete set of real comparisons.
