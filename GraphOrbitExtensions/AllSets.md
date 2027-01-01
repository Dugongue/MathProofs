# Removing the derived-length bound on nilpotent kernels

Use the notation, left actions and cost $F(t,L)$ of [Sets](Sets.md). In particular $\widehat\Gamma_t$ requires every composition factor, including cyclic factors, to embed in the symmetric group on $t$ letters.

**Theorem 1.** Let $U$ be a permutation group with a normal nilpotent subgroup $N$ such that $U/N\in\widehat\Gamma_t$. There is no restriction on the derived length of $N$. For any rational representation of $U$ given on the generators, the following have deterministic complete transporters inside $U$ in time $F(t,L)$.

1. A rational vector.
2. An explicitly listed multiset of rational vectors, with arbitrary named colors and nonnegative binary multiplicities.
3. An explicitly listed family of subsets of any supplied finite permutation domain of $U$, with the same conventions on colors and multiplicities.

Return emptiness or one representative and generators of the source stabilizer. The input length includes the permutation data, matrices, and explicitly supplied objects. Part 3 follows from part 2 by using incidence vectors. A coset between two domains is handled by pulling back through its representative.

We use [Sets, Section 1](Sets.md) for rational vector transport in $\widehat\Gamma_t$ and height bounds on group matrices, and [Coprime, Theorem 1a](../GraphOrbitLifting/Coprime.md) for ordinary string transport with a nilpotent normal subgroup. In particular the same preprint dependencies apply. Our argument replaces recursion in the derived length by simultaneous decomposition into subspaces on each of which the stabilizer in the nilpotent group has small image.

## 1. From vectors to lists, inside the same group

**Lemma 2.** Suppose complete rational vector transport is available for a group and all its subgroups in time $F(t,L)$, for arbitrary rational representations. The same bound holds for multiset transport as in part 2.

Process the colors in succession within the resulting cosets. In each color aggregate repetitions and remove zero multiplicities. Append a final coordinate $1$ to every vector, acted on trivially. For a family $X$ of these augmented vectors with positive multiplicities $m_x$ write
$$
                   T_j(X)=\sum_{x\in X}m_x x^{\otimes j},
          \qquad W_s(X)=\langle x^{\otimes s}:x\in X\rangle .
$$
Enforce equality of the transported tensors of orders $2,4,8,\ldots$ through the first such order at least $|X|+|Y|$, for comparison with $Y$. At that last order all moments of total degree at most the order agree by using the final coordinate. These determine equality of the weighted lists. Indeed, given a point in the union of the transported support and target support, multiply affine functions taking value one there and vanishing at one other point each. This gives a polynomial isolating the point of degree at most $|X|+|Y|-1$. The empty union is automatic. The argument works after any transformation of the source.

Here are the size details for doubling, adapting the incidence moments in [Sets, Section 4](Sets.md). Start in the ordinary tensor square. After transporting $T_{2s}$ pull back the target by a witness, keeping the source stabilizer. The column span of this tensor flattened in the middle equals $W_s(X)$ since it is a sum of positive multiples of real outer squares. Its null space is the common orthogonal complement. The pulled-back target has the same span and the current group preserves the span, since a group matrix acts on this flattening by congruence. No invariant inner product is needed. Work with $T_{4s}$ in $W_s(X)^{\otimes 4}$. This is an invariant subspace of the ambient tensor power with the full information about both tensors.

Use a basis selected from the original powers. Ordinary dot products between powers, including generator images and pulled-back targets, are $(x^\top y)^s$. Their Gram matrices give the basis, coordinates and action by rational linear algebra. The exponent stays linear in the total support size. Recompute from the original vectors with the accumulated group transformations at each step. Group matrix heights are polynomial by [Sets, Section 1](Sets.md), so all dot products, powers, Gram solutions and compressed tensors have polynomial bit size. At every order only polynomially many entries are used. This proves Lemma 2. $\square$

## 2. A decomposition with polynomial orbit sizes

