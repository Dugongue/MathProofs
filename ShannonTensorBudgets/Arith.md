# A graph with rational nonintegral Shannon capacity

[Lavi and Sason, *Advances in the Shannon capacity of graphs*, Section 8, question 1](https://www.aimspress.com/aimspress-data/math/2026/1/PDF/math-11-01-111.pdf#page=40) ask whether the Shannon capacity of a finite graph can be rational without being an integer. We give an affirmative construction. A graph on **20 vertices** has capacity **13/2**. A separate construction gives **1455/4** on **6,363 vertices**. More generally, every rational greater than $1000d^2$ with denominator $d$ occurs, and the algebraic degrees of capacities are unbounded. The examples can be connected. These are written proofs for review. Priority is not asserted.

For [ProofAtlas 275](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) this gives a uniform exact procedure on a family closed under disjoint union and strong product. It leaves the unrestricted algorithmic question open.

Disjoint union is addition, strong product is multiplication, and the one-vertex graph is the unit. Let $\alpha$ denote independence number and $\Theta(K)=\lim_n\alpha(K^n)^{1/n}$. We use the familiar diagonal code for complementary graphs from [Alon's union construction](https://www.cs.tau.ac.il/~nogaa/PDFS/shann3.pdf#page=2). The 63-vertex symplectic example and the lower bounds 63 for the product and $6\sqrt7$ for the sum are in [Mergen's note](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html). Our argument computes every mixed power and optimizes every polynomial with nonnegative integer coefficients on this pair.

## A 20-vertex example

Let $U$ be the line graph of $K_5$ and $V$ its complement, the Petersen graph. Both have the ten two-element subsets of $[5]$ as vertices. Distinct subsets are adjacent in $U$ when they intersect and in $V$ when they are disjoint. We prove

$$
 \Theta(U+V)=13/2 .
$$

Here the individual bounds are classical. We include short proofs to explain why the upper bound on the union is attained asymptotically.

For $U$, assign the unit vector $(e_i+e_j)/\sqrt2$ to $\{i,j\}$. Distinct nonneighbors are orthogonal, and the squared overlap with the all-ones unit vector is $2/5$. For $V$ use Gram matrix $I+A/2$ for its adjacency matrix $A$. Indeed $A$ has row sums three and $A^2=2I-A+J$ by counting common neighbors, with $J$ all ones. Thus on the orthogonal complement of the constants its eigenvalues belong to $\{1,-2\}$. The Gram matrix is positive semidefinite, zero on distinct nonedges and one on the diagonal. The normalized sum of the ten vectors has squared overlap $1/4$ with each since the Gram row sums are $5/2$. Tensoring these representations and applying Bessel's inequality gives

$$
 \alpha(U^iV^j)\le (5/2)^i4^j.
$$

For $i\le j$ this is exact. Use the ten-word diagonal code for each $UV$ pair and the four subsets containing a fixed point for each remaining $V$. This gives $10^i4^{j-i}$ words.

Expand $(U+V)^n$ into disjoint components indexed by the choice of $U$ or $V$ at every position. Summing the upper bounds over all choices and the matching lower bounds over just $i\le n/2$ gives

$$
 (13/2)^n\,\mathbb P\{\operatorname{Bin}(n,5/13)\le n/2\}
 \le\alpha((U+V)^n)\le(13/2)^n .
$$

The probability tends to one by the law of large numbers. This proves the formula without knowing $\Theta(U)$. Every finite power has strict inequality on the right because its independence number is integral.

The reasoning works for any complementary pair with matching multiplicative upper bounds $x,y$ satisfying $xy=N$ on $N$ vertices and $\alpha(V)=y>x$. It gives $x+y$ for the union. Below we use a different pair to realize all fractional parts with polynomially bounded capacity and to calculate every finite power.

## 1. An exact table of mixed powers

Take the six-dimensional vector space of even-weight binary vectors of length seven. Its standard dot product over $\mathbb F_2$ is alternating and nondegenerate, since its ambient orthogonal complement is spanned by the odd-weight all-ones vector $\mathbf1$. Use the 63 nonzero vectors as vertices. For distinct $x,y$ put an edge of $G$ when $x\cdot y=0$ and an edge of $H$ when $x\cdot y=1$.

**Lemma.** For $i,j\ge0$,

$$
 \alpha(G^iH^j)=63^{\min(i,j)}7^{|i-j|}. \tag{1}
$$

First $\alpha(G^n)=7^n$. The seven vectors $\mathbf1+e_i$ are independent in $G$. The binary matrix $(1+x\cdot y)_{xy}$ has diagonal ones and zero on distinct nonedges of $G$. Its rank is at most seven since it is the Gram matrix of the vectors $\mathbf1+x$ over $\mathbb F_2$. Its $n$-fold tensor power restricts to an identity matrix on any independent set in $G^n$.

Next $\alpha(H^n)=7^n$. The seven nonzero vectors in the span of $e_1+e_2,e_3+e_4,e_5+e_6$ are independent in $H$. Over the reals its adjacency matrix $A$ has row sums 32 and satisfies $A^2=16I+16J$, where $J$ is all ones. Indeed two distinct nonzero vectors give independent linear forms and hence 16 simultaneous solutions with both dot products one. Thus $I+A/4$ is positive semidefinite with diagonal ones and row sums nine. Its Gram vectors are orthogonal on distinct nonedges. Their normalized sum has squared overlap $9/63=1/7$ with each. The $n$-fold tensor vectors indexed by an independent set in $H^n$ are orthonormal, so Bessel's inequality with the tensor power of this normalized sum gives the bound.

The graphs are vertex transitive since any nonzero vector extends to a symplectic basis. In either graph a random translate of a seven-element clique covers each vertex with probability $7/63$. Thus in $H^j$ a product of independent random translates of cliques covers each vertex with probability $9^{-j}$. Restrict an independent set in $G^iH^j$ to the words whose $H$ part belongs to that product clique. Their $G$ parts form an independent set with no repetitions. Taking expectations gives the upper bound $7^i9^j$. Exchanging the roles gives $9^i7^j$. The smaller of these expressions is attained by pairing as many opposite factors as possible using $\{(x,x)\}$ across each pair, and using seven independent vertices in each remaining factor. This proves (1).

## 2. Polynomial evaluation by one real minimization

**Theorem.** Let $P(X,Y)=\sum c_{ij}X^iY^j$ be any nonzero polynomial with nonnegative integer coefficients. Then

$$
 \Theta(P(G,H))=\min_{7\le x\le9} f(x),\qquad
 f(x)=P(x,63/x). \tag{2}
$$

This procedure is exact by univariate real root isolation. A presentation can also be recovered on the promised graph family by finite enumeration, since each term consumes $63^{i+j}$ vertices per copy.

Indeed $P(G,H)^n$ expands with coefficients of $P^n$ by distributivity and independence numbers add over disjoint unions. Formula (1) evaluates every summand. Its value is at most $x^i(63/x)^j$ throughout the interval, giving the upper bound.

Let $\tau$ minimize $f$. Draw $(i,j)$ with probabilities $p_{ij}=c_{ij}\tau^i(63/\tau)^j/f(\tau)$. For $n$ independent draws let $S_n$ be the sum of the differences $i-j$. With $a_+=\max(a,0)$, (1) gives the exact identity

$$
 \frac{\alpha(P(G,H)^n)}{f(\tau)^n}
 = \mathbb E\left[
 (7/\tau)^{(S_n)_+}(\tau/9)^{(-S_n)_+}
 \right]. \tag{3}
$$

The mean difference is $\mu=\tau f'(\tau)/f(\tau)$. It is zero at an interior minimum, nonnegative at seven and nonpositive at nine. In all three cases, the negative logarithm of the integrand is at most $\log(9/7)|S_n-n\mu|$. If $\sigma$ is the standard deviation of one difference, Jensen and Cauchy–Schwarz give

$$
 f(\tau)(7/9)^{\sigma/\sqrt n}\le\alpha(P(G,H)^n)^{1/n}\le f(\tau).
$$

This proves (2) with a computable convergence estimate. With both signs of $i-j$ present, the expectation in (3) is strictly below one at every finite length, including at endpoint minima.

## 3. Rational values

Take $P(X,Y)=13X+X^2+25Y$. The graph has $38\cdot63+63^2=6363$ vertices. Its first three independence numbers are $315$, $113225$ and $39524625$. The strictly convex function $13x+x^2+1575/x$ has derivative zero at $15/2$ and value $1455/4$ there. In particular the two individual capacities are integers, but evaluating this polynomial at their individual capacities gives only 315.

For an arbitrary denominator $d\ge2$ set $u=7d+1$. For each $1\le k<d$ take

$$
 P(X,Y)=(63d^2-2ku)X+dkX^2+u^2Y .
$$

All three coefficients are positive. The minimum is at $x=u/d$ by differentiation and strict convexity, with value

$$
 126du-ku^2/d .
$$

Its fractional part is $1-k/d$ and its value is below $1000d^2$. Adding isolated vertices realizes all larger values having this fractional part by (2). Positive integer capacities are immediate.

## 4. Arbitrary algebraic degree

For every $m\ge2$ choose an integer $a$ strictly between $7^m$ and $9^m$ congruent to two modulo four. Take

$$
 P(X,Y)=63X^{m-1}+(m-1)aY .
$$

The derivative changes sign at $\tau=a^{1/m}$, giving capacity $63m\tau^{m-1}$. Eisenstein at two gives $[\mathbb Q(\tau):\mathbb Q]=m$. Since $\tau=a/\tau^{m-1}$ the capacity generates the same field.

All constructions admit connected versions. Add one universal vertex to a nonempty graph. In every power, replacing the universal letter by any one fixed original vertex preserves every pair's separating coordinate, since a separating coordinate never contains that universal letter. Thus all independence numbers and the capacity are unchanged.

## 5. Finite checks

The [accompanying script](Checks.md) checks the Petersen adjacency identity and bounds through power 60. It verifies the two seven-element sets, the binary factorization and the two-walk identity. It uses the Universal Engine graph solver to count the separated ordered pairs in both projections and in their union on the diagonal code, obtaining $1890$, $2016$ and $3906$. It also computes finite independence numbers by (1) and checks all fractional-part formulas through denominator 100. The arbitrary-length assertion uses the proof above.
