# A growing hardness gap at depth three for partial circuits and formulas

## Statement

Let $N=2^q$ be the length of a partial Boolean truth table. Measure size by gate count, wire count, or formula leaf count in the AND/OR model with input literals. There exist constants $\kappa,\omega>0$ and one-sided randomized polynomial-time many-one reductions from SAT with the following properties, for each of the three measures.

* For satisfiable inputs a depth-three object of size at most the threshold $s$ agrees on every defined entry.
* For unsatisfiable inputs, with probability $1-o(1)$, every object of size at most $s(\log N)^\kappa$ agrees on at most a fraction $1/2+(\log N)^{-\omega}$ of defined entries. This side allows unrestricted depth.

In particular the exact minimization problems are NP-hard under these reductions, for each fixed depth bound at least three and also without a depth bound. Binary De Morgan formulas are covered in the unrestricted case by expanding ANDs and ORs into binary trees, retaining the same leaves. The three thresholds can be supplied for the same random partial table.

This targets [Hirahara's Problems 6 and 8](https://wiki.simons.berkeley.edu/doku.php?id=mc23:list-of-open-problems), [ProofAtlas 490](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) and [Werby's depth questions, Section 7](https://hexagonmath.org/pdf/2612.07651v1#page=10). Werby obtained randomized hardness at depths five for gates and six for wires. We adapt his masked-term method. The key change from the [constant-gap projection game proof](DepthThree.md) is that a label can occur in many accepting tuples of one constraint, and the chosen tuple can vary with the incident constraint. We handle both issues in one layer of clauses by regularizing degrees and reserving a short private part of each probe address. The new argument is independent of the walk estimate of [Tables](Tables.md).

## 1. An exact degree bound with small soundness

Let $l$ be the SAT length and $\Delta=\lfloor\log_2 l\rfloor$. Use the small-soundness PCP stated in [Werby, Appendix A](https://hexagonmath.org/pdf/2612.07651v1#page=11), following [Hirahara](https://ieee-focs.org/FOCS-2022-Papers/pdfs/FOCS2022-4Bu7jGV9xIcveUWYj3oWoi/551900a968/551900a968.pdf#page=7). We use fixed arity $D$, perfect completeness, soundness at most $\Delta^{-\eta}$, and alphabet size $Q\le\Delta^{C\eta}$ for an absolute $C$ and sufficiently small fixed rational $\eta>0$. Constant factors can be absorbed by weakening the soundness exponent and enlarging $C$. Take $\eta<1/16$ and $CD\eta<1/8$. Each of the $\nu_0$ constraints uses distinct variables, merging repetitions and padding with fresh ignored variables to the common arity if necessary. Give each constraint a list of its accepting tuples, repeating entries to reach a common length $T\le\Delta^{1/8}$. An empty list permits immediate rejection. This is the only external hardness input.

Put $W=\lceil\Delta^{1/4}\rceil$. Repeat each constraint $W$ times. A variable with $d>0$ original occurrences is replaced by $d$ clones with $W$ incidence places each. Match the $dW$ new occurrences to these places by a uniform random permutation, independently for each original variable. Thus the new system has
$$
              \nu=W\nu_0\text{ constraints},\qquad
              n=D\nu_0\text{ clones},\qquad nW=D\nu .
$$
Each clone is used exactly $W$ times. Index these occurrences by $i=1,\ldots,W$. All systems remain polynomial in $l$. For strict polynomial random-bit cost one may sort independent uniform keys of length $\lceil 4\log_2(2lD\nu)\rceil$ within each permutation, breaking ties deterministically. The probability of any tie is $o(1)$ and conditional on no ties the permutations are uniform and independent.

A satisfying labeling lifts for every choice. In a no instance, fix any clone labeling. The expected number of satisfied constraints is at most $\nu\Delta^{-\eta}$, since for each replica its labels have the distribution obtained by choosing one independent uniform clone per original variable. This uses distinct variables within a constraint. Expose the permutations one image at a time. Conditional futures for any two possible next images correspond by a transposition, affecting at most two replica predicates. The Doob martingale thus has differences bounded by two over at most $D\nu$ steps. Azuma's inequality bounds the probability of exceeding $2\nu\Delta^{-\eta}$ by
$$
             \exp(-\nu\Delta^{-2\eta}/(8D)).
$$
A union bound over $Q^{D\nu_0}$ labelings tends to zero, since $W\Delta^{-2\eta}\gg\log Q$. In what follows condition on a new system with this soundness in the no case.

Take a small fixed rational $\alpha>0$ with $(2D+1)\alpha<\eta$ and put $\gamma=\Delta^\alpha$. For any collection of at most $\gamma n$ clone-label pairs, fewer than $\nu/\gamma$ constraints have a tuple all of whose pairs belong to the collection. Otherwise the sum of list lengths over all constraint positions is at most $W\gamma n=\gamma D\nu$. At least $\nu/(2\gamma)$ covered constraints have total list length at most $2D\gamma^2$. Uniform independent choice per nonempty clone list, filling others arbitrarily, gives value at least $(2\gamma)^{-1}(2D\gamma^2)^{-D}>2\Delta^{-\eta}$, a contradiction for large inputs.

## 2. Uniform defined inputs

All logarithms below are binary. Let $M=2^r$ be the least power of two at least $(2l\nu Q)^{10}$, put $B=nM$, and let $R$ be the least power of two at least $B$. Then $\log B,r=\Theta(\Delta)$. For each of the $R$ copies and each clone-label pair choose an independent uniform table of $M$ bits. Use the parameters
$$
 \sigma=\tau=\kappa=\alpha/8,\qquad \omega=\alpha/16,
 \quad K\text{ a fixed integer with }K\sigma>6,\quad
 J=4\lceil\log\Delta\rceil .
$$
Let $k$ be the largest power of two at most $(\log B)/4$. For large inputs $r>J+\log k$. A slot $p=(t,a)$ consists of a tuple index $1\le t\le T$ and a position $1\le a\le D$. At constraint $e$ it refers to the clone at position $a$ and the label prescribed there by tuple $t$.

Valid addresses and inputs are encoded as follows. Every invalid or inconsistent encoding is undefined.

* Give a copy $b$ and constraint $e$ in binary. Include the corresponding clone names at each position $a$ and the local incidence numbers $i_a(e)$ as redundant fields.
* For each probe $h=1,\ldots,K$ use a common high string of $r-J-\log k$ bits, a common position vector of length $k$ with exactly one bit set, and one private string $z_{h,t,a}$ of $J$ bits per slot. A row address is the concatenation of the high bits, private bits and the binary index of the set bit, starting with index zero. The high and private bits identify a strip of $k$ positions. For each slot the $K$ addresses are independent uniform rows when the high strings, positions and private strings are drawn independently and uniformly.
* Include as redundant bits, for every $h,t,a$, bit index $j\le J$, $i\le W$ and $d\in\{0,1\}$, the indicators
$$
             [i_a(e)=i\ \text{ and }\ (z_{h,t,a})_j=d].
$$
  These require $O(KDTWJ)=o(\Delta)$ bits. They are fixed functions of the public constraint and seed, independent of the hidden tables and any satisfying labeling.
* Give $DT$ masked bits $x_p$. The mask at slot $p$ is the XOR of the $K$ table entries of its pair in copy $b$ at that slot's addresses. Write $y_p$ for $x_p$ XOR this mask. Define the output exactly when the $T$ parities of the blocks $(y_{t,a})_{a=1}^D$ agree. Use their common parity as output.

The length $q$ is $\Theta(\Delta)$, including all indicators. The valid encodings above the basic choices are unique. For each $b,e$ and seed there are exactly $2^{1+(D-1)T}$ admissible $x$ strings. A uniform defined input therefore uses independent uniform $b,e$ and seed choices, a fair output bit and independent uniform blocks of the prescribed parity before masking. The defined fraction is independent of all table data and at least $2^{-q}$. Both the table and this fraction can be produced in polynomial time.

## 3. Selecting different tuple positions with one OR

Fix a satisfying labeling. At each constraint choose a tuple $t(e)$ agreeing with it. On every defined input the output is the XOR of $m=D(K+1)$ bits, the $D$ chosen $x$ bits and their $DK$ table probes. Take an OR over $b$ and odd assignments to these $m$ bits. A middle AND tests the copy by literals and all the specified signs by bottom clauses. The number of these ANDs is $O(R)$ since $m$ is constant.

For each required $x$ sign at position $a$, use one clause per constraint $e_0$ saying that the input constraint differs from $e_0$ or the bit $x_{t(e_0),a}$ has the required sign. Each is an OR of $O(\log B)$ literals.

Fix a probe $h$, position $a$, clone $u$ and a candidate strip of the table for the chosen label of $u$. We can express the following mismatch as a single OR of $O(\log B)$ literals.

1. The input clone at $a$ differs from $u$, or the common high bits differ from the candidate high bits.
2. Alternatively, the private word for the chosen tuple differs from the candidate private word $z^*$.

For the second part, for each occurrence $i$ of $u$ at position $a$, let $e_i$ be its constraint. Include the $J$ redundant indicators with indices
$$
        (h,t(e_i),a,j,i,1-z^*_j),\qquad 1\le j\le J.
$$
If the clone matches, exactly the block of the current incidence is eligible to contribute. Its disjunction is precisely the private mismatch. The total number of these literals is at most $WJ=o(\log B)$. This is where a bound on occurrences is needed. The table for $u$ is fixed across occurrences even though the chosen tuple index may change.

For any required probe sign we now have three counts.

* **Gates.** For each $h,a,u$ and individual row make a bottom OR of the strip mismatch with the negated position bit of that row. Feed it to a middle AND exactly when the value in that row in its copy has the wrong sign. Only the requested row has false mismatch. These gates are shared across copies and signs. Together with the shared $x$ clauses they cost $O(B+\nu)$ gates, giving $O(R)$ total.
* **Wires.** For each $h,a,u$ and strip, make a bank of bottom ORs consisting of the strip mismatch with the disjunction over a subset of positions, for every subset. Feed the one with the set of correct positions to the corresponding middle AND. This imposes the desired sign exactly. The bank costs $O((B/k)2^k\log B)$ wires and the $x$ clauses cost $O(\nu\log B)$ before fanout. Each middle AND takes $O(B/k+\nu+\log B)$ wires, giving $O(RB/k)$ total, since $2^k\le B^{1/4}$.
* **Leaves.** Build just the required clauses in the wire construction and inline each use separately. Each of $O(R)$ middle terms uses $O((B/k+\nu)\log B+\log B)=O(B)$ leaves. The total is $O(RB)$.

Thus we may use sufficiently large fixed integral multiples of $R,RB/k,RB$ as the respective public thresholds $s$. For all large inputs these quantities are integers. No threshold depends on a satisfying labeling.

## 4. Shared addresses and the no case

First consider a fixed predictor for an XOR of $K$ entries of a random $M$-bit table, given $K$ independent uniform addresses. The probability that its agreement is at least $1/2+\Delta^{-2}$ is at most
$$
                    2^{-c M\Delta^{-2\sigma}}
                    \tag{1}
$$
for some absolute $c>0$ and large inputs. Indeed two tables with relative distance within $\Delta^{-\sigma}$ of $1/2$ have encoded signs of absolute correlation at most $(2\Delta^{-\sigma})^K\le\Delta^{-5}$. As in [Tables, Section 1](Tables.md), summing the signs for a family of $d$ successful tables with all distances in this interval gives $4d^2\Delta^{-4}\le d+d(d-1)\Delta^{-5}$. A maximal such family of size $O(\Delta^4)$ and its complements cover all successes by Hamming balls of relative radius $1/2-\Delta^{-\sigma}$. The binomial tail bound proves (1).

Fix a total predictor for the whole output on one copy. At each constraint separately, use the uniform defined sample of Section 2. Process the slots in order. Replace the mask by a fresh fair bit if the decrease in success against the original sampled output would be at most $\Delta^{-2}$, retaining it otherwise. After all tests the loss is at most $DT\Delta^{-2}\le 1/\Delta$ for large inputs.

At a retained slot fix by averaging the unmasked bits, output, any earlier independent replacements and the other slots' private strings. The common highs, common low positions and the current slot's private strings remain free and constitute its $K$ independent uniform addresses. The two hypothetical values of this mask can be tried against the predictor. Guess the value giving a correct output if unique, breaking ties by a fair coin. The advantage over a fair guess equals the improvement over a fair replacement, pointwise before averaging over the free addresses. Fix one tie bit by averaging. This gives agreement at least $1/2+\Delta^{-2}$ with the encoded mask. Redundant bits are regenerated from the free and frozen inputs.

The issue is what information about other tables this predictor needs. For every other unreplaced slot its private strings are now fixed. Each of its $K$ lookups is therefore a function of just the corresponding common high and low coordinates, with domain size $M/2^J$. Even if the same clone-label pair occurs twice, one can list all possible auxiliary functions independently. The mask is their XOR. Listing the $K$ functions separately costs $K M/2^J$ bits per slot. This avoids listing a function of the joint address tuple.

For the fixed original predictor, enumerate all resulting predictors of a particular pair's encoding without access to any table. Include the choices of constraint, tested slot, frozen bits, replacement flags and all auxiliary functions. The logarithm of the list size is
$$
 O\bigl(\Delta+DTK M/2^J\bigr)=o(M\Delta^{-2\sigma}).
$$
Thus the event that some member predicts the given pair's mask with the required advantage has probability at most $2^{-c M\Delta^{-2\sigma}/2}$ by (1). This event depends on that pair's own table alone. The events across pairs are independent, although the actual retention decisions can be dependent.

Let $V$ be the union of the pairs retained at any constraint of this copy. If a constraint has no tuple entirely in $V$, each unmasked parity block has at least one position masked by a fresh independent bit at the end of the tests. The final observation is independent of the output, even conditioning on the seed, so final success is $1/2$ there. Section 1 now implies that success above $1/2+2/\gamma$ requires $|V|>\gamma n$. A union bound over at most $2^{nQ}$ collections and the independent necessary events give probability at most
$$
                 2^{-c' B\Delta^{\alpha-2\sigma}}
$$
for some $c'>0$ and large inputs.

## 5. Direct product and scope

For a fixed predictor on all the copies, success above $1/2+\Delta^{-\tau}$ forces at least a $\Delta^{-\tau}$ fraction of copies to exceed $1/2+2/\gamma$. Indeed the excess is at most $2/\gamma$ plus half that fraction. The copy restrictions are fixed and the table data are independent conditional on the public system. The probability bound becomes
$$
 2^R 2^{-c' RB\Delta^{\alpha-2\sigma-\tau}}
 \le 2^{-c'' RB\Delta^{5\alpha/8}}.
$$
Use [Circuits, Section 3](Circuits.md) for the description counts. At size $\lceil s q^\kappa\rceil$ the logarithms of the numbers of opponents in the three respective models are
$$
 O(RB\Delta^{2\kappa}),\qquad
 O(RB\Delta^\kappa),\qquad
 O(RB\Delta^\kappa\log\Delta).
$$
All are little-oh of the negative exponent. Taking the union bound simultaneously in all three models, and adding the failure probability from Section 1, proves the assertion since $\Delta^{-\tau}\le q^{-\omega}$ for large inputs. Finite initial lengths and immediate decisions can be handled as in Circuits, Section 2.

The paired-literal encoding gives the corresponding monotone partial problems. The completion of [Circuits, Section 4](Circuits.md) also yields depth-three hardness with the growing size gap on **total** tables at every fixed rational error strictly between zero and one half. Place the extra active-region CNF directly in every middle AND. Even copying all its clauses costs $O(R\,\mathrm{poly}(\Delta))$ wires or leaves, absorbed in the bounds. For gates the clauses are shared, costing only $\mathrm{poly}(\Delta)$ additional gates. The enlarged input length remains $\Theta(\Delta)$ and the restriction and noise counts in that argument apply unchanged. This says nothing about exact total minimization.

The permutation step can be made deterministic as explained below. The choice of independent tables still uses randomness. None of these results supplies a deterministic NP-hardness reduction.

## 6. Deterministic regularization by walks

This is an alternative to just the permutation step in Section 1. It gives exact regularity in polynomial time with a possibly smaller positive $\eta$ and $W\le\Delta^{1/4}$, leaving the rest of the proof unchanged.

For every positive integer $d$ take a symmetric nonnegative integral matrix of row sum 64 on $d$ points whose normalization $P$ has norm at most $\rho=127/128$ on the mean-zero subspace. Here is a construction. For $d=1$ use the single entry 64. Otherwise take the explicit degree-eight graph on $m^2$ points, $m=\lceil\sqrt d\rceil$, with second adjacency eigenvalue at most $5\sqrt2$ in [Hoory, Linial and Wigderson, Theorem 8.2](https://www.ias.edu/sites/default/files/math/csdm/05-06/shoory_expander_graphs_and_their_applications.pdf#page=69). Partition these points into $d$ nonempty sets of sizes at most four. Sum the adjacency entries across the corresponding pairs of sets and top up the diagonal to give row sum 32. Call the resulting matrix $A$. The matrix used is $A+32I$.

Indeed for a mean-zero vector $x$ on the $d$ points, its lift $y$ to the original points has
$$
 x^\top(32I-A)x
 \ \ge\ (8-5\sqrt2)\min_c\sum_j(y_j-c)^2
 \ \ge\ (8-5\sqrt2)\sum_i x_i^2.
$$
The first quadratic form is the original graph energy since diagonal additions contribute nothing to differences. The second inequality follows by using each nonempty set at least once in the sum and then minimizing. The spectrum of $A$ lies in $[-32,32]$, so $P=(A+32I)/64$ is positive semidefinite and has the asserted gap.

For each variable of degree $d$, index its occurrences and clones by these $d$ points. At an occurrence use all length-$t$ walks from its index to choose a clone, counting multiplicities. For every original constraint take the Cartesian product of these choices over its $D$ variables. This gives $W=64^{Dt}$ replicas. Every clone occurs exactly $W$ times since $P^t$ has column sums one and the other $D-1$ positions contribute $64^{(D-1)t}$ choices. Completeness holds as before.

For a fixed clone labeling let $\mu$ be its uniform label distribution at a given variable and let $\mu_i$ be the distribution seen after walking from occurrence $i$. Applying $P^t$ to the centered indicator of each label and summing over labels gives
$$
 \frac1d\sum_i\|\mu_i-\mu\|_2^2
 \le \rho^{2t}\sum_a\mu(a)(1-\mu(a))\le\rho^{2t}.
$$
Thus the mean total variation distance is at most $\sqrt Q\,\rho^t/2$. The variation distance between product laws is bounded by the sum of the coordinate distances by telescoping. Averaging over constraints costs at most $D\sqrt Q\,\rho^t/2$. Independent labeling from the variable marginals has expected value at most the original soundness. Consequently the new value is at most $2\Delta^{-\eta}$ if the displayed variation cost is at most $\Delta^{-\eta}$.

Take the least nonnegative $t$ satisfying that inequality, which can be tested using powers and rational comparisons after clearing the fixed rational exponents. We have $t\le O_D(1)+((1+C/2)\eta\log\Delta)/\log(1/\rho)$. After shrinking the original fixed $\eta$ if necessary this gives $64^{Dt}\le\Delta^{1/4}$ for all sufficiently large inputs. The construction is polynomial in the input length. It does not require any further PCP theorem.
