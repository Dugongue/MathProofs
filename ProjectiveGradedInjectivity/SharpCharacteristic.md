# A negative answer to uniform linear dependence in Jafari’s Theorem C

The question “Uniformity in the characteristic” in §11 of [Amir Jafari, *The Alon–Jaeger–Tarsi conjecture and graded injectivity for products of bases*, Hexagon 2612.04439v1](https://hexagonmath.org/pdf/2612.04439) asks whether the constants $K_r$ in Theorem C can be $O(r)$. **They cannot.** In characteristic two, for
$$
                 r_n=\left\lceil\frac{2^n-1}{n}\right\rceil,\qquad n\ge2,
$$
one must have
$$
 K_{r_n}\ \ge\ 2^{n-1}
  =\frac{r_n}{2}\big(\log_2 r_n+\log_2\log_2 r_n+o(1)\big).
 \tag{1}
$$
This matches both unbounded terms inside the parentheses of the preprint’s sufficient bound along this subsequence. The obstruction persists for arbitrarily large extension fields. We also determine the exact first degree of failure of multiplication and interpolation for the projective configurations giving the bound.

The determinant identities are classical Moore and Dickson constructions. See the [Encyclopedia of Mathematics on Moore determinants](https://encyclopediaofmath.org/wiki/Moore_determinant) and [notes on Dickson invariants](https://mathweb.ucsd.edu/~ssam/notes/dickson.pdf). In particular $D_s/D_{n-1}$ below is the specialization $\delta_{n;s}(1)$ in [Ha, Hai and Nghia, Definition 2.2](https://arxiv.org/pdf/2408.16250#page=6). We prove the needed identities directly. The conclusion concerns Jafari’s uniformity question, leaving the separate prime-field threshold question untouched.

## 1. Setup

Let $q$ be a prime power and $Q=q^m$. Take $n\ge2$, write $M=q^{n-1}$, and use the ring
$$
 B_Q=\mathbb F_Q[X_1,\ldots,X_n]/(X_1^Q,\ldots,X_n^Q).
$$
For a list $E$ of linear forms let $P_E$ be its product. Density at most $r$ means that every nonempty sublist $S$ has $|S|\le r\operatorname{rank}(S)$. The assertion of Theorem C under consideration requires injectivity of multiplication by $P_E^t$ in degrees
$$
                  d<Q-tK_r\qquad\text{if}\qquad Q\ge3tK_r
 \tag{2}
$$
for all such lists, with positive integer $t$.

Take $E$ to consist of one form $c_1 X_1+\cdots+c_nX_n$ for each line in $\mathbb F_q^n$, choosing the representative with first nonzero coordinate one. Its density is exactly
$$
                         \rho_n(q)=\frac{q^n-1}{n(q-1)} .
$$
Indeed rank over $\mathbb F_Q$ equals rank over $\mathbb F_q$ by the minor test. A rank $s$ sublist has at most $(q^s-1)/(q-1)$ elements, and the average of the first $s$ terms $1,q,\ldots,q^{s-1}$ increases with $s$. Equality holds for $E$.

For clarity, the list can also be included in a union of $\lceil\rho_n(q)\rceil$ bases without any partition theorem. Identify the coefficient vectors with $\mathbb F_{q^n}$ in an $\mathbb F_q$-basis, and take a generator $\gamma$ of its multiplicative group. The first $(q^n-1)/(q-1)$ powers starting at exponent zero represent the lines once each, by quotienting by $\mathbb F_q^\times$. Every consecutive block of $n$ powers is a basis since $\gamma$ has degree $n$ over $\mathbb F_q$. Finish the last block with further powers and rescale representatives as needed. Adding factors to a product preserves any exhibited kernel element.

## 2. Exact multiplication threshold

**Proposition.** For $t=q^k$, $k\ge0$, and $Q\ge tM$, multiplication by $P_E^t$ in $B_Q$ first has a nonzero homogeneous kernel at degree
$$
                               Q-tM. \tag{3}
$$

For $s\ge n-1$ let $D_s$ be the determinant with columns indexed by $i=1,\ldots,n$ and rows
$$
             (X_i),\ (X_i^q),\ \ldots,\ (X_i^{q^{n-2}}),\ (X_i^{q^s}).
$$
Its determinant expansion has distinct monomials, so is nonzero. Modulo each form in $E$, the columns satisfy a nontrivial dependence with coefficients $c_i$ since Frobenius powers fix the coefficients. Thus $P_E$ divides $D_s$ by unique factorization. Degree equality makes $D_{n-1}$ a nonzero scalar times $P_E$.

Every individual exponent of every monomial of $P_E^t$ is at most $tM$. A nonzero homogeneous polynomial of degree $d<Q-tM$ therefore gives a nonzero product in the polynomial ring with every exponent less than $Q$. This proves injectivity in that range, even for arbitrary positive integral $t$.

For the reverse inequality take
$$
                      h=(D_{m-k}/P_E)^t .
$$
It is nonzero homogeneous of degree $t(q^{m-k}-M)=Q-tM<Q$ and so survives in $B_Q$. But $hP_E^t=D_{m-k}^t$ lies in the defining ideal, by expansion along the final row and $t$th powering. This proves (3).

## 3. Consequences for the constants and for avoidance

For every integer $r\ge\rho_n(q)$, (2) forces
$$
                              K_r\ge q^{n-1}.
$$
Otherwise take $t=1$ and $Q=q^m$ arbitrarily large so the field size condition holds. The failure at degree $Q-M$ contradicts (2).

Take $q=2$. Since $r_n=2^n/n+O(1)$, we have $\log_2 r_n=n-\log_2 n+o(1)$ and $\log_2\log_2 r_n=\log_2 n+o(1)$. This gives (1). For arbitrary large $r$, choose $n$ with $r_n\le r<r_{n+1}$. Then $K_r\ge2^{n-1}$, in particular
$$
                      K_r\ge(1/4-o(1))r\log_2 r .
$$
The same argument works in each fixed characteristic $p$ by taking $q=p$. The constants may depend on $p$ in the resulting lower bound of order $r\log r$.

Even a claim about **existence only** of simultaneous nonzero values cannot have a field size threshold linear in $r$, uniformly in the characteristic. Set $Q=q^{n-1}$. At every point of $\mathbb F_Q^n$ the $n$ coordinates are linearly dependent over $\mathbb F_q$, so some form in $E$ vanishes. This also applies to the union of bases above. In the binary case $Q/r_n\to\infty$. Thus even one forbidden value per coordinate defeats any proposed universal positive multiple of $Q/r$ as an allowance once $n$ is sufficiently large.

## 4. Exact interpolation threshold with several forbidden values

Suppose $t=q^k$ and $Q\ge tM$. For each $z\in E$ forbid a set of at most $t$ values in $\mathbb F_Q$. Let $U$ be the set of points whose values avoid all forbidden sets.

**Proposition.** Every polynomial of total degree less than $Q-tM$ is determined by its values on $U$. The strict threshold is exact when the forbidden sets are all the same $k$-dimensional $\mathbb F_q$-subspace $V\subset\mathbb F_Q$.

Enlarge each forbidden set to size $t$. If a nonzero polynomial $f$ of degree below the threshold vanishes on $U$, multiply it by all factors $z-a$ over all forms $z$ and their enlarged forbidden values $a$. This polynomial vanishes on the whole grid. Its highest homogeneous part is the highest part of $f$ times $P_E^t$, nonzero with each exponent below $Q$ by Section 2. Reducing via $X_i^Q=X_i$ cannot change that top part because substitutions strictly lower total degree. The result is a nonzero polynomial with individual degrees below $Q$, which cannot vanish on the full grid by the univariate root bound in successive variables.

For the converse write $L_V(X)=\prod_{v\in V}(X-v)$. It is a monic polynomial defining an $\mathbb F_q$-linear map, even as a formal additive identity. For the zero subspace it is $X$. Adjoining one independent vector $u$ to $V$ replaces $L_V$ by
$$
               L_V^q-L_V(u)^{q-1} L_V,
$$
as seen by taking the product over the $q$ cosets. Induction proves the assertion.

Let $W=L_V(\mathbb F_Q)$, of dimension $m-k$. Replace the last row of $D_{m-k}$ by $(L_W(X_i))$ to form a determinant $D$. Its highest part is $D_{m-k}$ and it remains divisible by $P_E$ by the same dependence argument. The polynomial
$$
            (D/P_E)(L_V(X_1),\ldots,L_V(X_n))
$$
is nonzero of degree $t(q^{m-k}-M)=Q-tM$, since the substitution on leading terms is $X_i\mapsto X_i^t$. On a passing point the substituted denominator is nonzero by $\mathbb F_q$-linearity and $\ker L_V=V$, whereas the substituted determinant is zero because its last row vanishes. This proves exactness, including the empty passing set at $Q=tM$. $\square$
