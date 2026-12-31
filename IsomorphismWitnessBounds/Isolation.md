# A Poisson law for graph and tensor verification

Write $\mathcal O$ for the following uniform collection of query types.

* Graph isomorphism and graph automorphism order.
* Ordinary and special-linear isomorphism of dense tensors over explicit finite fields, and the corresponding stabilizer orders.

Orders are returned in binary. Fields, dimensions, and the choice of action may vary between queries. The tensor systems in [Theorem 1 on order records](Orders.md) work as well. Use fixed encodings, with malformed queries answered by a conventional symbol. The results below use that theorem, including its cited prime-power subgroup coding result. No assertion about unique full-order certificates is needed.

Throughout these notes an advised ambiguity bound applies to the chosen advice at each length, equivalently to polynomial-size nondeterministic circuits counting accepting inputs on their auxiliary wires. We make no ambiguity claim on arbitrary strings substituted for the advice. A uniform-language version with a tally oracle is given in [the compression theorem](Compression.md).

## The distributional statement

**Theorem 2.** Let $M$ be a deterministic polynomial-time computation with adaptive queries to $\mathcal O$, allowed to output a string. Choose an integer precision $b\ge1$ and a positive rational $\lambda$, of polynomial description length and polynomially bounded value, with $b$ also polynomially bounded. There is a uniform polynomial-time public-coin verifier using no advice, returning a string on each successful word, with the following property on each input.

The random multiset of outputs is within total variation $2^{-b}$ of a multiset of $\operatorname{Poisson}(\lambda)$ copies of the **correct** transcript and output. The transcript includes the exact orders requested. For the comparison queries answered positively one can also include a tuple of transporters on each successful word. In the ideal distribution these tuples are independent between copies, and within each tuple the transporters are independent uniform elements of the appropriate transporter sets.

The statement concerns the law of the entire multiset, including the possibility of no word or several words. It does not assert an efficient procedure for finding a successful word. For a single positive comparison the verifier can demand an actual transporter, with perfect rejection on every negative input for **all** coins.

### Consequences

1. With $\lambda=1$, the probability of exactly one successful word giving the right result and no other successful words is at least $e^{-1}-2^{-b}$. For any chosen output predicate, a wrong answer has a successful word with probability at most $2^{-b}$. Thus both decisions of $\mathsf P^{\mathcal O}$ have this public-coin guarantee. The positive graph, ordinary tensor and special-linear tensor tests have zero soundness error.
2. For each polynomially bounded $u\ge1$, the probability of between one and $O(u)$ successful words, all correct, can be made at least $1-2^{-u}$. The constant does not depend on the input length or the number of queries. Take $\lambda=u+2$, $b=u+3$ and cutoff $\lceil 4\lambda\rceil$. The empty probability is $e^{-\lambda}$ and the upper tail is at most $(e/4)^{4\lambda}$ by the exponential moment or factorial moment bound. These two errors plus $2^{-b}$ are below $2^{-u}$.
3. In particular
$$
\mathsf P^{\mathcal O}\subseteq
\mathsf{FewP}(O(n+1))/\mathrm{poly}\ \cap\
\mathrm{coFewP}(O(n+1))/\mathrm{poly}
$$
with $n$ the **original input bit length**. One advice string serves all $n$-bit inputs and both outcomes. Exact orders, adaptive transcripts and transporters have the corresponding function guarantee, with all successful words agreeing on deterministic data. Take $u=n+2$ and use a union bound. The same gives polynomial-size lists of accepting words in the sense of a cardinality bound, without an enumeration algorithm.
4. The linear bound in item 3 can be made $(e\ln 2)n+O(1)$. Use $b=n+5$, $\lambda$ within $1/4$ of $(n+5)\ln2$ and cutoff $\lceil e\lambda\rceil+1$, rounded up with a safe constant slack. The Poisson upper tail at $j\ge e\lambda$ is at most $e^{-\lambda}(e\lambda/j)^j\le e^{-\lambda}$, by taking moment parameter $\ln(j/\lambda)$. The two tails and simulation error sum to less than $2^{-n}$. Fixed-accuracy rational bounds on the thresholds can be obtained from the series for $e$ and $\ln 2=2\sum_{i\ge0}3^{-2i-1}/(2i+1)$. This is an upper bound for this construction.

