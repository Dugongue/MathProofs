# Exponentially small overlap with simple walks for fixed matrix width

A weighted automaton can cancel many internal paths on the same word. Even with that freedom, a fixed-width complex matrix product cannot concentrate its nonnegative output on typical self-avoiding walks. The proof uses rank at a cut **after** summing over every possible future. This order matters because conditioning on all other letters at once would not justify multiplying the losses from successive cuts.

Let $d\ge2$, $\Sigma=\{\pm e_1,\ldots,\pm e_d\}$ and $S_n$ be the simple nearest-neighbor step words of length $n$ from zero in $\mathbb Z^d$. Put $c_n=|S_n|$ and $\mu=\lim c_n^{1/n}$. Fix width $w\ge1$. For each length allow an independent choice of complex matrices and end vectors giving a scalar
$$
 f(a_1\cdots a_n)=u M_1(a_1)\cdots M_n(a_n)v,
$$
with every intermediate dimension at most $w$. The matrices may vary arbitrarily with position, length and letter. For fixed $p>0$ set $g=|f|^p$, or use $p=0$ to mean $g=\mathbf1_{\{f\ne0\}}$.

**Theorem.** For some $\eta>0$ and all sufficiently large $n$, uniformly over the matrices,
$$
 \boxed{\left(\sum_{a\in S_n}\sqrt{g(a)}\right)^2
 \le e^{-\eta n}c_n\sum_{a\in\Sigma^n}g(a).}
$$
The constants may depend on $d,w,p$. In particular if $g\ge1$ on every simple word, then the lower exponential rate of its total mass is at least $e^\eta\mu$. Even if only the typical simple words carry a subexponentially small lower weight, the same conclusion holds when that set has cardinality $c_n e^{-o(n)}$. Normalizing any nonzero $g$ gives exponentially small Hellinger affinity with the uniform simple walk.

This applies to nonnegative hidden Markov weights with fixed state count by taking $p=1$ and to squared amplitudes by taking $p=2$. It does not address signed cancellations **between** different words, or widths growing with length. It does not determine the value of $\mu$.

## 1. One cut with a free continuation

Put $r=w+1$. Suppose a block consists of a choice of one of $r$ distinct equal-length prefixes $P_i$, then one of $r$ distinct equal-length suffixes $Q_j$. Hold the past fixed and let $z$ vary over any common set of allowed continuations. Write
$$
 B_{i,(j,z)}=f(\mathrm{past}\ P_i Q_j z),\qquad
 b_{ij}=\sum_z |B_{i,(j,z)}|^p
$$
with the support convention at zero exponent. The matrix $B$ has rank at most $w$ by cutting the product after $P_i$.

For at least one $j$,
$$
 b_{jj}\le (r-1)^p\sum_{i\ne j}b_{ij}.
$$
Otherwise for each $j$ some continuation $z_j$ has diagonal modulus strictly larger than $r-1$ times the largest off-diagonal modulus in that column. Indeed if none did, the reverse weak inequality would hold after raising to power $p$ and summing. For the support convention choose a continuation with diagonal nonzero and every other entry zero, available by the strict counting inequality. The selected $r$ columns give a strictly column-diagonally dominant square matrix, which is nonsingular, a contradiction.

Normalize $b$ by its total if positive. In the probability simplex the union of the $r$ closed sets described by these inequalities is compact and excludes the uniform diagonal law. Consequently, for some $\theta<1$ depending only on $r,p$,
$$
 \frac{1}{\sqrt r}\sum_{i=1}^r\sqrt{b_{ii}}
 \le\theta\sqrt{\sum_{i,j} b_{ij}}
$$
also for unnormalized arrays. Indeed equality with factor one by Cauchy–Schwarz would force precisely the uniform diagonal after normalization.

## 2. Independent blocks in a fixed class

Suppose all letters outside $m$ disjoint ordered blocks are fixed, and each block independently ranges over the $r^2$ choices above. Denote the resulting set by $C$ and its $r^m$ all-diagonal members by $C_0$. Then
$$
 \sum_{a\in C_0}\sqrt{g(a)}\le
 \theta^m\sqrt{|C_0|\sum_{a\in C} g(a)} .
