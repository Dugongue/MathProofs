# Direct-sum cancellation and local branches of tensor degenerations

Fix an order $d\ge 3$ and finite-dimensional complex vector spaces. A tensor $T\in\bigotimes_i V_i$ is concise when its one-party flattenings have ranks $\dim V_i$. All tensors below are concise in their indicated spaces. Direct sums use separate summands at every party. Write $A\leadsto B$ for degeneration in the same format, that is, inclusion of $B$ in the closure of the $\prod_i GL(V_i)$ orbit of $A$. The Zariski and ordinary closures agree by constructibility. In this format it also means complex border restriction, since invertible maps are dense in the spaces of all endomorphisms.

For an operator $X_i$ on $V_i$, let $X_i^{[i]}$ denote its action in position $i$. The centroid is
$$
 C(T)=\{(X_i)_i:X_i^{[i]}T=X_j^{[j]}T\text{ for all }i,j\}.
$$
Write $c(T)$ for its dimension and $h(T)$ for the number of indecomposable direct summands, with multiplicities. A reduced centroid means one with no nonzero nilpotents.

**Theorem 1.** Suppose that $A,B$ have the same format. Under either of the following hypotheses,
$$
 A\oplus U\leadsto B\oplus U\quad\Longleftrightarrow\quad A\leadsto B.
$$

* $c(A)=c(B)$, with $U$ arbitrary.
* $C(B)$ and $C(U)$ are reduced, with $c(A)$ unrestricted.