In notation where $\mathsf{FewAM}_{B,\epsilon}$ asks only for between one and $B$ words with probability $1-\epsilon$ on yes inputs and no words with probability $1-\epsilon$ on no inputs, item 2 gives $B=O(\log(1/\epsilon))$ down to inverse exponential error. It applies to arbitrary binary field size. This convention allows unbounded ambiguity on exceptional seeds. Statements about it must be distinguished from unambiguity on every seed and from membership in uniform $\mathsf{FewP}$.

## Proof

The verifier will use two independent hash tests. The first test sees only images. It rejects all false order proposals together with very high probability. It leaves exponentially many image hits to obtain exponentially small **relative** error. The second test sees full records and produces the requested law. The large intermediate count costs only its bit length.

### Hash implementation

On words of prescribed bounded length use an injective padded encoding in $\mathbf F_{2^L}$, where $L$ is a sufficiently large power of two. Evaluate a polynomial of degree less than $k$ with independent uniform coefficients. At distinct words the values are $k$-wise independent and uniform by interpolation. For a rational cutoff $p\in[0,1]$ test whether the binary output is below $\lfloor 2^L p\rfloor$. The actual probability is in $[p-2^{-L},p]$.

A uniform field construction starts with trace-one element $c=1$ over the binary field. Adjoin $v$ satisfying $v^2+v=c$. This is irreducible by the trace obstruction, and $cv$ has absolute trace one by relative trace. Repeated doubling and recursive quadratic multiplication cost polynomial time in $L$. Choose $L$ greater than all padded lengths and all logarithms of the domain sizes used below by at least $10s$ bits, where
$$
s=b+\lceil\log_2(1+\lambda)\rceil+10.
$$
Clock bounds on the computation, answers and records give polynomial upper bounds on these lengths before the hashes are chosen.

### Eliminating wrong answers

Guess a padded transcript of length at most $a$ bits with a unique encoding and at most $2^a$ possibilities. Recompute the queries from the proposed answers. For order queries use the self records of [Orders](Orders.md). For comparisons use the two-copy action and its exchange record, including the two proposed individual orders and exchange bit in the transcript. A query $i$ therefore has a point $x_i$ with group of known order $N_i$, true stabilizer order $h_i$, proposed order $M_i\mid h_i$ and a record justifying that proposal. At the true proposal exactly $D_i$ records work, where $D_i$ is the explicit formula in that chapter. Incorrect auxiliary answers cannot attain equality. A raw transporter in a comparison is part of the record and is never used to decide subsequent queries. If requested, it will be returned separately. All guesses are padded uniquely. Check divisibility into the ambient orders and the prescribed arithmetic formulas.

Put $A=2^{6s}$ and $m=a+8s$. Guess an index in $[A]$ and $m$ group elements for each query. Hash the transcript, index and tuple of images of the points under these elements. Use pairwise independence with cutoff
$$
p_1=\prod_i (M_i/N_i)^m .
$$
The first hash ignores both the records and the individual group elements. With a transcript fixed, at most
$$
A\prod_i (N_i/h_i)^m
$$
distinct inputs to this test can arise. For any wrong transcript admitting records, its first false answer requires a proper divisor. Thus the probability of even one hit is at most $A2^{-m}$. This bound also applies to a false order field that left the decision bit unchanged. All possible wrong transcripts together cost at most $2^a A2^{-m}=2^{-2s}$. There is no union over individual records.

For the unique true transcript let $C$ count distinct image hits. Its mean is in $[A-1,A]$ including rounding. Its variance is at most $A$. By Chebyshev,
$$
\Pr[|C/A-1|>2^{-s}]\le4\cdot2^{-4s}.
$$
Use a union bound with the preceding bad event. There is no conditioning of the variance calculation on absence of other hits.

### The final test and its marks

