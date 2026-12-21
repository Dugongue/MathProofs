# A growing adaptive query hierarchy in fixed polynomial space

Fix an integer $d\ge2$. For input length $n$ in the band $[2^b,2^{b+1})$ put

$$
 q(n)=\max\left(1,\max_{0\le j\le b}\left\lfloor\frac{2^j}{1024(d+2)(j+1)}\right\rfloor\right).
$$

Put $q(0)=1$. This nondecreasing function is constant within a band and is $\Theta(n/\log(n+2))$.

**Theorem.** There are two languages $A,B$ decidable in deterministic $O(n^d)$ space, both PSPACE-complete under deterministic logspace many-one reductions, with the following properties.

* On length $n$ a uniform algorithm decides $A$ by the parity of $q(n)+1$ nonadaptive answers from $B$, using $O(n(q(n)+1))$ time.
* Every deterministic multitape procedure using at most $q(n)$ adaptive queries to $B$, at most $n^d$ advice bits and time $o(n^{2d}/\log^2(n+2))$ has absolute advantage at most $2^{-\Omega(n)}$ on uniform inputs of every sufficiently large length, uniformly over advice strings. The query words may have arbitrary lengths within the time bound and need not be distinct.

The answer bits are represented as signs. Advantage is the absolute difference between the fraction correct and one half. Queries are written explicitly, from scratch, and the advice tape is read-only. The upper algorithm constructs a list of queries before inspecting answers. Since $d\ge2$ the upper algorithm fits the lower time bound. Even a single missing query forces the stated loss under these quantitative restrictions. The existence of unrestricted logspace many-one reductions between the languages follows from completeness.

