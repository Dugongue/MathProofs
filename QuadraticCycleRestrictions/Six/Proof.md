# Twelve independent units and thirteen bad primes for a rational quadratic six-cycle

Suppose $x_0,\ldots,x_5$ form an exact rational six-cycle of $f(x)=x^2+c$, with $c\in\mathbb Q$. Indices are read modulo six. Let $S$ be the prime divisors of the reduced denominator of $c$.

**Theorem (computer-assisted).** The following twelve rational numbers are multiplicatively independent modulo signs.

$$
 s_{i,d}=x_i+x_{i+d},\quad
 (d,i)\in\{(1,0),\ldots,(1,4),(2,0),\ldots,(2,4),(3,0),(3,1)\}.
$$

Moreover, deleting the valuation row at 2 or the row at 3, for at least one of these choices, leaves the twelve columns of the valuation matrix of these numbers independent over $\mathbb Q$. The same conclusion holds for the pair of choices 2 and 5. In particular **$|S|\ge13$**.

The remaining three pair sums are determined up to signs by the three telescoping products. Thus the rank is maximal. The conclusion is necessary for a six-cycle. It does not exclude cycles of sufficiently large denominator support.

For context see [Flynn, Poonen and Schaefer](https://arxiv.org/abs/math/9508211), [Stoll's conditional argument for period six](https://arxiv.org/abs/0803.2836), [Eliahou and Fares on denominator primes](https://arxiv.org/abs/1903.08865) and [recent work with consecutive sums](https://arxiv.org/abs/2610.39820). The proof here uses no conjectural input. The [finite checker](Check.cpp) is part of the proof.

## 1. Local coordinates

By [Eliahou and Fares, Proposition 2.1 and Theorem 2.12](https://arxiv.org/pdf/1903.08865), the denominator of $c$ is $D^2$ with $4\mid D$, and $x_i=a_i/D$ in lowest terms. Their parameter convention reverses the sign of $c$. The case $c=0$ is immediate from $x^{64}=x$. For $p\in S$ put $b_p=v_p(D)-v_p(2)>0$.

The identity

$$
 x_{i+1}-x_{j+1}=(x_i-x_j)(x_i+x_j)
$$

makes every distinct-index sum nonzero. For $d=1,2$ the product of all six sums of offset $d$ is 1. For $d=3$ the product of the first three is $-1$. Hence the sums are units at good primes, where they are integral.

At odd $p\in S$, the numerators all have the same square modulo $p$. Choose signs $\sigma_i$ with $a_i/a_0\equiv\sigma_i\bmod p$. At 2 use the same prescription modulo 4. If two labels agree, $v_p(x_i+x_j)=-b_p$. Thus the corresponding difference valuation decreases by $b_p$ on moving forward one step. Two rotations of the sign word cannot agree forever, by periodicity. The word starts with $+1$ and has six distinct rotations. There are 27 such normalized words.

Set $T=1/(2x_0)$ and $x_i/x_0=\sigma_i(1+2Y_i)$. Then $v_p(T)=b_p$ and all $Y_i$ are in $p\mathbb Z_p$. Subtracting the equation at index zero from the one at $i$ gives

$$
 Y_i+Y_i^2=T\left((\sigma_{i+1}-\sigma_1)/2+
 \sigma_{i+1}Y_{i+1}-\sigma_1Y_1\right).
$$

These equations give unique formal series $Y_i\in T\mathbb Z[[T]]$ by coefficient recursion. They converge at the specified $T$. Their values agree with the actual $Y_i$ because two solutions in $p\mathbb Z_p$ agreeing modulo $p^r$ agree modulo $p^{r+1}$ by subtraction and the invertibility of $1+Y_i+\widetilde Y_i$.

For one word $w$ and offset $d$ put $U_i=1+Y_i+Y_{i+d}$. Call $i$ an agreement if $\sigma_i=\sigma_{i+d}$. For an agreement,

$$
 s_{i,d}=\sigma_i T^{-1}U_i.
$$

Otherwise let $j>i$ be the next disagreement for that offset. Then

$$
 s_{i,d}=T^{j-i-1}
 \frac{\sigma_j U_j}{\prod_{a=i}^{j-1}\sigma_a U_a}.
$$

Indeed the difference at a disagreement is $\sigma_i U_i/T$. Take the ratio of the differences at $j$ and $i$ and cancel the intervening agreement sums. The formula applies even if the next disagreement is six steps later.

In the twelve coordinates write these factorizations as $s=\eta_w T^{E_w} V_w$, where $\eta_w$ consists of signs, $E_w$ of integers, and $V_w$ of units with constant term one. In particular the valuation row is $b_p E_{w_p}$. The 27 dictionary rows span $\mathbb Q^{12}$. As a small witness the first twelve, in lexicographic order on sign words with $+$ first, have determinant 1500 in the displayed column order.

## 2. Good reductions and mandatory primes

For any odd good prime $q$, enumerate all $(c,x_0)$ modulo $q$. The reduced period $m$ divides six. If $m<6$, the cycle multiplier $\prod_{i=0}^{m-1}2x_i$ must be nonzero with multiplicative order $r$ and $6=mr$, allowing also $6=3mr$ at 3. These are the good-reduction alternatives of [Eliahou and Fares, Theorem 2.11](https://arxiv.org/pdf/1903.08865). At 5 there is no admissible residue pair. At 3 the only pair is $(0,1)$ with $m=1,r=2$.

For that pair write $g=f^2$ under composition and $x=x_0$. Then $\delta=g(x)-x=(f(x)-x)(f(x)+x+1)$ is nonzero and divisible by 9 in the 3-adics. With $\lambda=g'(x)\equiv1\bmod3$, expansion gives $g^3(x)-x\equiv(1+\lambda+\lambda^2)\delta\bmod\delta^2$. The coefficient is 3 modulo 9, making zero impossible. Consequently 2, 3 and 5 are all bad.

For each prime $7\le q\le239$ retain every admissible residue vector, repeating shorter orbits to length six, and take discrete logs of the twelve pair sums to a primitive root. Let $Z_q$ be this target set. All logs are taken modulo the **full** order $q-1$, retaining signs. For any integer column $h$, the log of the monomial $H=s^h=\prod s_{i,d}^{h_{i,d}}$ at a good prime must be among $z\cdot h$ for $z\in Z_q$.

## 3. Ruling out deficient rank

Suppose the rows used by bad primes have rank below twelve. Extend a row basis to eleven independent dictionary rows and take their primitive integer normal $h$. Then $H=\epsilon$ for a global sign $\epsilon$, by the valuations at every prime.

At an odd bad prime the actual word must satisfy $E_w h=0$ and $\eta_w^h=\epsilon$ by reduction. Furthermore $V_w^h(T)=1$. If the first nonconstant term of the formal series is $A_w T^r$, then $p^{b_p}\mid A_w$ by factoring out $T^r$. Compute $A_w$ through order ten, returning zero if no such coefficient occurs. Zero permits every prime. For efficiency compute the integral coefficients of $T V'_w/V_w$ coordinatewise. Their dot products with $h$ are the coefficients of the logarithmic derivative multiplied by $T$ for $V_w^h$. Its first nonzero coefficient at degree $r$ is $r A_w$.

For each normal and sign perform the following test.

1. For **all** dictionary words orthogonal to $h$ with the required sign, collect the corresponding $A_w$. Require 3 and 5 each to divide some entry.
2. At each test prime $q$, either some entry is divisible by $q$ or the good-reduction target set must realize $\epsilon$ under $h$.

There are 2,461,537 normal and sign trials after the first step, with multiplicities from different row bases. None survives the second. This proves maximal rank.

## 4. Ruling out two indispensable rows

Call a prime indispensable if deleting its valuation row drops the rank. Suppose 2 and $r\in\{3,5\}$ are both indispensable. Choose twelve independent rows $E_w$ among the actual words. Both primes occur in the basis and every nonbasis row lies in each of the two hyperplanes obtained by dropping one of their rows. Write $\Delta$ for the absolute determinant of the basis. Each row has squared norm at most 38 by enumeration, so $1\le\Delta\le38^6<2^{32}$.

A cofactor column annihilating the other eleven rows yields a monomial equal to $\pm2^{b_2\Delta}$, after choosing orientation. The analogous monomial for $r$ equals $\pm r^{b_r\Delta}$. By Section 1, any monomial with zero valuation at a bad prime $p$ reduces to a sign modulo $p^{b_p}$. Evaluating these two monomials at the opposite prime and raising to even powers gives

$$
 2^{b_2}\mid r^{2b_r\Delta}-1,\qquad
 r^{b_r}\mid 2^{(r-1)b_2\Delta}-1.
$$

Elementary lifting of exponents gives

$$
 b_2\le3+v_2(b_r\Delta),\qquad
 b_r\le1+v_r(b_2\Delta).
$$

Indeed $v_2(r^2-1)=3$ and $v_r(2^{r-1}-1)=1$ for both choices. Thus $M=\max(b_2,b_r)\le34+\log_2 M$, giving $M<40$. Since $3^{20}>38^6$, the second inequality gives $b_r\le23$, hence $b_2\le7+v_2(\Delta)$.

For the eleven rows other than the one at 2 let $h$ again be their primitive normal. For each outside dictionary row $E_w$ try it as the row at 2. Compute $\Delta$ by pairing it with the **unscaled cofactor column**. Set $e=E_wh\ne0$. Now

$$
 H=\pm 2^{be},\qquad 1\le b\le7+v_2(\Delta).
$$

At each test prime, the proposed value must equal a good-reduction monomial value or be congruent to a sign in case of bad reduction. Both signs at bad primes are permitted independently, enlarging the test. Of 562,353,204 choices of basis representative, outside row, exponent and sign, none survives. Thus at least one deletion in each pair preserves rank. With twelve bad primes every row would be indispensable, proving the stated lower bound.

## 5. Certificate

Compile [Check.cpp](Check.cpp) with GCC and assertions enabled.

~~~sh
g++ -std=c++17 -O3 Check.cpp -o check
./check
~~~

There are 2,173,461 representatives of eleven-element dictionary subsets under simultaneous cyclic rotation and complement normalization, of which 2,036,343 have rank eleven. This reduction is valid because the starting point on the hypothetical cycle may be moved. On the full fifteen coordinates rotation permutes positions, and omitting the last coordinate on each offset orbit is invertible on vectors of orbit sum zero. Thus independence is preserved. After rotation the word labels are renormalized and all local tests are applied afresh.

The checker uses fraction-free elimination. The final pivot is the signed maximal minor on pivot columns up to row order. Setting the free coordinate to that value and back-substituting gives the cofactor column up to sign. Dividing by the gcd gives $h$. All minors of size at most eleven have absolute value below $4.89\cdot10^8$ by the row norm bound. Products in elimination and back-substitution fit signed 64-bit arithmetic. Series arithmetic is integral. Through degree ten absolute coefficients of $Y_i$ are bounded by those of $B=T(1+2B)+B^2$ with zero constant term, and the logarithmic derivative coefficients are bounded using $2TB'/(1-2B)$ before forming the indicated short sums. The checker verifies the resulting dictionary entries are smaller than $10^7$ in absolute value. A final nonempty candidate list in either test triggers assertion failure.
