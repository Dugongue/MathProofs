# What one time lag can express

Fix one solution from the [physical clock theorem](Clock.md). Let $H(t)$ mean that at nonnegative integer time $t$ the observed distance exceeds a fixed rational threshold in the gap. Only the lag $d$ varies in
$$
C_d=\{t\in\mathbb N:H(t)\land H(t+d)\}.
$$
Call $A\subseteq\mathbb N$ a pattern if $x+y\in C_d$ whenever $x,y\in A$ are distinct. The test uses **all distinct pairs** and imposes no condition on doubles.

**Theorem B.** A single bounded, separated, three-positive-mass orbit with polynomial-time computable initial data has all the following properties, under computable many-one reductions except for EXP, where reductions are polynomial-time.

| Question | Complete class |
|---|---|
| $H(t)$ at one binary time | EXP |
| $C_d$ nonempty | $\Sigma^0_1$ |
| $C_d$ infinite | $\Pi^0_2$ |
| Patterns of arbitrarily large finite cardinality | $\Pi^0_2$ |
| An infinite pattern | $\Sigma^1_1$ |

The last two differ only in whether the witnesses for finite sizes must fit into one infinite set. The reduction uses ordinary integer addition. There are no restrictions on where the members of $A$ may lie.

## Building the word

Put $p_i=32\cdot16^i$. For a nonnegative integer $e$ with binary digits $e_j$, put
$$
d_e=1+128\sum_j e_j16^j.
$$
Use a uniformly decidable family of simple graphs $G_e$ on natural numbers specified below. At residues 0 and 1 modulo 32 set high exactly the following times.
$$
p_i+p_j\quad(i<j),\qquad
p_i+p_j+d_e\quad(i<j,\ \{i,j\}\in G_e).
$$
At times $32u+4$ put the EXP-complete word of the clock theorem at $u$. Reserve residue 8 for limiting observations and residues 12, 16, 20, 24, 28 for additive tests below. Set every other unused bit to zero. Only residue 0 can be high with a high successor at distance 1 modulo 32. After subtracting the residue and dividing by 32, the digit contributions in base 16 are 1 for each vertex and 4 for each parameter bit. There is no carry, even at coincident positions. Thus
$$
C_{d_e}=\{p_i+p_j:i<j,\ \{i,j\}\in G_e\}.
$$
The lag has bit length linear in the binary length of $e$. We use only graph tests costing polynomial time in $1+e+i+j$. The decoded numbers meet this bound relative to the magnitude of the observation time because $e$ is decoded from binary digits stored one per hexadecimal position. The whole word therefore qualifies for the physical clock theorem.

## Rigidity of pair sums

Suppose $n\ge5$ distinct integers $x_1,\ldots,x_n$ have all distinct-index pair sums of the form $p_i+p_j$ with $i\ne j$ (the sums need not be distinct). Then each $x_a$ is itself a vertex weight.

For each pair let $v_{ab}$ be the zero-one vector marking the two indices in its sum. Only finitely many coordinates are needed. On four distinct indices all three pairings have the same vector sum since base 16 has no carries even when two such vectors are added. Hence there are rational vectors $u_a$ with $v_{ab}=u_a+u_b$. Indeed put $u_a=(v_{ab}+v_{ac}-v_{bc})/2$ for any two other indices. Changing one of the other indices leaves the expression unchanged by the four-index relation. Using the same third index proves the pair identity. Each $u_a$ has coordinate sum 1, and weighting its coordinates by the $p_i$ recovers $x_a$.

In any coordinate the entries are either all integers or all strict half-integers. Pairwise sums belong to $\{0,1\}$. Fixing one entry leaves at most two possibilities for the others, so some value repeats. That value is 0 or $1/2$. In the integer case at most one entry is 1 and the rest are 0. In the half-integer case at most one is $-1/2$ and the rest are $1/2$. The number of half-integer columns is even by the row sums. Each contributes at least $(n-2)/2$ to the total $n$. For $n\ge5$, four would exceed $n$. If there are two, at least $n-2$ rows have value $1/2$ in both, hence zero everywhere else. They give identical $x_a$, impossible. Thus only integer columns occur and each row is a unit vector. This proves rigidity.

Consequently patterns of size at least five for $d_e$ are exactly cliques of that size written as vertex weights, including infinite patterns by applying the lemma to each five-element subset. In particular the finite versus infinite distinction cannot be ascribed to unwanted alternative encodings.

## Complete graph tests

Use disjoint computable tags in $e$. Unused tags give the empty graph. Machine stages count individual computation steps, and finite tuples can be encoded by recursive pairing with components bounded by the code.

