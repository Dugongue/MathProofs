# What the Universal Engine can preserve about P versus NP

Research note, December 2026. **P versus NP remains open.** We develop three transfers for the quadratic language. A verifier gives a pair of succinct binary matrices. An observation problem gives a finite matching and a tensor. On an arithmetic grid a spectral estimate bounds both the coverage of witness menus and the expected cost of adaptive policies. These arguments are for review. We make no priority claim.

## Which domain answers which question?

| Question | Object to examine | Exact quantity or bound |
| --- | --- | --- |
| Do two opposite inputs look identical? | Rank of two matrices given by entry rules | Rank increase equals the number of mixed classes |
| How much error is unavoidable from those observations? | Matching, vertex cover, complex border rank | All give the optimal error count after the offsets below |
| Can adaptive queries distinguish the answers? | Symbolic Portfolios with a hidden bit | Exact worst-case cost, including impossibility |
| Can a menu of candidate witnesses cover all positive inputs? | Row spaces of its acceptance matrices | An unconditional bound on the number of covered prime rows |
| Can cheap queries succeed on average? | Transcript entropy and ranks along paths | A near-tight expected cost bound |
| What is missing at full polynomial time? | A universal lower bound for succinct rank increase | Equivalent to separation, even for the fixed equation |

The method follows the Universal Engine's distinction between preserving a decision, preserving a witness and preserving an optimum. The modules used here are Symbolic Portfolios, Engine Arithmetic, Pointwise Proofs, Quantified Transfers and Transport. We state the relevant interfaces in full. The earlier notes *Missing arithmetic witnesses*, *Opposite answers in isomorphic arithmetic substructures* and *Mixed colors for a bounded quadratic equation* supply the questions. The arguments needed from those notes are included below.

## 1. A binary rank test with no precomputed membership labels

Write $K$ for the language of pairs of naturals satisfying

$$\exists x,z\le\nu\qquad x^2+\beta z=\nu.$$

The bounds preserve existence, since for $\beta=0$ one can take $z=0$. Use canonical pair codes, rejecting malformed strings. We use NP-completeness from [1, Theorem 3.23(2)]. More generally take any polynomially balanced verifier $V(u,w)$ for $K$. At length $n$, let $X$ be all binary inputs and let $F$ be the joint transcript of the observations on an input. A class means one attained value of $F$. A mixed class contains positive and negative inputs.

**Theorem 1.** Form two binary matrices with rows $u\in X$ and columns $(v,w)$, where $v\in X$ and $w$ ranges over all allowed witness codes. Define

$$A_{u,(v,w)}=[u=v]V(v,w),\qquad B_{u,(v,w)}=[F(u)=F(v)]V(v,w).$$

Over every field,

$$\operatorname{rank}[A\ B]-\operatorname{rank}A=\#\{\text{mixed classes}\}.$$

For uniform FP transcripts, every entry has a polynomial-time rule. The rule evaluates the verifier on one supplied candidate. It never queries membership in $K$.

**Proof.** The nonzero columns of $A$ are precisely the coordinate vectors at positive inputs, possibly repeated. The nonzero columns of $B$ are the indicators of classes meeting the positive set. Modulo the column space of $A$, each such indicator is supported on its negative members. The surviving vectors have nonempty disjoint supports, proving independence. This also proves invariance under changing verifiers, duplicating witnesses or changing encodings of the witnesses while preserving the accepted inputs.

For the quadratic example use witness columns indexed by binary $x,z$ of at most the input length, padding as needed. Their entry rules use just equality, order, multiplication, addition and the given transcript. In particular the matrix transfer requires no factorization or chosen canonical solution.

Equivalently, let $S_{uv}=[F(u)=F(v)]$. Then $B=SA$. Purity is the invariant-subspace condition $S\operatorname{im}A\subseteq\operatorname{im}A$. One violation consists of a positive column $(v,w)$ and a coordinate $u$ with $B_{u,(v,w)}=1$ whose entire row in $A$ vanishes. The last condition is universal over witnesses. The reduction does not turn a negative answer into a short certificate.

