# Recovering cyclic Frobenius data from analytic ranks

The Frobenian classification across primes is due to [Tejasvi Singh Tomar, Theorem 1.5 and Sections 4–5](https://aixiv.online/pdf/2612.07478). The off-diagonal construction below is the split-coordinate form of that finite étale construction. We recall the argument in a version uniform also in the residue degree to explain the comparison with ordinary tensor ranks. Our focus is the distinction between the limiting gap, its leading coefficient and the complete permutation cycle type recovered in Sections 4–5.

For an integral three-tensor $T$ of format $a\times b\times c$, write $Z$ for the variety cut out by $T(x,y,-)=0$ in the product of the first two spaces. Put
$$
 \operatorname{GR}(T)=a+b-\dim Z_{\overline{\mathbb Q}},\qquad
 \operatorname{AR}_q(T)=a+b-\log_q |Z(\mathbb F_q)|.
$$
We study $q=p^f$ with both the prime and the extension degree variable.

**Classification, following Tomar.** For every $T$ there is a finite Galois extension $L/\mathbb Q$ with group $G$ and a nonnegative integer-valued function $\delta$ on conjugacy classes of cyclic subgroups such that
$$
 \operatorname{AR}_{p^f}(T)=\operatorname{GR}(T)
 +\delta(\langle g_p^f\rangle)+O_T(1/\log(p^f)),
 \tag{1}
$$
uniformly for every sufficiently large prime $p$ and every $f\ge1$. Here $g_p$ is any Frobenius representative. The function is increasing for inclusion, in the weak sense, and $\delta(1)=0$.

Conversely, for **each** such extension and **every** conjugacy-invariant function on the cyclic subgroups with these two properties, one integral three-tensor realizes (1). In particular the nearest integer to the gap equals the specified function for every sufficiently large prime, uniformly at every extension degree. There is no need to change the tensor with the prime.

This joins [graph-gated étale tensors and oscillation patterns](../GraphGatedEtaleTensorsAndTheOscillationAmplitudeBarrier/Proof.md) with [cyclic Frobenius ranks](CyclicRanks.md). The former constructs divisibility patterns at a fixed prime. Here the design must also respect subgroup inclusions between the different Frobenius classes of a number field. Compare the anonymous project *gln*, [point-count statements](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/WeilConjectures/Statement.lean). Only classical point estimates are needed.

## 1. Necessity and a leading term

As in [Local profiles, Section 2](LocalProfiles.md), take a disjoint Galois-stable stratification of $Z_{\overline{\mathbb Q}}$ by geometrically integral locally closed pieces over a common finite Galois splitting field $L$. Keep the origin as a separate piece. The partition with the dimensions and Galois action persists at all sufficiently large primes. For each cyclic subgroup $C$ let $d(C)$ be the largest dimension of a piece stabilized setwise by $C$, and $a(C)$ the number of such pieces of that dimension.

A rational point lies on a piece stabilized by $\langle g_p^f\rangle$. Conversely [Lang–Weil](https://doi.org/10.2307/2372655) applied on all stabilized pieces gives, for $C=\langle g_p^f\rangle$,
$$
 |Z(\mathbb F_q)|=q^{d(C)}\left(a(C)+O_T(q^{-1/2})\right).
 \tag{2}
$$
This includes dimension zero, when each stabilized point contributes one. The bounds are uniform since the finitely many pieces and their boundaries have bounded degree. Thus $\delta(C)=d(1)-d(C)$ works. The stabilized pieces can only decrease in number under enlargement of $C$, giving the required monotonicity of the dimension gap. More precisely the error term in (1) equals
$$
 -\log_q a(C)+O_T(q^{-1/2}/\log q).
$$
An ordinary symmetric tensor rank over $\mathbb F_p$ as in [Cyclic ranks](CyclicRanks.md) therefore determines both integers in (2) for all $f$.

## 2. A complete graph with an arbitrary Galois action

Take a nonempty finite $G$-set $X$ of size $n$. Put $D=\{(i,j)\in X^2:i\ne j\}$. Use the finite étale $\mathbb Q$-algebras attached to $X$ and $D$, that is, the products of fixed fields on their orbits. In split coordinates use the bilinear map
$$
 ((\lambda,\gamma),(u,v))\ \longmapsto\
 \left((\lambda_i v_i)_i,\
       \left(\lambda_i u_i+\sum_{j\ne i}\gamma_{ij}v_j\right)_i\right).
 \tag{3}
$$
Here the three input vertex arrays $\lambda,u,v$ and the vertex outputs are indexed by $X$, and $\gamma$ by $D$. The formula is Galois equivariant, hence descends to $\mathbb Q$. Choose bases and clear denominators once to obtain an integral tensor. Outside finitely many primes, reduction gives the same split-coordinate formula with labels permuted by Frobenius. This follows by spreading the splitting isomorphisms over the ring of integers of $L$ with finitely many primes inverted. The format is $n^2\times 2n\times 2n$.


Let $g=g_p^f$, let $\mathcal O$ be its cycles on $X$, and put $a_g=|X^g|$. The exact formula for (3) is
$$
 q^{-n^2}|Z(\mathbb F_q)|
 =2\prod_{O\in\mathcal O}(2-q^{-|O|})-1
   +a_g(q-1)(1-q^{-1}).
 \tag{4}
$$
To check it, fix the support $S$ of $v$, a union of cycles. There are $\prod_{O\subset S}(q^{|O|}-1)$ choices of such $v$, because the coordinates on a cycle of length $e$ are determined by one element of $\mathbb F_{q^e}$.

* If $S$ is empty, $\gamma$ is free and $\lambda_i u_i=0$ on each cycle. After normalization this contributes $\prod_O(2-q^{-|O|})$.
* If $|S|\ge2$, $\lambda$ must vanish on $S$ and is otherwise free. For each fixed $\lambda,u,v$ the linear equations on $\gamma$ have rank $n$ and are solvable. Indeed in split coordinates each row has some nonzero $v_j$ with $j\ne i$ and disjoint variables from other rows, giving surjectivity also over the ground field. Thus after normalization the contribution is $\prod_{O\subset S}(1-q^{-|O|})$.
* If $S$ is a singleton, its vertex is fixed and its row equation is automatic, giving one extra factor $q$ compared to the second rule.

Summing the second rule formally over all nonempty supports, then correcting the singletons and adding the empty case, gives (4). Over the algebraic closure the dimensions from these cases are $n^2$ for empty support or size at least two, and $n^2+1$ for singleton support. This follows by the same free variables and ranks, including $n=1$. Thus the geometric rank is $2n-1$. Formula (4) gives the gap
$$
 \delta_X(C)=\mathbf 1_{\{X^C=\varnothing\}}.
$$

## 3. Assembling the required pattern

Given $\delta$, for $1\le j\le\max\delta$ let $\mathcal D_j$ consist of the cyclic subgroups with $\delta(C)<j$. This set is nonempty, conjugacy invariant and closed under passage to smaller subgroups. Let $X_j$ be the disjoint union of $G/H$ over representatives of maximal members of $\mathcal D_j$ up to conjugacy. A cyclic subgroup $C$ fixes a point of $X_j$ exactly when $C$ belongs to $\mathcal D_j$. Take the block direct sum of (3) for these sets. Zero varieties multiply under this sum, so analytic and geometric ranks add. The gap is
$$
 \sum_j\mathbf 1_{\{\delta(C)\ge j\}}=\delta(C).
$$
When the desired gap is identically zero, the one-dimensional unit tensor suffices.

For example order the conjugacy classes of cyclic subgroups by any linear extension of the inclusion-up-to-conjugacy order, starting with the trivial class. Assign the integers $0,\ldots,h-1$ in that order. The resulting single rounded analytic-rank gap determines the cyclic subgroup class and hence all the arrays of [Local profiles](LocalProfiles.md).

## 4. Full distinction even at zero gap

One can instead insist on a zero gap at **all** classes. For $h>1$ choose a $G$-set $X$ whose fixed-point numbers $|X^C|$ are pairwise distinct and positive. This can be done with at most $1+\binom h2 |G|$ labels. Use the triangular fixed-point matrix in [Cyclic ranks, Section 2](CyclicRanks.md), applying its integer simplex argument to the fixed-point rows instead of the orbit-count rows, then add one globally fixed label.

For the single tensor (3), (4) yields
$$
 q^{\operatorname{GR}(T)-\operatorname{AR}_q(T)}
   = a_g+O_T(1/q).
$$
Hence the nearest integer to this expression distinguishes every cyclic subgroup class at all sufficiently large $q$ outside the bad characteristics, even though the nearest integer to the analytic-rank gap is always zero there. The information is in the coefficient of the top power in the zero count. In particular a zero limiting gap does not imply that the leading point count is independent of Frobenius.


## 5. Recovering all cycle lengths from one analytic rank

For a fixed size $n$, the **exact** analytic rank of (3) over a single sufficiently large finite field determines the entire permutation cycle type on $X$. In particular it determines all ordinary tensor ranks of the associated étale trace form over all finite extensions of that field. Conversely those ordinary ranks over extensions of degrees $1,\ldots,n$ determine this analytic rank. Here the field size is known.

Indeed the analytic rank determines the integer zero count. The right side of (4) belongs to a finite list of Laurent polynomials in $w=q^{-1}$ indexed by partitions of $n$. Distinct Laurent polynomials in this list take distinct values for all sufficiently large $q$, since each difference has only finitely many nonzero roots. The coefficient of $w^{-1}$ gives $a_g$. After its contribution is subtracted, we recover the product
$$
 \prod_{j=1}^n(2-w^j)^{b_j},
$$
where $b_j$ is the cycle multiplicity of length $j$. Its constant term determines the total number of cycles. After dividing by this constant term the first nonconstant term is $-b_j w^j/2$ for the least $j$ still present. Removing the corresponding factors and repeating recovers all multiplicities.

For the converse comparison, [the rank formula](CyclicRanks.md) over an extension of degree $m$ gives
$$
 2n-\operatorname{rank}\operatorname{Tr}(xyz)
 =\sum_j b_j\gcd(j,m)
 =\sum_{e\mid m}\varphi(e)\sum_{e\mid j} b_j .
$$
The first $n$ such values determine the inner sums successively in increasing $e$, then the $b_j$ in decreasing $j$. This proves the equivalence. It is specific to the exact counts and this family. A rounded gap by itself has at most two values on one complete graph.

