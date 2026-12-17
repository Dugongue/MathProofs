# Opposite answers in isomorphic arithmetic substructures

Research note, December 2026. This develops the simultaneous missing-witness argument. **P versus NP remains unresolved.** The results below are mathematical deductions from published lower bounds and sparse-set theorems. No priority claim is intended.

## 1. The question in finite terms

Fix a binary NP-complete language $K$ under polynomial-time many-one reductions. One example is the set of canonically encoded pairs of natural numbers $(\beta,\nu)$ satisfying

$$\exists x,z\le\nu\quad x^2+\beta z=\nu.$$

We use the NP-completeness statement in [1, Theorem 3.23(2)]. Malformed strings count as negative. A positive string is a member of $K$ and a negative string is a nonmember.

Call the output of a polynomial-time function $F$ a color. Its range is polynomial if at length $n$ there are at most $(n+2)^d$ distinct outputs for some fixed $d$. The outputs themselves may be long. A color class is mixed if it contains both signs at that length.

**Theorem 1.** P differs from NP if and only if the following statement holds. For every fixed finite list of uniform polynomial-time colorings with polynomial ranges and every integer $r\ge 1$, at arbitrarily large lengths $n$ there is one joint color containing more than $n^r$ distinct positive strings and more than $n^r$ distinct negative strings.

**Proof.** The joint output still has polynomial range. Suppose at all sufficiently large lengths every joint class has at most $n^r$ strings on its smaller side. Assign each attained color its majority sign, breaking ties arbitrarily. Use a set $S$ with two disjoint tags.

* Include the first tag followed by $1^n0$ and the joint color precisely for colors with positive majority.
* Include the second tag followed by an input string precisely when it disagrees with its color's assigned sign.

The first part is sparse since the unary length prefix bounds $n$ by the query length and there are polynomially many colors at each $n$. The second part is sparse by the assumed bound times the number of colors, absorbing finitely many small lengths. The XOR of these two membership bits gives $K$. Composing with a reduction to $K$ yields a polynomial-time two-query truth-table reduction from SAT to a sparse set. The Ogiwara–Watanabe theorem [2] implies P = NP. No computation of the majorities is needed. Conversely if P = NP the membership bit itself separates every class. This proves the theorem.

The proof also permits a fixed finite list of arbitrary sparse exceptional sets to be avoided on both sides, by increasing $r$. For just one pair without exceptional sets the first tag alone and Mahaney's theorem [3] suffice.

**A finite obstruction to a proposed proof.** No fixed length can be required to work for all standard tests. Even one prescribed pair is separated by a hardwired singleton. The order of the quantifiers above is essential. Likewise, a polynomial range bound for the joint vector cannot be inferred from separate polynomial bounds on a growing list.

## 2. Enlarging the arithmetic hull while preserving the pair

Work in the standard natural numbers with binary strings coded by prepending a one. Use full first-order arithmetic with named functions for all standard uniform polynomial-time functions (FP). Also name the usual arithmetic coding operations needed to talk about finite sequences. A term hull below uses only FP functions. Standard statements about lengths, functions and computations transfer to elementary extensions.

**Theorem 2.** Assuming separation, a single elementary extension contains a nonstandard length $n$, integers $B,L$ and an internally finite array of $L$ positive and $L$ negative strings, all distinct of length $n$, such that for every standard positive integer $k$,

$$n^k<B,\qquad B^k<L,\qquad B^k<2^n.$$

Put $p=2^B$. For any array entry $a$, write

$$D_a=\operatorname{Hull}_{FP}(a,p),\qquad I=\bigcup_{k\ge1\text{ standard}}[0,B^k].$$

The following hold simultaneously.

1. Every two $D_a,D_b$ are isomorphic by matching terms, taking $a$ to $b$ and fixing $p$. This map fixes every member of $D_a\cap I$ pointwise.
2. For each positive $a$, even $D_a^+=\operatorname{Hull}_{FP}(a,p,I)$ contains no successful tuple for **any** standard FP verifier sound for $K$. Sound means that acceptance of any tuple in the standard model implies membership. No witness translation is required.
3. $D_a^+$ and the hull obtained by adjoining a standard polynomial-bit-bounded witness for $a$ have precisely $I$ as their set of binary lengths. They agree with the ambient structure on sharply bounded FP formulas with parameters in the respective hull. Here a standard polynomial-bit-bounded witness means an ambient witness of length bounded by a fixed standard polynomial. The smaller hull is cofinal in the larger one. For the quadratic example they disagree about the displayed bounded equation.
4. The isomorphism in part 1 cannot extend to the enlarged hulls while fixing $I$ pointwise and taking distinct entries to one another.

Conversely, even part 1 for one opposite pair implies separation, since an FP decision bit would be preserved.