**Example.** Take four inputs with signs $+,-,+,+$ and colors $a,a,b,b$. The first matrix spans coordinates 1, 3 and 4. The second adds the sum of coordinates 1 and 2, while the sum of 3 and 4 was already available. The rank rises from three to four. Ten extra witnesses for input 1 would change neither rank.

### The unrestricted target

**Corollary 1.** P differs from NP if and only if for every uniform polynomial-time transcript $F$ with polynomially many attained values per length, the increase in Theorem 1 is positive at arbitrarily large lengths. The transcript can include an adaptive sequence of question identifiers and replies, provided the whole transcript is generated uniformly in polynomial time.

If there were eventual purity, store the positive transcript values prefixed by $1^n0$ in a set. This set is sparse since the prefix bounds the contributing lengths and each length contributes polynomially many values. The transcript with this prefix is a many-one reduction to that set, with finite exceptions handled by reserved tags. Mahaney's theorem [2] gives P = NP. Conversely an FP membership bit gives zero rank increase everywhere under equality. The decoder assigning a sign to a transcript need not be computable for the forward argument.

For fixed $F$ the matrices have exponentially many rows and potentially $2^{\mathrm{poly}(n)}$ columns. Explicit Gaussian elimination does not give the missing uniform theorem. Even for a constant transcript the increase is at most one. The next domain measures multiplicity without confusing it with the number of mixed classes.

## 2. Matching, tensors and the size of the largest collision

For a nonempty finite population with known signs let $p_c,b_c$ count positives and negatives of color $c$, and put

$$\tau=\sum_c\min(p_c,b_c),\qquad e=\sum_c p_cb_c.$$

**Theorem 2.** The least number of errors by an arbitrary transcript decoder, the minimum deletions making every class pure, the maximum number of disjoint opposite pairs of the same color and the minimum vertex cover of the conflict graph all equal $\tau$. The graph joins opposite inputs in the same class. Each component with edges is a complete bipartite graph. Choosing the smaller side or matching that side injectively into the larger proves all four assertions.

For the graph tensor of Quantified Transfers, order the edges $(a_i,b_i)$ and take standard basis vectors in dimensions $|X|,e+1,e$, writing $z$ for the extra middle basis vector. Its tensor is

$$T=\sum_i\big((e_{a_i}+e_{b_i})\otimes f_i+e_{b_i}\otimes z\big)\otimes c_i.$$

The Engine's graph tensor identity gives complex rank and border rank $e+\tau$ [4]. There is a self-contained alternative for this application. Keep just a maximum matching and form the same tensor. Both ranks are exactly $2\tau$. Indeed the display gives that upper bound. Flattening along the first mode gives independent rows $f_i\otimes c_i$ and $(f_i+z)\otimes c_i$ for each retained edge, since the endpoints are disjoint. Matrix rank bounds are closed by minors, giving the border-rank lower bound too. Use the zero tensor for an empty matching. Thinning already uses the labels and matching. No efficient construction from the succinct verifier is implied.

**Largest class version.** Let $H$ have one indicator column per attained class and $P_H$ be orthogonal projection onto its column space. For the vector $y$ of signs in $\{-1,1\}$ put

$$R=(I-P_H)\operatorname{diag}(y)H.$$

The columns have disjoint supports. Subtracting the mean in each class gives the diagonal entries of $R^\top R$ as $4p_cb_c/(p_c+b_c)$. Thus the squared operator norm lies between twice and four times the largest minority count. The squared Frobenius norm lies between $2\tau$ and $4\tau$. These are distinct measures of the obstruction.

Under separation, for every fixed polynomial-range FP transcript and every fixed $d$, the largest minority count exceeds $n^d$ infinitely often. Otherwise the majority transcript table is sparse after unary length tagging, and so is the list of all exceptions because there are polynomially many classes. Two tagged queries to their disjoint union, combined by XOR, decide $K$. The Ogiwara–Watanabe theorem [3] would imply equality. This gives the same superpolynomial subsequence criterion for the squared operator norm and for the matching tensor ranks. It is conditional on separation.

