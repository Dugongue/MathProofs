# Smallest deficient multipliers and almost perfect numbers

## 1. Setting and notation

For a positive integer $m$ let $\sigma(m)$ be the sum of its divisors and $f(m)=\sigma(m)/m$ its abundancy. The function $f$ is multiplicative and $f(p^e)=1+p^{-1}+\dots+p^{-e}$. A number $m$ is *deficient* if $f(m)<2$, and *perfect or abundant* if $f(m)\ge 2$.

For $n\ge 2$ define
$$a(n)=\min\{k\ge 1:\ f(k)<2\ \text{ and }\ f(kn)\ge 2\}.$$
This is sequence A215926 of the On-Line Encyclopedia of Integer Sequences. We say that $k$ *works for* $n$ if $f(kn)\ge 2$; so $a(n)$ is the least deficient $k$ that works for $n$.

For deficient $k$ the *deficiency* $d(k)=2k-\sigma(k)$ is an integer $\ge 1$, and $f(k)=2-d(k)/k$. A number $k$ is *almost perfect* if $\sigma(k)=2k-1$, that is $d(k)=1$. Every power of $2$ (including $1=2^0$) is almost perfect, since $f(2^i)=2-2^{-i}$. Let
$$\mathrm{AP}^*=\{k \mid \sigma(k)=2k-1,\ k \text{ not a power of } 2\}.$$
Whether $\mathrm{AP}^*$ is empty is a well-known open problem (Guy, *Unsolved Problems in Number Theory*, §B2).

For $m\ge 1$ let $p_m$ be the least prime exceeding $2^m$ (sequence A014210). By Bertrand's postulate (Chebyshev) there is a prime in $(2^m,2^{m+1}]$, and $2^{m+1}$ is not prime, so $p_m<2^{m+1}$.

The OEIS entry records two conjectures, which we study in the following form.

* **Conjecture 1.** For every $n\ge 2$, $a(n)$ is $3$ or a power of $2$.
* **Conjecture 2.** For every $m\ge 1$, the least $n$ with $a(n)=2^m$ is $n=p_m$.

## 2. Elementary lemmas

**Lemma 1 (monotonicity).** If $e\mid m$ then $f(e)\le f(m)$.

*Proof.* $f(m)=\sum_{c\mid m}1/c\ge\sum_{c\mid e}1/c=f(e)$, because $c\mid e$ implies $c\mid m$. ∎

**Lemma 2 (submultiplicativity).** For all $k,n\ge 1$, $f(kn)\le f(k)f(n)$, with equality when $\gcd(k,n)=1$.

*Proof.* By multiplicativity it suffices to show $f(p^{a+b})\le f(p^a)f(p^b)$ for a prime $p$ and $a,b\ge 0$. The right side equals $\sum_{0\le i\le a,\,0\le j\le b}p^{-(i+j)}$. Every exponent $t\in[0,a+b]$ occurs at least once, as $i=\min(t,a)$, $j=t-i$; so the right side is at least $\sum_{t=0}^{a+b}p^{-t}=f(p^{a+b})$. If $\gcd(k,n)=1$ then for each $p$ one of $a,b$ is $0$ and equality holds. ∎

**Lemma 3 (abundancies are dense above $1$).** Let $1<A<B$ and $P\ge 1$. There is a squarefree $n$, all of whose prime factors exceed $P$, with $A\le f(n)<B$.

*Proof.* Let $q_1<q_2<\cdots$ be the primes exceeding $\max(P,\,A/(B-A))$. For each $i$, $q_i>A/(B-A)$ gives $1+1/q_i<B/A$. The products $\Pi_t=\prod_{i\le t}(1+1/q_i)$ increase to $\infty$ because $\sum 1/q_i=\infty$. Let $t$ be least with $\Pi_t\ge A$; then $t\ge 1$ since $\Pi_0=1<A$, and $\Pi_t=\Pi_{t-1}(1+1/q_t)<A\cdot B/A=B$. Take $n=q_1\cdots q_t$; then $f(n)=\Pi_t$. ∎

**Lemma 4 (shape of almost perfect numbers).** If $\sigma(k)=2k-1$, then $k=2^b w^2$ with $b\ge 0$ and $w$ odd, and
$$(2^{b+1}-1)\bigl(\sigma(w^2)-w^2\bigr)=w^2-1 .$$
If moreover $k\in\mathrm{AP}^*$, then $w>1$; in particular an odd element of $\mathrm{AP}^*$ is an odd square.

