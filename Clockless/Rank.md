# Projective rank with four coordinates per vector

At every fixed rational value of the complementary Lovász number above two, equality of projective rank with its lower bound is $\Pi^0_2$-complete. **The very same instances work if every vector must have exactly four nonzero entries, all equal to $\pm1/2$.** Even the way the supports at a single vertex can meet is severely restricted. With two coordinates the analogous problem is a finite linear program.

We use the recent preprint [*MIP⁎ = RE and MIP⁎₀ = Π⁰₂ without recursive compression*](https://arxiv.org/abs/2612.47651) by Fu, Qin, Xu and Yao. The crucial input is the form of the measurements in its completeness proof. Their loss tends to zero. In a suitable basis every nonzero inner product across the chosen bases of answer spaces has absolute value at least $1/4$. We preserve this property while turning the game into a graph. Consequently exact edge orthogonality can be achieved by deleting a negligible number of vectors **in the original dimension**.

## 1. Statements

For a nonempty finite simple graph $G$, assign $r$ orthonormal vectors in dimension $D$ to each vertex. Across an edge all vectors at one end must be orthogonal to all vectors at the other. The infimum of $D/r$ is the projective rank $\xi_f(G)$. Complex and real spaces give the same value by realification.

Define $h_s(G)$ by the same rule with an additional restriction. At each vertex separately partition the coordinate axes into blocks of size $s$. In each block take any subset of a real Hadamard basis, meaning an orthonormal basis with all entries $\pm1/\sqrt s$. The partition can vary with the vertex. We use $s=2,4$. In particular

$$
\vartheta(\overline G)\le \xi_f(G)\le h_4(G).
\tag{1}
$$

Indeed the rank-$r$ vertex projections, divided by $\sqrt r$, are unit vectors in the real trace inner product on self-adjoint matrices. They are orthogonal on edges and have overlap $\sqrt{r/D}$ with the handle $I/\sqrt D$.

**Theorem 1.** Fix a rational $q>2$. Given any enumerable set $A$ and any $\Pi^0_2$ set $B$ with $A\subseteq B\subseteq\mathbb N$, there is an effective sequence of graphs $G_n$ with

$$
\vartheta(\overline{G_n})=q,\qquad
\alpha(\overline{G_n})=\lfloor q\rfloor .
$$

For every $n$ the unrestricted tracial packing optimum of $G_n$ is $1/q$. The following table holds simultaneously.

| Property | Exactly when |
| --- | --- |
| An ordinary representation has $D/r=q$ | $n\in A$ |
| A representation by Hadamard blocks of four has $D/r=q$ | $n\in A$ |
| $\xi_f(G_n)=q$ | $n\in B$ |
| $h_4(G_n)=q$ | $n\in B$ |

Thus all four assertions hold with the corresponding predicates for any intermediate restriction, including rational orthonormal bases, or four nonzero entries $\pm1/2$ per vector without block restrictions. When $q$ is integral the Shannon capacity of the complement is also $q$ by the independence and Lovász bounds.

Here $\Pi^0_2$ means a predicate $\forall j\,\exists k\,R(n,j,k)$ with $R$ decidable. The unrestricted tracial optimum is the supremum of the minimum vertex trace over projections in finite von Neumann algebras with faithful normalized normal trace and zero products on edges. It is attained in this theorem.

**Consequences.** On the promise $\vartheta(\overline G)=q$, equality to $q$ for either $\xi_f$ or $h_4$ is $\Pi^0_2$-complete and strict excess is $\Sigma^0_2$-complete. The hardness holds even with the additional invariants above fixed and with no finite representation at $q$. Conversely on families promised equality of both infima, finite attainment is enumerable-complete in the worst case. All reductions are computable many-one reductions.

For the exact distinguishability problem of [Radius, §§1–3](../UnlabelledSampling/Radius.md), the same graphs attain radius $1-1/q$ precisely on $A$ and have that infimum precisely on $B$. The infimum on $B$ can now be witnessed using a full normalized identity as center and uniform mixtures on the four-coordinate vectors **inside** the center, with no mass outside. We prove the conclusions below. No claim about general fractional Haemers bounds is required.

## 2. Why two coordinates are different

In fact

$$
h_2(G)=\chi_f(G),
\qquad
\xi_f(G)\le h_4(G)\le\chi_f(G)\le 2h_4(G),
\tag{2}
$$

where $\chi_f$ is fractional chromatic number. For the upper bounds by $\chi_f$, use a rational optimum of the fractional covering of vertices by independent sets. Clear denominators, use one whole block per occurrence of an independent set, and keep equally many blocks at each vertex. This also gives attainment for $h_2$.

For the reverse estimates choose an axis uniformly and assign independent fair signs to all axes. Select a vector if its support contains the chosen axis and the signs on its support agree with the vector up to a common sign. Two orthogonal vectors cannot both be selected. On their nonempty intersection all products would have the same sign. Thus the selected vertices are independent. Each vertex is selected with probability

$$
\frac{rs}{D\,2^{s-1}} .
$$

Rescaling this distribution gives the reverse estimates. The proof works even without a block rule for the lower bounds on $h_s$.

## 3. The two games and their small coordinate blocks

We use three notions of solution for finite synchronous game equations. There is a projection $p_{x,a}$ for each question and answer. At each question these projections partition the identity. Each forbidden pair imposes $p_{x,a}p_{y,b}=0$. Include all losing pairs on referee choices of positive probability, with unequal answers to the same question forbidden. The three notions are finite-dimensional solutions, tracial solutions approximable in joint moments by normalized matrix traces, and unrestricted tracial solutions. We call the middle ones matrix approximable. In matrix approximations the relations need hold only in the limit.

We recall two basic facts, proved also in [Limits, §3](../UniversalSampling/Limits.md).

* Matrix approximability is equivalent to the existence of sequences of finite projection partitions with every forbidden overlap $\operatorname{tr}_D(p_{x,a}p_{y,b})$ tending to zero, where $\operatorname{tr}_D=\operatorname{Tr}/D$. Indeed take subsequential word limits in one direction. In the other, round approximate partitions successively in the complement of earlier choices. Each rounding changes the matrices by vanishing normalized Hilbert–Schmidt norm by approximate idempotence and orthogonality. Use the remaining complement for the last answer. Such sequences give finite entangled strategies approaching success one by measuring the partitions and their transposes on a maximally entangled state.
* A nonzero corner given by a projection polynomial in the generators preserves matrix approximability for generators given by polynomials in that corner. Evaluate on the matrices, symmetrize and round the unit of the corner, then compress. The relative dimension tends to the positive trace of the unit, so the normalized corner moments converge.

We call a partition of identity **adapted to blocks** if the axes can be partitioned into blocks of sizes $1,2,4$, with a Hadamard basis on each, so that every answer projects onto a subset of this common basis. A different question may use completely different blocks.

**Lemma 2.** There are effective games $J_e,T_e$ associated to a program $e$ with the following properties.

1. If $e$ halts on empty input, $J_e$ has a finite solution adapted to blocks at each question. Otherwise $J_e$ has no matrix-approximable solution.
2. If $e$ is total, $T_e$ has a sequence of partitions adapted to blocks at each question with every forbidden overlap tending to zero. Otherwise $T_e$ has no matrix-approximable solution.

**Proof.** We invoke [Fu, Qin, Xu and Yao, arXiv:2612.47651v1, Theorems 9.1–9.2](https://arxiv.org/pdf/2612.47651v1#page=82). Use their games with the always-accepting dummy rounds removed, which preserves the value-one question by their equation (201). The active questions share a common alphabet and a synchrony test by Definition 7.14. Imposing the corresponding synchronous equations is therefore legitimate. Their soundness statements and the preceding first fact give both negative conclusions.

For the positive statements it is important to use the actual strategies of that preprint. We detail the verification of the extra block property.

1. In the indexed construction of [Appendix A.6, equations (233)–(235)](https://arxiv.org/pdf/2612.47651v1#page=93), the space of odd functions on a finite vector space has the orthonormal basis $(\delta_v-\delta_{-v})/\sqrt2$, taking one representative of each nonzero pair. Every invertible linear substitution acts by a signed permutation. On the direct sum over the classical points, the sampling operators permute copies, and the other generators act by such substitutions within each copy. Thus all these unitaries are real signed permutations in a common basis. Every queried bit operator is diagonal with entries $\pm1$ in this basis by the proof of Theorem 8.14(i), equations (188)–(190).
2. The game compiler [§§7.2–7.5](https://arxiv.org/pdf/2612.47651v1#page=60) adds two qubits. All its honest reflection matrices are again signed permutations. Indeed the two Pauli matrices used in (137) are signed permutations. The horizontal and vertical matrices (140) swap blocks using unitary words and their inverses, and the square matrices (144) do the same with a separate word on each edge. Products and inverses preserve the property. The remaining magic square entries are products by the proof of Lemma 7.5.
3. An individual reflection has coordinate orbits of size at most two. A row or column context of a magic square is generated by two commuting involutions, since the third entry is their product up to sign. Its coordinate orbits have sizes $1,2,4$. This also covers edge consistency checks using a row or column. Even a long bit-predicate context (150) has orbits of size at most two. Its reflections are $X_1$ and the horizontal matrices of diagonal sign operators, which all induce the same coordinate swap by (140). Deterministic dummy answers need only singleton blocks.
4. On a transitive coordinate orbit of commuting signed involutions, a joint eigenvector is determined by its value on any one coordinate. All its entries have the same modulus since the generators move coordinates transitively up to signs. The real joint spectral theorem therefore gives a Hadamard basis on that orbit. All answer projections are sums of the resulting joint eigenspaces.

The table strategies of [§§8.6 and 9.2–9.4](https://arxiv.org/pdf/2612.47651v1#page=80) use exactly these joint measurements, with the second player's transposes. They have zero loss for the halting witnesses and loss tending to zero for longer certified prefixes in the totality case. For each fixed game each forbidden overlap is nonnegative and has a fixed positive weight in the loss. This proves the lemma. The only game-theoretic input for the two complexity classes in this lemma comes from that preprint and its explicit completeness construction.

## 4. Separating the three solution predicates

First modify the totality family so that its unrestricted tracial answer is always yes and its finite answer always no. This repeats the fixed point argument of [Limits, §4](../UniversalSampling/Limits.md) directly for the equations of $T_a$.

Nonexistence of an unrestricted tracial solution is enumerable. For each truncation degree impose cyclicity, conjugation under reversal, normalization, moment bounds one, positivity of the moment matrix and all polynomial relations with words on both sides within the degree bound. Each finite feasibility question is decidable over real closed fields. If all pass, compactness gives positive tracial moments of all orders. On the completion of the word space modulo null vectors, left and right multiplication by each projection act by contractions by idempotence and self-adjointness. They commute, and the cyclic trace vector is separating for the left von Neumann algebra by cyclicity on the right. This gives a faithful normal tracial solution. The other enumerable test is existence of a finite solution, by trying each dimension over real closed fields.

Given $n$ choose a program $e$ total exactly when $n\in B$, by searching for the existential witness on each input. The parameter recursion theorem gives a program $a$ which on input $j$ halts if either of the following events occurs.

* The search for nonexistence of a tracial solution to $T_a$ succeeds.
* The program $e(j)$ halts and the finite-solution search for $T_a$ does not succeed in its first $j$ steps.

The fixed point can be obtained uniformly by specializing a two-input program on $(z,j)$ to its own index as $z$, with $a$ inside the rules replaced by the index of program $z$ specialized at $z$. If the first search succeeded, $a$ would be total, contradicting Lemma 2. If the finite-solution search succeeded, $a$ would then fail to halt on all sufficiently large inputs, contradicting the negative conclusion of Lemma 2. Thus neither search succeeds and $a$ is total exactly on $B$.

Take also the game $J$ of a program halting exactly on $A$. Combine $J,T_a$ by asking a pair of questions and requiring the players to choose the same game and to answer correctly for that game. One can always choose a fixed game. Conversely the sums of the answer projections tagged by the first game at different questions coincide, since each annihilates the complement of every other one. This common projection commutes with every answer projection. In either nonzero tag corner recover the corresponding game by fixing a question for the unused game. This preserves each model by §3. The combined game therefore has the respective predicates

$$
A,\qquad A\cup B=B,\qquad\mathbb N .
\tag{3}
$$

The finite witnesses on $A$ and the approximants on $B$ are adapted to blocks by choosing one branch. This argument allows zero answer projections.

## 5. From games to three colors without mixing bases

A quantum three-coloring assigns three projections partitioning identity at each vertex, with matching colors orthogonal across every edge. We need a graph $H$ having the three predicates (3) for its three-coloring equations. We also need special witnesses. On $A$ the color partitions should be adapted to blocks. On $B$ they should be adapted to blocks with **exact vertex partitions** and with matching-color edge overlaps tending to zero.

Use [Harris, Theorems 4.5 and 4.6](https://arxiv.org/pdf/2305.18116#page=15). Some of the displayed coloring formulas combine two projections from different questions. Even if each question separately has small blocks, their sum may have no such description. The following reorganization removes this difficulty.

Give every original question $x$ an interior answer label for each of its answers, using labels in $\{2,\ldots,k-1\}$ for $k$ sufficiently large. For each $x,a$ add a binary question $b_{x,a}$ with labels $1,k$ meaning yes and no. Impose the following relations on distinct questions.

* Invalid labels have zero projection. Implement this by forbidding the label against every answer to some other question.
* Against $x$, the answer to $b_{x,a}$ must report whether the answer at $x$ equals $a$.
* For each original forbidden pair $(x,a),(y,b)$ forbid the interior answer $a$ at $x$ against yes at $b_{y,b}$. This includes any original single-answer prohibition.

On equal questions impose just synchrony. The second rule forces the yes projection to be $p_{x,a}$, since each is orthogonal to the other's complement. Thus the three models are unchanged. To lift approximate witnesses, set the invalid projections to zero and use the actual indicator projections for binary questions. Among forbidden pairs, only those from the third rule can have nonzero overlap. These questions are still adapted to blocks.

Apply Harris's construction to these equations, keeping one direction of each distinct-question conflict as in his Proposition 4.2. His theorems give a coloring from a solution and recover a solution in a nonzero unital subalgebra from a coloring. The relevant unit and image generators are polynomials in the original generators, so the corner argument of §3 applies also in the matrix-approximable model.

To check the extra property of the forward map, use the formulas in [the proof of Theorem 4.6](https://arxiv.org/pdf/2305.18116#page=17).

* The triangle, the arrays $R_{\alpha,x}$ and the prisms use only constants and sums of outcomes from one question per vertex.
* In a distinct-question conflict between two interior labels or two endpoint labels, at least one projection is identically zero by the construction above. In the corresponding arrays $Q_{a,b,x,y}$, the only combinations of the two projections are their sum and the complement of that sum, besides individual projections, their complements and constants. Consequently the whole array uses only one question's partition. Its equations hold exactly.
* A conflict between an interior label and an endpoint label needs just the edge (4.7) of that paper. The color triples at its ends are $(p,1-p,0)$ and $(p',0,1-p')$ in the given color order. The only potentially nonzero overlap is that of $p,p'$.

Every resulting vertex therefore has an exact partition adapted to blocks, even in the approximants. Every edge overlap tends to zero, and they all vanish identically for the finite witnesses. This proves all claims about $H$.

## 6. Fixing the Lovász number and making the edges exact

For clarity we specify the last graph transformation and the results we use about it. Write $q=N/m$ with $m\ge2$, $N\ge2m+2$, by scaling. Make a graph $X$ with one triangle for each vertex of $H$ and join corresponding colors on adjacent triangles. Begin $G$ with the disjointness graph of the $m$-subsets of $[N]$. For each triple $T\subset[N]$ add the following collection of vertices, using a separate collection for each triple.

$$
U_{v,P},\quad W_{v,Q},\qquad v\in V(X),\qquad
P,Q\subset[N]\setminus T,\qquad |P|=m-1,\quad |Q|=m-2.
$$

Join each to the original sets disjoint from $T\cup P$ or $T\cup Q$ respectively. Join $U_{v,P}$ to $W_{v,Q}$ when $P,Q$ are disjoint. Join $U_{v,P}$ to $U_{w,P'}$ for $vw$ an edge of $X$ and $P,P'$ disjoint. There are no further edges.

By [Radius, §4, vector lemma and projection transfer](../UnlabelledSampling/Radius.md), since the unrestricted coloring exists, $G$ has the two prescribed Lovász and independence numbers and unrestricted tracial optimum $1/q$. In each of the three models a projection representation of $G$ with traces at least $1/q$ and zero edge products implies a three-coloring of $H$ in that model. Recall the argument. Equality in the least-eigenvalue bound for the disjointness graph forces the original projections to be sums of mutually orthogonal label projections $D_j$ of traces $1/N$. With $D_S=\sum_{j\in S}D_j$, for disjoint $P,Q$ the two corresponding projections at $v$ sum to $D_T+D_P+D_Q$ by orthogonality and trace saturation. Removing $D_P$ from the first leaves a projection in $D_T$ independent of $P$ by single-element exchanges using a common disjoint $Q$. The three colors now partition $D_T$ by the traces. Restriction to this corner preserves the model.

In particular, if $\xi_f(G)=q$, take a sequence with $D/r\to q$. Limiting normalized word moments give a matrix-approximable tracial solution at the threshold. Hence $n\in B$. A finite representation at $q$ gives a finite coloring, so $n\in A$.

For the matching forward direction let the color partitions of §5 be in dimension $d$. Use $N$ coordinate spaces of dimension $d$. At an original vertex take the corresponding coordinate spaces. At a triple $T$ and $v=(x,c)$ take on the three spaces of $T$ the direct sum $L_{T,v}$ of the projections for the three cyclic shifts of color $c$ at $x$, in a common cyclic order. This has rank exactly $d$. At $U_{v,P}$ append the coordinate spaces of $P$, and at $W_{v,Q}$ take the complement within $T$ of $L_{T,v}$ and append the coordinate spaces of $Q$.

All vertex ranks are $md$ in dimension $Nd$. Each vertex projection is adapted to blocks, since the operations were coordinate sums and complements. All edge overlaps vanish except possibly between two $U$ vertices from neighboring triangles. There the normalized overlaps tend to zero by §5. On $A$ they too vanish.

To make all blocks have size four tensor every projection with $I_4$. On each old block of size $s$ partition the four copies into groups of $4/s$ copies. In each group tensor the old basis with a Hadamard basis of size $4/s$ on the copies. This gives a Hadamard basis on four coordinates, and each old selected basis vector gives every corresponding tensor vector. Ratios and normalized overlaps are unchanged.

Finally let $D=4Nd$. For adjacent vertices with chosen bases $\mathcal U,\mathcal V$ of their ranges and projections $P,Q$,

$$
\sum_{u\in\mathcal U,\ v\in\mathcal V} |\langle u,v\rangle|^2
=\operatorname{Tr}(PQ)=o(D).
$$

Each nonzero inner product has absolute value at least $1/4$. Thus there are at most $16\operatorname{Tr}(PQ)=o(D)$ conflicting pairs. Delete their participating basis vectors at both ends, for all edges. The graph is fixed along the sequence, so each vertex loses $o(D)$ vectors. Delete further vectors to equalize ranks. This leaves valid subsets of the very same bases, now exactly orthogonal on edges, with $D/r\to q$. On $A$ no deletions were needed. This proves the table by (1).

The radius conclusions follow from [Radius, §§3–4](../UnlabelledSampling/Radius.md). In detail, reaching the threshold with arbitrary states forces a finite representation at that ratio. Approaching the threshold forces a matrix-approximable solution at trace $1/q$ by equation (5) there. In the other direction use $R=I_D/D$ and $X_i=P_i/r$. Their trace distances from $R$ equal $1-r/D$ and all edge distances equal one. For the center too one can use a complete four-coordinate Hadamard basis instead of the coordinate axes. Thus the same countable alphabet of unit vectors having exactly four entries $\pm1/2$ suffices, with a uniform law on a finite subset for each record. These preparations qualify for [the one-time realization in §7](../UnlabelledSampling/Radius.md), at any specified order at least two. The distance is on the recovered moment, with no claim of stability under errors in the scalar readings.

## 7. Logical sharpness and the size of the gap

For $p=\xi_f$ or $h_4$, the predicate $p(G)\le q$ has the form

$$
\forall k\ge1\ \exists D,r\ge1\quad
D/r<q+1/k\ \text{ and a representation exists at }(D,r).
$$

Fixed-size feasibility is decidable by real closed fields or, for $h_4$, a finite choice among block bases. Strict inequality $p(G)<q$ is enumerable. Thus equality is $\Pi^0_2$ even without the Lovász promise. For hardness choose $A=\varnothing$ and $B$ the totality predicate. Taking complements on the resulting family proves the strict-excess result. For the attainment assertion choose $B=\mathbb N$ and $A$ the halting predicate. Finite feasibility at some exact ratio $q$ is enumerable by the same fixed-size tests.

There is a further distinction between finding small witnesses and bounding small positive gaps. Write $0'$ for the halting oracle and $0''$ for its jump, the degree of totality.

**Corollary 3.** For either parameter, on the totality family just constructed, every integer function $g$ satisfying

$$
p(G)>q\ \Longrightarrow\ p(G)\ge q+2^{-g(|V(G)|)}
$$

obeys $0''\le_T 0'\oplus g$. In particular the halting oracle alone cannot give a positive lower bound as a function of graph order. A bound computable in $0''$ suffices even for all graphs. By contrast, a bound on the dimension needed to witness $D/r<q+2^{-k}$ whenever such a witness exists is computable in $0'$ as a function of graph order and $k$, and no computable bound works even when required only on the affirmative totality instances.

**Proof.** With $g$ given, the halting oracle decides whether a representation has ratio strictly below $q+2^{-g(|V(G)|)}$ by testing whether its enumeration succeeds. This decides totality. Conversely the second jump identifies all graphs of a given order with $p(G)>q$ by the displayed quantifier bound. On this finite list try successively smaller dyadic gaps, using the halting oracle to test for representations strictly below the proposed threshold. Eventually there are none.

For the dimension bound at fixed precision use the halting oracle to identify all graphs of the given order with a witness, then enumerate until one is found for each. If a computable bound worked even just on affirmative instances, testing all dimensions up to it at each $k$ and requiring success for every $k$ would give a co-enumerable test for totality. Indeed off the affirmative set some $k$ admits no witness in any dimension. This is impossible.

The lower-gap assertion applies also to the radius of unrestricted mixtures, with threshold $1-1/q$. Indeed existence strictly below a rational radius bound is enumerable. Truncate the spectral decompositions of each of the finitely many states and renormalize. This preserves exact edge orthogonality by containment of supports. Trace-norm convergence preserves any strict bound eventually, and all the finite ranges together span a finite-dimensional space. At each dimension the resulting existence question is semialgebraic, since diagonalization of real symmetric matrices and summation of absolute eigenvalues describe the trace norm. The same proof works under the uniform four-coordinate restriction on the laws, where one can enumerate all finite choices directly.

## 8. A field interpretation of the four-coordinate restriction

The same four-coordinate theorem holds over any field of characteristic zero or characteristic at least five if the allowed blocks are still signed matrices divided by two and orthogonality uses the standard bilinear form. Every inner product is one fourth of an integer between $-4$ and $4$. The zero tests and the unit diagonal on these columns agree exactly with the real tests. This transfers even the feasible finite pairs $(D,r)$ without change. The argument concerns this restricted class only. Allowing arbitrary vectors over such fields would remove the discrete inner product bound.
