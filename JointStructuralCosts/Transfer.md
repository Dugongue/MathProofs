# A query threshold without a clock or a polynomial length bound

Fix $d\ge1$, $s=n^d$ and $L=\lceil\log_2(n+2)\rceil$. There exist languages $A,B$ decidable in deterministic space $O(n^d)$ and a nondecreasing integer function $q(n)=\Theta_d(n/\log(n+2))$ with the following properties.

1. $A$ is PSPACE-complete under logspace many-one reductions. There is a logspace transducer producing $q(n)+1$ parallel queries of length $n+O(\log n)$ on input $x$ of length $n$, whose answers have parity $A(x)$. In particular $B$ is PSPACE-complete under logspace nonadaptive parity reductions.
2. Every fixed deterministic machine with at most $s$ advice bits has at most $2^{-\Omega_d(n)}$ absolute **normalized excess** for $A$ using $B$, counting only inputs on which the actual run halts with a prediction using at most $s$ work bits and at most $q(n)$ adaptive queries. Here normalized excess means the number correct minus the number incorrect divided by $2^n$. The estimate holds for every advice at every sufficiently large length. There is no time limit or explicit bound on query length.
3. More generally the same conclusion applies to predictions made by a consistent system of transcript tests described below. It need only reconstruct the retained paths. There is no requirement that the original computation use small space between outputs.

The second assertion implies that a correct solver with the query bound must exceed the work bound on all but an exponentially small fraction of inputs. The third assertion permits different space-efficient computations of each individual query bit. In particular no fixed deterministic logspace many-one reduction from $A$ to $B$ exists. Requiring $B$ to be complete under such reductions would contradict the lower bound.

