# Orbit-by-orbit descent past irreducible Pfaffians

Let $k$ be a fixed finite field. Write a pencil comparison as
$$
M'(Cz)=P M(z)Q^t,
$$
with physical maps $P,Q,C^{-t}$. We give two ways to recover determinant characters from geometric projective configurations. The first has no nonvanishing or factorization hypothesis on a Pfaffian. The second allows arbitrary ranks by using one coefficient of a relative polynomial.

## A spanning criterion on the original pencil

Suppose the pencil is concise in all modes. Let a finite set of geometric projective label points be canonically determined under every transporter, given as Frobenius orbits with homogeneous coordinates in their respective fields of definition. Assume the points span the label space geometrically and the matrices at those points have rank at most $r$. The set may be redundant. Write $N$ for the combined explicit size, including the lists of conjugates.

**Theorem.** The full determinant coset is recoverable by ordinary tensor isomorphism decisions with $2^{O(r)}\operatorname{poly}(N)$ query size and work, and polynomially many queries. There is **no compositum-degree cost**. In particular the orbit lengths can have exponentially large least common multiple. The result also holds if the ranks are large but the induced filtrations below have steps of size at most $r$ after a chosen ordering.

For a point $z$ the column image of $M(z)$ is transported by $P$, and the column image of its transpose by $Q$. These images span their respective spaces by conciseness and the spanning hypothesis. For the action of $C$ use the original lines. Thus we have three spanning lists of marked geometric subspaces.

**Descent for a fixed permutation.** Prescribe the point matching. It must commute with Frobenius. Process source orbits one at a time, always using the corresponding target order. In each of the three spaces take cumulative sums of all subspaces in the processed orbits. They descend to $k$, since they are Frobenius stable. Explicitly the unique reduced row basis of a stable space is Frobenius fixed. To extend a rational sum by a new orbit of length $e$ do the calculation over $k_e=\mathbb F_{q^e}$, where $q=|k|$, then descend again. Only one such field is needed at a time.

Each successive **rational** quotient now splits into a flag over $k_e$ by adjoining the individual orbit members in order, modulo the earlier rational sum. Every jump is bounded by the dimension of the individual subspace. Transporters respecting the permutation match these flags. In rational quotient frames, the determinant of the quotient after extension is the original ground-field element, not its $e$th power. Compute it by multiplying the extension-field determinants on the small steps, with the fixed corrections from the two adapted frames. The output lies in $k$ and is linked directly to a ground-field line by inclusion. Taking its norm instead could lose signs when $e$ is even. Multiply the rational quotient determinants with the frame corrections for the rational filtration. This computes the full determinant.

**Ordinary queries.** A prescribed projective image over $k_e$ is imposed as a subspace inclusion in the extended label space. Realize that space by tensoring with the pointwise fixed $k$-space $k_e$. Thus the map is the scalar extension of the original map. Extension-linear subspaces, quotients and flags are linked by their inclusions and quotient maps. For each small step use the successive exterior products over $k_e$ up to its dimension, marking field actions by fixed operators. These bilinear products force the top line action. Their combined dimension on a step of size $j$ is at most $e2^j$. Multiplication arrows on field lines impose products of multipliers, and vector pins impose known constants. Thus the requested determinant values for a prescribed permutation cost only one augmented ordinary comparison. The original tensor constraint is retained.

For polynomial lists of arrows one may take a direct sum of vertices, encoding its projections and each list of linear operators by actions of fixed index spaces. A shift and first vector fix an index basis pointwise. Bilinear outputs can use separate copies tied back by identities and then a single direct-sum bilinear map. The resulting fixed signature reduces to ordinary tensor isomorphism by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135).

**Unknown permutation.** Using just partial point pins first find one realizable permutation by testing images of successive points. On the source self-comparison use the pointwise stabilizer chain on this finite list. For each prefix obtain one completed permutation for each feasible image of the next point. Their union generates the projected group, by successively correcting the next image. No linear lift has to be found. With full point pins find the determinant image over the identity permutation and one attainable determinant triple over each generator and the comparison permutation by trying the constant number of values. The generator triples together with the kernel image generate the entire stabilizer image. Translate by the comparison triple and invert the label determinant. For the bound on refined jumps, the source order is fixed and matching target orders are used only for permutations already known to lift.

