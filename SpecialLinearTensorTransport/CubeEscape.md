# A rank obstruction to compressing balanced cube flattenings

Fix $k=\mathbb F_q$ with $q>2$. Write
$$
      G=\mathrm{GL}_n(k)^3,\qquad \mathcal T=k^n\otimes k^n\otimes k^n
$$
with the independent natural actions. For $q=2$ the special-linear restriction itself is vacuous. The result concerns a proposed route to [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

**Theorem.** Fix an integer $h\ge1$. Let $D,F$ be **arbitrary representations of the finite group** $G$ over $k$, of dimensions at most $n^h$. Suppose
$$
          L: \mathcal T\longrightarrow\operatorname{Hom}_k(D,F)
$$
is equivariant, and its entries as functions of the tensor entries have reduced polynomial degree less than $n-2h$. For all sufficiently large $n$, uniformly for every cube $T$,
$$
        \operatorname{rank}\big(L(T)-L(0)\big)
            \ \le\ \frac{C_{q,h}}{n}\big(\dim D+\dim F\big).
        \tag{1}
$$
Reduced means exponent less than $q$ in each variable, using $x^q=x$. The bound is on total degree. Equivariance is needed only on the finite group and on rational tensors. No semisimplicity, polynomial representation hypothesis, choice of degree of Frobenius twist, or given realization as a retract of tensor powers is required.

For example a homogeneous linear compression of a square Koszul map to polynomial-size modules, if still equivariant, has rank fraction at most $O_{q,h}(1/n)$ on **every** balanced cube. The estimate applies equally to nonlinear entries of bounded degree which vanish at zero. It also applies on uniform independent entries without a probability exception. The order $1/n$ cannot be improved in this generality. The ordinary flattening $(k^n)^*\otimes(k^n)^*\to k^n$ padded with zero output rows to make it square has rank $n$ on concise cubes.

The argument relates to [Orientation](Orientation.md), where a square exterior or symmetric multiplication map works for rectangular formats, and to [Kothari, Moitra and Wein on Koszul–Young flattenings](https://arxiv.org/abs/2411.14344). In (1) each effective occurrence of the input tensor accounts for three distinct argument slots while a matrix cut has two sides. The counting of slots is inspired by the distinction between a shared index and pairwise wires in OpenAI's [Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). The proof below uses finite groups and elementary rank, with no approximation or height hypothesis. For the independent-entry distinction see [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8).

The obstruction does not rule out arbitrary data-dependent reductions. In particular a constant part of nearly full rank, constructions with high reduced degree, and input-dependent changes of the ambient modules require separate analysis.

## 1. Strategy and weights

Replace $L$ by $L-L(0)$. This is still equivariant and now vanishes at zero. We view its entries as
$$
              P_{u,v}(T)=v(L(T)u),\qquad u\in D,\quad v\in F^* .
$$
They are linear in each test vector, with
$$
            P_{u,v}(gT)=P_{g^{-1}u,g^{-1}v}(T).
            \tag{2}
$$
We will discard subspaces of total dimension $O_{q,h}((\dim D+\dim F)/n)$ from the two test spaces. On the remainder, the matrix is the sum of a bounded number of terms. Each term uses disjoint triples of slots for copies of $T$ with possible Frobenius powers, and matches the unused slots in pairs across the matrix. The loss in (1) will follow from the rank of each term.

Let $M$ be either test space. Restrict to the diagonal groups in all three modes. They have order prime to the characteristic and split over $k$, so $M$ is the sum of simultaneous weight spaces $M_\alpha$. In one mode a weight is a vector of $n$ exponents modulo $q-1$. Coordinate permutations transport weight spaces isomorphically. For sufficiently large $n$ each occurring weight in each mode has a majority exponent $s$, with at most $h$ entries different from it. Indeed if no value occurs more than $n/2$ times, the permutation orbit has exponential size by the multinomial formula. If the minority size is $r$ with $h<r<n/2$, the orbit has size at least $\binom nr>n^h$. We call the exceptional indices the support, and their differences from $s$ the local exponents. A determinant twist is thus allowed. We normalize a vector's action in one mode by multiplying the acting matrix on the representation by $\det(g)^{-s}$ when discussing that weight. All uses of this normalization on a bounded set of coordinates preserve the majority exponent.

In the next two sections we work one mode at a time. Other modes are spectators. A condition stated on $M_\alpha$ is imposed before summing over all weights. Constants implicit in bounds may depend on $q,h$ only.

## 2. Removing a small part of an arbitrary representation

Reserve $6h+6$ coordinates in each mode. The rest are called ordinary indices. First discard all weight spaces whose support meets a reserved coordinate. By permutation symmetry the dimension cost in each mode is at most $(6h+6)h\dim M/n$. From the remaining weight spaces retain vectors with the two properties below. Every codimension estimate is for the intersection of the required linear conditions, using the sum of separate upper bounds.

### 2.1. Inactive coordinates

Require the normalized general linear group on the complement of the support to fix the vector. The normalized diagonal group there already fixes it. Generate its special linear subgroup by elementary additions between adjacent indices in an ordering of this complement, in both directions with all parameters in $k$. Commutators give arbitrary elementary additions, so $O_q(n)$ generators suffice.

For two inactive coordinates $i,j$ let $b_{ij}(\alpha)$ be the sum of dimensions of the weight spaces obtained from $\alpha$ by replacing the two zero local exponents by $a,-a$ with $a\ne0$. The space consisting of these weights together with $M_\alpha$ is invariant under $\mathrm{GL}_2$ on $i,j$ by commutation with the outside diagonal and the scalar on the pair. On this space a normalized scaling of $i$ differs from identity in rank at most $b_{ij}(\alpha)$. Each elementary addition is a commutator of such a scaling and an addition, since $q>2$. Its difference from identity therefore has rank at most $2b_{ij}(\alpha)$ by expanding the commutator difference.

For fixed $\alpha$ all choices of the inactive pair give the same $b_{ij}(\alpha)$ by permutations. Average over pairs. In the sum over $\alpha$ and pairs each new weight is counted at most $h^2$ times, by specifying two of its supported positions to erase. The number of available pairs for each $\alpha$ is $\Omega(n^2)$. Multiplying by the generator count proves that the total codimension of this test is $O(\dim M/n)$.

### 2.2. One active and two reserved indices

For each active $i$ and distinct reserved $j,k$, require that the span of the vector's orbit under the normalized $\mathrm{GL}_3$ on $i,j,k$ have only weights with a single nonzero local exponent on those three positions. Its total local exponent is fixed and nonzero by commutation with the scalar subgroup there. For each group element project its value to all weights with at least two of these three positions active and require zero. This is a constant number of conditions per triple, with codimension bounded by the sum of the dimensions projected onto times $|\mathrm{GL}_3(k)|$.

To sum these costs, a projected weight still active at $i$ has at least one reserved position active. It can come from only boundedly many choices since $i$ is among its at most $h$ supported indices and $j,k$ are reserved. Once the triple is specified, the original exponent at $i$ is fixed by the sum. Such weights together have dimension $O(\dim M/n)$. A projected weight no longer active at $i$ must have both reserved positions active. The total dimension of these weights is $O(\dim M/n^2)$ by permutation symmetry on pairs. Their multiplicity in this sum is at most $O(n)$ because $i$ can now be any ordinary index. Thus this second test also costs $O(\dim M/n)$.

The retained test vectors, called good vectors, form a subspace in each weight space. The conditions are invariant under all permutations of ordinary indices. They are imposed in all three modes. We will decompose each good vector into a bounded number of pieces in the original representation. The pieces need not themselves belong to the retained subspace.

## 3. The three-coordinate calculation

Suppose a representation of $\mathrm{GL}_3(k)$ has only weights $a e_i$, $i=1,2,3$, with $a\ne0$ modulo $q-1$. Here $e_i$ denotes the coordinate exponent vector. On the space $W_i$ of weight $a e_i$ the subgroup on the two other indices is trivial. Indeed all its diagonal elements act trivially, and elementary additions are commutators with diagonal elements. Thus permutations identify the three spaces coherently, since the stabilizer of position $i$ in the permutation group acts trivially on $W_i$. Identify them with a single space $W$.

Write $h_{ij}(t)=I+tE_{ij}$ for an elementary matrix on the natural space. It acts identically on the third weight space. On $W_i\oplus W_j$, for $t\ne0$ its matrix has the form
$$
              \begin{pmatrix}P&t^a B\\ t^{-a}C&Q\end{pmatrix},
              \tag{3}
$$
by conjugating $h_{ij}(1)$ by diagonal scalings. The four blocks are the same for every ordered pair. Commutation of $h_{ij}(1)$ and $h_{ik}(1)$ for three distinct indices gives $CB=0$ in block $(j,k)$. Commutation of $h_{ij}(1)$ and $h_{kj}(1)$ gives $BC=0$ in block $(i,k)$. Consequently $h_{ij}(t)h_{ij}(u)=h_{ij}(t+u)$ gives $P^2=P,Q^2=Q$ when $t,u,t+u$ are nonzero and $P^2=Q^2=1$ for opposite nonzero parameters. Thus $P=Q=1$.

Put $\epsilon=(-1)^a$. The identity
$$
    h_{ij}(1)h_{ji}(-1)h_{ij}(1)
           =\begin{pmatrix}0&1\\-1&0\end{pmatrix}_{ij}
$$
with the other coordinate fixed gives $1+\epsilon(B^2+C^2)=0$ and $2B+\epsilon C+\epsilon B^3=1$ by block multiplication. Multiplying the first identity by $B$ gives $B+\epsilon C=1$ from the second. In particular $B$ is idempotent. On $BW$, (3) is the natural elementary action with parameter $t^a$. On $(1-B)W$ its opposite entry is $\epsilon t^{-a}$. The group law implies that any occurring parameter power, extended by zero at zero, is additive. An additive power $t^b$ with $1\le b\le q-2$ is a characteristic power. Indeed the binomial identity has degree less than $q$ in each variable, so all middle binomial coefficients vanish. Expanding in base the characteristic using Frobenius shows that this is equivalent to $b$ being a power of the characteristic. In particular the sign on the second type is $-1$ in $k$.

Thus the two local types are a Frobenius twist of the natural action and a Frobenius twist of the dual action. Below “natural” and “dual” refer to these normalized local actions. For instance if $u_i$ is of dual type and $u_j$ is its normalized permutation to position $j$, then
$$
       h_{ij}(t)^{-1}u_i=u_i+t^{p^b}u_j,
       \qquad h_{ij}(t)^{-1}u_j=u_j,\qquad p=\operatorname{char} k
       \tag{4}
$$
for the appropriate $p^b$.

### Applying the calculation simultaneously

For a good vector and each active position choose two reserved indices for Section 3, with these triples disjoint within a mode. The local groups commute. In the span of their joint orbit, each local group still has just its single-position weights, since the weight projections on one triple commute with all the other groups. Split each active slot by $B$ and $1-B$ as in (3). This gives at most $2^{3h}$ pieces per vector.

We record why arbitrary reassignments of the reserved indices are harmless. On the original position $i$ the projection $B$ is the normalized swap to $j$, followed by $h_{ij}(1)$ and projection back to the original weight. This formula uses only one reserved index $j$. It has the same value for any other reserved index $k$, by the single three-coordinate calculation on $i,j,k$. For a product of such projections at distinct active positions, one can change any one index to a fresh one by commuting that projection to act first. The same holds for $1-B$. A temporary allocation of fresh indices permits any simultaneous reassignment. Therefore the pieces are independent of the choice of disjoint triples. In particular, for a pair of test vectors we may use a common triple at any shared active position and disjoint triples everywhere else.

Each piece is still fixed under the normalized group on all inactive coordinates. For any diagonal or elementary generator there, choose the reserved indices for the projections avoiding its coordinates. The generator commutes with those projections and fixes the original vector. This also shows that reindexing a piece by a normalized permutation moving a supported index to an unused one is unambiguous. Two permutations giving the same reindexing differ on the right by an inactive permutation. Normalization removes its determinant action.

## 4. Which scalar coefficients can survive?

Consider a pair of pieces $u,v$ of the two test vectors. In each mode at most $2h$ coordinates lie in the union of their supports. All the other coordinates will be called unused. The following elementary fact about finite fields explains the degree threshold. Compare the invariant-function argument for mixed words in [Crossing](Crossing.md).

**Deletion fact.** A function of an $m$-row matrix invariant under left $\mathrm{SL}_m(k)$ and of reduced degree less than $m$ is constant. Suppose otherwise. A nonconstant reduced polynomial of degree $d<m$ differs from its value at zero on some matrix with at most $d$ nonzero entries, by restricting to the variables of any nonconstant monomial and using uniqueness of reduced representatives. Choose a matrix of minimum rank $s$ differing from the value at zero. Thus $1\le s<m$. Take a basis of its row space. Partition the $m$ indices into $s$ nonempty parts, and put a free scalar multiple of the corresponding basis row at each index in its part. The rank is $s$ exactly when each part has some nonzero scalar. All such matrices have the given row space and lie in a single $\mathrm{SL}_m(k)$ orbit, since a general linear row operation can be corrected in determinant on the unused complement of the column image. Lower rank gives the value at zero by minimality. The difference from that value is therefore a nonzero constant times
$$
                \prod_{J}\left(1-\prod_{i\in J}(1-t_i^{q-1})\right).
$$
This has reduced degree $m(q-1)$ whereas the substitution cannot increase reduced degree. This proves the fact.

By (2) and the inactive invariance of the pieces, apply the fact to the unused rows of each tensor unfolding with the other entries fixed. Thus $P_{u,v}$ depends only on the subtensor on the support unions. A diagonal scaling of any unused coordinate now forces the two majority exponents in that mode to sum to zero modulo $q-1$, or the coefficient is identically zero. In the former case we may use the normalized actions of both pieces in (2), since their determinant factors cancel.

We analyze one position at a time, working within a mode of the tensor. A row means the entire slice in this mode, and every elementary row operation is applied to that slice. We always have fresh reserved indices for the local calculation. Exchanging test vectors in an argument below merely exchanges their role in the scalar identity (2).

**An unpaired natural position gives zero.** Suppose $i$ occurs only on one side and is natural. Take an unused $j$. Acting on the input by $h_{ij}(1)$ adds row $j$ to row $i$. Both pieces are fixed by this element, while the old value was independent of row $j$. Thus the value is independent of row $i$ as well. Its nonzero local weight at $i$ makes it zero by diagonal scaling.

**A natural position passes directly to a dual position.** If both pieces at $i$ are natural, move one of them to an unused $j$ by a normalized swap. This disjoint coefficient vanishes by the preceding rule. Apply (2) with $h_{ij}(1)$ to that zero coefficient. It fixes the piece at $i$ and the inverse action on the moved piece adds minus its original piece at $i$. This forces the original coefficient to vanish. If just one of the two pieces is natural at $i$, apply $h_{ij}(1)$ to the original coefficient. The extra term from (4) is zero by the unpaired natural rule. Thus again the function is independent of row $i$. Its two local exponents must cancel, or it vanishes. Such a position simply requires equality of the two index labels and does not use an entry of $T$.

**A single dual position uses one additive row.** Suppose just one piece has index $i$, of dual type. Use (4) with $t=1$ and $j$ unused. The term in (2) with the moved test piece equals the original coefficient with row $j$ substituted for row $i$, by the normalized swap and unused-row independence. Thus holding other rows fixed, the dependence on row $i$ is additive. In a reduced polynomial this means each monomial uses exactly one entry of that row, to a power $p^b<q$. Indeed additivity splits the row into its coordinate contributions, and the univariate additive powers follow by the binomial argument of Section 3.

**Two dual positions on the same index are obtained by copying a row.** Write the pieces as $u_i,v_i$ and move the second to an unused $j$. Give row $j$ value zero. Apply (2) to $P_{u_i,v_j}$ with $h_{ji}(1)$, which adds row $i$ into row $j$. The inverse action fixes $u_i$ and sends $v_j$ to $v_j+v_i$. Before the row addition the disjoint coefficient is zero by its single dual position at $j$. Hence the value of the original overlapping coefficient is the disjoint coefficient evaluated with row $i$ copied also into row $j$. This argument uses no division by two.

To clarify the use of a reserved $j$ in this last argument, a normalized swap between $j$ and another unused ordinary index $k$ fixes the first piece. On the second piece, swapping $i$ to $j$ and then $j$ to $k$ has the same effect as swapping $i$ to $k$, by the inactive invariance of Section 3. Thus the disjoint coefficient with $j$ can always be reindexed as a coefficient of two ordinary assignments. All arguments may be iterated, allocating disjoint reserved triples to the currently involved ordinary slots. In particular moving one position does not alter the local action at another position.

## 5. Keeping track of multiplicities and ranks

We detail the last step because a bound on the rank of each individual weight block would not suffice after summing over their locations.

Use ordered support slots in each mode, recording the three majority exponents, the nonzero local exponents in each list and the natural or dual type chosen at each slot. Call the resulting bounded data a pattern. There are only $O_{q,h}(1)$ patterns. A particular location is an injective assignment of the slots to ordinary indices, separately in each mode. For a fixed pattern take one reference assignment and its piece space, meaning the image of the good subspace under the selected product of local projections. For each assignment transport this space by normalized permutations. This is well-defined by inactive invariance and the projections in Section 3 commute with reindexing ordinary positions.

If a pattern in $D$ has $a$ slots in total and reference dimension $m$, then
$$
                       m n^a=O_h(\dim D).
 \tag{5}
$$
Indeed there are $\Omega_h(n^a)$ assignments giving distinct weights up to at most $(h!)^3$ repetitions. Each image dimension is at most the dimension of its weight space. Likewise a pattern in $F^*$ with $b$ slots and reference dimension $m'$ has $m'n^b=O_h(\dim F)$. We may index the rows and columns by all these assignments and bases of the reference spaces, allowing redundancies. Their spans contain the full good spaces on both sides. Bounding this larger matrix's rank and then adding the two codimension losses bounds the original rank.

For a fixed pair of patterns, each natural slot must be paired with a dual slot on the opposite side in the same mode and with canceling exponents. For every possible choice of these pairings require equality of the paired indices. Within an assignment on either side indices are distinct in each mode. Thus at most one such choice passes for any given row and column. A natural-natural coincidence cannot pass. If a choice passes, its paired coordinates contribute only the equality test and do not enter the polynomial. All remaining slots are dual.

First assign distinct indices to all these remaining slots in each mode, across both sides. The answer as a polynomial of the remaining subtensor is independent of the locations after renaming coordinates. Indeed one simultaneous permutation per mode identifies any two such configurations and transports the chosen bases by (2). By additivity in every remaining slot, every reduced monomial uses each such slot exactly once, grouping the slots into triples with one from each mode. Each triple uses one tensor entry raised to a Frobenius power. The coefficients are bilinear in the reference test vectors by uniqueness of reduced polynomials. If there are no remaining slots there is no contribution, because $L(0)=0$.

Now allow remaining dual indices from opposite sides to coincide. The last rule of Section 4 says to **evaluate the very same polynomial** at the repeated indices. No extra inequality indicator between the two sides is needed. This matters for rank, since adding terms supported on equality of extra indices could lose the rank bound.

There are boundedly many resulting terms. Suppose one term uses $s$ matched pairs across sides and $t\ge1$ triples. Thus
$$
                    a+b=2s+3t .
$$
Its matrix is a restriction, up to row and column order, of a Kronecker product of the following matrices.

* A coefficient matrix of size $m$ by $m'$.
* One $n$-by-$n$ identity for each paired equality.
* For each triple, the flattening of the relevant entrywise Frobenius power of $T$, with its indices divided between the two sides as in that term. This has rank at most $n$, including when one side is empty.

Indeed one first allows all slot assignments independently, then restricts separately to the allowed row assignments and allowed column assignments. This proves the rank bound
$$
              \min(m,m') n^{s+t}
               \ \le\ \min(m,m') n^{\max(a,b)-1}
               \ =\ O_h\big((\dim D+\dim F)/n\big)
$$
using (5) on the larger slot count. Summing the boundedly many terms and restoring the discarded dimensions proves (1).

## 6. Consequences for complexes and the remaining gap

If the constant term is zero and the two dimensions are comparable, **both** the kernel and the cokernel have almost the full dimensions for large $n$. In particular one cannot obtain a large square map of logarithmic defect by an equivariant linear, multilinear after diagonal substitution, or bounded-degree Frobenius construction of this type.

The same observation covers a whole complex of such maps with zero constant terms. Let its terms be $D_j$ and its differentials $L_j(T)$, with each dimension at most $n^h$ and the same degree bound. Then
$$
 \sum_j\dim H_j(T)
   =\sum_j\dim D_j-2\sum_j\operatorname{rank}L_j(T)
   \ \ge\ (1-4C_{q,h}/n)\sum_j\dim D_j.
$$
This holds for every finite complex, even with a growing number of terms. Thus replacing one large Koszul map by such a complex cannot leave only a few small homology spaces to orient by exterior powers.

If a proposed differential has a constant part, (1) bounds the change in rank from that constant part. This alone does not bound what can happen in a small residual kernel after eliminating a large constant block. For stronger cancellation conclusions with a more restricted choice of modules see [Crossing](Crossing.md). The theorem here includes arbitrary finite-group representations and arbitrary extensions between their composition factors. It gives a worst-case obstruction to this method, without excluding data-dependent constructions that go outside its hypotheses.
