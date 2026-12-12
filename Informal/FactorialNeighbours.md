# Large factorials and their two neighbours

**Conditional theorem.** Write $R(a)$ for the product of the distinct primes dividing a positive integer $a$. Assume for some nonnegative integer $L$ that adjacent positive integers $a,b$ satisfy

$$
\max(a,b)^3\le 2^L (R(a)R(b))^4.
$$

Whenever $n>4608+L$, each of $n!-1$ and $n!+1$ has a prime divisor of multiplicity exactly one. Neither is a perfect power with exponent at least two.

This uses the adjacent-integer instance of [the announced abc bound](https://github.com/openai/math/blob/main/preprints/The-abc-conjecture-December-11-2026/README.md) at $\varepsilon=1/3$, cubed with constant rounded up to a power of two.

**Proof.** Suppose all primes dividing $a$ are at most $n$ and every prime dividing $b$ occurs at least twice. Write $M=\max(a,b)$. Since $R(b)^2\le b$,

$$
M^3\le 2^L R(a)^4 b^2\le 2^L R(a)^4 M^2.
$$

The primorial through $n$ is at most $4^n$. Indeed this is immediate for $n=1,2$, and even indices above two add no prime. At $n=2k+1$ the product of primes strictly above $k+1$ through $2k+1$ divides $\binom{2k+1}{k}$, at most $2^{2k}$ since the two central terms are equal. Multiplication by $4^{k+1}$ completes the induction. Consequently $a\le M\le 2^{L+8n}$.

But $a=n!$ has no prime factor exceeding $n$ and satisfies

$$
n!\ge512^{n-512}=2^{9(n-512)}>2^{L+8n}
$$

in the stated range. This proves the result on both sides.

For the [Brocard–Ramanujan problem](https://www.erdosproblems.com/398), this leaves a finite check once $L$ is specified. It gives no practical value for $L$ and does not establish that $4,5,7$ are the only solutions.
