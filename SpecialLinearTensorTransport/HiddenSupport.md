# Detecting hidden matrix supports inside larger tensor slices

Work over a fixed finite field $k=\mathbb F_q$. View the tensor as a matrix pencil
$$
 A:Z\longrightarrow\operatorname{Hom}(Y,X),
 \qquad h A(z)=A'(fz)g .
$$
We seek all simultaneous determinants of $(h,g,f)$. Remove the kernel of $A$, restoring basis changes and giving the third determinant complete freedom if that kernel was nonzero. Thus $Z$ identifies with the matrix space $M=A(Z)$. The label map is then determined by $P\mapsto hPg^{-1}$.

Here is a raw-input test on $M$. Formally compute the span $\mathcal Q\subseteq S^2 M^*$ of its $2$-by-$2$ minors as quadratic forms. Compute
$$
 D=\{\lambda\in M^*:\lambda M^*\subseteq\mathcal Q\}^{\perp}\subseteq M.
$$
Both constructions are equivariant by the minor expansion under row and column changes. Test whether $D$ is a **coordinate subspace**, meaning that in some row and column bases it is spanned by individual matrix units. The bases are unknown, and different bases are allowed on the two sides. Its support is thus a bipartite graph. Merge all row vertices with identical neighborhoods into a single class and do the same separately on the column side. Let $b$ be the smaller of the two maximum class sizes, and $s=\dim M-\dim D$. Assume both row and column dimensions positive, since zero cases are immediate.

**Theorem.** When the coordinate test succeeds, all simultaneous determinant triples reduce deterministically to ordinary TI in time
$$
 q^{O(\min(b,s))}\operatorname{poly}(N),
$$
where $N$ is the dense input length. The coordinate test and the construction of the classes are deterministic polynomial time without an oracle. In particular the algorithm succeeds in polynomial time if either parameter is logarithmic. Section 5 gives a family with $s$ quadratic in the row dimension, linear analytic rank for both the tensor and its matrix-space complement, and only scalar infinitesimal symmetries.

This is a sufficient class for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The theorem also works for **any** subspace $D\subseteq M$ computable and transported by all comparisons, whenever it passes the same coordinate test. No assertion is made that arbitrary high-rank tensors have suitable subspaces.

## 1. Recovering a coordinate presentation

Compute the two unital algebras
$$
 L=\{a\in\operatorname{End}X:aD\subseteq D\},\qquad
 R=\{b\in\operatorname{End}Y:Db\subseteq D\}.
$$
Take ordinary multiplication in both. In a coordinate presentation with row neighborhoods $N_i$, the entry $a_{ij}$ is allowed exactly when $N_j\subseteq N_i$. This follows by applying $a$ to each allowed matrix unit. The corresponding column criterion has the reverse inclusion for the right action. Hence in each case the algebra has full diagonal blocks indexed by classes of identical neighborhoods. Entries for strict inclusions form the radical since they are nilpotent as an ideal and the quotient is a product of full matrix algebras over $k$. Each simple column module occurs exactly once in the corresponding natural space.

This gives a constructive test. For each algebra $B=L,R$ compute the radical $J$ and the matrix factors of $B/J$ by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Require every factor field to be $k$. Lift the entire set of diagonal matrix units in all factors to a complete set of orthogonal idempotents. For one lift iterate $x\mapsto 3x^2-2x^3$ on an arbitrary preimage to square the ideal of the idempotency error. Continue in the complementary corner, using the remaining identity for the last lift. This works by nilpotence and reduction of the corner onto the corresponding quotient corner. Require the rank of every lifted idempotent on the natural space to be one.

These conditions are necessary in a coordinate presentation. Indeed a lift has the same total rank as the sum of its ranks on the radical layers of the natural space by the direct splitting into kernel and image. The simple multiplicities can equally be read in the triangular class filtration just described. They are also sufficient. Use bases of the idempotent images. The products $e D f$ for the rank-one idempotents on the two sides belong to $D$ and isolate individual entries in the resulting bases. Thus $D$ is coordinate. Recompute its support there. The sums of the diagonal idempotents within one factor give the class projections. To see the correspondence, the just-proved coordinate description identifies the semisimple quotient with the product on the neighborhood classes, so its central factors index exactly those classes.

## 2. Prescribing class permutations

