# Every observation retaining the convex hull in two lattice directions

Start with finite subsets of $\mathbb Z^d$, including the empty set. The operations are union $\vee$ and Minkowski addition $+$. Fix a semiring congruence on these sets with decidable equivalence on finite representatives. Work with its classes and named constants. Assume

$$
A\sim B \quad\Longrightarrow\quad \operatorname{conv}A=\operatorname{conv}B.
$$

Write $A\preceq B$ for $A\vee B=B$ in the quotient. Actual containment suffices, and quotient containment implies convex-hull containment. The converse need not hold.

**Theorem.** For $d\ge2$ every such quotient has computably enumerable complete existential equations. Positive quantified conjunctions with $k$ alternating blocks ending existentially attain the matching arithmetical levels. Unrestricted prefixes have the degree of true arithmetic. For the quotient retaining exactly the convex hull the sharp threshold is dimension two. Dimension one has decidable first-order theory.

This includes lattice polytopes under convex hull of union and Minkowski sum, and all intermediate congruences up to exact supports. Signed lattice coordinates matter in the proof. For the connection with piecewise linear tropical functions see [Berenstein, Fomin and Zelevinsky, Remark 2.8.2](https://pages.uoregon.edu/arkadiy/bfz.pdf#page=72).

## Points, segments and incidence

Use $[x]$ for a singleton class. The equation $X+Y=[0]$ cuts out precisely opposite points, since nonempty Minkowski summands of a point must be points. Thus point addition and negation are available, and all assertions about points use these inverse witnesses.

For a nonzero primitive vector $v$ and a point $y$, require

$$
[0]\vee[y]\preceq P,\qquad P\preceq[0]\vee(P+[v]),\qquad
P+[v]\preceq P\vee[y+v].
$$

Then $y=nv$ for some natural $n$, and the convex hull of $P$ is the segment from zero to $y$. Conversely the full discrete progression to $nv$ satisfies the equations before taking any quotient.

Indeed for a real linear functional $f$ write $h$ for its maximum on $P$. For $f(v)<0$ the middle test forces $h=0$, so $f(y)\le0$. Varying $f$ puts $y$ on the nonnegative ray through $v$. Primitivity makes the multiplier integral. For $f(v)>0$ the last test gives $h\le f(y)$, hence equality. Continuity fills the remaining directions. These maxima determine the convex hull. Equivalently, a point outside a closed segment can be strictly separated from it.

## Computing a product by one variable direction

Represent $n$ by $n e_1$ on the first coordinate ray. To transfer a value to the second ray require $n e_1+m e_2$ to lie on the ray through $e_1+e_2$, forcing $n=m$. All such ray requirements are the equations just proved. Now impose

$$
y e_1+z e_2\ \text{on the ray through}\ e_1+x e_2.
$$

The direction is always primitive. The first coordinate fixes the multiplier to $y$, so the second gives $z=xy$. Conversely the full progression works. Addition is immediate. This realizes arithmetic even if the observation identifies every support with the vertices of its convex hull.

## A decoder for arbitrary moves

For a class $U$, decode the largest first coordinate of $U\vee[0]$. To express this with a conjunction, take an unknown natural $n$ on the first ray and construct a box

$$
B=[0,n]e_1+\sum_{j=2}^d[-b_j,b_j]e_j
$$

using the progression witnesses above. Here the displayed intervals describe convex hulls. Each can be realized by all the lattice points, using sums of opposite directed segments for the symmetric factors. Require $U\vee[0]$ below the **enlarged** box $B+[-a,0]e_1$. Also require a point below $U\vee[0]$ whose first coordinate is $n$. Express this point as $n e_1$ plus a difference of two nonnegative axis points for each other coordinate.

Convex containment proves that every witness reads the exact maximum. Conversely choose a maximizing point of a representative and sufficiently large full discrete boxes. These give actual containments. All naturals occur, so the move decoder works for either player. The hierarchy proof follows by compiling the recursive terminal relation with DPRM and placing all additional witnesses in the final existential block. Effective finite representatives give the reverse arithmetic bounds.

## Finite lists of prices

For a fixed finite family of rational linear functionals, retain just the vector of maxima, distinguishing the empty support. This defines a congruence since union takes componentwise maxima and Minkowski addition adds the vectors on nonempty inputs. The entire first-order theory is decidable. Clear denominators. A nonempty proposed vector is realizable exactly when each maximum is attained by a lattice point satisfying all the upper bounds. Choose one such point per direction. This is a Presburger condition, as are the operations and the empty flag. For an empty list only the flag is needed.

In dimension one the directions $1,-1$ already describe the full convex hull. In dimension two no fixed finite list gives the same complexity as all directions together. For example, under the exact hull observation all lattice points on an edge except the endpoints can disappear, yet the direction of that edge implements multiplication.

## An extension to several retained alternatives

For each of finitely many rational directions keep its largest $k$ distinct values, or all if fewer, with $k$ fixed. This is again a congruence. A discarded scalar summand is dominated by $k$ distinct better sums after fixing the other summand. Repeating in the other input proves correctness of truncation. Realizability is again Presburger. Select a witness lattice point for every listed value in every direction. In each direction a witness projection must be listed or, if the list is full, strictly below its smallest entry. Conversely the finite collection of these witnesses realizes exactly the lists. Treat the empty set separately. This proves first-order decidability even with multiple alternatives per price.

These are support functions of exponent sets. Flattening ranks of coefficient tensors are a different observation. [The tensor classification](Tensor.md) illustrates why a cut rank alone can miss the ability to express union.