*Proof.* $\sigma(k)$ is odd. Write $k=2^b u$ with $u$ odd. Then $\sigma(k)=\sigma(2^b)\sigma(u)$ and $\sigma(2^b)=2^{b+1}-1$ is odd, so $\sigma(u)$ is odd. For an odd prime power, $\sigma(p^e)$ is a sum of $e+1$ odd terms, hence odd exactly when $e$ is even. So every exponent in $u$ is even, $u=w^2$. Now $(2^{b+1}-1)\sigma(w^2)=2^{b+1}w^2-1$; subtracting $(2^{b+1}-1)w^2$ from both sides gives the identity. If $w=1$ then $k=2^b$. ∎

## 3. The possible values of $a(n)$

For odd $n\ge 3$ put
$$\theta(n)=\frac{f(n)}{2\,(f(n)-1)}=\frac{\sigma(n)}{2(\sigma(n)-n)} .$$

**Theorem A.** Let $n\ge 2$. Then $a(n)$ exists, and:

1. **($n$ even)** $a(n)\in\{1,2,3\}$. Precisely, $a(n)=1$ if $f(n)\ge 2$; otherwise $a(n)=2$ if $f(2n)\ge 2$; otherwise $a(n)=3$.
2. **($n$ odd)** For $i\ge 0$, the power $2^i$ works for $n$ if and only if $2^i\ge\theta(n)$. Let $2^{i(n)}$ be the least power of $2$ that is $\ge\theta(n)$. Then $2^{i(n)}\le n$, and $a(n)=2^{i(n)}$ unless some $k\in\mathrm{AP}^*$ with $k<2^{i(n)}$ works for $n$, in which case $a(n)$ is the least such $k$. In all cases $a(n)$ is almost perfect.

*Proof.* (1) Let $n$ be even. Then $f(n)\ge f(2)=3/2$ by Lemma 1. If $3\nmid n$, then $f(3n)=\tfrac43 f(n)\ge 2$, so $3$ works. If $3\mid n$, then $6\mid n$ and $f(n)\ge f(6)=2$, so $1$ works. Since $1,2,3$ are deficient ($\sigma(1)=1$, $\sigma(2)=3$, $\sigma(3)=4$), $a(n)$ is the first of $1,2,3$ that works, which is the stated rule.

(2) Let $n\ge 3$ be odd. For $i\ge 0$, $\gcd(2^i,n)=1$, so $f(2^in)=(2-2^{-i})f(n)$. Hence $2^i$ works if and only if $(2^{i+1}-1)\sigma(n)\ge 2^{i+1}n$, i.e. $2^{i+1}(\sigma(n)-n)\ge\sigma(n)$, i.e. $2^i\ge\theta(n)$ (note $\sigma(n)-n\ge 1$). This holds for all large $i$, so $i(n)$ exists, and the powers of $2$ that work are exactly $2^i$ with $i\ge i(n)$. Choose $i$ with $2^i\le n<2^{i+1}$ and put $s=\sigma(n)-n\ge 1$. Then $(2^{i+1}-1)s\ge ns\ge n$, which rearranges to $2^{i+1}s\ge \sigma(n)$; so $2^i$ works and $2^{i(n)}\le 2^i\le n$.

Next, no deficient $k$ with $d(k)\ge 2$ equals $a(n)$. Suppose such a $k$ works, and let $2^j\le k<2^{j+1}$; then $k\ne 2^j$ because $d(2^j)=1$. By Lemma 2,
$$2\le f(kn)\le f(k)f(n)=\Bigl(2-\frac{d(k)}{k}\Bigr)f(n)\le\Bigl(2-\frac 2k\Bigr)f(n)<\bigl(2-2^{-j}\bigr)f(n)=f(2^jn),$$
where the strict step uses $2/k>2/2^{j+1}=2^{-j}$. So the smaller deficient number $2^j$ also works, and $k\ne a(n)$.

Since $2^{i(n)}$ works, $a(n)\le 2^{i(n)}$ and $a(n)$ is almost perfect. If $a(n)$ is a power of $2$ it is the least power of $2$ that works, namely $2^{i(n)}$. Otherwise $a(n)\in\mathrm{AP}^*$, $a(n)<2^{i(n)}$, and $a(n)$ is the least element of $\mathrm{AP}^*$ below $2^{i(n)}$ that works. ∎

