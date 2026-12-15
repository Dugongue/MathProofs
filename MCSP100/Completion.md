# How hard is it to fill the unspecified entries?

A partial table $P$ has labels in $\{0,1,*\}$. Its size bound $s$ is feasible if some circuit of size at most $s$ agrees everywhere that $P$ specifies a label. Agreement below is the fraction of **specified** rows on which a proposed total table is correct. Take agreement one if there are no specified rows.

**Proposed theorem.** Fix any constants $A\ge1$ and $0<\rho\le1/2$. The following are equivalent.

1. A randomized polynomial-time algorithm on every feasible $(P,s)$ outputs, with probability at least $2/3$, a total table $F$ of circuit size at most $As$ and agreement at least $1/2+\rho$.
2. $\mathrm{NP}=\mathrm{RP}$.

Only the table has to be output. There is no guarantee on infeasible inputs. The theorem includes exact fill-in at $\rho=1/2$. It also holds if the algorithm outputs a polynomial list containing one such table with the stated probability.

This concerns a particular search strategy for [problem 100](README.md). A general decision reduction to MCSP is free to change the domain and labels. The proof uses the partial-function approach of [Hirahara](https://eccc.weizmann.ac.il/report/2022/119/) and [Hirahara and Moshkovitz](https://doi.org/10.4230/LIPIcs.ISAAC.2023.39). The recovery argument below operates directly on the proposed output table.

## From a table to small lists of labels

Use the [biregular Label Cover theorem, Moshkovitz, Theorem 2.1](https://theoryofcomputing.org/articles/v011a007/v011a007.pdf#page=3). For any sufficiently small fixed soundness $\sigma>0$, it is NP-hard to distinguish value one from value at most $\sigma$. Degrees and alphabets are bounded in terms of $\sigma$. Each edge $e=(u,v)$ has allowed pairs $(a,\pi_e(a))$ for left labels $a$.

Balance the two sides by replacing each vertex by as many copies as the opposite side has vertices, and each edge by all pairs of copies. Perfect assignments lift. A labeling of the new graph yields in expectation the same fraction satisfied on the original graph by choosing one random copy per vertex independently. Biregularity is preserved. Write $m$ for the resulting total vertex count, and use $k$ for a constant bound on both alphabets. Repeat allowed pairs if necessary so each edge has exactly $k$ indexed pairs. There are $O_k(m^2)$ edges, increasing the constant bound $k$ to include the original degrees if necessary.

For each vertex-label pair $w$ independently sample a uniform sign word $f_w$ of length $L$, the smallest power of two at least $m^4$. Give each of the $k$ pairs on an edge two separate bundles of $t$ addresses in $[L]$, one for each endpoint occurrence. Repeated occurrences have distinct address fields. Define

$$z_j=\prod_{h=1}^{t} f_{w_j}(r_{jh})f_{w'_j}(r'_{jh}),$$

where $w_j,w'_j$ are the two vertex-label pairs of choice $j$. A row consists of the edge index, all address bundles and $k$ signs $c_j$. Its label is $b$ if all $c_jz_j=b$, and otherwise it is unspecified. Unused binary edge codes are unspecified. Every edge has equally many specified rows. For fixed $k,t$ this table has polynomial size in $m$.

**YES budget.** Fix a satisfying labeling. For each edge select one pair consistent with it. Route the two selected address bundles to the corresponding vertex words, one word per vertex. For each vertex compute its chosen word at $t$ addresses simultaneously. Take the masked product of the outputs belonging to the two endpoints. This gives a completion.

By [Uhlig's theorem as stated in Hirahara–Moshkovitz, Lemma 13](https://drops.dagstuhl.de/storage/00lipics/lipics-vol283-isaac2023/LIPIcs.ISAAC.2023.39/LIPIcs.ISAAC.2023.39.pdf#page=8), evaluating a word on $\log_2 L$ addresses costs $O(L/\log L)$ gates. Use that one growth rate for all fixed $t$ and ignore spare outputs. Thus the leading constant is independent of $k,t$ for sufficiently large $m$. Even routing with a separate lookup per vertex costs at most $O_{k,t}(m^3\mathrm{polylog}\,m)$, negligible here. Set

$$s=\lceil C m L/\log_2 L\rceil$$

for a sufficiently large absolute integer $C$. Any circuit of size at most $As$ has a padded description of length at most $B=C_1 A m L$ with absolute $C_1$ for sufficiently large $m$. This follows by encoding gate types and predecessors. The number of inputs is $O_{k,t}(\log m)$.

**Parameters.** Take a fixed rational $0<\beta\le\rho$. Fix $\delta=1/16$. Choose an integer $g>4C_1 A$ before fixing $k$, then $H=\lceil 8g/\beta\rceil$ and $\sigma<\beta/(2H^2)$. With the resulting $k$, choose $t$ so $(1-\delta)^t<\beta/(4k)$, and a positive rational $\xi\le\min(\delta,\beta/(4kt))$. These choices can be hardwired. All small exceptional sizes can be handled by exhaustive search.

**Extraction.** Given $F$, let $\mathcal H$ be its signed sections with one address left free and all other fields fixed. For each word $f$ start with the zero vector $p$ and run the following deterministic procedure, fixing any order and taking $\operatorname{sign}(0)=1$. Averages are over uniform addresses.

* If some $h\in\mathcal H\cup\{\operatorname{sign}p\}$ satisfies $|\mathbb E(f-p)h|>\xi$, add $\xi h$ with the sign of that correlation to $p$, then clip pointwise to $[-1,1]$. Repeat.
* Otherwise stop. Include the vertex-label pair in its vertex list if $\operatorname{sign}p$ differs from $f$ on at most $\delta L$ coordinates.

Each update decreases $\mathbb E(f-p)^2$ by more than $\xi^2$, since clipping cannot increase it. There are at most $\lceil1/\xi^2\rceil$ steps. The procedure uses polynomial time. Importantly, for fixed $F$, all possible terminal signs lie in a family of size $\mathrm{poly}_{k,t,\xi}(m)$ independent of the sampled words. Enumerate the constant-length sequences of section choices, signs and the instruction to use the current sign vector.

Call an edge good when agreement on its specified rows is at least $1/2+\beta/2$. If total agreement is at least $1/2+\beta$, the good fraction is at least $\beta$ by averaging. We show that every good edge has an allowed pair with both labels listed.

Suppose otherwise and pick one unlisted occurrence per choice $j$. Freeze all bundles other than those $k$ occurrences, preserving agreement at least $1/2+\beta/2$ by averaging. The remaining masks on specified rows satisfy

$$c_j=b\,a_j\prod_{h=1}^{t} f_j(r_{jh}),$$

with $a_j$ a fixed sign, $f_j$ the unlisted word and all remaining addresses and $b$ independent uniform. This samples the specified rows after freezing. As in [the recovery lemma](README.md), replace the masks successively by independent signs. Correlation with $b$ drops from at least $\beta$ to zero. Fixing the other arguments in a step of drop at least $\beta/k$ gives a signed restriction $U$ of $F$ with

$$\mathbb E\,U(x_1,\ldots,x_t)\prod_h f_j(x_h)\ \ge\ \beta/k.$$

Here the factor $a_j$ is absorbed into the sign. Each one-address section of $U$ belongs to $\mathcal H$. Replace the $t$ copies of $f_j$ in this expectation one at a time by its final $p$. Each change costs at most $\xi$ by conditioning on the other addresses and using the stopping rule. Independence now gives

$$\beta/k\le (\mathbb E|p|)^t+t\xi.$$

But $\mathbb E|p|\le\mathbb E f_j\operatorname{sign}p+\xi\le 1-2\delta+\xi\le1-\delta$ by the sign test and failure to list the label. The parameter choices contradict the preceding bound.

**Size of extracted lists.** For a fixed $F$, a uniform random word falls within relative distance $\delta$ of some possible terminal sign with probability at most

$$\mathrm{poly}(m)\,2^{-(1-h_2(\delta))L},$$

by the binary entropy bound on Hamming balls. Since $1-h_2(1/16)>1/2$, a union bound over descriptions and sets of $gm$ distinct words bounds the chance that *any* size-$As$ table could list $gm$ or more labels by

$$2^{B}\,(km)^{gm}\left(\mathrm{poly}(m)\,2^{-L/2}\right)^{gm}=2^{-\Omega(mL)}.$$

For each fixed table the candidate family is fixed before sampling words, so independence applies inside the union bound even if the actual output depends on the words.

**Decision procedure.** Run the proposed algorithm, extract the lists, and accept if some candidate has at most $gm$ listed labels and at least a $\beta$ fraction of edges have a listed pair. Both tests are explicit. On YES instances acceptance has probability at least $2/3-2^{-\Omega(mL)}$, which can be amplified. On NO instances no such lists exist. The fraction of edges touching a list of size greater than $H$ is at most $2g/H$ by balance and biregularity. At least $\beta/2$ of all edges therefore have a listed pair and both sizes at most $H$. Independent uniform choices from nonempty lists, using arbitrary labels elsewhere, would satisfy an expected fraction at least $\beta/(2H^2)>\sigma$. This contradicts soundness. Thus SAT belongs to RP.

**Converse.** Under $\mathrm{NP}=\mathrm{RP}$, use amplified one-sided tests for the NP predicate that some feasible circuit encoding starts with a prescribed prefix. Cap $s$ by the trivial DNF upper bound before fixing a polynomial encoding length. Extend the prefix bit by bit and verify the final circuit. A union bound makes the success probability at least $2/3$ on every feasible input. Output its full table. ∎

The reduction uses large fixed powers of the input length. It proves a complexity implication and makes no practical efficiency claim.
