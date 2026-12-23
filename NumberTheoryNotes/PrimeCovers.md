# The leading constant for a two-colour prime cover with one common centre

For each prime $p\le X$ choose a colour, red or blue, and one residue class modulo $p$. A miss is a pair of a point of $[1,X]\cap\mathbb Z$ and a colour whose classes do not cover that point. Write $M_R,M_B$ for the miss counts, and put

$$
T=\log X,\qquad L=\log T,\qquad U=L/\log L,\qquad
W_R(t)=\prod_{\substack{p\le t\\p\text{ red}}}(1-1/p)^{-1}.
$$

**Theorem.** Fix $C>1$. Require that $W_R(X)\le CU$ and that the red classes are all the classes of a common integer $c\in[1,X]$. The blue classes are arbitrary. Then

$$
\min(M_R+M_B)=(e^{-\gamma}+o(1))XU/T,
$$

where $\gamma$ is Euler's constant. In fact $M_R=O(XU/T)$ already forces $M_B\ge(e^{-\gamma}-o(1))XU/T$.

Equivalently, retaining these rules up to $X$ and allowing arbitrary assignments beyond $X$, the least prime cutoff for complete coverage in both colours is asymptotic to $e^{-\gamma}XU$. Indeed each extra prime repairs at most one miss and can repair any chosen miss. The prime number theorem then gives the equivalence.

