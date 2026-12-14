# Perfect sampling and volume of mixed-integer projections

Consider a random right-hand side drawn uniformly in a box, conditional on an integer program being feasible. Sampling a feasible pair and discarding the solution biases the experiment toward right-hand sides with many solutions. We can sample the desired conditional law exactly even when feasibility is exponentially rare. The theorem allows both integer and real hidden witnesses.

## Theorem

Let $P$ be a bounded rational polytope given by inequalities in $(z,x,w)$ of dimensions $d,k,h$ with $k\ge1$. Let $F$ be an integral affine map. Put

$$
U=\{(F(z),x):z\in\mathbb Z^d,\ \exists w\in\mathbb R^h,\ (z,x,w)\in P\}.
$$

Write $V$ for its volume under counting measure on the labels and Lebesgue measure on $x$. A constant $F$ forgets all witnesses, counting overlapping regions just once. Taking $F(z)=z$ sums the volumes of the individual projections. Let $L$ be the total binary input length.

Assuming [Letwin, Reis and Rothvoss, Theorem 1.1](https://hexagonmath.org/2612.01564v1), the following hold.

* For $V>0$ a perfect sampler has expected bit cost $2^{O(d+k)}\operatorname{poly}(L)$. It returns a label and a dyadic cube contained in its region. Drawing a uniform point in the cube with fresh bits gives exactly normalized volume on $U$.
* For $0<\varepsilon,\delta<1/2$, a relative $\varepsilon$ estimate of $V$ with failure probability at most $\delta$ has cost $2^{O(d+k)}\operatorname{poly}(L,1/\varepsilon,\log(1/\delta))$. It is always zero if $V=0$.

## Size bounds

We use the companion theorem [Perfect sampling of distinct integer-program outcomes](PerfectProjectionSampling.md). For a bounded rational linear system with $s$ integer variables and arbitrary real auxiliary variables it gives perfect generation of distinct integral affine images of the integer variables in expected $2^{O(s)}\operatorname{poly}(\text{input length})$ time on nonempty instances. It also gives relative counting with polynomial dependence on inverse accuracy and log inverse failure probability. Linear programming separates the projection onto the integer variables by a Farkas certificate. The companion proof conditions a hash on retaining a specified output and corrects the bias of randomized search, including its errors.

After clearing denominators let $a\ge1$ bound all coefficients and right-hand sides in absolute value and put $n=d+k+h$. Take

$$
R=n!a^n+1,\quad W=(2R+1)^d,\quad B=n!\big((1+dR)a\big)^n,\quad v=(k!B^{k+1})^{-1}.
$$

These numbers have polynomial bit length. By Cramer's rule at vertices $P$ lies in $[-R,R]^n$, giving at most $W$ candidate integer vectors. For each such $z$ let $P_z$ be its region of possible $x$. Each vertex of $P_z$ lifts to a vertex after fixing $z$ and has a common coordinate denominator at most $B$ by the same rule. A full-dimensional $P_z$ contains a simplex of $k+1$ such vertices. Clearing denominators row by row in the augmented determinant gives volume at least $v$. Thus $V=0$ or $V\ge v$.

To test positivity search for one common integer $z$ and real lifts of $x,x+\eta e_1,\ldots,x+\eta e_k$ in $P_z$, with $\eta=v/(2k(2R)^{k-1})$. Every facet of the simplex above has area at most $\sqrt k(2R)^{k-1}$ by projection along a coordinate with unit normal component of magnitude at least $1/\sqrt k$. Each altitude is therefore at least $\sqrt k\,v/(2R)^{k-1}$, so the centroid has distance at least $\eta$ from every facet. Conversely the test points force positive volume. A verified search with failure probability $\delta/2$ suffices for estimation, returning zero on failure.

## The cost of ambiguous cells

For a dyadic mesh $0<t\le 1/k$ use closed cubes $Q=t(j+[0,1]^k)$ with integer $j$. Shared faces have measure zero. Call a pair $(y,j)$ occupied if some $P_z$ with $F(z)=y$ meets $Q$. Call it certified if one such $P_z$ contains the simplex on the lower corner $l=tj$ and $l+kt e_i$ for $1\le i\le k$. This simplex contains $Q$. Both predicates are projections of linear systems. Occupancy uses integer variables $(z,j)$, certification for fixed $(y,j)$ uses just $z$, with separate real lifts for the vertices. Let $V_t$ be the number of occupied pairs times $t^k$.

The total volume of occupied but uncertified cells, counted with labels, is at most

$$
Ct,\qquad C=4W k^2(2R+2)^{k-1}.
$$

Indeed, associate an ambiguous pair to any witness $z$ of occupancy. With $D=[-kt,kt]^k$ its entire cube lies in $(P_z+D)\setminus(P_z\ominus D)$, where erosion means the set of centers $u$ for which $u+D\subseteq P_z$. Otherwise one such center in the cube would certify all the simplex vertices. Adding or eroding by $D$ is the successive application of the corresponding operations for $k$ coordinate segments. At each operation fibers in that direction are intervals, changing length by at most $2kt$ over a base of measure at most $(2R+2)^{k-1}$. Integration and summation over $z$ give the claim, including for lower-dimensional pieces.

In particular $V\le V_t\le V+Ct$. After a positive test, choose a dyadic mesh with $Ct\le\varepsilon v/4$. Apply distinct-image counting to the occupied pairs with relative accuracy $\varepsilon/4$ and failure probability $\delta/2$, and multiply by $t^k$. This gives the asserted estimate since $(1+\varepsilon/4)^2\le1+\varepsilon$. The index bounds $|j_i|\le R/t+1$ have polynomial bit length when the coarsest admissible dyadic mesh is used.

## Exact sampling

Assume $V>0$. Choose the coarsest dyadic $t\le1/k$ with $Ct\le v/(4W)$. In each trial sample an occupied pair perfectly uniformly by the discrete theorem. Imagine a fresh point uniformly distributed in that cell, revealing its bits only as necessary.

First try to certify the cell by verified randomized search with failure probability $1/(4W)$. On success output the pair. Otherwise check certification and occupancy deterministically by looping over the at most $W$ integer vectors and solving rational linear programs. If certified, output the cell. If unoccupied, reject the trial. In the remaining case choose one of the $2^k$ dyadic children by $k$ fair bits and repeat the deterministic checks on the child, keeping the same label. A failed randomized search never decides rejection.

For a trial the probability of entering deterministic checks at depth zero is at most $1/(4W)+Ct/V_t\le1/(2W)$. Reaching depth $j\ge1$ requires the imagined point to lie in an ambiguous parent of mesh $t2^{1-j}$, an event of probability at most $2^{1-j}/(4W)$. The cost per deterministic check is at most $W\operatorname{poly}(L+j)$. Summing gives polynomial expected cost for all deterministic checks and almost sure termination. The initial sampling and fast certification give the stated overall bound per trial.

Up to null sets the point is accepted exactly when it belongs to $U$. Its law before rejection is uniform on the labeled outer cover. No decision inspects bits inside a returned cell, so fresh bits there reproduce the conditional law. The success probability is $V/V_t\ge4/5$. Independent restarts give the theorem.

For example, with inequalities $Az+Bw\le x$ and rational box constraints on all variables, the constant-label case samples feasible right-hand sides exactly. The dependence on the number of real recourse variables in $w$ is polynomial, and there is no inverse dependence on the probability of feasibility.

