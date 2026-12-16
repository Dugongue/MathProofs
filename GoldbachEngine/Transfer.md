# Propagation to descendants in a prescribed residue class

Write $2t$ for the parent, $t\ge3$. In base $b\ge2$ the indices at depth $k$ are the integers $s$ in $[tb^k,(t+1)b^k)$. The following transfer is exact and uses genuine primes. It also shows why a bound on the usual Goldbach exceptional set does not complete this argument.

## An exact transfer

Put
$$
P(t)=\prod_{\substack{3\le\ell\le\sqrt{2t-3}\\\ell\ \mathrm{prime}}}\ell .
$$
If $s>t$ and $s\equiv t\bmod P(t)$, then
$$
2s=p+q,\qquad p,q\ \mathrm{prime},\quad 3\le p\le 2t-3
\quad\Longrightarrow\quad
2t=p+(2t-p)\text{ is a prime pair}.
$$
Indeed $p$ must be odd, so $m=2t-p$ is odd and at least three. If composite, $m$ has an odd prime divisor $\ell\le\sqrt{2t-3}$, which would divide $q=m+2(s-t)>\ell$. Thus **one failed parent forces every aligned descendant to fail the indicated restricted test**. The number of aligned indices at depth $k$ differs from $b^k/P(t)$ by at most one.

There is also a converse across all depths. Given a parent pair $p+m=2t$ with $p\le m$, we have $m\ge t>\sqrt{2t-3}$ and $m$ is prime to $2P(t)$. For every sufficiently large depth $k$, choose a prime $q\equiv m\bmod 2P(t)$ in
$$
[2tb^k-p,\ 2(t+1)b^k-p).
$$
The [prime number theorem for arithmetic progressions](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) applies with $t,b$ fixed, hence fixed modulus and fixed positive relative interval length. This gives $s=(q+p)/2$ as required. Consequently existence of a parent pair, existence of a restricted pair somewhere in the aligned tree and existence at every sufficiently large depth are equivalent. The proof does not give a uniform depth bound for the search.

## A quantitative exceptional-set criterion

Fix $0<c<1$. Count indices $Y\le s<2Y$ for which $2s$ has no prime pair with a summand at most $c\log^2(2s)$. Denote this number by $E_c(Y)$, with natural logarithms.

**Theorem.** If arbitrarily large parents fail Goldbach, then for arbitrarily large $Y$,
$$
E_c(Y)\ge Y^{1-\sqrt c-o(1)}. \tag{1}
$$
Thus an estimate $E_c(Y)\ll Y^\alpha$ with $\alpha<1-\sqrt c$ would imply Goldbach for all sufficiently large even integers. For example at $c=1/16$ the threshold exponent is $3/4$.

**Proof.** Take a failed $2t$ tending to infinity. Use
$$
k=\left\lfloor\frac{\sqrt{(2t-3)/c}-\log(4t)}{\log b}\right\rfloor,\qquad Y=tb^k .
$$
Eventually $k\ge1$. At depth $k$, $Y\le s<2Y$ and $c\log^2(2s)\le2t-3$. The summand two is impossible for these large even targets. Every aligned descendant therefore contributes to $E_c(Y)$. By the prime number theorem $\log P(t)=(1+o(1))\sqrt{2t}$, whereas $\log Y=\sqrt{(2t-3)/c}+O_b(1)$. We obtain
$$
E_c(Y)\ge \frac{Y}{tP(t)}-1=Y^{1-\sqrt c+o(1)} .
$$
This proves (1). If the count estimate is only supplied on dyadic shells, at most two consecutive shells cover $[Y,2Y)$ and the same conclusion follows.

This is an arithmetic implication with a change of predicate. At the new scale a representation with both primes larger than the cutoff gives no transfer. An upper bound for failures with **unrestricted** summands has the wrong direction to bound $E_c$. No required estimate on $E_c$ or effective starting point is proved here.

## Positive transfer at fixed depth for almost every parent

The full modulus $P(t)$ grows rapidly. One can instead align a fixed initial segment of the primes and use just the zero-digit descendant $s=b^h t$. This gives a quantitative search guarantee for almost every parent.

**Theorem.** Fix $b\ge2$ and any $K>0$. There is a fixed $h\ge1$ such that, for all but $o(X)$ integers $t\in[X,2X]$, the child pairs
$$
2b^h t=p+q,\qquad X/4\le p\le X/2
$$
exist, and a uniformly random such ordered prime pair satisfies
$$
\Pr(2t-p\text{ prime})\ \ge\ K/\log X. \tag{2}
$$
The probability is over the pairs at that individual parent. Independent draws with replacement give failure probability at most $\exp(-Km/\log X)$ after $m$ draws on these parents. This counts draws from the indicated pool without estimating the work to construct it.