A comparison induces isomorphisms of $L,R$ by conjugation. In particular it permutes their simple factors. Prescribe these permutations one factor at a time by ordinary TI queries. Include the conjugation equations as the intertwining of the algebra actions on the natural spaces, with arrows onto the quotient algebras and marks for the central idempotents. All marks are transported by actual comparisons satisfying the pins. The diagram conversion of [Operators, Section 3](Operators.md) permits polynomial lists of such maps and marks over the same field, retaining the original tensor.

For fixed feasible permutations let $h_0,g_0$ map the source classes onto the designated target classes in the recovered bases, by arbitrary coordinate bijections within each class. Then
$$
 h_0 D g_0^{-1}=D',\qquad
 h\in h_0 L^\times,\qquad g\in g_0 R^\times
$$
for every comparison with these permutations. Indeed on the row side let $p_i$ be the source class projections and $p'_i$ their permuted counterparts. The idempotents $h p_i h^{-1}$ lie in $L'$ and agree with $p'_i$ modulo its radical. Therefore
$$
 u=\sum_i p'_i h p_i h^{-1}
$$
belongs to $1+\operatorname{rad}L'$ and $uh$ maps the classes exactly. The same holds on the columns. Multiplying on either side by units of the corresponding algebras preserves $D'$. Since arbitrary invertible within-class changes also belong to these units, the asserted coordinate bijections take $D$ to $D'$. They conjugate $L,R$ to $L',R'$, proving the two coset inclusions. Conversely members of the two cosets transport $D$ with the prescribed permutations, though transporting $M$ remains a separate condition.

## 3. Finishing the comparison

First suppose $b\le s$. Use the side with the smaller maximum class. Order its classes in a linear extension making the corresponding algebra upper block triangular, and use the permuted order on the target. All initial block subspaces are therefore transported. On each diagonal quotient prescribe images of basis vectors one at a time with at most $q^b$ choices via ordinary TI. After the diagonal maps are prescribed, choose target bases accordingly. Every allowed full map on that side is upper unitriangular. Prescribe each column by enlarging its known image one coordinate at a time, first modulo the first $j-2$ vectors for column $j$, then modulo the first $j-3$, down to its entire image. Use quotient projections and vector pins. Each initial coordinate subspace is transported and each step has at most $q$ choices.

After fixing that entire map, the remaining two comparison equations are simultaneous matrix intertwining, using dual coordinates if necessary. Compute the determinant set by [Classical, Section 6](Classical.md). There are no residual constraints from the other class permutation: in this branch prescribe **only** the class permutation on the side being fixed. The single-side coset assertion used above still holds, by the same argument using any actual feasible permutation on the other side. The class permutation on the fixed side is forced by its full specified map.

Now suppose $s<b$. Prescribe both permutations and the map $M/D\to M'/D'$ by successive basis images with at most $q^s$ choices each. The latter conditions use the label mode identified with $M$. For one feasible full prescription choose lifts $P_1,\ldots,P_s$ of the source quotient basis and $P'_i$ of their prescribed images. Write $h=h_0 a,\ g=g_0 b_1$ and $\widetilde P'_i=h_0^{-1} P'_i g_0$. The exact remaining conditions are
$$
 a\in L^\times,\qquad b_1\in R^\times,\qquad
 aP_i-\widetilde P'_i b_1\in D \quad(1\le i\le s).
$$
Indeed right multiplication by $b_1$ preserves $D$. These equations ensure that the induced map of matrix spaces is the required label comparison.

Allow arbitrary $a\in L,\ b_1\in R$ in the displayed linear system and call its solution space $P$. The self system using $P_i$ instead of $\widetilde P'_i$ defines an algebra $B\subseteq L\times R$ under componentwise composition, since both algebras preserve $D$ on their respective sides. By feasibility, $P=vB$ as right module for an unknown invertible solution $v$, since multiplying on the left by $v^{-1}$ converts the cross system to the self system. Find a right generator $v_0$ by the regular-module algorithm of [Pinned, Section 4](Pinned.md). Every such generator is invertible and the solutions are $v_0 B^\times$. An element of $B$ invertible on both natural spaces has its inverse in $B$ by Cayley–Hamilton.

