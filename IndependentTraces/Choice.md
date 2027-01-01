# From weak pair tests to uniform canonical choices

A processor is tested only on equivalence classes of exactly two strings. On each member it may return a list full of errors. The only requirement is an inverse polynomial chance that the lists have a correct entry in common.

We give a **uniform** characterization of this test for length-preserving relations with polynomial-time complete invariants. It yields canonical choices on whole classes by supplying a unary bound on the class size. In the randomized case only logarithmically many shared bits are needed for arbitrarily high agreement. With no shared bits the guarantee for classes of size at most $m$ approaches $1/m$.

We determine the sharp tradeoff for a procedure using only the resulting local lists. For pairs the obstruction persists even for arbitrary oracle algorithms using a polynomial-time complete invariant. The oracle separation uses certificates for a decision problem on a union of two thick parts of the Boolean cube.

## 1. Uniform equivalences

Work relative to any fixed decision oracle, the same throughout. Use uniform machines of worst-case polynomial running time. Write $\mathsf{Ker}$ for equivalence relations on binary strings given by equality of polynomial-time names. All relations here preserve input length. A canonical form is a member of the input class chosen identically on all inputs in the class.

Use the fixed relation of [Testing only the two-element classes, §2](../AllOrders/Pairs.md). The key is an ordered pair of Boolean circuits, with oracle gates allowed. A description is the key, a side and a proposed accepting input on that side. The witness width is the larger of the two input widths, with unique zero padding. Give each correct description the key as name, and every other string a private singleton name in a disjoint range. Our test uses only keys with a unique accepting input on each side. The processor receives a correct description on one side only.

Lists are explicit and may be arbitrary on all other inputs. It suffices that in **one** of the two directions the list on the source contains the correct opposite description with probability at least the reciprocal of a fixed polynomial in input length. In the deterministic case success means that the list contains the opposite description. The direction may depend on the key and need not be announced. This follows from common correct list membership with inverse polynomial probability, even under arbitrary couplings, since at least one list must include the opposite description. Conversely append the processor's own input to its list.

**Theorem 1.** The following are equivalent.

1. The fixed test admits deterministic polynomial-time lists, meaning at least one direction always succeeds.
2. For every $\mathsf{Ker}$ relation one can compute a canonical form on every class of size at most $m$, given $m\ge1$ in unary, in time polynomial in input length and $m$.

One procedure per relation accepts all unary bounds. The output in 2 can always be required to be equivalent to its input, even when the bound fails. Constancy is for a common supplied bound.

**Theorem 2.** The following are equivalent.

1. The fixed test admits randomized polynomial-time lists with the directional guarantee above.
2. For every $\mathsf{Ker}$ relation there is one polynomial-time randomized procedure taking a unary class bound $m$ and unary accuracy parameter $l\ge2$ and returning a single equivalent representative with the following property. For each class of size at most $m$, except on a fraction at most $1/l$ of a common seed, there is a single member of the class returned on **every** input of that class with private probability at least $1-1/l$ on each input. The common seed uses $O(\log(ml))$ fair bits.

A sharper numerical version is given in §3. With private coins alone, independent runs on any two members agree with probability at least $1/m-1/l$.

In both theorems there is also a version without supplying $m$. Restrict 2 to relations with a polynomial global bound on class sizes, known to the designer of the processor. In 1 require the pair test for every such $\mathsf{Ker}$ relation on its classes of size two. In this version the seed length is $O(\log((n+2)l))$ for inputs of length $n$.

All reverse implications follow by applying the procedures on pairs, using $m=2$ in the supplied-bound version and constant sufficiently large $l$. Two calls with the same shared seed and independent private coins then agree with constant probability. The implication to directional lists requires only their marginal laws.

## 2. Turning pair tests into local access

Fix a complete invariant $F$ and an input $x$ of length $n$, with name $z=F(x)$. All vertices in its class $C$ can be described as solutions of the same polynomial-time test $F(u)=z$, $|u|=n$. We will make calls that reveal other members of $C$ without knowing $C$.

There is an explicit family of polynomially many maps from $n$ bits to a polynomial-size range, with all bounds polynomial in $n+m$, such that some map is injective on any given set of at most $m$ strings. For $n\ge1$ use the maps

$$
h_t(u)=\sum_{j=1}^n u_j t^{j-1}\pmod p,\qquad t\in\mathbb F_p ,
$$

where the prime $p$ exceeds $n m^2$ and is polynomial in $n+m$. Bertrand's postulate and trial division suffice. Each distinct pair collides for at most $n-1$ choices, so the union of the bad sets misses some $t$. The empty string needs no test.

