# Two Euler products for the square-lattice connective constant

Each factor below is specified by a finite cyclic string of ordinary compass words. All coefficients are nonnegative rationals. The two expansions give a rational error certificate for each truncation. Both functions have the circle of evaluation as a natural boundary.

This is a proposed mathematical proof for review. The evaluation is an infinite product. It gives neither an algebraic identification of the constant nor an improvement to numerical records. Its relationship to conventional walk enumeration is made explicit below.

## The formula

Use the alphabet of the four unit steps in the plane. A word draws a walk starting at zero. Call it **simple** if all its vertices are distinct, including the initial one. Call it a **bridge** if it is simple and its horizontal coordinates satisfy

$$
0 < x_j \le x_n \qquad (1\le j\le n).
$$

Fix a word length $n\ge2$ and a cut $1\le i<n$. Test the whole word and separately test whether **both** pieces pass, each from its own origin. Form two types of necklaces of $k\ge1$ words of length $n$.

* For type $B$, every word fails the two-piece bridge test and at least one word is a bridge.
* For type $C$, every word fails the whole-word simplicity test and at least one word has two simple pieces.

Only take primitive necklaces. Rotations act on the $k$ words, with no reversal or rotation of letters inside a word. Primitive means the orbit has size $k$. Retain the cut and length as part of the label.

For $X=B,C$, put

$$
F_X(z)=\prod_{P\text{ of type }X}
 (1-z^{n(P)k(P)})^{-w_{n(P)}},
\qquad w_n=\frac{2}{(n-1)n(n+1)} .
$$

Use the binomial expansion at zero. Equivalently, for degree $m$ sum over multisets of necklaces of total letter count $m$. A necklace occurring $h$ times contributes the factor $\prod_{j=0}^{h-1}(w_n+j)/(j+1)$ to the multiset weight.

**Theorem.** The connective constant $\mu$ of the nearest-neighbor square lattice has the exact values

$$
\boxed{\displaystyle \mu=F_B(1/4)=\frac{4}{F_C(1/4)}.}
$$

Both series converge absolutely on the closed disk of radius $1/4$. If $B_m,C_m$ are their partial sums at $1/4$ through degree $m$, then

$$
 B_m\le\mu\le 4/C_m,\qquad
 0\le\mu-B_m\le (4-B_m C_m)/C_m\longrightarrow0 .
$$

Thus even the stopping test for a desired absolute accuracy uses only rational arithmetic. At degree two the bridge words contributing are east-north and east-south. The four reversals contribute to the simple-walk product. Hence $B_2=1+1/24$ and $C_2=1+1/12$.

## Counting cycles

At each cut let $U$ be the set of words subject to the universal failure condition and $V$ the subset also missing the required success. Write $u=|U|$, $v=|V|$. For $k$ ordered words, $u^k-v^k$ strings satisfy the two conditions. Every such string is a repetition of a unique primitive cycle up to choice of starting point, and a cycle of period $d$ dividing $k$ contributes exactly $d$ strings. Consequently the log contribution of this cut is

$$
 w_n\sum_{k\ge1}\frac{u^k-v^k}{k}z^{nk}
 =w_n\log\frac{1-vz^n}{1-uz^n}.
$$

Write $b_n,c_n$ for the bridge and simple counts. Concatenating bridges gives a bridge, since the new vertices lie strictly to the right of the first walk. Splitting a simple walk gives simple pieces. Thus the ordered pairs $(4^n-u,4^n-v)$ are

$$
 (b_i b_{n-i},b_n)\quad\text{and}\quad(c_n,c_i c_{n-i})
$$

respectively. All entries are positive. Evaluation of a fixed cut at $1/4$ is therefore valid and gives $w_n$ times the logarithm of the second entry divided by the first.

## The averaging identity

For any sequence $a_j$ put $M_N(a)=2\sum_{j=1}^N a_j/[N(N+1)]$. Direct subtraction gives

$$
 M_n(a)-M_{n-1}(a)=w_n\sum_{i=1}^{n-1}(a_n-a_i-a_{n-i}).
$$

If $a_j/j\to L$, then $M_N(a)\to L$ by weighted averaging. Summing the cut contributions through word length $N$ gives precisely

$$
 M_N(\log b),\qquad \log 4-M_N(\log c)
$$

for the two logarithms, since $b_1=1$ and $c_1=4$. We recall below why both growth rates coincide. This proves the evaluations. Nonnegative log coefficients allow every regrouping, and majorization at the positive endpoint gives absolute convergence of the products and power series on the closed disk. The partial-sum bounds now follow directly.

