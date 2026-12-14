# A conditional obstruction to small separating equations

This note specializes the algebraic natural proofs argument of [Bläser, Ikenmeyer, Lysikov, Pandey and Schreyer, Theorem 8.13 and Lemma 8.14](https://arxiv.org/pdf/1911.02534#page=43) to the family in [Border.md](Border.md). It uses the theorem there on NP-hardness and the distance estimate in [Robust.md](Robust.md).

Write $V_n$ for the complex $n\times n\times n$ tensors of border rank at most $n$. This is the orbit closure of the diagonal unit tensor under $\mathrm{GL}_n^3$. Indeed, the polynomial map
$$
 \Phi(A,B,C)=\sum_{j=1}^n A_j\otimes B_j\otimes C_j
$$
on three square matrices, using their columns, has image exactly the tensors of ordinary rank at most $n$. Invertible triples are dense, and their image is the specified orbit. Every coordinate of this parametrization has an arithmetic circuit constructible in polynomial time.

Set $n=r$ in the reduction. There is room to pad the first two factors from $N=a+1$ to $n$ since $|E|\ge 16m^2\ge k$. Projection onto the original factors cannot increase ordinary or border rank, and it contracts Frobenius norm. Thus the padded integer instances $P$ belong to $V_n$ in the colorable case. In the other case
$$
 \operatorname{dist}_F(P,V_n)\ \ge\ \|P\|_F/(10^5 n^9).
$$

**Conditional corollary.** Suppose $\mathrm{coNP}\not\subseteq\exists\mathrm{BPP}$, where the latter class consists of languages expressible by a polynomial-length existential witness followed by a BPP predicate. For every polynomial size bound $s$, infinitely many $n$ admit a padded no instance $P$ as above for which **every** rational polynomial vanishing on $V_n$ and nonzero at $P$ needs an arithmetic circuit of description length greater than $s(n)$. We use binary descriptions including rational constants and allow addition, subtraction and multiplication. A separating rational polynomial always exists. In each bounded degree, the condition $f\circ\Phi=0$ is a rational linear system on coefficients. A complex separator exists by closedness, so at least one element of a rational basis of the corresponding solution space separates $P$.

**Proof.** Otherwise, on all sufficiently large noncolorable graphs there would be a polynomial-length witness consisting of such a circuit for $f$, because $n$ is polynomially bounded in graph size and grows with it. The finitely many smaller cases could be decided directly. Verify the two assertions
$$
 f\circ\Phi\equiv0,\qquad f(P)\ne0.
$$
They give a BPP predicate by polynomial identity testing, also applied to a constant circuit for the second test. The first identity is equivalent to vanishing on $V_n$ by density. A colorable graph admits no valid witness. This places non-3-colorability, a coNP-complete problem, in $\exists\mathrm{BPP}$.

For clarity about bit costs, propagate numerators and nonzero constant denominators gate by gate, sharing subcircuits. This reduces each identity test to one on an integer circuit of polynomial description length $h$ with binary gates. Its degree is at most $2^h$. Evaluation on independent random integers in $[1,2^{h+4}]$ misses a nonzero polynomial with probability at most $1/16$ by the polynomial identity lemma. The value has at most $(h+6)2^h$ bits in absolute value by induction through the gates. Compute it only modulo a random integer in $[1,2^{4h+16}]$. Conditional on a nonzero value, at most $(h+6)2^h$ primes divide it. By the prime number theorem a random modulus is a prime avoiding them with probability $\Omega(1/h)$ for large $h$. A nonzero residue certifies nonvanishing even for composite moduli. Independent repetition yields bounded error with a polynomial bit budget. This justifies the test without a degree restriction on the separators.

The obstruction concerns complete separation, even for these robust outside points. It gives no difficulty guarantee for any particular explicit tensor, and it makes no claim about circuits with arbitrary complex constants at unit cost.
