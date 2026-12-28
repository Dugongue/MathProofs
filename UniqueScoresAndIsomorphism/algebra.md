# Affine witness sets and ambiguity

## 1. Membership without a basis

Let $R(x,w)$ be a deterministic polynomial-time verifier with witnesses of length $m=m(x)$, polynomially bounded and computable in polynomial time. Write
$$
 W_x=\{w\in\mathbb F_2^m\mid R(x,w)=1\}.
$$
A language is recognized if it contains exactly the $x$ with $W_x\ne\varnothing$. The following requirements hold on **every input**. They are conditions on a verifier for a total language.

* In $\mathcal A$, each nonempty $W_x$ is an affine subspace. Equivalently $u+v+w$ belongs to $W_x$ whenever $u,v,w$ do. Translating by any member turns the latter condition into closure under addition.
* In $\mathcal A_0$, also require a deterministic polynomial-time membership test for $V_x=W_x-W_x$ when $W_x$ is nonempty and for $V_x=\{0\}$ otherwise.

The subscript zero refers to the required zero direction space on negative inputs. Neither definition supplies an anchor, a basis or the dimension of a nonempty fiber. Supplying linear equations for the whole fiber would allow direct elimination.

Equivalently, $\mathcal A_0$ uses a polynomial-time membership test for a linear subspace
$$
 H_x=(\{0\}\times V_x)\ \cup\ (\{1\}\times W_x).
$$
It is either zero or has a vector with leading coordinate one. In the nonzero case, writing $W_x=a+V_x$ proves linearity, and conversely the two slices of such an $H_x$ recover both tests. The decision asks whether the leading coordinate can equal one.

