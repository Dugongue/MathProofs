# An arbitrary source degenerating to a product of shared labels

Let $I$ be a finite nonempty set of sites. Work over $\mathbb C$ with nonzero finite dimensional tensors. Products $\boxtimes$ group registers at each site. For $e\subseteq I$ of size at least two let

$$
 \Delta_e(r)=\sum_{a=1}^r\bigotimes_{i\in e}u_a^{(i)},\qquad
 G=\mathop{\boxtimes}_{e}\Delta_e(r_e).
$$

Here $u_a$ are coordinate vectors and outside an edge the register is one dimensional. A missing edge has size parameter one. The natural local dimensions are $d_i=\prod_{e\ni i}r_e$. Parallel labels combine by multiplying their sizes. Call a two-site label a wire.

Write $X\leadsto Y$ when $[Y]$ lies in the closure of the projective local general linear orbit of $[X]$. This is equivalent to affine degeneration to the nonzero tensor $Y$, since scaling is available. The Euclidean and Zariski closures agree for complex algebraic orbits by constructibility.

**Theorem 1.** For every tensor $X$ of the natural format of $G$ and every nonzero tensor $C$ on the same sites, of any finite format,

$$
 X\boxtimes C\leadsto G\boxtimes C
 \quad\Longleftrightarrow\quad X\leadsto G .
$$

There is no stability, symmetry or network hypothesis on the source. The local maps may mix system and auxiliary registers. Examples of targets include a diagonal, rectangular matrix multiplication (three wires forming a triangle), and any mixture of wires and higher arity shared labels.

[Earlier hypergraph rigidity](../GHZ-Tensor-Rigidity/Degeneration.md) treats products of shared labels on both sides, even in positive characteristic. [Earlier weighted cancellation](../StableTensorComparisons/Phases.md) uses finite relations with weights modulo roots of unity. We give a complex argument that reduces arbitrary sources to balanced states, extracts the wires, and then detects even finite-order phases through strictly positive contractions.

## 1. Instability of a product

For a tensor of format $(d_i)$ write $\rho_i$ for its one-site reduced density matrix after unit normalization. Put

$$
 B(T)=\sum_i d_i\operatorname{tr}\big((\rho_i-I_{d_i}/d_i)^2\big),\qquad
 b(T)=\min_{[Z]\in\overline{\mathrm{GL}\cdot[T]}} B(Z).
$$

Call $T$ balanced if $B(T)=0$. Write $T_*$ for any minimizing representative and $b_i(T)$ for the contribution of site $i$ there.

