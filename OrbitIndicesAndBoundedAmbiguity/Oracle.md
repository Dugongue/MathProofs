# A bounded-ambiguity hierarchy with one-sided randomization and multilinear oracle access

## Statement

Write $\mathrm{UP}_{\le d}$ for NP with at most $d(n)$ accepting paths on **every** input. Let $d(n)\ge1$ be polynomially bounded and computable in polynomial time from $1^n$. There is a recursive Boolean oracle $O$ and a unary language $L$ such that

$$
 L\in\mathrm{RP}^O\cap\mathrm{UP}_{\le d+1}^O,\qquad
 L\notin\mathrm{UP}_{\le d}^{\widetilde O}\cup\mathrm{coNP}^{\widetilde O}.
$$

Here the larger oracle includes ordinary queries and the canonical multilinear extension of each truth table over **all** prime fields. Queries explicitly write the prime in binary and the full vector, with bit costs charged and malformed queries returning zero. We do not assert a result for arbitrary encodings of auxiliary information in noncanonical extensions. A single oracle works for all the bounds, with separate languages.

The point is simultaneity. One-sided randomization and a fairly small number of witnesses survive on the weak side, while both exclusions hold for the same language with the stronger access on the other side. For $d=1$ the witnesses already have counts zero, one or two. No statement about the nonmembership of a particular isomorphism language follows.

We use the classical bounded-ambiguity hierarchy as a baseline, the index gadget of lifting arguments, and the communication simulation of algebraic oracles. The proof below includes the estimates it needs.

## 1. Rectangles on indexed bits

Take $N=2^n$, $m=N^8$, $t=d(n)+1$. Alice has $x\in[m]^N$, Bob has $y\in(\{0,1\}^m)^N$. Put $z_i=y_i[x_i]$ and let $E_S$ be the fiber with support $S$. Every fiber has size $m^N2^{mN-N}$. The negative fiber is $E_\varnothing$. Positive fibers have size of support $1$ or $t$.

**Lemma.** For all sufficiently large $n$, no family of $K\le 2^{\sqrt N}$ rectangles misses every negative input and covers every positive input with multiplicity between $1$ and $t-1$. Rectangles may repeat and behavior off the promise is unrestricted.

**Uniformity estimate.** Say a distribution on $[m]^k$ is dense if any prescribed values on any $j$ coordinates have probability at most $m^{-3j/4}$. Suppose $k\le N$, $x$ has such a distribution and independent $y$ has maximum atom at most $2^{r-mk}$ with integer $1\le r\le N^2$. Each output string has probability $(1\pm3/N)2^{-k}$, where the notation denotes an interval, for large $N$.

Indeed fix a nonempty set $S$ of output bits. Write $f(y)$ for the expectation over $x$ of their parity sign. Jensen's inequality and the atom bound give

$$
 |\mathbb E f(y)|^{2r}\le 2^r\mathbb E_{y\ \mathrm{uniform}} f(y)^{2r}.
$$

Expand using $2r$ independent samples of $x$. The uniform expectation vanishes unless every selected address at every coordinate in $S$ occurs evenly. Pair the samples separately at each coordinate in at most $(2r)^{r|S|}$ ways. For fixed pairings expose samples in order. Each later endpoint forces a value in that sample. Joint density charges at most $m^{-3/4}$ per forced coordinate, with $r|S|$ constraints altogether. The bias is thus at most $\sqrt2(\sqrt2/N^2)^{|S|}$. Fourier inversion gives relative error at most $\sqrt2((1+\sqrt2/N^2)^N-1)\le3/N$.

**Partition.** Set $h=2\lceil\sqrt N\rceil$. For each rectangle $A\times B$ partition its row set, starting at $U=A$. Until $|U|<2^{-h}m^N$, remove a slice $U'=\{x\in U:x_I=\alpha\}$ maximizing

$$
 |U'|/m^{3(N-|I|)/4}.
$$

Comparison with further restrictions gives density on the free coordinates. Comparison with the empty restriction and $|U'|\le m^{N-|I|}$ give $|I|\le h/(2\log_2 N)$.

**Transfer.** Fix $i$. On a slice retain columns $B_i\subseteq B$ producing the prescribed singleton output on $I$ (all zeros there if $i\notin I$). Call a tile heavy if $|B_i|\ge2^{mN-N-h}$. On the uniform singleton fiber $E_{\{i\}}$ discarded row remainders lose at most $K2^{-h}$ in total multiplicity, since rows are uniform. Light tiles lose at most another $K2^{-h}$ by summing their column bound over the disjoint slices of each rectangle.

