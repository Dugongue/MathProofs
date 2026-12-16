# Appendix to 309. The sparse unweighted starting graph

This is a self-contained restatement of the earlier graph reduction used by [the mean approximation theorem](Mean.md). It is included to specify exactly which arcs and ports can be changed.

## 1. Statements

For a rational matrix $M$ and rational column $q$ the linear complementarity problem asks for
$$
 z\ge0,\quad w=Mz+q\ge0,\quad z_i w_i=0.
$$
A P-matrix has every principal minor positive, and equivalently the problem has a unique solution for every right-hand side. See [Coxson, pp. 173–174](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Morris/Morris1.pdf#page=1). [ProofAtlas 309](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) concerns polynomial bit time under this promise. For background on other reductions see [Two Choices Are Enough](https://arxiv.org/abs/2402.07683).

In a finite oriented simple graph write $A_{vu}=1$ for an arc $u\to v$ and zero otherwise. Consider the single rule
$$
 x_v=\max\left(0,1-\sum_{u\to v}x_u\right). \tag{1}
$$
The promise is that $I+A$ is a P-matrix. The solution lies in the unit cube. Call distance to this unique solution **coordinate error**, measured in the maximum norm. Small residual in (1) is a separate approximation problem.

**Theorem.** For each fixed integer $g\ge3$ the following search problems are equivalent under polynomial-time transformations with a single call and polynomial-time decoding.

1. Rational P-matrix linear complementarity.
2. Solve (1) exactly on promised graphs of underlying undirected maximum degree three, indegree and outdegree at most two, and underlying girth at least $g$.
3. On the same class return rational coordinates with error at most $1/3$.

In fact any fixed error strictly below $1/2$ suffices. There is also a recognition result. Deciding the P-matrix promise on these sparse zero-one matrices $I+A$ is coNP-complete. This does not imply hardness for the promised search problem.

One direction is immediate from $I+A$ and $q=-\mathbf1$. We prove the forward reduction. Every restriction to a subset of vertices must have positive determinant, including restrictions that interrupt arithmetic computations. The construction arranges that deleting a coefficient also damages a much larger term on a diagonal.

## 2. Unweighted operations

For convenience first work without a girth requirement. Every vertex obeys (1). In studying a principal minor, discard omitted vertices and work with the homogeneous row equations of $I+A$ on the retained ones. A discarded vertex transmits zero in this calculation. This convention concerns linear elimination, not the behavior of (1) on a smaller graph.

A vertex with one input complements its value on $[0,1]$. Two successive such vertices copy a value. A source gives one. To halve an input $s$, take a triangle in cyclic order $a,b,c$ with an additional arc from $s$ to $a$. Its equations give $b=1-a,\ c=1-b,\ a=(1-s)/2$. Thus $c=(1-s)/2$. Complement $s$ first for ordinary halving. Complementing the output instead implements $(1+s)/2$. These rules produce any dyadic constant in $[0,1]$ from its digits, using the fractional bits in reverse order starting at zero. Use fresh private constant generators for each use. They are independent of the subsequent computation. In a principal submatrix each triangle contributes determinant two when intact, one otherwise. For transmission from $s$ to $c$ the homogeneous coefficient is $-1/2$ when intact and zero otherwise, since the output lies at the end of the entire directed path $a,b,c$.

In the main construction a signal normally has value $d+u$ with $d=1/8$ and small signed deviation $u$. The following operations on deviations use only the stated arcs. A constant added to the input sum always comes from a private generator.

* A vertex with input of center $h$ and constant $1-h-d$ has center $d$ and negates the deviation. We use it only when the constant belongs to $[0,1]$. A pair of plain complements after such a vertex restores the same signal and makes a port with room for **two** outgoing arcs. Repeating a negation if necessary permits either sign. The initial input of center zero is allowed.
* To add two deviations with input centers $d$, feed both into a vertex of center $1-2d$, then use the previous negation with constant $d$. The result has center $d$ and deviation the sum.
* To double a deviation, split at a two-output port, use two distinct paths each consisting of two plain complements, and add their outputs. When restricted to a principal submatrix, a complete branch contributes one and an interrupted branch contributes zero, provided the common ports survive.
* To halve a deviation, send the signal directly into the triangle above, then negate from center $(1-d)/2$ back to $d$. The gain is $1/2$ or zero on restriction.

Every two-input vertex has at most one outgoing arc. Every split has just one incoming arc. The last triangle vertex may supply its feedback arc and one external output. Use extra pairs of complements whenever needed for distinct ports. The main deviations will be less than $1/32$ in magnitude even at intermediate sums. Thus (1) implements the displayed affine operations without clipping. The constants themselves are exact even at endpoints.

## 3. Encoding the rows

Clear denominators by common positive scaling, retaining the names $M,q$ for the resulting integer data of dimension $n\ge1$. Put
$$
 H=\max(1,\max |M_{ij}|,\max |q_i|),\qquad D=n!H^n .
$$
Choose positive integers $B,K$ least in turn with $2^B>8nD$ and $2^K>128\cdot2^B(n+1)D$. Write $\epsilon=2^{-B},\ \zeta=2^{-K}$. All bit lengths are polynomial.

There are $n$ principal signal vertices $x_i$ of center zero. The intended values are $\zeta z_i$. Starting at each $x_j$ build a **single chain** of sign changes and copies. Provide a separate two-output port on this chain for each nonzero signed binary digit of $M_{ij}$ across all $i$. One outgoing arc always continues along the chain. The other goes **directly** to the addition gate of that occurrence in row $i$. Choose the sign on the chain so the tapped deviation is $-\operatorname{sign}(M_{ij})x_j$. At the end return to deviation $+x_j$ at center $d$. Use a fresh initial normalization even if there are no taps.

Continue this same chain as the accumulator for row $j$. Specifically in row $i$ initialize the accumulator deviation at $x_i$. For binary places $b=B-1,B-2,\ldots,0$ double the accumulator, then add each signed tap belonging to that place of row $i$ once. Expand magnitudes in ordinary binary. The resulting deviation is
$$
 2^B x_i-\sum_j M_{ij}x_j .
$$
Halve $B$ times, then negate once to supply $x_i$ with a predecessor of value $d-x_i+\epsilon\sum_j M_{ij}x_j$. Its other predecessor is the private constant $1-d+\epsilon\zeta q_i$. This belongs to $(0,1)$. Thus at the proposed assignment the slack of vertex $x_i$ is $\epsilon\zeta (Mz+q)_i$.

The solution $z$ has entries bounded by $D$, with a common denominator at most $D$. Indeed the positive support solves an invertible principal system with integer coefficients, so this follows by Cramer's rule, including empty support. Each intermediate accumulator is bounded in magnitude by $(n+1)2^B\zeta D$ by summing absolute contributions. This verifies the affine computations of §2 and the desired solution. The number of taps is at most $n^2 B$. All chains and constant generators have polynomial length. No solution needs to be known in building the graph.

## 4. Auditing every principal minor

Let $S$ index the surviving principal signals in an arbitrary restriction. After removing those signals the remaining system has a block triangular order. Constants precede copy chains, which precede accumulators. The only nonsingleton diagonal blocks are intact triangles. Eliminate this positive determinant block.

Track separately the main path from $x_i$ around its chain and the contributions injected through taps. Ignoring taps the main path returns with coefficient $-\lambda_i$, where $\lambda_i$ is one or belongs to $[0,1/2]$. Losing any required single path vertex kills transmission. A doubled stage with one surviving branch incurs a factor $1/2$ relative to its full gain. A broken halving triangle never increases transmission. Constants cannot transmit a principal signal.

Write $T=\{i\in S : \lambda_i=1\}$. The Schur complement has entries
$$
 (1-\lambda_i)\mathbf1_{i=j}+\epsilon C_{ij},\qquad |C_{ij}|\le |M_{ij}|,\qquad C_{TT}=M_{TT}. \tag{2}
$$
A digit at place $b$ contributes at most $2^{b-B}$ in absolute value since it traverses at most the remaining $b$ doublings and **all** the final halves or it vanishes. If both endpoints are in $T$, every tap port of the sending chain and every receiving gate and doubling branch is present. There is no deletable auxiliary vertex on the arc between them. Thus each such digit contributes its full coefficient. This includes self digits. Feedback through other principal signals is excluded because they are the variables of the Schur complement.

Divide rows in $T$ by $\epsilon$ and the other rows by $1-\lambda_i\ge1/2$. Ignoring the perturbations in the latter rows gives a block triangular matrix with determinant $\det M_{TT}$, a positive integer for a P-matrix, with value one on the empty set. Each perturbed row differs entrywise by at most $2\epsilon H$. Expand by multilinearity in those rows and use the permutation formula. The total absolute error is at most
$$
 n! H^n\big((1+2\epsilon)^n-1\big)
 \le 4n!\,n H^n\epsilon<1/2 .
$$
Here $2n\epsilon<1$ and $e^s-1\le2s$ for $0\le s\le1$. This proves strict positivity for every restriction.

Conversely retain all auxiliary vertices and just the principal signals in any subset $S$. The Schur complement is exactly $\epsilon M_{SS}$. Hence positivity of all graph minors implies the original P-matrix condition, even for an input supplied without a promise. This proves the recognition reduction from [Coxson's coNP-completeness theorem](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Morris/Morris1.pdf). A nonpositive principal minor is a polynomially verifiable certificate for the complement.

## 5. Girth

Keep the tap arcs and the feedback arc $c\to a$ of every triangle at length one. These short edges form a matching. Subdivide every other arc by an even number of new vertices making its length at least $g$. Every undirected cycle contains a long path. Intact paths preserve values and homogeneous signs by pairs of complements. A cut path transmits zero. In particular a widened triangle is an odd directed cycle of determinant two or breaks into paths of determinant one. The only way to transmit from $a$ to $c$ is along its full long side. Thus the arguments above still apply. Lengthening a tap or feedback arc without protecting it could invalidate (2).

## 6. A constant coordinate error suffices

Before the first tap provide an additional two-output port of value $d+x_i$ on each copy chain. Send one output into a separate readout circuit. This circuit cannot feed back, so principal minors gain only triangular factors from feedforward gates and independent constant generators.

On $[0,1]$ use complements, truncated sums $\min(1,u+v)$ by complementing a two-input gate, and truncated differences $\max(0,u-v)$ by feeding $1-u,v$ to a gate. Produce $x_i$ by subtracting $d$ from the spare port. For repeated uses duplicate a signal with a binary tree of pairs of complements, each split occurring at a vertex of indegree one. Keep distinct copies at each input. This respects both degree bounds. Apply §5 also to the readout.

Put $F=2^K D$. Each $x_i$ has denominator at most $F$ and belongs to $[0,1)$. For $y=x_i$, repeat the following for $L$ places, where $L$ is least with $2^L>4F^2$.

1. Compute $u=\max(0,1/2-y)$ and repeatedly double it with saturation for $\lceil\log_2(2F)\rceil$ steps. Output the complement of the result as a bit $b$.
2. Replace $y$ by the truncated sum of $\max(0,\min(1,2y)-b)$ and $\max(0,2y-1)$. The latter is the truncated difference of $y$ and $1-y$.

Indeed the first step gives exactly $b=\mathbf1_{y\ge1/2}$ since every strictly positive difference is at least $1/(2F)$. The second gives $2y-b$ exactly, which preserves the denominator bound. This unrolled polynomial-size circuit writes the leading binary digits of $x_i$ on designated vertices. Any coordinate error strictly below $1/2$ recovers all these bits by rounding.

The resulting interval of width $2^{-L}$ contains a unique rational of denominator at most $F$ by cross multiplication. Recover it in polynomial bit time, for example by testing continued fraction convergents of the midpoint, using the classical criterion that an approximation of error below $1/(2s^2)$ by a reduced fraction of denominator $s$ is a convergent. Divide by $\zeta$ to obtain $z_i$.

This proves the equivalence. Computing a point of small residual could leave the readout bits wrong. A polynomial-time algorithm for the promised graph problem with the stated coordinate guarantee is still missing.