For background on comparisons of reductions see [Comparing reductions to NP-complete sets](https://www.sciencedirect.com/science/article/pii/S0890540106001258). Our setting concerns fixed time and advice budgets and PSPACE. The proof uses [Williams's simulation](https://arxiv.org/abs/2502.17779), [Hennie and Stearns](https://www.khoury.northeastern.edu/~viola/classes/papers/HennieStearns66.pdf) and the [small-bias construction of Alon, Goldreich, Håstad and Peralta](https://johanhastad.se/almostindep.pdf).

## 1. A path of signs

For each tail $z$ of length $m$ write $Q=q(m)$ and use $Q$ signs $h_i(z)$. The following are the valid queries on that tail, indexed by $0\le i\le Q$:

$$
 B(0,z)=A(z)h_1(z),\quad
 B(i,z)=h_i(z)h_{i+1}(z)\ (0<i<Q),\quad
 B(Q,z)=h_Q(z).
$$

Use a self-delimiting binary index followed by the tail, with a unique representation per index. Give invalid encodings sign one. Multiplication telescopes to $A(z)$. Two subsets of the $Q+1$ factors have the same formal product in the $h$ signs exactly if they are equal or complementary. Indeed equal parity at each $h_i$ forces every adjacent pair of inclusion differences to agree. The degree of a product of $t$ selected factors is at most $2t$, independent of $Q$.

Put aside exceptional tails with $p=\lfloor m^{1/(4d)}\rfloor$ arbitrary payload bits followed by zeros. On them set all $h_i$ to one and $A$ to the sign of a universal linear-space acceptance problem on the payload. Use a fixed finite tape alphabet and deterministic bounded acceptance with a unary space cap and a configuration counter. Every polynomial-space problem reduces in logspace by appending its machine and unary cap, then padding the resulting $p$-bit instance to length $p^{4d}$. Both languages are complete once their space bounds are verified, using query zero for $B$. Handle the empty tail separately. There are $2^{o(n)}$ exceptional source inputs at length $n$.

## 2. Simulation and representations

Clock a fixed universal interpreter of two-tape programs for $\lfloor n^{2d}/\lceil\log_2(n+2)\rceil\rfloor$ steps on data padded to $\Theta(n^d)$ bits. Give zero contribution to the entire term on a source input if any required interpreter probe times out, reports overflow, or yields a malformed length or call count. Check all reported query lengths and all their bit probes, even those not selected in a particular expansion term. The fixed interpreter has constant overhead per simulated step for each fixed two-tape program by scanning its transition table on another tape. Use a separate amortized countdown. Fixed multitape procedures can be converted to two tapes at logarithmic overhead by Hennie and Stearns. For this conversion supply a guessed reply stream and simulate emission of explicit query strings, preserving their boundaries and order. Keep a copy of the emitted stream on a separate physical tape during the simulation, recording emissions at their original simulated instructions. Equivalently apply the two-tape conversion separately to the fixed multitape computations extracting the needed statistics below. This latter method needs no access to the internal encoding of the converted tapes.

For precision use the statistics formulation. A row description includes a fixed tuple of two-tape programs. They report, one bit per execution, the terminal decision, number of calls and lengths, addressed bits of selected queries, and equality between selected query words on two input runs with stipulated replies. Use also a test of the tail layout reporting validity, exception status and tail length, with tag and payload bits obtainable by addressed probes. For genuine fixed machines these statistics can be computed in linear time in the original running time plus $O(n^d)$ before the logarithmic conversion. Select an emission by decrementing a counter with amortized constant cost. To compare two words copy just the selected emissions and scan them. For layout tests with binary length arithmetic, count by amortized increments, do polynomially many operations in the logarithm of the length, and scan the selected word. Polynomial logarithmic overhead once per selected word fits the additive bound. Thus every fixed eligible procedure has a correct tuple for all sufficiently large $n$ and all advice. Each probe is in space $O(n^d)$ uniformly by applying Williams to the fixed clocked interpreter, of time $O(B^2/\log B)$ on padded length $B=\Theta(n^d)$. Every query length is capped at $P(n)=O(n^{2d})$.

There is a consistency issue for arbitrary tuples of programs. We address it by using the **addressed bit probes and lengths alone** as the definition of every simulated query. Recompute all comparisons and layout tests by repeated bit probes in space $O(n^d)$, with no total time limit on this reconstruction. A source row always corresponds to well-defined strings, even for invalid programs. All loops have explicit finite bounds. There are at most $2^{C n^d}$ possible program and advice choices for an absolute encoding constant $C$ at fixed $d$.

For each possible transcript length $t\le q(n)$ and reply sequence of length $t$, run the probes using that reply sequence extended by zeros. Require exactly $t$ calls, otherwise give this transcript zero contribution. Expand the product of consistency factors $(1+\sigma B(y))/2$ for replies $\sigma$ and words $y$, multiplied by the terminal sign. On genuine simulations exactly one transcript is consistent. Even if a time bound holds only along actual oracle replies, a timed-out hypothetical transcript contributes zero. For a genuine tuple the probes first simulate the run until it halts, reporting overflow on excess calls or length, and only then report the statistic. Any surviving false transcript must therefore have an actual mismatched query at the first wrong reply, and its product vanishes before expansion. The actual transcript survives for all sufficiently large lengths. We obtain at most $\sum_{t\le q(n)}4^t$ terms, each a factor $2^{-t}$ times

$$
 c(x)\prod_{y\in F(x)}B(y)
$$

where $c(x)$ is ternary and $F(x)$ contains at most $q(n)$ distinct valid queries after deleting repetitions of even multiplicity and ignoring invalid strings. The expansion is useful even for malformed tuples for which only the individual terms matter. Sorted lists of query positions with lengths and statuses cost $O(q(n)\log(n+2))$ space. Equality of lists can be checked by bit probes. A fiber of such a list can be named by a representative input.

## 3. The signings in a band

At each dyadic band $[l,2l)$ first assign **one** source seed for all $A$ entries in this band, then one seed for all $h_i$ in this band. Retain both for use in later bands. Each seed uses $O(l^d)$ bits. Earlier seeds together also cost $O(l^d)$ bits.

Here is the common bias tool. Number all sign positions in the band injectively below $2^{O(l)}$. Over a binary field of degree $D=O_E(l^d)$ use uniform $u,v$ and the signs $(-1)^{v\cdot u^i}$ at the indexed positions, using basis coordinates and $u^0=1$. Take $D$ large enough that every nonempty product of distinct signs has bias at most $2^{-E l^d}$ for any fixed required $E$. Indeed averaging over $v$ leaves only roots of a nonzero polynomial of degree less than the index bound. Enumerate seeds, finding an irreducible modulus by trial division. Evaluation and enumeration take $O_E(l^d)$ space.

For each source length $n\in[l,2l)$, term and procedure, fold into its coefficient $c(x)$ all queries whose tails have length below $l$, and all exceptional queries of any length. These are known at this point. Longer exceptions have payload length at most $P(n)^{1/(4d)}=O(\sqrt n)$ and can be decoded directly. Shorter answers use earlier seeds. In what follows omit exceptional source inputs altogether, costing at most $2^{-n+o(n)}$ in the final correlation. Denote the modified coefficient by $c'(x)$, zero on omitted inputs.

Group by exact remaining lists $F$, setting $N=2^n$ and $\mu(F)$ equal to the fraction of inputs in the fiber, including inputs with zero coefficients. Choose the source seed so that for all these lists

$$
 |N^{-1}\sum_{x:F(x)=F} c'(x)A(x)|\le 2^{-n/8}\sqrt{\mu(F)}. \tag{1}
$$

There are at most $2^{C' l^d}$ tests by representative coding. With independent signs the moment of order $2p$ on the left is at most $(2p\mu(F)/N)^p$ by pairing equal input indices. With our seed the error is at most $2^{-E l^d}\mu(F)^{2p}$ by the absolute coefficient sum. Take $p=\lceil D_0 l^d/n\rceil$. Markov's inequality gives failure probability at most
$$
 (2p\,2^{-3n/4})^p+2^{-E l^d+pn/4}.
$$
First choose $D_0$ sufficiently large compared to $C'$, then $E$ sufficiently large compared to $D_0$. The union bound works for all sufficiently large lengths.

## 4. Retaining the square root of the mass

Here $n$ denotes a source length, and $l$ the current target band start. For each term subdivide by the increasing list of distinct remaining dyadic bands used by the input. Also record the number $r_j$ of remaining distinct queries in each such band, indexed from $j=0$. There are $2^{O_d(\log^2(n+2))}$ patterns since there are $O_d(\log(n+2))$ possible bands. Crucially $\sum_j r_j\le q(n)$. This never splits a full fiber. At every band in a pattern, the number of tags on each ordinary tail is at most $q(n)\le q(m)$ by construction. Thus the full set of tags is never queried there.

Starting with (1), require after processing $j$ bands of this pattern that each exact remaining list have coefficient bounded by
$$
 2^{-\delta_j n}\sqrt{\mu},\qquad
 \delta_0=1/8,\qquad \delta_{j+1}=\delta_j-\frac{1}{64\cdot4^{\lceil\log_2(j+1)\rceil}}-\frac{2(d+2)r_j\lceil\log_2(n+2)\rceil}{n}.
$$
Here $\mu$ is its fraction of inputs in the fixed pattern. The coefficient is the normalized sum of $c'(x)A(x)$ times answers from processed bands only, restricted to this pattern and list. For large $n$ we have $\delta_j>1/16$. The first losses sum to at most $2/64$ by comparison with the reciprocal squares. The second losses total at most $1/128$ by the choice of $q(n)$ and the bound on $\sum_j r_j$.

For one fixed list of queries in future bands, let $\mu$ be its current mass after forgetting tags in the band being processed. Its next coefficient is a multilinear polynomial $G$ of degree at most $2r_j$ in the new signs. The absolute sum of coefficients is at most $\mu$. Before combining equal monomials, the sum of squares of coefficients is at most $2^{-2\delta_j n}\mu$ because the refining masses sum to $\mu$. Factors $A(z)$ for current tails are already known. Each nonempty tag set on one tail contributes a nonconstant monomial. Thus a monomial determines all its current tails and leaves at most two choices per tail by Section 1. There are at most $2^{r_j}$ refinements per monomial. By Cauchy–Schwarz and orthogonality under independent signs,
$$
 \|G\|_2^2\le 2^{r_j-2\delta_j n}\mu.
$$
The square root of the mass in the invariant prevents a multiplicative loss in the exponent at each band.

By the [Boolean hypercontractive inequality](https://arxiv.org/abs/2105.10386), the independent moment of order $2p$ is bounded by $(2p-1)^{2r_jp}\|G\|_2^{2p}$. Indeed for any $a,b$ the mean of $(a\pm b)^{2p}$ is at most $(a^2+(2p-1)b^2)^p$ by binomial comparison. Splitting off the last sign and applying the triangle inequality in $L^p$ proves the estimate by induction. The bias error costs at most $2^{-E l^d}\mu^{2p}$. For nonzero mass, Markov's inequality bounds failure of the next invariant by
$$
 2^{p(2r_j\log_2(2p)+r_j-4(d+2)r_j\lceil\log_2(n+2)\rceil-n/(128(j+1)^2))}
 +2^{-E l^d+2p\delta_{j+1} n}.
$$

For a fixed $n$ there are at most $2^{C'' n^d}$ tests including all procedures, terms, patterns and future lists, since one representative names a pattern and list. Take
$$
 p=\lceil D_1(j+1)^2 n^{d-1}\rceil.
$$
Since $j=O_d(\log(n+2))$, we have $\log_2(2p)\le(d+1)\lceil\log_2(n+2)\rceil$ eventually. Thus the loss proportional to $r_j$ absorbs both terms involving $r_j$, and the first term is at most $2^{-D_1 n^d/128}$. Choose $D_1>128(C''+3)$. For the second term the crucial fact is that $l\ge 2^j n/2$. Thus $pn=O_{D_1}(l^d)$ uniformly over source lengths and bands, so increasing $E$ makes the second term at most $2^{-(C''+3)n^d}$. Summing over all sufficiently large source lengths gives probability below one.

## 5. Effectivity and the final sum

Fix a sufficiently large constant threshold for source lengths in both seed searches. Below it impose no tests. Use the first seed satisfying all relevant tests in each search. The inductive argument proves existence regardless of the earlier seed choices satisfying their tests. For a target band enumerate only $n\le2l$ with $l\le P(n)$. Enumerate procedures, terms and representative inputs. Recompute each coefficient by scanning source inputs, matching the band pattern and exact future list against the representative, and evaluating only earlier and current answers. All current and shorter ordinary tails fit explicitly. Future ordinary answers are unnecessary. The probes take $O(n^d)$ space and seed evaluation takes $O(l^d)$ space. To compare thresholds exactly one may raise squared inequalities to a common denominator power. The exponents $\delta_{j+1} n$ have nested dyadic denominators at most $256(j+1)^2$, since the query-dependent loss after multiplication by $n$ is integral. Thus integer comparisons need $O(n\log^2(n+2))$ bits, within the budget. Rebuilding seeds from the first band through the requested one uses geometric total space. This proves both space guarantees.

After the last band the list is empty and every pattern has absolute correlation contribution at most $2^{-n/16}$. Patterns with no ordinary queries use (1) directly. The $2^{O_d(\log^2(n+2))}$ possible patterns, the $2^{O(q(n))}$ terms and the omitted exceptional source inputs together leave total absolute correlation $2^{-\Omega(n)}$. This proves the theorem.

The growing budget still falls short of unrestricted queries. The upper procedure is itself polynomial time with the designated oracle. Nothing here separates unrelativized P and PSPACE.

