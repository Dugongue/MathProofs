# A PORC count for the weighted-cycle stratum

[Conjecture 8 of Kaygorodov, Martín González and Viruel](https://arxiv.org/html/2610.22248v1#S2.SS3) asks whether, for each dimension $l$, the number of isomorphism classes of **all** perfect $l$-dimensional evolution algebras over $\mathbb F_q$ is polynomial on residue classes in $q$. Here is an exact periodic count for the smaller family of single weighted cycles $C_l(a)$, $a\in\mathbb F_q^\times$. By definition $C_l(a)$ has natural basis $e_0,\ldots,e_{l-1}$, zero mixed products, $e_i^2=e_{i+1}$ for $i<l-1$, and $e_{l-1}^2=a e_0$. [Alshatnawi, Costoya and Viruel, Remark 9.2](https://arxiv.org/html/2607.15154#S9) record that every directed cycle with nonzero edge weights can be normalized to this form. The count leaves the full conjecture open.

Let $l\ge2$, $N=2^l-1$, and $g=\gcd(N,q-1)$. The number $c_l(q)$ of isomorphism classes among the $C_l(a)$ is

$$
c_l(q)=\frac1l\sum_{s=0}^{l-1}\gcd(g,2^s-1),
\qquad \gcd(g,0)=g.
$$

**Proof.** Every $C_l(a)$ is perfect because the squares of its natural basis form a basis. The monomial isomorphism argument for weighted cycles gives

$$
C_l(a)\cong C_l(b)
\quad\Longleftrightarrow\quad
[a]=[b]^{2^s}\text{ in }\mathbb F_q^\times/(\mathbb F_q^\times)^N
\text{ for some }0\le s<l.
$$

The multiplicative group of $\mathbb F_q$ is cyclic, so the power-class quotient is cyclic of order $g$. The map $x\mapsto x^2$ acts on it and has order dividing $l$, since $2^l\equiv1\pmod N$. For the $s$th power of this action, a class is fixed exactly when its $(2^s-1)$st power is one; a cyclic group of order $g$ has $\gcd(g,2^s-1)$ such elements. Burnside's lemma gives the formula.

For completeness, the weighted-cycle criterion follows directly from the product. If $e_i\mapsto\sum_j c_{ji}f_j$ is an isomorphism, the products of distinct $e_i$ vanish. The target squares $f_j^2$ form a basis, so for each row $j$ at most one $c_{ji}$ is nonzero. Invertibility makes the matrix monomial. Its permutation preserves the directed cycle and is therefore a rotation $s$. Writing $e_i\mapsto\lambda_i f_{i+s}$ and comparing squares gives $a_i\lambda_{i+1}=b_{i+s}\lambda_i^2$ for the edge weights $a_i,b_i$. Eliminating the $\lambda_i$ gives $\lambda_0^{2^l-1}=a/b^{2^s}$; conversely such a root determines a monomial isomorphism by the same recurrence. This proves the criterion used above.

Because $g$ depends only on $q\bmod N$, the function $c_l(q)$ is periodic with period $N$ on prime-power inputs, hence PORC with constant polynomial pieces. For $l=2$, it is $2$ when $q\equiv1\pmod3$ and $1$ otherwise. For $l=12$ and $q\equiv1\pmod{4095}$, the fixed-point counts sum to $4212$, giving $c_{12}(q)=351$.

## Idempotent crossover

An idempotent in $C_l(a)$ has coordinates $x_{i+1}=x_i^2$ for $i<l-1$ and $x_0=a x_{l-1}^2$. A nonzero one therefore exists exactly when $x_0^{2^l-1}=a^{-1}$ has a solution, or equivalently $[a]=1$ in the same power-class quotient $G$. When a root exists, all roots form a torsor for $\mu_N(\mathbb F_q)$, a group of size $g$. The identity is one rotation orbit, so **exactly one** of the $c_l(q)$ weighted-cycle isomorphism classes has $g+1$ idempotents including zero. The other $c_l(q)-1$ classes have only the zero idempotent.

If $T$ marks the **total** number of idempotents, including zero, the class enumerator is therefore

$$
Z_l(q;T)=T^{g+1}+(c_l(q)-1)T.
$$

The two coefficients and the exponent depend only on $q\bmod N$.

Consequently, an idempotent-free weighted cycle exists over $\mathbb F_q$ in some dimension $l\ge2$ exactly when $q-1$ has an odd divisor greater than $1$. Indeed, the quotient $G$ is nontrivial exactly when $\gcd(2^l-1,q-1)>1$. One direction is immediate because $2^l-1$ is odd. Conversely, if an odd prime $r$ divides $q-1$, take $l$ to be the multiplicative order of $2$ modulo $r$; it is at least $2$, and $r\mid2^l-1$, making $G$ nontrivial.

For fields with $q-1$ a power of $2$, every weighted cycle has a nonzero idempotent, but this does not negate the general odd-extension conjecture: every finite field has a cubic extension, and [Theorem 18(2) in the survey](https://arxiv.org/html/2610.22248v1#S2.SS1.SSS5) constructs an idempotent-free perfect two-dimensional evolution algebra from any cubic extension. The finite-field branch therefore shows exactly where the weighted-cycle sufficient construction stops, while the broader conjecture's conclusion still holds there.

This stratum includes the weighted-cycle form used in the imaginary-quadratic extension-world example, but counting this stratum alone does not count arbitrary invertible structure matrices or decide Conjecture 8. The formula is an informal mathematical proof; no new Lean certificate was checked.

Let $N_l(q)$ denote the full number in Conjecture 8 and let $R_l(q)=N_l(q)-c_l(q)$ count all remaining isomorphism classes. Since PORC functions are closed under addition and subtraction, $N_l$ is PORC exactly when $R_l$ is PORC. In the conjecture's positive world, both functions are PORC; in a negative world, a non-PORC dimension must lie in the remaining stratum. This is an exact decomposition of the counting question, not a closure of the full conjecture.
