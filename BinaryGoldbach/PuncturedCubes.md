# Simultaneous prime pairs around every even center

**Theorem.** Fix a positive integer $d$ and any sufficiently small fixed $\epsilon>0$. Put $\alpha=7/120+\epsilon$. For every sufficiently large even $N$, there are $\gg_{d,\epsilon}N^{d\alpha}$ tuples of positive even directions $h_1,\ldots,h_d$ with $\sum h_i\le N^\alpha$ such that the $3^d$ integers

$$
N+\sum_{i=1}^d e_i h_i,\qquad e_i\in\{-1,0,1\},
$$

are distinct and all except possibly the center have prime representations from a common set of $4(2^d-1)$ distinct primes. For a nonzero vector $e$, let $i$ be its first nonzero coordinate. There are at least $2^{z(e)}$ distinct unordered representations from that set, where $z(e)$ counts zero coordinates strictly after $i$.

This is an unconditional theorem about a punctured cube. The proof supplies no representation for $N$. The size of the common set is optimal up to an absolute factor for these multiplicities. Different targets use different unordered pairs, and the required number of pairs is $2\sum_{i=1}^d4^{d-i}=2(4^d-1)/3$.

## Short interval input

Choose a small $\xi>0$ with $(21/40+\xi)(1/9+2\xi)=\alpha$. Take $X$ solving $X-X^\alpha/2=N$, which exists uniquely for large $X$ by monotonicity. Put $Y=X^{21/40+\xi}$, $H=X^\alpha$, $I=(Y,2Y]\cap\mathbb Z$, $M=|I|$, and $L=\lfloor H/(4d)\rfloor$.