In a heavy tile the free-column marginal has maximum atom at most $2^{N+h-m(N-|I|)}$. Apply the estimate with $r=N+h$. All free outputs occur, so $i\in I$ or the tile would meet the negative fiber. Whenever a $t$-set $T$ satisfies $T\cap I=\{i\}$, the fraction covered in $E_T$ by this tile is at least $1-6/N$ times its fraction in $E_{\{i\}}$. This uses the uniformity estimate twice and equality of fiber sizes. For a uniform $T$ the event has probability at least $(t/N)(1-2t|I|/N)$ by conditioning on inclusion of $i$. For fixed slice these events are mutually exclusive across $i$.

Sum the contributions over all singleton positions, all slices and all rectangles. The average multiplicity on a random $t$-fiber is at least

$$
 t(1-2K2^{-h})(1-6/N)(1-th/(N\log_2 N)).
$$

It exceeds $t-1$ for large $n$ because $t$ grows at most polynomially in $\log N$. This proves the lemma.

## 2. Adding a random test without losing the lower bound

Let $b=128 N^9$. Fix a binary code $C$ of length $b$, distance at least $b/4$, and size at least $2^{b/10}$. Greedy selection works since a ball of radius $b/4$ has size at most $2^{H_2(1/4)b}$ by the binomial theorem, with binary entropy $H_2(1/4)<0.9$. The code need only be computable by exhaustive finite search for the oracle construction. Neither efficient encoding nor recognition is needed by the language machines.

Give Alice also $u\in C$ and Bob $v\in C$. Promise either

* negative, with $u=v$ and $z=0$, or
* positive, with $u\ne v$ and $|z|\in\{1,t\}$.

A random code position detects the positive case with probability at least $1/4$ and never errs on the negative case. Separately, guessing a single marked position of $z$ gives one or $t$ accepting paths on positives.

**Diagonal argument.** Suppose $K\le2^{\sqrt N}$ rectangles have multiplicity zero on negatives and between $1$ and $d=t-1$ on positives. Fix $x,y$ with positive support size. The multiplicity matrix $A$ on $C\times C$ has real rank at most $K$, as a sum of rectangle indicators. Apply the polynomial $\prod_{j=1}^d(X-j)$ entrywise. Its matrix vanishes off the diagonal and has rank at most $(K+1)^d$ by the rank bound for entrywise products, obtained by multiplying rank-one expansions. Consequently at most $(K+1)^d$ diagonal entries of $A$ fall outside $[1,d]$. This argument does not presume any bound on multiplicities at off-promise inputs.

Since

$$
 m^N 2^{mN}(K+1)^d < 2^{b/10}
$$

for large $n$, a union bound over all $x,y$ leaves one common codeword $w$ with good multiplicity on every positive fiber at $u=v=w$. On the negative fiber multiplicity is already zero there. Restriction to this diagonal contradicts Section 1. Choosing the code long enough to take this union bound is essential.