[Erdős and Graham's question](https://www.erdosproblems.com/467) allows both sets of classes and the partition to vary without these restrictions. Cinna Davis [1] gives the smooth split and proves matching order bounds when both colours have structured middle classes. Here we allow one colour entirely arbitrary residues and determine a leading constant under the stated product bound on the other. The unrestricted question remains open.

## Upper bound

Fix $0<\epsilon<C-1$. Put $u=(1+\epsilon)U$, $z=X^{1/u}$. Take the primes above $z$ red with centre 1, and those up to $z$ blue with independent uniform residues. By Mertens' theorem $W_R(X)\sim u$. Red misses number at most $\Psi(X,z)$, counting integers with no prime factor above $z$. By the uniform smooth-number estimate [2],

$$
\Psi(X,z)\le X\exp(-(1+o(1))u\log u)=XT^{-1-\epsilon+o(1)}.
$$

The expected blue misses are $(e^{-\gamma}+o(1))Xu/T$ by Mertens' theorem. Choose an outcome no worse than the mean and then let $\epsilon$ decrease to zero.

## How few red misses constrain the blue primes

Assume $M_R=O(XU/T)$ and let $Y=\lfloor(X-1)/2\rfloor$. One side of $c$ has length at least $Y$. Every positive $m\le Y$ with only blue prime factors gives a red miss at distance $m$ on that side. Write $\Psi_B(y)$ for the number of such integers up to $y$, counting 1. Thus

$$
\Psi_B(Y)\le M_R.
$$

We use Matomäki and Shao [3, Theorem 1.1]. For fixed $\eta>0$, if

$$
1\le u\le v\le \frac{\log y}{1000\log\log y},\qquad
\sum_{\substack{y^{1/v}<p\le y^{1/u}\\p\text{ blue}}}\frac1p\ge\frac{1+\eta}{u},
$$

then $\Psi_B(y)\ge A_v y/W_R(y)$ for $y\le X$, where $A_v=v^{-v(1+o_\eta(1))}$ as $v\to\infty$ and is positive for fixed $v$. We will use growing values $v\le(1-\kappa)U$ with fixed $\kappa>0$. Then $A_v\ge T^{-1+\kappa/2}$ for large $X$.

Take $y=Y$, $u=1$, $v=U/2$, $\eta=1$. The conclusion would contradict $M_R=O(XU/T)$ since $W_R(Y)\le CU$. Hence the blue reciprocal mass between $Y^{2/U}$ and $Y$ is at most 2. Mertens' theorem shows that the red product on that band is $\gg U$. In particular

$$
W_R(z_0)\ll_C1,\qquad z_0=X^{1/U}.
\tag{1}
$$

We next track blue primes of fixed positive logarithmic size. Along any subsequence pass to a further subsequence on which the measures

$$
\sum_{p\text{ blue}}\frac1p\,\delta_{\log p/T}
$$

converge vaguely on $(0,1]$. This is possible by the local bounds from Mertens' theorem. The limit is dominated by $ds/s$, hence has no atoms. Let $t$ be the supremum of its support, or zero for the zero measure.

**Claim.** For any fixed $a>1-t$ and $0<d<1$,

$$
\limsup\sum_{\substack{X^{a/U}<p\le X^d\\p\text{ blue}}}\frac1p\le d.
\tag{2}
$$

For $t=0$, apply [3] at $y=Y$ with endpoints $X^{a/U}$ and $X^d$, so $v=U\log y/(aT)$ and $1/u=dT/\log y$. Any fixed excess above $d$ would trigger the theorem and contradict the red miss bound.

For $t>0$ first take $d$ sufficiently small. Choose a closed interval $[b_1,b_2]\subset(0,1)$ of positive limiting mass with $1-b_1<a$ and $d<1-b_2$. Such an interval can be chosen first, then $d$ taken small. For each blue prime $p$ in this band take $y=Y/p$. Use the same lower endpoint $X^{a/U}$ and upper endpoint $X^d$, giving $v=U\log y/(aT)$ and $1/u=dT/\log y$. Here $v\le(1-\kappa)U$ uniformly. Thus any fixed excess of the sum over $d/(1-b_2)$ forces

$$
\Psi_B(Y/p)\gg \frac{X}{pU}T^{-1+\kappa/2}
$$

for every such prime. Multiplying the counted integers by $p$ and summing over $p$ counts each product at most $1/b_1$ times. This contradicts the red miss bound.

This argument gives the bound $d/(1-b_2)$ for small $d$. To obtain (2) with constant $d$, split at $X^{d'}$ with $d'$ arbitrarily small. The lower part costs at most $d'/(1-b_2)$ in the limit. The upper part costs at most $d$ by [3] at $Y$ with $v=U/2$ and $Y^{1/u}=X^d$, since $Y^{2/U}<X^{d'}$. Let $d'\downarrow0$. This proves (2) also for $t>0$.

In particular $t<1$. Otherwise (2) holds for arbitrarily small fixed $a>0$ with $d=1/2$. By Mertens' theorem the red product on this band is at least $(e^{-1/2}-o(1))U/(2a)$, contradicting $W_R(X)\le CU$.

## The capacity of the blue primes above the limiting support

Fix $\max(t,1/2)<b_0<1$, $a>1-t$ and $w=\min(z_0,X^{a/U})$. We show that the blue primes above $X^{b_0}$ cover only $o(XU/T)$ points that survive the blue primes up to $w$.

For such a prime $p$ put $h=X/p$. Its class is a progression with at most $h+1$ points. Every blue prime up to $\min(h,w)$ excludes one residue in the progression index. By the one-dimensional upper sieve the number of survivors is

$$
\ll h\prod_{\substack{q\le\min(h,w)\\q\text{ blue}}}(1-1/q)
\ll_C \frac{h}{\log(2\min(h,w))}.
\tag{3}
$$

For the first estimate one can sieve up to $\min(h^{1/8},w)$ at level $h^{1/2}$ with remainder at most one per squarefree divisor, then use Mertens' theorem to extend the product at bounded cost, as in [1]. Bounded $h$ is immediate. The second estimate uses (1). For $h\ge w$ the sum in (3) is $o(XU/T)$ since the blue reciprocal mass above $X^{b_0}$ tends to zero.

For $H\le h<w$, with $H$ a sufficiently large fixed constant, put $y=Y/p\asymp h$. By (1) and Mertens' theorem, for a sufficiently large fixed $v$ the blue primes in $(y^{1/v},y]$ have reciprocal mass at least 2 uniformly for large $y$. Apply [3] with $u=1$ to obtain $\Psi_B(Y/p)\gg_C h$. The products by $p$ counted this way are disjoint for different $p>\sqrt X$. Thus the sum of $h$ in this range is $O_C(M_R)$, and the contribution in (3) is $O_C(M_R/\log H)$. Finally $h<H$ costs $O_H(X/T)$ by the prime number theorem. Taking $H$ arbitrarily large proves the assertion.

## Completing the lower bound

Take $t<b<b_0$ and put $z=X^{a/U}$. The fundamental lemma of the one-dimensional sieve applied to the blue primes up to $z$ leaves

$$
(1+o(1))XV,\qquad
V=\prod_{\substack{q\le z\\q\text{ blue}}}(1-1/q)
\ge(e^{-\gamma}-o(1))\frac{U}{aT}.
$$

Here and below one can take level equal to the square root of the interval length. The sieve parameter tends to infinity since $\log z=o(T)$, and each squarefree modulus has counting error at most one. In a class of a blue prime $z<p\le X^{b_0}$ the same argument gives at most $(1+o(1))XV/p$ survivors uniformly, since the progression has length at least $X^{1-b_0}-1$. By (2) with $d=b$ and the vanishing blue mass on $(X^b,X^{b_0}]$, these primes together remove at most $(b+o(1))XV$.

The remaining primes above $X^{b_0}$ cost $o(XU/T)$ by the preceding estimate since $w\le z$. Consequently

$$
\liminf\frac{M_B T}{XU}\ge e^{-\gamma}\frac{1-b}{a}.
$$

Let $b\downarrow t$ and $a\downarrow1-t$. Since every subsequence admits the extraction used above, this proves the theorem.

## References

1. Cinna Davis, [Erdős–Graham’s two-colour prime covering problem](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/), in particular the smooth split and the [upper sieve for large-prime classes](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/middle-interval/).
2. Adolf Hildebrand and Gérald Tenenbaum, *Integers without large prime factors*, Journal de Théorie des Nombres de Bordeaux 5 (1993), Theorem 1.1 and Section 2.
3. Kaisa Matomäki and Xuancheng Shao, [When the sieve works II](https://arxiv.org/abs/1509.02371), Theorem 1.1.
4. John Friedlander and Henryk Iwaniec, *Opera de Cribro*, American Mathematical Society, 2010, fundamental lemma and upper-bound sieve.
