# Splitting on Boolean combinations of languages with large circuits and exact joint counts

Let $U$ be the finite binary strings. Write $L(A)$ if some language above $A$ under polynomial-time many-one reduction has a p-equipollent partner to which it is not p-isomorphic. Here a p-equipollence is a bijection of the two languages, polynomial-time computable both ways on the respective domains. A p-isomorphism is a permutation of $U$, polynomial-time computable both ways, taking one language onto the other. [Grochow's Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12) asks for infinitely many p-isomorphism classes in a single p-cardinality above each language.

[Li](https://arxiv.org/abs/2310.17762) proved an almost-everywhere circuit lower bound in symmetric exponential time. [Hitchcock](https://arxiv.org/abs/2605.03306) studied large circuits in this class by strategies extending finite prefixes. We use Li's lower bound and a different extension argument. We arrange that certain moves change only two rows of one length, preserving every joint count. The resulting freedom controls the splitting of arbitrary finite Boolean combinations.

## Theorem

An array $B$ assigns to each word $x$ an infinite binary row $B(x)$ with columns numbered from zero. For a finite list $T$ of Boolean functions depending on finitely many columns, set
$$
 D_T(B)=\{(t,x)\mid t\text{ is a position of }T,\quad T_t(B(x))=1\}.
$$
Use fixed readable tags for positions and regard malformed inputs as absent. Write $S(T)$ for the union of the **essential** supports, counting a column only if changing it alone can change some function in the list.

There is one array $B$ decidable uniformly in the column and word in $\mathsf S_2\mathsf E$ with the following properties.

* At every length $n$, the first $r=\lfloor n/2\rfloor$ bits of the rows have precisely the uniform distribution. Each of the $2^r$ patterns occurs $2^{n-r}$ times.
* For every fixed nonconstant Boolean function $f$ of finitely many columns, the language with bit $f(B(x))$ requires Boolean circuits of size $\Omega_f(2^n/n)$ at **every sufficiently large** length $n$.
* $L(D_T(B))$ holds for every list $T$.

Let $\mathcal K$ be any hereditary arithmetical $\Sigma^0_3$ family of finite sets of column indices containing the empty set. Fix any unbounded nondecreasing natural-valued function $h$ computable in polynomial time on unary inputs. There is an array $A$ obtained by transposing rows of $B$ within lengths, at most once per length, with at most $h(n)$ moved words in total through length $n$. The permutation is computable in deterministic time $2^{O(n)}$. The same uniform time class, exact counts and circuit bounds hold for $A$. For every $T$ simultaneously,
$$
 L(D_T(A))\quad\Longleftrightarrow\quad
 \text{Conjecture 4.9 holds}\ \text{ or }\ S(T)\in\mathcal K.           \tag{1}
$$
All these arrays have zero bits in columns $j\ge r$ at length $n$.

In particular, on failure of the conjecture, the attainable patterns on joins of individual columns are exactly the hereditary $\Sigma^0_3$ families containing the empty set. This remains true when we require that each list gives the same answer as the join of its essential columns. For example, one can give two columns that split individually but whose join and exclusive-or both fail to split. Thus proving binary join closure even for pairs of such columns of sparse row permutations of the single array $B$ would suffice for the conjecture. We do not determine its truth value.

## 1. The local criterion

A copy in a set means an injection of $U$ into it computable in polynomial time with polynomial-time inverse on its image. Clock all routines, with defaults off their required domains. The image of a copy is in P by round trip. Every P set containing a copy is p-equipollent to $U$. Indeed pad the input injectively and decodably by a sufficiently large polynomial so that the copy output is longer than the original input, using the inverse length bound. Embed back by prefixing a bit. Both images are in P. Trace each path of the two injections back to its start by decreasing length and use alternate edges from that start. This computes the matching in polynomial time both ways.

A polynomial-time map $q$ on $U$ is consistent for $D$ when the two membership values have disjoint images. Then
$$
 L(D)\quad\Longleftrightarrow\quad
 \text{some consistent }q\text{ has no copy in }q(U\setminus D).     \tag{2}
$$
For the forward direction take a reduction $s$ from $D$ to a witness $C$ and reciprocal maps $g,h$ witnessing its p-equipollence with $C'$. The P sets $P_0=\{x\mid h(g(x))=x\}$ and $P_1=\{y\mid g(h(y))=y\}$ correspond under the maps. There can be no copy in $P_0\setminus C$. Otherwise, with $R$ its image, keep $g$ on $P_0\setminus R$ and match $R\cup(U\setminus P_0)$ with $g(R)\cup(U\setminus P_1)$ by the preceding paragraph. Both sets are negative and this would give a p-isomorphism. Use $0s(x)$ as label if $s(x)\in P_0$, and $1$ otherwise. A copy in the negative labels would give the prohibited copy after avoiding the single sentinel by restriction to an input prefix cone. Conversely, with $Y=q(U\setminus D)$ take languages with complements $00Y$ and $00Y\cup01U$. Both receive $D$ by the tagged labels, agree on $00U$ and have remaining parts in P containing $11U$. They are p-equipollent and only one complement contains a copy.

Adjoining a separately tagged sparse set to a set without a copy cannot create one. Indeed on variants $xv$ with $|v|=|x|$, a proposed copy can send only polynomially many to the sparse tag, by the length bound and injectivity. For long $x$ try one more variant than this bound and take the first output on the old tag. The inverse recovers $x$ as the first half. A fixed prefix bypasses short inputs.

We need the following consequence of failure of the conjecture.

**Lemma.** In that case every total polynomial-time injection on $U$ has a copy in its image.

Suppose instead that $q$ is an exception. Modify it to give $0q(x)$ when $|x|<2^{|q(x)|}$ and $10^{|x|}1q(x)$ otherwise. This is still a polynomial-time injection. Its image $V$ is decidable by finite search. The second tag has only polynomially many outputs through each length, so $V$ has no copy.

For arbitrary $D$ form languages with complements $00q'(U\setminus D)\cup M_i$, using the modified injection $q'$ and P sets $M_i\subseteq10U$. They all receive $D$ by $00q'$ and are p-equipollent as before. Make their complements pairwise incomparable for embeddings with polynomial-time inverse. Schedule every tuple $(i,j,H,K)$ with $i\ne j$ and clocked forward and inverse routines. On a deterministic machine activate $i$ at time $a$ and examine $10x$ in length-lex order on a tail with $|x|>a$ and $|10x|$ above all output lengths of $K$ on inputs of length at most $a+2$. Keep $i$ active until a failed round trip or an output outside $00V$. Wait through time $|x|$ for each test and also through $|y|$ for a final output $10y$. Put $10x\in M_i$ exactly when time $|x|$ is active for $i$. Times are machine steps and can be marked by advancing a tape each transition, so membership takes polynomial time by simulation. Each task ends, since otherwise restriction to a prefix cone in the tail gives a copy in $V$. A terminal output $10y$ with a successful round trip has $|y|>a$ and misses $M_j$. Hence the proposed embedding fails. The infinitely many distinct isomorphism types above every $D$ contradict the assumed failure, proving the lemma.

## 2. A common array

Take $H_*$ in $\mathsf S_2\mathsf E$ requiring circuits of size $\Omega(2^m/m)$ at all sufficiently large lengths $m$, by Li's theorem. For $n\ge1$ parse each word as
$$
 x=bvz,\qquad |b|=1,\quad |v|=r,\quad |z|=n-r-1.
$$
In a block with fixed $b,z$ the initial row is $v$ followed by zeros. The region $b=0$ will be left this way in $B$.

For $b=1$, when $z$ begins with the prefix code $1^k0\,1^j0$ with $0\le j<k\le r$, replace bit $j$ of $v$ by its exclusive-or with
$$
 H_*(v_{\ge k}\,z'),
$$
where $v_{\ge k}$ is the suffix after the first $k$ bits and $z'$ is the remainder after the code. This operation permutes each block's patterns and is its own inverse. At length zero use the zero row.

For any fixed nonconstant $f$ using only the first $k$ bits, take a pivotal pair of assignments differing in bit $j$. Fix $b=1$, the code for $(k,j)$ and the first $k$ bits of $v$ to one assignment. On the remaining $m=n-O_f(1)$ free input bits the function is $H_*$ or its negation. This gives the required lower bound. Changing at most two words of this length in this region still gives that bound, since restoring the old function needs only $O(n)$ extra gates. Changes in the other region do not affect the restriction.

### Hitting proposed copies

Enumerate triples $(T,H,K)$ of lists and clocked polynomial-time forward and reverse maps. We may take descriptions of length at most $e+O(1)$ and clock bounds $(m+2)^{e+2}$ at index $e$, using explicit truth tables and unary exponents, with defaults for malformed codes. Our labels below use two constant symbols and a tagged literal encoding of $(t,x)$ of length $|x|+O_T(1)$ for valid positions.

For $i\ge1$ put $a_i=2^{2^{i^2}}$. In the window $[a_i,a_{i+1})$ use the triple with index the exponent of two dividing $i$. Compute
$$
 H(0^{m_i}),\qquad m_i=a_i^{2(i+10)}.
$$
If the output is a literal for a valid position $t$ and a word $x$ of length $n$ in this window, beginning with $1$, with $T_t$ nonconstant and supported on the first $r$ columns, arrange $T_t(B(x))=1$. Choose a satisfying pattern of $r$ bits and exchange the row at $x$ with the row having this pattern in the same block. In all other cases do nothing. This finishes $B$.

Two timing facts will be used.

1. For a fixed triple in sufficiently late assigned windows, a successful round trip forces the output, if a constant or valid literal, to be a literal of payload length in this window. Indeed $K$ on lengths at most $a_i+O_T(1)$ cannot reach $m_i$, and the forward clock is less than $a_{i+1}=a_i^{2^{2i+1}}$.
2. Every sufficiently late interval $[a,2^a)$ contains an entire window of this triple. If $a_i\le a<a_{i+1}$, boundedly many subsequent windows suffice by periodicity of the assigned index. For fixed $c$, $a_{i+c}<2^{a_i}$ eventually, by taking two binary logarithms.

Uniform evaluation fits the asserted class. The active window can be found by capped arithmetic. Simulating its forward clock takes deterministic time $2^{O(n)}$ since the logarithm of the clock is $O((i+10)^2\log a_i)$ and $a_i\le n$. Only an output at the queried length needs a transposition. Its partner is found by the same block permutation applied to the chosen pattern. Thus the bit to return depends on a bounded number of $H_*$ bits on inputs of length at most $n$. More explicitly, the possible partner slots are known from the pattern by flipping or keeping one specified bit. All bit queries for these alternatives can be made nonadaptively. For clarity, represent each bit by a predicate where a first-player witness can force a true bit and a second-player witness can force a false bit. Use the following symmetric procedure. For a candidate vector $u$ the first player supplies witnesses forcing each claimed bit $u_l$ in the corresponding orientation, and the second supplies the analogous data for a candidate vector $v$. If the vectors coincide use that vector. At their first difference run the two opposite witnesses against each other, and use the vector winning that bit. A player supplying the true vector and its witnesses therefore forces the correct vector. This gives the required symmetric predicate.

## 3. The sparse exchanges

Fix $\mathcal K$ and $h$ as in the theorem. Write $J\in\mathcal K$ as $\exists u\,\forall v\,\exists w\,R(J,u,v,w)$ with computable $R$. Number pairs $(J,u)$ by $p$. Dovetail the successive searches for $w$ for each pair, advancing $v$ by one on each success. After each success pause everything for an interval active for that pair. Starting at machine time $a\ge2$, stay active until a time $b\ge2^a$, then neutral through at least $2^b$ before resuming. This is implementable by marking elapsed time on a tape and counting through all binary strings of the marked length, allowing longer finite delays. Prepare the pair data before activation. Simulation for $n$ steps recovers the label at time $n$ in polynomial time. True pairs receive infinitely many intervals, false pairs only finitely many.

Give each task $(T,q)$ a number $d$ with $q$ a clocked polynomial-time label map. Use standard encodings with projections polynomial-time in the code size, clock exponent at most $d+2$, and explicit finite supports. For every essential column $j\in S(T)$ choose a position $t$ and an assignment witnessing its pivotality for $T_t$. Orient the pair from output zero to output one, and extend both assignments with zeros. Schedule each pair $(d,j)$ periodically by assigning to length $n\ge1$ the pair decoded from the exponent of two dividing $n$ using a standard pairing. At this length there is only one possible owner.

Discard the assignment if $j$ is inessential, if any required column lies beyond the first $r$ bits, if $n<2^{(d+10)^4}$ or if $h(n)<2(d+1)$. Also discard it if time $n$ is active for a pair $p$ with $d\ge p$ and $j\in J$ for that pair. For a retained assignment write $v^0,v^1$ for the first $r$ bits of the oriented assignments. The candidates of task $d$ at length $n$ are
$$
 (t,0v^0 z)\qquad (|z|=n-r-1).
$$
Each has baseline output zero for its tagged function. Its companion uses $v^1$ and is never a candidate.

Within each task look for a collision of $q$ on two distinct candidates, ordered first by maximum payload length and then lexicographically. If there is one, at a longest member of the first pair transpose that word's row and its companion row, breaking ties deterministically. This defines $A$. Both affected rows change only in column $j$. The two candidates in the selected collision now differ in membership, even in a tie, because the companion is not a candidate. Distinct tasks have disjoint lengths. There are at most $h(n)$ moved words through length $n$, since a task moving two of them has $2(d+1)\le h(n)$ and acts at most once.

The transposition permutation is computable in deterministic time $2^{O(n)}$. At length $n$ check the owner and if retained enumerate its pairs through length $n$. The longest-member rule makes this sufficient. The schedules, including all earlier lengths for this task, can be computed by bounded simulation and capped arithmetic. Truth tables and tags may be encoded explicitly with variable indices in unary, so their processing is polynomial in $n$ for a retained task. There are at most $2^{2n+2}$ candidate pairs since each length uses just one position. The clock bound $(n+O_T(1)+2)^{d+2}$ and universal simulation overhead fit the stated time uniformly by the cutoff, taking tags of size at most $O(d+1)$. This proves the time bound. The transpositions preserve all counts, and the lower bound uses only the unchanged region beginning with $1$.

## 4. Verification of the splitting pattern

Suppose $S(T)\in\mathcal K$. Choose a true pair $p$ with $J=S(T)$. Define polynomial-time labels for the tagged language as follows.

* Give malformed inputs and positions with constant functions the constant symbol of their membership value.
* On a word beginning with $0$ at a time active for this particular $p$, likewise give the constant of its membership value.
* Elsewhere give the tagged literal.

The second rule is polynomial time. The unmodified rows there are explicit, and only tasks $d<p$ can change a relevant column during these intervals. There are finitely many corresponding exceptions to hardwire. No copy can lie in the negative labels. For its alleged routines $H,K$, take a sufficiently late full test window inside such an active interval. A successful round trip and a negative label force a literal at a nonconstant position and a word beginning with $1$, by the two timing facts. The window construction made precisely that output positive, a contradiction. Thus (2) gives $L$. For $B$ alone the same argument uses constant membership labels throughout the region beginning with $0$, with no exceptions and no restriction on times.

Now suppose the conjecture fails and $S(T)\notin\mathcal K$. This support is nonempty. Fix any consistent $q$ and its task $d$. For every sufficiently large $N$ some assignment of this task survives in $[N,2N]$. Indeed the interval sees at most one active interval by the neutral delays. Each necessary $(d,j)$ occurs there by periodicity, past every fixed cutoff. If all are suppressed, the active pair has $p\le d$ and $J\supseteq S(T)$. Such a pair is false by heredity and only finitely many such intervals occur in total.

Consistency means there was no collision on the candidates, so they all remain negative. There is a total polynomial-time injection into them. On input $x$ take $N=4(|x|+c)$ with a fixed sufficiently large $c$. Find the first surviving assignment in $[N,2N]$ by scanning and use $z$ beginning with $1^{|x|}0x$, padded by zeros. The length $n-r-1$ suffices, and $z$ determines the input. Composing with $q$ gives a total polynomial-time injection into the negative labels. Its image contains a copy by the lemma, excluding $L$ by (2). This proves (1), since truth of the conjecture already implies $L$ everywhere.

Finally, on joins of individual columns any uniformly decidable array gives a hereditary family by reduction, and constants split by (2). To see the arithmetical bound, guess a polynomial-time label map and test consistency universally. As in the lemma replace very long preimages by a length-bearing second tag. This preserves consistency and absence of a copy by the sparse-tag argument. The modified negative image is decidable uniformly by finite search. Absence of a copy now says that every clocked forward and inverse pair has a counterexample to target membership or round trip, a $\Pi^0_2$ test. The initial guess gives the asserted $\Sigma^0_3$ upper bound. This completes the classification.
