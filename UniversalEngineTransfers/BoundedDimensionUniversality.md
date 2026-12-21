# Exact universality in each bounded dimension on a single smooth cubic

Fix an infinite field $k$ finitely generated over its prime field and an integer $d\ge2$.

**Theorem.** There is a smooth cubic hypersurface $Y/k$ such that its entire scheme $F$ of largest planes is a disjoint union of copies of $\mathbb P^d_k$ and every projective $k$-scheme $X$ of dimension at most $d$ is isomorphic to
$$
 \left\{(U_v)_{v\in V(G)}\in F^{V(G)}:
       \dim(U_v\cap U_w)=f+1\quad(vw\in E(G))\right\}
$$
for a finite connected simple graph $G$ of bounded degree. The bound depends only on $Y$ and the construction. Here $f$ is the vector dimension of the common intersection of all largest geometric planes. The exact intersection relation is closed on $F^2$ and uses its determinantal rank-stratum structure. There are no named planes.

This is an isomorphism on the entire solution scheme, allowing nilpotents and arbitrary field extensions. No open restriction, quotient, or auxiliary factor is required. The dimension $d$ of $F$ cannot be lowered, as witnessed by $X=\mathbb P^d$. A nonconstant morphism from $\mathbb P^d$ to a projective scheme pulls an ample bundle back to a positive twist, hence has finite fibers. If the target has smaller dimension, all coordinate maps are constant and no embedding in a product of copies of that target is possible.

By [Unlabelled plane graphs](UnlabelledPlaneGraphs.md) it suffices to give a fixed finite language of binary closed relations on copies of $\mathbb P^d$ with this universality. We build that language. An empty input scheme is represented by an empty unary condition.

## 1. Coordinate tuples and a common pivot

Use a quadratic presentation of $X$ in $n\ge d+4$ homogeneous coordinates $z_1,\ldots,z_n$. As in [Smooth cubic universality](SmoothCubicUniversality.md), take a sufficiently high Veronese and multiply equations by monomials to reach the required degree, without changing the ideal sheaf. If extra coordinates are needed, set each to zero by all its products with the coordinates.

By a linear change over $k$ arrange that for every index set $I$ the subscheme
$$
                         X_I=X\cap\{z_i=0:i\in I\}
$$
has dimension at most $d-|I|$, with a negative bound meaning empty. Choose the coordinate forms successively, avoiding dependence and the finitely many components of all earlier geometric intersections. The field is infinite, and geometric avoidance can be imposed by nonempty opens defined over $k$. We will use repeatedly that $X_I$ is finite for $|I|=d$.

Use one variable $Z_J\in\mathbb P^d$ for each $(d+1)$-element set $J$. Require each two tuples to be cross-consistent on their shared positions, meaning that all two-by-two minors there vanish. These are binary conditions. We claim that their solutions canonically decode to a point $[z]\in\mathbb P^{n-1}$ with every decoded restriction proportional to its assigned tuple.

First work at a residue field. Put an arrow $i\to j$ if in some tuple containing both, position $i$ is nonzero and position $j$ is zero. In every tuple containing both endpoints of an arrow its head is zero by cross-consistency. Choose a strongly connected component with no incoming arrow from outside. We prove this component consists of one vertex.

Otherwise it contains a shortest directed cycle. If the length exceeds $d+1$, use a tuple of $d+1$ consecutive cycle vertices. Only its first vertex can be nonzero. This gives an arrow to its last vertex and a shorter cycle, a contradiction. If the cycle has length at most $d+1$, enlarge it within the component by adjoining vertices reached by arrows from the chosen vertices until either $d+1$ vertices or the whole component have been used. Every chosen vertex has an incoming arrow within the chosen set. If necessary fill the tuple by arbitrary outside vertices. Only an outside vertex can be nonzero, but that would give an arrow into the entire component. This is again impossible.

The resulting singleton $i$ has no incoming arrow, so every tuple containing it has nonzero entry there. These pivot opens cover on schemes. Normalize $z_i=1$ and read $z_j$ from any tuple containing $i,j$. Cross-consistency makes this well defined. For any two positions of any tuple, a tuple containing those two and $i$ exists since $d\ge2$. This gives all cross equations with the decoded vector. On pivot overlaps the vectors agree projectively. In particular the morphism exists over nonreduced bases. Once the decoded point is known to lie on $X$, every decoded restriction has a local unit by the dimension bounds. Then every $Z_J$ is uniquely prescribed.

