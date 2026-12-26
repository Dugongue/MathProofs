# A rank transition in the Pinsker factors of relative powers

Fix a prime power $q$, integers $1\le r<m$, and any infinite odometer $Z$. There is a **single** ergodic stationary process $X$ on $\mathbb F_q^m$ of entropy and support entropy $r\log q$ with Pinsker factor $Z$ for which the following holds.

For every surjective linear map $A$ of rank $1\le k\le r$, the sequence $Y=AX$ is independent uniform over time and independent of $Z$. Draw $s$ copies $X^1,\ldots,X^s$ independently conditional on the same $(Z,Y)$, for any finite $s\ge2$ or countably infinitely many. This is the relative power over $(Z,Y)$. It is ergodic. Its Pinsker factor is exactly

$$
\begin{cases}
Z & k<r,\\
(Z,X^2-X^1,X^3-X^1,\ldots) & k=r .
\end{cases}
$$

At rank $r$ the extra difference processes are conditionally independent given $Z$, have zero entropy and have nonatomic laws given $Z$. One may prescribe any family of sets of integers with uniformly sublinear counts on intervals as in the [companion theorem](Pinsker.md). On each set separately each difference has independent uniform symbols in $\ker A$ given $Z$. This includes the squares. The rank $r$ power still has entropy $r\log q$, even for infinitely many copies.

For example, one sequence of triples of bits has entropy two bits per step. Share the odometer and any one nonzero linear reading between two copies, and their entire zero-entropy information is the odometer. Share the odometer and any two linearly independent readings instead, and the difference of the triples gives a new zero-entropy process with fresh fair bits along the squares.

## 1. Linear block laws

We give the construction so that both sides of the transition refer to the same law. Use the odometer grids of Section 1 of [the companion proof](Pinsker.md), with no extra context. Start with $C_0=\mathbb F_q^m$ at length one. On each aligned block of length $L_j$ the law will be uniform on a linear subspace $C_j$ of dimension $d_j$, where

$$
r<d_j/L_j\le r+1/j\quad(j\ge1).
$$

Choose an integer $P>m$. At step $j$ write $L=L_{j-1}$, $N=L_j=cL$. Our initial parent space is $C_{j-1}^c$. Preserve the distributions of the following linear observations under its uniform law.

1. Read any one rank $k$ map $A$ on the entire parent, upgrading it to full symbols on an allowed exceptional pattern restricted to this interval and at up to two extra sites. Record jointly any at most $j+4$ complete children. Include empty patterns and the option of recording the children alone.
2. For each $i<j$ record the full aligned level $i$ blocks at any one residue modulo $P$ among the level $i$ blocks in the parent. Do this alone and also jointly with each constant reading of rank $k<r$ throughout the parent.

Here maps have target $\mathbb F_q^k$, so there are finitely many. The unaugmented readings with exceptional sites have independent uniform outputs by restriction to children, inductively. The full children in rule 1 need not be independent of overlapping outputs. It is their **joint image** that is preserved. Likewise rule 2 preserves a product of joint laws of the selected level $i$ blocks and their own readings, with independent readings elsewhere. This follows by restricting the residue to each child, which gives a shifted residue or selects a whole child. Without a reading it just preserves a product of block laws.

Let $D$ be the sum of the cardinalities of all the images. For fixed $j,L$ as $c$ grows, rule 1 costs at most $q^{rN+o(N)}$ by the sparse pattern count in the companion proof and the polynomial choice of children. For rule 2 the cost per choice is at most

$$
q^{(r-1)N+mL_i\lceil N/(PL_i)\rceil}.
$$

Thus $D\le q^{rN+o(N)}$ since $m/P<1$.

Choose $d=d_j$ coprime to $c$ with $d/N$ in a fixed closed interval of positive length strictly inside

$$
(r,\min(d_{j-1}/L,r+1/j)).
$$

Such a choice exists for all sufficiently large available $c$. An interval of length $\delta c$ contains $\delta\varphi(c)+O(2^{\omega(c)})$ integers coprime to $c$ by inclusion-exclusion, where $\omega$ counts distinct primes. The ratio $\varphi(c)/2^{\omega(c)}$ tends to infinity since the factors $p^{v_p(c)-1}(p-1)/2$ in its product are at least two for $p\ge5$, and a bounded product bounds all primes and exponents.

Choose $d$ independent uniform vectors of the parent space. Each nonzero functional on an observation image annihilates all their images with probability $q^{-d}$. Since $Dq^{-d}<1$ for large $c$, some span maps onto every image. Extend that span to dimension $d$ inside the parent space. Uniform measure on the resulting $C_j$ has all the required distributions, by equal fibre sizes.

## 2. Grids, readings and conditional laws

