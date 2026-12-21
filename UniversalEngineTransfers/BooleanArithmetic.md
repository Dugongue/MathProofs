# Real arithmetic from tests on at most three bits

Every site sees a probability law on a single bit and must choose a bit of positive probability using only that law. A test specifies a Boolean predicate $C$ of two or three distinct sites and one forbidden output pattern. If the expectation of $C$ under the independent input laws is at most $1/2$, the output bits must avoid that pattern.

**Theorem.** Existence of simultaneous deterministic rules is complete for the existential theory of the reals, even when tests occur only in the complementary pairs below. It also holds if the input test is changed to expectation strictly below $1/2$.

In the following table a capital letter denotes a bit. $B$ can be a bit or a negated bit. The forbidden patterns are given in the coordinates of the displayed literals, so a negated input flips its coordinate in those patterns.

| Predicate $C$ | Tuple order | Forbidden for $C$ | Forbidden for $1-C$ |
|---|---|---|---|
| $(1-U)Z$ | $U,Z$ | $0,1$ | $1,0$ |
| $(1-AB)Z$ | $A,B,Z$ | $0,0,1$ | $1,1,0$ |

For each use of a row include the test with predicate $C$ and the test with its complement. The first input of the second row is always unnegated.

## Why a pair of tests imposes an equation

Use the finite criterion in [Endpoint.md](Endpoint.md). Each site has one unknown full-face center probability of the bit one. The singleton-face centers are fixed. For membership in the existential theory of the reals, encode the chosen center bits by variables constrained to zero or one. There are at most eight face combinations per test. All conditions are polynomial equalities or inequalities and finite Boolean combinations of them, of polynomial total size.

Write lower-case letters for the probabilities of the displayed literals at the full centers. On full faces the two weak inequalities for a complementary pair force exactly

$$
(1-u)z=1/2\quad\text{or}\quad (1-ab)z=1/2.
$$

Conversely, suppose all these equations hold, every underlying site probability is positive, and every last argument $z$ is strictly above $1/2$. Then the full centers with output bit one simultaneously certify both threshold conventions.

Indeed for $C$, passing to any singleton faces containing the forbidden labels means changing a factor argument $u,a,b$ to zero or $z$ to one. These changes cannot lower $C$. In the complementary test the corresponding changes cannot raise $C$. This checks all weak comparisons. If the forbidden pattern for $C$ is actually selected, the first underlying bit is zero. It must therefore be on its zero singleton face, giving expectation at least $z>1/2$. If the forbidden pattern for $1-C$ is selected, the last bit is on its zero singleton face, giving expectation one for $1-C$. This verifies the strict comparisons too, even for a negated middle input and when some site probability equals one.

## Product and equality

Use a fresh site $z$ for the two equations

$$
(1-u)z=1/2,\qquad (1-ab)z=1/2.
$$

These force $u=ab$. Conversely they realize any $0<u=ab<1/2$ by $z=1/(2(1-u))$, which lies strictly between $1/2$ and one. To impose equality of two scalar sites $u,v$ use $(1-u)z=(1-v)z=1/2$ with a common fresh last site. We use copies only for positive quantities below one half.

A sum $x+y=s$ of positive quantities with $s<1/2$ can be imposed by two products

$$
x=sq,\qquad y=s(1-q)
$$

using a fresh $q$. These identities always imply the sum, and any such positive sum gives $0<q=x/s<1$. The second product uses the permitted negated middle input. Even when the two summands are the same site the two products use separate fresh last sites.

## A nonzero scale with no extra constants

Use three fresh sites $z_1,z_2,z_3$ and the equations

$$
(1-h)z_i=1/2\quad(1\le i\le3),\qquad
(1-z_1(1-z_2))z_3=1/2.
$$

Every real solution in the probability box has $z_1=z_2=z_3=z=1/(2(1-h))$ and $h=z(1-z)$. Thus $0<h<1/4$. Indeed $h=0$ would force $z=1/2$ and then $h=1/4$, while equality $h=1/4$ would require $z=1/2$ and hence $h=0$. Existence follows by the intermediate value theorem applied to $z(1-z)-h$ on $0\le h\le1/4$ with $z=1/(2(1-h))$. At a solution $1/2<z<1$.

## Reduction

Take [ETR-INV of Abrahamsen, Adamaszek and Miltzow](https://arxiv.org/pdf/1704.06969#page=7), whose input consists of equations $X=1$, $X+Y=Z$ and $XY=1$ with all variables in $[1/2,2]$. Represent $X$ by $x=hX$. Impose

$$
l+l=h,\qquad h+h=u,\qquad d=h^2.
$$

For the square use a distinct equal copy of $h$. The three quantities are positive and below one half. For each variable impose $l=xv$ and $x=uw$ with fresh $v,w$. Since all probabilities lie in $[0,1]$, these imply $l\le x\le u$ and therefore $1/2\le x/h\le2$. Conversely every value in this interval supplies positive $v,w\le1$.

Translate the three input equation types into

$$
x=h,\qquad x+y=z,\qquad xy=d,
$$

respectively. All required product outputs in a satisfying assignment are positive and below one half. Distinctness of sites within a predicate is ensured by fresh auxiliary sites and the equality construction whenever a repeated small input is needed. There are only constantly many sites and tests per equation.

Any feasible rules give full-center equations and hence an input solution by division by $h$. Every input solution gives probabilities satisfying the sufficient conditions above and therefore gives rules even for the non-strict input convention. This completes both reductions. In comparison, [BinarySites.md](BinarySites.md) gives witnesses whose individual coordinates have degree at most two and membership in NP when each test has at most two Boolean sites.
