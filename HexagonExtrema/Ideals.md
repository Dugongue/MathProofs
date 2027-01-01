# The sixth secant of triples of five by five matrices

We answer the two questions in the closing discussion of [*Equal Border Ranks, Different Schemes*](https://hexagonmath.org/abs/2612.07014v1) for matrix side $5$ and threshold $6$. The annihilator is global, including the locus where every slice is singular. The generator statement holds globally, and at a general point of the fifth secant it gives the entire initial ideal.

## The result

Work over $\mathbb C$. Write $B_j$ for the reduced cone of ordinary border rank at most $j$ in the space of triples of $5\times5$ matrices. Write $C_j$ for the reduced border cactus cone, the closure of the union of spans of schemes of length at most $j$ on the Segre variety. On the subspace $W$ of symmetric triples write $S_j,Z_j$ for the corresponding reduced cones using summands $a\otimes v\otimes v$ and their projective variety. Put $R=\mathbb C[W]$. Define the exterior matrix and two ideals in $R$ by

$$
M=\begin{pmatrix}
0&C&-B\\
-C&0&A\\
B&-A&0
\end{pmatrix},
\qquad
P=\operatorname{Pf}_{12}(M|_W),\qquad
Q=\operatorname{Pf}_{14}(M|_W).
$$

Here $I_d$ denotes the ideal of all minors of size $d$, and $\operatorname{Pf}_d$ uses all principal Pfaffians of size $d$.

**Theorem.** The following equalities hold as homogeneous ideals.

$$
\begin{aligned}
 I(B_6)&=I(C_6)=I_{13}(M),\\
 I(S_6)&=I(Z_6)=Q,\qquad I(S_5)=P,\\
 I(B_6)|_W&=I(C_6)|_W=PQ .
\end{aligned}
$$

In particular the nilradical of the scheme-theoretic intersection is $Q/PQ$, its square is zero and its annihilator in $R$ is **exactly $P$**. In the intersection ring the annihilator is $P/PQ$.

At a general point of $B_5$, the initial ideal of $B_6$ for the maximal-ideal filtration in the ambient space is generated minimally by the **100 cubic minors of size three of a generic hollow matrix of side five**, with the remaining tangent coordinates free. Here hollow means that the diagonal is zero. Thus the order-three bound at this stratum gives generators of the full local ideal.

We prove these assertions using the commutator chart of [*Three Slices Suffice for Scheme Universality in Tensor Border Rank*](https://hexagonmath.org/abs/2612.07007v1) together with the exterior equations of the first paper. We include the chart argument, the dimension and boundary arguments, and the alternating-matrix identity needed for the product.

## 1. Exterior equations and dimensions of the secants

The matrix $M$ has rank at most two on a simple tensor. The same bound multiplied by the length holds on the span of any finite scheme on the Segre variety. Indeed, trivialize the projective coordinates over its finite algebra $D$ and write them as a three-vector $a$ and two five-vectors $u,v$ over $D$. A tensor in the span is obtained by applying a linear functional $D\to\mathbb C$ to the entries of $a\otimes u\otimes v$. Its exterior map first contracts with $v$, then applies the alternating three by three matrix of $a$ over $D$, then multiplies by $u$ and applies the functional entrywise. The middle map has rank two over each local factor of $D$, since some coordinate of $a$ is a unit there. Its image has complex dimension $2\dim D$. This proves

$$
B_6\subseteq C_6\subseteq V(I_{13}(M)),\qquad
S_6\subseteq Z_6\subseteq V(Q).
$$

On $W$, $M$ is alternating, so rank at most twelve is equivalent to vanishing of the indicated Pfaffians.

We first establish $\dim B_6=66$ and $\dim S_6=42$. These are upper bounds from the dimensions $11$ and $7$ of the two cones of summands. To prove equality it suffices to attain the bounds in the differential of addition.

Choose five distinct numbers $x_i$, set $a_i=(1,x_i,x_i^3)$ and take the first five summands to be $a_i\otimes e_i\otimes e_i$. In matrix notation each entry of a displacement $H$ is a three-vector. The differential from these terms fills the diagonal freely. In each off-diagonal position $ij$ it fills $\langle a_i,a_j\rangle$, independently for ordered pairs in the ordinary case and for unordered pairs in the symmetric case. The respective dimensions are $55$ and $35$. Quotient coordinates are

$$
\det(a_i,a_j,H_{ij})\quad (i\ne j),
$$

using just $i<j$ for the symmetric space.

Take the last summand to be $(0,0,1)\otimes\mathbf1\otimes\mathbf1$, with $\mathbf1$ the all-ones vector. Divide each quotient coordinate by $x_j-x_i$. Varying the last two factors gives the arrays $r_i+s_j$ of dimension nine in the ordinary case and $r_i+r_j$ of dimension five in the symmetric case. Indeed, the first kernel consists of opposite constants and the second is zero. Varying the first factor adds the two arrays

$$
x_i x_j(x_i+x_j),\qquad -(x_i^2+x_i x_j+x_j^2).
$$

These are independent modulo the additive arrays. For distinct $i,j,k,l$, take the difference $H_{ik}-H_{il}-H_{jk}+H_{jl}$ of scalar entries, extending symmetric arrays by symmetry. It vanishes for additive arrays. On the two displayed arrays, division by $(x_i-x_j)(x_k-x_l)$ gives $x_i+x_j+x_k+x_l$ and $-1$. Omitting different indices from the five changes the sum. This proves both dimension claims.

## 2. The ordinary determinantal scheme

When $A$ is invertible, left multiplication normalizes the slices to $(I,B',C')$. Block elimination on $M$ splits off an invertible block of size ten, leaving $[B',C']$ up to sign. In fact the lower two by two block of blocks is invertible and the Schur complement is the commutator up to sign. Thus on this chart the ideal is exactly $I_3([B',C'])$, by expansion of minors after the invertible row and column operations. We suppress the primes.

When $B$ has distinct eigenvalues, conjugate it to $\operatorname{diag}(\lambda_i)$. This change can be made locally after an étale extension by ordering the roots and choosing eigenvectors in charts. The entries of $[B,C]$ are then the independent coordinates $(\lambda_i-\lambda_j)C_{ij}$ off the diagonal, with zero diagonal. The diagonal of $C$ is free.

The variety of hollow matrices of rank at most two is irreducible of dimension eleven. Write a matrix as $UV^{\mathsf T}$ with $U,V$ of size $5\times2$. The hollow equations are the five independent row-pair equations $u_i\cdot v_i=0$, each an irreducible quadric in a separate four-space. The parameter space has dimension fifteen. The full-rank factor pairs form a nonempty open set, and their fibres are changes of basis by $\mathrm{GL}_2$. This proves the claim. The scheme of third minors in the hollow space is generically reduced. Indeed, the ordinary rank-at-most-two locus is smooth at rank two by elimination at a two by two pivot. At a factorization with all $v_i\ne0$ and both factors of rank two the differentials of the diagonal entries are independent on this locus, by varying the $u_i$ individually. Such pairs exist by taking $v_i$ in distinct directions and $u_i$ perpendicular and nonzero.

Consequently the open part of the exterior locus just described has dimension $25+25+5+11=66$ and is generically reduced. It is irreducible, since it is parametrized by the invertible slice, a change of basis, an ordered distinct spectrum, the diagonal of $C$ and the hollow rank locus.

### Repeated eigenvalues

Fix a Jordan type for $B$ with $p<5$ distinct eigenvalues and centralizer dimension $c$. The stratum has dimension $25-c+p$. The image of $\operatorname{ad}_B$ is the trace-orthogonal complement of the centralizer, and the kernel has dimension $c$.

For a rank-two matrix $UV^{\mathsf T}$ in this image the $p$ projections onto the generalized eigenspaces give $p$ equations

$$
\sum_{i\in E_j}u_i\cdot v_i=0,\qquad 1\le j\le p,
$$

in a Jordan basis, with $E_j$ the index set for each eigenvalue. They cut out an irreducible product of quadrics of dimension $20-p$. There is another independent equation $\operatorname{tr}(D UV^{\mathsf T})=0$ from a centralizer element outside the span of the projections. Indeed $c\ge5$, as is seen already by taking independent polynomials on each Jordan block. The map from $D$ to the bilinear polynomial is injective. Since the first equations generate a prime ideal and their degree-two part is just their span, the additional equation lowers dimension by at least one. Subtracting the four dimensions of the factorization fibre bounds the rank-two image by $15-p$. The rank-at-most-one part has dimension at most nine even without these conditions.

The dimension of the normalized pairs in this stratum is therefore at most

$$
(25-c+p)+c+(15-p)=40,
$$

strictly below the dimension $41$ for the distinct spectrum chart.

### Triples with no invertible slice in their span

If all three given matrices have rank at most three, their locus has codimension at least twelve. Otherwise one has rank four, say $A$. Fix it and normalize it to $\operatorname{diag}(I_4,0)$ by left and right operations. Write

$$
B=\begin{pmatrix}D&u\\v^{\mathsf T}&b\end{pmatrix}.
$$

Identical singularity of $A+tB$ forces $b=0$ and $v^{\mathsf T}D^j u=0$ for all $j\ge0$, by the Schur complement and expansion of $(I+tD)^{-1}$. Thus some $D$-invariant subspace of dimension $d$ contains $u$ and is killed by $v^{\mathsf T}$, namely the cyclic span of $u$. Allowing this subspace to vary bounds the dimension of such $B$ by

$$
d(4-d)+16-d(4-d)+d+(4-d)=20.
$$

The same bound holds independently for $C$. Together with the dimension $24$ of the rank-four matrices the total is at most $64$.

### Passing from the open chart to the global ideal

The rank condition is invariant under changes of the three slice coordinates by functoriality of the exterior map. Every irreducible component is stable under the connected group $\mathrm{GL}_3$, since the closure of the image of the group times a component is irreducible and contains that component. Thus any component with an invertible linear combination meets the chart $A$ invertible.

The preceding bounds give dimension $66$ for the determinantal locus in dimension $75$. Its codimension is the expected $(15-12)^2=9$. The generic determinantal Cohen–Macaulay theorem of Hochster and Eagon therefore gives a Cohen–Macaulay quotient here. Explicitly, the assignment of the entries of a generic matrix to the entries of $M$ is a linear section since the map of triples into matrices is injective. The dimension drop from the generic determinantal ring equals the number of independent linear equations of this section, so these form a regular sequence.

The quotient is consequently pure of dimension $66$ with no embedded primes. All components meet the distinct spectrum chart by the boundary bounds and the group action. That chart is irreducible and generically reduced, so the full ideal is prime. The dimension of $B_6$ from Section 1 proves $I(B_6)=I(C_6)=I_{13}(M)$.

### Local generators along the fifth secant

A general member of $B_5$ has an invertible first slice and distinct spectrum for the normalized second slice, as witnessed by diagonal triples. The exterior rank bound at threshold five forces the normalized commutator to be zero there. In the completed local ring the chart above therefore identifies the equations with the homogeneous third minors in twenty independent hollow coordinates centered at zero. All other coordinates are free. The completion uses a chosen ordering of the distinct eigenvalues, which lifts uniquely from the chosen residue ordering, and eigenvectors normalized in charts.

The associated graded ideal is the same homogeneous ideal in the corresponding tangent coordinates. Each minor is nonzero, since one can match three row labels to three column labels avoiding the diagonal. Each row has at least two available columns and the three rows together see all three columns, which proves the matching assertion. Different choices of the two sets have different row and column multidegrees. Hence all $\binom53^2=100$ generators are linearly independent cubics and minimal. Completion preserves the associated graded ring and the minimal number of generators.

## 3. Symmetric triples

On the invertible chart normalize $A$ to $I$ by congruence. Congruence elimination of the alternating exterior matrix gives an invertible alternating block of size ten and the skew matrix $[B,C]$ up to sign. The ideal $Q$ on this chart is the ideal of its Pfaffians of size four. Indeed, principal Pfaffians transform by the corresponding exterior power under congruence. In the split matrix the full leading block contributes a unit, and complementary Pfaffians of larger size vanish since the complementary block has size five.

A symmetric matrix $B$ with distinct eigenvalues is orthogonally diagonalizable over $\mathbb C$, since the eigenlines are mutually orthogonal and the pairing is nondegenerate. In that basis the commutator has independent skew entries above the diagonal. Its rank-at-most-two locus is the irreducible cone of decomposable bivectors of dimension seven, smooth away from zero with the displayed equations. For example, at a nonzero entry one can split off an invertible alternating block of size two, leaving three independent entries forced to vanish by the four-index Pfaffians. The open locus of triples has dimension $15+15+5+7=42$ and is generically reduced. These changes of basis can be made locally in the étale topology by choosing normalized orthogonal bases and square roots of units.

This locus is irreducible. One may use a general invertible congruence to take $(I,\operatorname{diag}(\lambda_i),C)$ to all such triples, with $C$ parametrized by its diagonal and the skew commutator. All parameter spaces in this description are irreducible.

For the remaining Jordan types of $B$, let $p<5$ be the number of different eigenvalues and $e$ the dimension of the skew-symmetric centralizer. For fixed Jordan form the symmetric representatives form a single orthogonal orbit. Indeed if $B'=SBS^{-1}$ is symmetric, $S^{\mathsf T}S$ commutes with $B$. Its invertible square root $D$ can be chosen polynomial in $S^{\mathsf T}S$ by taking truncated Taylor expansions at the nonzero eigenvalues and using the Chinese remainder theorem. Then $D$ is symmetric, commutes with $B$, and $SD^{-1}$ is orthogonal and gives the same conjugation. The stratum has dimension at most $10-e+p$.

The commutator map from symmetric to skew matrices has image of dimension $10-e$. Under the trace pairing its transpose on skew matrices is, up to sign, commutation with $B$ into symmetric matrices. Its kernel on the symmetric source thus has dimension $5+e$. Allowing any skew target of rank at most two bounds the dimension of the normalized pairs by

$$
(10-e+p)+(5+e)+7=22+p\le26,
$$

strictly below $27$. The locus of triples with only singular linear combinations has codimension at least four. Indeed, the product of the three singular symmetric matrix hypersurfaces is irreducible of codimension three, and $\det(A+B)=0$ imposes another nontrivial equation there. The irreducibility follows by taking the closure of the rank-four congruence orbit, and two singular diagonal matrices can have invertible sum.

These bounds and the same connected slice action give codimension three for $Q$, the ideal of submaximal Pfaffians of an odd alternating matrix. The [Buchsbaum–Eisenbud grade-three Pfaffian theorem](https://doi.org/10.2307/2373926) makes the quotient Cohen–Macaulay. The open chart and the bounds again give a prime ideal. By Section 1 this proves $Q=I(S_6)=I(Z_6)$.

For $P$ we apply [Cartwright, Erman and Oeding, Theorem 1.1](https://arxiv.org/pdf/1009.1199#page=1) at threshold five. Their other generators are minors of size six of the horizontal concatenation, which has only five rows. Thus $P=I(S_5)$ is prime.

## 4. An alternating-matrix identity

For every alternating matrix $D$ of size fifteen over a complex algebra we have

$$
I_{13}(D)=\operatorname{Pf}_{14}(D)\operatorname{Pf}_{12}(D).
$$

We prove the identity first for a generic alternating matrix, regarded as a two-form $\omega$ on a fifteen-dimensional vector space $E$. Fix a volume form. Via contraction with the volume form, let $p\in E$ and $q\in\bigwedge^3 E$ correspond to $\omega^7/7!$ and $\omega^6/6!$, respectively. Their entries are the signed complementary Pfaffians. We have $p\wedge q=0$. Indeed, in a basis putting a rank-fourteen form in alternating normal form, $p$ is along the last basis vector and every term of $q$ contains that vector. In smaller rank $p=0$.

Transport the thirteenth compound of $D$ by the volume identification $\bigwedge^{13}E\simeq\bigwedge^2 E^*$. It gives an alternating bilinear form $L$ on $\bigwedge^2 E^*$ with entries the signed complementary minors, since transposition of an odd minor of a skew matrix changes its sign.

For covectors $x,y,z$, the expressions

$$
L(x\wedge y,x\wedge z)
\quad\text{and}\quad
p(x)q(x,y,z)
$$

agree up to sign, writing multivectors as forms on the dual space. To see this, extend independent $x,y,z$ to a dual basis compatible with the volume. Both deleted index pairs contain the index of $x$. Inside the alternating matrix of size fourteen obtained by deleting that index, the remaining minor is a cofactor. Such a cofactor is, up to sign, the Pfaffian of the matrix times the Pfaffian deleting the two remaining indices. This follows by differentiating $\det D'=\operatorname{Pf}(D')^2$ in an independent skew entry of a generic alternating matrix $D'$ of size fourteen. The two cofactor terms coincide after signs, and the Pfaffian derivative is the smaller signed Pfaffian. Dependent $x,y,z$ give zero in both expressions.

It remains to verify that these shared-index expressions span both spaces of polynomials.

* Modulo the span of the shared-index minors, $L(x\wedge y,z\wedge w)$ is alternating in $x,z$ by polarization. It is already alternating in each pair. Thus it is fully alternating in the four arguments. Exchanging the two pairs must preserve it, but $L$ is skew under this exchange, so it vanishes in the quotient.
* Modulo the span of the shared-index products, $p(x)q(y,z,w)$ is alternating in $x,y$ by polarization. It is already alternating in the last three variables. Its full alternation is zero by $p\wedge q=0$, so again it vanishes in the quotient.

This proves equality of the spans, hence of the ideals. Polynomial substitution proves the assertion for the given $D$. Applying it to $M|_W$ proves the full product formula.

## 5. The annihilator

The Pfaffian expansion gives $Q\subseteq P$. Since $Q$ is prime, the nilradical is $Q/PQ$, and $Q^2\subseteq PQ$ makes it square-zero. Clearly $P$ annihilates it.

To prove the reverse inclusion, work at a general point of $S_5$. Here $A$ is invertible, the normalized $B$ has distinct eigenvalues and $[B,C]=0$ in the congruence chart. These assertions hold on a nonempty open set by diagonal examples and the exterior rank bound at threshold five. By the same block elimination $P$ becomes the ideal of the ten skew entries, and $Q$ the ideal of the four-index Pfaffians in these independent coordinates. Some member of $Q$ has order exactly two, while every member of $PQ$ has order at least three. An element annihilating $Q/PQ$ cannot be a unit there. It therefore vanishes on a dense open subset of $S_5$ and belongs to $P=I(S_5)$. This gives the asserted global annihilator.
