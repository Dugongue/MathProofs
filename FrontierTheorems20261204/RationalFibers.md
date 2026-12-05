# Rational fibers and dense multiplication orbits

Let $\mathbb T=\mathbb R/\mathbb Z$, and write $T_b(x)=bx\bmod 1$ for integer $b\ge 2$. Let $\lambda$ denote Lebesgue probability on $\mathbb T$. Michael Hochman proved that for multiplicatively independent $a,b$, almost every point for a nonatomic $T_a$-invariant probability has dense $T_b$-orbit. He explicitly left open whether every uncountable compact $T_a$-invariant set has a $T_b$-transitive point. The theorem below gives a sufficient condition that includes examples where every invariant probability is atomic. [Hochman, Theorem 1.2 and the discussion following Corollary 1.3](https://arxiv.org/html/2609.21481v1#S1.SS2)

## Theorem

Fix $a\ge 2$ and a nonempty compact set $K\subseteq\mathbb T$. Suppose every nonempty relatively open $U\subseteq K$, for every $L\ge 1$, contains $L$ distinct points of a single coset of $\mathbb Z[1/a]/\mathbb Z$. The coset may depend on $U,L$.

There is a dense $G_\delta$ subset $G\subseteq K$ such that, for every $x\in G$ and every integer $b\ge 2$ coprime to $a$, the orbit empirical measures
$$
 \frac1N\sum_{j=0}^{N-1}\delta_{T_b^j(x)}
$$
accumulate on $\lambda$. In particular, every such orbit is dense.

### Arithmetic and averaging

Fix $b$ coprime to $a$. Choose $M\ge1$ for which $b^M\equiv1\bmod p$ for each odd prime $p\mid a$, and $b^M\equiv1\bmod4$ if $2\mid a$. Let
$$
 c_p=v_p(b^M-1),\qquad C=\prod_{p\mid a}p^{c_p}.
$$
For sufficiently large $n$, put $q=a^n$, so $C\mid q$. Modulo $q$, the powers of $b^M$ are exactly $1+C\mathbb Z/q\mathbb Z$. To see this, let $e=v_p(q)\ge c_p$. If $v_p(u-1)\ge1$ for odd $p$, or at least $2$ for $p=2$, the binomial theorem gives $v_p(u^p-1)=v_p(u-1)+1$. Indeed the linear term has that valuation and all other terms have higher valuation. Iterating shows that $b^M$ has order $p^{e-c_p}$ modulo $p^e$, which is the size of the congruence subgroup containing it. These local orders are pairwise coprime. By the Chinese remainder theorem their product is both the order modulo $q$ and the size of $1+C\mathbb Z/q\mathbb Z$.

Write $e(t)=\exp(2\pi i t)$. Consider a finite set of points $y+u/q$ with $u\in R\subseteq\mathbb Z/q\mathbb Z$, where $R$ has size $L$. For $k\in\mathbb Z\setminus\{0\}$ set
$$
 F_{k,N}(x)=\frac1N\sum_{j=0}^{N-1}e(kb^j x),\qquad
 \phi_R(t)=\frac1L\sum_{u\in R}e(tu/q).
$$
Take $N$ a multiple of $M q/C$. By convexity of the squared norm, the square of the full time average is at most the mean of the squared averages over $j\bmod M$. In any one residue class $h$, expand that square and average over $u$. The summand indexed by $j,j'$ is
$$
 e(k(b^j-b^{j'})y)\,\phi_R(k(b^j-b^{j'})).
$$
The first factor has modulus one. As $j,j'$ vary independently over this residue class in $[0,N-1]$, both $b^j,b^{j'}\bmod q$ are uniform on $b^h(1+C\mathbb Z/q\mathbb Z)$. Their difference is therefore uniform on $C\mathbb Z/q\mathbb Z$. The triangle inequality gives
$$
 \frac1L\sum_{u\in R}|F_{k,N}(y+u/q)|^2
 \le \frac{C}{q}\sum_{t=0}^{q/C-1}|\phi_R(kCt)|.
$$
By Cauchy–Schwarz, the square of the right-hand side is at most the mean of $|\phi_R(kCt)|^2$. Orthogonality identifies this last mean with
$$
 L^{-2}\#\{(u,v)\in R^2:q\mid kC(u-v)\}
 \le \frac{\gcd(q,kC)}{L}\le \frac{|k|C}{L}.
$$
The middle inequality holds because the kernel of multiplication by $kC$ modulo $q$ has size $\gcd(q,kC)$. Consequently the packet average of $|F_{k,N}|^2$ is at most $\sqrt{|k|C/L}$. This bound is uniform in the packet origin $y$.

### Proof of the theorem

For $s\ge1$, let $G_{b,s}$ consist of those $x\in K$ for which some $N\ge s$ has $|F_{k,N}(x)|<1/s$ for every $1\le k\le s$. This set is relatively open. In a given nonempty relatively open $U$, choose a packet $R$ with $L$ so large that $\sum_{k=1}^s\sqrt{kC/L}<1/s^2$. Its points can be written with a common denominator $q=a^n$, enlarging $n$ so that $C\mid q$. Choose any multiple $N\ge s$ of $M q/C$. The packet average of $\sum_{k=1}^s|F_{k,N}|^2$ is below $1/s^2$. At least one point of the packet belongs to $G_{b,s}\cap U$.

By Baire's theorem the intersection over $s\ge1$ and the countably many coprime $b$ is dense $G_\delta$ in $K$. For each point of this intersection and each such $b$, the corresponding $N$'s tend to infinity and the Fourier coefficients converge to those of $\lambda$. Trigonometric polynomials are uniformly dense in the continuous functions on the circle, proving weak convergence along these times. Every nonempty open interval has positive $\lambda$-measure, so the orbit visits it.