Fill aligned blocks independently at a large top level with their uniform laws over the Haar odometer. The downward argument of Section 4 of the companion proof applies because rule 1 retains the joint distributions with selected children. In particular, given $Z$, any at most $i+5$ distinct aligned level $i$ blocks are independent uniform on $C_i$. This stabilizes finite windows and defines a stationary limit. Given $(Z,Y)$ these same blocks are independent uniform on the respective fibres of $A$ inside $C_i$, by first retaining the reading on any finite collection of covering top blocks and then conditioning on increasing reading windows. Equivalently one can check the joint identity against any fixed finite reading cylinder before taking the limit. Rule 2 also gives independence on every stride $P$ of level $i$ blocks given $Z$, and given $(Z,Y)$ when $k<r$.

The phase is recoverable from the symbols. Given the child grid, suppose all splices of a suffix of length $c-u$ children and a prefix of length $u$ children from two words of $C_j$ were in $C_j$, with $0<u<c$. Equal inputs give rotational invariance by $u$ and hence by $g=\gcd(u,c)$. Taking one input zero and undoing the rotation gives invariance under projection onto the first $u$ children, zeroing the rest. Group children into $c/g$ consecutive groups of size $g$. All cyclic intervals of $u/g$ groups now give such projections. Intersecting those containing one group isolates it, since the complementary intervals cover every other group. Composing the projections isolates each group, and rotation identifies their projected subspaces. Thus $C_j$ is a direct product of $c/g$ equal spaces, contrary to $\gcd(d_j,c)=1$.

So some splice is forbidden at every false offset. Disjoint consecutive pairs give pairwise independent trials given the phase with fixed positive success probability, hence detect the false offset almost surely by the variance bound. Induction recovers every grid. The word count and reading lower bound of Section 4 of the companion proof give both entropies $r\log q$. Its Section 5 applied to rule 2 gives Pinsker factor $Z$.

The conditional independence of any $i+5$ blocks given $(Z,Y)$ implies relative mixing of all orders by covering sufficiently separated cylinders as in Section 6 of the companion proof. This holds in each relative power too, since given $(Z,Y)$ the copies are independent, and cylinders involve finitely many copies. The common factor is ergodic. Indeed it is the product of an ergodic rotation and an independent uniform shift, with mixing on the latter verified on cylinders. Thus each relative power is ergodic.

## 3. The difference processes

Write $D^l=X^l-X^1$ for $l\ge2$ and

$$
K_i=C_i\cap(\ker A)^{L_i}.
$$

Given $(Z,Y)$ on any fixed finite window, cover the window by at most two large aligned level $i$ blocks. The copies on these whole blocks are independent uniform on the same product of affine fibres. Subtracting the first copy from the others is a bijection onto the first fibre product times copies of the product of the corresponding kernels. Thus the differences are independent of the first copy and of one another given $(Z,Y)$, with laws depending only on $Z$. Windows and finite collections of copies suffice. In particular given $Z$ the system in these coordinates has conditionally independent components $X^1,D^2,D^3,\ldots$.

On any prescribed sparse set the original full symbols conditional on $(Z,Y)$ are independent uniform on their site fibres. This follows by testing finite subsets jointly with arbitrarily long reading windows using rule 1. Subtraction gives the asserted uniform kernel symbols for differences. If needed, add the squares to the family at the outset, ensuring nonatomic conditional laws.

## 4. Exact Pinsker computation

For $k<r$, rule 2 gives independence along each stride $P$ given $Z$ for the first copy. For the differences, on any finite collection along that stride the conditional fibre calculation of Section 3 applies to the whole collection by rule 2 with the reading. Hence the corresponding tuple of blocks across any finite number of copies is independent along the stride given $Z$. Apply the entropy argument in Section 5 of the companion proof to this finite tuple and then approximate cylinders. It gives precisely $Z$ as the Pinsker factor of the power.

For $k=r$ the map on $C_i$ is onto the full reading space, so $\dim K_i=d_i-rL_i=o(L_i)$. Each difference is supported on concatenations of $K_i$ up to a common grid offset at every level. The same word count gives support entropy zero. Hence the field $G$ generated by the differences and $Z$ has entropy zero, first for finite joins by subadditivity and then for countable joins by approximation. Write $\Pi$ for the Pinsker field of the power, so $G\subseteq\Pi$.

For the **first copy alone**, the stride independence given $Z$ still holds in the power. Apply Section 5 of the companion proof with the Pinsker field of the whole power. It gives

$$
\mathbb E[f(X^1)\mid\Pi]=\mathbb E[f(X^1)\mid Z]
$$

for every bounded measurable $f$. Multiplication by bounded $G$-measurable functions now shows that conditional expectation onto $\Pi$ maps a dense family into $L^2(G)$, since the first copy and the differences determine all copies. Therefore $\Pi=G$. The power has entropy $r\log q$ by the first-copy lower bound and subadditivity with $G$.

Finally the new factor is strictly larger than $Z$ by the conditional law on squares. In fact it strictly increases with each added copy, since the next difference is conditionally independent of all previous ones given $Z$ and is conditionally nonatomic.