## Unfolding and an explicit bound

Here is the classical Hammersley–Welsh argument in the conventions used here. Supermultiplicativity of $b_n$ and submultiplicativity of $c_n$ give limits for their $n$th roots by Fekete's lemma. Let $h_j$ count simple walks with all horizontal coordinates after the start strictly positive, with $h_0=b_0=1$.

Split such a walk at the last maximum of its horizontal coordinate, then at the last minimum of the remaining part, continuing to alternate until the endpoint. The horizontal spans of the pieces are positive and strictly decreasing. Indeed after each last extreme the path is strictly away from it, and the first lower extreme at the origin is also strict. Reflect the horizontal increments of the westward pieces. The resulting pieces are bridges, so they concatenate to a bridge of length $j$. Given the ordered spans, each cut can be recovered as the last visit to the corresponding cumulative horizontal level. The sum of the spans is at most $j$. The number of possible lists is at most

$$
 e^{tj}\prod_{s\ge1}(1+e^{-ts})\le \exp(tj+1/t)
$$

for $t>0$, by weighting lists by their total span and using $e^t-1\ge t$. Thus $h_j\le e^{2\sqrt j} b_j$.

Split an arbitrary simple walk at its first leftmost vertex at time $i$. Its reversed prefix has strictly positive horizontal displacement after the start. Its suffix has nonnegative displacement, so prepending one east step gives a strictly positive walk. These records with $i$ determine the original walk up to translation. Consequently

$$
 c_n\le \sum_{i=0}^n h_i h_{n-i+1}
 \le (n+1)e^{4\sqrt{n+1}} b_{n+1}.
$$

This proves equality of the growth rates. It also bounds the log ratio between the two enclosures obtained by including **all periods** through word length $N$. Indeed $M_N(\log c)-M_N(\log b)$ is at most

$$
 \frac{2}{N(N+1)}
 \left[N\log(N+1)+4N\sqrt{N+1}+(N+1)\log4\right],
$$

by telescoping the shifted bridge counts. This word-length cutoff differs from the total-degree cutoff in the theorem.

## Natural boundaries

Although both values are finite, neither function continues analytically through any arc of its circle. Write $z=r\zeta/4$ with $\zeta$ a root of unity, $0<r<1$, and put $p=1-u/4^n$, $q=1-v/4^n$. A cut contributes to $z F_X'(z)/F_X(z)$ the term

$$
 w_n n\frac{(q-p)(r\zeta)^n}
 {(1-(1-p)(r\zeta)^n)(1-(1-q)(r\zeta)^n)} .
$$

Differentiation is inside the disk. For $\zeta^n\ne1$ the denominators are bounded away from zero uniformly, as the phases belong to a finite set excluding one. Also $q\le (4/3)^2(3/4)^n$ since a simple walk cannot reverse immediately. These terms have bounded total absolute value.

For $\zeta^n=1$ all terms are nonnegative and tend individually to $w_n n(q-p)/(pq)$. Take just $i=1$. For type $C$, $q-p=(4c_{n-1}-c_n)/4^n\ge c_{n-1}/4^n$. For type $B$ it is $(b_n-b_{n-1})/4^n\ge 2 b_{n-2}/4^n$ for $n\ge3$. Indeed prefixing a bridge of length $n-1$ by east gives words beginning east-east, and prefixing one of length $n-2$ by east-north or east-south gives disjoint additional bridges. In both cases $p$ and $q$ have $n$th roots tending to $\mu/4$, and the lower bounds on $q-p$ have the same root limit. Thus the limiting terms grow exponentially since $\mu\le3$. Finite subsums force the real part of the logarithmic derivative above to diverge radially. The products have nonzero continuous boundary values by absolute convergence of their logarithms. Analytic continuation is therefore impossible at each such point, and these points are dense.

## Context

The bridge comparison goes back to J. M. Hammersley and D. J. A. Welsh, *Further results on the rate of convergence to the connective constant of the hypercubical lattice* (1962). See also [Lectures on self-avoiding walks](https://www.claymath.org/library/proceedings/cmip015c.pdf) for background. Concatenation probabilities are used in [N. Clisby's simulation lectures](https://clisby.net/research/publications/clisby_simulation_spa2013.pdf). The two products here use every cut and encode the two opposite failures by primitive cycles. Summing out their periods recovers weighted averages of the usual finite counts, so direct necklace enumeration need not be efficient.
