# Simultaneous splitting at the ternary selected-sum minimum

Let $P,Q,R$ be pairwise mutually unbiased ternary projective measurements on a nonzero finite-dimensional complex space. Thus $STS=S/3$ for projections from different measurements, in either order. Set
$$
 L=1+h,\qquad h>1,\qquad h^3-h=1/3.
$$

**Theorem.** If $\|P_i+Q_b+R_c\|\le L$ for all $i,b,c$, the three entire measurements split simultaneously as an orthogonal sum of triples of the following kinds.

* Ordinary mutually unbiased bases in complex dimension three.
* Mutually unbiased quaternionic bases in a common quaternionic structure in complex dimension six.

Consequently the exact minimum of generalized visibility under these hypotheses, over all finite dimensions, is the visibility of the [balanced six-dimensional triple](../PhysicalTernary/Symmetry.md) at $w=\omega=\exp(2\pi\mathrm i/3)$. In particular this class satisfies the [phase comparison bound](../TernaryPhaseOptimum/Root.md) with arbitrary parent measurements.

The [selected-sum theorem](../PhysicalTernary/Angles.md) identifies $L$ as the least possible maximum selected sum under pairwise unbiasedness. The [single-projection splitting](../TernaryIncidenceBounds/Splitting.md) gives summands for each $R_c$ separately. We prove compatibility of the decompositions. The argument uses both the geometry of the two remaining qutrit bases and the fact that there are exactly three outcomes. Neither pairwise unbiasedness nor the selected-sum hypothesis is imposed in the unrestricted [cube inequality](../TernaryIncidenceBounds/Cubes.md).

## 1. Coordinates for the individual summands

Use the orientation normal form of [the single-projection splitting](../TernaryIncidenceBounds/Splitting.md). The space is $\mathbb C^3\otimes(E\oplus F)$, with $P$ the coordinate measurement and $Q$ given on $E,F$ by the Fourier basis and its conjugate, respectively, tensored with identities. Write
$$
 h_{a,b}=3^{-1/2}(\omega^{a i^2+b i})_{i=0,1,2},\qquad a\in\{1,-1\},\quad b\in\mathbb Z/3 .
$$
For each $a$ this gives an orthonormal basis. Across the two bases the absolute overlaps are $1/\sqrt3$ by completing the square in the three-term sum. Indeed, across them the overlaps are a common nonzero constant times cube roots of unity for each ordering of the bases.

For every fixed $c$ there are orthonormal bases of $E,F$ partitioned into single vectors and matched pairs $\xi\in E,\nu\in F$. On a single vector in $E$, $R_c$ is the projection onto a ray $h_{a,b}$, and on a single vector in $F$ it is the conjugate of such a ray. On a matched pair the range of $R_c$ has isometry
$$
 \begin{pmatrix}U\otimes \xi\\ \bar U J\otimes \nu\end{pmatrix},
 \qquad
 J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
 U=[\,\sqrt r\,p\ \ \sqrt{1-r}\,q\,],\qquad 0<r<1 ,
 \tag{1}
$$
where $p,q$ are **distinct** vectors from the six displayed rays. Tensoring a matrix with a vector here attaches that vector to each column. We fix an order in each unordered pair, taking $p$ from the first basis if the bases differ.

To verify this description, use the proof of the single-projection splitting. Each paired quaternionic line gives (1) initially with general complex $U$ of size three by two, from the two complex coefficients of its quaternionic column. The diagonal entries of $UU^*$ are $1/3$. Its three entries
$$
 3(UU^*)_{i+1,i},\qquad i\in\mathbb Z/3 ,
$$
are precisely the diagonal-compression eigenvalues of $V,WV^*,W^*$ in that splitting. They sum to zero and each lies on the boundary of the triangle with vertices $1,\omega,\omega^2$. The same holds on an unpaired line with the matrix of its ray in place of $UU^*$, conjugated for the $F$ orientation.

The three rows of barycentric coordinates form a doubly stochastic matrix with a zero in each row. It is a convex combination of at most two permutations. Indeed, if one row is a vertex, only a two-by-two doubly stochastic block remains. Otherwise the zeros occur in distinct columns since a repeated zero would force a vertex. The row and column sums then give a mixture of the two permutation patterns avoiding the zeros. Each permutation assigns three different phases to the three consecutive entries. It is realized uniquely by a chirp $h_{a,b}$ since the exponent $2ai+a+b$ runs through all six affine permutations as $a,b$ vary. The diagonal and three consecutive entries determine the Hermitian matrix. Thus
$$
 UU^*=r pp^*+(1-r)qq^*
