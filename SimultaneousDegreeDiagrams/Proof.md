# Lattice universality from agreement on random tables

Fix any binary language $B$. We construct a family of languages above $B$ that represents lattices in three orders of nonuniform computation simultaneously.

**Theorem 1.** For any sequence of nonempty finite lattices $L_i$ there is a continuous map from $\prod_{i\ge1} L_i$, with discrete factors, to languages which induces a lattice embedding of the product modulo eventual equality into each degree order below. Comparisons are exactly eventual coordinatewise comparisons. Binary meets and joins hold in the entire degree order. The least element maps to the degree of $B$.

**Theorem 2.** A single such family above $B$ contains simultaneous copies of every lattice of cardinality at most $\aleph_1$, with a specified least element sent to the degree of $B$ if desired.

Languages can be undecidable. The argument works for sequences of observations selected after seeing the random tables. The exceptional null set may depend on $B$. For related embeddings under other reducibilities see [Sublattices of the polynomial time degrees](https://www.sciencedirect.com/science/article/pii/S0019995885800206) and [The p-T-degrees of the recursive sets](https://www.sciencedirect.com/science/article/pii/030439759290078T).

## 1. Orders and observations

Use nonuniform Boolean circuits, one per length $m$, counting gates, input nodes and wires towards size $(m+2)^k$ for some fixed integer $k\ge1$. An oracle gate reads a binary word on its ordered wires. Allow constants and negation.

* Polynomial size uses binary AND and OR without depth restriction.
* Bounded-round NC¹ uses the same gates and depth at most $k\lceil\log_2(m+2)\rceil$, with at most $k$ oracle gates on any path.
* TC⁰ uses unbounded AND, OR and majority, and depth at most $k$.

Every gate costs one in depth. Oracle substitution changes a fixed budget to another fixed budget. In the second model only boundedly many substituted circuits lie on a path. Mutual reducibility defines degrees. The tagged union, choosing by the initial bit on which language to query the suffix and rejecting the empty input, gives a join.

Order partitions by information, with finer higher. The join reads the two labels together. The meet reads the connected component of the bipartite graph joining the two labels of every symbol. By [Pudlák and Tůma](https://dml.cz/handle/10338.dmlcz/105785), applied to the dual lattice if needed, represent $L_i$ as a sublattice of partitions of a finite nonempty set $S_i$. Write $\pi_a$ for a label function at this level. The blocks of the least partition are called base blocks.

## 2. A product estimate

Suppose a finite pair $(X,Y)$ has connected bipartite support on its positive marginals. For some $1<p<2$ and all nonnegative $f,g$,
$$
\mathbb E f(X)g(Y)\le \|f\|_p\|g\|_p .
$$
Here is a proof of the part of [hypercontractivity](https://people.eecs.berkeley.edu/~ananth/2011%2B/Sudeep_Allerton2012.pdf) needed here. Normalize both means to one, discarding zero functions. On centered functions the maximum absolute correlation is $\rho<1$ by compactness, since equality in Cauchy–Schwarz would give a nonconstant common function on a connected graph. Use zero for a trivial centered space. For $f=1+u,g=1+v$ the left side is at most
$$
1+\rho(\|u\|_2^2+\|v\|_2^2)/2 .
$$
The norm of $1+u$ is $1+(p-1)\|u\|_2^2/2+O(\|u\|_2^3)$ near zero, uniformly on $[p_0,2]$ with $1+\rho<p_0<2$, by finite-dimensional Taylor expansion. This proves the bound near the constant pair. Off this neighborhood the normalized domain is compact and at $p=2$ the inequality is strict by connectedness. Thus $p$ sufficiently close to two works everywhere.

For independent pairs a common $p$ works for their product. Apply the inequality in one coordinate and then to the resulting conditional norms in the remaining coordinates. Increasing $p$ is harmless. Hence for functions $F,G$ of the two sides with values in a common finite set, writing $a_h=\Pr(F=h)$ and $b_h=\Pr(G=h)$, we have
$$
\Pr(F=G,\ a_F<2^{-T})\le
\sum_{a_h<2^{-T}}(a_h b_h)^{1/p}
\le 2^{-T(1/p-1/2)} .
$$
The last estimate uses $\sum_h\sqrt{a_h b_h}\le1$. The number of possible outputs does not enter.

## 3. Reflection of order

Choose strictly increasing lengths $n_i\ge2$ with $|L_i|, |S_i|\le n_i$. In a table of $2^{n_i}$ addresses at level $i$, prescribe a base block at each address by cycling through the blocks in order of address. Choose its symbol uniformly in that block, independently at all addresses and levels. Impose one more condition on the lengths. For every pair of partitions at this level, conditional on any possible meet label within a base block, the observed labels have connected support. Indeed a meet component lies inside a single base block and all its edges have positive probability. For each of these finitely many laws require the exponent in Section 2 to satisfy
$$
1/p-1/2\ge 1/n_i .
$$
This is possible by enlarging the length because these laws precede the choice of length.

For a sequence $a$ define $E_a$ at length $2n_i$ by reading the first $n_i$ bits as an address. The last $n_i$ bits name a label in a fixed binary coding padded with zeros. Accept exactly the name of the observed $\pi_{a_i}$ label. Elsewhere use zero. Our continuous map is $D_a=B\oplus E_a$. Base labels are computable by reduction modulo the block count. We use [constant-depth majority circuits for division and iterated multiplication](https://doi.org/10.1016/S0022-0000(02)00025-9) and the ordinary simulation of majority by logarithmic-depth binary circuits. The least sequence thus has degree $B$. Eventual comparisons and joins are implemented by parallel label tests and polynomial-size lookups. Finitely many exceptional slices can be hardwired.

If $a_i$ is not below $b_i$, two symbols in one base block have the same $b_i$ label and different $a_i$ labels. Even the best prediction of the $a_i$ label from the $b_i$ label in this block succeeds with probability at most $1-1/|S_i|$, averaged over that address. Conditional on the entire $b_i$ table, remaining symbols are independent. Thus any fixed predictor of the whole $a_i$ table using that table and independent data succeeds with probability at most
$$
(1-1/|S_i|)^{\lfloor 2^{n_i}/|S_i|\rfloor}.
$$
Indeed multiply maximal conditional probabilities at the relevant addresses and then average. A circuit computing $D_a$ at length $2n_i+1$ predicts the whole table by evaluating all label tests. For fixed $k$ there are at most $2^{\mathrm{poly}_k(n_i)}$ circuits and choices of the accessible $b$ prefix and $a_i$, since only levels with $2n_j+1\le(2n_i+3)^k$ can be queried. For each fixed choice the other tables are independent data. The union bounds are summable in $i$. By Borel–Cantelli almost surely for every fixed budget and all sufficiently large $i$ no such prediction succeeds for any offending pair. This gives reflection for all sequences in all three models.

## 4. Compiling a likely truth table

We use a deterministic consequence of a probability lower bound. Fix a length $m$, a budget $k$ and the actual meet labels at all accessible addresses. Under this conditioning the symbols are independent, each uniform on the class named by its meet label. Suppose a fixed circuit using $D_a$ has probability at least $2^{-T}$ of producing a specified **entire** truth table $h$ at that length, where $T$ is polynomial in $m+2$. Then $h$ has a circuit of polynomial size through $D_{a\wedge b}$ in the same model, with bounds depending only on the original budget and polynomial.

First pin some individual symbols. If at an input the probability of the correct bit is below $2/3$, evaluate there, revealing the full symbol at each fresh table address queried, in topological order. The transcript determines the answer, and conditional on a transcript the unrevealed coordinates still have their original product law. Among transcripts giving the correct bit some transcript multiplies the conditional probability of the entire $h$ by at least $3/2$, by averaging. Pin its revealed coordinates. This repeats at most $T/\log_2(3/2)$ times. At most $(m+2)^k$ symbols are revealed per repetition. All pins and their addresses therefore fit into polynomial advice.

After pinning, every input has success probability at least $2/3$. We explain why a fresh table trial can be implemented with a polynomial number of random bits, with success at least $3/5$ per input. Put $s=(m+2)^k$. Encode level-address pairs injectively as integers below $2^{3s}$. Choose a prime $P$ between $2^{10s}$ and $2^{10s+1}$ by Bertrand's postulate. Evaluate a random polynomial of degree less than $s$ modulo $P$ at the encoded addresses, using independent uniform coefficients. Any at most $s$ distinct evaluations are independent uniform residues by interpolation. Reduce each residue modulo the size of the indicated meet class to select a symbol in that class, overriding pins. The error in total variation per fresh address is at most $s/P$. Even for adaptive queries the error is at most $s^2/P$, by revealing each fresh evaluation only when needed. Repeated addresses always give the same answer. Randomness here is a distribution on polynomial-length advice strings.

All arithmetic has polynomial bit lengths and constant majority depth. Compute powers by iterated multiplication, sum and reduce by division. Iterated sums also follow by extracting the linear coefficient of a product of $1+2^d x_j$ with sufficiently separated binary blocks. Label recoding, meet class enumeration and pins use polynomial lookup tables. Read the meet label by parallel queries to $D_{a\wedge b}$. Forward $B$ queries unchanged, selecting by tag.

Take $O(m+1)$ independent trials with a sufficiently large constant and majority vote. Exponential tails and a union bound over $2^m$ inputs give fixed seeds correct everywhere. This preserves polynomial size and constant depth in TC⁰. In bounded-round NC¹ each substituted query costs $O_k(\log(m+2))$ binary depth with at most one oracle gate per path in the substitution. At most $k$ substitutions occur per path. The final majority fits the depth bound.

## 5. The ambient meet

At input length $m$ fix budget $k$, put $s=(m+2)^k$, and consider circuits through $D_a,D_b$ respectively. Condition on all meet labels at levels with $2n_i+1\le s$. The output truth tables are functions of the respective sides of independent pairs as in Section 2. The fixed $B$ is harmless. We may take $1/p-1/2\ge1/s$ if there are accessible levels. Otherwise outputs are deterministic.

There are at most $2^{q_k(m)}$ choices of the two circuits and relevant sequence prefixes for some polynomial $q_k$. Set $T=s(q_k(m)+2m+2)$. Section 2 bounds the conditional probability of equality with first table of conditional mass below $2^{-T}$. Averaging and taking a union bound over choices gives at most $2^{-2m-2}$ for any bad agreement. No union over truth tables or meet values is needed.

Almost surely for every budget only finitely many lengths are bad. Fix tables satisfying this and Section 3. If $H$ reduces to both $D_a,D_b$, take a common budget. At all sufficiently large lengths the agreed table has the mass required by Section 4, so $H$ reduces to $D_{a\wedge b}$. Hardwire the finite exceptions. Monotonicity supplies the other half of the meet property. This proves Theorem 1.

## 6. One family for all lattices of size at most the first uncountable cardinal

Take $L_i$ to be the direct product of a representative of each isomorphism type of nonempty lattice of size at most $i$. Any factor embeds by filling remaining coordinates with least elements. Use a least-element constant, adjoining a fresh bottom to the target lattice if necessary.

Every existential sentence with quantifier-free matrix in this language true in any lattice with bottom holds in all sufficiently late $L_i$. Take the finite poset of values of its subterms on witnesses, including bottom and all witnesses. Its completion by cuts preserves existing meets, joins and bottom. Explicitly map $x$ to its principal downset and take as closed sets all intersections of principal downsets, including the empty intersection. Meets are intersections and joins are closures of unions. If a join exists its principal downset is exactly the closure of that union. Thus every subterm retains its value and the Boolean combination retains its truth. This finite lattice embeds in all sufficiently late $L_i$.

Enumerate the target in order type at most $\omega_1$. Give each element $x$ a sequence $x(i)\in L_i$ with the following invariant. Every existential formula with quantifier-free matrix true on already assigned parameters in the target holds on their coordinates for all sufficiently large $i$, with the start depending on the formula and parameters. The empty stage was proved above. At a successor step only countably many true requirements involve the next element $x$ and earlier parameters. For each finite initial list, existentially quantifying $x$ over the conjunction gives a true existential formula on earlier parameters, after renaming bound variables. By the invariant this list has a simultaneous witness at every sufficiently late coordinate. At coordinate $i$ choose a witness to the longest feasible initial list of length at most $i$, allowing the empty list. Each fixed requirement then holds eventually. Limit stages preserve the invariant by finiteness of parameter tuples.

Applying the invariant to equations, inequations and bottom gives the embedding modulo eventual equality. Theorem 1 finishes the proof. Only finite lattice operations are asserted. No hypothesis on the continuum is used.