Write $D\ge 1$ for the rational dimension. Dimension zero is immediate. Let $P$ be the product of the Sylow subgroups of $N$ at primes larger than $t$. They are the unique Sylow subgroups of $U$ at those primes since $N$ is nilpotent and $U/N$ has no such primes. Hence $P$ is a normal Hall subgroup of $U$. We have $U/P\in\widehat\Gamma_t$ since the kernel $N/P$ is solvable with small primes. Obtain $U=PH$ with $H\in\widehat\Gamma_t$ by [Sets, Section 2](Sets.md). The algorithm needs only the large Sylow groups, obtainable from $U$ even when $N$ is unspecified.

**Lemma 3.** There is a direct sum decomposition of the complexified representation into nonzero subspaces permuted by $U$, such that for each summand $W$ the image on $W$ of its set stabilizer $P_W$ has order at most $2D^4$. For each rational input vector its projections to these summands along the direct sum can be computed in polynomial bit time, each individually in a cyclotomic field $\mathbb Q(\zeta_r)$ with $r\le 2D^2$. We can choose $r$ constant on each orbit of summands.

Start with the whole space and split it recursively. At the current node $W$ take the image $J$ of $P_W$ on $W$, which is nilpotent. Write $\gamma_1(J)=J$ and $\gamma_{i+1}(J)=[\gamma_i(J),J]$.

* If $J$ has nilpotency class $c\ge3$, choose $A=\gamma_{c-1}(J)$. This is characteristic, abelian and noncentral. Indeed $[\gamma_{c-1}(J),J]$ is central and nontrivial. For each $a\in\gamma_{c-1}(J)$ its commutator map on $J$ is therefore a homomorphism into the center. Hence $a$ commutes with $[J,J]$ which contains $\gamma_{c-1}(J)$.
* In class at most two, including the trivial group, choose $A=[J,J]$ if this subgroup contains a nonscalar matrix. Otherwise choose $A=Z(J)$. If the center consists of scalar matrices, declare $W$ terminal.

In either nonterminal case split $W$ into the simultaneous eigenspaces of $A$. These form a direct sum since finite-order matrices over $\mathbb C$ are diagonalizable and the matrices commute. There are at least two children since $A$ contains a nonscalar matrix. All rules commute with transport by $U$ since $P$ is normal, $P_W$ is carried onto the corresponding stabilizer, and the choices are characteristic in the respective images. In particular the children of a given node need not individually be stabilized by $P$. At each new node use its own stabilizer. The final leaves give at most $D$ summands and the whole tree has fewer than $2D$ nodes.

At a terminal node every central element of $J$ is scalar. These scalars form a finite cyclic group. Its generator is an eigenvalue of an original rational group matrix, hence its order $r_0$ satisfies $\varphi(r_0)\le D$ and $r_0\le2D^2$. Here $\varphi(m)^2\ge m/2$ by considering prime powers. For every noncentral $a\in J$ there exists $b\in J$ with $b^{-1}ab=\lambda a$ for a scalar $\lambda\ne1$, since the class is at most two. Thus $\operatorname{tr}(a)=0$. Representatives $a_i$ of different cosets of the center are linearly independent matrices, as
$$
         \operatorname{tr}(a_i a_j^{-1})=
         \begin{cases}
         \dim W & i=j,\\
         0 & i\ne j .
         \end{cases}
$$
It follows that $|J|\le2D^2(\dim W)^2$, as asserted.

### Finding the groups and spaces

Represent each node by the simultaneous eigenvalue constraints along its path. Use actual rational matrices in the original dimension for the lifts of generators of each $A$. A constraint has the form $M v=\lambda v$. All eigenvalues in these constraints are roots of unity of order at most $2D^2$.