## 3. Making the independent-bit planner exact for dependent observations

Let $z$ be a finite vector of observation bits, $y$ an unavailable answer bit and $H(z,y)$ the realizable relation. In this section $H$ denotes a Boolean relation. Make $y$ an unpurchasable atom in Symbolic Portfolios. Use the two acceptance conditions

$$\text{yes}:\ \neg H\lor y,\qquad \text{no}:\ \neg H\lor\neg y.$$

**Theorem 3.** For nonnegative question prices the independent-bit planner on these formulas has exactly the optimal worst-case price for the realizable population. Every correct plan restricts to a correct plan on that population. Conversely every correct population tree extends by terminating unreachable branches at once, since either answer is valid there. This costs no more than the worst reachable path. For the empty relation the cost is zero. In particular the price is infinite precisely when opposite signs agree on all purchasable observations, by the option of querying every available bit. The rank test in Section 1 detects exactly this failure for the complete available transcript.

For example if the only realizable pairs satisfy $z_1=y$, the hidden bit can be learned for the price of $z_1$. Discarding the observation because it is absent from the bare goal would be unsound. The relation must be imposed before eliminating irrelevant variables. Producing $H$ may itself require knowing all feasible sign patterns.

## 4. An unconditional pointwise bound for witness menus

Let $P=2^m$, let rows be the $M$ primes $P/2<p<P$, and let columns be $v\in J=[N,2N)$ for $N=P^2/64$, with $m$ sufficiently large. For any periodic real rows $w_p$ of period $p$, mean zero and absolute value at most one, the matrix $W_{p,v}=w_p(v)$ satisfies

$$\|W\|_{2\to2}^2\le CN,\qquad C=64+4\pi.$$

To see this, expand each row in its normalized Fourier series. The constant coefficient vanishes and each row's coefficient squared norm is at most one. For $S(t)=\sum_{j=0}^{N-1}u_j\exp(2\pi ijt)$, Cauchy–Schwarz bounds $\|Wu\|^2$ by the sum of $|S(a/p)|^2$ over nonzero residues $a$ and the row primes. The column offset contributes only phases. These fractions have circular spacing at least $P^{-2}$. On intervals of that length centered at the sample points, bound each sample by the average of $|S|^2$ plus the integral of $2|S'||S|$. Summing over disjoint interiors and using Parseval gives $(P^2+4\pi N)\|u\|^2$. This is a large-sieve estimate [5].

For a different use of that estimate, take $A_p$ to be the square residues of the integers from zero through $\lfloor\sqrt{2N-1}\rfloor$. These roots are below $p/2$ and $\rho_p=|A_p|/p<1/2$. Set $w_p=1$ on $A_p$ and $-\rho_p/(1-\rho_p)$ elsewhere. Every positive input lies in the first region, including positive cells outside any chosen promise.

**Theorem 4.** Suppose a finite menu of sound tests has binary acceptance matrices $T_i$ on the grid, of real ranks $r_i$. Tests may use any proposed witness representation and any candidate functions. Soundness means they never accept a negative input. Write $R=\sum_i r_i$. The menu covers at most $CNR$ distinct positives. It can cover all positives on at most $64CR$ rows.

**Proof.** For row $p$ of one test write $t$ for its acceptance vector and $h$ for its number of successes. If $E$ is the row space of that test, then

$$h=\langle w_p,t\rangle\le\|\operatorname{proj}_E w_p\|\sqrt h.$$

Summing $h\le\|\operatorname{proj}_E w_p\|^2$ over rows and using an orthonormal basis gives at most $CN\dim E$. Sum over tests. Overlap only raises this sum. Each row has at least $N/64$ positives since the distinct squares of $1,\ldots,P/32$ each occur at least $\lfloor N/p\rfloor$ times and their roots are below $\sqrt N$. This proves the row bound.