1. Join $i<j$ if a specified machine has halted by stage $i$. Nonemptiness is halting.
2. At each stage $s$ with a fresh enumeration output, put the edge $\{2s,2s+1\}$ and no others. Infinitude is infinitude of an enumerable set.
3. On vertices $(s,l)$ with $0\le l\le s$, put a complete component for stage $s$ exactly when a fresh output appears at that stage. Other vertices are isolated. Arbitrarily large finite cliques are equivalent to infinitude of the enumerated set. There is never an infinite clique in this construction.
4. For a recursive tree on finite sequences of naturals, use vertices coding a node and a clock. Validate that the tree program accepts the node by that clock. Join valid vertices only for **proper** prefix comparability. An infinite clique gives a branch since lengths are unbounded. A branch supplies a clique with sufficiently large clocks. Use the standard complete family of ill-founded recursive trees from the effective analytic normal form. Clocks ensure a uniform bounded test even for extraneous programs.

All graph checks have the promised time bound by direct simulation. The upper bounds follow from decidability of $H$, by search, by $\forall n\exists$ finite witnesses, or by quantifying one infinite increasing sequence. These arguments apply to all input lags.

## Every finite level from the same coincidence sets

The remaining tags give uniform tests at every finite arithmetical and analytical level. Define
$$
R_d(q)\quad\Longleftrightarrow\quad p_{2q}+p_{2q+1}\in C_d.
$$
Implement a decidable predicate of $q$ by allowing only matching edges $\{2q,2q+1\}$ in that graph. Encode finite lists by iterated Cantor pairing with length, so decoding costs polynomial time in the code magnitude. Only the lag is input at each fixed level.

**Number quantifiers.** For $k$ alternating number quantifiers apply them to $R_d(\langle n_1,\ldots,n_k\rangle)$. This is complete for $\Sigma_k^0$ with existential start and $\Pi_k^0$ with universal start. Indeed put a program for the recursive terminal test and its input in the lag tag. Split the last number into an argument and a clock. If its quantifier is existential use acceptance by the clock, and if universal use absence of rejection by the clock. For a total terminal test the equivalence is exact. The bounded simulation makes the graph decidable on all tags. The upper bound is immediate.

**Function quantifiers.** For $k$ alternating quantifiers over $X_i\in\mathbb N^{\mathbb N}$ write $q_s$ for the code of their simultaneous prefixes of length $s$. When the last quantifier is existential use the matrix $\forall s\ge1\, R_d(q_s)$. When it is universal use $\exists s\ge1\,\neg R_d(q_s)$. With existential start this is $\Sigma_k^1$-complete, and with universal start it is $\Pi_k^1$-complete.

To see this, with a last existential quantifier express the arithmetical tail as a projection of an effectively closed relation. Explicitly, Skolemize its existential number choices by functions of the preceding universal numbers, and require every resulting finite computation to pass. Failure has a finite witness, enumerable from the functions. Equivalently the simultaneous prefixes pass a recursive tree test, by checking for detected failures within the prefix length and using only available oracle answers. Merge the witness functions into the final quantified function by pointwise pairing. For a last universal quantifier apply this argument to the complement of the tail and negate the result. In either case reserve one further coordinate in each value of the last function for a clock. At length $s$ simulate the tree check on the decoded prefixes up to the clock stored at index $s-1$. Use acceptance by that clock for $R_d$. Existence of clocks making all checks pass is exactly satisfaction of the closed relation, and its negation gives the universal case. This proves the reductions. The displayed matrices are arithmetical, giving the upper bounds.

These last two classifications concern quantified observations with the explicitly stated address rule. The infinite-pattern theorem above needs no address rule in the query.

## Equality of limiting observations

One more isolated residue, 8 modulo 32, can be set independently without changing any preceding lag reduction. In the word above set it as follows, retaining zeros on every other unused residue. This gives another exact classification for the same solution.

Sample the bit along any arithmetic progression of positive power-of-two stride. Consider the omega limit of this sampled word, meaning its set of one-sided limiting tails in Cantor space. **Inclusion and equality of these compact sets are computably bireducible to inclusion and equality of uniformly $\Pi_2^0$ subsets of the naturals.** In particular both decision problems on pairs are $\Pi_3^0$-complete. The hard examples have countable limits whose third Cantor–Bendixson derivative is empty. This concerns sampled bit sequences only.

For the upper reduction take the set of finite words occurring arbitrarily late, a $\Pi_2^0$ set. It is precisely the prefix set of the omega limit by sequential compactness. Inclusion and equality of closed sets are determined by their prefixes. Inclusion of $\Pi_2^0$ sets is $\Pi_3^0$ by writing failure as existence of an element satisfying the first predicate and failing the second.