Let $r$ be the least common multiple of the orders along a path, using $1$ for the empty path. The character values generate $\mathbb Q(\zeta_r)$ since they generate all $r$-th roots. Thus $r$ is unchanged if the generating sets in the respective $A$ are changed. Transport by $U$ preserves it. Whenever a simultaneous eigenspace is nonzero, $\varphi(r)\le D$. Indeed different field automorphisms send the constraints to systems with different lists of eigenvalues of the **same** rational matrices. The conjugate systems are all nonzero. Their solution spaces are in direct sum, since distinct lists of simultaneous eigenvalues give a direct sum. For this last fact one can isolate any one list by a product of operators, each a scalar shift of one matrix killing a different list while nonzero on the chosen list. The order of these factors need not matter on simultaneous eigenvectors. This argument also applies while processing just a prefix of the generators. Consequently $r\le2D^2$ at every retained step. There is no need to join the fields of different leaves.

At a node, compute $P_W$ by orbit traversal with the permutation generators and their matrices. All translates are among at most $D$ distinct nodes at that depth, using the equivariance just proved. The spaces are compared by linear algebra. For the lower central series use that $\gamma_i(P_W)$ maps onto $\gamma_i(J)$, so one can find the class by testing for trivial action of the generators of its terms. The terms are computed by taking normal closures of generator commutators. Until trivial, they decrease strictly in the nilpotent permutation group, so polynomially many steps suffice.

When the class of $J$ is at most two, compute the preimage of $Z(J)$ in $P_W$ as follows. If all generator commutators act as scalars on $W$, then for each fixed generator the commutator with it is a homomorphism to a cyclic group of scalars. The common kernel is the required preimage. Interpret each such map as a permutation action by translations of the explicit cyclic group. Its order is at most $2D^2$ as before. Compute the common kernel by pointwise stabilizers on added domains.
 If some generator commutator instead acts nonscalarly, use the commutator subgroup directly as prescribed above. These alternatives are intrinsic since in class at most two the generator commutators generate $[J,J]$. In the scalar case, the cyclic group and its coordinates can simply be found by traversal of the subgroup generated by the scalar values on generator pairs and by testing possible generators.

To split by a lifted generating list of $A$, add one eigenvalue equation at a time. For each new matrix try all roots of unity of orders up to $2D^2$, retaining just the nonzero solution spaces. A tentative extension uses an order at most $(2D^2)^2$ even before discarding an empty space. The retained spaces form a direct sum, so each stage has width at most $D$. Compute each space afresh from all its path equations, whose number is polynomial. Use power bases of the cyclotomic fields, with $\zeta_r=\exp(2\pi\mathrm{i}/r)$ and the usual power embeddings for divisibility. Cyclotomic polynomials up to the stated orders have polynomial bit size by the unit absolute values of their roots, and are obtained by exact division of $X^r-1$ by the preceding factors. Field linear algebra here has polynomial bit cost. For example, the equations in a power basis are rational systems of polynomial dimension and height, using the defining polynomial to reduce products. Ranks and bases over the field can be read off by rational independence tests on the power-basis multiples of proposed vectors. A rational spanning list of solutions over the power basis yields a field basis by the same tests.

Use the standard permutation group algorithms, including stabilizer chains, constructive membership and straight-line words, on the original permutation cover. See [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). Recompress subgroup generators as needed. Every matrix used for a word is a matrix of the original finite group and has polynomial bit size by [Sets, Section 1](Sets.md).

### Computing the projections

