# Denominator congruences for rational quadratic cycles

Let $c\in\mathbb Q$ have reduced denominator $D^2$, with $4\mid D$. For primes $q\mid D$ put $h_q=v_q(D)-\mathbf 1_{q=2}$ and $Q_q=q^{h_q}$.

**Theorem.** Every rational periodic point of $x\mapsto x^2+c$ has period at most three under either of the following hypotheses.

1. Some prime $p\ge5$ dividing $D$, with $e=v_p(D)$, satisfies $Q_q^{p-1}\equiv 1\pmod {p^{e+1}}$ for all but at most one of the other primes $q\mid D$.
2. For $e=v_2(D)\ge3$, every odd $q\mid D$ satisfies $Q_q\equiv\pm1\pmod {2^e}$.

The first case covers $D=40M^5$ for every positive $M$ coprime to $10$. Take $p=5$ and allow $2$ as the exception, using Fermat's theorem and the binomial theorem for primes dividing $M$. The second covers $D=8M^2$ for every odd $M$. Neither family bounds the number of prime divisors. This is a restricted case of the [Flynn–Poonen–Schaefer conjecture](https://arxiv.org/abs/math/9508211).

## Local signs

Write $c=-A/D^2$. Suppose there is a cycle of length $n\ge4$. By [Morton's exclusion of period four](https://matwbn.icm.edu.pl/ksiazki/aa/aa87/aa8721.pdf), $n\ge5$. We use the denominator and pair-sum method of [Eliahou and Fares](https://arxiv.org/abs/1903.08865), retaining the time until the next sign disagreement.

The points are $X_i/D$ with $X_i$ integers prime to $D$ and indices cyclic modulo $n$. At a prime dividing $D$, a valuation below $-v_q(D)$ would double repeatedly and one above it would fall below it in one step. At any other prime a negative valuation would double repeatedly. We have

$$
X_i^2=A+DX_{i+1},\qquad D(X_{i+1}-X_{j+1})=(X_i-X_j)(X_i+X_j).
$$

For odd $q\mid D$ label $X_i$ by its sign relative to $X_0$ modulo $q$, possible by the first equation. For $q=2$ use its sign modulo four. For distinct indices with equal signs the valuation of $X_i+X_j$ is $\delta=\mathbf 1_{q=2}$, and for opposite signs the valuation of $X_i-X_j$ is $\delta$. With equal signs the valuation of the difference thus drops by $h_q>0$ at the next step. No two distinct shifts modulo $n$ can agree forever. Each sign word has least period $n$ and uses both signs.

For such a word $b$ put $k_b(i,j)=0$ if $b_i=b_j$, and otherwise let it be the least $t>0$ with $b_{i+t}\ne b_{j+t}$. Then $t\le n-1$, since two shifts of a binary word disagree at an even number of places. If $b$ is the word at $q$, the difference one step after an initial disagreement has valuation $\delta+(k_b-1)h_q$, by counting down to the next disagreement. The recurrence gives

$$
v_q((X_i+X_j)/2)=h_q k_b(i,j).
$$

No primes outside $D$ divide the pair sum, since multiplying around the cycle gives $\prod_{t=0}^{n-1}(X_{i+t}+X_{j+t})=D^n$. Thus each half-sum is a signed product of these powers of $Q_q$.

In a binary word of least period $n\ge5$, a most frequent sign occurs at least three times and has both possible successors. Otherwise it either never leaves itself or forces alternation by frequency.

## The dyadic case

For equal signs at $2$ we have $X_i\equiv X_j\pmod{2^e}$ by the recurrence since the next difference is even. The half-sums within that class are $\pm1$ modulo $2^e$ by hypothesis and are congruent to one another modulo $2^{e-1}$. As $e\ge3$, their residues modulo $2^e$ coincide. In a most frequent class compare any two indices against a third to get $X_i\equiv X_j\pmod{2^{e+1}}$. Their successors then agree modulo four, contradicting the two possible successors.

## An odd prime and one exceptional factor

Let $a_i\in\{1,-1\}$ be the signs at $p$, and $b$ the word at the exceptional prime $q$. If there is no exception take any other prime dividing $D$ as $q$. Put $U=Q_q^{p-1}$ and $k=k_b(i,j)$. For $a_i=a_j$ the difference is divisible by $p^e$ by the recurrence. Squaring the half-sum gives

$$
\left(\frac{X_i+X_j}{2}\right)^2
=A+\frac D2(X_{i+1}+X_{j+1})-\frac{(X_i-X_j)^2}{4}.
$$

Raising to $p-1$ and applying the factorization gives

$$
U^{2k}\equiv A^{p-1}+p^e H(a_{i+1}+a_{j+1})\pmod{p^{e+1}},\qquad
H=(p-1)A^{p-2}(D/p^e)X_0/2.
$$

Here $H$ is a unit at $p$. Among five indices some two agree in both signs, giving $k=0$. Hence $A^{p-1}\equiv1\pmod{p^e}$.

### When $U$ is not $1$ modulo $p^e$

Then $p\mid k$ for every pair with equal $a$ signs. Indeed $U\equiv1\pmod p$, and if $p\nmid 2k$ the valuation of $U^{2k}-1$ would equal that of $U-1$.

Call an $a$ class mixed if it contains both $b$ signs. On each mixed class the letters $b_{i+t}$ are constant as $i$ varies, for every fixed $1\le t<p$. This holds first across different $b$ signs and then by comparison with the other sign. On any unmixed class of size at least three, $k=0$ throughout and the congruence forces all $a$ successors equal by comparing against a third index. A largest class must therefore be mixed.

If both classes are mixed then $b_{i+1}$ and $b_{i+2}$ are functions of $a_i$. The first function is bijective since $b$ is nonconstant, so $a_{i+1}$ is determined by $a_i$, impossible. Otherwise the other class has runs of length at most two, since if it has size at least three its constant successor must leave it. The largest class contains consecutive positions, so the constants for $t=1,2,3$ on that class agree by overlap. Every position lies within these three steps after some member of the class, making $b$ constant, again impossible.

### When $U\equiv1\pmod{p^e}$

Expanding and dividing the difference by $p^e H$ gives constants $C,\lambda\in\mathbb F_p$ satisfying

$$
\lambda k_b(i,j)= C+a_{i+1}+a_{j+1}
\qquad(a_i=a_j,\ i\ne j).
$$

If $\lambda=0$, comparing against a third member in a largest class gives a contradiction. Assume $\lambda\ne0$. A repeated pair of labels $(a_i,b_i)$ forces $C\in\{0,2,-2\}$.

**First suppose $C=0$.** Within an $a$ class each $b$ sign occurs at most twice, and when repeated it has opposite $a$ successors. Thus $n\le8$. A class of size four is impossible. Pair its two members of one $b$ sign with those of the other by opposite $a$ successors. For both pairs $k$ is divisible by $p$, so their future $b$ letters agree within pairs at steps $1$ through $p-1$. For the other cross pairing the two $k$ values are nonzero and opposite modulo $p$, because these pairs have respectively two positive and two negative successors. But their mismatch tests agree through step $p-1$ by the first pairing. If one mismatches before step $p$, both values are identical, impossible. Otherwise both are between $p+1$ and $7$, with nonzero residues summing to at most $2(7-p)<p$, also impossible.

Thus $n\le6$. A class of size three has two members with the same $b$ sign and opposite $a$ successors. Pairing the third member with one of them gives different $b$ signs and opposite $a$ successors, so $p\mid k$ and $1\le k\le n-1$. This leaves only $p=5,n=6$ and two classes of size three. Both would supply disjoint pairs with $k=5$. For such a pair the two shifts disagree only at the initial place and the preceding place. The index difference must be coprime to six, since each orbit of translation by that difference has evenly many disagreements and these consecutive places must belong to the same orbit. Hence the difference is $\pm1$, and the word $b$ changes only at two consecutive boundaries. One letter occurs just once. Every disagreeing pair must contain that position, a contradiction.

**Now let $C=-2T$ with $T=\pm1$.** Every repeated label $(a_i,b_i)$ has only successor $a_{i+1}=T$. Thus each $a$ class of size at least three has at most one successor different from $T$. Both classes cannot have size at least three, since then at most two successors would differ from $T$ in the entire cycle. Denote the larger sign class by $L$ and the smaller by $S$, of sizes $r\ge3$ and $1\le s\le2$.

If $T=L$, the word $a$ is cyclically $L^r S^s$ since there is just one exit from $L$. On the $L$ block the $b$ letters are $0^{r-1}1$ after relabeling, because the exit must have a unique label. Let $d$ be that exit. Compare $d$ with $d-1$ and with $d-2$. Both $k$ values must agree modulo $p$ because the two successor sums agree. One equals one and the other exceeds one, since the two comparison positions have different next $b$ letters. Both are at most four. For $r=3$ this follows from $n\le5$. Otherwise take the last $1$ at position $h$ in the block from $d$ through $d+s$. For $j=1,2$ the letters at $h$ and $h+j$ differ since the next $1$ after $h$ is at $d+n$ and $r\ge4$. Thus $k_b(d,d-j)\le h-d+j\le4$. This contradicts $p\ge5$.

If $T=S$, then $r-1\le s$, forcing $r=3,s=2$ and the cyclic order $LLSLS$. The two $S$ positions have opposite $b$ letters since both lead to $L$. The unique $L$ leading to $L$ must have a different $b$ letter from the two leading to $S$. Compare it with those two. The next letters of the latter are opposite, so one $k$ equals one and the other is between two and four. Again their residues must agree, a contradiction. This finishes the proof. $\square$
