# A sharp threshold for predicting answers from other answers

A peer query asks for the true label of any **other** input of the same length. A deterministic predictor can choose such queries adaptively, reuse popular inputs without limit, and finally abstain or predict a sign. Its excess at length $n$ is the number correct minus the number wrong, summed over all targets. A prediction counts even when the decision to speak depends on the responses.

**Theorem.** Fix an integer $d\ge3$. Let $g(n)$ be any positive integer function tending to infinity, bounded by $n$ for $n\ge1$, computable on unary input in polynomial time and quadratic space. For each choice of block size below there is a language $A$ in deterministic space $O(n^d)$, PSPACE-complete by parallel parity queries, with the following properties. Put
$$
 t=\max(2,\lfloor(\log_2\log_2\max(g(n),4))/10\rfloor).
$$
The block size is either a fixed integer $b\ge2$ or $b=t$.

* Every uniform deterministic $o(n^d)$-space predictor making at most $b-2$ peer queries has absolute excess at most $g(n)$ for all sufficiently large $n$. The bound holds simultaneously for every advice string of length at most $t$ for each fixed program, charging its space and query bounds on all transcripts or truncating invalid branches.
* A uniform $O(n)$-space predictor with $b-1$ peer queries is correct without abstaining on all but a vanishing fraction of the targets, abstaining on the rest. For variable $b$ the predictor needs only to be given $b$ or to compute it, costing at most quadratic space.
* At input length $m$ the completeness reduction uses $b(2m)$ queries of length $2m$ for large $m$.

Thus for $b=t$ even every fixed number of adaptive queries gives at most an arbitrarily slowly growing absolute excess. A fixed cutoff already distinguishes two adjacent query budgets. The theorem concerns prediction with space limits. It gives no lower bound on unrestricted polynomial time.

## Balancing sums with arbitrarily popular variables

Here is the finite principle. Let $R$ integer polynomials on signs be written as lists of nonconstant squarefree monomials with integer weights of absolute value at most $W$. Degree is at most $h$. Assume that for every subset $S$ of variables, the number of listed terms across all rows supported entirely in $S$, counting repetitions, is at most $D|S|$. There is a signing on which every sum has absolute value at most
$$
 B(2B+1)^R,\qquad B=2hDW
$$
for integer parameters. No maximum incidence bound is required.

Start with all variables active. Peel off simultaneously all variables incident with at most $2hD$ terms in the active induced lists. At least half qualify by summing incidences. Repeat on the remainder. Within each layer color its variables so that no term active at the start of the layer meets two vertices of the same color in that layer. The conflict graph there has degree at most $2h^2D$.

Process layers in reverse peeling order, colors in increasing order within a layer. Assign every term to its last variable. This is well-defined even before breaking ties within colors, since the term was still active when its earliest peeled layer was removed. Each variable owns at most $2hD$ terms. On reaching one color, substitute the earlier signs in the terms owned there. Each variable now has an integer coefficient vector in $[-B,B]^R$, independent of signs in that color. In lexicographic order within the color, alternate the signs used for each vector, **continuing its alternation across all colors and layers**. Each vector contributes at most one signed copy to the total. Summing over vectors proves the bound.

## An encoding with a missing coordinate

Use signs and the universal language $U$ of deterministic bounded-space acceptance with a unary work bound. Use a fixed binary tape alphabet and fixed tape count. Configuration counting gives a linear-space decider, and supplying a fixed polynomial-space program and a polynomial unary bound proves PSPACE-completeness.

Partition the $2^n$ positions, in numerical order, into complete blocks of size $b$ and at most $b-1$ leftover positions. If $n=2m$ reserve the first $2^m$ complete blocks for the $m$-bit strings in order. Prescribe their block products to be the signs of $U$ on those strings. All other complete blocks have prescribed product $+1$. Ignore small lengths without sufficient room. The reserved fraction is at most $b2^{-m}$. On an unreserved complete block the product of the other $b-1$ signs is the correct prediction. This proves the upper query assertion and gives the completeness reduction.

Give each complete block $b-1$ free signs. Its last sign equals their product times the prescribed label. Leftovers are free. Every nonempty proper subproduct within a block is, up to a known factor, a nonempty monomial on free signs.

## Why the lists are sparse

Take as rows all programs of description length at most $t$ paired with all advice strings of length at most $t$, giving $R\le 2^{2t+2}$. Use a fixed deterministic work-tape model. Truncate at $n^d$ work bits and by a configuration clock per query interval, counting the input, advice, program, work tapes and query interface. Use an $n$-bit query buffer. Replace failures, self-queries or attempts to exceed the query cap by abstention. Repeated queries can be answered from the transcript. These conventions preserve every actual run of an eligible halting predictor eventually.