**Robust form.** Let $H,F$ count true and false acceptances with multiplicity. Then $H-F\le\sqrt{CNR(H+F)}$. Indeed $\sum_i\langle W,T_i\rangle$ is at least $H-F$, and the same projections followed by Cauchy–Schwarz bound it above. For $F\le\delta H$ with $0\le\delta<1$, necessarily $R\ge (1-\delta)^2H/(CN(1+\delta))$. One must count overlap on both sides.

**Simultaneous omission.** Name any family of sequences of sound menus with total ranks $o(M)$, using a predicate for the union accepted by each menu at each length. A finite union still has total rank $o(M)$ before taking the Boolean union. The theorem supplies a positive cell missed by all those menus at arbitrarily large lengths. Compactness with the elementary diagram gives one nonstandard positive input missed by every named menu. This establishes simultaneous omission under a rank budget without bounding the rank of a Boolean union. It does not show that unrestricted FP tests satisfy that budget.

## 5. Adaptive observations with arbitrary branch prices

Use the same grid with new periodic rows. Put $s=P/32$ and set $w_p$ equal to $+1$ at the squares modulo $p$ of $1,\ldots,s$, equal to $-1$ at those of $6s+1,\ldots,7s$, and zero elsewhere. The specified roots are distinct and below $p/2$, so each is the least nonnegative root of its square. The small roots are below $\sqrt N$, the large ones above $\sqrt{2N}$. On the support $D$ of $W$ the values are the true signs, with $|D|\ge MN/32$ by the period count. The spectral bound still holds.

Consider a finite adaptive tree on $D$. At each node, for each reachable reply $b$ choose a real matrix $B_b$ of rank $r_b$ agreeing with that reply indicator on the supported cells reaching the node. Require $\sum_b|B_b(p,v)|\le1$ everywhere on the grid. Zero matrices suffice for unreachable branches, which we drop. This completion condition controls what happens outside the promise. Assign each branch a nonnegative price $c_b$ satisfying at that node

$$\sum_b r_b 2^{-c_b}\le1.$$

For example one may use the common price $\log_2\sum_b r_b$. Prices in this theorem measure rank and branching. Ordinary machine running time does not automatically pay these prices.

**Theorem 5.** With a uniform input on $D$, any such policy with success probability at least $1/2+\epsilon$ satisfies

$$\mathbb E[\mathrm{cost}]\ge 2\epsilon\log_2 M-64\sqrt C/\ln 2.$$

The statement includes randomized policies with independent coins supplying a distribution over finite trees.

**Proof.** Fix the coins. For each leaf take the entrywise product of its path matrices. Its rank is at most the product of the path ranks, by expanding rank-one sums. The sum of these rank products weighted by $2^{-\mathrm{cost}}$ over leaves is at most one by induction down the tree. The sum of absolute path products at each grid cell is at most one by the completion condition.

Sum the path products of leaves of cost at most $t$, multiplying by their predicted signs. The resulting matrix $A_t$ agrees with the prediction on cheap supported paths and is zero on expensive supported paths. Everywhere its absolute entries are at most one, and its rank is at most $2^t$. Thus by singular value decomposition

$$\frac{|\langle W,A_t\rangle|}{|D|}\le\frac{\sqrt{CN}\sqrt{2^t}\sqrt{MN}}{|D|}\le32\sqrt C\,2^{t/2}/\sqrt M.$$

Averaging over the coins, the full prediction has correlation at least $2\epsilon$ under the uniform promise. The expensive paths contribute at most their probability. Hence $\Pr(\mathrm{cost}>t)\ge2\epsilon-32\sqrt C\,2^{t/2}/\sqrt M$. Integrating from zero through $\log_2 M$ proves the claim.

**Entropy form.** At a reachable node let $p_b$ be the conditional branch probability given the fixed coins and path. Choose $c_b=\log_2 r_b-\log_2 p_b$. The expected cost equals

$$H(\mathrm{transcript}\mid\mathrm{coins})+\mathbb E\sum_{\mathrm{path}}\log_2 r_b.$$

