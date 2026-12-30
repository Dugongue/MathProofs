# Which automatic functions of counts belong to the counting class?

Let $\phi : \mathbb N^d\to\mathbb N$ be fixed and $b$-automatic for a fixed $b\ge2$. A finite automaton reads synchronized digit columns of its arguments and outputs a nonnegative integer from its finite set of final values. Say that $\#\mathsf P$ is **closed under** $\phi$ if for every $d$-tuple of $\#\mathsf P$ functions the pointwise composition with $\phi$ is in $\#\mathsf P$. Equivalently it suffices to use the numbers of satisfying inputs of $d$ Boolean circuits, or the lattice-point counts of $d$ bounded H-polytopes, by the [parsimonious encoding](Halving.md).

A **uniform eventual period** in coordinate $i$ is an $m>0$ for which some $T$ satisfies

$$
\phi(z+m e_i)=\phi(z)\qquad(z_i\ge T)
$$

with all the other coordinates arbitrary. If these periods exist in every coordinate, take the least ones $m_i$ and put $M=\operatorname{lcm}_i m_i$. Write $\pi(z)$ for the periodic continuation of the tail, obtained by moving each coordinate into its periodic range by multiples of $m_i$. The period identities there make this independent of all choices. For each prime $p$, write $\mathsf{Mod}_p\mathsf P$ for the languages testing a nonzero residue of a $\#\mathsf P$ function modulo $p$.

## Classification theorem

The right column gives a necessary and sufficient condition for closure in each row.

| Form of $\phi$ | Equivalent condition |
| --- | --- |
| No uniform eventual period in some coordinate | $\mathsf{PP}=\mathsf{UP}$ |
| $M>1$, $\phi=\pi$ | $\mathsf{Mod}_p\mathsf P=\mathsf{UP}$ for every prime $p\mid M$ |
| $M>1$, $\phi\ne\pi$ | The same modular equalities and $\mathsf{NP}=\mathsf{UP}$ |
| $M=1$, nonconstant, coordinatewise nondecreasing | $\mathsf{NP}=\mathsf{UP}$ |
| $M=1$, a decrease in some coordinate | $\mathsf{NP}=\mathsf{coNP}=\mathsf{UP}$ |
| Constant | Always |

In particular **every** nonconstant, purely periodic map with power-of-two $M$ gives exactly the unrestricted lattice parity question. Values may all be strictly positive and a maximum may be attained on many residue classes. The first row even applies to comparisons of two counts, where every one-variable section can be ultimately constant. These equivalences do not assume any separation among the named classes.