$$
Use induction on $m$. Fix a diagonal choice in the first block and apply the induction hypothesis to the remaining blocks. The mass on the right for that branch is $b_{ii}$ of Section 1, since all future choices are allowed when computing mass. Summing the resulting bounds over $i$ and applying Section 1 proves the claim. This argument does not assume the matrix law itself is a product probability.

## 3. The crossing words

Take $L=4r+5$ and the vertex cube $[0,L]^d$. Work first in the plane of the first two coordinates, writing $E,N,W,S$ for east, north, west and south.

* $P_i$ starts east one step, then follows $r$ four-column blocks from left to right. Use $ENESEE$ in block $i$ and $EEEE$ elsewhere.
* $Q_j$ begins with $EENNWW$. From height two return over the same blocks from right to left. Use $WWWW$ in block $j$ and $WWSWNW$ elsewhere. From $(1,2)$ take two north steps, then go east to column $L$, north to height $L$, and successively increase all remaining coordinates to $L$.

These words go from one corner to the opposite corner, with length independent of both indices and a common cut time. The lower lane visits the two sites at height one with offsets one and two in its chosen block. The upper lane visits these sites in every block except its omitted block. All other parts are simple and disjoint except at consecutive joins. Therefore $P_iQ_j$ is simple exactly when $i=j$. The two-lane construction adapts the collision in *How far a finite automaton must overshoot walk growth*. Here equal lengths and a full matrix of collisions are essential.

## 4. A partition that also works on nonsimple words

Let $\ell$ be the common block length. By [Kesten's pattern theorem in the cube form, Theorem 6.1](https://arxiv.org/pdf/math-ph/0212035), outside a set of at most $e^{-a n}c_n$ simple words, $P_1Q_1$ occurs in at least $b n$ translated cubes with no other visits to those cubes, for constants $a,b>0$ and all large $n$.

Color each occurrence by its starting time modulo $\ell+1$ and its starting position coordinatewise modulo $L+1$. There are $J=(\ell+1)(L+1)^d$ colors. For a fixed color inspect **all** words, simple or otherwise. Declare a slot at a starting time of the prescribed residue when the starting vertex has the required spatial residues, the following segment equals one of the $P_iQ_j$, and no vertex at a time outside that closed time interval is in its translated cube.

Replacing a slot by any other choice preserves the entire set of slots of this color. Other candidate intervals are disjoint even at their endpoints. Their positions are unchanged because every replacement has the same displacement. Any other candidate of the required residues has a cube either disjoint from the replaced cube or identical to it. In the identical case the candidate cannot be a slot, since there is also a visit during the replaced interval. In the disjoint case its outside-visit test is unchanged. These observations show that the equivalence classes under replacement really are the Cartesian products in Section 2. In any class containing a simple word, the simple members are exactly its all-diagonal words, since no other part enters a slot cube.

## 5. Summing without overcounting the cost

Every nonexceptional simple word has at least $bn/J$ slots for some color. For each fixed color sum the bound of Section 2 over the classes with at least that many slots and some simple member. By Cauchy–Schwarz across disjoint classes the sum is at most
$$
 \theta^{bn/J}\sqrt{c_n\sum_a g(a)} .
$$
The exceptional set costs at most $e^{-an/2}$ times the same square root. Summing over the fixed number of colors gives a factor $e^{-an/2}+J\theta^{bn/J}$, exponentially small in $n$. Squaring proves the theorem.

[Finite checks](overlap_checks.py) verify the slot geometry, the rank inequality with free continuation and the two-block aggregation on small instances. The asymptotic theorem uses the cited pattern theorem.

One may take $\theta=1-1/(2r(1+(r-1)^p))$. For a normalized array let $x=\sqrt{b_{jj}}$ and $y=(\sum_{i\ne j}b_{ij})^{1/2}$ at the deficient column. Then $x\le (r-1)^{p/2}y$. Its contribution to squared distance between the square-root arrays is at least $1/(r(1+(r-1)^p))$ by projecting $(1/\sqrt r,0)$ onto that half-plane. Squared distance for the whole array equals twice one minus twice the affinity.
