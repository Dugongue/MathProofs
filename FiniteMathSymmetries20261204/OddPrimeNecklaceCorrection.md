# The sign of the prime-alphabet necklace correction

Let $G$ be a finite abelian group of order $m$, with a symmetric perfect character pairing. Let $p$ be an odd prime. A word $f:G\to\{0,\ldots,p-1\}$ has weight $\sum_x f(x)$ and residue $\sum_x xf(x)$ in $G$. Let $R(k,r)$ count words of weight $k$ and residue $r$, and let $O(k,r)$ count translation orbits of weight $k$ whose stabilizer is annihilated by the character of $r$ under the pairing.

**Theorem.** If $p\nmid m$, $p\nmid k$, or $k\in\{0,(p-1)m\}$, then $O(k,r)=R(k,r)$ for every residue. In the remaining cases with $\gcd(m,k)$ odd, the counts differ at **every** residue. Their difference has the sign

$$
\operatorname{sgn}\bigl(O(k,r)-R(k,r)\bigr)
=(-1)^{k+1}
\begin{cases}
1 & r\in pG,\\
-1 & r\notin pG .
\end{cases}
$$

This gives a closed residue-by-residue classification, including noncyclic groups and alphabets of every odd prime size. For a finite circle source of odd length $m\ge5$, the ternary case applies to vertex-label maps of unsaturated winding $w$ into a cycle of length $n\ge4$. There the weighted count fails at every residue exactly when a joint source-target rotation stabilizer of order three can occur in that winding. [Dougherty-Bliss and Elizalde, Problem 5.6](https://arxiv.org/abs/2603.15830)

## Character comparison

For $g$ of order $d$, the word generating polynomial fixed by translation by $g$ is $(1+X^d+\cdots+X^{(p-1)d})^{m/d}$. Weight its contribution by the conjugate of the pairing of $r$ and $g$ and average over $g$. An orbit contributes one exactly when its stabilizer is annihilated, by character orthogonality on the stabilizer. This computes $O$.

For $R$, use the same character average on the weighted sum over positions. For a character of order $d$, each $d$-th root occurs $m/d$ times. The local product is

$$
\prod_{\zeta^d=1}\sum_{a=0}^{p-1}\zeta^a X^a
=\frac{(1-X^{pd/b})^b}{1-X^d},\qquad b=\gcd(p,d).
$$

For $p\nmid d$ this equals the fixed-word polynomial before its $m/d$-th power. For $p\mid d$ it is $(1-X^d)^{p-1}$. Thus, putting $s=p-1$, the difference times $m$ is a sum over the occurring orders $d$ with $p\mid d\mid k$. The summand is the character sum over order $d$ multiplied by

$$
\Delta_d=[X^{k/d}](1+\cdots+X^s)^{m/d}
       -(-1)^{k/d}\binom{sm/d}{k/d}.
$$

If $p\nmid m$ or $p\nmid k$ the sum is empty. At the endpoints there is only a constant word. Its stabilizer is $G$, and its residue is zero because the sum of the elements of any finite abelian group has order at most two and $p-1$ is even.

## A binomial comparison for the interior

For $0<j<sL$ set $T(L,j)=[X^j](1+\cdots+X^s)^L$ and $B(L,j)=\binom{sL}{j}$. Then $T(L,j)\le B(L,j)/2$. To see this, group the binary positions into $L$ blocks of size $s$. A digit strictly between $0$ and $s$ gives at least $s\ge2$ ways to choose the positions in its block, so a word containing such a digit always contributes at least two to $B$. A word of extreme digits contributes one. When these occur, write $j=sa$ with $1\le a<L$. The number of extreme words is $\binom La$. If $s=2$, the words with exactly two digits one number $\tfrac12a(L-a)\binom La$, and each contributes four to $B$. Their excess above two balances the deficit of the extreme words. If $s\ge4$, change one zero to one and one $s$ to $s-1$. There are $a(L-a)\binom La$ distinct modified words, since the two changed positions are identifiable and recover the original word. Each contributes at least four to $B$, again balancing the deficit.

All contributing $d$ are odd, so each $\Delta_d$ is nonzero and has sign $(-1)^{k+1}$. To compare the magnitudes, take any contributing $d>p$ and put $d=pe$, $L=m/d$, $j=k/d$. Here $e$ is odd and $e\ge3$. The bound on $T/B$ and the common parity of $j$ and $ej$ give

$$
\frac{|\Delta_p|}{|\Delta_d|}
\ \ge\ \frac12\frac{\binom{seL}{ej}}{\binom{sL}{j}}
\ \ge\ \frac{\binom{seL}{e}}{2sL}.
$$

For the second bound put $N=sL$. The binomial ratio $\binom{eN}{ej}/\binom Nj$ is symmetric under $j\mapsto N-j$ and increases up to the middle. Indeed the quotient of consecutive ratios at $j+1$ and $j$ is

$$
\frac{j+1}{N-j}\prod_{t=1}^e\frac{e(N-j)-t+1}{ej+t}.
$$

Cancel the outside factor with the first numerator and last denominator. For $j<N/2$, each remaining numerator is at least each remaining denominator, since $N$ is even and $N-2j\ge2$. The minimum interior ratio is therefore at $j=1$.

If $N\ge4$, the lower bound evaluated at $e=3$ is $(3N-1)(3N-2)/4> (9/2)N\ge 3(s+1)L$. The first inequality follows by expanding the quadratic for $N\ge4$, and the last follows from $s\ge2$. Also $\binom{(e+1)N}{e+1}\ge N\binom{eN}{e}$ by choosing one element in the new block. Therefore the lower bound divided by $e$ is nondecreasing, and the ratio exceeds $peL=m$ for all relevant $e$. If $N=2$, then $p=3,L=1$. Evaluating at $e=5$ gives the same strict bound for $e\ge5$. The only residual case is $m=k=9$, where direct evaluation gives $|\Delta_p|=27=9|\Delta_d|$. In every case $|\Delta_d|\le|\Delta_p|/m$.

## Dominance at each residue

The order-$p$ character sum is $|G[p]|\mathbf 1_{r\in pG}-1$. Indeed the annihilator of the $p$-torsion subgroup is $pG$, by inclusion and the equality of the indices. This sum is always nonzero when $p\mid m$. The combined absolute value of all terms of higher order is at most $(m-|G[p]|)|\Delta_p|/m<|\Delta_p|$, by bounding each contributing character by one in modulus. The order-$p$ term therefore determines the claimed sign.

For the circle application, a map's increments form a cyclic word over $\{-1,0,1\}$ with total $nw$, and one target label determines the rest. After quotienting by target rotations, source rotations act by translation on this word. A source rotation fixes the increments exactly when it can be compensated by a target rotation. A stabilizer of order three occurs exactly when three equal increment blocks can be used, equivalently $3\mid m,nw$. For the reverse implication choose a block of length $m/3$ and increment sum $nw/3$, possible by unsaturation, and repeat it. Adding one to each increment gives ternary weight $k=m+nw$ and exactly the comparison above at $p=3$. Since $m$ is odd, the sign is $(-1)^{nw}$ on $3G$ and its opposite off $3G$.