The two hypotheses give opposite directions of summand transport. In the overlap they force block matching. In Section 3 the local geometry of matching gives a family of tensor orbit closures with at least $r!$ analytic branches at a concise tensor of format $(2r,4r,4r)$. Section 4 applies the transport theorem to products of shared-index tensors, including the pair blocks of [Kevin Cui, Proposition 15](https://hexagonmath.org/pdf/2612.11508v1).

## 1. Transport of summands

We recall the elementary center argument, related to [Huang, Lu, Ye and Zhang, *Centers of multilinear forms and applications*](https://www.sciencedirect.com/science/article/pii/S0024379523001891). The centroid acts faithfully on every factor by conciseness. For two of its elements $X,Y$ and distinct $i,j,k$, we have
$$
 X_i^{[i]}Y_i^{[i]}T
 =X_i^{[i]}Y_j^{[j]}T
 =Y_j^{[j]}X_k^{[k]}T
 =X_k^{[k]}Y_k^{[k]}T.
$$
This gives closure under componentwise multiplication. Transferring just between $i,j$ reverses the order of multiplication, hence gives commutativity by faithfulness. The centroid is a finite-dimensional commutative unital algebra. A decomposition of its identity into nonzero orthogonal idempotents gives a direct sum decomposition of the tensor, since projections on different summands in any two positions kill the tensor. Conversely the projections of a direct sum belong to the centroid. Thus the unique complete set of primitive idempotents gives the indecomposable summands. Commutation with these idempotents shows that the centroid of a direct sum is the product of the centroids. In particular both $c$ and $h$ are additive. One can also see uniqueness by intersecting any two complete sets of primitive idempotents by multiplication.

**Lemma 2.** Let $S=\bigoplus_\alpha S_\alpha\leadsto T=\bigoplus_\beta T_\beta$ be expressed in indecomposable summands.

1. If $c(S)=c(T)$, there is a partition of the source indices into nonempty sets $P_\beta$ such that
$$
 \bigoplus_{\alpha\in P_\beta}S_\alpha\leadsto T_\beta .
$$
2. If $C(T)$ is reduced, there is a partition of the target indices into nonempty sets $Q_\alpha$ such that
$$
 S_\alpha\leadsto\bigoplus_{\beta\in Q_\alpha} T_\beta .
$$

All displayed degenerations match formats. Conversely either kind of partition with the indicated degenerations suffices for $S\leadsto T$.

**Proof.** Take a sequence $S_n$ in the orbit of $S$ tending to $T$. In the first case $C(S_n)$ tends to $C(T)$ as a linear space, by constant kernel dimension for the defining equations. Choose $H\in C(T)$ taking distinct scalar values on the summands $T_\beta$. Approximate it by $H_n\in C(S_n)$. The spectral projections of $H_n$ onto disjoint small discs about the chosen values belong to $C(S_n)$, since they are polynomials in $H_n$ by primary decomposition on $\bigoplus_i V_i$. They tend to the corresponding projections of $H$, by the contour formula. Each is a sum of primitive projections. Pass to a subsequence on which the grouping of the labeled source summands is constant.

In the second case transport the primitive idempotents of $S$ by the chosen changes of basis. Each resulting sequence is bounded. Otherwise divide a divergent subsequence by its norm and pass to a limit. The centroid equations pass to the limit, and the idempotent equation gives square zero for the limiting unit vector. This contradicts reducedness. Pass to a common convergent subsequence. The limits are orthogonal idempotents summing to the identity, nonzero by their fixed traces in every party. Hence each is a sum of primitive projections of $T$.

In both cases we have complete systems of projections $E_{n,j}\to E_j$. The partywise maps $\sum_j E_j E_{n,j}$ tend to the identity and intertwine the systems. Applying them to $S_n$ identifies the moving summands with tensors in fixed spaces tending to the corresponding summands of $T$. This proves both assertions. The converse follows by taking direct sums. $\square$

## 2. Cancellation

Apply Lemma 2 to the degeneration with the common direct summand. Its first hypothesis follows from additivity in the first case of Theorem 1. In the second case the product description of the centroid gives its second hypothesis.

In either partition choose one labeled indecomposable summand $D$ of $U$, with its source and target copies identified. If they occur in the same displayed degeneration, equality of formats leaves room for no other summands there, so delete that degeneration. Otherwise the two relevant degenerations in case 1 have the form
$$
 P\leadsto D,\qquad D\oplus R\leadsto L .
$$
Replace them by $P\oplus R\leadsto L$. In case 2 they have the form
$$
 L\leadsto D\oplus R,\qquad D\leadsto P ,
$$
and are replaced by $L\leadsto P\oplus R$. Here $R$ may be empty. Each replacement uses transitivity and compatibility with direct sums. Repeat until all of $U$ is removed. Adding $U$ proves the reverse implication. This proves Theorem 1.

## 3. Local orbit closures

Write $\mathcal O(T)$ for the orbit of $T$. Suppose $S\leadsto T$ and both $c(S)=c(T)$ and $h(S)=h(T)$ hold. Keep the fixed labeled indecomposable decompositions of Lemma 2. A matching $\sigma$ assigns to each target summand $T_\beta$ a distinct source summand $S_{\sigma(\beta)}$ of the same format degenerating to $T_\beta$.

**Theorem 3.** As a reduced complex analytic germ at $T$, the orbit closure of $S$ is isomorphic to the product of a smooth germ and
$$
 \bigcup_{\sigma}\ \prod_\beta
        \big(\overline{\mathcal O(S_{\sigma(\beta)})},T_\beta\big),
 \tag{1}
$$
over the matchings. The smooth factor has dimension
$$
 \sum_i \left((\dim V_i)^2-\sum_\beta (\dim V_{i,\beta})^2\right),
$$
where $V_{i,\beta}$ are the fixed summand spaces at party $i$.

**Proof.** Near $T$ inside $\overline{\mathcal O(S)}$, conciseness is open and the centroid dimension is constantly $c(S)$ by upper semicontinuity and equality at $T$. The centroid therefore varies as a holomorphic subbundle, as is seen by solving its equations with a fixed nonvanishing minor. Extend the element $H$ used in Lemma 2 by a holomorphic section and use the same disjoint discs. This gives holomorphic summand projections $E_\beta(Z)$ for $Z$ in the germ. At orbit points, the number of projections equals the number of primitive idempotents, so each projection is primitive there.

The ordered decompositions of the party spaces near the fixed ones form the indicated smooth germ. Indeed each nearby subspace is the graph of a map from the corresponding fixed summand to the sum of the others. The maps from fixed subspaces to their graphs assemble into invertible partywise frames depending holomorphically on the decomposition. Send $Z$ to the ordered ranges of its projections and the block tensors in those frames. At orbit points the block tensors are in the individual orbits for some permutation. Taking closures yields (1), because there are only finitely many permutations and those whose product closures miss the base point can be discarded locally.

Conversely, assemble any such block tensors in the frames of any nearby ordered decomposition. The result belongs to $\overline{\mathcal O(S)}$ by direct sums. The projections onto the assembled blocks are in the centroid, close to its fixed projections at $T$. They agree with the holomorphic projections constructed above. Indeed two commuting idempotents sufficiently close to the same projection must coincide, since their difference is diagonalizable with eigenvalues in $\{0,1,-1\}$ and has norm less than one. Thus assembly is a two-sided holomorphic inverse. $\square$

**Example.** Use the format $(2,4,4)$ and pencils with slices $(I,A)$. Choose $r$ diagonal matrices $A_j$ with four distinct eigenvalues each, giving pairwise inequivalent unordered four-point sets on the projective line. This is possible by the cross ratio. The pencils $S_j$ are in different orbits since the zeros of the determinant binary quartic transform projectively. Each degenerates to the pencil $P=(I,J_4)$ where $J_4$ is a single nilpotent Jordan block. Indeed for $\varepsilon\ne0$ scale the second slice and conjugate $\varepsilon A_j$ to companion form. Its monic characteristic polynomial tends to $t^4$.

All these tensors are concise with scalar centroid. A common action on the two matrix factors must take $I$ to $aI+bA$ and $A$ to $(aI+bA)A$. Belonging to the span of the two slices forces $b=0$ by independence of $I,A,A^2$. This applies also to $J_4$.

For $S=\bigoplus_j S_j$ and $T=P^{\oplus r}$, all $r!$ products in (1) occur. They have equal dimension and are distinct irreducible algebraic varieties before taking germs. Indeed a dense orbit is open in its closure, so the factor orbit closures are distinct, and the products differ by their projections. Any pairwise intersection has strictly smaller dimension. The germ of each product has the full dimension of that product at the base point, so each contributes at least one distinct local analytic branch. This gives at least $r!$ branches at $T$.

## 4. Rigidity for shared-index tensors

Use $d$ labeled parties. For each proper subset $e$ of the parties of size at least two, choose a positive integer $n_e$. A block is the product over these subsets of the tensors
$$
 G_e(n_e)=\sum_{j=1}^{n_e}\bigotimes_{i\in e}f_j ,
$$
with a separate standard basis for each incidence. Regroup all factors at each party, supplying a one-dimensional factor at missing parties. Only subsets with $n_e>1$ are called edges. Thus a block may use any labeled hypergraph with these allowed edges. Arbitrary direct sums of blocks are allowed, with a different hypergraph for each summand. Take standard orthogonal sums and the standard coefficients above when referring to norms. Each block $H$ has
$$
 r_i(H)=\prod_{e\ni i}n_e,\qquad D(H)=\|H\|^2=\prod_e n_e ,
$$
where $r_i$ denotes the singleton flattening rank. Each one-party reduced matrix is $(D(H)/r_i(H))I$.

**Theorem 4.** Let $X,Y$ be nonempty sums of such blocks with equal corresponding singleton ranks. Suppose at least one of the following holds.

1. The two sums have equally many blocks.
2. The squared norms agree, and there is $2\le k<d$ such that every source edge has size at most $k$ and every target edge has size at least $k$.

If $X^{\boxtimes m}\leadsto Y^{\boxtimes m}$ for any $m\ge1$, where $\boxtimes$ groups tensor products partywise, the original multisets of labeled block parameters $(n_e)_e$ agree. In particular local coordinate permutations identify the tensors.

For ordinary graphs the second hypothesis uses $k=2$. It allows arbitrary changes of graph between blocks and arbitrary integer wire dimensions. Agreement of all flattening spectra implies the rank and norm assumptions. In particular the result recovers the complex one-copy rigidity conclusion of Cui's Proposition 15 on paired wires with at least two pairs. It concerns exact degeneration at a power and does not address copy costs.

**Proof.** First recover the parameters of a block from its linear orbit. For $|I|\ge2$ set
$$
 L_I(H)=\bigcap_{i\in I}\{X_i^{[i]}H:X_i\in\operatorname{End}(V_i)\}.
$$
Its dimension is invariant under partywise invertible maps. For a single edge factor, a missing party contributes the line of the edge tensor. At a participating party, the action space has a basis of coordinate tensors with all indices other than that party equal. These spaces contain the line of the edge tensor. When all of $I$ participate, the intersection for an edge of size at least three is the diagonal subspace of dimension $n_e$, since imposing the conditions at two distinct positions already forces all indices equal. For a two-party edge containing $I$, both spaces are full of dimension $n_e^2$.

For a product block, each individual action space is the tensor product of these edgewise spaces, since endomorphisms of a tensor product are spanned by products of endomorphisms. Intersection commutes with these products of subspaces. Indeed membership in a product of subspaces is equivalent to the separate condition in every factor with all other factors unrestricted. Consequently
$$
 \dim L_I(H)=
 \left(\prod_{e\supseteq I} n_e\right)
 \begin{cases} n_I & |I|=2,\\ 1 & |I|\ge3.\end{cases}
$$
Descending by cardinality recovers all dimensions, using a positive square root at pairs. For $I$ all parties this dimension is one. By conciseness the centroid is isomorphic as a vector space to this intersection, so every block has scalar centroid.

Second, a degeneration from one block to another in the same format is an isomorphism. The balanced one-party matrices give vanishing of the moment map for the product of special linear groups. By the [Kempf–Ness theorem](https://arxiv.org/abs/1811.07195) the two special-linear orbits are closed. Explicitly, write the converging general-linear translates as scalar multiples of special-linear translates. A homogeneous special-linear invariant of positive degree nonzero at the target exists by separation of the two disjoint closed orbits of the target and zero for a reductive group. Evaluating it along the sequence shows the scalar factors have a subsequence converging to a nonzero scalar. Closedness at the source now gives general-linear equivalence.

Third, suppose first $m=1$. By Lemma 2, part 2, every source block degenerates to a nonempty sum of assigned target blocks, with the assignments partitioning the targets. Under hypothesis 1 this is a bijection. Under hypothesis 2, let $H$ have targets $K_j$ and put $R_i=r_i(H)=\sum_j r_i(K_j)$. Then
$$
 \sum_j D(K_j)
 \le \sum_j\prod_i r_i(K_j)^{1/k}
 \le \prod_i R_i^{1/k}
 \le D(H).
$$
The outer inequalities follow by counting each edge according to its cardinality. The middle inequality is strict for a genuine split. Indeed $u_{ij}=r_i(K_j)/R_i$ is then strictly between zero and one, so
$$
 \sum_j\prod_i u_{ij}^{1/k}
 < \sum_j\prod_i u_{ij}^{1/d}\le 1
$$
by Hölder. Equality of the total squared norms precludes any split. Thus again we have a bijection, and the preceding two steps prove equality of the block data.

Finally, the power distributes over sums, with ordered words indexing the resulting blocks. In each word the edge dimensions multiply. The hypotheses are preserved under powers, so the preceding argument recovers equality of the word multisets of parameters. Introduce one indeterminate for each relevant edge and prime, representing a block by the monomial with exponents $v_p(n_e)$ and a sum by the sum of its monomials. The word multisets give equal $m$-th powers of these polynomials. Factoring the difference of powers in the integral polynomial ring gives equality, since the second factor is nonzero by positivity. Unique factorization of integers recovers the original multiset. $\square$

**Additional cancellations.** In the hypotheses of Theorem 4 the conclusion survives addition to both powers of any common direct summand with reduced centroid, by Theorem 1. In case 1 the common summand can have arbitrary centroid. One can also multiply both powers by any common nonempty sum of blocks in case 1, or by any nonempty sum whose edges all have size $k$ in case 2. Apply the one-copy statement to the products, then cancel the common nonzero polynomial before extracting the power.