Compute one triple from $v_0$, including $h_0,g_0$ and the induced actual label map in the input bases. For the source variations in $B^\times$ the first two determinants come from the natural representations. The label determinant is the determinant of left multiplication on $D$ divided by that of right multiplication there, since the quotient is fixed. Right multiplication is an opposite representation, so use its transpose to form an ordinary representation with the same determinant. In each of these four representations the determinant on a unit is a product of field norms of determinants on the simple matrix factors, with exponents the multiplicities of their simple modules on all radical layers. This follows by taking determinants along that filtration as in Pinned. Each norm coordinate varies independently over $k^\times$, since units lift modulo the radical and finite-field norms are onto. Thus the full triple set follows by closing the corresponding subgroups in $(k^\times)^3$.

In both branches use the source stabilizer chain along identity pins. For each feasible next image subject to preceding identity pins, complete one feasible full prescription greedily by TI. Use one attained determinant from that completion. The corresponding elements and the next stabilizer generate the preceding stabilizer by coset decomposition. At the end include all determinant triples from the terminal identity prescription. A single completed cross comparison, if feasible, translates this subgroup to the answer. This uses $q^{O(\min(b,s))}\operatorname{poly}(N)$ total time and queries. Ordinary nonisomorphism may be rejected at the outset.

## 4. Recovering a support under arbitrary dense perturbations

Here are sufficient conditions for the minors to recover a desired coordinate subspace $D_0$ inside $M$. Work only for the proof in coordinates displaying its support. Write $M=D_0\oplus E$ with $E$ zero on the allowed entries, subtracting elements of $D_0$ to achieve this. Put $s_0=\dim E$. A rectangle of rows and columns is clean if it contains no allowed position.

Suppose there is a clean rectangle on which every nonzero rational matrix from $E$ has rank at least $2s_0$. Suppose also that for each allowed position $(i,j)$, deleting from this rectangle every row adjacent to $j$ and every column adjacent to $i$ leaves an injective restriction on $E$. For instance the second condition holds if the minimum rank strictly exceeds the sum of the maximum row and column degrees. Then $D=D_0$ for the raw test above. The case $s_0=0$ is immediate.

Indeed on the clean rectangle write $P$ for a generic matrix of $E$. There exist two column arguments $x,y$ such that the images of a basis of $E$ on $x$ and $y$ form $2s_0$ independent vectors. Choose $x$ uniformly. A nonzero matrix kills it with probability at most $q^{-2s_0}$, so a union bound allows $x$ giving independence. Next choose $y$ uniformly and avoid the event that a nonzero matrix sends it into the preceding span of dimension $s_0$. Each bad probability is at most $q^{-s_0}$ and there are $q^{s_0}-1$ nonzero matrices. This proves existence. In corresponding row coordinates $Px,Py$ exhibit two disjoint copies of the coordinate vector of $E$. Their two-row minors therefore span every quadratic monomial on $E$. They are linear combinations of the original minors by bilinearity.

Now for an allowed position $(i,j)$ take a two-row minor using it and an entry of the smaller rectangle from the second condition. The two cross entries are forbidden. After subtracting pure quadratic terms on $E$ this gives the product of the $(i,j)$ coordinate with that entry of $E$. The latter entries span $E^*$ by injectivity. Thus every functional vanishing on $D_0$, multiplied by any linear functional, belongs to $\mathcal Q$. Conversely every minor vanishes on each allowed matrix unit. If $\lambda M^*\subseteq\mathcal Q$, then $\lambda^2$ vanishes on each such unit, hence $\lambda$ vanishes on $D_0$. This proves $D=D_0$.

### A distance condition for the diagonal

Suppose $M$ contains the full diagonal subspace $D_0$ in unknown bases of equal sizes. Assume each nonzero class in $M/D_0$ has minimum matrix rank in its coset at least
$$
 500(s_0+1)\log(2q),\qquad s_0=\dim M/D_0,
$$
using natural logarithms. This suffices for the preceding test. The large constant is for an elementary proof. Neither the distance nor the hidden bases need be computed.

For a representative $P$ let $r$ be its largest rank on a rectangle of disjoint row and column indices. Choose a nonsingular submatrix $P_{I,J}$ of that size there. Off the indices $I\cup J$, all off-diagonal entries of $P$ agree with those of
$$
 P_{*,J}(P_{I,J})^{-1}P_{I,*}.
$$
Indeed any disagreement at distinct indices would give a larger disjoint minor by a Schur complement. After subtracting a diagonal matrix the discrepancy is supported in the $2r$ rows or $2r$ columns of $I\cup J$, of rank at most $4r$. Thus distance to the diagonal is at most $5r$, including the trivial case $r=0$.