**Complementary covers.** Restrict to $x_i=1+a_i$, $y_i[2]=b_i'$ with all other bits zero, for Boolean vectors $a,b'$. The support of $z$ is the intersection of their supports. A rectangle on subsets avoiding all intersections of size one covers at most $2^N$ of the $3^N$ disjoint pairs. Here is the short induction from the disjoint-pair argument of [Kaibel and Weltge](https://arxiv.org/abs/1307.3543). Split the disjoint pairs in the rectangle by their last bits $00,01,10$ and truncate, obtaining $S_{00},S_{01},S_{10}$. The unions $S_{00}\cup S_{01}$ and $S_{00}\cup S_{10}$ are disjoint-pair portions of rectangles avoiding intersection one, by fixing one last bit to zero. Also $S_{01}\cap S_{10}=\varnothing$ or crossing the two pairs gives intersection one. The sum of union sizes therefore bounds the original count, giving the claim by induction from dimension zero.

For a rectangle avoiding the coupled positives, fix a disjoint pair and let $c$ count codewords that occur on both sides with this pair. If $c\ge2$, at some code position a common word has bit zero and another has bit one. Project the row set existentially over words having zero there and the column set over words having one there. The projected rectangle avoids every unique intersection, since the words differ. Thus the fraction of disjoint pairs with $c\ge2$ is at most $b(2/3)^N$. Under independent uniform choice of a disjoint pair and a common codeword, negative mass in the rectangle is at most

$$
 |C|^{-1}+b(2/3)^N.
$$

Even $2^{\sqrt N}$ such rectangles cannot cover the negatives.

## 3. A recursive oracle

For input $1^n$ store the four strings in disjoint consecutive ranges of one truth table of address length $9n+10$, padding with zero. Encode each $x_i-1$ in $8n$ bits. The four ranges fit for $n\ge1$ and their addresses are uniformly computable in polynomial time. All-zero tables implement negative blocks using the zero codeword, included first in greedy selection. Reject other inputs and the empty word. A constant number of random comparisons suffices for RP, since $b$ is a power of two. The marked-position machine uses exactly $n$ guessed bits and reads the corresponding address and indexed bit.

For fixed outside tables consider a nondeterministic machine running in time $T$ with access to the larger oracle. Its accepting paths give a cover of multiplicities by at most $2^{O(T^2+T)}$ rectangles. To see this, record all nondeterministic choices and the complete communication transcript. For a query at the active length and prime $p$, the answer is

$$
 \sum_s O(s)\prod_{j:s_j=1}a_j\prod_{j:s_j=0}(1-a_j)\pmod p.
$$

Each party evaluates its partial sum locally and exchanges one field element. The bit cost per query is $O(T)$, with unbounded local computation. Other lengths are fixed, and Boolean queries cost at most the same. Each full transcript is a rectangle by sequential consistency. Distinct computational paths are retained separately, and the messages are deterministic given the path and inputs. This gives equality of multiplicities, not just equality of support.

Enumerate clocked nondeterministic polynomial-time machines for each of the two adverse tasks. At a stage take a fresh $n$ with address length larger than all frozen lengths and large enough that the transcript count is below the bound in Section 2. Freeze all otherwise unfixed lengths up to the larger of the address length and the clock to zero. Reserve the active block from this freezing. By Section 2 some promised assignment to this block defeats the proposed $d$-ambiguous decision machine or the proposed complement recognizer as appropriate. Choose the first such assignment by finite search and freeze it. Stages can simply search increasing fresh lengths until they find a defeat, so no ineffective constants are needed. Frozen prefixes grow unboundedly. This proves recursiveness and the two exclusions.

For simultaneous bounds, enumerate polynomially clocked, polynomially capped integer functions on unary inputs, replacing invalid values by one. Assign index $e\ge0$ the lengths with $v_2(n)=e$. Diagonalize on its own lengths and let its language reject off those lengths. Each fixed language has the advertised uniform upper bounds and all requirements can be interleaved.

## 4. Consequences and scope

For the general bound a positive instance has either a singleton or a full sorted list of $t$ marked addresses. Guess one marked address at score one or a sorted list of $t$ distinct marked addresses at score two. Only the maximum is unique. A score-zero dummy totalizes the test. The signed count is the number of marked addresses minus $(t-1)$ times the number of full sorted lists, giving precisely the answer bit. Negative contributions may be replaced by $q-1$ copies for any fixed modulus $q\ge2$. An unsigned power-of-two count is obtained by adding $2^{\lceil\log_2 t\rceil}-t$ copies per full list to the single-address count.

For $d=1$ there is even a globally unambiguous existential-universal test. Guess a sorted pair of marks and verify it, or guess one mark, check it deterministically, and universally check that no other address is marked. There is at most one failing address after a valid singleton guess. Thus each reachable universal node has at most one rejecting child, and each existential node has at most one accepting child. Canonical encodings and deterministic rejection before the universal phase are important.

RP gives noninteractive statistical zero knowledge with public randomness by amplifying the randomized test and using an empty proof. This also gives interactive statistical zero knowledge. Both the test and its complement admit bounded-error public-coin verification. In particular for $d=1$ the **same** language belongs relative to $O$ to

$$
 M\cap M_{\rm tot}\cap\mathrm{FewP}\cap\mathrm{EP}\cap\mathrm{SPP}
 \cap\mathrm{U}\Sigma_2^P\cap\mathrm{UAP}\cap\mathrm{RP}
 \cap\mathrm{NISZK}\cap\mathrm{SZK}\cap\mathrm{AM}\cap\mathrm{coAM}
 \cap\bigcap_{q\ge2}\mathrm{UMod}_q\mathrm P,
$$

using the strong branching convention just specified and the zero-or-one residue convention. It escapes both UP and coNP even with the specified extension access. This is an obstruction to a **generic** implication respecting these oracle models. A proof using additional structure of any particular problem need not give such an implication.

For context see [Spakowski and Tripathi on Beigel's relativized hierarchy](https://ccc.cs.uni-duesseldorf.de/~spakowski/papers/SpakowskiTripathi_HierarchicalUnambiguity_MFCS06.pdf#page=7), [Aaronson and Wigderson on algebrization](https://www.scottaaronson.com/papers/alg.pdf) and [Göös, Pitassi and Watson on index lifting](https://arxiv.org/abs/1703.07666). We claim no priority for the ordinary hierarchy or the underlying methods.
