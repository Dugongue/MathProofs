# A smaller amplification gap for quantum advice

Let $H$ be binary entropy in bits. Fix a rational $0<e<1/2$. For every positive polynomially bounded advice length $m=m(n)$ tending to infinity, there is a constant $C_e$ such that, with
$$
 \delta(m)=C_e\,\frac{\log_2^3(m+2)}{m}
$$
for sufficiently large $m$, we have
$$
 \mathsf P_{e+\delta}/\mathrm r m
 \not\subseteq \mathsf{BQP}_{e}/\mathrm q m,
 \qquad
 \mathsf{BQP}_{e}/\mathrm q m
 \subsetneq \mathsf{BQP}_{e+\delta}/\mathrm q m.
$$
At small lengths take any positive gap below $1/2-e$. The advice budgets here are **exact**, with padding allowed. The first machine gets one sample of a length-dependent distribution on $m$ bits and is otherwise deterministic. The second gets one state of $m$ qubits, possibly mixed. Errors are worst case over inputs, averaging over the sample or measurement. A diagonal mixed state implements classical randomized advice.

This addresses the question of smaller additive errors in [Hung and Lin, Section 1.2](https://arxiv.org/abs/2610.03377). For constant error their stated upper bound on the separating gap is $O_e(\sqrt{\log m/m})$. We use their coding and diagonalization perspective. The change is to allow a vanishing fraction of source tables to be unusable and to obtain the random choices for larger blocks from the transmitted indices of smaller blocks. We do not claim a worst-case random access code for every table, or optimality of the gap.

In fact a single language can defeat every fixed uniform decoder at **every sufficiently large length** even with polynomially many public random bits on which its quantum advice may depend. When $m(n)$ is polynomial-time computable on unary input the language can be recursive. As usual assume a fixed effective algebraic gate basis for the recursive version.

## 1. A block experiment

Write $K$ for the number of bits of the source table and $w=\lceil\log_2(K+2)\rceil$. Fix any distortion $p$ in the interval $[e,(e+1/2)/2]$. Put $R=1-H(p)$ and let $R_*>0$ be the minimum of $R$ on this interval.

For a block of length $\ell\le K$, choose
$$
 d=\lceil R\ell\rceil+16w.
$$
Only use this rule when $d\le\ell$. Given a uniform seed of $3\ell$ bits, take a uniform binary $\ell$ by $d$ Toeplitz matrix $T$ and an independent uniform $\ell$-bit vector $z$, ignoring unused seed bits. A $d$-bit payload $u$ decodes to $Tu+z$ over the binary field. Distinct payloads have independent uniform reconstructions. Indeed $Tv$ is uniform for nonzero $v$, by solving row equations successively for the fresh diagonal corresponding to the first nonzero coordinate of $v$ (write $T_{ij}=t_{i-j}$). The shift then gives the assertion.

For a source block $x$ choose a uniformly random payload among those reconstructing within distance $\lfloor p\ell\rfloor$ of $x$. If there are none choose a uniform payload. Two facts will be needed.

* For any **fixed seed**, a uniform source yields a uniform payload. Translation of the source by $Tv$ permutes the possible indices by addition of $v$, including in the fallback case. This requires no rank hypothesis.
* For any **fixed source**, a uniform seed gives error at most $p+K^{-3}$ at each coordinate, for all sufficiently large $K$ and $\ell\ge Cw$ for a sufficiently large constant $C=C(e)$.

For the latter, let $Z$ count the close payloads and $B$ those close payloads wrong at a particular coordinate. Pairwise independence gives $\operatorname{Var} Z\le\mu=\mathbb E Z$. By symmetry of the Hamming ball, $\mathbb E B\le p\mu$. With the ratio interpreted as zero for $Z=0$,
$$
 \mathbb E[B/Z]+\Pr[Z=0]\le p+\mathbb E|Z-\mu|/\mu+1/\mu
 \le p+\mu^{-1/2}+\mu^{-1}.
$$
Here $B\le Z$ controls the denominator change. For $j=\lfloor p\ell\rfloor$, the ball contains at least $2^{\ell H(j/\ell)}/(\ell+1)$ words, since the binomial law with parameter $j/\ell$ has a mode at $j$. The entropy derivative is bounded on the relevant compact subinterval of $(0,1/2)$ for large $\ell$. Hence $\mu\ge 2^{16w-O_e(1)}/(\ell+1)$, more than sufficient.


## 2. Using previous payloads as seeds

Increase the integer $C$ so the block rule applies at all lengths at least $\ell_0=Cw$. Take
$$
 t=3\ell_0,\qquad g=\lceil 6/R_*\rceil,\qquad B_0=2tg.
$$
A full stage consists of $B_0$ disjoint source blocks of the same length, grouped into $2t$ banks of $g$ blocks each. Index banks by $(i,b)$ for $1\le i\le t$ and $b\in\{0,1\}$. Start with length $\ell_0$ and double the length at each new stage. Whenever there is room, take a full stage. At the first incomplete stage use as many full-length blocks as fit and then one shorter block if needed. Store that last block literally if its length is below $\ell_0$, otherwise use the coding rule at its own length.

The first $t$ bits after the format header form a uniform trial index $a\in\{0,1\}^t$. This is the seed of the first stage. For a stage of length $2\ell$ following a full stage of length $\ell$, concatenate the payloads in each preceding bank and take the first $6\ell$ bits. There are enough since $gd\ge6\ell$. Use as new seed the bitwise sum modulo two of these strings for banks
$$
 (1,a_1),\ldots,(t,a_t).
$$
Use one seed for all blocks of a stage and truncate it for a shorter last block. Within a trial all randomized payload choices use independent fresh coins given the current seed and source. Only the trial index and payloads are sent together with format information.

**Independence lemma.** Take a uniformly random entire source. Conceptually run an encoding for every trial index using separate encoder randomness. At every stage after the first the seeds are uniform and pairwise independent across distinct trial indices, even conditional on the entire history strictly before the preceding stage. They are independent of the current and later source blocks.

Indeed fix the older history, so the preceding stage's seeds are fixed. Its source blocks are still independent uniform strings. Within one trial each bank gives a uniform string by the first block fact, independently across banks. For two distinct trials choose a position where their index bits differ. The two selected banks at this position are disjoint and neither occurs among either trial's other selected banks. Their two strings are independent uniform even given all source data and encoder choices in the other banks of this preceding stage. They therefore mask both sums independently. Nothing here requires independence of two encodings of the **same** source block.


**Dense family of good tables.** At a coordinate after the first stage, condition just on its source block. Across the $2^t$ trials the error indicators are pairwise independent by the lemma and the fresh coins for that block. Their means are at most $p+K^{-3}$. Write $E_i(x)$ for the error probability at coordinate $i$ on the fixed full table $x$, averaging over the trial index and encoder choices. It equals the conditional expectation, given the entire source, of the empirical error across trials. Consequently
$$
 \mathbb E_x\big[(E_i(x)-p-K^{-3})_+^2\big]\le 2^{-t}.
$$
Indeed apply conditional Jensen to the empirical error, then bound the positive squared excess by the conditional variance about its actual mean given just the block. For the first stage the uniform trial already gives the fixed-source guarantee. Literal bits have zero error. By Markov and a union bound, except for a fraction at most $K^3 2^{-t}$ of all tables, every coordinate has error at most $p+2/K$.

There are $O_e(w^2)$ blocks. Rounding, the $16w$ extra bits per block, the trial index and the short literal remainder together cost $O_e(w^3)$ bits beyond $RK$. A self-delimiting description of all block lengths and payload widths also fits $O_e(w^3)$ bits. To recover a requested coordinate the decoder reads the format, reconstructs its stage seed **directly from the preceding payloads**, and evaluates a single affine coordinate. It need not recursively decode any earlier block. There is a uniform polynomial-time decoder even though no efficiency is required of the encoder.

Thus for some constant $A_e$ the required message length is at most
$$
 (1-H(p))K+A_e w^3.
$$
The seed argument is over a random source to prove density. For each good fixed source the actual advice is one trial drawn from its own encoding distribution. The decoder has no side information about that source.


## 3. Choosing a language

For a fixed decoder using $m$ qubits and independent public coins $Z$ let $S$ be the set of $K$-bit tables it can recover with error at most $e$ on every coordinate. Advice may depend on the table and $Z$. By the [random access bound of Nayak](https://arxiv.org/abs/quant-ph/9904093) in its entropy form,
$$
 \log_2 |S|\le m+K H(e).
$$
Indeed take $X$ uniform on $S$ when nonempty and write $Q$ for the advice. Conditional Holevo information gives $I(X;Q\mid Z)\le m$. By the chain rule, strong subadditivity, data processing and binary Fano,
$$
 H(X\mid Q,Z)\le\sum_i H(X_i\mid Q,Z)\le K H(e).
$$
Adding proves the bound. It applies without any prior restriction on the advice states other than dimension and independence from the requested index.

Write $R_0=1-H(e)$, $v=\lceil\log_2(m+2)\rceil$, and choose
$$
 K=(m+10v)/R_0+O(1),\qquad p=e+B_e v^3/m.
$$
Take $K$ integral within two of the expression. For large $m$, $w\le2v$, $K\ge m$ and $p$ lies in the indicated interval. Since $H'$ has a positive minimum there, choosing a sufficiently large fixed integer $B_e$ gives
$$
 (1-H(p))K+A_e w^3+1\le m.
$$
The spare bit permits a constant-answer flag. Also $p+2/K\le e+\delta(m)$ for suitable $C_e$.

At length $n$ use the first $K$ binary strings in order as coordinate queries and reject all others. Eventually $K\le 2^n$ since $m$ is polynomially bounded. Among all $2^K$ tables, the fraction attainable with error $e$ by **any** of the first $m$ uniform clocked quantum decoders is at most
$$
 m\,2^{m-R_0K}=o(1).
$$
Meanwhile a fraction $1-o(1)$ works for the randomized encoding. Choose a table in the difference and use it as the membership vector. Use zero tables at the finitely many exceptional lengths. The classical decoder checks the input rank against the transmitted format and decodes as above. Every fixed quantum decoder fails on all sufficiently large lengths because $m(n)\to\infty$. The distinction is at fixed budgets, with no assertion of separation between classes already taking a union over all polynomial budgets.


For effective $m$ the lengths can be rounded using rational approximations with slack. For example choose each $d$ by rounding a rational upper estimate of $R\ell$ within $1/2$ upward and adding $16w$, increasing the overhead by at most one bit per block. Use the same bounds with enlarged constants. Block radii and selection probabilities are rational. Good-table membership is decidable by finite sums. For a fixed clocked quantum circuit generator and table, feasibility at rational error $e$ is a finite real closed field question in the entries of one density operator per public coin string. Use unit trace, positive semidefiniteness and the linear success inequalities averaged over coins. Thus taking the first admissible table makes the language recursive. One may even test at error $e+1/K$ to allow uniform gate approximation, since $K(H(e+1/K)-H(e))$ is bounded. Invalid circuit descriptions receive a default output.

**Further consequence.** At constant error $e$ on both sides, randomized classical advice of length $m+O_e(\log^3(m+2))$ can escape quantum advice of length $m$. Use the same $K$, taking block distortion $e-3/K$ instead. All block estimates hold on a slightly enlarged compact interval within $(0,1/2)$, and the change in $K(1-H(p))$ is bounded. This also gives strict growth of the corresponding quantum advice classes for this budget increase.

These are informal proofs. The density guarantee is used only in selecting hard tables. No efficient preparation of the advice distribution is assumed.
