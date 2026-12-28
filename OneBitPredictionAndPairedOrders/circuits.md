# The cost of the first negations and of completing a prescribed bit

## 1. Setup and results

Consider a single-output Boolean circuit with AND, OR, NOT and constants. Its inputs are positive variables. Order the gates topologically. Let $n=2M-1$, $M=2^r$ and $r\ge1$. We allow $r$ NOT gates, one below Fischer's general sufficient bound at these lengths. Padding by unused negations of constants is allowed. The first NOT **input** is denoted by $g$. The first NOT output is $1-g$. Circuit size counts all operation gates.

We prove the following results.

* For any $1\le p\le r$, the minimum size needed to compute the first $p$ negations in a completable prefix is polynomially equivalent to ordinary separator size on a sample of $2(2^p-1)$ layers of the Boolean cube. For just the first negation, this is ordinary separation of a disjoint pair of existential predicates. The prefix cost excludes the remaining gates.
* A depth-three target may come with a small correct circuit at the budget. Prescribing the opposite first NOT value at **one word** already gives a coNP-complete feasibility problem. The cost of completing that prescription captures arbitrary inductive separators of succinct layered graphs. When possible, the new first NOT input can differ from the supplied one on just that word.
* For the one-bit prediction problem with two supplied candidates, a class of positive-parameter templates captures all monotone languages in $\mathsf{NP}\cap\mathsf{coNP}$. On the matching templates, every predictor on explicit descriptions using $b$ NOT gates and size $s$ obeys $\log_2(s+2)=\Omega(n/2^b)$, using the external sparse matching lower bound specified below. This lower bound depends on a description convention and an explicit restriction on the predictor. The matching templates admit a polynomial-time predictor.
* Allowing one additional odd layer below the designated word to vary gives **all** of $\mathsf{NP}\cap\mathsf{coNP}$ using only positive parameter slots. The resulting parity templates force at least $\log_2 n-O(1)$ negations in every predictor regardless of size. This last bound needs no external matching theorem.

