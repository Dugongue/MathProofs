# Hamilton cycles of critical edges in four-chromatic Cayley graphs

Call a four-chromatic graph **vertex-critical** if deleting any vertex reduces its chromatic number. An edge is **critical** if deleting that edge reduces the chromatic number.

[Skottová and Steiner, Problem 5.2](https://arxiv.org/abs/2508.08703) ask whether a six-regular vertex-critical four-chromatic graph can have no critical edge. [Recent work on six-edge cuts](https://arxiv.org/abs/2606.18462) excludes all graphs of order at most fifteen. A [computational report on circulants](https://erdosproblemaday.com/report/944) gives a bound of eighty vertices within that class. We exclude **every** circulant and more generally every Cayley graph whose connection set is closed under conjugation. We also classify the possible directions of its critical edges.

The argument uses the height-character idea of [Kruer and Kohlmeyer, Lemma 2.2](https://hexagonmath.org/pdf/2611.00772v1#page=3). Their examples for the unrestricted-degree question add selected chords to a cyclic Cayley graph. Here the key steps are a local obstruction from a cube and a choice of height increments on the edges at a deleted vertex. These let us recover a cyclic group from a graph initially allowed to come from a nonabelian group.

## 1. Statement

Let $\Gamma$ be a finite group with identity $e$. Suppose $S\subseteq\Gamma\setminus\{e\}$ is closed under inverses and conjugation. Let $G$ have vertices $\Gamma$ and edges from $g$ to $gs$ for $s\in S$. Both left and right translations preserve adjacency. Write $d=|S|$ and $n=|\Gamma|$.

**Theorem.** Suppose $d\ge5$ and $G$ is four-chromatic and vertex-critical. Then $\Gamma$ is cyclic, $n\equiv1\pmod3$, and the critical edges are a nonempty union of Hamilton cycles. More precisely, the edges $\{g,gx\}$ of a direction $x\in S$ are critical if and only if

1. $x$ generates $\Gamma$, and
2. for every $s\in S\setminus\{x,x^{-1}\}$ the unique $j\in\{1,\ldots,n-1\}$ with $s=x^j$ satisfies $j\equiv2\pmod3$.

Every proper three-coloring of $G-e$, where $e$ denotes the identity vertex, has the form $x^j\mapsto j\bmod3$ for $1\le j<n$, up to a permutation of the colors, for some such direction $x$.

For $d<5$ a critical edge already follows by coloring the graph with one vertex deleted. All three colors must occur among its neighbors, so some color occurs only once there. Giving that color to the deleted vertex creates just one monochromatic edge. The same argument works at degree five but does not give the Hamilton cycle.

## 2. A cube at the deleted vertex

Fix a proper three-coloring $f$ off $e$. All three colors occur on $S$. Group its elements into inverse pairs $\{s,s^{-1}\}$, taking a singleton when $s$ is an involution.

Suppose that $a,b,c\in S$ have three different colors and lie in distinct inverse pairs. Then $ab,ac,bc$ are nonidentity. Each product of two of these generators is adjacent to both factors, by conjugation invariance. Thus $ab,ac,bc$ have respectively the colors of $c,b,a$. The element $abc$ is adjacent to all three products, since deleting any one factor from an ordered product changes it by a conjugate of a generator. It follows that $abc=e$.

The same holds in every order. By cancellation the three elements commute. Now $c^{-1}=ab$ has the color of $c$. Replacing $c$ by $c^{-1}$ in the argument gives $abc^{-1}=e$, hence $c=c^{-1}$. The other two elements are involutions as well. Since each product of two equals the third, $\{e,a,b,c\}$ induces a complete graph. There is a vertex outside these four since $d\ge5$. Deleting it contradicts vertex-criticality.

Consequently the three colors have no system of distinct representatives among inverse pairs. There are at least three inverse pairs, and each color occurs. By Hall's theorem two colors together meet just one inverse pair. Thus, after renaming the colors, there is a noninvolution $x\in S$ with

$$
f(x)=0,\qquad f(x^{-1})=1,\qquad
f(s)=2\quad(s\in S\setminus\{x,x^{-1}\}).
$$

In particular the two edges from $e$ in these directions are critical. This already excludes the proposed six-regular example in the stated class.

## 3. Extending the height increments

Set $f(e)=2$ temporarily. On an oriented edge $u\to v$ avoiding $e$, let $w(u,v)$ be the unique integer in $\{-1,1\}$ congruent to $f(v)-f(u)$ modulo three. At the identity put

$$
w(e,x)=-2,\qquad w(e,x^{-1})=2,\qquad w(e,s)=0
\quad(s\in S\setminus\{x,x^{-1}\}),
$$

and use antisymmetry on reversed edges. Every increment still agrees with the color difference modulo three. The sum on any closed walk is divisible by three, and has the parity of its length since the number of traversals incident to $e$ is even.

**Claim.** For adjacent $u,v$ and $t\in S$, the sum around

$$
u,\ v,\ vt,\ ut,\ u
$$

is zero.

A repeated vertex gives immediate cancellation. If the four vertices are distinct and avoid $e$, the sum is even, divisible by three, and at most four in absolute value. If the square contains $e$, its two neighbors there cannot be inverses of each other. Indeed, list the two horizontal pairs as $(e,a)$ and $(r,ar)$ by reversing the horizontal direction or exchanging the two rows if needed, where $r=t$ or $t^{-1}$. If $a=r^{-1}$ then the opposite vertex $ar$ equals $e$.

Hence the two neighbors of $e$ in the square are either both of color two or one has color two and the other has color zero or one. In the former case both paths of length two joining them have increment zero. In the latter case the opposite vertex must have the third color. Going from $x$ to a neighbor of color two via that opposite vertex gives increment $2$, exactly the increment via $e$. Starting from $x^{-1}$ instead gives $-2$ on both paths. This proves the claim.

Summing the claim around a closed walk shows its total increment is unchanged by right translation by $t$, since the vertical edge contributions cancel. The graph is connected, as a component of chromatic number four would survive deletion of a vertex in another component. Therefore $S$ generates the whole group and the invariance holds under every right translation.

## 4. Averaging forces a generator

For $s\in S$ put

$$
m(s)=\frac1n\sum_{g\in\Gamma}w(g,sg).
$$

The left step $g\mapsto sg$ is an edge by conjugation invariance. Averaging over right translations replaces its increment by $m(s)$. We also have $m(s^{-1})=-m(s)$ by reversing the edges.

For any closed walk of length $\ell$ with successive left steps $s_1,\ldots,s_\ell$, translation invariance of the total increment gives

$$
\sum_{i=1}^{\ell} m(s_i)=\sum_{\text{walk}}w\ \in\ 3\mathbb Z,
\qquad
\sum_{i=1}^{\ell}m(s_i)\equiv\ell\pmod2.
$$

Thus the sum of $1/2+m(s_i)/6$ along any closed walk is integral. Fix a path from $e$ to each $g$ and sum these latter quantities modulo one to define $p(g)\in\mathbb R/\mathbb Z$. This is path independent since reversed increments are negatives modulo one. If $|m(s)|\le1$ for all $s$, every edge difference on the circle belongs to $[1/3,2/3]$ modulo one. Coloring by the three consecutive half-open thirds gives a proper three-coloring of $G$, a contradiction.

Only $x$ and $x^{-1}$ can violate the bound, since all other left steps have increments of absolute value at most one. In the average defining $m(x)$ the steps $e\to x$ and $x^{-1}\to e$ contribute $-2$ each. The other $n-2$ terms are signs. The average can exceed one in absolute value only when all these signs are $-1$.

Write $h$ for the order of $x$. On the orbit of $e$ under left multiplication by $x$, one turn has total increment $-(h+2)$. On any other orbit one turn would have increment $-h$. These cannot both be divisible by three. Thus there is only one orbit, $h=n$, and $n\equiv1\pmod3$.

Along $x,x^2,\ldots,x^{n-1}$ the colors consequently decrease by one modulo three at every step. In our naming $f(x^j)=1-j\bmod3$, so every remaining neighbor of $e$, of color two, has exponent $2\bmod3$. This proves the claimed form of each deletion coloring.

## 5. Exactly which edges are critical

If an edge is critical, left translation gives a critical edge $\{e,y\}$. In a three-coloring after removing this edge, $e$ and $y$ must agree in color. Restricting to the graph without $e$ shows $y$ has a singleton color on $S$, so $y$ is one of the pair $x,x^{-1}$ just found. Both satisfy the conditions of the theorem since $n\equiv1\pmod3$.

Conversely, suppose $y$ satisfies those conditions. Color $y^j$ by $j\bmod3$ for $1\le j<n$. A step of size $1$ or $-1$ avoiding the deleted vertex always changes color. For every other step $a\equiv2\pmod3$ the difference of exponents is $a$ or $a-n$, both nonzero modulo three. Among the identity's neighbors only $y$ has color one. Giving the identity color one shows the edge $\{e,y\}$ is critical. Left translation gives all edges in its Hamilton cycle, completing the proof. $\square$

As a consequence one can test the whole vertex-critical property in this class using residues. Assume $S$ generates $\Gamma$ and $d\ge5$. Check for a direction satisfying the two conditions and $n\equiv1\pmod3$. If it exists, every vertex deletion is three-colorable. In the resulting cyclic coordinates write $D$ for the set of exponents of $S$. The remaining requirement for vertex-criticality is precisely that **no** integer $K$ have

$$
\frac{n}{3}\le [Ka]_n\le \frac{2n}{3}\qquad(a\in D),
$$

where brackets denote least nonnegative residues. Such a $K$ would give a three-coloring by the thirds of $j\mapsto Kj/n\bmod1$. Conversely a proper three-coloring gives the ordinary sign increments on every edge. The square and averaging arguments of Sections 3 and 4 now apply without exceptional steps. They produce a function $p$ on the cyclic group whose increments depend only on the step, and $p(0)=0$. Since $1\in D$, it follows that $p(j)=Kj/n\bmod1$ for some integer $K$. The bound on the averages gives exactly the displayed inequalities.

The local cube argument and averaging both use conjugation invariance. This leaves the general six-regular question unresolved, including Cayley graphs with connection sets lacking that symmetry.