$$
or it is a single chirp projection. An unpaired ray must give the latter. In the latter case on a pair, a right unitary change puts $U$ into the form $[p\ 0]$, separating it into two single vectors. In the former case the same freedom gives the indicated form of $U$ in (1), since two matrices with equal products with their adjoints differ by a right unitary. This change preserves the form of the lower block up to a phase absorbed into $\nu$, by $\bar V J\det V=JV$ for a two-by-two unitary $V$.

## 2. Cross-label orthogonality

Take paired vectors for different labels $c,d$, using primes for $d$. Put
$$
 M=U^*U',\qquad z=\langle\xi,\xi'\rangle,\qquad w=\langle\nu,\nu'\rangle .
$$
As $R_c R_d=0$,
$$
 z M+w J^*\bar M J=0 .
$$
Two planes in $\mathbb C^3$ cannot be orthogonal, so $M\ne0$. If either $z$ or $w$ is nonzero then both are, with the same modulus by taking norms. Moreover $M$ must be a nonzero multiple of a unitary. Indeed $J^*\bar M J$ is the adjugate of $M^*$, so right multiplication by $M^*$ makes $MM^*$ scalar.

There are two possible kinds of pairs. In the first, $p,q$ are in the same basis and we call the remaining ray $k$ the omitted ray. In the second, $p,q$ are from different bases. The preceding test has the following consequences whenever the multiplicity vectors have nonzero overlap.

1. Two pairs of the first kind must have the same omitted ray. In the same basis, different omissions give a rank-one overlap. In different bases, row orthogonality of $M$ would require a positive linear combination of two cube roots of unity to vanish, impossible.
2. A pair of the first kind cannot overlap a pair of the second. The ray of the second pair from the first pair's basis gives a zero column or a column with just one nonzero entry. The other column has both entries nonzero.
3. Two pairs of the second kind must have $p\ne p'$ and $q\ne q'$. Indeed the off-diagonal entries of $M$ are nonzero. If just one diagonal entry vanishes, orthogonality fails. If neither vanishes, then $p=p'$ and $q=q'$, and the row inner product is a positive multiple of $p^*q$. With both diagonal entries zero, equality of the off-diagonal moduli also gives $r=r'$.
4. A single vector and a pair can have nonorthogonal multiplicity vectors in the same orientation only when the pair is of the first kind and the single ray is its omitted ray, using the conjugated convention on $F$. This follows by testing the single vector against both columns of (1).

These restrictions across labels, together with orthogonality of the multiplicity bases within each label, give a first common decomposition. In each orientation take the span over all labels of paired vectors of the first kind with a given omitted ray $k$. Do this separately for each $k$. Also take the span of paired vectors of the second kind. All these subspaces are mutually orthogonal within their orientation.

For clarity, at a fixed label $c$, the span for $k$ contains all paired multiplicity vectors for $k$ at $c$ and is contained in their span plus the space of single vectors at $c$ with ray $k$. Thus it is the orthogonal sum of the former space and a subspace of the latter. The span for the second kind is exactly the span of those vectors at $c$ alone. The leftover space consists only of single-vector sectors at each label, after choosing bases inside the single-ray spaces. Pairing the corresponding spans in $E$ and $F$ and taking the three coordinate copies therefore gives reducing subspaces for all three measurements. The leftover part splits into ordinary qutrit triples by [orientation reduction](../PhysicalTernary/Unbiased.md), since the third measurement preserves the orientations there.

## 3. A fixed omitted ray

Restrict to the sector for $k$, retaining $E,F$ for the restricted spaces. The other two rays are $p,q$ in the fixed order. Let $P_c'$ and $Q_c'$ denote the projections on the single-vector parts at $c$ of $E,F$, respectively. These each form a partition of the identity over $c$, by compressing $\sum_c R_c=I$ onto $k$ in $E$ and $\bar k$ in $F$.

By (1) the upper diagonal block of $R_c$ is
$$
 kk^*\otimes P_c'+pp^*\otimes A_c+qq^*\otimes(I-P_c'-A_c).
$$
Here $A_c$ vanishes on $P_c'$ and has eigenvalues $r$ strictly between zero and one on its complement. The lower diagonal block has the same form with conjugate rays, $Q_c'$ and $B_c$ in place of $P_c'$ and $A_c$. Its multiplicity eigenvalues are the same on matched vectors. The upper-right block is
$$
 (q p^{\mathsf T}-p q^{\mathsf T})\otimes C_c,
$$
where $C_c$ takes each paired $\nu$ to $\sqrt{r(1-r)}\,\xi$ and vanishes on $Q_c'$. In particular
$$
 C_c C_c^*=A_c(I-A_c),\qquad C_c^* C_c=B_c(I-B_c),\qquad A_c C_c=C_c B_c .
