# A fixed postintervention independence query on finite alphabets

## 1. What is being decided?

[Weinstein and Blei](https://www.jmlr.org/papers/volume27/25-0899/25-0899.pdf#page=36) ask for completeness of identification in hierarchical causal models. The distinction between finding a functional and deciding whether to look for one is important for [ProofAtlas 485](https://www.proofatlas.ai/open-problems/). [Sun, Theorem 1.1 and Sections 4–6](https://aixiv.online/html/2612.10717v1) treats Borel functions of regime laws by infinitary separation, gives bounded-support algorithms and obtains global hardness with variable events or program descriptions of policies. The [earlier countable-alphabet construction](../AtlasExactQuestions/Hierarchy.md) uses a fixed event on a countable set of row symbols.

Here all physical alphabets are finite. The price for this change is a different target. We ask whether two recorded quantities are **independent after intervention**, expressed as a Boolean function of the law of one observed subunit node. A single fixed polynomial observation rule suffices. The set of regime laws satisfying the test is closed in the weak topology. There are no tests of tree membership in that rule.

**Theorem.** There is one graph with two unit bits and two finite subunit nodes, and one fixed independence query, for which global identification is lightface $\Pi^1_1$-complete under computable many-one reductions. The only input is a positive dyadic rational $2^{-n}$ in a fixed affine family of explicitly given strictly positive row tables. The graph has no hidden subunit and the required treatment and row positivity assumptions hold. Moreover,

* on every compatible observation supported on finitely many points the answer to the independence query is false, for every input,
* whenever global identification fails, two models with a common **countably** supported observation witness failure.

Thus finite tests at every support size together can miss a global failure. The query is a property of a distribution. This result leaves open the narrower question in Sun's Section 6 concerning identification of an entire node law or an ordinary event probability with explicit finite data. In particular, the finite-support reduction of the earlier note for recoverable tables and linear event probabilities does not apply to this test.

In the limiting experiment, $Q_A$ is the random probability vector of a subunit $A$ in a unit. The law of $Q_A$ specifies the joint experiment of drawing that vector and sampling a single row from it. The two quantities below use only these data. Global identification means that two admissible models with equal observational laws always agree on the truth of independence. A false answer to the independence query can be globally identified.

## 2. A finite transition relation with an acceptance condition

Use a uniformly recursive family of downward closed trees $T_n$ of finite strings of natural numbers, containing the empty string, such that the set of indices of well-founded trees is $\Pi^1_1$-complete. Such a family follows from effective analytic normal form, as in [Marks, Effective Descriptive Set Theory](https://math.berkeley.edu/~marks/notes/edst_notes3.pdf). For instance, at length $m$ check for any rejection of any prefix by the indexed tree tester during $m$ steps, always admitting the empty string. This gives uniform finite tests and preserves infinite branches on indices of total tree testers. Well-founded means having no infinite branch.

We describe a fixed directed relation of legal edges between states in a finite-dimensional cube. Its edge set, including a mark bit on each edge, is given by a finite Boolean combination of rational linear comparisons. Its source and successor projections are denoted by $s(e)$ and $t(e)$. Its starting state $o_n$ depends affinely on $2^{-n}$. Edges have an extra time coordinate in their states, initially $1$, always strictly positive, and halved at each step.

A fixed nondeterministic machine generates a natural number one unary stroke at a time, choosing either to add a stroke or to finish the number. It appends the number to its current string, initially empty, and tests membership in $T_n$. Rejection halts with no outgoing edge. Success enters a delay phase and then starts the next number. A delay has a freely chosen finite positive length. Precisely the steps of the delay are marked. There is an infinite path from $o_n$ with infinitely many marks exactly when $T_n$ has a branch. Infinitely prolonging a guess produces no further marks.

Here are coding details to verify the stated finite linear format.

1. Use finitely many rational values for finite control. An initial register $2^{-n}$ is doubled until it reaches one, writing one unary input stroke per doubling. This supplies the index to a fixed machine for the uniform tree test.
2. A tape is represented by two stacks and a current symbol. Use nonzero digits $1,\ldots,b-2$ in a fixed sufficiently large integer base $b$ to encode a finite stack by $\sum_{i=1}^m d_i b^{-i}$ with its top first. The empty stack is zero. Detect the top digit $j$ by the interval $[j/b,(j+1)/b)$. Pushing $j$ maps $z$ to $(j+z)/b$ and popping it maps $z$ to $bz-j$. An empty pop supplies a blank. Moving the head pushes the written symbol on one stack and obtains the new symbol from the other. Extra tapes use additional pairs. Thus finite control, guards and affine equalities implement the required machine. Only genuine stacks arise from the given start.
3. At entry to the delay choose a coordinate $h\in(0,1]$ freely. While $0<h<1/2$, a marked edge doubles it. At $h\ge1/2$ one final marked edge exits and clears the register. Every entry value gives finitely many marked steps and $h=2^{-k}$ gives exactly $k$ steps for $k\ge1$. The delay never alters the simulated tapes.

All unmentioned registers are held fixed or reset to chosen constants. The initial registers other than the input are fixed. The time coordinate can be updated on every edge independently of the computation. Invalid real encodings elsewhere in the relation do not matter, as the next argument forces paths from the prescribed start.

## 3. A finite-mass balance equation

Let $\lambda(e)$ be $1/2$ on marked edges and $1$ elsewhere. For a probability $\mu$ on legal edges consider the equality of probability measures on states
$$
 s_\#\mu = t_\#(\lambda\mu)+c\,\delta_{o_n},
 \qquad c=\int(1-\lambda)\,d\mu .
 \tag{1}
$$
Here a subscript $\#$ denotes pushforward.

**Lemma.** Equation (1) admits a probability solution exactly when the tree has an infinite branch. Every solution has infinite support, and a countably supported solution suffices whenever a solution exists.

For necessity write $\nu=s_\#\mu$. The reset mass $c$ is positive. Otherwise $\lambda=1$ almost surely and the two sides would have different means of the strictly positive time coordinate, since every step halves it. Disintegrate $\mu$ over its source as $\nu(dx)P_x(de)$ and define a substochastic kernel
$$
                   D(x,C)=\int\lambda(e)\mathbf 1_{\{t(e)\in C\}}P_x(de).
$$
All spaces are standard Borel and disintegration is available, for example by the [regular conditional measure theorem](https://arxiv.org/pdf/1807.09078#page=9). Off a full $\nu$-measure set of valid conditional laws use any probability on edges. Iteration of $\nu=c\delta_{o_n}+\nu D$ gives
$$
                   c\sum_{i=0}^m\delta_{o_n} D^i\le\nu
                   \qquad(m\ge0).
 \tag{2}
$$
Starting at $o_n$, successively sample an edge from $P_x$ and move to its successor, using the [Ionescu–Tulcea extension theorem](https://arxiv.org/pdf/1311.3066#page=2). The distribution at step $i$ weighted by the product of the preceding $\lambda$'s equals $\delta_{o_n}D^i$, by induction. All finite products are positive. By (2) the actual states at every step therefore have laws absolutely continuous with respect to $\nu$. In particular the source of the sampled edge is the current state almost surely throughout. Taking masses in (2) gives
$$
             \mathbb E\sum_{i\ge0}\prod_{j<i}\lambda(e_j)\le 1/c.
$$
A path with finitely many marks has divergent sum. Hence almost surely this is a path with infinitely many marks, giving the claimed branch. Also $\nu$ has positive mass at every time $2^{-i}$ by (2), ruling out finite support.

For sufficiency fix a branch. Let $g_0$ be the number of unmarked steps until the first delay, and $g_i$ the number of unmarked steps after delay $i$ until delay $i+1$, for $i\ge1$. Each is finite and independent of the delay lengths. Choose length $k_i\ge1$ at delay $i$ so $2^{-k_i}g_i\le2^{-i}$. On the resulting path let $w_0=1$ and $w_{j+1}=\lambda(e_j)w_j$. The total weight of the initial segment is $g_0$, each later unmarked gap contributes at most $2^{-i}$, and delay $i$ contributes at most $2\cdot2^{-(i-1)}$ by geometric summation. Hence $Z=\sum_{j\ge0} w_j$ is finite. The probability
$$
                  \mu=Z^{-1}\sum_{j\ge0} w_j\delta_{e_j}
$$
satisfies (1) by telescoping with $c=1/Z$. The delay is needed because arbitrarily long gaps can separate consecutive successful tests.

## 4. A fixed finite graph and a single observable rule

Use $a$ coordinates for an edge $e$ including source, successor and mark bit $m(e)$. Write the legality constraints, **including all cube bounds**, as a finite disjunction of conjunctions of rational linear comparisons. We first lift this relation to polynomial equations with a few extra positive coordinates. For every strict test $L(e)>0$ use a fresh variable $u>0$ and the equation $u=L(e)$. For every weak test $L(e)\ge0$ use a fresh $u>0$ and $(u-1)^2=L(e)$. Scale each affine $L$ by a positive rational so $|L|\le1$ throughout the cube. Equalities are kept as equations. Take the product over disjuncts of the sum of squared residuals in that disjunct. Call this polynomial $P(e,u)$.

Thus $P(e,u)=0$ with all auxiliaries positive implies legality, even if the arguments were not originally restricted to the cube. Every legal edge admits such witnesses with $0<u_i\le2$, taking $1+\sqrt{L}$ for a weak comparison and one for each unused auxiliary. Let $m$ be the total number of edge and auxiliary coordinates.

Let $U$ be one hidden unit bit, $X$ an observed unit bit with parent $U$, $Z$ an observed subunit with unit parents $U,X$ and row alphabet $\{1,\dots,m+1\}$, and $A$ an observed subunit with only the subunit parent $Z$. Set $X=1$ and replace the conditional table of $A$ by the following table $b_n$. The row of $A$ is a triple $(B,C,J)$ with two independent fair bits and a categorical symbol $J$ in $\{1,\dots,m+2\}$ independent of them, conditionally on every value $z$ of $Z$. Choose a constant $\beta=1/(4D)$ with $D$ a power of two greater than $m+2$. The probabilities for $J$ are
$$
 b^J_n(i\mid z)=\beta(1+\mathbf 1_{\{z=i\}})\quad(1\le i\le m),\qquad
 b^J_n(m+1\mid z)=\beta(1+2^{-n}),
$$
and the last probability is the balance to one. These intervention entries are strictly positive dyadic numbers.

Require positive probability for $X=1$ at almost every natural hidden input, positive probability of the entire prescribed table $b_n$ at $A$ and strictly positive row masses for $Z$ almost surely. These are original mechanism and subunit positivity in the terminology of [Sun, Section 2](https://aixiv.online/html/2612.10717v1). Finite unit alphabets also permit the lifts in that paper.

Let $p$ be the random table at $Z$ under intervention and $q=Q_A$. The $J$-marginal of $q$ gives
$$
                p_i=q_J(i)/\beta-1\quad(1\le i\le m),
 \qquad       r=q_J(m+1)/\beta-1=2^{-n}.
$$
For a fixed $\epsilon=1/(4m+4)$ decode $e_i=p_i/\epsilon-1$ for $i\le a$ and $u_i=p_{a+i}/\epsilon$ for $i\le m-a$. Every legal edge with the witnesses just described can be encoded by a full-support vector $p$ using the last symbol for the balance. Conversely, under intervention the auxiliary entries are strictly positive almost surely. Indeed positivity of $X=1$ given $U$ ensures that the interventional $Z$ table law is absolutely continuous with respect to its natural law given $X=1$, and the natural row-parent positivity condition at $A$ gives full support there. This strict positivity matters for the clock and delay tests.

Draw one row $(B,C,J)$ from $q$. Form the following vector statistic $Y$ using this row and $q$. With $o(r)$ the affine starting-state rule, put
$$
 Y=
 \begin{cases}
     (s(e),0), & B=0,\\
     ((1-Cm(e))t(e)+Cm(e)o(r),P(e,u)), & B=1 .
 \end{cases}
$$
The two rows of this definition are fixed polynomials in $q$ and the coin values. They are defined even for invalid edges by the displayed formulas, taking the state and mark projections on all real vectors. They contain neither the integer $n$ nor any test of tree membership. The target is the truth value of
$$
                         B\ \perp\ Y .
 \tag{3}
$$
Under intervention the coins remain independent and fair conditional on $q$. Independence forces $P=0$ almost surely by the last coordinate, thus enforcing legality. For a valid decoded edge law $\mu$, the two laws of $Y$ conditional on $B=0,1$ are exactly the two sides of (1). Thus (3) holds precisely for valid laws satisfying (1). In particular a well-founded tree makes the answer identically false.

### Rival models for every ill-founded tree

Let $\mu$ be the path law constructed in Section 3, considered also as a law on full-support tables by the affine encoding. Write $\xi=\varepsilon(\delta_{e_0}-\delta_{e_1})$ for a signed perturbation along the first two edges, with $\varepsilon>0$ so small that $\mu+3\xi$ and $\mu-\xi$ are probabilities.

Take $U$ fair and set the probabilities of $X=1$ to $1/4,3/4$ at $U=0,1$, respectively. In both models let $A$ always use $b_n$ naturally. In the first model use $\mu$ for the law of the table at $Z$ everywhere. In the second model retain that rule for $X=0$, and at $X=1$ use $\mu+3\xi$ and $\mu-\xi$ at the respective hidden values. Independent uniform seeds implement these laws. The construction uses the mixture weights in [Sun, Proposition 6.1](https://aixiv.online/html/2612.10717v1).

Under observation, conditional on $X=1$ the hidden values have weights $1/4,3/4$, so the perturbation cancels. The full observed joint law of $X,Q_{Z,A}$ agrees between the two models. Under intervention the hidden weights are $1/2,1/2$, giving laws $\mu$ and $\mu+\xi$. The latter fails (1). At time $1/2$ the mass of the source decreases by $\varepsilon$, while the mass arriving from time one increases by $\lambda(e_0)\varepsilon$. Reset affects only time one. Thus the two answers differ.

The common observation is countably supported. Conversely, if any admissible model has a finitely supported observation, its observed $Z$ marginal takes finitely many values almost surely. Positivity of $X=1$ given $U$ implies that the interventional $Z$ table law is absolutely continuous with respect to the natural table law given $X=1$. Indeed the latter mixes the very same conditional laws with strictly positive weights on each possible hidden value of positive prior mass. Its interventional $Q_A$ must therefore have finite support, ruling out (3) by the lemma.

The indices giving global identification are **exactly** the indices of well-founded trees, proving the asserted completeness. The test is closed on the regime law space in the weak topology. The joint law of $(B,Y)$ depends continuously on the law of $q$, since a continuous test is integrated against a finite sum of continuous functions of $q$ weighted by row probabilities. Independence is equality with the product of the two marginal laws, a closed condition by continuity of products here. This proof neither contradicts the infinitary separation result nor yields undecidability of recovering the entire regime law.

## 5. An all-binary version

If the query can use the observed **joint** subunit law and one joint row, every physical variable can be a bit. Keep $U,X$ and replace $Z,A$ by the following observed subunits.

* Use sufficiently many independent fair binary roots to form a uniform row index $I$ on $D'$ labels, with $D'$ a power of two at least $m$. Include independent fair root bits $B,C$. Use one further binary root $R$ with row probability $(1+2^{-n})/4$ of one.
* A binary node $V$ has unit parents $U,X$ and subunit parents just the bits of $I$. Its random table has $D'$ Bernoulli parameters. Put the first $a$ equal to $(1+e_i)/4$ and the next $m-a$ equal to $u_i/4$ to encode a lifted edge. Set unused entries to $1/2$ in the witnesses. To enforce positivity of the table values, add one observed binary subunit with only the subunit parents $I,V$ and impose subunit positivity there. Use a fair table for this last node in both witnesses.

Intervene at $X=1$ and at all subunit roots with the specified root tables. Require positive probability of each intervention assignment at the natural mechanism and row-parent positivity as before. The joint subunit law gives $e_i=4D' Q(I=i,V=1)-1$, $u_i=4D' Q(I=a+i,V=1)$ and $r=4Q(R=1)-1$. Use the same test (3) with the decoded data. As before, positive treatment probability transfers strict positivity of the table of $V$ from the natural regime to intervention, since this table has unit parents just $U,X$. The intervention ensures the bits $B,C$ in the sampled row are independent fair bits given the law. The balance lemma applies to every model. For rivals use the prescribed root tables naturally and apply exactly the two mixtures of Section 4 to the table of $V$. In every model with finite observation support the natural table of $V$ is recovered from the observed conditional row probabilities by positivity of $I$. Its interventional law still has finite support by the argument for $X=1$, since the distribution of that entire table uses only $U,X$. This proves the binary version with one varying scalar root probability.

The contrast with [the finite test for recoverable tables](../AtlasExactQuestions/Hierarchy.md) is thus present even for graphs with all subunits observed. That test preserves a finite list of integrals separating two law values. Independence can demand equality on infinitely many generating sets at once.