The question belongs to the study of [counting properties of circuits](https://urresearch.rochester.edu/institutionalPublicationPublicView.action?institutionalItemId=421) and [closure properties of counting functions](https://urresearch.rochester.edu/fileDownloadForInstitutionalItem.action?itemFileId=7017&itemId=4661). The main ingredient for the first row is a [uniform shift theorem](Shifts.md).

## Unique certificates from bounded counts

All path and witness encodings below have fixed polynomial widths, with unused padding forced to zero. A machine witnessing membership in $\mathsf{UP}$ has one accepting path on yes instances and none on no instances. If the number of paths of a counting machine is bounded above by $k$, a fixed constant, equality to $k$ has a unique certificate whenever it holds. List $k$ distinct accepting paths in strictly increasing order. Necessarily these are all of them.

If $\phi(z)>\phi(z+e_i)$, closure implies $\mathsf{UP}=\mathsf{coUP}$. For $L\in\mathsf{UP}$ apply closure to $z+\mathbf 1_L e_i$ and certify the larger constant by the preceding test. This recognizes the complement unambiguously.

Under $\mathsf{UP}=\mathsf{coUP}$, every count bounded by a fixed constant $k$ has unique exact-value tests for all $t\le k$. Descend from $k$. For $t$ certify that no larger value holds by combining the unique negative certificates for larger equalities. Then guess $t$ sorted accepting paths. The new upper bound ensures uniqueness. Finite conjunctions use fixed certificate order. More generally, polynomially many adaptive queries with two-sided unique certificates have a unique verified transcript because the answer and certificate at each step are forced.

A bounded map without a decrease in any coordinate has uniform eventual period one in every coordinate. Indeed each upper level set is upward closed. It has finitely many minimal elements by Dickson's lemma, since an infinite sequence of distinct minimal elements would have a pair in coordinatewise nondecreasing order. To see this, successively pass to infinite nondecreasing subsequences in the finitely many coordinates, using either an infinitely repeated value or unboundedness. Thus each level is a finite union of upper orthants, and the finite collection of all their corners bounds the needed thresholds.

## When a uniform period fails

There must be a decrease somewhere, so under closure we have the exact tests just proved. Relabel the coordinate lacking a uniform period as the first one. For arbitrary $\#\mathsf P$ functions $F,G$ on input $w$, take $n$ polynomial in $|w|$ large enough that both counts are strictly below $R=2^n$ and both use at most $n$ witness bits. Apply the shift theorem to $x=F(w)-G(w)$.

For every selected test the first argument

$$
a_i+x=(a_i-R)+F(w)+(R-G(w))
$$

belongs to $\#\mathsf P$. The last term counts rejections of the $n$-bit witness predicate, including strings violating its padding requirements. The remaining arguments $y_i$ and the offset $a_i-R$ are nonnegative integers of polynomial bit length computable in polynomial time, hence are counts by the test that a guessed integer is smaller than the specified number. These are uniform constructions with the test index as an extra input. Closure and the bounded exact-value tests now allow us to verify simultaneously

$$
\phi(a_i+x,y_i)=\phi(a_i,y_i)
$$

for every $i$, with exactly one certificate when all are true. This recognizes $F=G$ unambiguously. Independently of closure, the argument gives a polynomial-time nonadaptive reduction of equality of two counts to $O(n)$ evaluations of $\phi$ on counts.

Guess the binary value of an arbitrary count in a fixed width and certify equality to that guessed value. Only the true value and its unique certificate survive. This gives $\mathsf{PP}\subseteq\mathsf{UP}$ by testing the majority threshold, while $\mathsf{UP}\subseteq\mathsf{PP}$ is immediate by a shifted majority test.

Conversely, under $\mathsf{PP}=\mathsf{UP}$ all exact count assertions admit unique certificates. For example equality $F=G$ is a $\mathsf{PP}$ test because $1-(F-G)^2$ is a difference of counts and is positive precisely at equality. A positive-difference test for two counts is a majority test by padding both to the same width, accepting on the first predicate in one branch and on the negation of the second in the other. Guess and certify the exact tuple of counts, evaluate $\phi$ deterministically, then guess an index below its value. This proves sufficiency, even for any polynomial-time map of polynomial output bit length.

## The modular part of the tail

Use the full uniform periods $m_i$. A section with other coordinates below their thresholds can require a larger period than the continuation $\pi$ does. For instance, a function can read the parity of its first argument when the second is zero and vanish everywhere else. Its continuation is constant and its first uniform period is two.

Fix $p\mid m_i$. There is a vector $z$ with $z_i$ in its tail such that

$$
\phi(z)\ne\phi\big(z+(m_i/p)e_i\big).
$$

Otherwise $m_i/p$ would be a uniform eventual period. Holding the other arguments fixed, define the nonconstant $p$-periodic word $h(t)=\phi(z+t(m_i/p)e_i)$ for $t\ge0$.

For any $\#\mathsf P$ function $F$, closure gives counts $h(F+s)$ for $0\le s<p$. The total across the $p$ tagged machines is the known constant $\sum_{s=0}^{p-1}h(s)$. Guess all the accepting paths with their tags in increasing order. There is exactly one such list. Its histogram gives the cyclic rotation of $h$ by $F$ and hence determines $F\bmod p$, since the nonconstant word of prime length has no shorter period. This yields $\mathsf{Mod}_p\mathsf P\subseteq\mathsf{UP}$. The reverse inclusion follows from the counts zero and one.

Conversely, assuming the modular equalities, every residue modulo each such $p$ has a unique certificate. Equality $F\equiv r\bmod p$ is a nonzero test on $1+(p-1)(F+p-r)^{p-1}$ by Fermat's theorem for $0\le r<p$. Hence the modular class is closed under complement, and when $M>1$ we have $\mathsf{UP}=\mathsf{coUP}$.

For fixed $j$, $\binom{F}{p^j}$ counts sorted lists of $p^j$ distinct witnesses. Its residue modulo $p$ gives the $j$th base-$p$ digit of $F$. Indeed for $F=\sum_s f_s p^s$, the identity

$$
(1+X)^F=\prod_s(1+X^{p^s})^{f_s}\pmod p
$$

gives that digit as the coefficient of $X^{p^j}$. Thus all needed residues modulo $m_i$ are uniquely certifiable by combining a constant number of digits and Chinese remaindering. They suffice for $\pi$. This proves both directions when $\phi=\pi$ and $M>1$.

## Finite thresholds and exceptional sections

If $\phi\ne\pi$, move a vector differing from its tail value into the tail one coordinate at a time. Some step changes the value. Consequently there are a vector $z$, coordinate $i$ and positive multiple $k$ of $m_i$ such that $\phi(z+kt e_i)$ is one constant at $t=0$ and a different constant for all $t\ge1$. Take $k$ large enough to reach the tail in that coordinate.

Using an arbitrary NP witness count for $t$ and certifying the larger of the two constants gives either $\mathsf{NP}\subseteq\mathsf{UP}$ or $\mathsf{coNP}\subseteq\mathsf{UP}$. The latter already gives $\mathsf{NP}=\mathsf{coNP}=\mathsf{UP}$ by complementation. In the first case any decrease gives the same collapse by the earlier argument. If $M>1$ the modular conclusion already gives complement closure.

Under $\mathsf{NP}=\mathsf{coNP}=\mathsf{UP}$ we can unambiguously test counts against each fixed threshold in both directions. Testing at least $t$ for fixed $t$ is in NP by guessing $t$ distinct witnesses. Combining small exact counts and the proved residues for the remaining coordinates determines $\phi$ even when only some arguments exceed their thresholds. Use the unique transcript and guess a final index below the value. This supplies sufficiency for exceptional sections when the modular conditions, if any, also hold.

When $M=1$, $\pi$ is constant. The nonconstant nondecreasing case only requires $\mathsf{NP}=\mathsf{UP}$. Each upper level is a finite union of upper orthants, so its preimage on counts is in NP. Use the assumed unique verifier for the entire level predicate and sum over all positive levels through the fixed maximum. The result counts exactly the required value. Constants are unconditional. This exhausts the cases.
