# Residue counts and translation orbits on finite abelian groups

Let $G$ be a finite abelian group of order $N$ and exponent $l$, with a fixed perfect pairing $B:G\times G\to\mathbb C^\times$. A finite alphabet has nonnegative integral letter weights and weight polynomial $P(X)=\sum_a X^{w(a)}$. Assume that there is one letter of weight zero. For a word $f:G\to A$, its weight is $\sum_g w(f(g))$ and its residue is $\sum_g w(f(g))g$ in $G$. Write $S_P(k,r)$ for the number of words of weight $k$ and residue $r$. Write $T_P(k,r)$ for the number of translation orbits of words of weight $k$ whose stabilizer $H$ satisfies $B(h,r)=1$ for every $h\in H$.

**Theorem.** If $G$ is nontrivial, then $S_P(k,r)=T_P(k,r)$ for every weight and residue if and only if $X^{\deg P}P(1/X)$ is a product of cyclotomic polynomials whose indices are coprime to $l$. The empty product is allowed.

For the bounded digits $P(X)=1+X+\cdots+X^{q-1}$ with $q\ge2$, the counts agree for every $r$ whenever $k<q$ or $\gcd(q,k,l)=1$. At the first possible failing weight $q$, the exact discrepancy is

$$
S_P(q,r)-T_P(q,r)=1-|G[q]|\,\mathbf 1_{r\in qG}.
$$

In particular, if $\gcd(q,l)>1$, weight $q$ gives a discrepancy at every residue. These statements extend the cyclic weight-and-residue comparison of Dougherty-Bliss and Elizalde to arbitrary finite abelian groups, including translation on finite discrete tori. A letter weight may have several allowed letters in the general theorem. [Dougherty-Bliss and Elizalde, Problem 5.6](https://arxiv.org/html/2603.15830v1#S5) · [Chan](https://arxiv.org/abs/1802.03507) · [Multidimensional necklaces](https://arxiv.org/abs/2108.01990)

## A character formula

Put $\chi_h(g)=B(h,g)$. For a character $\chi_h$ of order $d$, define

$$
F_d(X)=P(X^d)^{N/d},\qquad
Q_d(X)=\left(\prod_{\zeta^d=1}P(\zeta X)\right)^{N/d}.
$$

The polynomial $F_d$ counts words fixed by translation by $h$, since it has $N/d$ cycles of length $d$. For a word with stabilizer $H$, the weighted sum of its contributions over the translations fixing it is

$$
\sum_{h\in H}\overline{\chi_h(r)}
= |H|\,\mathbf 1_{r\in H^\perp}.
$$

Its orbit has $N/|H|$ words. On the other hand, character orthogonality detects residue $r$ by summing
$\overline{\chi_h(r)}\prod_{g\in G}P(\chi_h(g)X)$ over $h$ and dividing by $N$. Each $d$-th root occurs $N/d$ times among the values of $\chi_h$. Therefore

$$
N\sum_k\bigl(S_P(k,r)-T_P(k,r)\bigr)X^k
= \sum_{h\in G}\overline{\chi_h(r)}
       \bigl(Q_{\operatorname{ord}(h)}(X)-F_{\operatorname{ord}(h)}(X)\bigr).
$$

In particular the right side depends on the given group and residue, so the counts are independent of the particular perfect pairing used. Indeed, the characters of each order are the same set for every such pairing.

An entirely integral formula groups the characters according to $d$ and uses

$$
\sum_{\operatorname{ord}(\chi)=d}\overline{\chi(r)}
=\sum_{e\mid d}\mu(d/e)\,|G[e]|\,\mathbf 1_{r\in eG}.
$$

To verify it, use Möbius inversion on character orders. The characters of order dividing $e$ are exactly the characters of $G/eG$, and the character sum on that quotient vanishes away from its identity.

## Classification of alphabets

Write $P(X)=\prod_{i=1}^D(1-\lambda_i X)$ over the complex numbers, including multiplicities. Orthogonality in the variable $r$ shows that equality at all weights and residues holds exactly when $Q_d=F_d$ for every occurring order $d$. All polynomials have constant term one. Equality of the $(N/d)$-th powers therefore implies equality of their bases. Because

$$
\prod_{\zeta^d=1}(1-\lambda_i\zeta X)=1-\lambda_i^d X^d,
$$

the condition is that $\{\lambda_i^d\}_i$ and $\{\lambda_i\}_i$ coincide as multisets. The exponent $l$ occurs as an order in a finite abelian group. For $d=l$ the power map thus permutes a finite set of nonzero numbers. Each satisfies $\lambda_i^{l^t}=\lambda_i$ for some $t>0$. Each order divides $l^t-1$ and is coprime to $l$. Since the reciprocal polynomial is monic integral, its roots then occur with equal multiplicity within each cyclotomic class.

Conversely, suppose the reciprocal polynomial has the stated factorization. For $d\mid l$, raising to the $d$-th power permutes the primitive roots of every occurring cyclotomic order. It preserves their multiplicities and gives $Q_d=F_d$ for every $d$. The character formula proves equality.

## First discrepancy for bounded digits

Write $b=\gcd(q,d)$. The two products for bounded digits are

$$
Q_d(X)=\frac{(1-X^{qd/b})^{bN/d}}{(1-X^d)^{N/d}},\qquad
F_d(X)=\frac{(1-X^{qd})^{N/d}}{(1-X^d)^{N/d}}.
$$

Both contain only degrees divisible by $d$. If $d\mid k$ and $\gcd(q,k,l)=1$, then $b=1$ and they coincide. At weights below $q$, both numerators contribute only their constant terms. At weight $q$ the only possible nonzero terms have $1<d\mid q$. Their coefficient in $Q_d-F_d$ is $-N$, because $b=d$ and the first numerator has its first nonconstant term $-NX^q$. Summing the resulting character coefficients over the characters of order dividing $q$, then removing the trivial character, gives the claimed discrepancy.
