# Separating quantum advice at vanishing relative bias loss

Write $H$ for binary entropy in bits and $R(e)=1-H(e)$. Let $m=m(n)$ be a positive polynomially bounded integer tending to infinity and let $0\le e=e(n)<1/2$. Put
$$
 b=1/2-e,\qquad M=m/R(e),\qquad v=\lceil\log_2(M+2)\rceil.
$$
Suppose $2M\le 2^n$ eventually and $v^4=o(m)$. There is an absolute constant $C$ such that for
$$
 \delta=C b v^4/m
$$
at sufficiently large lengths (use $b/2$ otherwise),
$$
 \mathsf P_{e+\delta}/\mathrm r m\not\subseteq
 \mathsf{BQP}_e/\mathrm q m,\qquad
 \mathsf{BQP}_e/\mathrm q m\subsetneq
 \mathsf{BQP}_{e+\delta}/\mathrm q m .
$$

Both budgets are exactly $m$, allowing padding. The first class has a deterministic polynomial-time decoder receiving a single sample from a distribution on advice strings. The quantum decoder gets one possibly mixed state. Advice is arbitrary for each length and independent of the query. Errors are worst case over inputs. The strict inclusion follows from the first assertion by diagonal mixed states and reversible classical decoding in a gate model allowing exact classical gates. Even public coins shared with the quantum advice supplier do not defeat the lower bound.

For example take $m=n^6$ and $b=2^{-n/3}$ at large lengths. Increasing the required bias from $b(1-O(n^{-2}))$ to $b$ can cost advice. Thus even an exponentially small bias can have a hierarchy at a vanishing **relative** change. No separation after taking the union over polynomial budgets is asserted.