## 2. A fixed supply of binary quadratic forms

Choose $c\in k$ with $c\ne0,1,-1$ and $\eta\in k^\times$ of infinite order. For example use a transcendental generator in positive characteristic and the integer two for $\eta$ in characteristic zero. Let $\Gamma\subset k^\times$ be a finitely generated multiplicative group containing $-1,c,\eta$ and a finite set of nonzero field generators. Let $R\subset k$ be the subring generated by $\Gamma$. Its fraction field is $k$ and every element of $R$ is a finite sum of elements of $\Gamma$, allowing the empty sum.

For an ordered pair of different indices $j,k'$ use the binary forms
$$
              P_t(z_j,z_{k'})=(z_j+t z_{k'})(z_j+c t z_{k'}),
                   \qquad t\in\{\eta^m:m\in\mathbb Z\}.
$$
Call a choice good for that pair if it satisfies both conditions below.

* It is nonzero at every geometric point of every $X_H$ with $|H|=d$ where the pair is not simultaneously zero.
* For every $I$ of size $d-1$ not containing both indices, it cuts out a finite zero set on $X_I$.

All but finitely many choices are good. For the second condition any positive-dimensional component has a point with the two coordinates not both zero, since adding a missing index gives a finite scheme. Each such chosen point and each point in the first condition excludes at most two values.

Any three distinct good parameters give a basis of the binary quadratics, by the Vandermonde determinant and $c(1+c)\ne0$. Thus we can separately replace each given quadratic equation by a nonzero multiple
$$
                             Q=\sum_{l=1}^m r_l
$$
in which $r_l$ is a good binary form multiplied by an element of $\Gamma$. Indeed group the original monomials by pairs, assigning squares to pairs too. Expand in the indicated bases, clear denominators into $R$ and write each resulting coefficient as a sum of elements of $\Gamma$.

Fix two distinct indices $\beta,\gamma$. Insert at the start a good form $r_1$ on a pair disjoint from $\{\beta,\gamma\}$ and at the end its negative. Put all terms on the pair $\{\beta,\gamma\}$ immediately after $r_1$. The inserted terms cancel. This ordering will allow a single shift for all partial sums, including at points where both distinguished coordinates vanish.

## 3. Tuples for partial sums with no base points

Work one equation at a time, with fresh variables. Choose a shift $h$ on the distinguished pair, to be specified shortly, and write the intended forms as
$$
             B_0=h,\qquad B_l=h+\sum_{a=1}^l r_a\quad(1\le l\le m).
$$
On $X$ we have $B_m=h$. The following are all tuples of $d+1$ entries of degree two. They will be additional variables in $\mathbb P^d$.

* For each $H$ of size $d$ not containing both distinguished indices and each $0\le l\le m$ take
  $$
                        T_{H,l}=[(z_a^2)_{a\in H},B_l].
  $$
* For each $i,l$ with $1\le i\le n$ and $1\le l\le m$, take
  $$
                  S_{i,l}=[(z_a^2)_{a\in I_{i,l}},B_{l-1},B_l].
  $$
  Here $I_{i,l}$ has size $d-1$ and contains $i$. Its other $d-2$ indices avoid the distinguished pair and the pair of $r_l$. When $r_l$ uses the distinguished pair they also avoid the pair of $r_1$. These choices are possible by the bound on $n$.

We can choose $h=\lambda P_t(z_\beta,z_\gamma)$ with $\lambda\in\Gamma$ so that all these tuples are everywhere defined on $X$.

For a $T$ tuple the only points to check belong to the finite set $X_H$, where the distinguished pair cannot vanish simultaneously. For an $S$ tuple possible simultaneous vanishing requires
$$
                           x\in X_{I_{i,l}},\qquad r_l(x)=0 .
$$
This is a finite set by goodness. On the union of all these finite sets choose $t$ so that $P_t$ is nonzero wherever the distinguished pair is not simultaneously zero. At those points avoid the finitely many values of $\lambda$ making the relevant $B_l$ for $T$, or $B_{l-1}$ for $S$, vanish.

It remains to check a possible $S$ failure where $z_\beta=z_\gamma=0$. The set $I_{i,l}$ must then already contain one distinguished index, necessarily $i$, or $d+1$ coordinates would vanish. Adjoining the other gives a set $H$ of size $d$. At a point of $X_H$ exactly the coordinates in $H$ vanish. By goodness, $r_l(x)=0$ requires its pair to be contained in $H$. The exclusions on the other indices of $I_{i,l}$ force this pair to be precisely the distinguished pair. In this case
$$
                              B_{l-1}(x)=r_1(x)\ne0
$$
by the ordering and the additional exclusion of the first pair. This proves the assertion about all tuples.

## 4. Binary equations and exact recovery

Use the displayed entries as names of positions of the new projective variables. Between any two new tuples for the same equation require cross-consistency on all common names. Within each new tuple require its anchor entries, the positions named $z_a^2$, to be proportional to the corresponding squares in an old tuple $Z_J$ containing those indices. This is again a binary condition.

Write $S_a$ for a particular anchor entry of $S=S_{i,l}$ and $S[B_j]$ for a partial-sum entry. Impose
$$
                   z_i^2\big(S[B_l]-S[B_{l-1}]\big)=S_i r_l(z)
$$
using an old tuple $Z_J$ containing $i$ and the pair of $r_l$. The $z$'s in this equation mean entries of that old tuple. On $S_{i,1}$ also impose
$$
                           z_i^2 S[B_0]=S_i h(z),
$$
and impose the corresponding equation with $B_m$ on $S_{i,m}$, using old tuples containing $i,\beta,\gamma$. For each test such a tuple exists since $d+1\ge3$.

Every point of $X$ gives a solution by the everywhere-defined tuples of Sections 1 and 3. Conversely take any solution and a pivot $i$ of Section 1. For all tests of $S_{i,l}$ the old tuples in use contain $i$, so may be normalized with $z_i=1$. In $S_{i,1}$ the anchors, initial sum and next sum are all prescribed multiples of $S_i$. This makes $S_i$ a unit locally and determines the whole tuple. For $S_{i,l}$ with $l>1$, consistency on the two positions $z_i^2,B_{l-1}$ with the previous tuple prescribes the initial sum relative to $S_i$. The same argument determines this tuple. Finally the endpoint equation gives $\sum_l r_l(z)=0$. All identities hold on schemes, and applying them for each equation shows that the decoded point factors through $X$.

We verify that no choices remain in any tuple, including away from its own pivot chart. All old tuples now have the intended entries by Section 1. Thus any index with unit $z_i$ is available as a pivot, and all $S_{i,l}$ with this index are determined.

Locally choose a unit $z_u$ outside the distinguished pair, possible since at most $d$ coordinates vanish at any point. Every $T_{H,l}$ containing $u$ is determined by its anchors and consistency on $z_u^2,B_l$ with the known $S_{u,l}$, using $S_{u,1}$ when $l=0$. For any anchor index $a$ there is a set $H$ containing $u,a$ but not both distinguished indices. Thus for each $l$ we have a known tuple containing the names $z_a^2,B_l$.

In every remaining tuple, each anchor and partial-sum pair now has the correct cross equation by comparison with such a known tuple. Two anchors have it by the old tuples. The two consecutive partial sums in an $S$ tuple have it by $S_{u,l}$. These are all pairs. Since the intended entries of each tuple have no common zero on $X$, all cross equations force that tuple to equal its intended value scheme-theoretically. This proves the two morphisms are inverse.

## 5. Why the language is fixed

All overlap and anchor tests have finitely many position patterns for fixed $d$. In the tests involving $r_l$ or $h$ the only varying parameters are multipliers in $\Gamma$ and powers $t$ of $\eta$. Scaling a chosen coordinate of a projective variable by any element of $\Gamma$ uses a chain of binary graphs for a fixed finite set of generators and their inverses. Each step is an isomorphism and all intermediate variables are unique.

In detail, to test a right side $S_i\lambda P_t(z_j,z_{k'})$ with $i\ne k'$, first scale the $k'$ position in a private copy of the old tuple by $t$ and scale the $i$ anchor in a private copy of $S$ by $\lambda$. Use the fixed test with unit multipliers and parameter one. If $i=k'$, instead scale the $j$ position by $t^{-1}$ and scale the anchor by $\lambda t^2$, using
$$
                     P_t(z_j,z_{k'})=t^2 P_1(t^{-1}z_j,z_{k'}).
$$
In both cases the left side is unchanged. The initial and final tests use exactly the same devices. All remaining coefficients are fixed.

This proves universality for a fixed finite binary language on $\mathbb P^d$. The construction of [Unlabelled plane graphs](UnlabelledPlaneGraphs.md) now proves the stated theorem. The use of sums of units does not imply a polynomial bound in the bit lengths of arbitrary written coefficients. $\square$
