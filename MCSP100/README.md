# One truth table for circuit minimization

**Problem 100 · Research note · 15 December 2026**

The target is a deterministic polynomial-time map from SAT to one pair $(T,s)$, where $T$ is a complete Boolean truth table and $C(T)\le s$ exactly on satisfiable inputs. Here $C$ counts gates over a fixed standard bounded fan-in Boolean basis with free constants and fan-out. A circuit can be checked on all rows in polynomial time in the table length, and one can cap the bound using a DNF. Thus NP-hardness would give NP-completeness.

**The exact question remains unresolved.** The proposed reduction below uses three unproved hypotheses, length-dependent advice and quasipolynomial time. The accompanying [completion theorem](Completion.md) gives an unconditional equivalence for a related search task. These are written arguments for independent review. No priority or formal verification is claimed.

## 1. Exact recovery from a completion

Use signs for bits, so multiplication represents XOR. Let $E$ be a $k$-uniform hypergraph on $n$ vertices. Each vertex carries a word $f_v:[L]\to\{-1,1\}$. For an ordered edge $e=(v_1,\ldots,v_k)$, addresses $r_i$ and masks $c_i$, specify the row $x=(e,r,c)$ when

$$c_1f_{v_1}(r_1)=\cdots=c_kf_{v_k}(r_k)=b.$$

Its label is $b$. All other rows are free. Let $F$ be any Boolean completion. A signed section fixes all arguments of $F$ except one address and optionally negates the result. Write $\mathcal H$ for all such sections.

**Recovery lemma.** There is a vertex cover $V$ such that for each $v\in V$, the word $f_v$ is exactly a majority of at most $4k^2\lceil\log_2(2L)\rceil$ signed sections of $F$. Given the words and the explicit table, such a cover and lists can be found in polynomial time for fixed $k$.

*Proof.* Fix an edge. Choose any distribution $\mu_i$ on each address set. Draw independent addresses and an independent uniform sign $b$, and set $c_i=b f_{v_i}(r_i)$. Initially $\mathbb E[bF]=1$. Replace the masks in order by independent uniform signs. The final expectation is zero. The drop at position $i$ equals

$$
\mathbb E\left[f_{v_i}(r_i)\frac{F(x_{c_i=+1})-F(x_{c_i=-1})}{2}\right].
$$

Indeed, conditional on the other variables and $b$, the old mask is $bf_{v_i}(r_i)$ and the replacement has mean zero. The other inputs are independent of $r_i$. Some drop is at least $1/k$. Fix the other arguments and choose one of the two signed sections attaining at least that correlation under $\mu_i$.

If every position admitted a distribution against which every section had correlation below $1/k$, their product would contradict this conclusion. Hence some vertex on each edge admits a section of correlation at least $1/k$ under **every** distribution, with the section allowed to depend on the distribution.

For each vertex start all weights at one. In each round take any section $h$ with weighted mean of $f_v h$ at least $1/k$, or mark failure if none exists. Multiply the weights pointwise by $1-f_vh/(2k)$. After $R=4k^2\lceil\log_2(2L)\rceil$ rounds the total is at most $L\exp(-R/(2k^2))$. A point at which at least half the votes are wrong retains weight at least $(1-1/(4k^2))^{R/2}\ge\exp(-R/(4k^2))$, strictly larger than that total. Thus every successful list is exact. Successful vertices cover all edges. Clearing the common denominator each round gives polynomial bit complexity. ∎

**Sharpness.** Give each address a residue modulo $k$ and an independent sign, and let each word return its sign. On a single edge choose position $j=1+(\sum_i \mathrm{residue}(r_i)\bmod k)$ and return $c_j f_{v_j}(r_j)$. This is a completion. In any section the variable position is chosen on exactly $1/k$ of uniform addresses. Elsewhere the output is independent of the variable sign conditional on its residue. The absolute correlation is exactly $1/k$. For $k>1$ no single section recovers a word. This example uses $L=2k$ on its address domain.