This proof applies equally to a functorially attached matrix space. For example, on a tested mode take the alternating span
$$
\mathcal A_M=\langle M(z)B: \ M(y)B\text{ alternating for every }y\rangle .
$$
The induced map is congruence by $P$. A finite canonical list of geometric lines in this space whose matrix images span the tested mode suffices for its determinant alone. The lines need not span the alternating space. In this variant all three physical determinants can be requested jointly by supplying appropriate lists across modes. One may also use kernels in the dual and known intersections or sums, provided the resulting lists give the stated flags.

## A separation from bounded-factor and derivative-space tests

Take odd characteristic and $m\ge3$. Over the algebraic closure put
$$
b_i=e_i\wedge f_i\quad(1\le i\le m),\qquad
b_0=(\sum_i e_i)\wedge(\sum_i f_i)
$$
on a space of dimension $2m$ in the indicated basis. Use these $m+1$ alternating matrices as the independent slices of $M$. One may descend by any permutation of the $m$ paired indices, simultaneously on the nonzero-index labels, composed with ordinary Frobenius. On an orbit of length $e$ the rational coordinates are the successive conjugates of a free $k_e$ coordinate, so scalar extension gives exactly the displayed model. No frame or orbit structure is required as input.

The four-vectors $b_i\wedge b_j$ for distinct unordered pairs are linearly independent. For each $i>0$, a coordinate with the full pair $e_i,f_i$ and two further entries $e_j,f_l$ for distinct $i,j,l$ detects the coefficient of $b_0\wedge b_i$ alone. The remaining pair products have distinct supports. Consequently the coordinates of the exterior square of $\sum t_i b_i$ span all mixed quadrics $t_i t_j$ with $i\ne j$. Its rank-at-most-two locus is exactly the $m+1$ projective axes. These points span, and conciseness follows from the basic paired slices and their independence.

The scalar Pfaffian, up to sign, is
$$
p=\prod_{i=1}^m t_i+t_0\sum_{j=1}^m\prod_{i\ne j,\ i>0}t_i .
$$
Indeed the off-diagonal block in the two coordinate halves is a diagonal matrix plus $t_0$ times the all-ones matrix. The coefficient of $t_0$ is coprime to the constant term, giving absolute irreducibility by primitivity and linearity in $t_0$. Restricting to $t_0=0$ after differentiating in any subset of the other variables yields distinct complementary squarefree monomials. Hence the derivative span has dimension at least $2^m$.

Moreover the alternating right multipliers are just scalars. For each $b_i$, if $b_i B$ is alternating then its image lies in the two-plane of $b_i$, so $b_iB$ is a scalar multiple of $b_i$. For $i>0$ this forces the corresponding two rows of $B$ to be scalar identity rows with the same scalar. The condition for $b_0$ makes all these scalars equal. Thus the natural alternating span on this raw mode is exactly the displayed pencil. The irreducibility and derivative obstruction occur on the very space of the test.

**Recognition from the raw table.** First test whether the slice space is congruently alternating in the sense of admitting an invertible alternating right multiplier. On the family after independent changes of bases, the multiplier space is still a line generated by an invertible matrix, by the transformation law $B\mapsto Q^{-t}BP^t$. Thus simply take a nonzero element of this line and use the alternating pencil obtained by right multiplication. Its rank locus is unchanged. In any affine coordinate chart with defining linear form $\lambda=1$ in the hidden label coordinates, all mixed products vanish and $t_i=\lambda_i t_i^2$ in the coordinate algebra. Hence the algebra has dimension at most $m+1$ and is exactly the product of the geometric point fields over the base, since the surviving geometric axes give that many independent evaluations over the splitting field. More explicitly, omit the indices with $\lambda_i=0$, for which $t_i=0$ follows from the same relation.

