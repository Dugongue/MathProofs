# Squarefree sums with simultaneous shifts and unique representations

[Erdős problem 1109](https://www.erdosproblems.com/1109) asks about the maximum size of $A\subseteq[1,N]$ with every sum $a+b$ squarefree, including $a=b$. Konyagin proved the lower bound $(\log N)^2\log\log N$ up to an absolute factor. We retain this order for any fixed locally admissible family of shifts and impose uniqueness of much longer sums. This is a construction. The subpolynomial upper bound in the problem remains open.

## Theorem

Write $L=\log N$ and $\ell=\log L$. Let $T\subseteq\{0,\ldots,N\}$ have size $1\le k\le L$. Suppose that for each prime $p$ there is an integer $r$ for which

$$
2r+t\not\equiv0\pmod{p^2}\qquad(t\in T).
$$

For all sufficiently large $N$ there exists $A\subseteq\{1,\ldots,N\}$ satisfying

$$
|A|\gg\frac{L^2\ell}{k\log(k+1)},\qquad
a+b+t\text{ is squarefree for all }a,b\in A,\ t\in T.
$$

Moreover, for $h=\lfloor L/(10\ell)\rfloor$, any two equal sums of $h$ elements of $A$ have identical multisets of summands. Repetitions are allowed. All constants are absolute. The local condition is necessary even for a singleton by taking $r$ to be its element.

For instance, $T=\{0,1,3\}$ works by taking $r=1$ at every prime. Thus all three squarefree values $a+b,a+b+1,a+b+3$ can be required at the original lower-bound order.

## Proof

The proof uses Konyagin's two-stage sieve. The modification for several shifts replaces the random choices between opposite residues by independent sets in graphs of bounded degree. Centering a progression count before estimating its second moment lets us work with local choices of variable size.

### Small primes

Fix a sufficiently small absolute $\eta>0$ and put

$$
y=\eta L\ell/\log(k+1).
$$

Uniformly in $k$, $\log y\sim\ell$. By the prime number theorem we can fix $\eta$ so that for all sufficiently large $N$,

$$
\pi(y)\log(k+1)\le L/2000.
$$

For each prime $p\le y$, call a residue $u$ modulo $p^2$ eligible if $2u+t$ avoids zero modulo $p^2$ for every $t\in T$. At primes $p\le 2\sqrt{k}$ retain just one eligible residue, chosen in advance. At the remaining primes up to $y$ retain all eligible residues as candidates. Call an integer admissible if it passes all these candidate restrictions.

There are at least $N^{0.998}$ admissible integers in $[1,N]$ for sufficiently large $N$. Indeed the fixed residues combine into one progression of modulus

$$
Q=\prod_{p\le 2\sqrt{k}}p^2=\exp(O(\sqrt{k}\log(k+1))).
$$

At each other prime at most $k$ residues are excluded, since these primes are odd. Inclusion-exclusion and the Chinese remainder theorem give the count

$$
\frac NQ\prod_{2\sqrt{k}<p\le y}(1-b_p/p^2)
+O((k+1)^{\pi(y)}),
$$

where $b_p\le k$ is the actual number excluded. Each factor has $b_p/p^2<1/4$, so the product is at least $\exp(-O(\sqrt{k}))$ by summing $k/n^2$ over integers $n>2\sqrt{k}$. This proves the count.

For each $2\sqrt{k}<p\le y$ form a graph on its eligible residues, joining distinct $u,v$ when $u+v+t$ vanishes modulo $p^2$ for some $t\in T$. Degrees are at most $k$. Give vertices independent continuous uniform labels in $[0,1]$. Select each vertex whose label is smallest in its closed neighborhood, then keep it with independent probability $(1+\deg u)/(k+1)$. All primes use independent randomness. This gives an independent set with each eligible vertex retained with probability $\theta=1/(k+1)$. Two vertices at graph distance greater than two have independent retention events, since the labels and coins they use are disjoint.

Let $S$ consist of admissible integers surviving every random selection. For all $x,z\in S$ and $t\in T$, no prime $p\le y$ has $p^2\mid x+z+t$. The equal-residue case follows from eligibility. Also

$$
\mathbb E|S|\ge N^{0.998}\theta^{\pi(y)}\ge N^{0.997}.
$$

### A simultaneous discrepancy estimate

We claim there is an outcome with $M=|S|\ge N^{0.99}$ and

$$
\left|\#\{x\in S:x\equiv r\bmod d^2\}-M/d^2\right|\le N^{0.7}
\tag{1}
$$

for every $d\le N^{1/20}$ with all prime factors greater than $y$ and every residue $r$ modulo $d^2$.

Write $X_z$ for the indicator of $z\in S$. Fix admissible $x$. At each prime $p\le y$ the conditional survival probability of $z$ at that prime given $X_x=1$ is a function $g_p(z)$ modulo $p^2$. At a fixed-residue prime this is simply a singleton indicator. Otherwise $g_p(z)=\theta$ except on the ineligible residues and the ball of radius two about $x$ in the graph. There are at most $k+1+k^2$ exceptional residues. Thus in either case $g_p$ is a constant plus a linear combination of singleton indicators with total absolute coefficient sum, including the constant, at most $(k+1)^4$.

By independence across primes, the product of these functions gives $\Pr(X_z=1\mid X_x=1)$. Expanding and combining congruences gives a linear combination of progression indicators with moduli coprime to $d$, of total absolute coefficient sum at most $(k+1)^{4\pi(y)}$. For

$$
w(z)=\mathbf 1_{z\equiv r\bmod d^2}-1/d^2
$$

the sum of $w$ over any such progression in $[1,N]$ has absolute value at most one, by cycling through residues modulo $d^2$. Consequently

$$
\left|\mathbb E\left[\sum_{z\le N}w(z)X_z\mid X_x=1\right]\right|
\le (k+1)^{4\pi(y)}.
$$

Multiplying by $w(x)\Pr(X_x=1)$ and summing over admissible $x$ bounds the second moment of the discrepancy by $N^{1.002}$. There are $O(N^{3/20})$ pairs $(d,r)$ to check. The probability of any failure in (1) is $O(N^{-0.248})$. Since $M\le N$ and $\mathbb E M\ge N^{0.997}$, the probability of $M\ge N^{0.99}$ is at least $(N^{0.997}-N^{0.99})/N$. This proves the claim.

### Extending a partial set

Fix such an $S$. Suppose we have chosen $B\subset S$ satisfying the theorem's two qualitative conditions and with

$$
|B|<m=\left\lfloor c\frac{L^2\ell}{k\log(k+1)}\right\rfloor
$$

for a sufficiently small absolute $c>0$. For every prime $p>y$ forbid the residues of $x$ making $2x+t$ or some $x+b+t$ vanish modulo $p^2$, where $b\in B$ and $t\in T$. The number $\rho_p$ of forbidden residues is at most

$$
R=k(m+1)\le 2cL^2\ell/\log(k+1)
$$

for sufficiently large $N$, uniformly since $k\le L$. In particular $R=O(L^3)$. Put $Z=L^6$ and $J=\lfloor L/(1000\ell)\rfloor$. The prime number theorem and partial summation give

$$
\frac{R}{y^2}\le \frac{2c\log(k+1)}{\eta^2\ell},
\qquad
\lambda=\sum_{y<p\le Z}\frac{\rho_p}{p^2}
\ll\frac{R}{y\log y}\ll \frac{cL}{\eta\ell}.
$$

Choose $c$ small enough that $R/y^2\le1/4$ and $\lambda\le J/100$. Hence

$$
V=\prod_{y<p\le Z}(1-\rho_p/p^2)\ge e^{-2\lambda}=N^{-o(1)}
$$

where the last expression denotes a lower bound.

We spell out both truncations of the sieve. Apply the Bonferroni inequalities to the forbidden events for $y<p\le Z$, stopping at $J$ and $J-1$ terms in degree. Each intersection of degree $j\le J$ is a union of at most $R^j$ classes modulo $d^2$ with $d\le Z^J\le N^{0.006}$. The same argument works after restricting $x$ to a specified residue modulo $q^2$ for a prime $Z<q\le N^{1/40}$, since $qd\le N^{0.031}$. Write $s=1$ in the unrestricted case and $s=q$ in the restricted case. By (1) the total error of replacing counts by their densities times $M$ in either truncation is at most

$$
N^{0.7}\sum_{j=0}^J (ZR)^j\le N^{0.72}.
$$

The two corresponding density truncations bracket $V/s^2$ by the same inequalities applied to independent events with probabilities $\rho_p/p^2$. Their difference is at most

$$
s^{-2}\lambda^J/J!\le s^{-2}(e/100)^J=o(V/s^2),
$$

using $V\ge e^{-J/50}$. Thus the count passing these primes is $(1+o(1))MV/s^2+O(N^{0.72})$, uniformly also in the additional residue.

It follows that the forbidden classes at $Z<q\le N^{1/40}$ remove at most

$$
O\left(MV R\sum_{n>Z}n^{-2}+RN^{1/40+0.72}\right)=o(MV)
$$

survivors. Larger primes need only be considered up to $\sqrt{3N}$ because the positive integers tested are at most $3N$. Their total cost, even in the whole interval, is at most

$$
R\sum_{N^{1/40}<n\le\sqrt{3N}}(N/n^2+1)
=O(RN^{39/40})=o(MV).
$$

Here $M\ge N^{0.99}$ and $V\ge N^{-o(1)}$. At least $MV/2$ choices of $x$ therefore pass every squarefree requirement.

Finally, exclude $B$ itself. In a new nontrivial equality of two $h$-term sums the multiplicities of $x$ must differ. Otherwise cancel the copies of $x$ and pad both shorter sums by a common element of $B$ to use uniqueness in $B$. If $B$ is empty there is no nontrivial equality. With differing multiplicities each pair of ordered strings over $B$ and a placeholder determines at most one $x$. This excludes at most

$$
(|B|+1)^{2h}\le (L^3)^{2h}\le N^{3/5}
$$

further choices. A valid extension exists. Starting from the empty set and iterating gives the asserted size and uniqueness.

## Reference

S. V. Konyagin, [Problems on the set of squarefree numbers](https://www.mathnet.ru/eng/im486), *Izvestiya Mathematics* **68** (2004), 493–520, Theorem 3 and Sections 4, 6 and 7.