Thus a small expected transcript alone cannot avoid the rank cost. The leading coefficient is sharp for fixed advantage. With probability $2\epsilon$ reveal the row using rank-one indicators, then ask for the sign using two column-only masks specialized to that row. Otherwise guess a fair bit. The expected price is at most $2\epsilon(\log_2 M+1)$. This is an information bound allowing unrestricted local computation.

## 6. Returning to the polynomial-time arithmetic problem

Theorem 1 gives a precise target in the language of linear algebra. For each uniform polynomial-range FP observation, prove that the span of its positive verifier columns fails to be invariant under class summation at arbitrarily large lengths. The column construction is local, though the assertion that an entire row is zero is global.

To see the connection to the earlier missing-witness problem, assume this rank increase for every such observation. For any finite list of FP bits use the joint bit vector as the observation. An opposite pair exists by Theorem 1. Compactness gives a common opposite pair $a,b$ of the same nonstandard length in an elementary extension agreeing on every standard FP bit. The map $t(a)\mapsto t(b)$ on FP term hulls is an isomorphism, since term equalities are FP bits. Every standard polynomial-time sound verifier evaluated on terms of $a$ fails, because the same bit fails at the negative input $b$. This statement covers every representation with a polynomial-time verifier.

For the positive input the hull believes that the bounded quadratic equation has no solution, whereas the ambient model has one. Both satisfy the true universal FP theory. An existential polynomial definition of the complement provable there would persist upward from the hull and yield a contradiction. This gives a single bounded arithmetic obstruction in the setting of [1, Section 4.7]. Conversely P = NP supplies a membership observation of zero rank increase and a polynomial-time witness selector by bounded prefix search.

**The remaining gap.** Theorems 4 and 5 control concrete domains where the underlying rank budget can be verified. One FP bit can already have full matrix rank, for example equality of the two fields on an equal-width square grid. No bound here makes arbitrary FP computations cheap in the stated rank prices. A proof for unrestricted FP would need a lower bound on the succinct span problem that survives this example, or a different structural restriction justified for the relevant computations. Neither the tensor conversion nor the finite checks establish that lower bound.

## 7. Replaying the finite tests

The accompanying [replay script](replay.py) uses Python 3.11 or later. Run with assertions enabled. The ordinary run uses only the standard library. For the Engine comparison put the extracted Engine Arithmetic and Symbolic Portfolios Python modules on the module search path.

~~~sh
python replay.py
python replay.py --engine
~~~

The exact rational rank check covers 1,296 combinations of binary labels and three-color assignments on four items, with varying witness multiplicities. The decoder check independently minimizes over all binary labels of the colors. The second test covers all 255 nonempty realizable relations on two question bits and one hidden bit, at prices 1 and 3. Of these, 175 were impossible and 80 feasible. The actual Symbolic Portfolios planner and its plan verifier agreed with an independent recursion in every case. The arithmetic atoms serve only as distinct purchasable tokens in the planning interface. The test makes no claim about executing those atoms to realize the relation. These checks do not certify the asymptotic proofs.

## References

1. [NP = D with polynomial witnesses, arXiv:2612.01309v1](https://arxiv.org/abs/2612.01309v1), Theorems 3.23 and 4.19.
2. J. A. Grochow, [NP-hard sets are not sparse unless P = NP](https://arxiv.org/abs/1610.05825), exposition of Mahaney's theorem.
3. M. Ogiwara and O. Watanabe, [Polynomial-Time Bounded Truth-Table Reducibility of NP Sets to Sparse Sets](https://doi.org/10.1137/0220030), SIAM Journal on Computing, 1991.
4. Universal Engine, *Quantified transfers*, section “A sparse complex tensor” in *From universal matching to SAT, graph problems and tensor rank*. The matching version in Section 2 has an independent proof here.
5. H. L. Montgomery and R. C. Vaughan, [Multiplicative Number Theory II, chapter 19](https://personal.science.psu.edu/rcv4/Vol2/Vol2.pdf#page=172), large-sieve estimates.
