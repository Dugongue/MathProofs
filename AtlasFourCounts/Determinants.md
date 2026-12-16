# Counting sign matrices with variable Gram entries and computing the maximal determinant

**Research proof for independent review.** For a sign matrix $A$ with $t\le n$ labelled rows $a_i$ of length $n$, put

$$
E_i=\sum_{j\ne i}\langle a_i,a_j\rangle^2,\qquad E(A)=\sum_i E_i.
$$

**Theorem 1.** Fix $0\le\delta<1$. Uniformly in $t\le n$, the number of such arrays with $E(A)\le n^{2+\delta}$ is at most

$$
\exp\big(O_\delta(n^2/\log n)\big).
$$

**Theorem 2.** For each positive integer $n$ one can compute the maximum absolute determinant $D(n)$ among sign matrices of order $n$, count its labelled maximizers and list them in deterministic polynomial space and $\exp(O(n^2/\log n))$ bit operations including output time. For every fixed $0<\epsilon<1/2$ the same time bound with an $\epsilon$-dependent constant holds for listing all matrices with squared determinant at least $2^{-m}n^n$ for any supplied integer $0\le m\le n^{1/2-\epsilon}$.

The algorithm addresses the computational aspect of [the Hadamard maximal determinant problem](https://arxiv.org/abs/2104.06756). It gives neither a classification of extrema nor an answer to the Hadamard conjecture. The main issue is the simultaneous count over all allowed Gram matrices. The proof adapts the lattice potential and dyadic encoding of [Benedek Blackthorn, *An upper bound of exp(O(n²/log n)) on the number of Hadamard matrices*](https://hexagonmath.org/pdf/2612.00850v1). The fixed-Gram result there cannot simply be multiplied by the number of possible Grams here. We use two different vectors for the primal and dual measurements of each row. A fresh block of digit coordinates absorbs the unknown correlations, and restarting the selection at every scale allows the digit base to grow.

## 1. A lattice estimate

All logarithms are natural unless a base is indicated. On rational subspaces $V$ of $\mathbb R^N$ write $L(V)=V\cap\mathbb Z^N$ and, for $R\ge2$, put

$$
p(V)=\log\det L(V)-(\dim V)\log R.
$$

The determinant denotes covolume in the span and equals one in dimension zero. For a rational $W$ let $\Phi(W)$ minimize $p(V)$ over rational $V\subseteq W$ and let $U(W)$ be the largest minimizer. These exist since the integer exterior coordinates of a lattice basis have norm the covolume, which is at least one. Thus $p(V)\le0$ gives only finitely many possible subspaces. Moreover

$$
p(V\cap V')+p(V+V')\le p(V)+p(V').
$$

Indeed, extend an integral basis of the intersection lattice to one on each side by primitivity. Project away the intersection and bound the combined volume by the product of the two volumes. Saturating the sum lattice only decreases its covolume. The inequality gives closure of minimizers under sums. Applying it to the largest minimizers for $W'\subseteq W$ also gives $U(W')\subseteq U(W)$, by minimality on the intersection and maximality on the sum.

For $U=U(W)$ put

$$
Q=\operatorname{proj}_{W\cap U^\perp} L(W),\qquad
\Lambda=R L(U)^*.
$$

Here the dual is taken inside $U$. Both $Q/R$ and $\Lambda$ are weakly stable, meaning every nonzero sublattice has covolume at least one. For rational $Z\subseteq W\cap U^\perp$ and $Y\subseteq U$ the identities are

$$
\log\det((Q/R)\cap Z)=p(U+Z)-p(U),\qquad
\log\det(\Lambda\cap Y)=p(U\cap Y^\perp)-p(U).
$$

For the first, extend a basis of $L(U)$ to one of $L(U+Z)$ and project the remaining basis vectors. For the second, project $L(U)$ onto $Y$ by the same calculation and take its dual. Both differences are nonnegative. These tests suffice by taking the span of a sublattice and saturating it.

We use [Blackthorn, Proposition 2.3](https://hexagonmath.org/pdf/2612.00850v1#page=4). For a weakly stable lattice of rank at most $N$, the number of points in a ball of radius $r$ is at most

$$
2\binom{N+d}{d},\qquad d=\lceil4\pi e r^2\rceil.
$$

## 2. The two measurements

Choose fixed constants

$$
\delta/2<\theta<\beta a,\qquad 0<\beta<1,\qquad
0<a<1/2,\qquad b>0,\qquad 2a+3b<1.
$$

These choices are possible for every $\delta<1$. Store in full all rows with $E_i>n^{1+2\theta}$ and record their indices. There are at most $n^{1+\delta-2\theta}$ such rows, so the cost is $o(n^2/\log n)$ in log count. Call the remaining rows light.

At one scale $2\le R\le 2(\log n)^K$, with $K$ fixed later, take

$$
M=\lceil R^\beta\rceil,\quad
\ell=1+\left\lceil\frac{\theta\log n}{\log M}\right\rceil,\quad
v=(1,M,\ldots,M^{\ell-1}),\quad N=\lceil Cn\rceil .
$$

The constant $C$ is chosen below. After the first $n$ coordinates we use disjoint blocks of length $\ell$. Initially $W=\mathbb R^N$. Each chosen anchor row $a_i$ uses the next block, and its normal $c_i$ has first part $a_i$, that block equal to $v$, and zeros elsewhere. Intersect $W$ with $c_i^\perp$ when choosing it.

For a remaining light row $x$, form $c(x)$ by the same rule with the next unused block. Put $W'=W\cap c(x)^\perp$, $U'=U(W')$ and

$$
k=\dim U-\dim U',\qquad d=\Phi(W')-\Phi(W).
$$

Choose any remaining light row with $k\ge n^b$ or $d\ge a\log n$ as the next anchor, continuing until neither condition holds for any remaining row. The count of anchors is bounded by

$$
m\le N n^{-b}+\frac{N\log R}{a\log n}.
$$

Indeed dimension decreases by at most $N$ in total and $\Phi$ increases within $[-N\log R,0]$. There is always a block for the next test. Uniformly over the scales,

$$
\frac{(m+1)\ell}{N}\le \frac{\theta}{a\beta}+o(1)<1-\frac1C
$$

for sufficiently large $C$ and $n$. This bound applies after any partial sequence of choices.

For the final anchor list form a second vector $z(x)$ whose first part is $x$. In each used block put the signed base-$M$ digits of $-\langle a_i,x\rangle$, leaving the last digit unrestricted in magnitude. All unused blocks are zero. This means expanding the absolute value by division with remainder for $\ell-1$ steps and applying its sign to the remainders and final quotient. Then $z(x)\in L(W)$ and

$$
\|z(x)\|^2\le n+N M^2+E_x/M^{2(\ell-1)}
=O(nR^{2\beta}),\qquad \|c(x)\|=O(\sqrt n).
$$

The second bound follows from $M^{\ell-1}\le M n^\theta$ and $\theta<1/2$.

The two records for $x$ are

$$
\operatorname{proj}_{W\cap U^\perp}z(x),\qquad R\operatorname{proj}_U c(x).
$$

**They determine the row without any Gram entries.** Indeed equality of the first records implies $z(x)-z(y)\in U$. Equality of the second records implies $c(x)-c(y)\perp U$. Their inner product is exactly $\|x-y\|^2$ because the candidate normal always uses the same fresh block. It follows that $x=y$.

## 3. Catalogue sizes and restarts

After division by $R$, the first record belongs to $Q/R$ in a ball of radius $O(\sqrt n/R^{1-\beta})$. The binomial estimate gives log count

$$
O\left(\frac{n\log(3R)}{R^{2(1-\beta)}}\right).
$$

The second record lies in $\Gamma=\Lambda\cap(U')^\perp$, of rank $k<n^b$ and determinant $\exp(d)<n^a$ by the second covolume identity. The subspace $U'$ may depend on the unknown row. Here is a bound on all possible spans. If $k>0$, project $\Gamma$ away from the span of the vectors already chosen, starting with none. The projected covolume is at most $n^a$ because the saturated lattice removed has covolume at least one. By Minkowski's first theorem and the cube inside a Euclidean ball there is a nonzero projected vector of length at most $2\sqrt k\,n^a$. Lift it and reduce its components in the previous Gram–Schmidt directions in reverse order, by subtracting integer multiples of earlier vectors. Each residual component is at most half the corresponding orthogonalized length. Continuing gives $k$ independent vectors of $\Lambda$ of length at most $3k n^a$ spanning $\Gamma$ over the reals.

The binomial estimate for $\Lambda$ now bounds the log count of possible lists by $O(n^{2a+3b}\log n)$, including all possible $k$ and the empty list. In any one span, unit separation and volume comparison give at most $(1+O(R\sqrt n))^k$ possible records. Consequently for some $\eta>0$ the second log count is $O(n^{1-\eta})$. This estimate only uses the known anchors and the terminal conditions.

Use scales $R_j=2^{j+1}$ from $j=0$ up to the first $J$ with $R_J\ge(\log n)^K$, choosing $2K(1-\beta)>2$. **Restart from the empty anchor list at each scale.** Record the ordered indices at each scale at total cost $O(n\log n\log\log n)$. At scale zero there are $O(n/\log n)$ anchors, stored in full. At each later scale at most $O(n(1+j)/\log n)$ anchors are required. Each was either already known or had a record in the preceding terminal catalogue. This remains true when the new digit base and the new block lengths differ. Thus their first-record costs sum to at most

$$
O\left(\frac{n^2}{\log n}\right)
\sum_{j\ge1}(1+j)^2 2^{-2j(1-\beta)}
=O\left(\frac{n^2}{\log n}\right).
$$

The last catalogue encodes all remaining rows within the same cost. Second records over all stages cost at most $O(n^{2-\eta}\log\log n)$. The catalogues are used for counting only. This proves Theorem 1.

## 4. Exact computation

For an integer $m\ge0$ keep a prefix $A$ of $t$ consecutive initial rows exactly when

$$
2^m\det(AA^\top)\ge n^t.
$$

Start empty and try every possible next sign row. Gram–Schmidt shows that each extension multiplies the Gram determinant by at most $n$, so every passing prefix has passing ancestors. At height $n$ a passing matrix dominates every failing one in absolute determinant.

For a passing prefix the positive eigenvalues $\lambda_i$ of $AA^\top/n$ sum to $t$ and satisfy

$$
\sum_i(\lambda_i-1-\log\lambda_i)\le m\log 2.
$$

Since $x-1-\log x\ge(x-1)^2/(2\max(1,x))$ by integration, the largest eigenvalue is $O(1+m)$ and

$$
E(A)=n^2\sum_i(\lambda_i-1)^2=O(n^2(1+m)^2).
$$

For $m=O(n^{1/2-\epsilon})$ Theorem 1 applies, for example with $\delta=1-\epsilon$. The cost of testing $2^n$ extensions per passing node and $n$ levels is absorbed by the bound. Integer determinant tests take polynomial bit cost by fraction-free elimination. Depth-first traversal takes polynomial space.

To compute the maximum, try $m=0,1,2,4,8,\ldots$ until a full matrix passes. Such a stage exists because the sign vectors span. For large $n$, the Hadamard order gap $g$ below $n$ is $O(n^{1/6})$ by Livinskyi's result as used by [Brent, Osborn and Smith](https://arxiv.org/pdf/1501.06235#page=3). Starting with that Hadamard matrix of order $h=n-g$, append $g$ rows and columns. Set the off-diagonal new entries arbitrarily. The product of the $g$ new diagonal variables has coefficient $\det H$ in the determinant, so averaging against this product over independent signs gives $D(n)\ge h^{h/2}$. Consequently the first successful $m$ is $O(1+n^{1/6}\log n)$, well within the proved range. Keep the largest absolute determinant and its multiplicity, then traverse again to output all ties. This proves Theorem 2.

The order of the exponent is sharp for this prefix traversal. For sufficiently large multiples of four, Blackthorn's Theorem 4.4 gives $\exp(\Omega(n^2/\log n))$ orthogonal sign prefixes at a height of order $n/\log n$. Every one passes at every stage. This lower bound concerns the traversal, leaving open faster methods for determining $D(n)$ alone.

## 5. A change at cubic energy

For every fixed $c>0$, at powers of two the number of square arrays with $E(A)\le c n^3$ is $\exp(\Theta_c(n^2))$. To see the lower bound, start with a Sylvester matrix, obtained by taking grouped matrix powers of the two by two Hadamard matrix. Flip each entry independently with probability $0<p<\min(c/16,1/2)$. Each off-diagonal inner product has mean zero by orthogonality. Its variance is $n(1-(1-2p)^4)\le8pn$ by independence across columns. Thus the expected energy is at most $8pn^3$. Markov's inequality puts more than half the mass below the prescribed threshold. No outcome has probability greater than $(1-p)^{n^2}$. Counting all sign matrices gives the other bound. In particular the endpoint $\delta=1$ in Theorem 1 would fail even with an arbitrarily small fixed leading constant.

[Overview and companion proofs](README.md)
