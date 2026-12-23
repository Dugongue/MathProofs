# Repeated sums of two cubes in translates and return sets

For $A\subseteq\mathbb Z$ put $A_h=\{n\ge1:h+n\in A\}$. Fix positive integers $k,J,L$ and $\epsilon>0$. Call a shift $h$ good if there are at least $J$ distinct integers, each represented by $k$ unordered pairs of roots from $A_h$ as a sum of two cubes. For each represented integer we require all $2k$ roots to be distinct, greater than $L$, and to have largest-to-smallest ratio less than $1+\epsilon$.

**Theorem.** For every positive integer $r$,

$$
d^*\{a\in A:a-r\text{ is not good}\}=0,
$$

where $d^*$ denotes upper Banach density, the limsup of maximal interval proportions as the interval length tends to infinity. No density hypothesis on $A$ is required. In particular if every interval of length $R$ meets $A$, the bad shifts have upper Banach density zero, by taking the union over $1\le r\le R$ and translating the exceptional sets back.

For a stationary random subset of the integers, almost surely **every** shift with a nonempty positive tail is good for all finite $k,J,L$ and all $\epsilon>0$ simultaneously. Thus a stationary process almost surely cannot have a nonempty positive tail whose cubes are Sidon. Independence and mixing are unnecessary.

These conclusions concern translates or stationary laws. The question of a particular unshifted positive-density set in [Erdős problem 1206](https://www.erdosproblems.com/1206) remains separate.

## Polynomials with a common value at zero

We need $2k$ distinct polynomials $Q_i$ with integer coefficients and $Q_i(0)=1$, grouped into pairs with a common polynomial cube sum. We arrange positive leading coefficients of the same degree and ratio less than $1+\epsilon$. For background on the underlying rational functions see Reznick and Rouse [1].

Over $\mathbb Q(t)$ consider the smooth cubic

$$
X^3+Y^3=(1+(1+t)^3)Z^3
$$

with flex origin $O=[1:-1:0]$. Negation interchanges the two affine coordinates, since the line through a point and its swap passes through $O$. The point $P=(1,1+t)$ specializes at zero to a nonidentity point of order two. Generically $2P\ne O$. It has infinite order because it reduces to the identity at this smooth fiber. Indeed in a formal parameter at the identity its nonzero series has positive order in $t$, and multiplication by a positive integer $m$ multiplies the leading coefficient by $m$ since the linear term of the formal multiplication law is $m$ times the parameter. This cannot kill the series in characteristic zero.

Consequently the points $P,3P,\ldots,(2k-1)P$ are distinct even up to sign. Their coordinates are regular at zero and all specialize to one by smooth good reduction. No two coordinates coincide as rational functions. Equality of first coordinates forces equality of second coordinates since cubing is injective in $\mathbb Q(t)$, and swapping handles the other cases. Equal coordinates within a pair would give a point of order two.

Multiply all coordinates by a common polynomial denominator normalized to have constant term one. Replace $t$ by $Dv$ with a positive integer $D$ divisible by every coefficient denominator of the resulting polynomials. We obtain integral polynomials $F_i(v)$ with constant one and identical pair sums of cubes. Choose $e\ge1$ at least their maximum degree and set

$$
Q_i(u)=(1+Cu)^e F_i\left(\frac{u}{1+Cu}\right).
$$

This preserves the identities, distinctness and constant terms. For a large positive integer $C$, the coefficients of $u^e$ are $C^eF_i(1/C)$, positive with ratio less than $1+\epsilon$. The common sum $S(u)$ thus has degree $3e$ and positive leading coefficient.

## Shifts

For every sufficiently large positive integer $u$, each list $rQ_i(ju)$, $1\le i\le 2k$, has the required size, positivity, separation and ratio for $1\le j\le J$. Indeed distinct polynomials agree at only finitely many inputs. The sums $r^3 S(ju)$ are distinct as $j$ varies since $S$ is eventually strictly increasing.

Suppose the exceptional set in the theorem had positive upper Banach density. Apply the polynomial Szemerédi theorem [2] to this very set, including the zero polynomial and all the polynomials

$$
r(Q_i(jB n)-1),\qquad 1\le i\le 2k,\quad 1\le j\le J,
$$

with $B$ beyond the preceding threshold. They vanish at zero. We may use the positive-parameter version, or replace $n$ by $n^2$ and use any nonzero integer parameter. This gives an exceptional $a$ with all the corresponding translates also in $A$. For $h=a-r$, subtracting $h$ puts precisely the displayed lists of roots into $A_h$, a contradiction.

## Stationary sets

For fixed parameters and $r$, the exceptional set is a measurable translation-equivariant function of $A$. Under a shift-invariant probability law its expected fraction in $[1,N]$ equals the probability that zero is exceptional. By the theorem these fractions converge pointwise to zero, so dominated convergence makes this probability zero. Take the countable union over integer sites, all positive integer parameters and positive rational $\epsilon$. Almost surely any $h$ with $h+r\in A$ for some $r\ge1$ has the asserted property. This measure argument is important because a countable union of deterministic sets of zero upper Banach density need not have zero density.

## References

1. B. Reznick and J. Rouse, [On the sums of two cubes](https://arxiv.org/abs/1012.5801).
2. V. Bergelson and A. Leibman, [Polynomial extensions of van der Waerden’s and Szemerédi’s theorems](https://www.cs.umd.edu/~gasarch/TOPICS/vdw/BergLeib.pdf), J. Amer. Math. Soc. 9 (1996), 725–753.