We use standard bounded ambiguity classes. In $\mathsf{UP}$ there is at most one accepting witness on each input and in $\mathsf{FewP}$ at most polynomially many. In $\mathsf{EP}$ every positive count is a power of two. [Borchert, Hemaspaandra and Rothe](https://arxiv.org/abs/cs/9907041) introduced $\mathsf{EP}$, used affine sets of solutions in equivalence problems, and showed $\mathsf{FewP}\subseteq\mathsf{EP}$. We impose the geometric condition on the actual witness strings. We use $\mathsf{SPP}$ for languages with a $\mathsf{GapP}$ characteristic function, where $\mathsf{GapP}$ consists of differences of polynomial-time nondeterministic acceptance counts. See [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000%2805%2980024-8). Finally $\mathcal M$ here means recognition by an NP verifier with polynomially bounded nonnegative integer scores computable in polynomial time and a unique highest-scoring accepting witness on every positive input.

**Theorem 1.** The inclusions
$$
 \mathsf P\subseteq\mathsf{UP}\subseteq\mathsf{FewP}
 \subseteq\mathcal A_0\subseteq\mathcal A
 \subseteq\mathsf{EP}\cap\mathsf{SPP}\cap\mathcal M
 \subseteq\mathsf{NP}
$$
hold with or without a common oracle. No strictness is claimed without an oracle.

## 2. From polynomial ambiguity to affine sets

Let the original verifier have at most $k=k(|x|)\ge1$ valid witnesses, for a fixed polynomial bound. We may assume $m\ge1$ by adding a forced zero bit. Regard each $m$-bit word as its binary integer, retaining its fixed length for all encodings.

### A list of separating maps

Use all maps $w\mapsto w\bmod b$ for $1\le b\le B=4(mk^2+1)$. For any set $S$ of at most $k$ distinct words, at least one map is injective on $S$. Indeed the product of all absolute differences of unordered pairs is a positive integer smaller than $2^{mk^2}$. If every map had a collision, every $b$ would divide this product. But
$$
 \operatorname{lcm}(1,\ldots,B)\ge\max_j\binom Bj\ge 2^B/(B+1)>2^{mk^2}.
$$
For the first inequality, the exponent of a prime $p$ in $\binom Bj$ is
$$
 \sum_{i\ge1}\left(\left\lfloor\frac{B}{p^i}\right\rfloor
 -\left\lfloor\frac{j}{p^i}\right\rfloor
 -\left\lfloor\frac{B-j}{p^i}\right\rfloor\right)
 \le\lfloor\log_p B\rfloor,
$$
by counting multiples of powers of $p$ in the three factorials. Hence each individual coefficient divides the least common multiple.

### A linear space with a test for every vector

Give each valid $w$ a vector $c(w)$ with leading bit one. After that bit use one table for each $b$, with $b$ cells of length $1+m$. Put $(1,w)$ in the cell indexed by $w\bmod b$ and zeros elsewhere. Define
$$
 H_x=\operatorname{span}_{\mathbb F_2}\{c(w)\mid R(x,w)=1\}.
$$
The injective table for the full set of valid words shows that these vectors are independent. Their combined table length per vector is polynomial.

To test a proposed vector, try each of its tables. Read the words from cells of that table whose first bit is one. Require a list of at most $k$ distinct valid words and check that the sum of their code vectors equals the **entire** proposed vector, including the leading bit. Accept if some table passes. This is deterministic polynomial time, and equality proves soundness. For a sum of any subset of the valid words an injective table recovers that subset exactly. This includes the empty sum. When there are no valid words the subspace is zero. Otherwise each generating word gives leading bit one.

This proves $\mathsf{FewP}\subseteq\mathcal A_0$. The construction has dimension exactly the number of original accepting witnesses. For a positive count $s$ it gives $2^{s-1}$ witnesses on the slice with leading bit one.

## 3. Affine flags and unique optimization

For nonempty $W_x=a+V$, membership testing for $W_x$ suffices to verify a proposed nonempty affine subspace $B\subseteq W_x$. Encode $B$ by the reduced row echelon basis of its direction space and the unique point $b\in B$ that is zero in the pivot coordinates. Row reduction of any point against the basis gives this point. Require the specified format, including unique padding to a fixed polynomial length. Test $b$ and $b+u$ for every basis row $u$. If they pass, $b\in W_x$ and every row lies in $V$, which proves containment. This test cannot pass when $W_x$ is empty. Inclusions between encoded subspaces are decidable by elimination.

A nonempty affine space has size $2^{\dim V}$. This gives $\mathcal A\subseteq\mathsf{EP}$. Scoring each verified $B$ by its dimension gives a unique maximum, namely the canonical encoding of $W_x$ whenever $W_x$ is nonempty. This gives $\mathcal A\subseteq\mathcal M$. If the dimension on every positive input were known in polynomial time, requiring that exact score would give unambiguous recognition.

For $\mathsf{SPP}$, take the integer sum
$$
 \sum_{B_1\subsetneq B_2\subsetneq\cdots\subsetneq B_t\subseteq W_x}
 (-1)^{t-1},
$$
over chains of $t\ge1$ nonempty affine subspaces. Strict dimension increase bounds the length by $m+1$. Each chain has a unique polynomial-size encoding and is verifiable by the preceding tests. Counting odd and even lengths separately gives a $\mathsf{GapP}$ function. An empty $W_x$ gives zero. Otherwise append the top $W_x$ to a chain missing it or remove this top from a chain of length at least two ending there. This sign-reversing involution leaves exactly the singleton chain $(W_x)$, giving one. The involution proves the identity without needing a procedure for finding $W_x$. This finishes Theorem 1.

### Recovering a point and a basis by decision queries

For any polynomial-time specified affine constraints on the witness bits, intersection with those constraints preserves $\mathcal A$. In particular, the language of pairs $(x,z)$ asking whether $z$ extends to a witness as a prefix belongs to $\mathcal A$. A polynomial-time decision method for the whole class would therefore recover an anchor by successive prefix tests. Once an anchor $a$ is known, membership of a direction $v$ is just membership of $a+v$. A basis can also be recovered with the class oracle. Maintain a span of known directions. Its complement is the union of the hyperplanes obtained by violating one equation in a defining system for the span. Ask whether a witness translated by $a$ lies in one of these hyperplanes and, if so, use prefix tests with that equation to find it. Each successful iteration increases the span dimension.

## 4. Conjunction and disjunction

All closure statements here concern uniform lists of polynomial size generated in deterministic polynomial time, using a fixed verifier on the list entries. Both classes are closed under polynomial-time many-one preimages. Fixed finite collections of verifiers can be combined by tagging.

**Conjunction in $\mathcal A$.** Take the Cartesian product of the witness sets. It is empty exactly if some factor is empty, and otherwise affine. This also proves polynomial conjunction of $\mathcal A_0$ languages in $\mathcal A$.

**Disjunction in $\mathcal A_0$.** Use the direct sum of the hidden spaces $H_i$. Use the sum of their leading bits as the new leading linear form. For a nonempty list this is a coordinate after a fixed invertible change of variables. Membership uses the individual tests after undoing this change. When all factors are zero the sum is zero. Otherwise a leading-one vector in any nonzero factor, extended by zeros, gives a leading-one vector in the sum.

**Fixed arity conjunction in $\mathcal A_0$.** For two inputs use $H_1\otimes H_2$, viewed as matrices whose columns are in $H_1$ and whose rows are in $H_2$. These conditions give the indicated tensor product by a change to bases adapted to the two subspaces. No bases are needed for the test. The distinguished entry is the intersection of the two leading coordinates. If either factor is zero, every matrix must vanish. If both contain leading-one vectors, their outer product has distinguished entry one. Iteration works for a fixed number of factors. Direct iteration over a polynomial number could take exponential space to write down the witness.

The zero condition matters. Simply equating the leading bits of two factors can leave nonzero vectors with common bit zero when only one factor is zero. This explains why the product argument for $\mathcal A$ needs a change in $\mathcal A_0$. Conversely, tagging two affine sets for a disjunction in $\mathcal A$ can yield a nonaffine union. A point and a two-point line on different tags give three points. Taking the affine hull introduces sums of two witnesses on a tag, and a membership test for those directions is precisely the extra information used in the direct-sum proof. This failure of a construction does not establish failure of closure.

## 5. One oracle separating the levels

For an oracle $O$ and a machine class $\mathcal C$, write $\mathsf P^{O,\mathcal C^O}$ for deterministic polynomial time with direct access to $O$ and one language from $\mathcal C^O$. Multiple fixed languages can be combined by tagging for the oracle classes used below.

**Theorem 2.** There is one oracle $O$ for which
$$
 \mathsf P^O\subsetneq\mathsf{UP}^O
 \subsetneq\mathsf{FewP}^O
 \subsetneq\mathcal A_0^O
 \subseteq\mathcal A^O
 \subsetneq\mathsf{EP}^O
 \subsetneq\mathsf{NP}^O .
$$
In fact for the same oracle,
$$
\begin{aligned}
 \mathcal A_0^O &\not\subseteq \mathsf P^{O,\mathsf{FewP}^O},\\
 \mathsf{EP}^O &\not\subseteq \mathsf P^{O,\oplus\mathsf P^O},\\
 \mathsf{NP}^O &\not\subseteq \mathsf P^{O,\mathsf{EP}^O}.
\end{aligned}
$$
Here $\oplus\mathsf P^O$ uses the parity of the number of accepting paths. Section 3 gives $\mathcal A^O\subseteq\mathsf{SPP}^O\subseteq\oplus\mathsf P^O$, since reducing an integer difference modulo two gives the parity of the combined counts. The theorem leaves equality between the two affine classes undecided.

The relativized distinction between EP and parity has a precedent in the discussion of Beigel by [Borchert, Hemaspaandra and Rothe, Section 4](https://arxiv.org/pdf/cs/9907041#page=10). We give the diagonalization including the adaptive statements here. For background on the polynomial degree method in oracle constructions see [Spakowski and Tripathi](https://jobsis.cs.tum.edu/konferenzen/WCC2004-TCS/papers/spakowski.pdf).

### Common setup

Use five distinct tags for five families of blocks. For a fixed tag and $n\ge1$, the permitted entries are indexed by $n$ bits, or $n+1$ bits for the linear-space construction. An oracle bit of one marks that entry. The unary language of a tag accepts $1^n$ exactly when the corresponding block contains at least one mark. Reject other strings. Each tag has a restriction on the possible blocks, always allowing the empty block.

For each desired separation enumerate all candidate machines, with explicit polynomial clocks and, where appropriate, a claimed polynomial bound on ambiguity. For reductions include both the deterministic machine and the underlying nondeterministic machine specifying its second oracle. No effectiveness test for semantic class membership is needed. A stage can invalidate a purported machine by making it violate its class condition on even a single queried input.

Interleave these requirements. At a stage choose $n$ large enough for the bounds below and with the new block beyond all lengths fixed earlier. Treat all other fresh oracle bits as zero. After choosing a permitted block, fix every still unset bit up to a length exceeding that block and all possible query lengths at the stage, including those on every path of any nested computation. The clock bounds give such a length independently of the block contents. No later stage affects the outcome. Unused blocks remain empty. The constructions below therefore coexist in one oracle.

### The first two separations

For the first tag allow at most one mark. The language is in $\mathsf{UP}^O$ by guessing its index. Run the proposed deterministic decider on the empty block. Acceptance is already wrong. On rejection, mark one unqueried position, possible because $2^n$ exceeds the number of queries. The unchanged transcript is wrong.

For the second tag allow at most two marks, giving a $\mathsf{FewP}^O$ language. Consider a proposed unambiguous decider. Unless it already fails, it rejects the empty block and accepts each singleton with exactly one accepting path. Fix that path for each index $x$. It must query $x$, since otherwise the empty block would also admit it. Draw an arrow from $x$ to each other index its path queries. Outdegree is at most a fixed polynomial $q(n)$. For large $n$ there is an unordered pair with no arrow between its two members since $2^n q(n)<\binom{2^n}{2}$. Marking that pair preserves both paths. They are distinct since one queries the first index and the other does not. This violates unambiguity.

### A linear space against adaptive bounded ambiguity

The third tag stores the nonzero elements of a linear subspace of $\mathbb F_2^{n+1}$. The space is either $\{0\}$, giving the empty block, or
$$
 H(F)=\{(1,x)\mid x\in F\}\ \cup\ \{(0,v)\mid v\in F-F\}
$$
for a nonempty affine subspace $F\subseteq\mathbb F_2^n$. A membership test accepts zero automatically and consults the block on every nonzero vector. This is an $\mathcal A_0^O$ description.

Run the deterministic reduction on the empty block with queries to its proposed $\mathsf{FewP}^O$ machine answered by existence of an accepting path. If the reduction accepts, keep the empty block. Otherwise record its direct questions to $O$ and its queries to the second machine. If for any recorded query some permitted block gives more accepting paths than the claimed ambiguity bound, choose that block. In the remaining case there is a polynomial $q=q(n)$ bounding the number of recorded queries, the number of probes on each nested path, and the number of accepting paths on each recorded query for **every** permitted block. The clocks bound the query lengths, so the claimed polynomial bound on ambiguity gives such a $q$.

Choose a uniform affine flat $F$ of dimension $f=\lfloor n/3\rfloor$ and then a uniform affine flat $G$ of dimension $g=\lfloor 2n/3\rfloor$ containing $F$. By affine symmetry the pair is uniform among all such flags. In particular conditional on $G$, $F$ is uniform inside $G$. We use three elementary estimates.

1. For fixed nonzero $v$, $\Pr[v\in H(F)]\le2^{f-n}$. For leading bit one this is the density of $F$, and for leading bit zero it is $(2^f-1)/(2^n-1)$.
2. Given $F$, a fixed $v\notin H(F)$ lies in $H(G)$ with probability at most $2^{g-n}$. Indeed the quotient by $H(F)$ has dimension $n-f$ and the extension in this quotient is a uniform $(g-f)$-space. Every such extension is allowed since $H(F)$ already contains a leading-one vector.
3. Given $G$, a fixed nonzero $v\in H(G)$ lies in $H(F)$ with probability at most $2^{f-g}$. This is the first estimate within $G$, using any affine coordinate system on it.

A direct question changes its answer with probability at most $2^{f-n}$. For a recorded query accepted by the nested machine on the empty block, fix an accepting path. The chance that it is disturbed on the $F$ block is at most $q2^{f-n}$ by the first estimate, since absence of changes on its original probes guarantees the same path.

Now fix a recorded query rejected on the empty block, and let $E$ be the event that it is accepted on the $F$ block. Whenever $E$ holds, select an accepting path by a fixed ordering, using $F$ only. Conditional on this $F$, the selected path survives unchanged on the $G$ block with probability at least $1-q2^{g-n}$ by the second estimate. Already positive answers stay positive on extension. Thus the probability of a common accepting transcript on both blocks is at least
$$
 \Pr[E]\,(1-q2^{g-n}).
$$
Looking instead from $G$, every accepting transcript there must query a marked nonzero vector, since the empty block rejects. For such a transcript to persist on restriction to $F$, its first marked vector must remain marked. By the third estimate and the bound of $q$ accepting paths, the probability of any common accepting transcript is at most $q2^{f-g}$. Consequently
$$
 \Pr[E]\le\frac{q2^{f-g}}{1-q2^{g-n}}
$$
for all sufficiently large $n$.

The union bound over the recorded queries now gives a nonempty $F$ block preserving every answer on the original deterministic transcript. This forces rejection on a positive input. The proof uses only the original transcript, so arbitrary adaptation of the deterministic queries is allowed.

### Two polynomial tests for counting oracles

For the last two tags use $N=2^n$ unrestricted bit positions before specifying the weight promise. With all other oracle bits fixed, a polynomial-time nondeterministic acceptance count is an integer polynomial in those $N$ bits of degree at most the path query bound. Sum over accepting transcripts, using a factor $X_i$ for a one answer and $1-X_i$ for a zero answer. A transcript includes the nondeterministic choices. Inconsistent transcripts contribute zero on Boolean inputs. This representation is valid regardless of the number of transcripts.

For a parity query reduce this polynomial modulo two. For an $\mathsf{EP}$ query square it modulo three, since every positive power-of-two count is nonzero modulo three and its square is one. In the latter case if some allowed setting breaks the $\mathsf{EP}$ condition on a query, the stage may use that setting to disqualify the machine. We can therefore assume the query representation is correct on every allowed block for every query reachable in the polynomial clock bound.

For an adaptive deterministic reduction, sum the analogous products of query answer indicators over all accepting deterministic transcripts, substituting the polynomials just described for the second-oracle answers and the variables themselves for direct queries. Exactly one complete transcript is consistent on an allowed input. This gives a polynomial representing the reduction's decision on all allowed inputs, of degree polynomial in $n$ over the indicated field. Multilinearization on Boolean inputs cannot increase degree.

**The fourth tag.** Allow weight zero or $k=2^{n-1}$. Guessing an index puts the unary language in $\mathsf{EP}^O$. The polynomial over $\mathbb F_2$ from a proposed adaptive parity reduction has degree less than $k$ for large $n$. If correct it vanishes at zero and equals one on every weight-$k$ word. Restrict to the first $2k-1$ positions and sum over all $k$-subsets. Every surviving monomial of degree $1\le j<k$ occurs
$$
 \binom{2k-1-j}{k-j}
$$
times, an even number. Indeed modulo two the generating polynomial is $(1+t^k)(1+t)^{k-1-j}$, whose coefficient at $t^{k-j}$ is zero. The constant term of the decision polynomial is zero. But the number of subsets is odd, by taking the coefficient at $t^k$ in $(1+t^k)(1+t)^{k-1}$. This is a contradiction.

**The fifth tag.** Allow any subset, giving a language in $\mathsf{NP}^O$. The polynomial over $\mathbb F_3$ from a proposed adaptive $\mathsf{EP}$ reduction has degree less than $N$. The OR of the block has unique multilinear representation
$$
 1-\prod_{i=1}^N(1-X_i),
$$
of degree $N$. Uniqueness follows by restricting one variable at a time to zero and one. The two functions must differ somewhere, as required to finish the stage and the proof. $\square$

## 6. What the separations leave open

The oracle theorem rules out an argument valid relative to every oracle for reducing all affine recognition to polynomially bounded ambiguity, even using adaptive oracle queries. It also distinguishes affine geometry from merely having a power-of-two count in a relativized setting. It provides no unconditional separation of these classes. The gap between testing membership in a translated space and testing membership in its direction space without a given anchor remains a concrete point at which to study closure under disjunction.