Hash the entire word independently of the first hash, with
$$
k=\lceil 32(\lambda+s+1)\rceil,\qquad
F=\prod_i D_i M_i^m,\qquad p_2=\lambda/(AF).
$$
Use each candidate's claimed full count formula for $D_i$ and reject invalid parameters. Fix any first hash outside the two bad events. Each true image hit has exactly $F$ words over it by the fiber size in each group and the independence of record choices from the images. The raw comparison transporters occur equally often, independently across the positive queries, since they were entirely free in those cosets. Thus there are $R=CF$ distinct words passed to the second filter. Its actual marginal probability $p$ satisfies
$$
\mu=Rp,\qquad |\mu-\lambda|\le\lambda 2^{-s}+2^{-10s},
\qquad Rp^2\le 2\lambda^2/A.
$$

For completeness compare the **whole selected subset** to independent selection with probability $p$. For each particular subset of size $j<k$, expand the event that precisely this subset is selected by inclusion-exclusion over the remaining words. The two Bonferroni bounds through orders $k-j-1$ and $k-j$ coincide for the two experiments term by term by $k$-wise independence. Their width is $\binom{R-j}{k-j}p^k$ (zero if $k>R$). Summing over subsets of size below $k$ costs at most $2^k\binom Rk p^k$. The probability of size at least $k$ is at most $\binom Rk p^k$ in either experiment by the $k$-th binomial moment. Hence total variation is at most
$$
(2^k+2)\mu^k/k!\le 3(2e\mu/k)^k < 2^{-2s}.
$$
This use of limited independence retains the output labels as well as the count.

Replace independent Bernoulli selections by independent Poisson counts of mean $p$ per word. The total variation cost is at most $Rp^2$, by the single-coordinate distance $p(1-e^{-p})$ and a union bound under coupling. Conditional on the new total, the words are independent uniform selections with replacement, by the multinomial formula. Replace the total mean $\mu$ by $\lambda$ at cost at most $|\mu-\lambda|$, coupling by an independent Poisson increment. Projecting to the transcript and transporter labels cannot increase the distance. These labels have the claimed law for every good first hash. Empty query lists are covered by empty products.

The sum of the two first-hash error bounds, the limited-independence error, $2\lambda^2/A$ and $\lambda 2^{-s}+2^{-10s}$ is below $2^{-b}$. Requiring the actual transporter for a positive test preserves the true law on positive inputs and rejects every negative input on every seed. This proves Theorem 2. $\square$

## One simulation for many computation paths

Pad each path of a nondeterministic computation by zeros after it stops making choices. Use a common polynomial bound $a_0$ on the number of choices and reject other paddings. Retain only paths whose simulated outcomes accept.

**Corollary 3.** $\mathsf{UP}^{\mathcal O}$ is contained in $\mathsf{FewP}(O(n+1))/\mathrm{poly}$. More generally $\mathsf{FewP}^{\mathcal O}\subseteq\mathsf{FewP}/\mathrm{poly}$. If the original computation has at most $d(n)$ accepting paths with $d$ polynomial, on a fixed input with $j$ true accepting paths the multiset of successful simulations can be made $2^{-b}$-close to **independent** Poisson counts of mean $\lambda$ on those $j$ paths and zero elsewhere, with polynomial resources. The output labels of Theorem 2 may be retained.

**Proof.** Include the padded original choices in both hash addresses. Increase $s$ in the first test to $s+a_0+\lceil\log_2(d+1)\rceil+4$, including in $m$ and $A$. Thus except with probability below $2^{-b-3}$ every choice string simultaneously has no false transcript and the stated relative concentration, by the union bound. This deals with rejecting paths as well. In the final test still use $\lambda/(AF)$ for each path with the enlarged $A$. Use independence degree $\lceil 32(d\lambda+s+1)\rceil$ and enough precision for all the addresses. The inclusion-exclusion proof on the disjoint union of the surviving words works for unequal marginal probabilities $p_i$. The sum of joint probabilities indexed by $k$-subsets is at most $(\sum_i p_i)^k/k!$, and $\sum_i p_i\le 2d\lambda$. The Bernoulli-to-Poisson and mean corrections add over the paths, with the enlarged first-stage precision absorbing $d$. The total error is below $2^{-b}$, which also covers $j=0$. Use mean $4(n+1)$ and $b=2n+8$ and bound both tails on the total, of ideal mean $4j(n+1)$. For $j>0$ the probability of no witness is at most $e^{-4(n+1)}$ plus the simulation error, and the probability above $16d(n+1)$ satisfies the same bound. Fix good advice by a union bound. $\square$

