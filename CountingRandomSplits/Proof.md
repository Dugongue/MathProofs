# Sharp round-trip bounds and polynomial cardinalities over counting random oracles

Let $U$ be the binary words. Read an oracle $Z$ in length-lexicographic order. Call it counting random here if no **exact** $\#\mathsf P$ martingale succeeds on it. We use the counting framework of [Hitchcock, Sekoni and Shafei](https://arxiv.org/abs/2508.07619) and the perspective of their [work on counting random oracles](https://cs.uwyo.edu/~jhitchco/papers/crophqcc.shtml). It suffices to exclude martingales whose value on a prefix is a $\#\mathsf P$ function of the prefix divided by a polynomial-time computable power of two. A martingale is nonnegative, with each value the average of the two child values. Success means unbounded values along the sequence. The hypothesis holds almost surely, by the maximal inequality for each martingale and countability.

**Theorem 1.** For every such oracle and every language $A$, there is a family above $A$ under polynomial-time many-one reductions, in one p-cardinality, whose complements realize every countable preorder under embeddings. More precisely, the family can be chosen once for $A$, and the same induced orders hold with either of the following conventions.

* The injection and its inverse on the image run in polynomial time.
* Both may run in quasipolynomial time with quasipolynomial advice, with polynomial bounds on the output lengths in both directions on the required domains.