**Corollary A1 (new, elementary).** Let $n\ge 3$ be odd and not perfect or abundant, so that $\theta(n)>1$. Then
$$\theta(n)\le a(n)<2\,\theta(n).$$
For even $n$, $a(n)\le 3$. In particular $a(n)<n$ for every $n\ge 3$ (while $a(2)=3$).

*Proof.* Let $k=a(n)$; it is almost perfect by Theorem A, so $f(k)=2-1/k$. By Lemma 2, $2\le f(kn)\le(2-1/k)f(n)$, which rearranges to $1/k\le 2(f(n)-1)/f(n)$, i.e. $k\ge\theta(n)$. For the upper bound, $\theta(n)>1$ forces $i(n)\ge 1$, and minimality of $i(n)$ gives $2^{i(n)-1}<\theta(n)$; so $a(n)\le 2^{i(n)}<2\theta(n)$. For odd $n\ge 3$, $a(n)\le 2^{i(n)}\le n$ and $n$ is not a power of $2$, so $a(n)<n$; for even $n\ge 4$, $a(n)\le 3<n$. ∎

**Corollary A2.** Conjecture 1 holds for every even $n$. For odd $n$, $a(n)\ne 3$, and Conjecture 1 fails at $n$ if and only if $a(n)\in\mathrm{AP}^*$.

*Proof.* Immediate from Theorem A, since $d(3)=2$. ∎

## 4. Conjecture 1 is equivalent to the almost perfect number problem

**Theorem B.** Conjecture 1 holds for all $n\ge 2$ if and only if $\mathrm{AP}^*=\varnothing$.

*Proof.* If $\mathrm{AP}^*=\varnothing$, Theorem A shows that every $a(n)$ is $3$ or a power of $2$.

Conversely let $k\in\mathrm{AP}^*$. Then $k\ge 3$ is not a power of $2$; choose $j\ge 1$ with $2^j<k<2^{j+1}$. Put
$$A=\frac{2k}{2k-1},\qquad B=\frac{2^{j+1}}{2^{j+1}-1}.$$
Since $x\mapsto x/(x-1)$ is decreasing on $(1,\infty)$ and $2k>2^{j+1}$, we have $1<A<B$. By Lemma 3 with $P=2k$ there is a squarefree $n$, all of whose prime factors exceed $2k$, with $A\le f(n)<B$. Then $n>1$, $n$ is odd, and $\gcd(n,k)=1$.

* $k$ works: $f(kn)=f(k)f(n)=\frac{2k-1}{k}f(n)\ge\frac{2k-1}{k}\cdot\frac{2k}{2k-1}=2$.
* No power $2^i\le k$ works: then $i\le j$, and $f(2^in)=(2-2^{-i})f(n)\le\frac{2^{j+1}-1}{2^j}f(n)<\frac{2^{j+1}-1}{2^j}\cdot\frac{2^{j+1}}{2^{j+1}-1}=2.$

Hence $a(n)\le k$, and $a(n)$ is not a power of $2$ (powers of $2$ above $k$ exceed $a(n)$; those at most $k$ do not work). Since $n$ is odd, $a(n)\ne 3$ by Corollary A2. So Conjecture 1 fails at $n$. ∎

*Remark.* If there is a prime $p$ with $2^{j+1}<p<2k$, one may take $n=p$: indeed $1+1/p\ge A$ iff $p\le 2k-1$, $1+1/p<B$ iff $p>2^{j+1}-1$, and $p>k$ gives $\gcd(p,k)=1$.

**Proposition B1 (shape of a counterexample).** Let $n$ be a counterexample to Conjecture 1 and $k=a(n)$. Then $n$ is odd, $k\in\mathrm{AP}^*$, and every prime factor of $n$ exceeds $k$.

*Proof.* By Corollary A2, $n$ is odd and $k\in\mathrm{AP}^*$. Let $2^j<k<2^{j+1}$. The deficient number $2^j<k$ does not work, so $(2-2^{-j})f(n)<2$, i.e. $f(n)<1+1/(2^{j+1}-1)$. A prime $p\mid n$ gives $f(n)\ge f(p)=1+1/p$ by Lemma 1, so $p>2^{j+1}-1$. Since $p$ is odd, $p>2^{j+1}>k$. ∎

## 5. Conjecture 2

**Theorem C.** Let $m\ge 1$.

* **(a)** For every $2\le n<p_m$, $a(n)\ne 2^m$.
* **(b)** $a(p_m)=2^m$, unless $\mathrm{AP}^*\cap[(p_m+1)/2,\,2^m)\neq\varnothing$; in that case $a(p_m)$ is the least element of this set.
* **(c)** Conjecture 2 holds if and only if no $k\in\mathrm{AP}^*$ admits a prime in the open interval $(2^{j+1},2k)$, where $2^j<k<2^{j+1}$.