## Translated digit sets and sparse subshifts

For any infinite $S\subseteq\mathbb N_{>0}$ and $y\in\mathbb T$, set
$$
 K_{y,S}=\left\{y+\sum_{n\in S}\varepsilon_n a^{-n}\bmod 1:
             \varepsilon_n\in\{0,1\}\right\}.
$$
Every relative neighborhood of a point contains all the points obtained by changing any fixed finite number of sufficiently late digits and holding the other digits fixed. These $2^\ell$ points are distinct because distinct finite base-$a$ strings differ by a nonzero multiple of $a^{-n}$ of absolute value less than one. They lie in a single coset. Therefore the theorem applies to every $K_{y,S}$, even for arbitrarily sparse $S$.

A probability version also holds. Give the digits $\varepsilon_n$ independent fair distributions. For fixed $k\ne0$, the random-variable $F_{k,N}$ converges to zero in $L^2$, uniformly in the translation $y$. In fact, condition on all digits outside a chosen finite group of $\ell$ positions. Conditional on those digits there is a uniform packet of size $2^\ell$ with a fixed common denominator $q$. The exact bound above holds when $M q/C$ divides $N$. For other $N$ it changes by a term $O(Mq/(CN))$ after deleting an incomplete block, uniformly in the origin and the fixed digits. First let $N\to\infty$, then $\ell\to\infty$. A diagonal subsequence and Markov's inequality give almost sure subsequential convergence to $\lambda$ for all coprime $b$ at once.

For an uncountable closed base-$a$ digit subshift on $\{0,1\}$ closed under changing selected ones to zeros, some element has infinitely many ones. Taking $S$ as its support embeds $K_{0,S}$ in the numerical image. Thus any such hereditary subshift contains points with dense orbit in all bases coprime to $a$.

For a concrete example beyond the nonatomic invariant-measure theorem, take the shift orbit closure of all submasks of the fixed mask $S=\{2^{2^j}:j\ge 1\}$. Any interval of length $n$ meets any translate of $S$ in at most $O(\log(n+2))$ positions since successive gaps at least double. This upper bound persists under deletion, shifting and closure. The resulting subshift is uncountable since it contains all submasks of $S$, and every invariant probability is the point mass at the zero sequence. Indeed, for any invariant probability the expected number of ones in a length-$n$ block is $n$ times the probability of a one in the initial position. The uniform sublinear bound forces this probability to vanish, then invariance forces all positions to vanish almost surely. In the numerical image, the unique possible ambiguity for the binary map is eventual equality to all ones, excluded by the same uniform bound. The push-forward digit dynamics thus has only the atom at zero as an invariant probability.

The proof covers the stated coset hypothesis for coprime bases. The unrestricted uncountable-set question remains open. The arithmetic ingredient is elementary subgroup lifting and finite Fourier orthogonality. Becher and Lew Deveali prove full almost-sure normality in odd bases on binary digit sets under a local lower bound on the density of allowed positions. Their Lemma 2 uses the prime-power lifting calculation for base $2$. The result here gives subsequential Lebesgue equidistribution for every infinite digit mask, including masks with only $O(\log\log n)$ allowed positions up to $n$, and the rational-fiber theorem applies to arbitrary compact sets and translated packets. No priority claim is made. [Becher–Lew Deveali, Theorem 1 and Lemma 2](https://arxiv.org/html/2607.06773v1) The verification here is a written proof.

## Bases with a common prime factor

For a fixed $b\ge2$, let $a_0$ be the product, with their full multiplicities in $a$, of the prime powers of $a$ whose primes divide $b$, and set $a_1=a/a_0$. Suppose $a_1>1$. The conclusion for this $b$ also follows if, in every nonempty relative open set, there are arbitrarily large packets of points in one coset of $\mathbb Z[1/a]/\mathbb Z$ whose $a_1$-primary components are distinct. Here a packet is written as $y+\delta_i$ with $\delta_i\in\mathbb Z[1/a]/\mathbb Z$, and the component is defined by the canonical direct sum decomposition into $\mathbb Z[1/a_0]/\mathbb Z$ and $\mathbb Z[1/a_1]/\mathbb Z$. Changing the representative $y$ translates every component by the same element.

For any one finite packet choose $J$ so large that multiplication by $b^J$ annihilates every $a_0$-primary component in the packet. The $a_1$-primary components remain distinct since multiplication by $b$ is invertible on that torsion subgroup. The images under $T_b^J$ thus form a packet of the same size to which the Fourier estimate applies with $a_1$ in place of $a$. It supplies an arbitrarily long segment of the $b$-orbit starting at time $J$ with the desired finite Fourier bounds for some packet point. Prepending the initial $J$ iterates changes each Fourier coefficient by at most $2J/(N+J)$ for a segment of length $N$. Taking $N$ sufficiently large and using the same open-set argument proves the conclusion.

For every translated infinite digit mask $K_{y,S}$ the stronger packet condition holds. For two distinct digit assignments to a finite group of positions, let $j$ be the largest position on which they differ, and fix any prime $p\mid a_1$. Multiplying the difference by $a^j$ gives an integer congruent to $1$ or $-1$ modulo $p$. Consequently the difference has a nonzero $p$-primary component in the circle. Thus all packet components are distinct. The conditional $L^2$ argument for independent fair mask digits extends in the same way since, after fixing the varied positions, $J$ can be chosen independently of all other digit choices.

Taking a countable intersection, the generic and almost-sure subsequential conclusions for digit masks hold simultaneously for every base $b$ that omits at least one prime divisor of $a$. This includes, for example, $a=6$ and $b=2$.