We use the quantitative conclusion in the proof of [Grimmelt, Goldbach numbers in short intervals, Section 5](https://arxiv.org/pdf/1910.05187). For any fixed $B>0$, outside $O_B(H/\log^B X)$ exceptions among even $u\in[X-H,X]$,

$$
|\{p\in I:p,\ u-p\text{ prime}\}|\gg Y/\log^2 X. \tag{1}
$$

Here is how the restriction to $I$ enters. In Proposition 2.1 of that work use the prime log weights restricted to $(X-3Y,X-Y]$ and $(Y,2Y]$ respectively. They still majorize the two minorants by Lemma 5.1, and their squared norms are $O(Y\log^2 X)$. The Fourier comparisons in that proof involve the minorant and its models and are unchanged. Thus the same convolution lower bound $\gg Y$ on pages 13–14 applies with these supports. Dividing by $\log^2 X$ gives (1).

## Counting configurations

Choose each $h_i$ among positive even integers at most $L$. We require no nonzero relation with coefficients in $\{-2,-1,0,1,2\}$. At each step this eliminates at most $2\cdot5^d$ choices given a valid prefix. For each $i$ and $\sigma=\pm1$ choose a base $p_{i,\sigma}$ such that for every subset $T\subseteq\{i+1,\ldots,d\}$ both

$$
p_{i,\sigma}+\sum_{j\in T}h_j,\qquad
N+\sigma h_i-p_{i,\sigma}-\sum_{j\in T}h_j \tag{2}
$$

are prime and the first lies in $I$. There are $K=4(2^d-1)$ prime labels. To represent a target with leading nonzero coordinate $i$, take $\sigma=e_i$ and combine the first prime at one subset with the second at another. Include positive suffix coordinates only in the first subset, negative ones only in the second and zeros in both or neither. Distinct labels give all the stated multiplicities. The condition on relations gives distinct targets.

We first count with label collisions allowed. For a prefix of length $k$, define the $2k$ sets $A_s\subseteq I$ of allowable bases in (2) using only suffix coordinates through $k$. Put $f_k=\prod_s(|A_s|/M)$ on valid prefixes, zero otherwise. Start with $f_0=1$. Adding a direction $h$ replaces each old set by $A_s\cap(A_s-h)$ and creates two new sets from (1).

For fixed valid prefix let $A=\prod_s A_s$. Sum the indicators of its translates by $u(1,\ldots,1)$ for even $0\le u\le L$. These translates fit in a box of size at most $(M+L)^{2k}$. Cauchy–Schwarz bounds the sum of squared indicators of coverage, meaning the square of the number of translates covering each point summed over the box, below by $(\lfloor L/2\rfloor+1)^2 |A|^2/(M+L)^{2k}$. Expand the square. Equal translates contribute $O(L M^{2k})$ and each positive difference occurs in $O(L)$ ordered pairs up to sign. Consequently

$$
\mathbb E_h\prod_s\frac{|A_s\cap(A_s-h)|}{M}\ge c_d f_k^2-O_d(1/L).
$$

For $k=0$ the empty product makes this immediate. Discard forbidden directions and those for which (1) fails for $N+h$ or $N-h$. Their relative cost is $O_{B,d}(1/L+\log^{-B}X)$ as every product is at most one. The two new factors have product $\gg\log^{-4}X$. Averaging over prefixes, including the invalid ones with value zero, and using Jensen gives

$$
\mathbb E f_{k+1}\ge c_{d,\epsilon}\log^{-4}X
\left((\mathbb E f_k)^2-O_{B,d,\epsilon}(1/L+\log^{-B}X)\right).
$$

With $B>2K+2$ induction gives $\mathbb E f_k\gg\log^{-4(2^k-1)}X$. Thus the count is $\gg L^d M^{2d}/\log^K X$. Equalities between different labels remove $O_d(L^d M^{2d}/L)$ tuples, since each is a nontrivial affine equation and every variable ranges over at least a constant times $L$ values.

## Upper bound

We give the sieve details for one or two copies of the bases sharing the same directions. With $b=1,2$ there are $k=bK$ forms in $d+2db$ variables, taking $h_i=2t_i$. The box has volume (number of integer points) $V=\lfloor L/2\rfloor^d M^{2db}$. Ignore extra interval and distinctness constraints. All form values are $\gg Y$ on this box. Their linear parts are pairwise nonproportional modulo every odd prime. Different bases have different base coordinates. For a common base, different subsets differ in a suffix coordinate, while the two types in (2) differ in the $t_i$ coordinate even after reversing sign.

For a prime $\ell>2k$ let $g(\ell)$ be the density of residue vectors where at least one form vanishes. Counting hyperplanes and pairwise intersections gives

$$
1/\ell\le g(\ell)\le k/\ell,\qquad g(\ell)=k/\ell+O_k(\ell^{-2}).
$$

Extend $g$ multiplicatively on squarefree products of these primes. By the Chinese remainder theorem and counting residue classes in each interval, the number of points where $q$ divides the product of the forms is $V(g(q)+O_d(q/L))$ for such $q\le L^{1/5}$.

Set $D=L^{1/10}$, $v(\ell)=g(\ell)/(1-g(\ell))$ and extend multiplicatively on the same support. In the following sums use only these squarefree numbers, including one. Write $G=\sum_{r\le D}v(r)$ and define $\lambda_e$ by inversion from

$$
y_r=\sum_{r\mid e,\ e\le D}\lambda_e g(e)=\mu(r)v(r)/G .
$$

Then $\lambda_1=1$ and $|\lambda_e|\le1/g(e)\le e$. For a product $P$ of prime form values, $(\sum_{e\mid P,\ e\le D}\lambda_e)^2=1$ since all values exceed $D$. Summing this nonnegative square on the box bounds the desired count divided by $V$ by

$$
\sum_{e,f\le D}\lambda_e\lambda_f g([e,f])+O_d(D^6/L)
=\sum_{r\le D}y_r^2/v(r)+O_d(D^6/L)
=1/G+O_d(D^6/L).
$$

Here $[e,f]$ is the least common multiple and the identity follows by expanding $1/g((e,f))=\sum_{r\mid(e,f)}1/v(r)$.

Finally expand $\prod_{2k<\ell\le D^{1/(4k)}}(1+v(\ell))\asymp_k(\log D)^k$ by Mertens' theorem. The mean of $\log r$ under its normalized weights is $\sum g(\ell)\log\ell\le(\log D)/4+O_k(1)$. At least half the weight lies on $r\le D$ for large $D$. Hence $G\gg_k(\log L)^k$, proving an upper bound $O_{d,\epsilon}(V/\log^k X)$.

Let $Z(h)$ count the configurations with distinct labels for a direction tuple, zero for invalid tuples. The lower bound gives $\mathbb E Z\gg M^{2d}/\log^K X$. The two-copy upper bound gives $\mathbb E Z^2\ll M^{4d}/\log^{2K}X$. Cauchy–Schwarz now gives $\mathbb P(Z>0)\gg_{d,\epsilon}1$. Since $dL\le N^\alpha$ for large $N$, this proves the theorem.
