# The sharp universal constant for worst Cayley diameter

Engun Bayasgalan asks at the end of [Finite groups of uniform sublogarithmic diameter, §4](https://arxiv.org/pdf/2612.47020#page=10) for the optimal asymptotic constant in the universal lower bound. With $\Delta(G)$ the maximum undirected Cayley diameter over generating sets, the answer is

$$
\liminf_{|G|\to\infty}\frac{\Delta(G)\log\log |G|}{\log |G|}=1.
$$

The upper examples are class-two finite 2-groups. We record independent bits by the positions of letters in a walk, then project the commutators to a smaller space. The projection has to work simultaneously in every basis. We allow it to miss most of the space initially and pay a small extra word length to cover the rest.

Use base-two logarithms, except for $\ln$. A generating set minimal under inclusion has size at most $\log |G|$ by successive doubling of subgroups. Counting padded words gives $|G|\le(2\log |G|+1)^{\Delta(G)}$, proving the lower asymptotic bound.

## The random group

Take $d$ large, $\ell=\log d$, $m=\lceil d\ell^5\rceil$, $V=\mathbb F_2^d$, $W=\mathbb F_2^m$. Choose a uniformly random linear map

$$
B\colon \bigwedge^2 V\longrightarrow W.
$$

In any fixed ordered basis of $V$ the images of the unordered pairs of distinct basis vectors are independent uniform vectors. The probability that $B$ is not onto is at most $2^{m-\binom d2}$ by testing all nonzero linear functionals on $W$.

Choose a bilinear $f$ with $f(v,u)+f(u,v)=B(v\wedge u)$, for instance by filling just the strictly upper triangle in one fixed basis. Give $V\times W$ the product

$$
(v,w)(u,z)=(v+u,w+z+f(v,u)).
$$

Bilinearity gives associativity, the identity is $(0,0)$ and the inverse of $(v,w)$ is $(v,w+f(v,v))$. The subgroup $W$ is central and swapping adjacent letters with projections $v,u$ costs the central factor $B(v\wedge u)$.

## Words with many distinct inversion patterns

Fix an arbitrary ordered basis of $V$ and any lifts of it as letters. Set

$$
s=\lceil3\sqrt m\rceil,\qquad b=\lfloor\ell-2\log\ell\rfloor,\qquad
k=b\left\lceil\frac{\lceil m/d\rceil+1}{b}\right\rceil,\qquad n=d-s-k.
$$

Reserve $s$ letters, take $k$ as markers and use the other $n$ as data letters. Write $L=nk$. For large $d$, $L\ge m$ since $dk\ge m+d$ and $(s+k)k=o(d)$. Also $L\sim m$ and $b\sim\ell$.

Split the markers into blocks of $b$. For each block walk once around a cyclic binary Gray code starting at zero, writing the marker for each flipped bit. Such a cycle follows by taking a reflected listing recursively, prefixing the forward and backward copies by 0 and 1 respectively. At each state before its outgoing flip, insert any assigned data letters in increasing index order. Assign each data letter exactly once in each block, independently choosing any of the $2^b$ states. Concatenate the blocks. Every word has the same multiplicities and length

$$
\frac{k}{b}(n+2^b)=(1+o(1))\frac m\ell.
$$

Compare with the reference word assigning every insertion to zero. For each pair of distinct letters record, modulo two, the change in the number of inversions between them. Regard this vector as an element of $\bigwedge^2 V$ in the basis of pairs. Adjacent interchanges show that the word differs from the reference value by $B$ applied to this vector.

The coordinate for a data letter and a marker equals the corresponding bit of its chosen state in that marker's block. Indeed the parity of the preceding flips gives that bit, and cross-block counts are fixed. Thus the set $A$ of difference vectors has size exactly $2^L$. It is independent of $B$ and the lifts, and uses no reserved letters. We need no control over inversions between data letters.

## A large image in every basis

Put $t=5d$ and $r=d$. If $|B(A)|<2^{m-t}$, one fiber has size greater than $M=2^{L-m+t}$. It contains at least $(M/2)^r$ ordered linearly independent $r$-tuples, since at each choice the span so far has size at most $2^{r-1}\le M/2$.

For any fixed independent tuple its images are independent uniform vectors, so the expected number of such tuples in $A$ with equal images is at most $2^{rL-m(r-1)}$. Markov's inequality bounds the failure probability by $2^{m-rt+r}$. There are fewer than $2^{d^2}$ ordered bases, so with probability tending to one every basis gives an image of size at least $2^{m-t}$.

## Filling the remaining gaps

For any basis of $W$ and any subset $S$ of density at least $2^{-t}$, let $D$ be the Hamming distance from a uniform point to $S$ in these coordinates. Changing one bit changes $D$ by at most one. The bounded differences inequality gives each one-sided tail at distance $a$ from the mean probability at most $\exp(-2a^2/m)$. Indeed the successive conditional expectations on revealing the bits have increments taking two opposite values of magnitude at most $1/2$, so their conditional exponential moments are at most $\exp(\lambda^2/8)$ by the power series for $\cosh$. Multiplying and optimizing gives the bound.

As $\Pr(D=0)\ge 2^{-t}$, we have $\mathbb ED\le\sqrt{mt\ln 2/2}$. With $R=\lceil d\ell^3\rceil$, this is $o(R)$, hence

$$
\Pr(D>R)\le\exp(-R^2/(2m))\le\exp(-c d\ell)
$$

for an absolute $c>0$ and large $d$.

Fix the ordered basis of $V$ and any candidate list $J$ of $m$ distinct basis pairs whose images might form a basis of $W$. Choose in advance $d$ pairs among the reserved letters outside $J$, possible since $\binom s2\ge m+d$. Expose all pair images except these $d$. This determines both $S=B(A)$ and the images of $J$. Consider only exposures for which $|S|\ge 2^{m-t}$ and the images of $J$ form a basis. The unexposed images remain independent and uniform.

For a fixed $w\in W$, the probability that none of these $d$ images $z$ has $w+z$ within distance $R$ of $S$ in the indicated basis is at most $\exp(-c d^2\ell)$. The union bound over target differences $w$, lists $J$ and ordered bases of $V$ costs at most

$$
2^m d^{2m}2^{d^2}=\exp(O(d^2)).
$$

Thus we can fix an onto $B$ having the large-image property and this covering property simultaneously. Taking the union over candidate lists avoids conditioning on an adaptively chosen basis.

## From differences to diameter

From any generating set choose letters lifting an ordered basis of $V$. Since $B$ is onto, some list $J$ works. Append to all the insertion words the same suffix of at most $d$ letters to match the desired projection in $V$. The central differences from the reference with that suffix are still precisely $S$. For the desired central difference $w$ choose an insertion word, one reserved pair and at most $R$ pairs in $J$ as above. Their commutators supply the correction, at cost at most $4(R+1)$ letters using inverses.

The suffix and corrections together cost $o(m/\ell)$. This proves $\Delta(G)\le(1+o(1))m/\ell$ uniformly over generating sets. Since $\log |G|=m+d\sim m$ and $\log(m+d)\sim\ell$, the asserted constant follows.