We use a fixed universal bit-machine convention with a constant number of work heads, binary work tapes, read-only input, program and advice, and one append-only query stream. The oracle consumes that stream at a call and returns a bit. Neither the contents nor its length is readable and the stream is reset after the call. The charged work bound counts all work cells visited. Ordinary fixed machines with $o(n^d)$ space fit under any fixed constant overhead. The query convention matters in space-bounded reducibility, compare [Lynch, Log space machines with multiple oracle tapes](https://www.sciencedirect.com/science/article/pii/0304397578900038).

## 1. Transcript tests

A test description supplies a program and up to $s$ advice bits. Given $x$ and a proposed reply string $\sigma$ of length at most $q(n)$ it either discards the string or specifies a predicted sign and a list of precisely $|\sigma|$ queries. A fixed evaluator in $O(s)$ space reports the acceptance flag, sign, the length of any query in binary and any addressed query bit. Allow lengths through $2^{Cs}$ for a sufficiently large fixed $C$. Only the queries reconstructed by these probes are used. The evaluator can include every fixed program using at most $s$ work bits on each probe, rejecting malformed or looping runs by a configuration counter. Multiple fixed evaluators can be included by a tag.

A surviving transcript is consistent when the actual oracle answers on its list equal $\sigma$. The signed sum over all consistent transcripts, weighted by the source sign and divided by $2^n$, has exponentially small magnitude. This applies even when several transcripts survive. To interpret the sum as prediction excess use tests with at most one consistent transcript per input.

For the machine in part 2 simulate on stipulated answers, discarding on overflow, misplaced transcript end or nontermination. With a fixed reply string the configurations excluding the write-only stream, but including position in the reply string, number at most $2^{O(s)}$. Repetition precludes subsequent halting. This gives total probes by replay and an exponential length bound automatically. A retained true run contributes exactly once. No false run contributes because it must differ first at a reply to an identical query. A true run failing the bounds contributes nothing. This proves the claimed actual-path interpretation even if all off-path runs loop.

A second example is any fixed polynomial-time procedure all of whose transcript probes have algorithms using $o(n^d)$ space. The answers on hypothetical paths can be defined with an explicit clock and calls above budget discarded. The computation performing the reduction need not itself meet a space bound. Probe inputs other than the advice, if any, have length $O(n)$ for polynomial query lengths by using only logarithmic address fields. In particular, **if** $\mathrm P\subseteq\mathrm{DSPACE}(n^c)$ for a fixed $c$, choosing $d>c$ excludes even unrestricted polynomial-time reductions with $q(n)$ adaptive queries, without advice. This conditional application does not establish its premise.

## 2. Coding and initial cancellation

For $2^b\le n<2^{b+1}$ set $q(n)=\max(1,\lfloor2^b/(K(b+1))\rfloor)$ with a large fixed integer $K$ chosen below. Put $q(0)=1$. Write $Q=q(|z|)$, and use distinct canonical queries consisting of a self-delimiting index from zero to $Q$ and the tail $z$. For signs $h_i(z)$ set

$$
 B(0,z)=A(z)h_1(z),\qquad
 B(i,z)=h_i(z)h_{i+1}(z)\ (0<i<Q),\qquad
 B(Q,z)=h_Q(z).
$$

Other encodings have sign one. The product telescopes. Fix arbitrary answers for the empty source and its auxiliary signs. At each positive source length $n$, on strings of $\lfloor\sqrt n\rfloor$ payload bits followed by zeros assign $A$ the answer of universal bounded-space acceptance with a unary space budget on the payload. This is a linear-space computation by counting configurations of a fixed binary-tape universal model. Every polynomial-space language reduces by appending a fixed machine and polynomial unary bound then squaring the total length by zero padding. Crucially, even on these padded tails the $h_i$ remain free. We will not directly evaluate $A$ on very long queries at source-signing time.

For any fixed description and transcript, expand its consistency indicator as the product of $(1+\sigma_i B(y_i))/2$ over calls. Include its predicted sign, taking zero if discarded. There are at most $\sum_{t\le q(n)}4^t$ terms over all transcripts, with factors $2^{-t}$. Ignore those factors until the last sum. In a term delete duplicate pairs of words and invalid encodings, sorting the rest. To implement this for exponentially long words store **only indices** and flags in the list. Recompute lengths and compare by scanning bit probes with $O(s)$-bit counters, reusing the counters at each comparison. The index array needs $O(q(n)L)$ bits. Invalid prefixes can be rejected once longer than any self-delimiting index through $2^{Cs}$.

Process dyadic bands $[l,2l)$ in order. First sign all sources in a band, then sign all $h$ in the band. A common seed of $O(l^d)$ bits serves each of these two steps. All prior seeds together cost $O(l^d)$ by geometric summation. Use uniform seeds $u,v$ in a binary field of degree $O_E(l^d)$ and signs $(-1)^{v\cdot u^i}$ at distinct zero-based addresses $i<2^{O(l)}$ with $u^0=1$. The mean of each nonempty product on distinct positions has absolute value below $2^{-E l^d}$, by averaging over $v$ and counting roots. This is the [Alon–Goldreich–Håstad–Peralta construction](https://johanhastad.se/almostindep.pdf). Enumerate seeds in linear space in their length, using a defining irreducible polynomial found by trial division.

For source length $n$ in this band, fold into each term's sign all answers on tails shorter than $l$, using previously constructed seeds. Call the resulting coefficient $c(x)$, zero on the padded source inputs omitted for now. Group by the exact remaining query list. With $N=2^n$ and $\mu$ the fraction of inputs in a group, choose source signs such that
$$
 \left|N^{-1}\sum_{x\ \mathrm{in\ group}}c(x)A(x)\right|
 \le 2^{-n/8}\sqrt{\mu}.
$$
For independent signs, pairing equal indices gives moment of order $2p$ at most $(2p\mu/N)^p$. The error for our seed is at most $2^{-El^d}\mu^{2p}$ by the absolute coefficient sum. With $p=\lceil D_0 l^d/n\rceil$ the failure probability is at most $(2p\,2^{-3n/4})^p+2^{-El^d+pn/4}$. There are $2^{O(l^d)}$ tests, since a representative input identifies a group. Choose $D_0$ then $E$ large enough for the union bound at all sufficiently large lengths.

## 3. Exponentially many available lengths

Fix a source length $n$ and a term. Subdivide by the ordered pattern of remaining dyadic bands with their respective counts $r_0,r_1,\ldots$ of queries. There are $O_C(n^d)$ possible bands and at most $q(n)$ entries, including counts. The logarithm in base two of the number of patterns is at most $(d+3)Lq(n)$ for sufficiently large $n$. This subdivision preserves every exact group. Patterns can be stored using band numbers, which take only $O_{C,d}(L)$ bits each. In particular $\sum r_j\le q(n)$.

Start with $e_0=\lfloor n/8\rfloor$ and set
$$
 e_{j+1}=e_j-4(d+5)r_j L-\lceil n/(128(j+1)^2)\rceil .
$$
Fix $K=4096(d+5)$. For large $n$, $q(n)L\le 2n/K$, so $e_j>n/16$ through the last band by summing the reciprocal squares. Maintain the bound $2^{-e_j}\sqrt{\mu}$ on every coefficient after incorporating the first $j$ bands. This coefficient is the normalized signed sum as above with the processed answers included, restricted to the pattern and a fixed exact **future** list of remaining query words. Its mass $\mu$ is the fraction of all source inputs in that restricted group.

At the current band $[l,2l)$, fix the exact list after forgetting this band and let $\mu$ be its mass. The next coefficient is a polynomial $G$ in the current signs of degree at most $2r_j$, with absolute coefficient sum at most $\mu$. All necessary $A$ factors are already known. Before combining equal sign monomials the sum of squares of coefficients is at most $2^{-2e_j}\mu$, since the refining masses sum to $\mu$. Each tail $z$ in this band has $q(|z|)\ge q(n)$, so no queried subset contains all its $Q+1$ tags. Two subsets giving the same formal sign monomial are identical or complementary by the path formula. Thus the monomial identifies all participating tails and leaves at most $2^{r_j}$ choices of tag lists. Orthogonality and Cauchy–Schwarz give
$$
 \|G\|_2^2\le 2^{r_j-2e_j}\mu .
$$

For independent signs, $\mathbb E G^{2p}\le(2p-1)^{2r_jp}\|G\|_2^{2p}$ by [Boolean hypercontractivity](https://arxiv.org/abs/2105.10386). The seed error is at most $2^{-El^d}\mu^{2p}$. For positive mass the failure probability is bounded by
$$
 2^{p(2r_j\log_2(2p)+r_j-2(e_j-e_{j+1}))}
 +2^{-El^d+2pe_{j+1}}.
$$
At each $n$ there are $2^{C' n^d}$ tests at most since one representative supplies the pattern and future list. Take $p=\lceil D_1(j+1)^2 n^{d-1}\rceil$. Even with exponentially long queries we have $j\le q(n)\le n$ so $\log_2(2p)\le(d+3)L$ eventually. The first term is at most $2^{-D_1 n^d/64}$. Choose $D_1>64(C'+3)$. The lower endpoint $l$ is at least $2^j n/2$, hence $pn=O_{D_1}(l^d)$. Increase $E$ so the second term is at most $2^{-(C'+3)n^d}$. Summing over all sufficiently large source lengths proves existence.

Impose tests only above a fixed source threshold satisfying all estimates. Select the first passing seeds. Evaluate tests for a band by looping through $n\le2l$, descriptions, transcript terms and representatives. Recompute group membership by scanning source inputs. Materialize only one current or earlier tail at a time. Future lists are compared by probes. Integer exponents make comparison exact by squaring with $O(n)$ bits. Replaying bands from the beginning therefore uses $O(l^d)$ space. This proves the claimed space bounds.

Finally the empty future list leaves normalized excess at most $2^{-n/16}$ per pattern. Summing over patterns and transcript terms still gives exponential decay by the choice of $K$. Even counting every possible transcript on exceptional inputs adds at most $2^{q(n)+1+\sqrt n-n}$. This proves the theorem.

The unrestricted-time conclusion uses small work space or reconstructible transcript statistics. It places no universal bound on the space of polynomial-time algorithms and does not separate P from PSPACE.

