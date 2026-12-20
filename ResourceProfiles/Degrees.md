# A two-way representation theorem for computational interfaces

## Interfaces and statement

Let stock be $x\in\mathbb N^d$, publicly supplied. Give each named channel $i$ a grade $h_i(x)$ in $0,1,\ldots,\omega$, with an additional bottom value off. Use finitely many channels, or a computably indexed sequence. Assume a total computable grade function, monotone in stock. Finite diagrams can be specified by the minimal stock vectors for each threshold. Write $F_{i,k}$ for the upward set where the grade is at least $k$, including $k=0$ for presence. For countably many thresholds we require the actual grade to be computable, including recognition of $\omega$.

**Theorem.** There is one choice of data streams $R_i$ and raw threshold witnesses $W_{i,k}$ working simultaneously for all these diagrams. At a live channel expose its indicated jump of $R_i$ and all witness streams for attained thresholds. At stock $x$ the engine presents a tagged decision language $E_h(x)$. For two diagrams the following conditions are equivalent.

1. $F^h_{i,k}\subseteq F^g_{i,k}$ at every channel and threshold.
2. There is one computable translator, taking stock and a query, that many-one reduces $E_h(x)$ to $E_g(x)$ at every stock.
3. At every stock there exists even a possibly stock-dependent Turing reduction $E_h(x)\le_T E_g(x)$.

Thus the equivalence also holds for intermediate simulation conventions lying between 2 and 3. The reduction in 2 needs just one target query. The theorem concerns a deliberately constructed family with fixed external information sources. Finite switches alone cannot supply arbitrary noncomputable streams.

## Construction

Use the usual jump $H_0(R)=R$, $H_{n+1}(R)$ the halting set of machines with oracle $H_n(R)$, and $H_\omega(R)$ the tagged join of all finite levels. Include constant yes and no queries.

First consider **one common depth** $a(x)$ above a set of enabled streams $I(x)$, with a single language
$$
 H_{a(x)}\left(\bigoplus_{i\in I(x)} R_i\right).
$$
Use zero for absent columns and retain their indices. Choose the streams so that for each $i$,
$$
 R_i\not\le_T H_\omega\left(\bigoplus_{j\ne i}R_j\right).
$$
Indeed use independent fair bit streams. For fixed other streams only countably many possible values of $R_i$ are computable from the displayed oracle. Each has measure zero. The events are measurable since finite jumps are Borel by countable unions of finite computation conditions and complements, the join is Borel, and equality to a functional output is a countable conjunction of convergence conditions. Fubini and countable subadditivity suffice.

For this common-depth model the exact order is
$$
 (I,a)\le (J,b)\quad\Longleftrightarrow\quad
 I\subseteq J\ \text{and}\ a\le b .
$$
Here and below the left side denotes Turing reducibility of the presentations at a fixed stock. Assume decidable memberships at that stock, uniformly computable for the compiler. A missing stream contradicts independence even at target depth $\omega$. There is a subtlety about depth. If $I\subsetneq J$, the target has extra information. To force strict depth comparison choose the streams **jointly low at finite levels in the following sense**.

### Why extra columns cannot pay for a jump

Write $X$ for the join of **all** columns. For almost every $X$ and each $n$,
$$
 H_n(X)\equiv_T X\oplus H_n(\varnothing),\qquad
 H_{n+1}(\varnothing)\not\le_T X\oplus H_n(\varnothing).
$$
Here are the details. For fixed $Z$, the event that machine $e$ halts on its designated input with oracle $X\oplus Z$ is a $Z$-effectively open union of cylinders. Using $Z'$ choose a finite stage whose measure differs from the final one by at most $2^{-e-1}$ by asking if some later stage exceeds this tolerance. Summability implies that almost every $X$ makes just finitely many errors on these finite approximations. Hardwire their indices. Hence $(X\oplus Z)'\le_T X\oplus Z'$ almost surely, with the reverse reduction immediate. Iterate over the countably many ordinary finite jumps.

For the second assertion, if a fixed functional computes $Z'$ from $X\oplus Z$ on a set of positive measure, some cylinder has conditional success probability above one half (approximate the measurable success set by finite unions of cylinders). Hardwire this cylinder. On each input enumerate, relative to $Z$, the cylinders giving each output until one output exceeds half its measure within the fixed cylinder. This computes $Z'$, impossible by diagonalization. Take the countable union over functionals and levels. These full-measure requirements are compatible with independence.

Consequently even the jump at level $b+1$ of the empty set is unavailable from **all** columns at finite depth $b$. This proves the claimed depth necessity. Sufficiency follows by masking absent columns and translating halting programs by oracle simulation, iterating through finite jumps. A membership query becomes a halting query by halting just on yes. At limit depth tag the required finite query, translating a supplied tag when both sides have limit depth. These are uniform many-one translations, with no use of the nonuniform finite error lists.

### Independently graded channels

Use a disjoint stream $R_i$ for each channel. Present $H_{h_i(x)}(R_i)$ on live channels and answer no elsewhere. To protect a lower grade from **other channels at higher grades**, add independent witness columns $W_{i,k}$, one per threshold, accessible as raw tagged bits exactly when $h_i(x)\ge k$. Use the independence construction above on the combined list. This extra information is part of the specified interface. It is unnecessary in the common-depth theorem.

An inclusion of all threshold regions permits copying any live witness query, translating a jump query upward as before, and returning constant no for unavailable queries. Conversely a missing threshold exposes $W_{i,k}$ in the source. The complete target is computable from the $\omega$ jump of the join of every stream except this one, since its grade table is computable and the reduction of finite jumps to the corresponding jumps of a larger oracle is uniform. This contradicts independence. This proves all three implications. Independent witnesses matter here since a different channel at high grade may already answer lower arithmetic questions.

### Consequences for n-tomies

* Every computable partial order occurs already at depth zero. Enable precisely the principal downset of the selected element, using one column per element. Inclusion reflects the order by testing the element itself. No effective enumeration of all partial orders is needed.
* In the common-depth model, even arbitrary branching by stream sets crosses with an actual strict arithmetic ladder up through the join of all finite jumps. For example a single stream at level one and two streams at level zero are incomparable. One side lacks the second stream, the other lacks the ordinary halting set.
* For a fixed finite menu of channels and levels, the simulator preorder modulo mutual translation is exactly the lattice of monotone grade diagrams. Pointwise maximum and minimum are its join and meet **within this menu**. Maximum is also an ordinary tagged join up to uniform reductions (choose the larger live grade per channel, and route the witness queries likewise). We make no ambient Turing meet assertion. In the common-depth model joining inputs before jumping is a distinct operation.
* With a fixed computable well-order and effective fundamental sequences one may iterate jumps beyond $\omega$ by joining earlier levels along the sequence at each limit. Each successor strictly increases degree and each limit dominates every earlier level by cofinality and induction. This gives a longer single chain. The finite-level measure argument above makes no transfinite product claim.