**Proof of simultaneous agreement.** Impose the displayed bounds, the array requirements, and for each standard FP term $t$ and integer $j\ge1$ impose constancy across the array of

$$\min(t(a,p),B^j+1).$$

Here terms have natural values. Include the elementary diagram of the standard structure. For a finite fragment choose a fixed standard $c$ larger than all required lower exponents on $B$ and put $B=n^c$. Generating $p$ now costs only polynomial time. Each capped term is an FP coloring with polynomial range, even when its uncapped output is large. Choose $L=n^r$ with $r$ large enough for all required inequalities on $L$. Theorem 1 supplies arbitrarily large standard lengths realizing this whole fragment. Compactness proves the assertion. For any fixed finite list of sparse sets, one can additionally require avoidance as in Theorem 1, using named predicates. Compactness then allows avoidance of every standard sparse set in that expanded language.

Equality of two terms is itself an FP bit, so equality patterns agree and the term map is well-defined, bijective and respects every FP operation. If a value belongs to $I$, some standard cap leaves it unchanged, proving the pointwise assertion. In particular even the indices computed from one input and the padding agree across the array.

**Proof of omission after adjoining indices.** Fix a standard sound verifier $V$, a tuple of terms $t$ and a standard $j$. The truth value of

$$\exists \bar u\le B^j\quad V(a,t(a,p,\bar u))=1$$

is an FP bit on $(a,p)$, since $B$ is recoverable from the length of $p$ and the number of coordinates is fixed. Define this test on arbitrary strings by using their lengths for the bound. The bit agrees across the array. It vanishes at every negative entry by transfer of soundness, hence also at every positive entry. Every tuple from $D_a^+$ is covered by some such test. This is a separate assertion for each standard verifier, with no internal truth predicate. This proves part 2. The same argument works for sound tests of nonmembership on the negative entries.

**Proof of length and cofinality assertions.** All terms on the enlarged generators, even with a polynomial-bit-bounded solution added, have lengths in $I$ by polynomial output growth. Conversely for $i\le B^j$ the smaller enlarged hull can form a string of length $i$ from $i,p$ with a fixed polynomial output cap, using zero for length zero under the natural-number convention. For any element in the larger hull a strictly larger power of two is therefore already available in the smaller hull. Quantifiers bounded by lengths of FP terms range over identical intervals, giving sharply bounded absoluteness by induction on formulas. The quadratic witnesses are bounded by $\nu$, so adjoining them changes the truth of the solution statement. Finally distinct equal-length strings differ at some index below $n$. Bit extraction is FP, so fixing every such index would force the strings to be identical. This proves part 4.

**Why the two enlargements differ.** Agreement on each individually computed index is compatible with distinct strings. Agreement at every ambient index is impossible. Omission survives the enlargement because one can aggregate over indices before comparing the two entries. This distinguishes a valid use of bounded quantification from a false extension of the isomorphism.

**Scope of the padding.** $B$ exceeds every fixed polynomial in $n$ inside the model. The construction gives no lower bound for a prescribed standard superpolynomial padding schedule. Each finite fragment was realized with a different fixed exponent.

## 3. An unconditional opposite pair for SAT

Here we use SAT itself and the random-access machine models of [4,5]. Transferring the bounds to a different encoding requires an efficient reduction respecting both time and space. NP-completeness alone is insufficient.

**Theorem 3.** In one elementary extension there are equal-length inputs $a,b$ with SAT true on $a$ and false on $b$ that agree on every standard Boolean test in the following class. The test takes deterministic time $O(n^c)$ for some fixed $c<\sqrt 2$, subpolynomial space, and may use its own fixed nonuniform advice sequence of length $n^{o(1)}$. The input length $n$ is nonstandard. The tests may be arbitrary within these bounds and need not be sound. Use a separate predicate for each test with its advice fixed.

