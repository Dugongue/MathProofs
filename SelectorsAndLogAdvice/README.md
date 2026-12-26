# Selectivity, instance complexity and the exact sparse threshold for logarithmic advice

## Results

Use the following groups of named classes, with the logarithmic advice conventions of the [Complexity Zoo](https://complexityzoo.net/Complexity_Zoo%3AB).

* Selectivity classes are P-Sel, NPSV-sel, NPSV$_t$-sel, NPMV-sel and NPMV$_t$-sel.
* Ordinary advice classes here are P/log, NP/log, BPP/log, BPP/mlog, BQP/log and BQP/mlog.
* The three other advice classes are BPP/rlog (one random advice string drawn from a length-dependent distribution), BPP//log (advice may depend on the public random tape) and BQP/qlog (one quantum advice state). All have width $O(\log n)$, worst-case error at most $1/3$ on each input, averaged over any randomness. Advice does not depend on the input within its length. In the ordinary advice list the string is fixed at each length. The distinction between gaps guaranteed on all advice and gaps guaranteed only on correct advice will not affect our conclusions.
* IC denotes IC[log,poly]. Each input of length $n$ has a program of length $O(\log(n+2))$ that answers it, runs in a common polynomial bound on every input and never answers incorrectly. It can abstain. See [Orponen, Ko, Schöning and Watanabe](https://doi.org/10.1145/174644.174648). TALLY permits only unary words and SPARSE permits polynomially many positives per length.

**Theorem 1.** Each selectivity class above is incomparable under inclusion with every class in the two advice lists and with each of IC, TALLY and SPARSE. A single recursive cut witnesses all forward noninclusions. A single recursive tally language witnesses all reverse noninclusions.

**Theorem 2.** IC is incomparable with each of BPP/rlog, BPP//log and BQP/qlog. For every polynomial-time computable census $k(n)$ on unary input, polynomially bounded and satisfying $k(n)/\log n\to\infty$, both directions can be witnessed by recursive languages with exactly $k(n)$ positives at every sufficiently large length. In fact all four patterns of membership in IC and simultaneous membership or simultaneous nonmembership in the three advice classes are possible at that census.

**Theorem 3.** For any sequence of nonnegative integers $k(n)$, all languages with at most $k(n)$ positives per length belong to BPP/rlog if and only if $k(n)=O(\log(n+2))$. The same equivalence holds for BPP//log and BQP/qlog. Thus on the entire logarithmic census range these three restrictions coincide. There is one recursive language in their intersection and in IC with logarithmic census outside **all** the ordinary advice classes above.

These assertions concern unconditional language comparisons. The number of pairs in a cross product is not a count of independently open problems. We make no priority claim. The classical context includes [Nishimura and Yamakami on quantum advice](https://arxiv.org/abs/quant-ph/0305100), the known singleton fingerprint construction, and [Ben Daniel on randomized selector advice](https://cris.bgu.ac.il/en/publications/on-the-advice-complexity-of-tournaments/). The [selector-query results of Ben Daniel](https://arxiv.org/abs/2611.24913) concern a different access model with advice fixed before the random tape. Our argument does not settle the deterministic linear-advice question for P-Sel.

## A counting bound with prefix information

Fix a decoder, input length and $m$-bit parameter $T$. Suppose each parameter in a set $S$ is encoded by $b$ qubits, allowing an arbitrary mixed state depending also on public random bits $R$ independent of $T$. There is no prior shared entanglement. For each $i$ there is a measurement chosen using $R$, $i$ and the **true prefix** $T_{<i}$ that recovers $T_i$ with error at most $\delta<1/2$ averaged over the coins for each parameter. Only one bit is queried per copy. Then, in bits,

$$
 \log_2|S|\le b+m H_2(\delta),
$$

where $H_2$ is binary entropy. Indeed take $T$ uniform on a nonempty $S$ and let $Q$ be the advice register. The Holevo bound gives $I(T:Q\mid R)\le b$. By the chain rule, data processing under the indicated measurement, and binary Fano,

$$
 H(T\mid Q,R)=\sum_i H(T_i\mid T_{<i},Q,R)
 \le \sum_i H(T_i\mid \widehat T_i)\le mH_2(\delta).
$$

Add the two bounds and use independence. This is the entropy argument for [Nayak's random access bound](https://arxiv.org/abs/quant-ph/9904093) with the prefix supplied at each step. A randomized classical string is a diagonal mixed state. A public-tape advice function is a special case of a state indexed by $R$. Thus the inequality applies even to a common extension of all three advice models.

**Effectiveness.** In the following recursive choices, use a fixed algebraic universal gate set and enumerate clocked uniform circuit generators, with a polynomial bound on public coins. Include classical computations by reversible simulation. For each fixed length the success constraints for all queries on a proposed parameter are finitely many linear inequalities in the entries of one density matrix per coin string. Positivity is expressible by principal minors, and trace is one. Feasibility is decidable by the real closed field decision theorem. Invalid generators can be given a constant output. This is an existence argument with no efficiency requirement on the deciding language. Standard uniform circuits using efficiently approximable gates can be simulated to total error $1/n^2$ by a fixed universal basis with polynomial overhead, or one can take algebraic gates in the class definition. We test at error $2/5$, leaving room for this approximation. In particular the tests cover pure states. For ordinary NP advice use direct finite enumeration of computation branches. For each fixed decoder and width $b$, at most $2^b$ patterns can result from fixed classical advice, since each word of advice gives at most one pattern with the required gap. Variable widths up to a cap can be included by a union over widths.


## Proof of Theorem 1

Fix a non-dyadic real $\alpha$ between $1/4$ and $3/4$. The cut accepts $x$ when the binary fraction $0.x$ is at most $\alpha$. Comparing by fraction and selecting the smaller, with a fixed tie convention, gives a P-selector. In particular it is also a selector in all the indicated nondeterministic classes. At length $n$ the greatest accepted word in lexicographic order is the $n$-bit prefix $T$ of $\alpha$. Given $T_{<i}$, the query $T_{<i}1 0^{n-i}$ recovers $T_i$.

We choose one computable $\alpha$ as follows. At every sufficiently large length exclude the following prefixes.

1. Exclude all $T$ attainable on the prefix queries at error $2/5$ by any of the first $n$ decoders in each enumeration above, using any width from zero through $\lfloor n/100\rfloor$. It suffices to require success on the $n$ queries for this particular $T$. Their total fraction is at most a constant times
$$
 n(n+1)2^{-(1-H_2(2/5)-1/100)n}.
$$
The exponent coefficient is positive, for example by $1-H_2(2/5)\ge 2(1/10)^2/\ln 2$.
2. For every program of length at most $\lfloor n/2\rfloor$, exclude the largest $n$-bit word it accepts within $2^n$ steps, if any. The excluded fraction is at most $2^{1-n/2}$. A consistent short program correctly answering yes at the endpoint would have this endpoint as its maximum, once the common polynomial time bound fits.
3. Exclude the length-$n$ prefixes of the first $n$ eventually constant binary sequences in an effective listing, costing at most $n2^{-n}$.

All three families are decidable finite exclusions with a computably summable bound. Start late enough for the total bound to be less than $1/4$. Inside the open middle half of the unit interval the permitted sequences have positive measure. Within any binary cylinder the remaining measure can be approximated to arbitrary precision by finite unions and the tail bound. Starting in a positive middle-half cylinder, repeatedly choose a child for which a strictly positive lower bound is certified, interleaving the two searches. This constructs computable bits avoiding every exclusion, since any excluded prefix would have zero remaining measure. The resulting cut is recursive and dense enough to be outside SPARSE and TALLY. Its endpoint has high instance complexity at every large length, and no fixed decoder can succeed at logarithmic width. In fact each fixed decoder needs more than $n/100$ qubits even with public coins at all sufficiently large lengths.

For the reverse direction enumerate clocked nondeterministic polynomial-time output machines $M_i$. On the pair $0^{2i},0^{2i+1}$ put just one word in a tally language. If there is an output in this pair on that input, choose the word opposite the first such output in a fixed branch ordering. Otherwise choose the first word. Even a partial multivalued selector must give a nonempty set of outputs drawn from the positive inputs whenever at least one input is positive. Hence $M_i$ fails. This uses the convention of [Hemaspaandra, Naik, Ogihara and Selman](https://doi.org/10.1137/S0097539794268315). Exhaustive finite branch inspection makes the tally language recursive. A single advice bit per length suffices to decide it, and a program storing length and bit gives the IC property.

For comparison, private randomized advice of $n+2$ bits suffices for every P-selective language. Symmetrize a selector by sorting its inputs. On the finite positive slice use payoff one if the selector returns the row and zero otherwise. Under any row distribution, drawing a column independently from the same distribution gives expected payoff at least half by symmetry, counting ties as one. By minimax there is a column distribution giving every row payoff at least half. On nonempty slices use an unconditional accept symbol with probability $1/3$ and otherwise send a column drawn from that distribution. Accept on the latter advice if the input wins. Positives pass with probability at least $2/3$ and negatives with probability $1/3$. Empty slices get a reject symbol. A pure quantum state with squared amplitudes equal to these probabilities works by basis measurement. The linear order of growth of this bound is therefore necessary in general even on recursive cuts.


## Proofs of Theorems 2 and 3

**Upper bound.** Assume $k(n)\le K=C\lceil\log_2(n+2)\rceil$ with a fixed positive integer $C$. For $n\ge1$ choose the least $r$ with $2^r\ge 12nK$. Work in the field of size $2^r$ in a fixed polynomial basis. This basis can be selected in polynomial time by enumerating monic degree-$r$ polynomials and testing for factors through degree $\lfloor r/2\rfloor$, since $r=O(\log(n+2))$. Regard a word $x$ as the coefficients of a polynomial $p_x$ of degree below $n$. Draw independent uniform field elements $u,a,b$ and use the first $s=\lceil\log_2(12K)\rceil$ bits of

$$
 a p_x(u)+b
$$

as a bucket. Send the three elements and the bitmap of occupied buckets for all positive words. The total cost is $3r+2^s=O(\log(n+2))$. Distinct words agree on evaluation with probability at most $(n-1)/2^r$ by the root bound. Conditional on distinct evaluations the two affine images are independent uniform, since the two linear equations determine $a,b$ uniquely. Thus any fixed negative hits a positive bucket with probability at most $K((n-1)/2^r+2^{-s})\le 1/6$. Positives always pass. The advice distribution is allowed in BPP/rlog, public coins can supply the three elements in BPP//log, and a superposition encoding that distribution can be measured in BQP/qlog. Handle the empty word separately.

**Sharpness.** If $k(n)/\log(n+2)$ is unbounded, then $m=\min(k(n),\lceil\log_2(n+2)\rceil^2)$ still has unbounded ratio to $\log(n+2)$. At a sufficiently large length choose $2m$ canonical words, arranged in pairs. Select one positive per pair according to an arbitrary $m$-bit mask. Querying the second word of a pair recovers that bit. For each fixed width constant and any finite list of decoders, there are lengths with $m$ so large relative to $\log(n+2)$ that their attainable masks do not cover the $2^m$ possibilities. Indeed the counting bound with error $2/5$ gives at most $2^{b+mH_2(2/5)}$ masks per decoder and width $b$. At successive increasing such lengths defeat successive clocked decoders and constants, filling other lengths by the empty slice. This proves the simultaneous noninclusion required in Theorem 3. No recursiveness of $k$ is needed for this part.

**Exact census and IC.** Suppose now $k$ satisfies Theorem 2. Use $m=k(n)$ pairs of the first $2m$ words at every large length. For the first $n$ decoders exclude masks attainable with any width at most $\lfloor m/100\rfloor$. Their combined fraction tends to zero by the same exponential estimate, since $m/\log n\to\infty$. Pick the first remaining mask by the finite tests above. This is a recursive language in IC. A short program stores the length, the pair index and its bit, answering for that pair and abstaining elsewhere. On words outside the paired region a short negative program suffices. Length comparisons can use a self-delimiting stored binary integer, reading at most one more digit than the input length counter needs before rejecting a mismatch by abstention. Thus the bound on running time is uniform even on shorter inputs. Finitely many exceptional slices pose no problem.

In the opposite direction use $k(n)-1$ polynomial-time recognizable filler words and one further positive outside them. Avoid, for every program of length at most $\lfloor n/2\rfloor$, its unique accepted nonfiller at that length within $2^n$ steps if there is a unique one. Only $2^{1+n/2}$ candidates are excluded, so a first available word exists for all large $n$. A consistent program answering yes on this further positive must have it as its unique accepted nonfiller. This defeats IC. The three advice models all recognize the language by accepting fillers directly and using the singleton case of the upper bound elsewhere.

For a language outside all four classes use the first $2(k(n)-1)$ words for the same mask construction with $m=k(n)-1$, then choose one further positive by the unique-acceptance exclusion on the remaining region. The mask queries are unchanged and the new positive defeats IC. For membership in all four classes use the first $k(n)$ words.

**Ordinary advice.** Finally choose exactly $\lceil\log_2 n\rceil$ positives from the first $n^2$ words at each sufficiently large length. For $j=\lceil\log_2 n\rceil$ there are at least $(n^2/j)^j$ possibilities. Excluding the first $n$ ordinary advice decoders with widths up to $\lfloor(\log_2 n)^2/2\rfloor$ removes at most $n2^{1+(\log_2 n)^2/2}$ patterns per enumeration. One can use integer-rounded bounds based on $\lfloor\log_2 n\rfloor$ throughout. Choose the first surviving possibility by finite tests with a fixed error gap as above. This recursive language is in IC by storing the designated index and bit, and in all three richer models by the upper bound. Every ordinary logarithmic-advice decoder eventually fails. This finishes the proofs.