Assign every index independently and uniformly to rows or columns to form one clean rectangle. For each nonzero representative in $E$ the selected rectangle retains rank at least $r/16$ except with probability at most $2\exp(-r/40)$. In the chosen witness minor at least $r/4$ rows are retained except with probability $\exp(-r/10)$. Conditional on those rows, choose a matching number of linearly independent columns, whose assignments are still independent since $I,J$ are disjoint. At least a quarter of these survive except with probability at most $\exp(-r/40)$. The elementary bound for $a$ fair coin tosses follows by taking the expectation of $2^{-X}$ for the number $X$ of successes. The probability of $X<a/4$ is at most $(2^{1/4}3/4)^a<\exp(-a/10)$.

Here $r\ge100(s_0+1)\log(2q)$. A union bound over $q^{s_0}-1$ matrices gives a single clean rectangle meeting both preceding conditions, since $r/16>2s_0+2$. This is an existence argument for correctness of the deterministic raw test. It allows linearly many extra dimensions, for example by using multiplication by elements from a subspace of a large extension field in one off-diagonal square block and zero elsewhere. Every nonzero such block has full rank, unchanged by subtracting diagonal matrices on that rectangle.

## 5. Large perturbations of low minimum rank

For $q>2$ let $n=4t$ with $t\ge1$. In $n$-by-$n$ matrices take all diagonal matrices together with the following family on four successive row and column blocks of size $t$. Use a free $t$-by-$t$ matrix $P$. Occupy the eight block positions $(i,i+1)$ and $(i,i+2)$ modulo four. At $(1,2)$ place $P$, and at all other occupied block positions place $L(P)$ for a fixed invertible linear operator on $t$-by-$t$ matrices with **every entry nonzero** in matrix-unit coordinates. For instance take the matrix of all ones and change every diagonal entry after the first to the same scalar different from zero and one. Subtracting the first row from the others verifies invertibility.

The pure quadratic terms on the free parameter are all in the span of the minors. Indeed take one entry of block $(1,2)$ and one of block $(3,4)$. The cross blocks $(1,4)$ and $(3,2)$ vanish. Thus the minors give all products of an entry of $P$ and one of $L(P)$, spanning the quadrics on $P$. For each individual diagonal position choose whichever of these two blocks avoids its index on both sides. Its entries give every linear functional on $P$. The cross entries in these minors cannot contain diagonal terms. Subtracting pure quadrics gives all products of that diagonal coordinate with the parameter coordinates. As in Section 4, the raw test recovers exactly the diagonal. Here $b=1$ and $s=t^2$. In particular recovery need not satisfy the sufficient minimum-rank bound of Section 4.

All infinitesimal symmetries of the full tensor are scalar. The recovery of the diagonal by linear maps on formal quadrics persists over dual numbers by base extension. Therefore an infinitesimal pair $a,b_1$ on the row and column spaces must satisfy $aD-Db_1\subseteq D$ in the sense that $aP_0-P_0 b_1$ is diagonal for each diagonal matrix $P_0$. Testing matrix units forces both operators diagonal. Write their entries as $\alpha_i,\beta_j$. The variation of the free parameter on the first occupied block is entrywise multiplication by $\alpha_i-\beta_j$ there. Its action on each of the other occupied blocks must intertwine through $L$. Since every entry of $L$ is nonzero, all these differences agree on all occupied positions. Their bipartite graph is connected because successive row blocks share a column block and every block edge is complete. Thus all $\alpha_i$ agree and all $\beta_j$ agree. The induced label variation is then scalar too.

Finally the analytic rank is linear in $n$. For uniform $y\in k^n$ the image $M y$ has dimension at least the number of nonzero coordinates of $y$, by the diagonal subspace. Thus for independent uniform $P_0\in M$,
$$
 \Pr[P_0 y=0]\le (2/q-1/q^2)^n.
$$
The matrix-space complement for the coordinate pairing contains the full block $(1,4)$, so its analogous probability is at most $2q^{-t}$ by conditioning on the fourth block of $y$. Taking negative base-$q$ logarithms proves the two lower bounds. Each rank is at most $n$ by the event $y=0$. Neither small global analytic rank nor nontrivial projected infinitesimal symmetries are needed in this example.