**Proof.** Take any fixed finite family. If at every sufficiently large length no opposite pair agreed, each vector of test bits at a given length would determine the label. Its constant-size truth table can be supplied as additional advice for that length. Concatenate the advice strings with length delimiters. Evaluation of the fixed list and table uses subpolynomial space and advice, and time below $n^{c'}$ for some $\max(1,c)<c'<\sqrt 2$, taking $c$ to be the largest exponent. Finite exceptions can be hardwired. This contradicts Tourlakis's nonuniform SAT lower bound [4]. Apply compactness with the elementary diagram and all standard lower bounds on $n$.

Only fixed advice sequences are quantified externally here. Demanding agreement for every internal advice string of logarithmic length would allow a differing bit index. Instead one can demand absence of successful advice, as follows.

**Corollary 3.1.** Let a sound SAT test on $(x,u)$ run in time $n^{c+o(1)}$ and subpolynomial space, with $c\ge1$. For each fixed rational $\delta\ge0$ with $c+\delta<\sqrt 2$, all integers $u\le n^\delta$ fail on the same positive $a$ of Theorem 3. Soundness must hold for all parameters. Indeed the disjunction over these indices is a test in Theorem 3 and is false on $b$. One may substitute any fixed tuple of candidate functions provided the combined resource bound holds. This permits near-linear tests and exponents $\delta$ arbitrarily close to $\sqrt 2-1$ from below.

**A genuine restricted term hull.** Use string functions with output length at most $n^{1+o(1)}$ whose length and indexed output bits can be computed in $n^{o(1)}$ time and space on random-access inputs of total length $n$. Use uniform functions here, with the length and query bounds uniform over all valid arguments. Take indexed queries out of range to return zero. This class is closed under fixed composition by answering queries to inner strings on demand. Testing equality of two terms takes at most $n^{1+o(1)}$ time and subpolynomial space by scanning. Consequently the two generated hulls are isomorphic by the term map. They also agree on relations from Theorem 3 evaluated on terms when the composed test meets its bounds. For nonuniform tests on inputs of varying lengths the latter qualification matters, since the required advice may depend on a term's length.

For a standard CNF representation with logarithmic-width variable indices and a streaming syntax check, a candidate assignment in the positive hull could be checked by scanning the clauses and querying its bits in $n^{1+o(1)}$ time and subpolynomial space. The substituted test is sound and must fail. For an arithmetic description, sum over clauses the product of the false-literal indicators in that clause. Each product is a bit and the sum is zero exactly for a satisfying assignment. This is a family of arithmetic checks with growing input, not the fixed quadratic equation of Section 1.

## 4. A larger exponent for one-sided omission

**Theorem 4.** Put $\lambda=2\cos(\pi/7)\approx1.8019377$. In an elementary extension a single positive SAT input defeats every standard uniform sound test with deterministic random-access time $O(n^c)$ for some $c<\lambda$ and subpolynomial space. This input need not be the one from Theorem 3.

**Proof.** If finitely many such tests covered all but finitely many positive inputs, their disjunction with the finite exceptions hardwired would decide SAT. The space remains subpolynomial, and one can choose a strict intermediate exponent between the maximum time exponent (or 1 if larger) and $\lambda$. This contradicts Williams [5, Theorem 1.2]. Apply compactness.

In particular one may include all uniform assignment generators answering a bit query in time $n^{\gamma+o(1)}$ with subpolynomial space for any fixed $\gamma<\lambda-1$. Under the same encoding convention the standard indexed clause scan uses at most $n^{1+o(1)}$ queries. More generally for sound uniform streamed checks of time $n^{c+o(1)}$, enumerating $n^{\delta+o(1)}$ candidate indices is permitted when $c+\delta<\lambda$ with subpolynomial working space throughout. The enumeration is part of the single substituted test. Arbitrary advice sequences are excluded from this argument.

## 5. What remains

The restricted proofs separate two obstacles. Opposite pairs require ruling out arbitrary length-dependent decoding of a finite vector. One-sided omission only rules out a finite cover by sound tests. At full polynomial time the sparse-set theorem bridges these conditions for NP-complete languages, even with polynomially many colors and polynomially many minority exceptions per color.

The unresolved step can be stated without models. For each uniform FP map with polynomially many outputs per length, show that some output at some length occurs on both a positive and a negative input of the quadratic language. This suffices by the first-tag argument. A counterexample to that statement would imply equality. No argument above establishes the statement for unrestricted FP. In particular, taking a union over the exponents allowed by a fixed time-space lower bound does not remove its ceiling or its space restriction.

## References

1. [NP = D with polynomial witnesses, arXiv:2612.01309v1](https://arxiv.org/abs/2612.01309v1), Theorems 3.23 and 4.19.
2. M. Ogiwara and O. Watanabe, [Polynomial-Time Bounded Truth-Table Reducibility of NP Sets to Sparse Sets](https://doi.org/10.1137/0220030), SIAM Journal on Computing, 1991.
3. J. A. Grochow, [NP-hard sets are not sparse unless P = NP](https://arxiv.org/abs/1610.05825), exposition of Mahaney's theorem.
4. I. Tourlakis, [Time-Space Lower Bounds for SAT on Uniform and Non-Uniform Machines](https://doi.org/10.1109/CCC.2000.856732), CCC 2000. See also [Time–Space Tradeoffs for SAT on Nonuniform Machines](https://doi.org/10.1006/jcss.2001.1767), JCSS 2001.
5. R. Williams, [Time-space tradeoffs for counting NP solutions modulo integers](https://people.csail.mit.edu/rrw/mod-lbs-journal-final.pdf), Theorem 1.2.