## 2. A conditional one-query reduction

**Claim.** Under the three hypotheses of [Hirahara and Ilango, FOCS 2025, Theorem V.7](https://www.rahulilango.com/papers/MCSP-Proceedings-2025.pdf#page=12), for each fixed $g\ge1$ there is a deterministic quasipolynomial-time procedure with $O(p\,\mathrm{polylog}\,p)$ bits of advice per SAT input length $p$ that maps SAT to one total table and one threshold $S$. YES inputs have circuit size at most $S$ and NO inputs have circuit size greater than $gS$.

We assume subexponentially secure noninteractive witness-indistinguishable proofs (NIWI) for SAT with perfect completeness and soundness as in that work, $\mathrm{coNP}\not\subseteq\mathrm{i.o.NSIZE}(2^{n^\epsilon})$ for some $\epsilon>0$, and $\mathrm{P}^{\mathrm{NP}}/\mathrm{poly}\not\subseteq\mathrm{i.o.SIZE}(\delta 2^n/n)$ for some $\delta>0$. Round the desired gap up to an integer.

Start from the [Hirahara–Ilango masked-edge construction, Sections IV and V](https://www.rahulilango.com/papers/MCSP-Proceedings-2025.pdf#page=8). We use the original words without XOR amplification, test every specified row, apply Section 1 after changing the proof witness, then select a short list of formulas shared across a whole input length.

### 2.1. Normalization and a hard word

By [Theorem III.6 in that paper](https://www.rahulilango.com/papers/MCSP-Proceedings-2025.pdf#page=8), for arbitrarily large fixed $k$ and absolute $\gamma$ one can reduce SAT to $k$-uniform hypergraphs on $u\le p^a$ vertices with YES cover size at most $\gamma u/k$ and NO cover size at least $(1-\gamma/k)u$. The constant $a$ may depend on $k$. Fix a common power of two $n$ between $p^{2a+2}$ and $2p^{2a+2}$. Replace each vertex by $\lfloor n/u\rfloor$ copies and each edge by all choices of copies, padding with isolated vertices. The optimum scales by exactly $\lfloor n/u\rfloor$, since any cover includes every copy of some vertex on each original edge. The YES bound becomes $\gamma n/k$ and the NO bound is at least $(1-2\gamma/k)n$ for large $p$. This is polynomial preprocessing for fixed $k$.

Put $L=n^{4k+3}$, $M=nL=2^m$. All logarithms in size estimates are binary. Index an $m$-input truth table by vertex and address.

Here is the hardness property used. For a fixed decoder running in time $M^{O(1)}$ per requested bit, a constant $\eta>0$ can be chosen so that at all sufficiently large $m$ there is a word $f$ computed by an $m^{O(1)}$-size SAT-oracle circuit that the decoder cannot reproduce from $\eta M$ bits. The constant $\eta$ can be independent of the polynomial exponent and $k$.

Use the slicing argument of [Lemma V.6](https://www.rahulilango.com/papers/MCSP-Proceedings-2025.pdf#page=12). Take the hard oracle function at length $bm$, with fixed integer $b\ge2$ large enough that simulating the decoder by a circuit costs $o(2^{bm}/(bm))$. Fixing the first $(b-1)m$ bits gives a slice. If every slice had a short description, pad descriptions to fixed length with a length field. Generate each description bit from the prefix by the Shannon–Lupanov upper bound $O(2^{(b-1)m}/((b-1)m))$. All bits together cost $O(\eta 2^{bm}/(bm))$ with absolute constant since $b/(b-1)\le2$. Applying the decoder to the suffix contradicts circuit hardness for sufficiently small $\eta$. The chosen slice retains a polynomial-size oracle circuit. One can take a fixed universal decoder with polynomial cutoff and choose $b$ after the cutoff. Reconstruction below evaluates supplied ordinary circuits of size $O(M)$ a polylogarithmic number of times per bit, so a sufficiently large fixed polynomial cutoff works.

Fix the oracle circuit of this slice by advice. By [Proposition IV.2](https://www.rahulilango.com/papers/MCSP-Proceedings-2025.pdf#page=8) there is a generator $G$ of size $O(M/m^5)$ that on $(v,r)$ produces a circuit $D_{v,r}$ of size $\mathrm{poly}(m)$. It has some witness returning $f_v(r)$, and all nonfailure outputs equal that sign. Take buckets of size a sufficiently large fixed power of $m$ to absorb the polynomial oracle circuit size. The reduction can construct $G$ and all word bits by exhaustive SAT simulation in $2^{\mathrm{poly}(m)}$ time. The description of $G$ costs $o(M)$ bits.

### 2.2. Each slice of the output

Let $T\in\mathrm{coNP}$ witness the second assumption. Take $\ell=\lceil m^d\rceil$ with $d$ sufficiently large. For $y\in\{0,1\}^\ell$ construct a padded formula $\psi_y$ satisfiable exactly when $y\notin T$ by Cook–Levin. This avoids assuming hardness of UNSAT at every particular encoding length.

For $x=(e,r,c)$ build a formula $\phi_x$ asserting there are witnesses to the $D_{v_i,r_i}$ returning signs that agree after masking. This uses the generated small circuits and has size polynomial in $m$ for fixed $k$. It is satisfiable exactly on agreeing rows for the named tuple. It does not test membership in $E$. Use a fixed disjunction encoding with disjoint witness blocks and a branch bit. Define the total table $Q_{y,E}(x,\pi)$ as follows.

* Return bit zero for invalid encodings, nonedges or a rejected proof $\pi$ for $\psi_y\lor\phi_x$.
* Otherwise return the bit encoding $c_1 f_{v_1}(r_1)$.

Use a common padded proof length with a length field if needed. NIWI security parameter $\ell$ suffices on increasing $d$ so that advantage is below $.01$ for the polynomial-in-$M$ circuit sizes used below. Statement lengths, proof lengths, prover coins and witnesses are polynomial in $m$ for fixed parameters. Unused witness blocks can be zeroed.

If $y\in T$, perfect soundness ensures that an accepted proof implies agreement. On a YES graph one can therefore use the first vertex of the edge in a fixed small cover. Choose its address by routing and evaluate its word. Hardwiring the words separately costs $O((\gamma n/k)L/\log L)$ by Shannon–Lupanov. Edge lookup, routing, formula construction, $k$ copies of $G$ and verification cost $O_k(n^k\,\mathrm{poly}(m))+O(kM/m^5)=o(M/m)$. The same computation works when $y$ varies over a list of at most $p+1$ elements of $T$ selected by an extra input index. The lookup costs $O(p\,\mathrm{poly}(m))$. Only one cover circuit is needed.

Choose an absolute integer $A$ sufficiently large and set $S=\lceil AM/(km)\rceil$. Since $\log L\ge m/2$, this covers the shared circuit, with $\gamma$ absorbed into $A$. Constants depending on fixed $k$ in the lower-order costs are harmless for sufficiently large $p$.

### 2.3. A test for each NO graph

For each NO graph $E$ there exists a nondeterministic circuit $B_E$ of size $M^{O_k(1)}$ on $y$ with

$$C(Q_{y,E})\le gS\ \Longrightarrow\ B_E(y)=1\ \Longrightarrow\ y\in T.$$

Guess a circuit $P$ of size at most $gS$. For every specified row $x$ of $E$, hardwire its label and a witness of $\phi_x$. Demand that $P(x,\pi)$ return that label on each of $R$ independent honest proofs using the $\phi_x$ witness. Generate these proofs inside the test from $y$ and fixed random tapes. At most $(2nL)^k$ rows need testing. Exact circuits always pass by perfect completeness.

Choose the tapes once for this $E$. If a triple $(y,P,x)$ has success below $.96$, the chance it passes all its tests is at most $.96^R$. There are at most $2^{\ell+h}(2nL)^k$ triples where $h=O(gS\log(gS+\mathrm{poly}(m)))$ bounds description length. Choose $R$ so their product with $.96^R$ is less than one. A fixing exists simultaneously for all triples. The test still has polynomial size in $M$.

Suppose $B_E(y)=1$ and $y\notin T$. Fix an accepting $P$ and a witness of $\psi_y$. For each specified $x$ use the distinguisher testing $P(x,\pi)$ against the correct hardwired bit. Witness indistinguishability changes its success by at most $.01$. Thus using the same $\psi_y$ witness on every row, success is at least $.95$ separately on each specified row. A majority of $O_k(\log M)$ fresh independent tapes has failure probability below the reciprocal of the number of rows by a Chernoff bound. Fix one common list of tapes correct on every specified row by the union bound.

This gives a total completion $F(x)$ by simulating the prover with the $\psi_y$ witness and taking a majority of the evaluations of $P$. On valid edges the prover can run even on disagreeing rows since $\psi_y$ is satisfiable. Elsewhere extend by zero. Section 1 recovers the words of a cover. At most $2\gamma n/k$ words remain. The following data reconstruct $f$.

| Data | Bits |
|---|---:|
| One description of $P$ | $O(gA M/k)$ |
| Words outside the cover | $\le 2\gamma M/k$ |
| Cover flags, signed sections and their fixed arguments | $O_k(nm^2)$ |
| $G$, graph, parameters, $y$, its witness and fresh tapes | $o(M)$ |

A section stores the arguments of $F$ in $O_k(m)$ bits. The prover tapes are shared. To read a recovered bit evaluate the specified sections using $G$, the fresh tapes and $P$, then take the indicated majority. The decoder never needs the per-row test witnesses or the random tapes fixed in $B_E$. Choose $k$ large enough that the leading terms together are below $\eta M/2$, then take $p$ large. This contradicts Section 2.1 and proves soundness. Choose $d$ so $2^{\ell^\epsilon}$ dominates $(\ell+1)$ times the test size. This is possible since the row count and guessed description cost are polynomial in $M$ and the proof overhead is polynomial in $\ell,m$.

### 2.4. Selecting the list and emitting one table

Consider any nonempty residual set of NO SAT strings of length $p$, each with its graph test. Some $y\in T$ of length $\ell$ is rejected by at least half of their tests. Otherwise draw $\ell+1$ strings independently and uniformly from the set. The OR of the sampled tests misses each fixed member of $T$ with probability at most $2^{-\ell-1}$. There are at most $2^\ell$ strings to cover. Some OR accepts all of $T$ at length $\ell$ and rejects everything outside $T$ by soundness. This is a nondeterministic circuit smaller than the assumed lower bound.

Select such a $y$ and remove the strings whose tests reject it. Starting with at most $2^p$ strings takes at most $p+1$ selections. Give the list as advice. For an empty collection use the empty list. Emit one table on $(i,x,\pi)$ equal to $Q_{y_i,E}(x,\pi)$ for list indices and zero elsewhere. Section 2.2 gives the YES bound. On every NO graph arising here some index has $B_E(y_i)=0$. Restricting the index wires to that constant shows the combined table has size greater than $gS$. The exact MCSP threshold $S$ suffices.

The list costs $O((p+1)\ell)$ bits plus formatting. The oracle circuit advice costs $\mathrm{poly}(m)$ bits. Finitely many small lengths can be decided directly. After graph preprocessing each output bit is a constant zero or a copy of one incidence bit $E[e]$, since all other tests and values are independent of $E$. This projection statement applies to the graphs produced at that SAT length. The table has $2^{\mathrm{poly}(\log p)}$ entries. ∎

**Scope.** The OR argument proves existence and gives no polynomial-time algorithm for finding the list. The hard slice also depends on advice. Even with these choices supplied, exhaustive SAT simulation and the proof field allow quasipolynomial cost. A polynomial-size explicit table requires logarithmic total input width. No step establishes that bound. The assumptions remain unproved.

[Related work and finite checks](Checks.md)