We use Georgoulas, Robbin and Salamon, [The moment-weight inequality and the Hilbert–Mumford criterion](https://arxiv.org/pdf/1311.0410), Theorems 6.5 and 12.1. On projective space take the product of special unitary groups, with traceless Hermitian generators $A_i$ and squared norm $\sum_i\operatorname{tr}(A_i^2)/d_i$. The complexified orbits are the projective local GL orbits. In expectation normalization the moment pairing is $\sum_i\operatorname{tr}(\rho_i A_i)$, by differentiating the log norm under the local exponentials. The dual squared norm is $B$, since the representing matrices are $d_i\rho_i-I$. A common normalization factor scales the moment norm and its weights equally. The two consequences we need are the following.

* All minimizing points in a given orbit closure form one local unitary orbit. In particular the $b_i$ are well defined.
* In product eigenbases for $A$, let $m_T(A)$ be the least sum of the corresponding eigenvalues over the nonzero coordinates of $T$. Then
$$
 \sqrt{b(T)}=\max_{\|A\|\le1}m_T(A).
$$
Indeed the expectation of the sum of the generators along the local action of $\exp(-tA_i)$ tends to the least occupied weight. This gives the negative of the maximal weight for the opposite generator. Apply Theorem 12.1(iii),(iv),(vi), allowing the zero tuple when the minimum norm vanishes. If every site is one dimensional both conclusions are immediate.

**Product bound.** For arbitrary $X,C$,

$$
 b(X)+b(C)\le b(X\boxtimes C)
 \le b(X)+b(C)+\sum_i b_i(X)b_i(C).
$$

Combine maximizing generators $A,D$ into $u A_i\otimes I+v I\otimes D_i$ at each site with $u,v\ge0$ and $u^2+v^2=1$. The normalized squared norm is at most one by tracelessness. In product eigenbases the occupied coordinates form a Cartesian product. Thus the least sum is $u\sqrt{b(X)}+v\sqrt{b(C)}$. Maximizing gives the lower bound.

For the upper bound use $X_*\boxtimes C_*$, a point of the product orbit closure by taking limits independently. Its marginals are products, so one plus the contribution at each site multiplies. This proves the bound. Disjoint sets of sites with positive contributions give equality on the left. Fully decomposable tensors attain the upper bound since their marginals stay pure throughout their projective orbit closures.

**Theorem 2.** Suppose $Y$ is balanced and $X,Y$ have the same format. A degeneration $X\boxtimes C\leadsto Y\boxtimes C$ implies $b(X)=0$ and

$$
 X_*\boxtimes C_*\simeq_{\mathrm{LU}} Y\boxtimes C_*
$$

for any minima, using unit vectors up to phase. Conversely, if $b(X)=0$ and such an equivalence holds, then $C_*$ itself works as a catalyst for degeneration.

Indeed the minimum cannot decrease on passing to a smaller orbit closure. Therefore

$$
 b(X)+b(C)\le b(X\boxtimes C)\le b(Y\boxtimes C)=b(C).
$$

Both product states in the assertion attain the minimum in the source closure. Apply uniqueness. The converse first degenerates $X$ to $X_*$ and then uses the equivalence. The replacement catalyst can lose local rank.

## 2. Extracting all wires

The following algebra works over any algebraically closed field. Compress tensors to their local supports, the images of their one-site flattenings. This makes them concise, meaning that no nonzero operator at one site kills the tensor. Supports respect products and local isomorphisms.

For distinct sites $i,j$ of a concise $T$ form the unital algebra

$$
 E_{ij}(T)=\{A\in\operatorname{End}(V_i):
       A^{(i)}T=B^{(j)}T\text{ for some }B\in\operatorname{End}(V_j)\}.
$$

The matching operator is unique. Matching reverses products since actions on distinct sites commute. Define $w_{ij}(T)$ as the gcd of the dimensions of the simple left modules of this algebra.

**Lemma.** A wire of size $r$ on $ij$ splits off $T$ by a local isomorphism precisely when $r$ divides $w_{ij}(T)$. Moreover

$$
 E_{ij}(T\boxtimes U)=E_{ij}(T)\otimes E_{ij}(U),\qquad
 w_{ij}(T\boxtimes U)=w_{ij}(T)w_{ij}(U).
$$

Slice in all remaining coordinates. The resulting tuple of maps $V_j^*\to V_i$ represents the quiver with two vertices and one parallel arrow per slice. Its endomorphisms are exactly the pairs $(A,B^t)$ above. This includes the two-site case with a single arrow. Write this representation as a direct sum of pairwise nonisomorphic indecomposables with multiplicities $m_l$. By Krull–Schmidt and Artin–Wedderburn the semisimple quotient of its endomorphism algebra is $\prod_l M_{m_l}(k)$. In detail, projections to individual summands give orthogonal primitive idempotents by Fitting's lemma. Modulo the Jacobson radical they remain primitive since the corners are local with residue field $k$. Two such idempotents are equivalent modulo the radical exactly for isomorphic summands. Indeed mutually inverse corner maps modulo the radical lift to maps with invertible composites in both corners. Thus each type gives one matrix block of the stated size.

Consequently $r$ divides the gcd exactly when the representation consists of $r$ copies of a common tuple. This means every arrow has the form $I_r\otimes M$ in suitable bases, exhibiting the wire. Mixing the arrows by invertible linear combinations preserves the property.

For multiplicativity, the image of all actions at $i$ on a product is the tensor product of the respective images. Intersect with the image for $j$ using
$(P\otimes Q)\cap(P'\otimes Q')=(P\cap P')\otimes(Q\cap Q')$.
Pull back by the injective action at $i$ to obtain the algebra formula. The sum of ideals obtained by taking the radical in either factor is nilpotent and the quotient is a product of full matrix algebras. Hence this sum is the radical. The simple dimensions are all pairwise products, giving the gcd formula.

A wire of size $r$ has invariant $r$ on its pair and one on every other pair. A shared label on at least three sites has invariant one on every pair. Indeed on two participating sites an operator must be diagonal to match on the other site, since a third label fixes the coordinate. Every diagonal matches. On a pair with an absent site only scalars match. Thus for $G$ the invariants recover exactly its wire sizes. On any tensor we may extract the maximal wires successively, since removing a wire leaves the other invariants unchanged.

Apply Theorem 2 with $Y=G$, which is balanced. Cancel $w_{ij}(C_*)$ to see that $X_*$ has exactly the wires of $G$. Write $G=W\boxtimes H$ with $W$ the wire product and $H$ involving only edges of size at least three. Write $X_*\simeq W\boxtimes Z$ by local GL. Then $Z$ and $H$ have the same format, and $Z,H$ become locally isomorphic with auxiliary factor $W\boxtimes C_*$. Apply Theorem 2 again, since $H$ is balanced. This gives $Z\leadsto Z_*$ with $Z_*$ balanced and

$$
 Z_*\boxtimes D\simeq_{\mathrm{LU}} H\boxtimes D
$$

for a nonzero $D$. We may compress $D$ using orthonormal bases of its supports, since local unitaries carry the supports onto each other. This second application avoids assuming that algebraic extraction of wires is unitary.

## 3. Recovering the remaining support

For a concise complex tensor $T$, let $\mathcal A_i(T)$ be the unital star algebra generated by all $E_{ij}(T)$ at site $i$. It transforms by conjugation under local unitaries. It respects grouped products by the algebra formula, since each generator tensored with the identity in the other factor is present. So does its center, by the block description of finite dimensional complex star algebras. The primitive central projections on a product are exactly products of primitive central projections.

At each site of $H$ the algebra is the entire diagonal algebra. Indeed the single-edge calculations above give diagonals on every incident register by choosing a second site of that edge, with identities elsewhere. All generators are diagonal. Thus the center has dimension $\dim V_i(H)$. Cancel the positive center dimensions of $D$ in the unitary equivalence. For $Z_*$ the same number of nonzero orthogonal projections sum to the identity, so each has rank one.

Form a finite relation $R(T)$ whose sorts are the primitive central projections at each site. A tuple belongs to the relation if the corresponding tensor product of projections gives a nonzero block of $T$. These relations are invariant up to sortwise bijections under local unitaries, and multiply by Cartesian product. Hence

$$
 R(Z_*)\times R(D)\cong R(H)\times R(D).
$$

For completeness, the finite homomorphism count argument cancels $R(D)$. The number of maps from any finite test relation preserving sorts and tuples multiplies under products. A constant choice from a supported tuple gives a positive count into $R(D)$. Divide out. The counts of maps injective on each sort then agree by induction on the number of vertices, subtracting the injective counts for proper quotients by the kernel partitions on all sorts. Testing each relation against itself gives injections in both directions. Thus the sort sizes and tuple counts agree and an injective map in either direction is an isomorphism.

Use the resulting bijections to choose local orthonormal bases of $Z_*$. Its support is exactly that of $H$, with one word per assignment of the edge labels. For unit vectors the sum of fourth powers of the block norms also multiplies and is positive. Cancel it for $D$. If the support size is $N$, the sum for $H$ is $1/N$. Equality in Cauchy–Schwarz forces the moduli for $Z_*$ all to be $1/\sqrt N$. It remains to remove a phase $f(x)$ of modulus one for each edge assignment $x$.

## 4. A positive test for every missing interaction

Color the sites by any map $c:I\to\{1,\ldots,r\}$, $r\ge1$. At each vertex of the Boolean $r$-cube put a copy of a tensor $T$, conjugating at odd vertices. For each site $i$ identify its index across every edge parallel to axis $c(i)$ and sum over all identified indices. Call the scalar $Q_c(T)$.

This is invariant under local unitaries since each index joins one copy to a conjugate copy. It multiplies under grouped products. Crucially, it is strictly positive on every nonzero tensor. Split the cube along the last axis. The contraction is a sum of squared moduli of the open contractions in the first half, over the free indices of the last color. Fix the same tuple of those indices throughout that half so that the corresponding slice of $T$ is nonzero. The resulting contraction is the smaller cube on that slice, which is nonzero by induction. In dimension zero the contraction of the remaining scalar is that scalar. This also allows unused colors.

Cancel $Q_c(D)$ for every coloring. In the coordinate sum for $Z_*$ the nonzero summands have the same moduli as those for $H$, where every such summand is positive. Equality forces the phase of every individual nonzero summand to be one.

Take any nonempty collection $J$ of edges with empty common intersection, use its edges as the axes, and assign each site an axis whose edge misses it. Vary the label of each edge of $J$ between two arbitrary values according to its own bit, holding the other labels fixed. This is a legal summand since the label changed along the assigned axis is invisible at that site. The alternating product of $f$ over this cube is therefore one.

Fix reference labels. For every subset $J$ of the edges define

$$
 f_J(x_J)=\prod_{L\subseteq J} f(x_L,\mathrm{reference}_{L^c})^{(-1)^{|J|-|L|}} .
$$

Multiplicative inclusion–exclusion gives $f(x)=\prod_J f_J(x_J)$. The empty-intersection tests show $f_J=1$ for every nonempty $J$ without a common site. For each other nonempty $J$ a common site sees all the relevant labels, so a diagonal unitary there absorbs $f_J$. The empty-set factor is a global phase. Thus $Z_*\simeq_{\mathrm{LU}} H$.

Combining the steps gives $X\leadsto X_*\simeq W\boxtimes Z\leadsto W\boxtimes H=G$. The converse tensors the degeneration with the identity on $C$. This proves Theorem 1.

The proof uses exact return of a fixed finite tensor and the natural target format. It does not give cancellation for arbitrary targets or for asymptotic conversion rates.
