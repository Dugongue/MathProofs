# Sixteen prescribed graph values modulo integers

For a graph $G$ take the two readings
$$
 p_j(G)=\sup\sum_v\tau(P_v),\qquad R_j(G)=(\sup\min_v\tau(P_v))^{-1}
$$
over orthogonal projections with zero products across edges. The trace is normalized. The models $j=\mathbb Q,q,a,c$ are rational matrices with standard form, complex matrices, tracial matrix ultraproducts, and arbitrary finite von Neumann algebras with faithful tracial state. Use both $G$ and its complement. There are sixteen real numbers. We prescribe their **values**, extending the [sixteen-degree theorem](../FixedGraphSpectra/Arithmetic.md) (A).

A left-c.e. real has a computable increasing rational approximation, allowing repetitions. Reverse the order for right-c.e. reals. Write $\mathcal L,\mathcal U$ for these classes.

**Theorem (fourth row conditional on the communication hypothesis in §1).** Modulo a separate integer in each coordinate, the following simultaneous prescriptions are possible on one finite simple graph, connected with connected complement. Entries for the graph and the complement are freely chosen.

| Model | Packing $p$ | Rank $R$ |
|---|---|---|
| $\mathbb Q$ | $\mathcal L$ | $\mathcal U$ |
| $q$ | $\mathcal L$ | $\mathcal U$ |
| $a$ | $\mathcal L$ | $\mathcal U$ |
| $c$ | $\mathcal U$ | $\mathcal L$ |

Outside row $a$ the conditions are also necessary. Under that hypothesis **tracial rank plus arbitrary integers ranges over all left-c.e. reals**. One can prescribe all eight ranks as exponential rates of projection colourings of OR powers by A, §5. The theorem makes no classification outside the displayed choices in row $a$. Separate integer translations matter, since the unshifted readings satisfy inequalities.