This calculation is recoverable in the given coordinates. Modulo the dehomogenized quadrics every polynomial of degree at most two reduces to degree at most one by the displayed identities. The relations used are already linear combinations of the given quadrics and the chart equation. Choose such reductions by linear algebra. On the degree-at-most-one quotient by those relations, multiplication by each variable is now determined by reduction. In the hidden coordinates this gives exactly the product algebra just described, since its surviving $t_i$ are independent by evaluation. Thus the procedure is valid under arbitrary changes of frames. Split its cubing-fixed space in characteristic three, or its $q$-power-fixed space generally, by simultaneous eigenspaces of multiplication by a basis of that space. In the product of finite fields the fixed algebra is a product of copies of $k$, separating the factors. Each factor supplies its own field coordinates for the point. Retain only the chart of its first nonzero coordinate and include its conjugates. These are polynomial operations for fixed $k$. The first theorem therefore recovers all three determinants on this family deterministically. Choosing index cycles of distinct prime lengths permits superpolynomial compositum degree.

## A second criterion without small image ranks

Suppose a formal relative polynomial on a label space satisfies
$$
p'(sX)=\chi(g)p(X)
$$
for every transporter $g$ inducing $s$. Examples are the Pfaffian on $\mathcal A_M\otimes\operatorname{SymMat}_d$ for even tested side, with $\chi(g)=\det(P)^d$, and the determinant of a square pencil. Assume polynomial-time evaluation over extensions, polynomial total degree, formal nonvanishing, and canonical geometric projective points spanning the label space over a **common extension of polynomial degree**. Here no bound is imposed on the ranks at the points. When the points span $\mathcal A_M$, extend them to its tensor product with the symmetric matrices using a fixed basis in the second factor.

After fixing a realizable point permutation as above, choose a basis $v_i$ from the list and the matching target basis $w_i$. The induced map satisfies $sv_i=c_iw_i$. Let $a$ be the coefficient of any nonzero monomial $x^\alpha$ in $p(\sum_i x_i v_i)$ and $a'$ its counterpart in $p'(\sum_i x_i w_i)$. Then
$$
\chi(g)=(a'/a)\prod_i c_i^{\alpha_i}.
$$
The extension-line multipliers and the displayed product are imposed directly in ordinary queries. Thus one coefficient replaces factorization. The same permutation-chain argument recovers the whole character set for a fixed number of characters. A power coprime to $q-1$ can be inverted.


**Polynomial-time coefficient isolation.** Write $n$ for the number of variables and $D$ for a positive degree bound. Choose independent integer weights $w_i$ uniformly from $1,\ldots,L$. For any fixed coordinate $i$ condition on all other weights. The maximum weighted degree is the upper envelope of at most $D+1$ lines as a function of $w_i$, one per occurring exponent at that coordinate. Ties between distinct slopes at the maximum occur at at most $D$ values. If two different support vectors maximize, some coordinate has such a tie. The probability of nonuniqueness is therefore at most $nD/L$.

With a unique maximizer $\alpha$, specialize $x_i=t^{w_i}$ and interpolate the univariate polynomial of degree at most $DL$. Its leading coefficient is $a$, and its degree is $h=w\cdot\alpha$. For each coordinate $i$ repeat with weights $(D+1)w+e_i$. The maximizer is unchanged, so the new degree minus $(D+1)h$ is $\alpha_i$. The target specialization with the original weights gives $a'$ since a realizable matching has identical monomial support. Interpolation may use a larger extension of polynomial degree. Return coefficients to the original common field. All degrees are polynomial. Taking $L$ sufficiently large for the polynomial number of comparisons gives any prescribed inverse-polynomial error by a union bound. No expansion of the multivariate polynomial, derivatives or irreducible factors is needed.

This second criterion requires a polynomial common extension and a spanning projective configuration. The first criterion instead bounds subspace increments and processes extensions separately. Neither asserts that arbitrary alternating spaces carry such configurations.
