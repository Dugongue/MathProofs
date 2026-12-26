# Two-sided parity counts and exact gaps

A language may have a counting test that gives its characteristic bit modulo every fixed integer, and another test giving it exactly after multiplication by a power of two. How much control of the **actual range** of a parity test suffices to remove that power of two?

We give a polynomial threshold for two independently specified lists of possible values. Allowing a superpolynomial list on just one side admits oracle counterexamples. The strongest counterexample below defeats every prescribed polynomial advice budget, with a separate language per budget and a single recursive oracle.

## Statements and conventions

Write $\chi$ for a characteristic function. GapP consists of differences of two accepting-path counts of polynomial-time nondeterministic machines. SPP requires $\chi$ itself to be in GapP. EP permits a count zero on negatives and a positive power of two, including one, on positives. [HalfP](https://complexityzoo.net/Complexity_Zoo%3AH) requires a full binary guessing space with acceptance probability zero on negatives and exactly one half on positives. For background see [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000(05)80024-8), [Borchert, Hemaspaandra and Rothe](https://eccc.weizmann.ac.il/report/1996/045/) and [Hemaspaandra et al. on list robustness for LWPP and WPP](https://arxiv.org/abs/1711.01250).

**Theorem 1.** Suppose $g$ is a GapP parity test, meaning $g(x)\equiv\chi(x)\pmod2$. At each length suppose there are two lists of integers, even and odd respectively, covering the values of $g$ on negatives and positives respectively. Require both lists printable in polynomial time from the unary length. If also $2^{m(n)}\chi(x)$ belongs to GapP for a polynomially bounded polynomial-time computable exponent, then $\chi\in\mathrm{GapP}$. EP supplies such a scaled test. This result also holds for GapL and for logspace-uniform signed proof-tree counts of semi-unbounded logarithmic-depth circuits, with logspace list and exponent generation. No general unambiguity theorem is needed.

There is also a function-level collapse. Let $\mathcal B$ be the class of languages with such a two-list parity test, and $\mathcal D$ the class with such a scaled test, using GapP in both. Then
$$
 \mathrm{GapP}^{\mathcal B}\cap\mathrm{GapP}^{\mathcal D}=\mathrm{GapP},
 \qquad
 \mathrm{SPP}^{\mathcal B}\cap\mathrm{SPP}^{\mathcal D}=\mathrm{SPP}.
$$
An oracle superscript permits adaptive access to a fixed member. The polynomial-time assertions hold relative to any common oracle.

**Theorem 2.** Fix a positive integer budget $r(n)$, computable in binary in polynomial time on unary input, that is not polynomially bounded. There is a recursive oracle $O$ and a language in
$$
 \mathrm{HalfP}^O\cap\mathrm{coHalfP}^O
 \cap\mathrm{ZPP}^O\cap\mathrm{EQP}^O
 \cap\bigcap_{k\ge2}\mathrm{Mod}_k\mathrm P^O
$$
outside $\mathrm{SPP}^O$. It has **two** counting tests. Each gives $\chi$ modulo every fixed $k$ at all sufficiently large lengths. The first has the single value one on positives and at most $r(n)$ prescribed values on negatives. The second has the single value zero on negatives and at most $r(n)$ prescribed values on positives. Both longer lists are elementary arithmetic progressions indexed in polynomial time. They belong to different tests.

For $r(n)=2^{n^2}$ the same failure holds against exact gap machines given $n-1$ arbitrary advice bits. More generally for each fixed positive integer $c$ we can use $r(n)=2^{n^{c+2}}$ and defeat $n^c$ advice bits. One recursive oracle works simultaneously for all these $c$, with different languages. No separation from the union over polynomial advice bounds is claimed. Nor does an oracle separation imply an ordinary one.

## Proof of Theorem 1

Let $E,Y$ be the even and odd lists. Empty products equal one. Define
$$
 N(z)=\prod_{a\in E}(z-a),\quad D=\prod_{y\in Y}N(y),\quad
 H=D-\prod_{y\in Y}(N(y)-N(g)).
$$
Every factor of $D$ is odd. On a negative input $N(g)=0$ and on a positive input one factor of the subtracted product vanishes. Thus $H=D\chi$. For a power-of-two acceptance count $u$ on positives and zero on negatives, with all attainable positive powers in $T=\{1,2,\ldots,2^b\}\cap\{2^j:j\ge0\}$, use
$$
 F=\prod_{t\in T}t-\prod_{t\in T}(t-u)=2^{b(b+1)/2}\chi .
$$
Here $b$ is a polynomial path-bit bound. With any $F=2^m\chi$ an exact recovery identity is
$$
 \chi=H\sum_{j=0}^{m-1}(1-D)^j+
          F\left(\frac{1-D}{2}\right)^m .
$$
The sum is zero if $m=0$. To implement the only division, write $D=\prod_i d_i$ using all odd differences $y-a$ and use
$$
 (1-D)/2=\sum_i ((1-d_i)/2)\prod_{j<i} d_j.
$$
The halved differences use only signed integer addition, subtraction and a shift on supplied constants. No division of an unknown counting function occurs.


All expressions have a fixed number of nested polynomial sums and products. A logspace signed counting machine guesses a summand or runs successive factors multiplying signs, keeping a fixed number of logarithmic counters. Polynomial-bit constants are implemented by guessing a binary word and comparing it with the magnitude one bit at a time, recomputing constant bits by rescanning the generator. Thus the argument works with GapL, the difference of two polynomial-time logspace path counts. For the circuit version use arithmetic addition for unbounded OR and binary multiplication for AND, with literal or constant leaves. The value counts proof trees. Keep positive and negative channels for signed values, multiplying by the usual four cross products and two sums. Balanced multiplication of polynomial lists has logarithmic depth. Constants are sums of selected powers of two produced by balanced products of twos. The indices and wiring of these operations are generated in logarithmic space. This gives the asserted signed proof-tree version without assuming that arbitrary circuit counts can be simulated in GapL.

For the oracle statements, fix a polynomial upper bound on query lengths. In the first simulation merge the even lists and merge the odd lists through that bound, yielding the same odd $D$ on all queries. In the second use a common maximum exponent, multiplying each scaled answer by the appropriate power of two. For scale $S$ and weighted oracle answer $S\chi$, guess the reply and use that expression for yes and $S-S\chi$ for no. The path weight of each bad transcript sums to zero. Pad unused query slots with weight $S$. For $q$ slots this produces the original function multiplied by $S^q$. Signed counts allow multiplication by running branches sequentially and summing over all guesses. Consequently a function in both oracle classes has an odd multiple and a power-of-two multiple in GapP. The same recovery identity works for any integer-valued function. Apply the result to characteristic functions for SPP. The reverse inclusions ignore the oracle.

## Proof of Theorem 2

At each input $x$ of length $n$ use four disjoint blocks of oracle bits. Put $h=n^2+2$ in the no-advice case, and $h=n^{c+2}+2$ for the specified advice construction. Set $M=2^h$. The first two blocks $X^+,X^-$ each have $2M$ positions with the last permanently zero. Choose an independent truth bit $b_x$ for each input. If $b_x=1$, allow any $M$ marks in $X^+$ and none in $X^-$. If $b_x=0$, reverse the roles. Membership is $b_x=1$.

Call the remaining blocks $U,V$, allowing Hamming weights as follows, with $K=(n+2)!$.

| Truth bit | Weight of $U$ | Weight of $V$ |
| --- | --- | --- |
| 0 | $Kt-1$, $1\le t\le r(n)$ | 0 |
| 1 | 0 | $Kt$, $0\le t<r(n)$ |

Each permitted weight permits every placement. Use power-of-two block capacities at least $Kr(n)$ with polynomial-length indices. All formats include the input itself and a tag. The two tests are the counts $1+|U|$ and $|V|$. They have the stated ranges and are computable by counting paths via an index guess and, for the first, one extra accepting path. The factorial makes either count congruent to $b_x$ for every fixed modulus at all large lengths. Finitely many small lengths can be hardwired for each modulus. In fact the language is low for each $\mathrm{Mod}_k\mathrm P^O$ with $k$ fixed. Guess replies to its queries, weighting by the indicator modulo $k$ or its complement as above. Replace negative weights by $k-1$ copies, preserving every outer count modulo $k$.

The two $X$ blocks give the half-acceptance promises directly. Repeatedly sample both until finding a mark for zero-error expected polynomial time. A uniform quantum superposition of the indices with phase given by the $X^+$ bit, followed by Hadamards, has amplitude one at zero for the empty block and zero for the half-full block. This gives the exact quantum upper bound.

### Why advice cannot supply the missing division

Challenge a clocked signed oracle machine at a fresh length, with at most $B$ possible advice strings. Use $B=1$ without advice. With advice of length at most $a$ one can take $B=2^{a+1}-1$. Write $d(n)$ for its polynomial clock at the stated lengths. Choose $n$ so that
$$
 B d(n)<\min(r(n),M),\qquad B<2^{2^n}.
$$
There are arbitrarily large such lengths by the hypotheses in each case. Fix the oracle outside the fresh blocks at all accessible positions. At each input $x$ of this length and advice $w$, the gap $P_{x,w}$ is an integer multilinear polynomial in the fresh bits of degree at most $d(n)$. Sum signed branch contributions multiplied by the queried bits or their complements along each transcript, reducing powers of Boolean variables.

Evaluate these polynomials formally at all fresh bits zero. Choose a truth vector $(b_x)$ different from every vector $(P_{x,w}(0)\bmod 2)_x$. For each $w$ pick one coordinate $x_w$ of disagreement. Consider the polynomial
$$
 R=\prod_w(P_{x_w,w}-b_{x_w})
$$
reduced to multilinear form. Its degree is at most $Bd(n)$ and its constant term is odd. If every allowed realization with the chosen truth vector admitted some correct advice, $R$ would vanish on all such realizations, even if the successful advice changed with the realization.


First fix all but one varying $U$ or $V$ block. Average $R$ over assignments of weight $z$ on this block of size $N$. The result is a rational polynomial in $z$ of degree at most $Bd(n)$ because a squarefree monomial involving $j$ bits of this block contributes the factor $\binom{z}{j}/\binom{N}{j}$. It vanishes at $r(n)$ distinct weights, hence also at zero. At zero the average is an actual evaluation. Repeating for each varying block shows that $R$ vanishes with **all** $U,V$ bits zero and the allowed $X$ blocks untouched.

Now sum this purported zero over all choices of the $M$ marks from the $2M-1$ available positions in each active $X$ block. The slice size $\binom{2M-1}{M}$ is odd. A monomial using $0<j<M$ bits in one active block sums to an even number there, by
$$
 \binom{2M-1-j}{M-j}\binom{2M-1}{j}
 =\binom{2M-1}{M}\binom{M}{j}.
$$
Indeed over the field of two elements $(1+z)^M=1+z^M$ and $(1+z)^{2M-1}$ has all coefficients one. Every surviving nonconstant monomial has such a block. The constant term therefore makes the full sum odd, a contradiction. Some realization defeats all advice at once.

### Effectiveness and scope

Enumerate clocked signed machines. At each stage choose a length beyond all frozen addresses, fill other accessible blocks by the default truth zero and first allowed placements, and find a violating realization by finite exhaustive choice. Freeze all blocks through an increasing cutoff covering the queries and the chosen data. For precision when block sizes vary, freeze whole inputs through the cutoff on input length, since addresses include the input verbatim. This defines a recursive oracle. For the simultaneous construction give each $c$ its own address prefix containing $c$ in unary. Enumerate pairs of exponents and clocks. Freeze whole blocks with $c+n$ through the cutoff at each stage, using the current exponent when choosing fresh data. Each fixed exponent still gives polynomial query lengths.

This yields, in particular, a recursive oracle with
$$
 \mathrm{SPP}^O\subsetneq
 \mathrm{LWPP}^O\cap\bigcap_{k\ge2}\mathrm{Mod}_k\mathrm P^O .
$$
Here LWPP permits an exact nonzero polynomial-time length-dependent multiplier on the characteristic function in GapP. The inclusion follows from multiplier one and reduction of signed counts modulo $k$, while the witness has multiplier $M$. Thus knowing every fixed congruence, even alongside a dyadic exact scale, need not recover a unit gap relative to an oracle.

These are informal arguments. The resource-specific statements concern the stated models only, and no claim of priority is made.