**Research inputs and scope.** The first three rows alone use the [three-score theorem](../BoundaryProfilesAndQueries/Limits.md) (L), including its research inputs. The fourth uses the compression theorem of [Lin, *MIPco = coRE*, Theorem 6.5 and §6.4, Table 2](https://arxiv.org/pdf/2510.07162#page=60), specifically the uniform communication bounds described in §1 below, and the tracial register construction of A, §2. The full statement is predicated on these cited inputs. We explicitly state where uniformity in Lin's argument is needed. Merely knowing that a game reduction is computable, even with a constant gap, would leave a gap in the proof. Sections 2–4 give a reduction from a precise short-message game hypothesis. Sections 5–6 also prove the first three rows without that hypothesis.

The key issue is cost. A supported error of size $\eta$ in a finite presentation can grow by $\exp(\operatorname{polylog}m)$ in testing digit $m$, since its output weight is $4^{-m}$. An arbitrary enumeration of game tables gives no such bound. Even writing the proposed prefix of $m$ digits in a test address is too expensive. We let local Boolean constraints assemble the entire game *from* the digits. In the soundness proof only one prefix needs to be split further at each step.

## 1. The communication input

Use the following property of a co-c.e. language $S$ on binary strings of length $l$. Write $b(l)=C(1+\log(l+2))^C$ with a fixed sufficiently large integer $C$.

* Each input gives a synchronous game with seed, question and answer lengths at most $b(l)$. Uniform deterministic procedures given the input and a seed compute the question pair, and given the input, questions and answers decide acceptance, in polynomial time in $l+2$. Seed strings may be padded, with uniform bits. Invalid answers can be mapped to a default, using a common padded alphabet.
* On $S$ there exist projection partitions in a tracial algebra such that every forbidden product at every sampled question pair is zero. Off $S$ every tracial family of partitions fails with probability at least $1/2$.

Here are details on obtaining this form from Lin. They also isolate the quantitative dependency for any alternative compression theorem. Use Lin's Theorem 6.5 with fixed level cutoff $k=8$ and large fixed time exponent $\alpha$. The input sequence will have level at most seven. We use its polynomial code generation, polynomial threshold in the initial runtime cutoff, preservation of perfect oracularizable strategies and preservation of commuting value at most $1/2$. In addition, use the sample and decision clocks of Table 2 in §6.4, last row and the complexity-bounds paragraph following the table. For fixed $\alpha,k$ these bound the compressed messages and sampling bits by $\log^{O_{\alpha,k}(1)}(n+2)$ **uniformly in the input verifier description**, with the constant-size trivial cases allowed. In the model of §6.2 the decision clock bounds the observable answer length. A separate universal simulation to evaluate a transition may cost polynomial time in the code size as well. We need no short description of the decision circuit itself.

For precision we spell out the size choice in [Lin, §§4 and 6.3.1, Pseudocode 6](https://arxiv.org/pdf/2510.07162#page=62). Hardwire the input into a machine $F$ halting exactly off $S$. Its code is polynomial in $l+2$. Use an initial index $N$ polynomial in $l+2$ and the self-referential verifier sequence $V(n)$ with the following priority order.

1. If $F$ halts within $n$ steps return the rejecting game.
2. If a search refuting existence of a perfect oracularizable synchronous tracial strategy at $V(N)$ succeeds within $\max(0,n-N)$ steps, return the accepting game.
3. Otherwise use the compressed verifier of $V$ at $n+1$.

Use trivial games of the allowed level, and the same branch decision for sampler and decider. Step 2 simulates the **entire** search including construction of the instance from its code within the indicated time. Searching for a refutation of this particular perfection property suffices. Include the commutations of answer projections on supported question pairs as in Lin's Definition 3.15. A finite game has such a perfect strategy iff all bounded tracial moment truncations for these relations, partition identities and forbidden products are feasible. One implication uses the moments of the strategy. Conversely compactness and tracial GNS give projections in a finite tracial algebra as in A, §1. The left and right actions on its trace space give the required strategy. Thus the refutation search is effective, regardless of the size of the tables. This variant of the search keeps the completeness hypothesis through the induction.

To see the polynomial size choice, self-description uses the usual program with a quoted template that reconstructs that template with its own quotation, the constants and the input inserted. This costs polynomial code length and time in $l+2,\alpha,\log(N+2)$ for fixed $k$, with the compression algorithm fixed once $\alpha$ is chosen. The branch simulations take time polynomial in $n,l+2,\log(N+2)$ with fixed exponent. The remaining cost is polynomial in code length and $\log^{O_{\alpha,k}(1)}(n+2)$ by the cited clocks and polynomial code generation. Equivalently use the runtime estimate in Lin, proof of Theorem 4.4, after Pseudocode 4. Choose $\alpha$ larger than the fixed polynomial costs in $n$. Then choose $n_0$ a sufficiently large polynomial in $l+2$ and take $N$ a polynomial majorant of the compression threshold in $n_0$ with $N\ge n_0$. These choices give runtime at most $n^\alpha$ for all $n\ge n_0$, since the appearance of $N$ in the code is only through its bit length, and fixed powers of $\log(n+2)$ are absorbed for large $n$. This verifies the runtime premise without treating the input as a constant of unbounded cost.

Step 2 cannot be the return branch for any $n\ge N$. At its first occurrence $n>N$, perfection propagates back to $N$ by compression, because no earlier step 1 can have fired either. This contradicts the refutation. Thus if $F$ halts, rejection at a sufficiently large index propagates soundness back to $N$. Otherwise a refutation would eventually be found if perfection failed at $N$. Consequently $V(N)$ has the desired promise. Its nontrivial branch uses the compressed game at $N+1$, hence the stated message sizes. At $N$ the search budget is zero, so evaluating one seed or answer check does not require expanding the game. A projection partition strategy in a tracial algebra is a commuting strategy by the left and right actions, so soundness applies to it.

In particular the uniform bounds here use the quantitative part of Lin's preprint as stated, without independently proving its compression steps. If one only assumes polylogarithmic runtime with an arbitrary description-dependent multiplicative constant, the communication input must instead be taken as a separate hypothesis.

## 2. Local tables for a moving input

Fix a right-c.e. $0\le x\le1$. Use §1 for the language of strings of $m$ base-four digits, written as $2m$ bits, encoding $y$ with
$$
 y/4^m\le x .
$$
The strict reverse inequality is enumerable. Use an expansion of $x$ ending in zeroes at a terminating value below one, and all threes at one. In particular a strictly larger prefix than the chosen one always fails, including at a terminating value.

Introduce threshold events $B_{t,j}$ for digit $t$ at least $j$, $j=1,2,3$. Impose nesting and pairwise commutation among all threshold events through $m$. Use unitary letters with square equal to identity, taking the positive event of the resulting sign. All following constraints use commuting Boolean tables on a bounded number of signs, including pairwise commutations.

At precision $m$ introduce a separate game answer event $P_{q,a}$ for each question and possible answer. Require a partition for each question, by pairwise disjointness and successive partial sums using additional events. Require every answer to commute with the prefix signs. For every seed $s$, possible questions $q,q'$ and answers $a,a'$ make a Boolean circuit for
$$
 g=[\text{the sampler on the prefix and }s\text{ gives }(q,q')]
    [\text{the decider on the prefix rejects }(q,q',a,a')].
$$
Use new gates for each such circuit. Require its output to commute with the two indicated answers. Form the two intersections with that output and require the intersections to be disjoint. This does not force the two answers to commute at an inactive guard.

Here and below the number of tests and letters at precision $m$ is at most
$$
 H_m=\exp(C(1+\log(m+2))^C)
$$
after increasing $C$. More importantly, their indices have polylogarithmic length in $m+2$ and their local descriptions are obtainable in time polynomial in $1+\log(m+2)$. Indeed the seed and the four strings are indices, while the proposed prefix is **data**. Use fixed one-tape machines for the two procedures of §1 with polynomial bounds in $m+2$. Make rectangular Boolean arrays for time and tape cells, with the finite head state included in the cell alphabet. Each local transition uses a fixed circuit in the three preceding cells and absorbing halts. The initial row uses the indexed seed and strings, constants, and the threshold signs converted by two-bit truth tables. Compare the output bits to the indexed question bits by a chain of gates. Looking up a gate uses only index arithmetic and access to one of these short strings. No step computes the game description in polylogarithmic time. Partial-sum indices need just a predecessor on an answer string. Padded array lengths and the message bound may use integer powers of the binary length of $m+2$.

Every finite set of these conditions can be satisfied by taking the true digits as scalars and tensoring together the required perfect tracial strategies. Only finitely many precisions are needed. The circuits then have scalar gates.

## 3. Linear error estimate

Write $r$ for support trace in a finite factor, with the ambient trace also used in a corner of trace $d$. Suppose all residuals at precisions through $m$ have support trace at most $e_m$, with $e_m$ nondecreasing. Replace each unitary sign by a reflection by taking identity off the kernel of its square defect. This changes the letter by rank at most its own defect. All tables retain residuals at most $O(e_m)$ by bounded size. We prove
$$
 \sum_{t\ge1}4^{-t}\sum_{j=1}^3 r(B_{t,j})
 \le dx+\sum_{m\ge1}4^{-m}H_m e_m , \tag{1}
$$
where $H_m$ may increase within the same growth class. Initial repairs can be included in this bound.

For one fixed false prefix let $J$ be the meet of its prescribed threshold eigenspaces. Its trace is at most $H_m e_m$. To prove this, intersect $J$ with the kernels of all gate residuals at precision $m$, losing trace at most $O(H_m e_m)$. On the remaining subspace every gate acts by its prescribed scalar. This follows in evaluation order, writing each gate equation as output minus a Boolean polynomial of the input events. In particular the output projection of each active guard acts as identity there.

Each answer has leakage out of $J$ of rank $O(me_m)$. Indeed the column of complementary sign projections has kernel $J$, and applying it to the answer on $J$ gives a column of commutator errors. For an active rejection the product of the two answers on $J$ therefore has rank at most $O((H_m+m)e_m)$. Replace the right guard on $J$ using the evaluation subspace, and before replacing the left guard charge the leakage of the right answer and the same subspace loss. Use the disjointness of the gated intersections.

For clarity, compress the answers to $J$. Each compressed projection has idempotence defect of rank $O(me_m)$ by the leakage bound. It is self-adjoint, so replacing eigenvalues outside $\{0,1\}$ by zero via spectral calculus costs at most that rank. Within a question the pair products have rank $O(me_m)$ and the sum differs from $J$ by rank at most $O(h(m+1)e_m)$ for $h$ answers, using the original partial sums. Intersect each range with the kernels of all earlier projections **before** those earlier projections are shrunk. This costs $O(hme_m)$ per projection and makes the resulting projections mutually orthogonal. Fill the remainder into the last answer, costing at most $O(h^2(m+1)e_m)$. Thus a genuine strategy on the corner has each forbidden product of support trace at most a polynomial in $m,H_m$ times $e_m$. Its ambient rejection probability is at most the same type of bound, since each pair contributes at most the support trace of its product and there are at most $h^2$ pairs per sample. If $r(J)>0$, the normalized rejection probability is at least $1/2$ by §1. This proves the asserted estimate for $r(J)$ after enlarging $H_m$.

Now split only the prefix equal to that of $x$, as in L, §2. At step $m$ refine its meet by the next three event choices one at a time. When splitting a projection $K$ by a projection $P$, the loss outside the two meets has trace $r((1-K)PK)$ by the kernel identity inside $K$. By the column argument this is $O(me_m)$ at each of at most seven splits. A nonnested pattern has trace $O(e_m)$ by its table. At most three strictly larger digits occur, each with the false-prefix bound just proved. On a smaller digit the entire remaining tail cannot cause positive excess over $x$. On any discarded part or larger digit the earlier digits agree, so the compressed trace excess of the series over $x$ is at most $4^{1-m}$ times its trace. This uses only the bound by identity on later events. The agreeing part after $m$ steps can have at most $4^{-m}d$ excess. Summation proves (1). In particular no branching cost exponential in the number of **input** digits occurs.

## 4. One tracial packing

We detail how (1) changes the construction of A, §§2.2–2.3. Its index and register arguments come from [the branching construction, §§3–5](../CommonKnowledge/Ranks.md). Use digit addresses $4(t-1)+j$ and put all other signs at distinct positive multiples of four by binary tuple encoding. Use the same address words $(T^hD_*T^{-h}X_*)^2$ at address $h$. A finite assignment of tracial signs at these addresses lifts as in A by the odd cyclic tensor array. Cyclic translation and doubling are implemented by the finite permutation group in a matrix amplification, with diagonal copies twisted by the inverse automorphisms. Thus the prescribed signs are all read on the same tensor site, with the same products.

The two binary checking branches propose and check a table index. Its bit length and local generation time are polynomial in $1+\log(m+2)$ by §2. Each report uses a bounded list of addressed words and a fixed Boolean table type. As in A, identify these words with named signs on the report state and impose the table there. Binary stacks and doubling of address shifts reach every test at precision $m$ in depth at most $C(1+\log(m+2))^C$. This is the only resource bound on the tests used by the register argument.

Use the same four copies per tail and three children $0,1,*$, but keep three address registers $Z_j$ initialized to $T^jD_*T^{-j}$ and conjugated by $T^4$ on the star branch. Use the three outputs
$$
 E_j=(I+(Z_jX_*)^2)W_*/2
$$
with the same flag $W_*$, killed by each checking branch. From A, §2.2, if the fixed comparisons have support errors at most $\eta$, the root trace is $d=1/4+O(\eta)$ and
$$
 e_m\le C\exp(C(1+\log(m+2))^C)\eta,\qquad
 r(E_j)=4\sum_{m\ge1}4^{-m}r(B_{m,j})+O(\eta).
$$
Indeed the copying identity there loses at most a constant times expression length times $\eta$ per substitution. Along a checking path lengths grow at most exponentially in depth, with the counter costs also at most exponential. Along the all-star path the expression length for each output grows only linearly, and its root term reads the corresponding threshold. No other terms survive. These estimates apply separately to the three fixed registers. Equation (1) gives $\sum_j r(E_j)\le x+O(\eta)$ because every fixed power of $\log(m+2)$ is $o(m)$.

Conversely take the finite prescriptions of §2 on all addressed signs needed through a fixed depth and the first digits through that depth plus one. The truncated trees of A, §2.2 with multiplicities $4^{s-t}$ at depth $t\le s$ and the finite counter approximants give uniformly bounded residuals tending to zero in support rank. The bottom weight is $O((3/4)^s)$. The three output traces sum in the limit to $x$. Their names are projections, so ordinary traces pass to the tracial ultraproduct, which gives exact comparisons.

Use the graph conversion of A, §2.3, giving each of the three positive output vertices one extra twin. For $b$ cliques the sum of the clique deficits $\Delta$ bounds all fixed comparison errors by $O(\Delta)$ by the sign and allowed-row argument there. Thus taking $K$ independent twins per vertex and selecting a largest-trace representative in each class gives the upper bound
$$
 K(b-\Delta)+x+C'\Delta .
$$
Choose $K>C'$. The exact tracial solution attains $Kb+x$. This proves
$$
 p_c(D)=Kb+x \tag{2}
$$
for a finite graph $D$. Integer translation now covers every right-c.e. input.

## 5. Separating the four models and converting to ranks

By L, part 1, three arbitrary left-c.e. values are realized as the first three packing readings up to separate integer translations. First add integers to order them, then apply that theorem. For all four readings use this graph $H$ and independently $D$ from (2).

As in A, §3 there is a graph $Z$ with $p_c(Z)=b_0$ integral and $p_a(Z)=b_0-\delta$ for some $\delta>0$. To recall the argument, encode games for a co-c.e. nonenumerable language by question cliques and rejection edges, deleting self-forbidden events. Perfect tracial strategies fill the cliques. If all perfect games allowed arbitrarily full matrix-ultraproduct packings, take an ultraproduct to get full cliques, flatten the ultraproduct and lift each question partition successively in matrix corners. This would give matrix strategies of success above $1/2$, an enumerable condition impossible on the negative instances. Hence there is such a separating graph.

Join $H$ padded by $\lfloor k(b_0-\delta/2)\rfloor$ isolates with $D$ padded by $k$ disjoint copies of $Z$. By A, §1 disjoint union adds packing values and complete join takes the maximum. For large $k$ the first graph wins in each of the first three models and the second wins in the fourth. All selected translations are integers.

To prescribe the four ranks independently of one another, use the [layer construction, §2](../TranscendentalGraphRanks/Proof.md). For $H$ with $n$ vertices take a clique of $n$ anchors and $n$ layers of $H$. Vertex $(i,l)$ is joined to all anchors except $l$. Across layers join vertices precisely when their first indices differ. For this graph $Y$,
$$
 R_j(Y)=2n-p_j(H) \tag{3}
$$
in all four models. Here is the extension to factors. For a packing on a space of trace one use $n$ copies as anchors and adjoin private spaces of trace $1-\tau(P_i)$ for each $i$. Give $(i,l)$ its packing space inside anchor $l$ plus private space $i$. These are projections of equal trace one before renormalization, giving the upper bound. Use amplifications and corners, with integer dimensions in finite models and diffuse factors in the other models as in A, §1.

For the converse shrink every projection to the common minimum trace $h>0$. Let $M$ be the complementary projection to the anchor sum, of trace $f=1-nh$. Project each layer space into $M$, using closed range supports. Among positions with both indices distinct these projections are orthogonal because the original spaces and their anchor components were orthogonal. Group positions by $l-i$ modulo $n$. Thus the total trace of projected ranges is at most $nf$. Intersecting each space with its own anchor loses exactly the trace of that projected range by polar decomposition. Some layer retains trace sum at least $nh-f$ in its anchor, so $p_j(H)\ge n-f/h=2n-1/h$. Over the rationals the corner is standardized by fourfold amplification as in A. This proves (3).

## 6. One graph for all readings

Use the separation argument of A, §4 with an integer choice of padding. For the chosen rows write
$$
 A(X)=(p_j(X),R_j(\overline X))_j,\qquad B(X)=A(\overline X).
$$
Disjoint union adds $A$ and maximizes $B$ componentwise. Complete join interchanges these rules. Obtain $U$ prescribing all desired packing readings modulo integers and $V$ whose complement prescribes the desired ranks by (3). Join $U$ padded by $9k$ isolates with $V$ padded by $4k$ disjoint pentagons. The latter padding adds $8k$ to packing and $10k$ to complementary rank since the pentagon has values $2,5/2$ in each model. For large $k$ the chosen entries therefore win, with integral translations even for the complementary ranks.

Append by disjoint union a clique larger than all current $B$ entries, making $B$ constant integral and translating $A$ by one. Construct $X$ this way with prescribed $A$ and independently construct $Y$ by complementing such a graph for prescribed $B$. Add isolates to $X$ until $A(X)$ dominates $A(Y)$. Substitute $X,Y$ and two singletons in order along a four-vertex path, adding all edges between consecutive parts. Both this graph $G$ and its complement are connected. By A, §4,
$$
 A(G)=A(X)+\mathbf1,\qquad B(G)=B(X)+B(Y).
$$
Indeed the first and third parts and deletion of the middle crossing give matching bounds for $A$. The first two parts and completion of all odd-even crossings give matching bounds for $B$. This proves the simultaneous assertion, including the three-row version by omitting the fourth throughout.

Finally the finite packing suprema are left-c.e. by rational enumeration or real closed field elimination. The tracial packing and minimum-trace suprema are right-c.e. by the bounded moment argument of A, §1. Taking reciprocals reverses the direction, proving necessity in the stated rows. No uniform procedure to recover arbitrary padding constants from one-sided names is asserted.
