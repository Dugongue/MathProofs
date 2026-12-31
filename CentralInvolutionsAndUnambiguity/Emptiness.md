# The empty side and the cost of a universal verifier

The near-half comparison of [Bias](Bias.md) is universal for promised SPP. For recovering a maximum, it suffices to consider an incidence test at the edge of the range. This chapter distinguishes a test required only on specific score rows from a uniform test on all circuits.

## One or two missed kernels

Given a Boolean predicate $P$ with $m$ input bits and the promise of zero or one satisfying word, take all words $(b,w)$ and mark the output of

$$
      (\neg b\wedge [w=0^m])\ \vee\ (b\wedge P(w)).
$$

Add a forced-zero bit to the input of $P$ if needed so $m\ge1$. Use the tautological final output construction of [Kernels](Kernels.md) and retain this mark $h$. Every input contributes one kernel. Exactly $1+\#P_{\rm sat}$ kernels miss $h$, where $\#P_{\rm sat}$ denotes the number of satisfying words. Thus $h$ is a nontrivial central involution distinct from $z_*$. The extra fixed word avoids a zero mark on empty instances.

**Proposition 1.** On the promise of one or two misses, with one explicit missed kernel given, existence of a second missed kernel is promise-UP-complete. The problem of having only the displayed miss is promise-coUP-complete.

The second kernel if present has a unique least tuple. Compare it with the least tuple of the given one and check that it misses the mark. The displayed miss in the construction comes from the known fixed word and can be supplied in polynomial time. Applying this construction to any polynomial-time predicate on padded unique witnesses proves both hardness claims. The case of arbitrary malformed inputs outside the promise imposes no requirement.

**Proposition 2.** For an always occupied score presentation with a unique highest word, it suffices to have one uniform polynomial-time witness predicate for the following restricted test. On the groups of native rows strictly above the winning score it must have exactly one witness for only the displayed miss. On the group of the winning row it must have none. Its behavior at lower rows is arbitrary, even on empty lower rows.

Guess the score and a valid native word, then attach a proof for every strictly higher row in fixed order. Lower guesses necessarily include the winning row among their tests and so cannot pass. Higher guesses lack native words. The correct guess has exactly one successful extension. This is total FUP recovery of the whole maximum, with no adaptive oracle. It gives both decision polarities for GI and for the assumed tensor presentations. It is enough to prove the stated condition on this family. The following consequences concern the universal version only.

## If one verifier handles all promise instances

A universal positive unambiguous verifier for only the displayed miss is equivalent to promise-UP equalling promise-coUP by Proposition 1. Here is a quantitative consequence. A seed is a binary string of independent uniform bits used to choose a deterministic verifier. We count witnesses after fixing the seed.

**Theorem 3.** Under that equality, for each fixed language in the polynomial hierarchy and each error parameter $a\ge1$ in unary there are polynomial-time seeded verifiers for both polarities. On any input $x$, with probability at least $1-2^{-a}$ over a shared seed, their witness counts are exactly $[x\in L]$ and $[x\notin L]$. On a bad seed no path bounds are required. The seed and witness lengths are polynomial in $|x|+a$.

**Proof.** Use the [Valiant–Vazirani isolation idea](https://www.sciencedirect.com/science/article/pii/0304397586901350). For a circuit on $m$ bits with $N>0$ solutions there is a $k\in\{1,\ldots,m+1\}$ with $1/4\le N2^{-k}\le1/2$. For each such length choose a random affine binary hash to $k$ bits. Distinct inputs have pairwise independent uniform images, since a random linear functional has unbiased value on their nonzero difference and the independent constant makes either image uniform. The expected number of solutions hashing to zero at the chosen length is $\mu=N2^{-k}$ and the expected number of ordered distinct pairs is at most $\mu^2$. Thus the probability of a singleton is at least $\mu-\mu^2\ge 3/16$. Use all lengths in each independent trial. A linear number of trials in $a+1$ suffices to miss every singleton with probability at most $2^{-a}$.

For fixed seeds require an emptiness proof for every restricted circuit, using the promise-coUP equality on unique satisfiability. If the circuit is unsatisfiable, all proofs exist uniquely. If the circuit is satisfiable and at least one restriction has one solution, that test has no accepting path and kills the whole tuple. Other restrictions may violate the promise, which does not affect this conclusion. Thus with the required probability the resulting negative verifier has count exactly zero or one as desired. Apply the same promise emptiness procedure to its witness circuit to obtain the positive verifier, on the same good seeds. Gate variables, when used as witnesses, are uniquely forced.

Proceed by induction on the fixed number of quantifier blocks. Complements exchange the two predicates. For $\exists y\,R(x,y)$ with $l$ bits in $y$, take the lower-level predicates with error at most $2^{-a-l-1}$, sharing their seed across all $y$. With failure probability at most $2^{-a-1}$ the positive predicate is correct for every $y$. Apply the preceding circuit procedure with independent seed and error at most $2^{-a-1}$ to the circuit guessing $y$ and its positive lower-level witness. The union bound proves the induction. All seeds are padded to fixed lengths for their formats. Polynomial size follows at each fixed depth. $\square$

**Corollary 4.** Under the same universal hypothesis,

$$
 \mathsf{PH}\subseteq\mathsf{AM}\cap\mathsf{coAM},\qquad
 \mathsf{PH/poly}=\mathsf{UP/poly}=\mathsf{coUP/poly}.
$$

Also, for a fixed polynomial-time nondeterministic machine with a PH oracle, its exact accepting-path count has a seeded representation as $\nu(W_x)$ correct simultaneously for every input of length $n$ with probability $1-2^{-a}$ or greater. In particular $\#\mathsf P^{\mathsf{PH}}/\mathrm{poly}=\#\mathsf P/\mathrm{poly}$, with advice available to the counting machine.

For the first assertion Arthur supplies the seed and Merlin supplies a witness, taking $a=2$. For advice choose a seed good for all inputs of a length by increasing $a$ beyond that length. Original advice can be treated as padded input before applying this argument. For the counting assertion let $p(n)$ bound every query length. Choose seeds for each length through $p(n)$ at error $2^{-a-p(n)-2}$. There are fewer than $2^{p(n)+1}$ possible query strings. With the required probability every query answer admits exactly one correct proof and no incorrect one. Guess the queried answers and their proofs in order. The first wrong answer kills a path and each true path survives once, even with adaptive calls. Encode the resulting accepting-witness predicate using [Kernels](Kernels.md), with forced zeros for unused nondeterministic choices. Fixing good seeds as advice proves the last equality.

The restricted test of Proposition 2 need not handle the isolation circuits in this proof. These hierarchy consequences do not follow just from placing the three isomorphism problems in both unambiguous classes.

