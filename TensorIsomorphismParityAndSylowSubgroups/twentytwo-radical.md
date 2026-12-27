# Combining subgroup growth with arbitrary radical layers

The [growth theorem](twentytwo-growth.md) uses a visible two-subgroup $D$ of the joint projected automorphism group $H$ on selected ternary vertices. Here we extend it to allow a large radical, prior algebraic restrictions, and no supplied basis of small orbits.

**Theorem.** Suppose $A$ is a known unital subalgebra of the product of the endomorphism rings on the selected vertices with $H\subseteq A^\times$. Write
$$
B=A\cap C_{\operatorname{End}(V)}(D),\qquad
B/J=\prod_i M_{a_i}(\mathbb F_{3^{e_i}}),\qquad
w=\max_i a_i e_i ,
$$
where $V$ is the sum of the selected vertices and $J$ is the radical of $B$. Use zero for the empty maximum. The Sylow growth and determinant image conclusions hold with work and query sizes $2^{O(w)}\operatorname{poly}(N)$ using ordinary TI. There is no restriction on $J$. For cross-comparison assume the hypotheses on both sides and an available linear subspace $A_{xy}=gA$ for some genuine projected comparison $g$ when the pair is positive. It need only be given as a space. The same bounds then give the entire affine sign space and actual selected matrices realizing any attainable sign vector. Here use the larger parameter of the two sides.

One may always take the whole product algebra, in which case $B$ is semisimple by the coprime action of $D$. For diagonal signs $w$ is exactly the largest repeated weight multiplicity on a vertex. For arbitrary $D$ the factor dimensions in the formula give the corresponding intrinsic bound. The case $D=1$ permits any available algebra restriction and yields full projected search for logarithmic $w$ even with nonunique maps.

For another source of $A$, take first matrix moments of fixed-degree comparison equations on the entire diagram, projected to the selected spaces. Include all error equations for the arrows, pins, both inverse products and ternary field equations with monomial multiples through the degree budget. Charge a whole tuple of equations its common template degree even if an individual coordinate happens to lose terms, so the allowed multipliers are unchanged under a change of bases. Take first moments of all linear functionals annihilating this space. On the source close the resulting space under multiplication and include the identity. Genuine automorphisms are present by evaluation. At any positive pair the cross first moments are the translate of the source first moments by a genuine comparison. Indeed the substitution by the comparison is linear on forward and inverse entries, carries arrow errors to linear combinations of errors and preserves the truncated field equations by ternary linearity. The inverse substitution gives equality. Multiplying the cross space on the right by $A$ and taking its span gives $gA$, since the source space contains the identity. The same procedure can use just the linear arrows. Moment spaces can overestimate the true group substantially.

## From matched corners to a linear coset

Use the sequence of $K$-invariant markings from the growth proof for $K\ge D$. It uses no small-domain hypothesis until the terminal operations. For self-comparison take $A_{xx}=A$. Suppose a feasible complete matching of all individual corners has been obtained by ordinary TI. Intersect $A_{xy}$ with the rational linear equations $u c=c' u$ for all these matches and call the resulting space $L$. For any genuine projected solution $h$ of this branch,
$$
L=h\big(A\cap C_{\operatorname{End}(V)}(K)\big),\qquad
\operatorname{span} LB=hB.
$$
Indeed $A_{xy}=hA$ since any two comparisons differ by an element of $H$. The matched corners span the image algebras of $K$, and commuting with each is equivalent to commuting with $K$. The intersection contains identity and lies in $B$. Thus the space $U=hB$ is computed by linear algebra without knowing $h$. Every genuine solution of the branch belongs to $hB^\times$.

The same calculation works for any prescribed branch of the action on the corners, once completed to individual matches. For the group fixing every corner one already has $U=B$. The following two operations replace all uses of the small-domain hypothesis.

## Finding an actual projected element in $U$

Let $J$ be given and express the left regular module of $B/J$ as a direct sum of simple left ideals of dimensions at most $w$. Include one copy per minimal left ideal in this direct decomposition. Left multiplication acts faithfully on the union of their vectors, of size at most $(\dim B)3^w$, since the union spans.

Compute $U J=hJ$ by linear span of products. Use matrices as tuples of ordered columns, with the ordinary comparison acting by left multiplication. This is implemented by copies of the selected spaces forced by identity maps. The subspaces $B,J$ can be marked against $U,UJ$ and the quotient maps forced by projections. Under a genuine current comparison $b$ these subspace marks hold automatically, since $b\in hB^\times$ and $J$ is an ideal.

For every member $v$ of a basis chosen inside the simple left ideals of $B/J$, try images in
$$
(U\tilde v+UJ)/UJ\ \subseteq\ U/UJ,
$$
where $\tilde v$ is any representative. This space has dimension at most $w$ by left translation from $(B/J)v$. A claimed image is a pair of vector pins in the quotients, available to ordinary TI. Retain any successful choice before proceeding. The completed map includes the image of the identity class. Choose a representative $r$ of that image in $U$. For an existential genuine solution $b$ of the current branch this gives $r-b\in UJ=bJ$. Hence $r$ is invertible and all surviving maps lie in $r(1+J)$.

For completeness one can search the final coset by the construction of *Removing an unknown congruence subgroup by ordinary tensor decisions*. Refine successive powers of $J$ by linear spaces one dimension at a time. Every intermediate space $I$ between $J^s$ and $J^{s+1}$ is a subalgebra since its products lie in $J^{s+1}$. For one such step $I\supset I'$ the three cosets of $1+I'$ inside $1+I$ use multiples of a complementary element. The test $b\in r(1+I)$ is implemented by mapping the affine matrix space $1+I$ onto $r+rI$ under left multiplication. Mark an affine space by the linear span of its elements with an appended constant coordinate one, using a pinned extra line. The mark forces the test by evaluating at identity, and conversely every tested unit carries the indicated spaces onto each other. Descent by feasible children ends at an actual projected matrix of the required branch. These marks leave all unselected vertices subject to the original conditions.