All maps can use $Z$. Equipollence in the family uses uniform polynomial time without advice, and a single reduction works for the whole family. In particular [Grochow's Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12) holds relative to $Z$ even if ambient isomorphisms are allowed the second convention. This is a relativized result. The [random-oracle theorem of Kurtz, Mahaney and Royer](https://surface.syr.edu/eecs/37/) concerns the different question of isomorphism of NP-complete languages.

Here is a quantitative statement that gives the theorem. Fix an integer $b\ge3$. At each nonempty address $u$ of length $\ell$, read a $b\ell$-bit word $R(u)$ from $Z$, with bit names $1^\ell 0u$ followed by the bit number in fixed width $\lceil\log_2(b\ell)\rceil$, starting at zero. The remaining bits of $Z$ are also available. Under fair bits the entries are independent.

**Theorem 2.** For every counting random $Z$, all sufficiently large $m$ satisfy the following simultaneous bound. Put
$$
 q=2^{\lfloor m/(2b)\rfloor}.
$$
Use any two deterministic oracle routines $H,K$ with a combined $q$ bits of description and advice and a clock of $q$ steps **each**. There are at most $1024\cdot 2^{m/b}$ words $x$ of length $m$ satisfying
$$
 H(x)\in R(U\setminus\{\varepsilon\}),\qquad K(H(x))=x.              \tag{1}
$$

Use an ordinary fixed machine encoding with polynomial-time simulation in the description size and step bound, one bit per query, initially blank query and output tapes, and a joint padded description of length $q$. Invalid descriptions and timeouts give failure. A read of any bit of an entry counts as a visit to its address.

The exponent is sharp. Only finitely many rows have repeated entries, as proved below. For large $m$ take $\ell=\lfloor m/b\rfloor$. Delete $m-b\ell$ leading zeroes on the corresponding cone and restore them in reverse. This succeeds on at least $2^\ell$ inputs.

## 1. A way to build exact counting martingales

A probability law $\nu$ on oracle tapes gives a martingale
$$
 d(w)=2^{|w|}\nu([w]),
$$
where $[w]$ denotes the tapes beginning with $w$. We use a fair tape followed by a finite random modification. If the first $N$ output bits can be sampled in polynomial time in $N+1$ using a polynomial number of fair coins, then $d$ is exact counting. Pad the coin budget to a fixed polynomial of size at least $N$. Count the coin strings giving the requested prefix and divide by two to the power of the budget minus $N$.

We mix laws indexed by positive integers $m$ with weights $2^{-m}$. If all changes are to names of length at least $m/b$, only $m\le b\lceil\log_2(N+2)\rceil$ need simulation for a prefix of size $N$. The tail is just fair on that prefix. Truncate the geometric choice at this cutoff. Thus simulation in time polynomial in $N+2^m$ on the retained terms is enough. Simulate the underlying fair tape by storing just the requested bits, sampling each once, including the first $N$ bits before returning the modified prefix. This avoids enumerating the entire range of potential queries.

For a preliminary application, at row $\ell$ choose two independent uniform addresses in that row and copy the first entry onto the second. A particular repeated pair of distinct addresses yields density at least $2^{(b-2)\ell}$ on a prefix containing that row. Indeed the pair costs $2^{-2\ell}$ and the old second entry can be arbitrary. Mix these laws instead with weights $2^{-\lfloor(\ell-1)/2\rfloor-2}$ for $\ell\ge1$ (two indices per geometric term). This is the same cutoff argument with a fair bit choosing the index within its pair. Infinitely many repetitions would give unbounded capital. This proves eventual collision freedom.

## 2. Simultaneous changes at many addresses

At scale $m$ use a uniform $q$-bit description. Choose one of the following two experiments by a fair bit. Perform $q$ independent trials of that experiment on the **same unchanged** fair tape. Each trial can propose a replacement. Carry out the proposed changes at the end, doing nothing in the event of a repeated target address.

1. Choose $\ell$ uniformly from $1,\ldots,q$ and a uniform $b\ell$-bit word $y$. Simulate $K(y)$ followed, if successful, by $H$ on its answer. Pick a uniform position in the concatenated list of oracle queries padded to $2q$ positions. If this is a visit to an address of length $\ell$ and $\ell\ge m/b$, propose to put $y$ there.
2. Choose $x$ uniformly of length $m$ and compute $H(x)$. For an output $y$ of length $b\ell$ with $\ell\ge m/b$, choose a uniform address of length $\ell$ and propose to put $y$ there.

These two laws meet the simulation bound of Section 1 since $q$ is a power of two and all individual simulations and stored strings cost polynomial time in $q+m$. Mix over $m$ as in that section. We lower bound the resulting martingale on a tape with too many successes.

Fix such a tape, a scale, and a witnessing description. Successful words have distinct outputs by the reverse condition. For each choose one address giving the output, so the chosen addresses are distinct too. Rows $\ell<m/b$ account for fewer than $2\cdot 2^{m/b}$ successes. Partition the rest according as the run $K(y),H(x)$ on the given tape visits the chosen address or misses it. If (1) has more than the stated bound, one of the classes has size
$$
 S>500\cdot 2^{m/b}\ge500q^2.
$$

Draw a directed edge from each member of this class to each **other** member whose chosen address it visits in the two computations. Outdegree is at most $2q$. On forgetting directions the average degree is at most $4q$, so at least half the vertices have degree at most $8q$. There are at least $(S/4)^q$ ordered independent tuples of $q$ different vertices. Indeed at each step among those low-degree vertices fewer than $q(8q+1)$ are excluded by earlier choices.

Fix a prefix long enough to include every possible queried and modified bit at this scale, which exists by the finite clocks. To count mass reaching this prefix, for each independent tuple allow the original entries at the selected addresses to vary arbitrarily while fixing all other prefix bits to the given ones. Relative to the probability of the specified prefix this gives a multiplier $2^{b\ell}$ at each selected address of length $\ell$.

* In the visiting class use experiment 1. Prescribe the length, the actual output $y$, and the position of the **first** visit to the selected address. The computation up to that query is unchanged for every permitted original tape. It has read neither this entry nor any other selected entry. The trial thus restores the correct value. Its probability times the multiplier is $1/(2q^2)$.
* In the missing class use experiment 2. Prescribe $x$ and the selected address. The whole forward computation is unchanged. Its probability times the multiplier is
$$
 2^{-m-\ell+b\ell}\ge 2^{-m/b}.
$$

These contributions add over tuples. In the first case the ordered list of prescribed outputs distinguishes the tuples, and in the second the ordered list of inputs does so. No independence of the original computations is being assumed. Conditional on the underlying tape the trial coins are independent. Since $q^2\le 2^{m/b}$, in either case the martingale value is at least
$$
 2^{-m-q-1}\left(\frac{S}{8\cdot 2^{m/b}}\right)^q .
$$
This tends to infinity along any infinite sequence of violations. The cost $2^{-q}$ already allows a different description and advice for each oracle and length. This proves Theorem 2.

## 3. One family for all countable preorders

Take $b=4$ and a fixed nonempty word $p$ long enough that $x\mapsto R(px)$ is injective. An embedding is an injection with the stated bounds on the domain and a reverse routine satisfying the same type of bounds on the image. For a p-equipollence the injection must be onto and both routines take polynomial time. A p-isomorphism is an ambient permutation of $U$ taking one language to the other with both directions polynomial time.

Index the family by pairs $(C,j)$, where $C$ is a finite union of basic cylinders in Cantor space and $j$ is a natural number. Partition payload lengths at least two into successive intervals $[a,2^a)$ starting with $a=2$. Assign to the intervals, in order, all finite binary words $v$ in length-lexicographic order. Include all words $10x$ for payload lengths $|x|$ in such an interval in $M_C$ exactly when $v0^\infty\in C$. These are polynomial-time sets, since endpoints can be computed with capped arithmetic. Every nonempty difference $C\setminus D$ contains $v0^\infty$ for infinitely many distinct $v$.

Define $B_{C,j}$ by its complement
$$
 X_{C,j} = 00R(p(U\setminus A))\ \cup\ M_C\ \cup\ \{01\,0^s\mid s\ge0\}\ \cup\ \{11\,0^j\}.
$$
The common reduction from $A$ sends $x$ to $00R(px)$. All the languages agree on $00U$. Outside that cone their positive parts are polynomial-time sets containing $111U$, so they are all p-equipollent. Indeed any such part admits length-increasing injections from and to $U$ by prefixing, both with polynomial-time inverses and polynomial-time recognizable images. Their bipartite injection graph consists of rays. Trace predecessors by decreasing length to the source and pair consecutive vertices from the source. This computes a bijection and its inverse in polynomial time. Compose on the outer parts and use the identity on the common cone.

If $C\subseteq D$, embed $X_{C,j}$ into $X_{D,k}$ by matching the last singletons and keeping everything else fixed. Conversely suppose $C\not\subseteq D$. Consider arbitrarily late intervals marked for $C$ and absent from $D$. If an embedding under the second convention exists, apply it to every $10x$ with $|x|=m=a^r$ in such an interval. Choose the fixed integer $r$ larger than the degree of the reverse length bound. For all large $a$, a successful output of form $10y$ has $a\le|y|<2^a$, by the reverse and forward polynomial length bounds. Thus it cannot belong to $M_D$. The unary ray and singleton can take only polynomially many inputs by injectivity.

For all remaining inputs strip $00$ from the output of the forward routine on $10x$. For the reverse routine restore $00$, run the given inverse and strip $10$. Their clocks and combined advice can be accommodated by Theorem 2. Indeed concatenate advice for all relevant lengths up to the polynomial output bound, with lengths recorded, and use timeouts and defaults elsewhere. Even the resulting quasipolynomial overhead is below $2^{\lfloor m/8\rfloor}$ eventually. This would give $2^m-\operatorname{poly}(m)$ successes in (1), a contradiction.

Finally the inclusion order of the clopen sets just used contains every countable partial order. Enumerate the elements and use one new binary coordinate at each step. Maintain that every order-preserving bit assignment on the finite initial segment occurs as the membership pattern on a nonempty clopen cell, and only such assignments occur. On each cell, prescribe the next bit if forced by comparability, and otherwise split the cell with the fresh coordinate to allow both values. A lower element assigned one and an upper element assigned zero cannot occur together there. This proves the invariant. Membership patterns separate each noncomparison by taking the indicator of a principal upset. For a preorder perform the construction on its partial order of equivalence classes and use distinct indices $j$ within a class. The singleton tags keep the representatives distinct. This proves Theorem 1.