For arbitrary nondeterministic computations there is a further relative counting consequence. For any inverse-polynomial $0<\eta\le 1/2$, set the precision $b$ in Theorem 2 to $4(n+a_0+2)$ and $\lambda=\lceil 64(n+a_0+2)/\eta^2\rceil$. Apply that verifier to the deterministic computation with a fixed choice string. With probability at least $1-2^{-n}$ over a **single** string, simultaneously for every input and path, all successful words reproduce the correct answer and the number of successes is $(1\pm\eta)\lambda$. Indeed the two-sided Poisson tail is at most $2\exp(-\eta^2\lambda/3)$ by the exponential moment, and there are at most $2^{n+a_0}$ pairs. Thus an unsigned polynomial-time count with advice divided by $\lambda$ approximates any such accepting count to relative error $\eta$, including exact preservation of zero. The advice works simultaneously for every subsequent restriction on the true paths or deterministic outputs.

## Almost-everywhere oracle bounds

For a complexity class $\mathcal C$ use $\mathrm{ALMOST}\text{-}\mathcal C$ for languages belonging to $\mathcal C^R$ for almost every fair random oracle $R$ under product measure. See [Hitchcock, Sekoni and Shafei on probability-one oracle classes](https://www.eecs.uwyo.edu/~jhitchco/papers/rpcc.pdf). Here we can give an explicit exceptional-set bound and a stronger quantifier.

**Corollary 4.** For **every polynomial-time random oracle** $R$,
$$
\mathsf{UP}^{\mathcal O}\subseteq\mathsf{FewP}^{R}(O(n+1)),\qquad
\mathsf{FewP}^{\mathcal O}\subseteq\mathsf{FewP}^{R}.
$$
In particular $\mathsf P^{\mathcal O}$ lies in both $\mathrm{ALMOST}\text{-}\mathsf{FewP}$ and its complement class, with linear ambiguity. The computation on the left has only the specified isomorphism and order oracles. The simulation on the right has only $R$.

**Proof.** View the oracle as its characteristic sequence in length-lexicographic order. Polynomial-time randomness rules out any polynomial-time computable nonnegative martingale unbounded along the sequence. We use the [resource-bounded martingale convention](https://cse.buffalo.edu/~regan/papers/pdf/ReSi98.pdf#page=4). It is enough that exact dyadic martingales of this kind fail.

Increase the constant in the preceding mean and error budgets so that the probability of a string bad on **any** input of length $n$ is at most $2^{-4n}$ for $n\ge1$. For instance take $\lambda=16(n+1)$, cutoff $4d\lambda$, and precision $8(n+1)$. A seed is bad if some input has a false accepting simulation, a missing positive answer, or too many accepting words. Each seed's badness is decidable by finite enumeration in time $2^{\mathrm{poly}(n)}$. Exhausting all seeds and all inputs fits the same form of bound. Use as the seed the first required number of oracle bits at string length $L(n)$ for a strictly increasing polynomial $L$ sufficiently large that all this work takes at most $2^{L(n)}$ steps and the seed fits there. This uses a fixed nonadaptive block of oracle queries common to all inputs of length $n$.

For ordinary product measure only finitely many blocks are bad almost surely by summability. For the stronger claim start with capital one, assigning $2^{-n}$ to each $n\ge1$. At the beginning of block $n$ reserve $2^n$ times its bad probability from its allocated capital, retaining the rest as cash. During its seed bits value the reserved position at $2^n$ times the conditional bad probability given that prefix. This agrees with its initial value, is nonnegative, and averages exactly over the two next bits. Freeze after the seed. Each bad block pays $2^n$. This is a single polynomial-time martingale in the length of the oracle prefix. For reached blocks the prefix length plus one is at least $2^{L(n)}$, enough to enumerate seed completions and evaluate badness. All later allocations still sum to a geometric tail. The rational arithmetic is dyadic with polynomial bit length. Infinitely many bad blocks would force unbounded capital. Hardwire the finitely many exceptional lengths, as allowed for a fixed oracle. This proves the result without asserting that any particular efficiently constructible sequence of seeds works. $\square$