## The only order information needed in the kernel

At the last stabilizer of the growth proof let $C=C_H(K)$ be the kernel of the action on the corners. Its image $\bar C$ on $B/J$ by left multiplication is a permutation group on the small domain above. Its kernel is $C\cap(1+J)$ of odd order. By the point stabilizer procedure on the quotient vectors, with the preceding lift routine for completed choices, find generators of $\bar C$ with actual lifts in $C$. Compute its two-part on that domain.

The group $Z(K)$ lies centrally in $C$ and injects into $\bar C$. If the two-part of $|\bar C|$ is larger than $|Z(K)|$, take a Sylow two-subgroup of $\bar C$. It contains the central image of $Z(K)$. Lift its generators one by one to $C$ and raise each lift to the odd part of the ambient order. At least one resulting two-element is outside $K$, since a generator outside the central image remains outside it under an odd power. Test this by membership in $K$ on its faithful leaf-vector domain, rejecting a candidate immediately if it fails to preserve the domain. Adjoin such a two-element to $K$. Otherwise $Z(K)$ is Sylow in $C$. This is precisely the alternative required by the growth proof for the uniqueness of the Sylow subgroup of $CK$. All other lifts there, including the terminal adjustment of a normalizing comparison, are supplied by the preceding coset procedure. No full permutation representation of $C$ is required.

At the original cross-comparison after growth on both sides use the matched corners of the Sylow alignment proof. The calculation with $L$ applies to the source Sylow subgroup even if the simultaneous matching sends it to a different target Sylow subgroup than the one supplied. It gives one attainable projected comparison, and the computed source Sylow generators give all the changes of determinant signs. This proves the reduction.

## Explicit algebra operations

Here are details ensuring deterministic bounds. For background on the radical and splitting algorithms see [Rónyai, Computing the structure of finite algebras](https://www.sciencedirect.com/science/article/pii/S074771710880017X).

Use left multiplication $\lambda$ on the regular module of $B$ with $b=\dim B>0$. Over the algebraic closure let the multiplicities of its various simple constituents be $m_i$. Every simple factor occurs because the semisimple quotient is a quotient of the regular module. Scalar extension preserves the radical here since the radical stays nilpotent and the extended semisimple quotient is split semisimple by separability.

Start at $I_0=B$. For $s=0,1,\ldots$ with $3^s\le b$ keep in $I_s$ just those $u$ for which
$$
[z^{3^s}]\det(1+z\lambda(uv))=0
$$
for every basis element $v$ of $B$. The retained space is $I_{s+1}$. Inductively, after extension $I_s$ is the common kernel of the simple actions whose multiplicities are not divisible by $3^s$. Indeed for $u$ in this space only the other factors contribute to the determinant, by a composition series. For their representations $\rho_i$ the displayed coefficient is
$$
\left(\sum_{3^s\mid m_i} (m_i/3^s)
            \operatorname{tr}(\rho_i(u)\rho_i(v))\right)^{3^s}.
$$
Over $k$ the power fixes scalars, so this is a system of linear equations in $u$ computable by its values on basis pairs. Its scalar extension has the same kernels, since the power is injective and the trace expression before powering is bilinear and ternary-valued on the base field. The factors in the semisimple quotient vary independently and each matrix trace pairing is nondegenerate. Thus the next precisely excluded factors are those where $m_i/3^s$ is nonzero modulo three. At the end every factor has been excluded, leaving $J$.

Compute the center of $B/J$ by linear equations. The cubing-fixed algebra of the center splits it into field factors by simultaneous eigenspaces of multiplication with eigenvalues in $k$. Use the corresponding central idempotents to obtain the matrix factors, initially as abstract algebras $M_a(F)$ with $|F|=3^e$, $ae\le w$. The center and algebra dimensions give $e$ and $a$.

To split such a factor into simple left ideals, it suffices in a nontrivial matrix algebra to find a nonzero singular element. Here is one method requiring at most $3^{ae}$ field trials per factor or corner. Start with the central field $F$ and enlarge a subfield $L$ inside the algebra. In its centralizer take a basis element outside $L$ whenever possible. Its minimal polynomial over $L$ has degree at most $a/[L:F]$ by the natural module. A reducible minimal polynomial immediately yields a nonzero singular element by evaluating a proper nonconstant factor. In the irreducible case adjoin the element to $L$. Factor tests can simply enumerate monic polynomials of the bounded degrees within the stated cost. When the centralizer equals $L$, the natural module is a line over $L$, since its $L$-linear endomorphisms are precisely that centralizer. Hence $[L:F]=a$.

If $a>1$, solve $b_0 x=x^{|F|} b_0$ for $x$ in a field basis of $L/F$. On the existential natural line any nonzero solution is a scalar multiple of Frobenius, so a solution exists and some $u\in L^\times$ makes $1-u b_0$ singular and nonzero. Try all $u$ and test invertibility by the regular action. For the singular element $s$ obtained in either way, solve $sxs=s$ by linear equations. A solution exists by inverting on a complement of the kernel. Then $xs$ and $1-xs$ are nonzero complementary idempotents. Recurse in their corners until dimension one over the center. The resulting mutually orthogonal primitive idempotents $f$ sum to one and the left ideals $(B/J)f$ are the required regular decomposition. This proves the claimed cost without any hypothesis on a supplied splitting of the algebra.

The parameter measures the simple factors **after** intersecting with the commutant. If $H$ is trivial and the outer algebra remains a full matrix algebra on a growing vertex, this method still has exponential cost there.