For each map and each ordered choice of two distinct buckets in increasing order form the key of the two records

$$
|u|=n,\qquad F(u)=z,\qquad h_t(u)=j
$$

for the respective buckets $j$. Use a fixed circuit implementation including $z$ as data, identical for all members of the class. When $x$ belongs to one of those buckets call the processor with $x$ as the witness on that side. Report the opposite candidates after checking the record and retain the union over the calls. Include $x$ itself. This is a polynomial-time list of actual class members. Invalid calls made on keys outside the promise cannot introduce an incorrect class member.

Let $p_{xy}$ be the chance that this local list at $x$ reports $y$. For any class of size at most $m$ and any distinct $x,y\in C$,

$$
\max(p_{xy},p_{yx})\ge\eta ,
\tag{1}
$$

where $\eta$ is a known inverse polynomial in $n+m$. Indeed one of the maps is injective on the whole class, and the two occupied buckets for $x,y$ give a tested pair. For deterministic lists take $\eta=1$.

For the global polynomial-bound version use a new relation with key $(1^n,z,p,t,j,j')$ and the same two tests, using the prescribed polynomial bound to choose $p$. Require canonical syntax and disjoint buckets. The two sides together contain at most as many correct witnesses as the preimage of $z$ at length $n$, even for keys made by an adversary. This new relation is itself in $\mathsf{Ker}$ with polynomial-size classes, so the restricted hypothesis suffices.

For deterministic lists draw an arrow $x\to y$ on a hit. The directed graph has at least one arrow between every two vertices. Contract the strongly connected components. The result is acyclic with an arrow between every two distinct components, hence has a unique sink reachable from everywhere. From a single input one can explore everything reachable by repeatedly evaluating the local lists. The sink component computed on this reachable set is exactly the global sink component, since the set is closed under outgoing arrows and contains that component. Return its lexicographically first member. Stop and return the original input if more than $m$ vertices are found. This proves Theorem 1.

## 3. The price of a shared seed

Suppose local lists always stay in the class and satisfy (1). Let a shared seed have $K$ possible values of positive rational probabilities $\alpha_1,\ldots,\alpha_K$, independent of the inputs. Private coins on the two calls are independent conditional on this seed. Define

$$
H_m(\alpha)=
\min_{\substack{d_1,\ldots,d_K\ge1\ \mathrm{integers}\\
\sum_s(d_s-1)=m-1}}
\sum_{s=1}^K\frac{\alpha_s}{d_s}.
\tag{2}
$$

**Theorem 3.** For any $\epsilon=1/l>0$ one can always return a valid member with agreement at least $H_m(\alpha)-\epsilon$ on every pair of members of a class of size at most $m$. The private work is polynomial in input length, $m,l,\eta^{-1}$ and the encoded table of seed probabilities. For a uniform seed write $m-1=K(q-1)+r$ with $0\le r<K$. Then

$$
H_m=\frac{K-r}{Kq}+\frac{r}{K(q+1)} .
\tag{3}
$$

In particular for $K\ge m-1$ this is $1-(m-1)/(2K)$. Formula (3) follows by balancing the integers in (2), since the decrease $1/d-1/(d+1)$ is decreasing in $d$.

**Proof.** First construct a single distribution $\pi$ on the class that each member can approximate with private randomness. We describe the ideal distribution for analysis. Choose $J$ equally spaced thresholds in $[\eta/4,\eta/2]$, including the endpoints. At each threshold $t$ put arrows where $p_{xy}\ge t$. The graph still has a unique sink component. Give mass $1/J$ to its lexicographically first vertex, adding across thresholds.

Take a small rational $\delta>0$, and choose $J>4m^2/\delta+2$. For any given class, all but a fraction $\delta$ of the thresholds are farther than a third of the spacing from every $p_{xy}$, by counting ordered pairs. Estimate probabilities empirically at each visited vertex to within a quarter of the spacing. By independent repetitions and the elementary binomial tail estimate, polynomially many calls suffice to have all estimates within that tolerance except with probability $\delta$. Formally one may predraw the same number of independent samples separately at every vertex of $C$ and apply a union bound over at most $m^2$ events. The procedure generates these samples only when needed. Unseen candidates have empirical frequency zero. The same estimates can be cached for all thresholds in a run.

Explore from the supplied vertex separately at each threshold as in §2. On any irregularity use the input as default, enforcing the same size cap. The resulting histogram $\widehat\pi$ on $J$ returned members agrees in its underlying choices with the ideal histogram at all good thresholds whenever the estimates are accurate. Thus with probability at least $1-\delta$ its total variation distance from $\pi$ is at most $\delta$, uniformly for every starting point. All its entries are valid members even if there are estimation errors.

Place the atoms of $\pi$ in lexicographic order as consecutive intervals in $[0,1]$. Divide $[0,1]$ independently into consecutive seed intervals of lengths $\alpha_s$. For seed $s$ let $\pi_s$ be the law of the atom containing a uniform point of its seed interval. Let $d_s$ be the number of atoms it meets in positive length. Each internal atom boundary adds at most one to $\sum_s(d_s-1)$, so that sum is at most $m-1$. The conditional agreement of two independent ideal draws is at least $1/d_s$ by Cauchy–Schwarz. This proves the ideal guarantee by (2), increasing any $d_s$ if needed to use the full budget.

In the actual processor form the histogram with private coins independently of the common seed, and use its conditional interval law. On good estimates the corresponding endpoints of the two atom partitions, including zero-length atoms for missing vertices, differ by at most $\delta$. The total length where the indicated atoms can differ is at most $(m-1)\delta$. Averaged over the seed, this bounds the probability of a discrepancy under a coupling using the same uniform point in the selected interval. Bad estimates add at most $\delta$. Finite rational conditional probabilities can be rounded by rounding cumulative probabilities to a common dyadic mesh of width below $\delta/m$, at total variation cost at most $\delta$ per seed. Use only positive entries of the computed distribution for this rounding. Comparing both calls to their ideal versions costs at most $2(m+1)\delta$. Choose $\delta<\epsilon/(4(m+1))$.

For Theorem 2 take $K$ a power of two at least $4ml$ and less than $8ml$. At most $m-1$ seed intervals contain an interior boundary of the ideal atoms. On all others the ideal choice is deterministic. For any one input the average conditional discrepancy is at most $(m+1)\delta$. Markov's inequality and a union bound over the at most $m$ inputs show that, apart from a fraction at most

$$
(m-1)/K+lm(m+1)\delta
$$

of the seeds, every input returns that deterministic choice with private probability at least $1-1/l$. Decrease $\delta$ to at most $1/(4l^2m(m+1))$. The work remains polynomial and the seed length has the asserted order. With $K=1$ formula (2) gives $1/m$. $\square$

## 4. Sharpness when only local lists are available

We first give the exact worst-case supremum for the local procedure in §3. The model in this section is that of a finite class obtained by exploration. A vertex may be queried after it is seen. Each query draws a fresh independent local list. Only a discovered vertex, including the initial one, may be returned. The algorithm may know $m$ and use arbitrary processing with a fixed finite query bound. Section 5 gives a separate result for ordinary oracle algorithms that can issue arbitrary queries and guesses.

**Theorem 4.** For $m\ge2$, no procedure in this model guarantees more than (2) between all distinct vertices, even with $\eta=1/2$.

**Proof.** Fix an algorithm, query bound and seed law. Write $u=(u_1,\ldots,u_m)$ in the probability simplex. For a small $\tau>0$, at vertex $i$ include $j\ne i$ independently with probability

$$
\frac{u_j+\tau}{u_i+u_j+2\tau}.
$$

Include $i$ as well. These lists satisfy (1). For each fixed seed $s$, denote the output distribution from $i$ by $b_i^s(u)$, and put $p^s(u)=\sum_i u_i b_i^s(u)$. These are continuous functions of $u$, by the finite query bound and finite answer alphabet. Conditional private randomization simply averages the finitely many possible deterministic query trees.

Uniformly on the face $u_j=0$, $p^s_j(u)$ tends to zero with $\tau$. Indeed start with distribution $u$. With probability at least $1-m\sqrt\tau$ the starting weight is at least $\sqrt\tau$. To reach vertex $j$, a simple directed discovery path of at most $m-1$ steps would have to lower the weight plus $\tau$ by a factor at least $1/\sqrt\tau$. At least one edge would have ratio of new to old weight plus $\tau$ at most $\tau^{1/(2(m-1))}$. Its reporting probability is at most that number. A union bound over all queries and possible reported indices proves the assertion. Fix $\tau$ small enough that every such face value is below $1/(2m)$.

We use the following simultaneous tie argument. Choose integers $d_s$ attaining (2), and set

$$
\beta_s=\frac{d_s-1+1/K}{m}.
$$

They sum to one. For $0<\gamma<1/(2m)$ define probability vectors $v^s(u)$ by normalizing the nonnegative coordinates

$$
\left(p^s_j(u)-\max_i p^s_i(u)+\gamma\right)_+.
$$

The continuous map $u\mapsto\sum_s\beta_s v^s(u)$ sends every face into itself since $\max_i p^s_i\ge1/m$. It therefore hits the barycenter. Indeed, if the barycenter were missed, project radially from it onto the boundary. The resulting boundary-valued map restricts on the boundary to a map homotopic there to the identity by straight segments inside the faces. Applying the map on the inner half simplex and that homotopy on the outer collar gives a retraction, contrary to Brouwer's theorem.

At a preimage of the barycenter the support of each $v^s$ has at least $d_s$ elements. Otherwise its entire contribution $\beta_s$ falls in at most $d_s-1$ positions of total mass at most $(d_s-1)/m<\beta_s$. Take a convergent subsequence as $\gamma$ tends to zero, fixing the selected finite sets of indices along a further subsequence. At the limit $u$, each $p^s$ has at least $d_s$ equal maxima. Thus

$$
\max_j p^s_j(u)\le 1/d_s .
$$

This point is interior, since the face values are strictly below the maximum for every seed and the barycenter has positive mass in every coordinate.

For vertices $i,j$ the agreement probability is the inner product of the vectors $B_i=(\sqrt{\alpha_s}\,b_i^s)_s$ and $B_j$. For each $i$,

$$
\left\langle B_i,\sum_j u_jB_j\right\rangle
=\sum_s\alpha_s\langle b_i^s,p^s\rangle
\le H_m(\alpha).
$$

If every off-diagonal inner product exceeded this bound, positivity of the coordinates of $u$ would force all squared norms below it, contradicting Cauchy–Schwarz. This proves the upper bound. $\square$

In particular the uniform $K$-seed tradeoff is exactly $1-1/(2K)$ for two vertices, in the supremum sense. For more vertices, the same formula (2) prices all the simultaneous ties forced by the dimension of the simplex.

## 5. A genuine oracle obstruction for pairs

For classes of size at most two there is also an upper bound outside the exploration model. We use the largest seed atom $\alpha=\max_s\alpha_s$, so $H_2(\alpha_1,\ldots,\alpha_K)=1-\alpha/2$.

**Theorem 5.** There is a decision oracle $A$ and a length-preserving relation in $\mathsf{Ker}^A$ with at most one nonsingleton class at each length, always a pair when present, such that the following hold.

* A uniform polynomial-time randomized list procedure passes the pair test with constant probability.
* For every fixed finite rational seed law, uniform polynomial-time choice procedures can approach agreement $1-\alpha/2$ arbitrarily closely from below on every pair, always returning equivalent strings.
* No uniform randomized polynomial-time oracle procedure returning a single string can exceed $1-\alpha/2$ by an inverse polynomial on all sufficiently long pairs. This counts agreement on a true member and allows arbitrary errors. The procedure has full oracle access including the membership test, can guess arbitrary strings, and uses independent private coins conditional on the seed.

In particular even for one such relation, weak randomized lists need not give bounded-error computation of a fixed canonical form relative to the oracle. This last assertion follows by amplifying a fixed canonical output by plurality and then taking two independent runs. The theorem concerns that relation alone and does not presuppose the universal test of Theorem 2.

### A certificate lemma

Write $S,T$ for two binary arrays of length $N$. Let $D$ be the domain where at least one array has at least $N/4$ ones. Call an input thick if at least one has at least $3N/4$ ones. Suppose a Boolean function $g$ on $D$ is computed with error at most $1/3$ by at most $Q$ randomized bit queries. Suppose also that

$$
g(0,T)=0,\qquad g(S,0)=1
\tag{4}
$$

whenever the inputs are in $D$. Then $N$ is bounded by a polynomial in $Q+1$.

To prove this put $b=3Q+1$ and suppose $N>8(b^2+1)^2$. At any input, call a set of bit positions sensitive if flipping exactly those positions stays in $D$ and changes the answer. There are at most $b$ disjoint sensitive sets. Couple runs before and after a flip by identical coins. The chance of querying the set on the original input must be at least $1/3$, and disjoint sets can have total hit probability at most $Q$.

At a thick input $v$ consider an inclusion-minimal sensitive set $J$ and the flipped input $v'$. For every flip that removed a one, reversing that one bit at $v'$ stays in $D$ by monotonicity of the domain. It restores the old answer by minimality. These disjoint singleton sensitivities at $v'$ show that at most $b$ ones were removed. Consequently the thick side of $v$ still has at least $3N/4-b$ ones in $v'$, so **every** single flip in $J$ can be reversed while staying in $D$. The same argument gives $|J|\le b$.

A maximal disjoint family of such minimal sets therefore has union of size at most $b^2$. Fixing those positions to their values at $v$ forces its answer on all of $D$, since any change to the answer would contain a minimal sensitive set disjoint from the union. This is a certificate. Two certificates of opposite answers must conflict on some position. Otherwise assign their specified bits and fill all remaining positions with ones to obtain a common valid extension.

Start with no positions marked. Repeat $b^2+1$ times. Take $T=0$ and $S$ equal to one except at marked positions. This is thick and has answer one by (4). Mark every position of one of its certificates. At all stages the total marked is at most $(b^2+1)b^2<N/4$. Finally take $S=0$ and $T$ equal to one except at marked positions. Its answer-zero certificate must conflict with every previous certificate. At each previous step the conflict has to occur on a newly marked position, since previously marked positions were already zero. This requires at least $b^2+1$ positions in the final certificate. The contradiction proves the lemma.

### Construction of the oracle

At length $n$ use either no marked strings or two distinct marked strings $x,y$ among the $2^n$ possibilities. Give each marked string a binary array indexed by $n$-bit words. Denote the two arrays by $S,T$, so $N=2^n$, and require the condition $D$ of the lemma. The oracle provides the following bits through disjoint explicit query formats.

* On a string, return whether it is marked.
* On a source string and an array address, return a success flag if the source is marked and the corresponding entry is one. On further queries including a bit position return the corresponding bit of its partner on success and zero otherwise.

All other answers are zero. The source string is present in full in every query. The name of any marked string is its length with a public tag, and all other strings have their own disjoint names. This gives the relation. A uniform query at a random address on the given input lists its partner with probability at least $1/4$ in at least one direction. Append the input. Thus the list hypothesis holds on this relation, and §3 with $m=2$ gives the claimed positive guarantees.

We construct the oracle to exclude **all** polynomial-time bounded-error computations of a fixed canonical representative even on the marked pairs alone. Consider a fixed clocked randomized machine that would return the same chosen endpoint with probability at least $2/3$ on both endpoints. At a fresh sufficiently large length $n$, fix all other still undecided lengths it could query to be unmarked.

Choose distinct $x,y$ so that on input $x$ with no successful array entries from $x$, the machine has probability below $1/4$ of finding or guessing $y$, uniformly in $T$. To see that this can be done in both directions simultaneously, temporarily give only $x$ a mark and make its array zero. For random distinct $x,y$, the probability of querying any oracle format with source $y$ at this length or of outputting $y$ is at most $(Q(n)+1)/(2^n-1)$, where $Q(n)$ bounds the machine's steps. Until such a query the transcripts agree with the real oracle whenever $S=0$, regardless of $T$. Interchange the roles for the other bound. Averaging their sum yields fixed distinct strings with both probabilities below $1/4$ for large $n$.

If the machine worked on both endpoints for every legal choice of $S,T$, it would compute a Boolean function on $D$ by running on $x$ and interpreting output $y$ as one and everything else as zero. The function specifies the chosen endpoint. Each oracle query can be simulated using at most one array bit with the other information fixed. On $S=0$ the chosen endpoint must be $x$ by the preceding bound. On $T=0$ it must be $y$. This contradicts the certificate lemma for $2^n$ exceeding the polynomial in $Q(n)+1$. Fix a legal pair of arrays on which the machine fails and freeze all lengths through its query bound and at least through $n$. Enumerate all polynomial clocks and machines, revisiting each infinitely often beyond all frozen lengths. Unused lengths in each frozen interval are unmarked. This defines one oracle. It may even be taken decidable by exhaustive finite selection at each step.

### From agreement to a fixed choice

Suppose the agreement bound were exceeded by a uniform inverse polynomial. Condition both calls on a fixed heaviest seed. Since every other seed contributes at most its mass, the conditional probability of common correct output must exceed $1/2$ by an inverse polynomial. Let the two conditional output laws on a pair be $p,q$, allowing errors. Their score is

$$
p(x)q(x)+p(y)q(y).
$$

If this is at least $1/2+\delta$, each law has a true member of mass at least $1/2+\delta$, by bounding the sum by the larger true mass of the other law. The majority members coincide. Indeed, with different majorities one can move all error mass onto the minority true member in each law, only increasing the score. The two resulting binary laws have opposite strict majorities and inner product below $1/2$. Independent repetition of the conditional machine now returns a fixed common choice with probability at least $2/3$ on each endpoint in polynomial time, contradicting the construction. This proves Theorem 5. $\square$

For a fixed number $b$ of shared fair bits, the sharp supremum on this oracle example is therefore $1-2^{-b-1}$. The same numerical threshold occurs for [reciprocal transport with shared bits](../WeakAgreement/SharedBits.md), where the score is a round trip. Here it arises for two separate choices of a member of a single two-element class with a polynomial-time complete invariant.