This concerns the dependence on starting error and decoding time in [Hung and Lin, Section 1.2](https://arxiv.org/html/2610.03377v2). We use their random access perspective. The main point is a dense family of tables with redundancy independent of the reciprocal information rate apart from logarithms. A short generator supplies affine rows for rare Hamming-ball tests. Its local access is essential. A second use of pairwise independence across encodings recycles the cost of its seeds.

## Locally accessible rows

Fix a table length $K$ and $w=\lceil\log_2(K+2)\rceil$. For a block of length $\ell\le K$ and payload width $1\le d\le\ell$, use a binary affine reconstruction $u\mapsto Tu+z$. An ideal random row consists of $d+1$ independent bits including the offset, independently across rows. Any two distinct payloads then give independent uniform reconstructions.

We give details of a [Nisan generator](https://doi.org/10.1007/BF01305237) specialized to the tests needed here. For fixed source block, fixed payloads and fixed radius, the following probabilities change by at most
$$
 \eta=2^{-4d}K^{-20}
$$
when replacing ideal rows by generated rows.

* One reconstruction is within the radius, optionally also wrong at one designated position.
* Two distinct reconstructions are both within the radius.

The seed length is $s(d)=(1+3w)h$, where $h=100(d+w)$. Any row is accessible in time polynomial in $d+w$.

Start with a uniform $h$-bit string. At each node of a depth $w$ binary tree send its string $y$ to the left and $F_j(y)$ to the right. Use one independent hash per height $j$, shared across that height. Take the first $d+1$ bits at each leaf, using just the first $\ell$ leaves in order. A hash is a uniform binary Toeplitz matrix of side $h$ plus a uniform offset, padded to $3h$ seed bits. Its values on distinct strings are independent uniform since the product with a nonzero difference is uniform. Indeed solving the row equations in order exposes a fresh diagonal at the first nonzero column each time. A leaf requires only one path.

Each test reads the rows in order with at most $W=4(K+2)^2$ states by keeping distance counters and a flag. The transitions may depend on position and unused leaves act as identities. For each subtree take its transition matrix averaged over a fresh uniform starting string with hashes fixed. Condition on all lower hashes. For a specified starting, intermediate and final state the contribution to one parent entry is
$$
 2^{-h}\sum_y A(y)B(F_j(y)),
$$
where the two indicators describe the corresponding child transitions. Its mean over the new hash is the product of the child entries and its variance is at most $2^{-h}$ by pairwise independence. With $\tau=2^{-h/4}$, except with probability at most $2^w W^3 2^{-h/2}$ over all hashes, every contribution differs from its product by at most $\tau$, by Chebyshev and a union bound. This uses only a separate estimate for each fixed test.

On this event the maximum row $\ell_1$ error per multiplication is at most $W^2\tau$. Such errors add under products of stochastic matrices by the triangle inequality and contraction. Leaves have exact uniform transitions under a fresh starting string. The root error averaged over hashes is therefore bounded in event probability by
$$
 2^w W^2\tau+2^w W^3 2^{-h/2}\le\eta
$$
for large $K$. Fresh starting strings here define matrices for comparison. The actual generator draws only one root string.

## Block guarantee uniform in distortion

For any $0\le p<1/2$ set $R=R(p)$ and take $d=\lceil R\ell\rceil+16w$. If $d\ge\ell$ store the block literally with width $\ell$. Otherwise choose a uniform payload among those within distance $j=\lfloor p\ell\rfloor$ of the source under the generated map, or a uniform payload among all if none qualify.

For every fixed seed a uniform source yields a uniform payload. Translating the source by $Tv$ permutes the choices by $u\mapsto u+v$, including the fallback distribution. Literal storage has the same uniformity.

Conversely for any fixed source and uniform seed each coordinate has error at most $p+K^{-3}$ for large $K$. To see this in a coded block, let $Z$ count close payloads and $B$ count those close and wrong at that coordinate. Let $\mu$ be the ideal mean of $Z$. The ball has size at least $2^{\ell H(j/\ell)}/(\ell+1)$ by the mode of the binomial distribution with parameter $j/\ell$. By concavity,
$\ell(H(p)-H(j/\ell))\le\ell H(1/\ell)\le\log_2\ell+2$
for $\ell\ge2$. Hence $\mu\ge K^{13}$ for large $K$. Ideal pairwise independence and ball symmetry give ideal variance at most $\mu$ and ideal mean of $B$ at most $p\mu$. The generated tests thus give
$$
 \mathbb E (Z-\mu)^2\le\mu+3\cdot 2^{2d}\eta,\qquad
 \mathbb E B\le p\mu+2^d\eta .
$$
Conditional error is bounded by $B/\mu+|Z-\mu|/\mu$, even at zero count. Taking expectations and applying Cauchy–Schwarz proves the assertion.

## Reusing bits without requiring a random source at decoding time

Start at block length $\ell_0=\min(K,\lceil w/R\rceil)$ and double at each stage. Use $t=10w$ index bits. A full stage consists of $2t$ banks indexed by $(i,c)$ for $1\le i\le t$ and $c\in\{0,1\}$, each containing $g=2000w$ disjoint blocks. Fill full stages until the first incomplete stage, then take as many whole blocks as possible and one final shorter block if necessary. All source positions are disjoint. Use the width rule at each actual length.

Send a uniform $t$-bit trial index $a$ and an independent uniform initial seed of length $s(d_0)$ for the first width $d_0$ after capping. This costs $O(w^2)$ since $R\ell_0\le w+1$. Each stage uses a common seed for all its blocks, truncated for smaller widths. If the nominal length exceeds $K$, cap it at $K$ for sizing the seed. For every later stage use the bitwise XOR of equal-length prefixes of the preceding banks
$$
 (1,a_1),\ldots,(t,a_t),
$$
where each bank string is the concatenation of its transmitted payloads. Indeed a preceding full width $d$ is at least $w$, and the next width is at most $2d$, so $s(d_{\rm next})\le 1200wd\le gd$. Given the seed and sources, draw the payloads independently within the stage.

For the proof only, draw the whole source uniformly and run one encoding per trial index, with separate initial seeds and private coins. At each stage after the first, conditional on the history strictly before the preceding stage (including the seeds entering that preceding stage), any two distinct trials have independent uniform new seeds. In fact the preceding source blocks are still independent uniform. Choose a differing index position. The two banks selected there are disjoint and absent from both remaining sums. Each supplies a uniform string for its trial by fixed-seed uniformity. They are independent of each other and of the other selected banks. This avoids any assumption of independence of two payloads derived from the same source. All current source blocks remain independent of the seeds.

Fix a coordinate and condition only on its block. Across trials its error indicators are pairwise independent with means at most $p+K^{-3}$, also in the first stage by independent initial seeds. Their empirical mean has conditional variance at most $2^{-t}$. Its conditional expectation given the entire source $x$ is the actual error $E_i(x)$ under one random encoding. By conditional Jensen applied to squared positive excess,
$$
 \mathbb E_x (E_i(x)-p-K^{-3})_+^2\le 2^{-t}.
$$
Thus except for a fraction at most $K^3 2^{-t}$ of tables, all coordinate errors are at most $p+2/K$.

There are $O(w^3)$ blocks. Each costs at most $R\ell+16w+1$ bits. A self-delimiting format specifying $K$, stages, lengths, literal flags and widths needs only $O(w)$ per block. Total advice length is at most
$$
 R K+A w^4
$$
for an absolute $A$. For each good table this is an ordinary advice distribution. The decoder reads the transmitted format and directly extracts the needed bank prefixes, then generates one row. Neither previous source bits nor the source table are needed. Time is polynomial in the advice length and $w$, even for exponentially many coordinates.

## Excluding smaller error

Use $K=\lceil(m+10v)/R(e)\rceil$, so eventually $K\le2^n$ and $w\le2v$. Choose $p=e+D b v^4/m$ with an absolute constant $D$. Eventually $p\le1/2-b/2$. Uniformly $R(e)=\Theta(b^2)$ by continuity of the ratio including its positive Taylor limit at zero bias. Also $H'(p)\ge c b$ for some absolute $c>0$ by the derivative formula. Hence
$$
 K(H(p)-H(e))\ge c K b(p-e)\ge c' D v^4 .
$$
This also holds at $e=0$ by concavity. Taking $D$ sufficiently large pays for the $Aw^4$ overhead, rounding, $10v$ and an exceptional-length flag. Since $2/K=O(b^2/m)$, taking $C$ sufficiently large gives the claimed error.

For a fixed quantum decoder let $S$ be its attainable $K$-bit tables at error $e$ on the first $K$ inputs of length $n$. By the [Nayak random access argument](https://arxiv.org/abs/quant-ph/9904093),
$$
 \log_2|S|\le m+K H(e)
$$
when nonempty. Indeed take $X$ uniform on $S$, public coins $Y$ independent of $X$, and advice $Q$ chosen given both. Conditional Holevo information gives $I(X;Q\mid Y)\le m$. Strong subadditivity, data processing and binary Fano give $H(X\mid Q,Y)\le\sum_i H(X_i\mid Q,Y)\le K H(e)$.

The union for the first $m$ clocked uniform quantum decoders thus covers a fraction at most $m2^{-10v}$ of tables. Choose a good table outside this union at each sufficiently large length and reject all other queries, using the flag to reject everywhere at exceptional lengths. Each fixed decoder fails eventually. The advice format lets a uniform deterministic machine recover the query answer without computing $e$ or $m$ from the input length. This completes the informal proof. Neither efficient encoding nor a guarantee for every source table is assumed.