We give the details of the cut method used here. For background see [Kardeş, *Nearly Optimal Negation Bounds for Monotone Boolean Functions*](https://arxiv.org/abs/2612.00464) and the earlier note [*Saving one NOT gate, inductive separators and P versus NP*](../SparseSliceChartsAndNegationComplexity/structure.md). No priority assertion is intended.

## 2. Ranks and prefixes

Fix a Boolean function $f$ on the cube. Along an increasing chain count the steps on which $f$ changes from one to zero. Call each such step a drop. We can take steps adding one bit, since refining a chain never loses a drop. A rank is a nondecreasing integer function $R$ with values in $[0,M-1]$ increasing strictly at every drop.

Read the NOT outputs of a circuit for $f$ in order as the binary expansion of $Z$, first output most significant. Then $R=M-1-Z$ is a rank. Indeed, on comparable inputs the first NOT at which the outputs differ has a nondecreasing input when its predecessors are held fixed. If no NOT differs the final output cannot decrease.

Conversely any rank can be used to produce the NOT outputs in that order. The thresholds $[R\ge i]$ and the functions
$$
 G_i=[R\ge i+1]\vee([R\ge i]\wedge f),\qquad 0\le i<M,
$$
are monotone. The latter fact uses absence of drops at fixed rank. Use monotone circuits for them, possibly large. For each successive bit of $R$, OR over all higher prefixes $a$ the conjunction of the threshold for $a1$ followed by zeros and the already obtained complemented bits at zero positions of $a$. A prefix greater than the true one fails the threshold. A smaller one fails a complemented bit at the first difference. Negate the digit thus obtained. Finally OR the terms $G_i\wedge[R<i+1]$. Here the last comparison is monotone in the complemented bits and only the term for the true rank can contribute. Thresholds of binary numbers against constants have linear-size monotone circuits by recursion on the leading digit.

**Exact prescription test.** Given $p$ proposed NOT outputs, define $Q=2^p$, $t=M/Q$ and $B$ to be the integer with digits their complements. They are completable as functions precisely when $B$ is nondecreasing and every chain in a single fiber of $B$ has fewer than $t$ drops. Necessity follows by restricting the rank. For sufficiency, put
$$
 R(x)=tB(x)+d(x),
$$
where $d(x)$ is the maximum number of drops on a chain in that fiber ending at $x$. A change of fiber strictly increases $R$. Within a fiber the maximum can be extended along the chain. Thus $R$ is a rank with the prescribed prefix. If actual circuitry producing the proposed outputs is supplied, it can be retained and the remaining digits and final output computed as above.

For $p=1$, this test says that $g$ must be monotone, equal one on words admitting at least $M/2$ drops from the bottom, and zero on words admitting at least $M/2$ drops to the top. Indeed, the zero fiber is a down-set and the one fiber an up-set. This condition applies to every word. A test using only the two middle layers would not suffice for an arbitrary prescribed function.

### A compact choice of prefix

Call $x$ active if $f(x)=[|x|\text{ even}]$. Join active words by directed edges adding a single bit. Let a cut take value one at an active bottom, zero at an active top, and be nondecreasing on all active edges. Such a cut exists exactly when there is no active path from bottom to top. Put
$$
 j(x)=\left\lfloor (|x|+1-f(x))/2\right\rfloor .
$$
On active edges the increment of $j$ is exactly the drop indicator. On all edges it is at least that indicator. Consequently $[R\ge j]$ restricted to the active words is a cut for any rank $R$. Conversely a cut $H$ gives the rank
$$
 R_H=j-[\,x\text{ active and }H(x)=0\,].
$$
The endpoint conditions keep the values in range. When entering a subtracted word from an active word, the predecessor was also subtracted by closure. Entering it from an inactive word leaves $f$ unchanged and increases $j$ by one. These are the only cases needing an increment check.

Define the sampled graph by retaining the active endpoints and the active words of weights
$$
 2it-1,\ 2it,\qquad 1\le i<Q.
$$
Use an edge between consecutive listed layers, including endpoint layers, if there is an active path between the two words. Retain empty layers in this definition. A separator on this graph has the same endpoint and closure requirements as a cut.

**Theorem 1.** For feasible $f$ given by an ordinary size-$s_f$ circuit, let $P_p$ be the smallest number of gates in the first $p$ NOTs and their ancestors among all correct circuits at the budget. Let $S_p$ be the minimum ordinary separator circuit size on the sampled graph, with the word as input. Then
$$
 S_p\le P_p+\operatorname{poly}(n),\qquad
 P_p\le \operatorname{poly}(n)(1+s_f+S_p).
$$
The transformations producing the separator or the prefix are polynomial time. There is no bound here on the size of the uncharged completion. At $p=r$ the upper estimate also covers the complete output circuit.

**Proof.** At a retained interior word $j=it$. The cut $[R\ge j]$ there equals $[B\ge i]$ using just the given prefix. It is closed along all active paths between samples and satisfies the endpoint requirements, which proves the first inequality.

Conversely extend a separator by taking all active words reachable from a retained word labeled one, allowing paths of length zero. The extension agrees at every retained word by closure, since a path to another sample crosses all intermediate sampled layers. This extension may be expensive. But the thresholds $[R_H\ge it]$ for $1\le i<Q$ need the value of $H$ only where an active $j=it$. On those words use the given separator. The threshold is zero below weight $2it-1$ and one above weight $2it$. It has a small ordinary circuit and is monotone by existence of the extension.

Here and below we use the following thin-layer compilation. A monotone function zero below weight $a$ and one above weight $b$ with a size-$s$ ordinary circuit has a monotone circuit of size $n^{O(b-a+1)}(s+1)$ for $n\ge2$. Push negations to literals by keeping both polarities of gates. In this representation of the function $h$, replace $\neg x_\ell$ by
$$
 h|_{x_\ell=0}(y)\ \vee\ [|y|\ge b]
$$
where $y$ omits coordinate $\ell$. This lies between the zero and one restrictions of $h$. Thus no true negative literal on an accepting input is lost and no false negative literal on a rejecting input becomes true. The replacement is monotone and has interval $[a,b-1]$, with just a threshold at width one. Use the restricted original circuit at each step and share repeated substitutions. Thresholds on weights use polynomial size by the counting recurrence. This proves the bound, including constructibility. The same proof works with extra parameters if the initial circuit in literal form uses parameters only positively and the interval guarantee holds uniformly. In that case no complemented parameter is ever needed.

Compile the indicated thresholds this way. They suffice for the first $p$ digits by the binary construction above, as their remaining low digits are zero. All remaining monotone functions for the extension have finite monotone DNFs. At $p=r$ the sampled graph includes all active layers, and each final $G_i$ is zero below $2i-1$ and one above $2i+3$, since $j-1\le R_H\le j$. Thin-layer compilation gives the complete polynomial overhead in this case. $\square$

### Disjoint pairs and fixed families

At $p=1$ take on weight $M-1$ the pair consisting of active bottom-reachable words and immediate active predecessors of active words that can reach the top. These sets are disjoint by feasibility. Any sampled separator separates this pair. Conversely, on weight $M$ take the OR of separator values on **active** immediate predecessors. This extends an ordinary separator of the pair to a sampled separator with polynomial overhead. This explains why ordinary separator hardness is needed here. A monotone circuit lower bound on an unrelated input encoding need not survive passing to the middle layers.

For every fixed $p\ge1$ the following two statements are equivalent.

1. Every disjoint NP pair has a polynomial-time separator.
2. For every polynomial-time constructible feasible family of targets indexed in unary, polynomial in the index including its arity and with $r\ge p$, one can generate a completable prefix through $p$ negations in polynomial time on the unary index. The algorithm may depend on the family.

For the forward implication process the interior sampled layers in order. At a layer ask to accept the vertices reached from the preceding accepted layer by the sampled edges and reject vertices that can reach the active top. These predicates, including the unary index, form a disjoint NP pair. A path is certified by at most $n$ steps and the preceding layer's chosen separator is in P. At the first layer start with the active bottom if present. Inductively the accepted vertices cannot reach the top, proving disjointness at the next step. Work only with active vertices. There are a constant number of stages, so the resulting separator is in P and Theorem 1 compiles the prefix. This proof does not give a single time bound for a growing number of iterations.

For the reverse implication start with a disjoint NP pair $(A_0,A_1)$. Use the five layers
$$
 s,\quad (x,w_0),\quad x,\quad (x,w_1),\quad t .
$$
Join the source to valid certificates of the first language, join each left record to its input and each input to its right records, and join valid right certificates to the sink. No path connects $s$ and $t$. Use the schedule below with the central layer at weight $M$. Then $x\in A_0$ gives $M/2$ drops from bottom to the central encoding of $x$, while $x\in A_1$ gives $M/2$ drops from that word to top. Hence evaluating the first NOT input separates the pair. For background on disjoint pairs see [Pudlák](https://eccc.weizmann.ac.il/report/2001/044/).

## 3. A single prescribed change in a known solution

Use layered graphs of polynomially many layers with polynomial-length vertex labels, a unique source vertex on the first layer and sink vertex on the last, transitions only to the next layer, and adjacency circuits. The layer count is charged in unary. A separator takes one at the source, zero at the sink, and is nondecreasing on every edge.

Here are details of the schedule used in both directions. Subdivide each transition by an intermediate record holding its endpoints and the evaluation of its adjacency circuit. On both halves use width-three CNFs checking all gates, final acceptance and agreement with the visible endpoint. This transformation preserves separator size up to polynomial overhead, since one can label a valid record by the value at its tail. Pad all labels to an even common length $a$ with prescribed zeros. Use one block of $a$ pairs for each layer. A canonical word has earlier blocks full, its own block exposing one selected position per pair encoding the vertex, and later blocks empty.

Start by exposing the source in pair order. To traverse an edge, expose the next block in pair order with the old label fixed, then fill the remaining positions of the old block in order. At double exposure require the edge CNF. At the end fill the remaining sink positions. Check designated endpoint labels while exposed and the prescribed bits during initial and final filling. Ordered dummy bits may precede and follow the schedule. All canonical and double exposure weights are even with even initial padding. At even weights define the target to accept exactly valid stages, and give zero at odd weights. Each valid stage is a conjunction of clauses of width at most three. The OR over stages is a polynomial-size depth-three formula over literals. To center a designated canonical word at weight $M$, take $M$ a sufficiently large power of two, at least the unpadded schedule length plus eight, and prepend the required even padding. Append the remaining padding up to $2M-1$.

An active path between canonical stages must pass all intervening double exposures. A fully exposed label cannot change between comparable words in which it remains fully exposed. Hence such paths project to graph paths. Conversely every graph edge expands to an active segment. A graph separator extends on valid even stages by reading the old label up to, but excluding, double exposure and the new one thereafter. Use one in the initial phase and zero in the final phase including terminal padding. At two comparable active even stages two levels apart this assignment is nondecreasing. Within a phase the read label is unchanged, and at double exposure the edge condition supplies the comparison. A two-step jump cannot skip an even boundary. At odd words take the OR over active immediate predecessors labeled one. The last even stage has zero label, so the top is labeled zero. This gives a cut of polynomial overhead and verifies the schedule assertion used in Section 2.

**Theorem 2.** There is a polynomial-time construction from such a graph giving a depth-three target $f$ and an explicit correct polynomial-size $r$-NOT circuit. Its inversion complexity is exactly $r$. Write $v=1^M0^{M-1}$. The supplied first NOT input is
$$
 g_0=[|x|\ge M]\wedge[x\ne v].
$$
A correct circuit at the same budget with $g(v)=1$ exists exactly when the sink is unreachable. In that case one can take $g_1=[|x|\ge M]$. The minimum size under either prescription $g(v)=1$ or $g=g_1$ is polynomially equivalent to the minimum graph separator size. Here overhead is polynomial in the graph description including its layer count.

**Proof.** Center the source at weight $M$ and order coordinates so its canonical word is $v$. Delete the term of weight $M-2$ entirely. There is now an empty active layer at that weight. Use the cut $H=[|x|<M-2]$ and the rank construction in Section 2. At weight $M-1$ all words are active and subtracted. At weight $M$ only $v$ is active, and it too is subtracted. All other words of that weight have $j=M/2$ and are not subtracted. At larger weights the rank is at least $M/2$, and at smaller weights than $M-1$ it is below $M/2$. Thus the first digit is exactly $g_0$, also expressible using an OR over coordinates outside $v$'s support. The cut gives the promised full circuit. Along the initial schedule the even stages through weight $M-4$ and the stage at $v$ each drop to zero at the next step, giving $M/2$ drops. With fewer than $r$ negations there are at most $M/2-1$ drops.

If $g(v)=1$, extraction of $[R\ge j]$ gives value one at $v$. Restrict the cut to canonical words beginning there. Edge expansion and the final sink segment show that this is a separator. Conversely start with a separator and use the schedule extension from the source onward. Before the deleted stage use one, at the deleted stage and at weight $M-1$ use zero. There is no crossing constraint at the empty layer. This cut gives a polynomial-overhead implementation, and now $v$ is not subtracted, so $g=g_1$. This proves the theorem.

Existence for the one-word prescription on these promised inputs is coNP-complete. For membership a violation is witnessed by a chain from $v$ to the top with $M/2$ drops. In general for a feasible target the maximal legal first input is the indicator of **not** having that many drops to the top. Its one-set is upward closed and disjointness of the two forced sets follows from feasibility. For hardness take a middle layer of assignments connected from the source and joined to the sink exactly on satisfying assignments of a given CNF. The known circuit is supplied by the construction. This is a decision about a prescribed change. It is different from the task of finding any valid bit when a correct circuit is already supplied.

## 4. A lower bound for predicting the bit on descriptions

Now the input consists of a depth-three formula $D$ and two circuits with at most $r$ negations, at least one correct for $D$. The target has inversion complexity exactly $r$. The predictor may return either bit occurring as the first NOT output at $v$ in **any** correct implementation with at most $r$ negations. Fix a description format listing gates, wires, topological order and constant slots, where a zero or one at a constant slot is recorded by a single bit independent of all other fields. The formulas are over literals with constants allowed. There is no compression or simplification of the listed descriptions. This convention matters for monotone projections.

**Theorem 3.** For every sufficiently large critical arity $n$, there are polynomial-length descriptions of the stated form on which every correct predictor circuit of size $s$ using $b$ negations satisfies
$$
 \log_2(s+2)\ \ge\ c\,n/2^b .
$$
Here one can use a common polynomial padded length, and $n$ denotes the arity of the target, not the bit length of the description. In particular every predictor of size polynomial in the description length needs $\log_2 n-\log_2\log_2 n-O(1)$ negations. The theorem uses the sparse monotone matching result specified in Section 5. That section gives a second estimate using an earlier matching theorem.

### Positive parameters in both candidates

Suppose $h(X)$ has two witness tests with $a$ bits of witness each, expressed as width-three CNFs. The first test $A(w,X)$ certifies $h=1$ and uses parameter bits $X$ only positively. The second $B(w,X)$ certifies $h=0$ and uses $X$ only negatively. Require exact existence of the indicated certificates, so on each $X$ exactly one test is satisfiable. Use an even $a\ge2$ by padding, with $2a+2\le M-1$. All occurrences of parameters in the final descriptions will be constants set positively from $X$.

Use left and right blocks of sizes $M,M-1$. In each block a schedule starts by exposing one bit in each of $a$ pairs in order, encoding a witness. There are two designated spare positions in the right block. Immediately after right exposure fill these two positions in either order. In both blocks fill the other positions of the pairs in order after exposure and any designated spare steps, and finally the remaining spare positions in order. Fill the left block before starting the right one.

Put $L=a$ and $U=M+a+1$. All even stages are accepted when valid, with the left test $A$ imposed at weight $L$. At odd weights the target is zero with one exception. At weight $U$, on valid stages, it is one if and only if the right witness **fails** $B$. Thus $U$ is an odd checkpoint. Its extra accepting terms impose stage validity and violation of a single clause of $B$, one term per clause. In particular they use $X$ only positively. Stage validity uses only fixed literals and exactly-one tests on pairs, including the two spare positions at the odd checkpoint. These conditions pin the exact weight without a counting gate. The whole formula is an OR of width-three CNFs of polynomial size.

Any active path passing through the even stages at $U-1$ and $U+1$ must use a valid stage at $U$. Indeed the same exposed assignment occurs at both comparable even stages and the only possible intermediate step fills one designated spare position. If $h=1$, a left witness supplies an active path from the bottom to $v$. If $h=0$, a right witness supplies an active path from $v$ to the top. Each gives $M/2$ drops. Thus the forced first NOT input is $h(X)$.

The following two modifications give explicit candidates.

1. Delete the term at $L$. The cut $[|x|<L]$ works since the entire layer at $L$ is inactive.
2. Accept **all valid** stages at $U$, independent of $B$. Use cut value one below $U$, zero above it, and at weight $U$ the OR of the active predecessor indicators. No active word of weight $U$ can have both an active predecessor and an active successor. The preceding two-spare-position argument would force validity there, hence inactivity. This verifies closure, including at invalid odd words.

When $h=0$ the first modification leaves the target unchanged, and when $h=1$ the second does. The other modification changes the target, witnessed by a valid stage encoding a satisfying assignment for the deleted test. Feasibility follows and $M/2$ drops already give the exact inversion complexity.

It is essential that the **descriptions of the compiled candidates** use no complemented parameters. In each modified target the only parameter-dependent stage left has a rank $R_H$ independent of those parameters. In the first modification it is the odd stage $U=2j'-1$ on the zero side of the cut. When $f=0$ the raw rank $j'$ is reduced by one, and when $f=1$ the raw rank is already $j'-1$. In the second modification the remaining checkpoint $L=2j'$ lies on the one side. The raw rank is $j'$ regardless of $f$ and nothing is subtracted. All other ranks and the cuts are parameter independent. Consequently the threshold circuits can be built with all parameters specialized to zero. The functions $G_i$ have literal descriptions using parameters only positively, by the formula for $G_i$ and the positive target representation. Apply the parameter-preserving thin-layer construction of Section 2. The digit negations and output assembly require only the existing wires. Every varying slot in both candidates and the target is now an uncomplemented copy of a bit of $X$. This proves a monotone projection to the **entire promised description**, with a forced predictor output $1-h(X)$.

### Which functions occur on promised templates?

**Theorem 4.** Consider templates constructible in polynomial time from the parameter length in unary. Their arity $n$ and description length are polynomial in the parameter length. Each description slot is constant or a parameter bit. Require on every parameter string that both candidates meet the budget, at least one is correct, and the first NOT input at $v$ is forced among all correct implementations at the budget. Require $D(v)=1$, zero at all odd weights below $M$, and monotone dependence on parameters at each even-weight word below $M$. Then the forced first NOT inputs, as languages of the parameters, are exactly the monotone languages in $\mathsf{NP}\cap\mathsf{coNP}$. In the realization direction one can insist on the exact inversion promise and exactly one correct candidate for every parameter string.

**Proof.** On a feasible target the two extreme possible first NOT inputs are the indicator of $M/2$ or more drops from the bottom and the indicator of fewer than $M/2$ drops to the top. Both are monotone and legal by the prescription test. If the bit is forced, it equals each of these indicators at $v$. Thus paths of polynomial length certify each answer. Since a chain ending at $v$ has at most $M$ unit steps, with odd stages giving zero and with $D(v)=1$, attaining $M/2$ drops is equivalent to having an increasing unit-step chain from bottom to $v$ with all earlier even stages accepting. The same certificate remains valid upon increasing any parameters. This proves the upper inclusion.

Conversely, given such a monotone language with characteristic function $h$, for a positive certificate guess a word $Y$ of the same length with $Y\le X$ and verify its membership using an NP witness. For a negative certificate guess $Y\ge X$ and verify its nonmembership. Monotonicity gives equivalence, since $Y=X$ is available. Use clauses $\neg Y_i\vee X_i$ on the first side and $Y_i\vee\neg X_i$ on the second. The remaining verification is independent of $X$ and converts to width-three constraints by the truth tables of polynomial-size verifier circuits constructed from the fixed verification algorithms. These are precisely the two tests of Section 4. Choose a critical arity large enough for their polynomial witness lengths. All promises and the required parameter polarities now follow from that construction. $\square$

With arbitrary pairs of opposite signed slots $X_i,\neg X_i$ and without the monotonicity condition at lower even stages, the analogous classification gives all of $\mathsf{NP}\cap\mathsf{coNP}$. Indeed the upper bound uses the same two path certificates. For the converse verify membership and nonmembership directly on the parameter word, using signed slots for whichever bit values occur after compilation. This last reduction does not preserve a negation budget on the predictor.

## 5. Applying the projection

Use $T$ independent copies of perfect matching on edge subsets of a fixed bipartite graph with $m$ vertices on each side and maximum degree three. Let $h$ be their disjunction. The witness length above is $O(Tm)$ with an absolute constant.

For the positive test choose a copy and guess its matching. One can use a selector bit and a set of matching bits for each copy. Enforce at least one selector, and at selected copies require exactly one chosen incident edge per vertex. Availability uses clauses of the form $\neg\mathrm{selected}\vee\neg\mathrm{chosen}\vee X_e$. For the negative test supply in each copy a left set $S$ and a right set $J$ with $|J|<|S|$. Require $\neg S_i\vee J_j\vee\neg X_{ij}$ for each allowed edge. Hall's theorem gives precisely failure of perfect matching. All remaining checks are parameter independent. The two cardinalities can be compared in linear Boolean circuit size. Compress triples of one column of binary weight into a sum bit and a carry to the next column, decreasing the total number of bits by one per full adder until two rows remain. A final binary addition and comparison use logarithmic length. Gate truth tables give width-three clauses with a linear number of additional witness bits. Padding brings both tests to a common even length.

We use [Claude, *Monotone circuits for perfect matching need size $2^{\Omega(n)}$*, Theorem 1.1](https://raw.githubusercontent.com/anthropics/crypto-notes/main/notes/000153-matching-monotone-exponential/matching-monotone-exponential.pdf), specifically the existence of such maximum-degree-three hosts with monotone circuit lower bound $2^{\Omega(m)}$. We use this as an external theorem. Counting the $O(m)$ input nodes makes no asymptotic difference.

For completeness the disjunction step is due to [Cruz, *A single-output reduction for circuits with few negations*](https://eccc.weizmann.ac.il/report/2026/361/). If a circuit with at most $q$ NOT gates computes the OR of $2^q$ independent copies of a zero-preserving function, one can compute one copy monotonically with at most $q$ additional binary gates. To see this, split the OR into halves $F(X)\vee F(Y)$. Let $g(X,Y)$ feed the earliest NOT. If $g(0,y)=1$ for some $y$ with $F(y)=0$, fix $Y=y$ and replace the NOT by zero by monotonicity. Otherwise set $X=0$, replace the NOT by one and OR the output with $g(0,Y)$, retaining its existing subcircuit. This is correct because $g(0,Y)\le F(Y)$. Repeat, dropping surplus copies by zero substitution when needed.

Take $T=2^{b+1}$ and $m=\lfloor c_0 n/T\rfloor$ with sufficiently small absolute $c_0$ to meet the witness length condition. The case of bounded $n/T$ is immediate by adjusting constants. Substitute the description projection into the predictor and add one NOT to obtain $h$. The disjunction step gives a monotone circuit of size $O(s+1)$ for a single test, using $b\le s$. This proves Theorem 3. Sizes of all constructed descriptions are bounded by one polynomial in $n$ independently of $T$. Constant padding is permitted to put them at the same length.

**Fallback.** Without the sparse matching theorem, [Rao, *Monotone circuit lower bounds from spread matchings*](https://eccc.weizmann.ac.il/report/2026/129/) gives $\log_2(s+2)=\Omega((n/2^b)^{1/4})$. Use complete bipartite hosts on $m$ vertices per side, where $m$ is a small constant times $\sqrt{n/T}$ rounded down. In this case the witness tests use $O(Tm^2)$ bits, implementing exactly-one edge checks by a linear-size running count capped at two for each vertex. Rao's bound is $2^{\Omega(\sqrt m)}$. This yields the indicated estimate with the same disjunction argument.

**Limit.** In the constructed descriptions the parameter bits can be read at designated availability slots. The assignment of slots to graphs is fixed for each template. Ordinary matching algorithms determine the forced bit in polynomial time on these templates, with their graph and slot organization given. Thus limiting negations in the predictor can already make a tractable subclass hard. The result gives no unrestricted superpolynomial circuit lower bound and does not decide P versus NP.

## 6. Dropping the lower-odd-layer condition

**Theorem 5.** Keep all the template conditions of Theorem 4 except the condition that lower odd layers give zero. Even with all description slots still positive, the forced first NOT inputs are now exactly the languages in $\mathsf{NP}\cap\mathsf{coNP}$. In particular, for a collection of polynomial-length descriptions at each large critical arity $n$, any predictor needs
$$
 b\ \ge\ \log_2 n-O(1)
$$
NOT gates **at every size**. Each description has exactly one correct candidate. The NOT gate count here is measured on the description bits. The bound is in terms of target arity.

**Proof.** The two path certificates still give the upper inclusion. For the converse give each side of the schedule a verifier, for membership on the left and nonmembership on the right. Split each verifier into two width-three CNFs $P(w,X),N(w,X)$ on the **same** witness. The first uses parameters only positively and the second only negatively. To do this guess a copy $Y$ of the parameter word as part of $w$, check the verifier on $Y$ using gate clauses in $P$, and impose $Y\le X$ in $P$ and $Y\ge X$ in $N$. Existence of a witness satisfying both tests on one side is exactly the corresponding language predicate. Use a common even witness length $a$ with $2a+4\le M-1$.

Use Section 4's schedule with **four** designated spare positions in each block, filled immediately after exposing the assignment and before completing pairs. The checkpoint weights are $d=a$ on the left and $d=M+a$ on the right. For each side let $E$ denote the set of valid words at that checkpoint before testing the witness. At weights $d,d+1,d+2$ replace the usual schedule values by these rules.

1. At $d$ accept exactly $E$ with $P$ true.
2. At $d+1$ consider every immediate successor of an $E$ word. If it was obtained by adding a designated spare position, accept it exactly when $N$ fails on that assignment. Accept every other such successor. Reject all words outside this successor set.
3. At $d+2$ accept all words reached by adding two positions to a word of $E$, and no others.

Use the ordinary valid-even-stage rule elsewhere and reject at all remaining odd stages. These are depth-three formulas over literals with positive parameters. For instance enumerate the one or two added positions. They must have been zero in the preceding $E$ word. Equivalently impose their final ones and impose the $E$ clauses after replacing those positions by zero. Whether an added position at $d+1$ is designated is unambiguous since every $E$ word has all four designated positions zero. The assignment is unique in the designated case. A failed $N$ is expressed by enumerating its violated clauses. This gives polynomial length.

Every accepting odd word now has **all** immediate successors accepting. At each checkpoint $d$ there is a drop to an immediate successor if and only if the corresponding verifier has a witness satisfying both tests. Indeed a drop must start at a valid $E$ word passing $P$, and only a designated step failing to be accepted can give the drop, which requires $N$ true. Conversely any such witness allows that step. Its ordinary schedule is active throughout that half of the cube, including weight $d+2$. In particular the successful half gives $M/2$ drops to or from $v$, forcing the bit and the lower bound of $r$ on inversion complexity.

For each of the two possible checkpoint weights $d$ use the candidate rank
$$
 R_d(x)=\left\lceil |x|/2\right\rceil-[\,|x|>d\,].
$$
This is nondecreasing, in range, and strictly increasing at every even-to-odd step except the one starting at $d$. No odd-to-even step is a drop by saturation. Thus if the verifier at $d$ has no witness, this is a valid rank. At every parameter assignment exactly one of the two ranks is valid.

Both candidates are built without deciding which rank works. Compile the thresholds of the rank directly. For $G_i$ run the thin-layer substitution of Section 2 on its positive-parameter literal description. The same constant-width estimate holds since $\lceil|x|/2\rceil-1\le R_d\le\lceil|x|/2\rceil$. This construction uses only syntactic restrictions, thresholds and positive occurrences of parameters. Its correctness proof applies **separately at each parameter setting at which the rank is valid**. No monotonicity assumption on the other settings is needed to write down the circuit. The first NOT input is the leading digit of $R_d$ on all settings. Its value at $v$ is zero for the left checkpoint and one for the right checkpoint. Thus the other candidate cannot be correct by the forced-bit argument. All targets are feasible, with the exact inversion complexity claimed.

Finally take parity of $m$ parameter bits. Verification of either parity uses $O(m)$ gates and witness positions by a running XOR calculation encoded by constant-size gate clauses. Thus at each sufficiently large critical $n$ we may take $m=\lfloor c n\rfloor$ for a small absolute $c>0$. Substitution of the positive slots into a predictor produces a circuit for complemented parity with no additional negations. Along a maximal chain this function has at least $\lfloor m/2\rfloor$ drops. The rank argument of Section 2 gives $2^b-1\ge\lfloor m/2\rfloor$, proving the bound. $\square$

The parameter projection for Theorem 5 permits a changing odd layer below $v$. This is why the monotone classification in Theorem 4 and the unconditional inversion bound are compatible. The parity templates have a polynomial-time solution by reading the designated parameter slots. Neither lower bound rules out an unrestricted polynomial-time predictor.
