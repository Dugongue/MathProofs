# Simultaneous rational witnesses at arbitrary finite primes

*Proof for review. No priority or formal verification claim.*

## 1. Removing the restriction on the prime

Let $A$ be an integral matrix of size $n\ge2$, cyclic modulo a prime $p$. Use the [cyclic slice lemma and costs](Cyclic.md) for $T_A=(I,A,\ldots,A^{n-1})$. Optimize among sums of $n$ simple tensors over $\mathbb Q_p$ agreeing with $T_A$ modulo $p^h$, $h\ge1$. The sum is integral at $p$, though individual terms may have poles. The following procedure works even when $p\le n$ and the moment equations have singular reduction.

List the multisets of $n$ residues $a_i$ in $[0,p^h)$ satisfying

$$
\prod_{i=1}^n (x-a_i)\equiv\det(xI-A)\pmod {p^h}.
$$

For each residue $a$ of multiplicity $c_a>0$ define

$$
D_a=\sum_{b\ne a}c_b v_p(a-b)+(c_a-1)h+v_p((c_a-1)!).
$$

**Theorem 1.** An empty list rules out every such witness. For each feasible multiset one simultaneously minimizes the maximum pole and every sorted Smith exponent of the primitive first-factor basis by using the distinct nodes

$$
a,\ a+p^h,\ \ldots,\ a+(c_a-1)p^h\quad\text{in each class }a.
$$

The optimal maximum pole for this multiset is $\max_a D_a$. Compute the Smith list on these nodes by the greedy rule of the cyclic slice lemma. Thus all undominated cost and exponent vectors are obtained by keeping the undominated results of these finite computations. Here domination requires no larger costs in every coordinate and a strict improvement in at least one. In particular this optimizes any fixed-scale local matrix value, which decreases with each Smith exponent. The enumeration can be very large.

**Proof.** The cyclic slice lemma gives precisely the product constraint on nodes, and its converse constructs the witness. Across different classes all pair valuations are fixed. Within one class write the nodes as $a+p^h u_i$ with $c=c_a$ distinct $p$-adic integers $u_i$. The extra pole after fixed contributions is the maximum over $i$ of $\sum_{j\ne i}v_p(u_i-u_j)$.

Descend the residue tree of the $u_i$ by choosing a child with the most entries. At depth $k$ at least $\lceil c/p^k\rceil$ points remain. The point in the final singleton therefore has sum at least

$$
\sum_{k\ge1}(\lceil c/p^k\rceil-1)
=\sum_{k\ge1}\lfloor(c-1)/p^k\rfloor=v_p((c-1)!).
$$

The last equality counts factors of $p$. Consecutive integers $0,\ldots,c-1$ have no class at any depth larger than this ceiling and attain the bound.

Call the successive minimum sums of difference valuations the greedy list, starting at index zero. This is the ordering idea of [Bhargava, P-orderings and polynomial functions on arbitrary subsets of Dedekind rings](https://collaborate.princeton.edu/en/publications/p-orderings-and-polynomial-functions-on-arbitrary-subsets-of-dede/). For each child modulo $p$ subtract its residue and divide by $p$. Add $j$ to term $j$ of that child's greedy list, then merge all child lists in increasing order. This gives the parent list because points outside the child contribute zero and every earlier selection in the child contributes an additional one. Each list is nondecreasing since selecting a point only raises remaining costs.

On any $c$ distinct $p$-adic integers the term at zero-based index $j$ is at least $v_p(j!)$. Induct on the finite depth needed to separate all points, starting at a singleton. Each child after adding $i$ at index $i$ has terms at least $i+v_p(i!)$. Even allowing $p$ infinite copies of this lower list, the $j$-th term of their merge is $\lfloor j/p\rfloor+v_p(\lfloor j/p\rfloor!)=v_p(j!)$. The bound is attained by choosing $0,1,\ldots,c-1$ in that order. After the first $j$ choices the product of differences at any remaining integer $k$ is $j!\binom{k}{j}$, and $k=j$ attains the minimum.

Apply the comparison in every class at depth $h$ and merge back to the root. Increasing any child list componentwise cannot decrease any order statistic of the merge. Thus the displayed nodes minimize each exponent simultaneously. All lifts preserve the polynomial congruence. Taking the finite set of multiset optima proves the theorem. $\square$

**Example at 2.** For the nilpotent block of size three let the nodes be $a,b,c$. Then $c\equiv-a-b$ and $a^2+ab+b^2\equiv0$ modulo $2^h$. This quadratic form is odd whenever at least one argument is odd. Dividing out the largest common power of two gives $v_2(a),v_2(b)\ge e=\lceil h/2\rceil$, and likewise for $c$. At least two nodes divided by $2^e$ coincide modulo two. Thus the pole is at least $2e+1$, and the Smith list is at least $(0,e,2e+1)$ by the greedy rule. The nodes $0,2^e,-2^e$ attain both bounds at every precision.

## 2. One rational witness for many local choices

**Theorem 2.** Let $P$ be a finite nonempty set of primes with $A$ cyclic modulo every member. For each $p$ choose a precision $h_p$ and any feasible multiset in Theorem 1. One rational length-$n$ witness realizes all these precisions, with the optimal pole and Smith lists for each chosen multiset simultaneously. Its entries and simple factors admit rational descriptions of polynomial bit length in $n$, the entry bit length of $A$ and $\sum_{p\in P}(h_p+1)\log_2 p$. This is a bound on written size given feasible choices. Finding optimal choices by enumeration may be expensive.

**Proof.** Enumerate the chosen lifts at each prime in any order. The difference of distinct nodes has valuation strictly less than

$$
b_p=h_p+1+\lfloor\log_p n\rfloor.
$$

For each index take the unique integer $\lambda_i$ in $[0,\prod_p p^{b_p})$ matching the corresponding nodes modulo every $p^{b_p}$ by the Chinese remainder theorem. All pair valuations and product congruences persist. The nodes remain distinct.

At each prime choose a row cyclic for the reduction of $A$. Combine these rows entry by entry modulo $\prod_p p$, taking least nonnegative representatives to obtain $\ell$. The matrix $R$ with rows $\ell A^j$ for $0\le j<n$ is invertible over the rationals with determinant a unit at every selected prime. In the companion matrix $RAR^{-1}$ replace the last row to use the coefficients of $\prod_i(x-\lambda_i)$ and conjugate back, obtaining $C$. Thus $C\equiv A$ at every prescribed precision. The rational spectral projectors of $C$ give a single length-$n$ decomposition of $T_C$. By the lemma its summand poles and primitive basis exponents are those of the chosen lifts at each place.

For size, each node needs at most one plus $\sum b_p\log_2 p$ bits. The product polynomial coefficients have bit length at most $n$ times this bound plus $O(n)$. The entries of $R$ have polynomial bit length by repeated multiplication of at most $n$ matrices, with at most a factor $n$ per step in the maximum entry bound. Determinants and minors then have polynomial bit length by the permutation expansion. Use a common denominator $\det R$ for $C$, its powers for matrix powers, and the adjugate formula for each projector with denominator containing the product of $n-1$ differences. These unreduced integer descriptions all have polynomial bit length. A nonzero entry of a projector gives a rank-one factorization by its column and its row divided by that entry. The third vector consists of the powers of the corresponding node. This proves the assertion. $\square$

In particular local existence suffices for simultaneous rational approximation in this model. Independent choices minimizing any one prescribed local objective can be realized together. We impose no integrality away from the listed primes and no fixed Euclidean norm cap. This conclusion does not classify arbitrary adelic loss paths or guarantee an exact rational decomposition of $T_A$ itself.