Fix one leaf with its field $\mathbb Q(\zeta_r)$. For each constraint $(M,\lambda)$ use the spectral projector $q_\lambda(M)$ where
$$
 f(X)=\prod_{j\le2D^2}\Phi_j(X),\qquad
 q_\lambda(X)=\frac{f(X)}{(X-\lambda)f'(\lambda)} .
$$
Here $\Phi_j$ is the $j$-th cyclotomic polynomial. The division by $X-\lambda$ is polynomial division. The roots of $f$ are simple and include every possible eigenvalue. Thus $q_\lambda$ equals one at $\lambda$ and zero at all other eigenvalues. Apply the projectors in path order to the original vector. Each new matrix preserves the parent space where the current vector lies. Within one split its projectors commute there. The product for that split therefore projects to the prescribed child along the other children. The whole product gives exactly the direct sum component.

These products have polynomial height as well. Each individual projector has polynomial bit size by polynomial degree, rational matrix heights and the preceding field arithmetic, with scalar inversion by rational linear equations. More explicitly one can represent every field matrix as a rational operator in the power basis. In a product of polynomially many such operators, clear a common denominator separately in each factor. The final denominator divides the product of the denominators. Numerator bit sizes grow at most by the sum of the factor bit bounds plus the number of factors times the logarithm of the rational dimension. This also applies to the powers when evaluating individual projectors. This proves Lemma 3. $\square$

## 3. Saturating the list and restoring the original choices

For a vector $x$ write $S_x$ for the set of its nonzero components in the decomposition of Lemma 3. This set determines $x$ by summation in the original complex space. Its construction is equivariant. For actual comparisons represent each component as a rational vector by listing its coordinates in the power basis of its leaf field, using a separate direct summand for each distinct $r$. The representation on each such summand is just copies of the original rational action. This gives a polynomial-dimensional rational representation. A nonzero vector belongs to at most one leaf and transport preserves its field order. Hence this encoding preserves and reflects the comparisons. Zero components need no labels.

Form
$$
                     B_x=\bigcup_{v\in S_x} Pv .
$$
This ordinary set is computable by polynomial orbit traversal. Indeed for $v$ in a leaf $W$,
$$
                  |Pv|\le [P:P_W]\, |P_W^W|\le 2D^5 ,
$$
where $P_W^W$ denotes the image on $W$. The rational orbit elements have polynomial bit size by the group matrix bound. Normality gives $B_{gx}=gB_x$.

First find all elements taking $B_x$ to $B_y$. Both are $P$-invariant. Since $U=PH$, it suffices to compare under $H$ and adjoin $P$ to the source stabilizer in a nonempty answer. This step uses only Lemma 2 for **subgroups of $\widehat\Gamma_t$**, with rational vector transport from [Sets, Section 1](Sets.md). It does not call the result being proved for $U$.

In a nonempty answer pull back by the representative. The remaining group acts on the common finite set $B_x$. Impose the binary string test marking $S_x$ against the pulled-back $S_y$. Retain the original faithful permutation domain alongside this set. The remaining group still has a normal nilpotent subgroup $P$ and quotient in $\widehat\Gamma_t$, so [Coprime, Theorem 1a](../GraphOrbitLifting/Coprime.md) applies. This returns the full answer because transporting the components is equivalent to transporting the vector. Crucially the last step acts by one element of the actual stabilizer of the finite set, preserving all dependencies between the choices in different leaves.

This proves part 1. Every subgroup of $U$ again satisfies the hypotheses by intersecting with $N$, so Lemma 2 gives part 2 and hence part 3. There are just two applications of the reduction of Lemma 2 along a call path. All intervening data have polynomial explicit length and all subgroup generators are recompressed on the permutation covers. The claimed bound follows. $\square$

**Consequence for graphs.** In [Sets, Section 5](Sets.md) one may drop the derived-length bound entirely on the normal nilpotent subgroup of the retained graph group. The proof there requires multiset transport for neighborhood data and ordinary string transport for subsequent restrictions. Theorem 1 and the nilpotent string theorem give both on every current subgroup. All other recovery, comparison and refinement hypotheses of that application remain in force.

## 4. Nonmodular finite-field vectors

**Theorem 4.** In Theorem 1 take $e=\exp P$ for the product of normal Sylow groups at primes greater than $t$. Over an explicit finite field of characteristic $\ell$ prime to $|U|$, complete vector transport takes time
$$
            2^{O(\log^2(t+2))}(L+\ell+e)^{O(1)}.
$$
The characteristic is charged at value and the extension degree in $L$. The exponent is at most the faithful permutation degree for $P$ a group of prime-power order by considering cycle lengths.

Restrict scalars to the prime field, writing $D$ for the resulting dimension. Use [Ye, Chu and Zhang, Appendix B, subsection “Nonmodular vector transport”](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf), whose proposition assumes a prime-field representation with the prime charged at value and prime to the group order. We use it only for $H$ and its subgroups in $\widehat\Gamma_t$. Also use full table transport in [Xuda Ye, Chapters 4–5 and 22](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf), as in [Local, Section 1](Local.md), reversing actions by inversion.

Try positive integers $a$ prime to $\ell$ in increasing order until the following splitting succeeds. Adjoin a primitive $a$-th root by factoring $X^a-1$ over the prime field and testing orders. Factorization here is polynomial in $a+\ell$. In the squarefree quotient the fixed space of Frobenius consists of independent constants in the irreducible factors by the Chinese remainder theorem. Until irreducible, a nonscalar fixed vector splits the factors by gcd tests against the $\ell$ constants.

Perform the same characteristic splitting as Lemma 3 over this field of degree at most $a$. Require that scalar commutator generators in the center calculation, lifted abelian generators acting on their node, and final central scalars all have orders dividing $a$. Failure discards the trial. These tests suffice to carry out the same construction by simultaneous eigenspaces, using direct sum coordinates for the projections. They succeed by $a=e$. At a terminal node the coset matrices in the proof of Lemma 3 are linearly independent even here. Under conjugation each is a simultaneous eigenvector since all commutators are scalar. Distinct central cosets give distinct characters by the definition of the center. Thus the local image has order at most $aD^2$.

Use the leaves as rows with contents the components of the vector, including zeros. A named content includes its row. Each named content has at most $aD^3$ translates by $P$. List them for both inputs. Full transport of any two listed named contents in $H$ is available by moving the row first and using the cited nonmodular theorem on the row stabilizer for the vectors in the ambient extension space restricted again to prime-field coordinates.

### Combining the rows

Use the following observation repeatedly. Given all pairwise transporters of listed named contents under $H$, one can compare whole tuples of these contents under $H$. Group the contents by equivalence, choosing one reference per class. Record the class and the coset taking its reference to the content. These are precisely Ye's table records. Positions outside a tuple can be marked blank. The same observation compares tuples restricted to one nonempty block against another, since matching the occupied rows matches the blocks.

First replace each content in row $i$ by its orbit under $P_i$, the stabilizer of that row in $P$. Record the original choice. The new named contents still have known pairwise transporters in $H$. To match two orbit sets it suffices to match one selected member to any member on the other side, since maps taking row to row conjugate the stabilizers. Combine the successful cosets by one representative, the source stabilizers and representative differences. The new labels are fixed by their row stabilizers in $P$.

While the image of $P$ on the current rows is nontrivial, partition by the orbits of its center. This partition is invariant under $U$ and strictly reduces the row count by nilpotence. For each block $C$ replace its tuple of labels by the orbit of this tuple under $P_C$, recording the actual tuple. This set has size at most $|C|$. Indeed the image of $P_C$ on $C$ centralizes a transitive group and hence acts freely, and the pointwise kernel fixes every child label by the preceding invariant. The new label is fixed by $P_C$.

Keep all $P$-translates of the new named labels from both inputs by orbit traversal. There are at most as many per label as rows, since the stabilizer of the name fixes the label. Store each as a set of tuples of preceding label indices. All entries needed are already present by closure under $P$. Compute every pairwise transporter in $H$ by matching one tuple to each possible target tuple, using the table observation and combining cosets as before. Thus the construction is bottom up with polynomial lists and no expansion of nested expressions.

At the top use table transport in $H$ on all rows. Adjoin $P$ to the source stabilizer since it fixes the top data. To undo each replacement, work in the current transporter of the orbit sets. It acts between the disjoint unions of their members. These are explicit permutation actions, evaluated from the bottom by mapping vectors and looking up the induced tuples and sets. Every needed image occurs since the enclosing sets are matched. Equivalently one may restrict the stored lists to descendants of the current sets, which are carried bijectively onto the corresponding descendants. After pulling back by the representative, use the nilpotent string theorem to mark the one actual member per set, retaining the faithful domain. Every current subgroup intersects $P$ in a normal nilpotent subgroup with quotient in $\widehat\Gamma_t$. This restores exactly the preceding tuple, finally yielding the vector transporter. All calls use polynomial-size data with generator compression on the original domain, giving the stated bound. $\square$