$$

The sums of $A_c,B_c,C_c$ over $c$ are $I,I,0$ respectively. Thus $A_c$ is block diagonal for the partition $(P_j')_j$. Indeed in a block from $P_j'$ to $P_i'$ with $i\ne j$ the two terms indexed $i,j$ vanish and only one term is left. The same argument applies to $B_c$ and to $C_c$ from the partition $(Q_j')_j$ to $(P_i')_i$.

Fix a common index $i$. On this part $R_i$ is a single ray in each orientation. For the other labels $c,d$ we have
$$
 A_d=I-A_c,\qquad B_d=I-B_c,\qquad C_d=-C_c.
$$
The restrictions of $C_c C_c^*$ and $C_c^* C_c$ are positive definite. Its polar unitary therefore matches orthonormal eigenbases of $B_c,A_c$ by the intertwining identity. Each matched pair reduces all three measurements. In that pair $R_c$ has exactly (1), $R_d$ has the complementary weights and the opposite sign on the lower row, and $R_i$ is the conjugate pair of single rays. These are quaternionic lines in the same structure as $P,Q$, proving the claimed splitting here.

## 4. Pairs from different bases

On the remaining paired sector, for each $c$ let $E_{c,p,q}$ denote the projection onto the span of the corresponding vectors $\xi$. Put
$$
 X_{c,p}=\sum_q E_{c,p,q},\qquad Y_{c,q}=\sum_p E_{c,p,q}.
$$
The arrays are three by three. Each row is a partition of the identity by projections. Each column has orthogonal entries by Section 2. The column sums are projections bounded by $I$ and add up to $3I$, so each is $I$.

The entries of each array separately commute. Indeed in any such array $T$, permute rows and columns to take $P'=T_{11}$ and $Q'=T_{22}$. Then $P'Q'T_{12}=0$ and $P'Q'T_{13}=P'(I-T_{21}-T_{23})T_{13}=0$, hence $P'Q'=P'Q'P'$. Entries sharing a row or column already commute.

In fact the two arrays commute **jointly**. Decompose by the first into joint eigenspaces indexed by permutations of the three columns, recording the selected column in each row. Between two different permutation spaces, at least two rows distinguish the permutations. In each such row $c$, $Y_{c,q}$ has zero block between the two spaces, since it commutes with every $X_{c,p}$ in that row. The remaining block for the same $q$ is zero as well, by the column sum. This proves joint commutation. In particular $E_{c,p,q}=X_{c,p}Y_{c,q}$ are simultaneously diagonalizable for all labels.

Choose a common orthonormal eigenbasis $(\xi_j)$ on $E$. Let $V_c: E\to F$ be the unitary matching the original basis vectors $\xi$ at $c$ to $\nu$ as in (1). We must also respect the weights $r$. On the original basis at $c$ let $D_c$ be the operator with eigenvalues $r$. By Section 2, eigenvectors of different $D_c,D_d$ are orthogonal if their eigenvalues differ, so all $D_c$ coincide by expanding in the respective bases. Their common value commutes with every $E_{c,p,q}$. Take the basis $(\xi_j)$ to diagonalize it too. Within a joint space of fixed $p,q,r$ at $c$ we may use any orthonormal basis and its image under $V_c$, since (1) has identical coefficients there. Thus $(\xi_j,V_c\xi_j)$ are valid pairings for each $c$.

For $c\ne d$ the vectors $V_c\xi_j,V_d\xi_j$ have inner product of modulus one by Section 2. They therefore span the same line. Using $\nu_j=V_0\xi_j$ for all labels changes only a phase on the lower row of (1), which does not change its quaternionic-line property. Explicitly, if that row has a factor $\lambda$ of modulus one, right multiplication of the two columns by a common scalar $\mu$ with $\mu^2=\bar\lambda$ restores the standard form. Hence every pair $\xi_j,\nu_j$ gives a simultaneous six-dimensional summand. This proves the theorem.

## 5. Visibility

Visibility of a direct sum is the minimum of the summand visibilities by compressing parents and, conversely, taking their direct sum. Every six-dimensional summand lies in the scope of the [quaternionic classification and rotation comparison](../TernaryPhaseOptimum/Rotation.md), so its visibility is at least that of the balanced triple at $w=\omega$. The ordinary three-dimensional summands have [visibility $L/3$](../PhysicalTernary/Unbiased.md), strictly above the balanced value by [the balanced witness](../PhysicalTernary/Symmetry.md). The balanced triple itself satisfies the hypotheses, giving attainment. This proves the exact class minimum without a dimension bound on the original inputs. $\square$
