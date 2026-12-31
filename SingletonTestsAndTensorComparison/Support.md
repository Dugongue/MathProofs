# Recovering a small union of large affine cosets

Use an indicator as in [Parity, Theorem 1](Parity.md) with $n$ original input bits. Suppose its support $S$ has size at most $2^d$, where $0\le d\le n$. Put
$$
                  E=\sum_i r_i+c-n+d.
$$

**Theorem 1.** In deterministic time $2^{O(\max(0,E))}\operatorname{poly}(N)$ one can output the entire support as a disjoint union of at most $2^{2\max(0,E)}$ translates of one explicitly computed linear space. In particular for $E=O(\log N)$ this is polynomial time. No description of the support or its direction is needed. The upper bound on size is a promise. Off promise the procedure can still be made to output only genuine solutions, without guaranteeing completeness.

## 1. Why few cosets suffice

Eliminate the $c$ affine tests first, stopping for inconsistency. Use $n$ for the new free dimension, set $c=0$, $m=\sum_i r_i$ and recompute $E=m-n+d$. This only lowers $E$. Write $U$ for the common kernel of the linear parts of all the slot maps $A_{ij}$. Let $k=\dim U$ and let the linear parts of the $C_i$ on $U$ have joint rank $p$. Their kernel there is a space $U_0$ of dimension $\ell=k-p$. The indicator is constant on each $U_0$-coset. If $\ell>d$, the promised support is empty.

Choose a complement of $U$. On its $n-k$ coordinates $y$, the gate equations for acceptance require a vector of polynomials $G(y)$ to belong to the image of the rank-$p$ map from $U$. Coordinate $i$ of $G$ has degree at most $r_i$. For each feasible $y$ the solutions above it are exactly one $U_0$-coset.

The test on $y$ consists of $g-p$ independent linear combinations of the coordinates of $G$ (independence refers to the coefficient rows). Their degrees can be made to sum to at most $m-2p$. Indeed order columns by nonincreasing $r_i$ and row reduce the coefficient matrix for the image annihilator. Each row costs at most the degree bound of its pivot column, and every omitted column costs at least two. The indicator of feasibility is the product of one plus these equations, so its degree is at most $m-2p$.

A nonzero Boolean polynomial of degree at most $D$ on $b$ bits has at least $2^{b-D}$ ones. To see this take a highest-degree monomial. Fixing all bits outside that monomial leaves its coefficient one, so every fixing gives at least one solution. Thus if $S$ is nonempty,
$$
          2^d\ge |S|\ge 2^{\ell+n-k-m+2p}=2^{n-m+p}.
$$
Consequently $p\le E$. Also $m\ge n-k$, so
$$
                   d-\ell=d-k+p\le E+p\le 2E.                      \tag{1}
$$
If these necessary inequalities for nonempty support fail, return the empty list. Otherwise pass to a fixed complement of $U_0$ by affine substitution. The support there has at most $2^{d-\ell}$ points. The new parity excess without additional tests is $m-(n-\ell)=E-(d-\ell)$. No elimination of nonlinear equations is needed in this last presentation.

## 2. Deterministic isolation and recovery

Let the complement have $b$ bits and write $a=d-\ell$. The case $b=0$ is immediate. Take a field $K$ of size $2^s>(b+1)2^a$ with $s$ minimal. It can be constructed within the time bound by trying monic polynomials of degree $s$ and testing irreducibility by trial division if needed. For each $\alpha\in K$ use the binary linear map
$$
                 H_\alpha(x)=\sum_{j=0}^{b-1}x_j\alpha^j .
$$
For a fixed supported $x$ at most $(b-1)(2^a-1)$ values of $\alpha$ can collide with some other supported vector, by the polynomial root bound. So every supported vector is isolated for some map.

For every $\alpha$ and every value in $K$, append the $s$ affine fiber tests. Apply [the parity and first-moment algorithm](Parity.md). The new excess is at most $E+O(\log(b+1))$ since $s=a+O(\log(b+1))$. On odd fibers test the moment vector itself for membership, retaining only valid points. Each singleton fiber recovers its point. Sort and discard duplicates. Lift by adding $U_0$ and undo the affine changes. The number of tests is polynomial in $b$ times $2^{O(E)}$ by (1). This proves Theorem 1.

The small-support bound is used to guarantee coverage, never to validate a point. In particular, aborting on a failed parameter check cannot create a false positive.

## 3. Consequences for the singleton problem

Suppose the common zeros are one supplied anchor or the anchor and one disjoint affine $d$-flat. The direction can be unknown. Try the $n$ affine slices where one bit differs from its value at the anchor. A slice excludes the anchor and contains at most $2^d$ points. Every additional point lies in at least one slice. Thus the running time to decide the promise and recover the extra flat is
$$
          2^{O(\max(0,\sum_i r_i+c-n+d+1))}\operatorname{poly}(N).
$$
For recovery take the affine span of the returned cosets, using one representative and a basis of each direction. If the tag separating the two cases is supplied, one such slice suffices.

For a score row one may use an encoding whose accepting strings project to valid words and whose size is at most $2^d$ at the unique winning row. Require that this row have at least one encoding of the word. If its $E$ is logarithmic, run the algorithm on all eligible rows, check the decoded words and keep the highest score recovered. No size condition is needed on lower rows. The same argument works with the tagged test by taking its tag-one slice and eliminating the affine restrictions before measuring excess. This handles large redundant fibers whose direction was never specified to the algorithm. The hypotheses on the winning presentation are additional to $M$.