Conversely take a universal family $A_e$ of $\Pi_2^0$ sets, represented by indices $k$ on which machine $e$ has infinitely many fresh outputs. This representation follows by emitting one output for each longer verified initial segment of a $\forall u\exists v$ predicate. Use positions $32i+8$ with $i+1=2^e(2j+1)$ for its track, an arithmetic progression in $j$. At stage $s\ge4$, let $k$ be the exponent of 2 dividing $s$, so each $k$ is serviced infinitely often. If the number of fresh outputs for $k$ through $s$ simulation steps exceeds that at its preceding service (initially zero), place two ones at track positions
$$
3\cdot2^s,\qquad 3\cdot2^s+k+1.
$$
At every stage place an isolated one at $3\cdot2^s+2s+3$. Use zero elsewhere. The disjoint stage intervals have growing gaps. Recovering the possible stage and simulating the tests costs polynomial time in the position magnitude.

The limiting tails are exactly the all-zero sequence, all sequences with one 1, and all sequences with two ones separated by $k+1$ for $k\in A_e$. Indeed bounded windows eventually see at most one cluster, and a fixed two-point gap occurs arbitrarily late exactly in the specified case. Every listed placement occurs by starting the window an appropriate fixed distance before a cluster. Each two-point limit is isolated, and after removing those the singletons are isolated. Thus inclusion and equality reflect those of $A_e$ exactly. For completeness of the pair tests, a $\Pi_3^0$ predicate has the form $\forall k\,P(e,k)$ with $P$ uniformly $\Pi_2^0$. Compare the associated set with all naturals by inclusion from all naturals or by equality.

## A two-reading definition of every enumerable set

We can simultaneously arrange a further property of the same word. For **each** enumerable $S\subseteq\mathbb N$ there are positive integers $a,c$ such that
$$
x\in S\ \Longleftrightarrow\ \exists z>ax+c\quad
H(32z+12)\ \land\ H(32(z+ax+c)+16).
$$
Thus one existential number and two positive observations at linear times suffice, without an exponential address operation in the formula. Conversely every set defined by this template is enumerable. With no quantifier every finite Boolean combination of computable readings is decidable.

To implement this, at residue 12 mark exactly $32z+12$ with $z$ a power of two. At $32u+16$ for $u>0$, strip the highest binary bit of $u$, leaving $r$. If $r>0$, let $e$ be its exponent of two and put $x=(r/2^e-1)/2$. Mark the time if machine $e$ on $x$ accepts within $u$ steps. Reject all exceptions. The cost is polynomial in $1+u$. For a recognizer with index $e$, use $a=2^{e+1}$ and $c=2^e$. The inequality ensures that the stripped bit is exactly $z$. Powers of two give arbitrarily long clocks. These two isolated residues create no new high pairs at lag 1 modulo 32.

There is also a quantifier-free interpretation of the arithmetic operations on the domain defined by $H(32v+20)$. Use this residue to mark exactly $v=8^i$. For triples on that domain put $u=v_1+2v_2+4v_3$. At residues 24 and 28 of times $32u$ plus the residue, mark respectively addition and multiplication of the exponents, with the third exponent as result. Decode by the three disjoint binary bit positions in each octal digit, rejecting invalid codes. Coincident exponents cause no ambiguity. No new residues are adjacent. The theory of the natural numbers with addition, order and this one observed predicate therefore has exactly the many-one degree of true arithmetic. In one direction relativize quantifiers to the marked domain and use the operation graphs. In the other direction use arithmetical definability of the computable predicate. This conclusion concerns one fixed initial state.

## Direct transfer to and from bilinear equations

For **every** fixed infinite-image pairing, the [content theorem](Pairings.md) gives an unrestricted left-vector reading $\nu$ onto the naturals. Consider the two predicates
$$
H(\nu(X)),\qquad \nu(Y)\in C_{\nu(X)}.
$$
Both have fixed existential definitions by raw conjunctions of that pairing. So does the ternary predicate $\nu(Y)+\nu(Z)\in C_{\nu(X)}$. For the latter predicate, ask for an infinite set of left inputs $Y$ with distinct contents, satisfying it pairwise with parameter $X$. This is $\Sigma^1_1$-complete, by lifting any set along primitive multiples and projecting back. Even the distinctness proviso can be removed by building $\nu(Y)\ne\nu(Z)$ into the enumerable predicate before compiling it. We obtain a **single fixed existential bilinear edge definition** with a vector parameter whose infinite-clique problem is analytically complete.

In reverse, encode an unbounded existential Manin system in the halting tag of the lag, with the machine enumerating candidate solutions. Solvability is exactly the existence of two high readings at that lag. The same translation works for every enumerable problem. Higher quantified systems pass through the number-quantifier construction. These correspondences concern decision predicates and preserve the indicated quantifier levels. They impose no efficiency claim on the size of a first witness.