**Local calculation.** Choose a large fixed $z\ge5$ exceeding all prime divisors of $b$. Take $h$ the least common multiple of $\ell-1$ for primes $\ell\le z$ and put $a=b^h$. Use two lists of forms in $t,p$,
$$
\mathcal L_2=(p,2at-p),\qquad
\mathcal L_3=(p,2at-p,2t-p).
$$
For fixed $t$ let $\nu_{j,\ell}(t)$ count the forbidden residues of $p$ modulo $\ell$ for list $j$. Write
$$
f_{j,\ell}(t)=\frac{1-\nu_{j,\ell}(t)/\ell}{(1-1/\ell)^j},
\qquad S_{j,w}(t)=\prod_{\ell\le w} f_{j,\ell}(t)
$$
over primes. At two the ratio $f_3/f_2$ is two. At odd primes $\ell\mid b$ it is at least $1-1/(\ell-1)^2$ because the two child exclusions coincide. At other primes up to $z$, Fermat's theorem makes the parent exclusion coincide with an existing child exclusion, giving ratio $\ell/(\ell-1)$. For $\ell>z$ the parent adds at most one exclusion to at most two, giving ratio at least $1-2/((\ell-1)(\ell-2))$. The product of these last lower bounds even over **all integers** from five onwards is $1/2$ by telescoping. Consequently for every $w\ge z$,
$$
S_{3,w}(t)\ \ge\
S_{2,w}(t)\!
\prod_{\substack{\ell\mid b\\\ell>2}}\left(1-\frac1{(\ell-1)^2}\right)
\prod_{\substack{3\le\ell\le z\\\ell\nmid b}}\frac{\ell}{\ell-1}.
$$
The multiplier grows without bound by Euler's product, so choose $z$ making it at least $2K$. Also $S_{2,w}(t)\ge1$ since at two the factor is two and $\prod_{n\ge3}(1-1/(n-1)^2)=1/2$.

**Concentration over the parents.** Let $C_j(t)$ count prime values of the entire list $\mathcal L_j$ as $p$ ranges over the integers in $[X/4,X/2]$. Put $Z_j(t)=4(\log X)^j C_j(t)/X$. We prove
$$
\lim_{w\to\infty}\lim_{X\to\infty}
\mathbb E_{X\le t\le2X}\big(Z_j(t)-S_{j,w}(t)\big)^2=0. \tag{3}
$$
All averages are uniform over integers. Use the finite-complexity linear forms theorem of [Green and Tao, Lemma 1.6 and Main Theorem](https://arxiv.org/pdf/math/0606088#page=8), with the completion described by [Green, Tao and Ziegler after Theorem 1.3](https://arxiv.org/pdf/1009.3998#page=4). The linear parts within a list are pairwise nonproportional since $a>1$. In the doubled list with variables $t,p,p'$ a form from one copy has a free variable absent from any form in the other. All values are positive of order $X$ for fixed $a$. Thus one may count primes using the theorem with logarithmic weights removed, since the logs are uniformly $\log X+O_a(1)$ and higher prime powers cost $O_a(X^{d-1/2}\log^{O(1)} X)$ in a $d$-dimensional box by fixing all but one coordinate.

Write $\langle\cdot\rangle_\ell$ for averaging over $t\bmod\ell$. Applying the theorem to the doubled list yields
$$
\lim_{X\to\infty}\mathbb E Z_j^2
=\prod_\ell\langle f_{j,\ell}^2\rangle_\ell.
$$
Indeed the residue tests on $p,p'$ are independent for fixed $t\bmod\ell$. For fixed $w$ split $t$ into classes modulo $Q=\prod_{\ell\le w}\ell$. On each class substitute $t=Qv+r$ in the single list. Its linear parts remain pairwise nonproportional. At primes dividing $Q$ the local factor is $f_{j,\ell}(r)$, while elsewhere the variable $t$ still runs through all residues. Multiplying by $S_{j,w}(r)$ and averaging classes gives
$$
\lim_{X\to\infty}\mathbb E(Z_j S_{j,w})
=\prod_{\ell\le w}\langle f_{j,\ell}^2\rangle_\ell
\prod_{\ell>w}\langle f_{j,\ell}\rangle_\ell .
$$
The first product alone is the limit of $\mathbb E S_{j,w}^2$ by periodicity. Both Euler products converge since outside finitely many primes the exclusions are distinct for $t\ne0\bmod\ell$, giving $f_{j,\ell}=1+O(\ell^{-2})$ there, and $f_{j,\ell}=1+O(\ell^{-1})$ on the one remaining class. This proves (3).

When $|Z_2-S_{2,w}|<1/4$ and $|Z_3-S_{3,w}|<K/4$ the local bounds give $Z_2>0$ and $Z_3>K Z_2$. By (3) and Chebyshev's inequality the upper limiting fraction of parents failing these conclusions is arbitrarily small, taking $w$ large after the limit in $X$. Since $C_3/C_2=Z_3/(Z_2\log X)$, this proves (2). The depth depends on the desired constant. No uniformity for growing depths or exceptional parents follows.

## Finite engine question

The [module](Source.md) implements the exact transfer, with a finite scan over **all aligned indices at one depth**. For example,

~~~python
import transfer

task = dict(kind="digit_transfer", t=24, base=2, depth=4)
result = transfer.solve(task)
assert transfer.verify(task, result) and result["answer"]
~~~

Here $P(24)=15$ and $s=384$ gives $768=7+761$, transferring to $48=7+41$. A positive certificate contains the modulus, index, summand and both partners. Verification checks the index and both representations by trial division. A negative certificate replays the finite search and asserts only that this particular depth has no qualifying pair. There may even be no aligned index at that depth.

Inputs use exact integers with $t\ge3$, $2\le b\le256$, $1\le k\le24$, $(t+1)b^k\le4{,}000{,}000$. The last limit bounds the main sieve array by eight million bytes and the candidate count by four million. These are implementation limits. Running the file checks 702 cases, of which 230 admit a lift. Independent trial division finds 2,147 qualifying pairs over the tested cases and verifies every transferred pair. These checks do not establish the large-scale statistical estimates.