For target $x$ multiply the prediction in $\{0,\pm1\}$ by its true sign. Expand each nonabstaining leaf into a sum by writing a test for sign $\sigma$ on $y$ as $(1+\sigma A(y))/2$. Use distinct queried positions on each path. Multiply the row by $2^{b-2}$ to clear denominators. Every term includes its target, has weight of magnitude at most $W=2^b$, and contains at most $b-1$ distinct positions. There are at most $4^b$ terms per target per row. Substitute the block encoding and cancel even powers. The resulting monomial has degree at most $h=b^2$ and still contains a free variable from the target block, because the original term cannot contain the entire block. A leftover target remains present.

Consequently all terms supported in $S$ come from targets in at most $|S|$ blocks or leftover singletons. There are at most $b|S|$ such targets. Take $D=Rb4^b$ in the finite principle. This is where unlimited reuse of the same query by different targets is allowed. Since $b\le t$ eventually,
$$
 \log_2\!\left(B(2B+1)^R\right)=O(t\,2^{2t})=o(\log_2 g(n)).
$$
The excess bound follows even before undoing the common scaling.

## Space needed to compute one sign

We detail the uniformity since existential signings alone would not give the theorem. All list entries can be regenerated by scanning a program, advice, target, path and expansion subset. A single shared simulator using $O(n^d)$ space returns a term or an empty slot. It never requests a constructed sign. Its query answers come from the path. The remaining operations use scans with polynomially bounded descriptions of their loop indices, without storing any global table.

There are at most $n+2$ peeling layers. Membership at a given round is evaluated by scanning terms, checking their vertices recursively at the preceding round, and counting only up to the cutoff. The stack has depth $O(n)$. For coloring within a layer begin with distinct $n$-bit names. At each vertex list, for every neighbor, the first differing bit position in the old colors and the vertex's own bit there. Sort, remove duplicates and pad to the degree cap $\Delta=2h^2D$. Adjacent lists differ since a vertex cannot list the opposite of its own bit at the distinguishing position. For old length $l$ this yields at most $\max(1,\Delta)(\lceil\log_2(l+2)\rceil+1)$ bits. Repeat until length at most $C(\Delta+1)^2$ for a sufficiently large absolute $C$, above which each step at least halves the length. Recursive recomputation uses $O(\log(n+2))$ rounds, with neighbor scans calling the peeling routine. Since $\Delta=2^{O(t)}$, the number of colors is $2^{2^{O(t)}}$. More precisely $\Delta=O(t^5 2^{4t})$, so $C(\Delta+1)^2=o(\log_2 n)$ and the color count is $n^{o(1)}$.

To determine a variable's sign, first find its vector by regenerating its owned terms and requesting earlier signs. Then count modulo two the preceding variables with that same vector by regenerating their vectors. Even a preceding variable in the same color needs signs only from strictly earlier layer-color classes. Thus the sign recursion has depth at most $n^{1+o(1)}$. Per frame, names, scan indices, one term, color lists and coefficient vectors require $n^{1+o(1)}$ bits. The layer and color routines can be called as subroutines on top of this stack and never call sign evaluation themselves. The interpreter is used only at the bottom of scans, with no suspended interpreter. Hence $n^{2+o(1)}+O(n^d)$ space suffices. Recover the requested position by the block rule. This completes the proof.

## A sufficient simulation criterion

Fix the variable budget above. For integer $k\ge2$ let $a(k)$ be the infimum of rational exponents $a\ge1$ such that every deterministic $O(n^k)$-time language admits an $O(n^a)$-space predictor with at most $t-2$ adaptive peer queries and at most $t$ advice bits achieving absolute excess greater than $g(n)$ infinitely often. Eligibility requires the resource bounds on every transcript. Full simulation always suffices.

If $U$ is decidable in time $O(n^c)$ for rational $c\ge1$, put $d=\lfloor k/c\rfloor$ for large $k$. Supplying a fixed program and a unary space cap shows that the constructed language belongs to deterministic time $O(n^{dc})$. Every exponent below $d$ fails on it. Thus $a(k)\ge\lfloor k/c\rfloor$. In particular
$$
 \liminf_{k\to\infty} a(k)/k=0
 \quad\Longrightarrow\quad \mathsf P\ne\mathsf{PSPACE}.
$$
The criterion permits errors, adaptive access to other answers, and arbitrary concentration of incoming queries. The existence of the requisite simulations remains open here.

For the related earlier coloring method see [bounded-incidence local tests](../HigherTensorInteractions/LocalScores.md). The new step is to preserve a nonempty part of the target block under substitution and charge terms by induced subsets, then continue sign alternation across peeling layers.

For comparison see [Buhrman, Fortnow, van Melkebeek and Torenvliet on autoreducibility](https://ir.cwi.nl/pub/1211/1211D.pdf). Here the query lengths, counts, space and success measure are specified together.