*Proof of (a).* For $m=1$ the only $n<3$ is $n=2$, and $a(2)=3$ by Theorem A(1) ($f(2)=3/2$, $f(4)=7/4$). Let $m\ge 2$ and suppose $a(n)=2^m\ge 4$ with $n<p_m$. By Theorem A(1), $n$ is odd. The deficient number $2^{m-1}<a(n)$ does not work, so $(2-2^{1-m})f(n)<2$, i.e.
$$f(n)<1+\frac{1}{2^m-1}.$$
If $n$ is prime, then $n\le 2^m$ because there is no prime in $(2^m,p_m)$, and $n$ is odd, so $n\le 2^m-1$ and $f(n)=1+1/n\ge 1+1/(2^m-1)$, a contradiction. If $n$ is composite, let $q\le\sqrt n$ be its least prime factor. The divisors $1$, $n/q$, $n$ are distinct, so $f(n)\ge 1+1/q+1/n>1+1/\sqrt n$. Hence $\sqrt n>2^m-1$ and $n>(2^m-1)^2=2^{2m}-2^{m+1}+1\ge 2^{m+1}$, the last step because $2^{2m}\ge 2^{m+2}$ for $m\ge 2$. But $n<p_m<2^{m+1}$, a contradiction. ∎

*Proof of (b).* Write $p=p_m$. First, $2^m$ works: $f(2^mp)=(2-2^{-m})(1+1/p)\ge 2$ is equivalent to $p+1\le 2^{m+1}$, which holds since $p<2^{m+1}$. Now let $k<2^m$ be deficient with deficiency $d$. Then $k<p$, so $\gcd(k,p)=1$, and
$$f(kp)=\Bigl(2-\frac dk\Bigr)\Bigl(1+\frac1p\Bigr)\ge 2\iff (2k-d)(p+1)\ge 2kp\iff 2k\ge d(p+1).$$
If $d\ge 2$ this forces $k\ge p+1$, impossible. So $d=1$ and $2k\ge p+1>2^m+1$, whence $2^{m-1}<k<2^m$; thus $k$ is not a power of $2$ and $k\in\mathrm{AP}^*\cap[(p+1)/2,2^m)$. Conversely every element of this set is deficient and works by the same equivalence. ∎

*Proof of (c).* By (a), Conjecture 2 is equivalent to $a(p_m)=2^m$ for every $m\ge1$, and by (b) to $\mathrm{AP}^*\cap[(p_m+1)/2,2^m)=\varnothing$ for every $m$. A given $k\in\mathrm{AP}^*$ with $2^j<k<2^{j+1}$ can lie in $[(p_m+1)/2,2^m)$ only for $m=j+1$ (as $(p_m+1)/2>2^{m-1}$). It lies in that interval iff $p_{j+1}\le 2k-1$, i.e. iff some prime lies in $(2^{j+1},2k)$. ∎

**Corollary C1.** Conjecture 1 implies Conjecture 2. Unconditionally, for every $m\ge1$, $2^{m-1}<a(p_m)\le 2^m$, and $a(n)=2^m$ forces $n\ge p_m$.

*Proof.* Theorem B and Theorem C(c); the inequalities are Theorem C(a),(b). ∎

**Corollary C2 (Conjecture 2 confines $\mathrm{AP}^*$ to thin windows).** Assume Conjecture 2. Then every $k\in\mathrm{AP}^*$ with $k>2^{18}$ satisfies
$$2^j<k\le 2^j\Bigl(1+\frac{1}{25\,(j+1)^2(\ln 2)^2}\Bigr),\qquad\text{where } 2^j<k<2^{j+1}.$$

*Proof.* Let $x=2^{j+1}$; since $j\ge 18$, $x\ge 2^{19}>396738$. By Dusart's theorem (arXiv:1002.0442, Proposition 6.8) there is a prime $p$ with $x<p\le x\,(1+1/(25\ln^2x))$. By Theorem C(c) there is no prime in $(x,2k)$, so $p\ge 2k$, and $2k\le x(1+1/(25\ln^2 x))$ with $\ln x=(j+1)\ln 2$. ∎

So Conjecture 2 can fail only through an element of $\mathrm{AP}^*$, and an element of $\mathrm{AP}^*$ refutes Conjecture 2 unless it lies just above a power of $2$.
