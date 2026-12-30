# Two conditions for unambiguous lattice parity

Let $A$ be the assertion that the language of bounded H-polytopes $P=\{w : Mw\le b\}$ with an odd number of points in $\mathbb Z^N$ belongs to $\mathsf{UP}$. Here the data are integers in binary and the dimension is part of the input.

**Theorem.** The following are equivalent.

1. $A$.
2. $\mathsf{UP}=\oplus\mathsf P$.
3. Both $\mathsf{SPP}=\mathsf{UP}$ and closure of $\#\mathsf P$ under $t\mapsto\lfloor t/2\rfloor$.
4. Both $\mathsf{SPP}=\mathsf{UP}$ and closure of $\mathsf{GapP}$ under $t\mapsto\lfloor t/2\rfloor$ on signed integers.

The third condition separates two issues. Ordinary counting must allow a rounded division. Also every Boolean function that is a difference of counts must itself be a count. Neither property is assumed proved here.

## Conventions and the geometric reduction

A $\#\mathsf P$ function counts the accepting witnesses of a polynomial-time predicate on a fixed polynomial width depending on input length. Unique encodings and forced padding give the equivalent accepting-path definition. Boolean-valued counts are precisely characteristic functions of $\mathsf{UP}$ languages. The class $\oplus\mathsf P$ tests oddness of a count. Differences of counts form $\mathsf{GapP}$, and $\mathsf{SPP}$ consists of the languages with Boolean characteristic function in $\mathsf{GapP}$. Therefore

$$
\mathsf{UP}\subseteq\mathsf{SPP}\subseteq\oplus\mathsf P.
$$

For the second inclusion, subtraction modulo two is addition.

The lattice count extended by zero on invalid or unbounded inputs belongs to $\#\mathsf P$. Check feasibility and boundedness by rational linear programming. For a nonempty bounded polytope, each coordinate attains its extrema at vertices. A vertex is determined by independent tight rows even for a lower-dimensional polytope, since otherwise a small line segment along their common kernel would pass through it. Cramer's rule bounds each coordinate in absolute value by $N!H^N$ with $H$ the maximum of 1 and the absolute input entries. Thus all integer points have polynomial bit length and can be guessed in unique encodings. Dimension zero can be checked directly.

Conversely a Boolean witness circuit gives a bounded polytope with one variable per input or gate, each in $[0,1]$. An AND gate uses $z\le x$, $z\le y$, $z\ge x+y-1$, and a NOT gate uses $z=1-x$. Require output one, writing equations as pairs of inequalities. Every accepting input has exactly one integer extension and there are no others. Any polynomial-time witness predicate can be compiled into such a circuit with the instance fixed. This proves a parsimonious reduction for counts, and hence the first equivalence.

## Halving

Assume item 2. Since parity is closed under complement by adding one accepting path, both signs of every parity test have unique certificates. For a count $F$, guess a valid witness $v$ and certify that the number of valid witnesses at most $v$ in lexicographic order is even. This prefix count belongs to $\#\mathsf P$. Exactly one accepting path survives at each even rank, giving $\lfloor F/2\rfloor$. This proves item 3.

For a signed count $F-G$, the needed identity is

$$
\left\lfloor\frac{F-G}{2}\right\rfloor
=
\left\lfloor\frac F2\right\rfloor-\left\lfloor\frac G2\right\rfloor
-\mathbf 1_{\{F\ \mathrm{even},\ G\ \mathrm{odd}\}} .
$$

The indicator has a unique certificate by item 2. This proves item 4 independently.

Either halving condition implies that for every nonnegative count $F$ the bit

$$
F-2\left\lfloor F/2\right\rfloor
$$

is in $\mathsf{GapP}$. Thus $\oplus\mathsf P=\mathsf{SPP}$, and the other hypothesis gives item 2. The difference argument for ordinary counts is due to [Ogiwara and Hemachandra, Theorem 3.12 of the technical report](https://urresearch.rochester.edu/fileDownloadForInstitutionalItem.action?itemFileId=7017&itemId=4661#page=20). For the signed version see [Thierauf, Toda and Watanabe, Corollary 4.2, crediting Gupta](https://image.informatik.htw-aalen.de/~thierauf/Papers/GapP.pdf). The theorem here does not infer unambiguous acceptance from the gap identity alone.

## Uniform dyadic division

In item 3 one can replace the single halving condition by simultaneous closure under quotients and remainders for every polynomial-time computable $D(x)=2^{k(x)}$ bounded by a polynomial in the input length. The key is to avoid an input-dependent number of successive applications of a closure assumption.

Under item 2, bit $j<k$ of any count $F$ has unique signed certificates. Indeed $\binom{F}{2^j}$ counts sorted lists of distinct witnesses of polynomial length. Its parity equals bit $j$ by expanding $(1+X)^F$ modulo two as the product of $1+X^{2^i}$ over set bits $i$ of $F$. Hence there is a unique certified value of $r=F\bmod D$. Count indices below $r$ for the remainder. For the quotient count exactly the valid witnesses whose one-based rank is divisible by $D$, testing the low bits of their prefix counts in the same way. This also covers $D=1$.

More generally, for nonnegative polynomial-time coefficients $c(x,r),d(x,r)$ of polynomial bit length the function

$$
c(x,r)\left\lfloor F(x)/D(x)\right\rfloor+d(x,r)
$$

is a count under item 2. Certify $r$ once and use disjoint sums and products of counts. In particular this suffices for arbitrary bounded dyadic residue rules, whose converse for each fixed nonconstant pure period is proved in the [classification theorem](Classification.md).
