# Simultaneous inversion restrictions on compressed circulant rows

Let $n=4u^2$ with $u$ a positive integer. Suppose a sign row on the cyclic group $C_n$ has zero correlation at every nonidentity shift. Choose any divisor $d$ of $n$ and denote by $B\in\mathbb Z[C_d]$ the sums over the fibers of $C_n\to C_d$. Write $g$ for the generator of $C_d$, $*$ for inversion and $\mathbf 1$ for the sum of the group elements. Put
$$
 r=n/d,\qquad C=\frac{B+r\mathbf 1}{2}.
$$
The coefficients of $C$ count positive signs in the fibers, so they are integers in $[0,r]$. Also $BB^*=n\cdot 1$ by the quotient homomorphism.

## 1. The joint restriction

Choose any set of distinct primes dividing $u$. For each chosen $p$ put
$$
 a_p=v_p(u),\qquad P_p=p^{a_p},\qquad f_p=v_p(d),\qquad h_p=d/p^{f_p}.
$$
Assume that for each of them some positive $j_p$ satisfies
$$
 p^{j_p}\equiv-1\pmod{h_p}. \tag{1}
$$
The exponents may differ. For $h_p=1$ the condition is automatic. Let $M_0$ be the product of the chosen $P_p$ with $f_p=0$. List the remaining chosen primes in any order $p_1,\ldots,p_s$, writing $P_i=P_{p_i}$ and
$$
 \partial_i=1-g^{d/p_i},\qquad
 M_i=M_0 P_1\cdots P_i .
$$
Thus a factor $P_i$ uses the full exponent in $u$, even when the exponent retained in $d$ is smaller.

**Theorem.** For $0\le i\le s$ the following rows are integral.
$$
 W_i=\frac{\partial_i\cdots\partial_1 C}{M_i}.
$$
When $s=0$ we have $M_0\mid r$. When $s\ge1$, set
$$
 L_s=1,\qquad L_{i-1}=\left\lceil\frac{P_i L_i}{2}\right\rceil
 \quad (i=s,s-1,\ldots,2).
$$
For every ordering one has
$$
 r\ge M_1 L_1,\qquad M_s\le 2^{s-1}r. \tag{2}
$$

## 2. Local divisibility

Fix a chosen prime $p$, suppress subscripts in $a,f,h$, and put
$$
 b=v_p(2u),\qquad m=2b+1.
$$
Thus $v_p(n)=2b$ regardless of $f$.

Take a finite splitting field $F$ of $Y^h-1$ over $\mathbb F_p$. Present $F$ by a monic irreducible polynomial in one variable and lift that polynomial to a monic polynomial over $\mathbb Z/p^m$. Write $O$ for the quotient by the lifted polynomial. This ring is free over $\mathbb Z/p^m$ on the usual power basis, with residue field $F$ modulo the nilpotent ideal $pO$. Elements with nonzero reduction are units. Every simple root over $F$ lifts uniquely to a root of a given lift of the polynomial in $O$. Indeed at each step from modulus $p^k$ to $p^{k+1}$ the correction divided by $p^k$ solves a linear equation over $F$ with nonzero derivative coefficient.

In particular the $h$ roots $\eta$ of $Y^h-1$ lift with pairwise unit differences. Evaluation at them identifies $O[C_h]$ with a product of $h$ copies of $O$ by the Vandermonde determinant. Frobenius on $F$ lifts to an automorphism $\sigma$ of $O$ by sending its polynomial generator to the root lifting the $p$th power of the residue generator. The defining polynomial is separable modulo $p$, and the resulting linear map on the free module has invertible reduction, hence unit determinant. Uniqueness gives $\sigma(\eta)=\eta^p$. By (1), $\sigma^{j_p}(\eta)=\eta^{-1}$ simultaneously for all these roots.

If $f=0$, evaluating $BB^*=n$ gives
$$
 B(\eta)B(\eta^{-1})=n.
$$
The two factors have equal $p$-order by the automorphism, and the product has order $2b<m$. Every nonzero element of $O$ is a power of $p$ times a unit, so both orders are $b$. Inverting evaluation gives $p^b\mid B$ coefficientwise. This divisibility descends to integers since the power basis includes $1$. Also $v_p(r)=2b$. Consequently $p^a\mid C$ since division by two costs one power exactly when $p=2$.

Suppose now $f>0$. Write $g=(T,Y)$ under $C_d=C_{p^f}\times C_h$, with both coordinates generators. Put
$$
 Q=p^{f-1},\qquad \varphi=(p-1)Q,\qquad
 S=O[T]/(1+T^Q+\cdots+T^{(p-1)Q}).
$$
For $z=T-1$ the defining polynomial in $1+z$ reduces modulo $p$ to $z^\varphi$ and has constant coefficient $p$. Hence $z^\varphi=-pU$ where $U$ has constant coefficient one as a polynomial in $z$. We have $z^{m\varphi}=0$, so $U$ is a unit. The quotient $S/(z)$ is $F$. Every nonzero element of $S$ is a power of $z$ times a unit, by taking the largest ideal power containing it. Orders add whenever the product is nonzero. Freeness over $O$ ensures that $n$ remains nonzero, of order $2b\varphi$.

Write $B=\sum_{\ell=0}^{p^f-1}B_\ell(Y)T^\ell$, and put $F_\eta(T)=\sum_\ell B_\ell(\eta)T^\ell$. Then
$$
 F_\eta(T)F_{\eta^{-1}}(T^{-1})=n\quad\text{in } S.
$$
Inversion of $T$ preserves $(z)$ and the defining relation. Combining it with $\sigma^{j_p}$ on coefficients exchanges the first factor for the second. Hence both factors have order $b\varphi$, so $F_\eta(T)\in p^b S$. In the free basis $1,T,\ldots,T^{\varphi-1}$ the coefficients are
$$
 B_{q+tQ}(\eta)-B_{q+(p-1)Q}(\eta)
 \quad(0\le q<Q,\ 0\le t<p-1).
$$
All are divisible by $p^b$. Inverting evaluation shows that the integer rows $B_\ell$ are equal modulo $p^b$ whenever their indices agree modulo $Q$. Since $g^{d/p}=(T^{hQ},1)$, this gives
$$
 p^b\mid(1-g^{d/p})B,\qquad p^a\mid (1-g^{d/p})C.
$$
The last assertion uses $(1-g^{d/p})\mathbf 1=0$. This argument used the cyclotomic relation at order $p^f$ and the valuation of the original norm $n$.

## 3. Combining the primes

The differences commute and preserve divisibility. Each numerator in $W_i$ is therefore divisible by all the prime powers comprising $M_i$, proving integrality. When $s=0$, every $p$ chosen is absent from $d$, giving $M_0\mid r$ directly.

For $s\ge1$, a primitive character of $C_d$ takes $B$ to a number of modulus $\sqrt n$. It kills $\mathbf 1$ and is nontrivial on every $g^{d/p_i}$. Thus $W_s\ne0$. Write $\|W\|_\infty$ for the largest absolute value of its coefficients. We have $\|W_s\|_\infty\ge1$ and
$$
 P_i W_i=\partial_i W_{i-1},\qquad
 P_i\|W_i\|_\infty\le 2\|W_{i-1}\|_\infty .
$$
Rounding up at each step gives $\|W_1\|_\infty\ge L_1$. The first difference of $C$ has coefficients of absolute value at most $r$ since all counts lie in $[0,r]$. Hence $M_1L_1\le r$. Dropping the roundings yields the second inequality in (2).

## 4. When the full product is captured

For $s\ge1$ write $t_i=g^{d/p_i}$ and $H=\langle t_1,\ldots,t_s\rangle$. The orders $p_i$ are distinct primes, so $H$ is the direct product of the indicated cyclic subgroups. We have
$$
 W_s W_s^*=\left(\frac{u}{M_s}\right)^2
 \prod_{i=1}^s (2-t_i-t_i^{-1}),\qquad
 \sum_{x\in C_d} W_s(x)^2=2^s\left(\frac{u}{M_s}\right)^2. \tag{3}
$$
Indeed one may replace $C$ by $B/2$ in the mixed difference. The second identity reads off the identity coefficient using independence of the subgroups.

On each coset of $H$ every line parallel to a factor has sum zero in $W_s$, by telescoping along that factor. Every nonzero coset therefore contributes at least $2^s$ to the support. For one factor, at least two entries are needed. For more factors, slice along the last coordinate. At least two slices must be nonzero, and each satisfies the preceding bound in one lower dimension. Equality forces two slices that are negatives of each other, giving by induction a product of two-element sets with alternating signs and constant magnitude.

It follows that at most $(u/M_s)^2$ cosets carry nonzero entries. If $M_s=u$, exactly one does, with support of size $2^s$ and all nonzero entries of absolute value one by (3) and integrality. Thus
$$
 W_s=\pm g^e\prod_{i=1}^s (1-t_i^{b_i}),\qquad b_i\not\equiv0\pmod{p_i}.
$$
Comparing the support of the resulting autocorrelation with (3) on the $i$th factor alone forces $b_i\equiv\pm1\pmod{p_i}$. This includes $p_i=2$, where the two signs coincide modulo $p_i$. Absorbing inversions into a shift and an overall sign gives
$$
 W_s=\epsilon g^c\prod_{i=1}^s(1-t_i),\qquad \epsilon\in\{1,-1\}.
$$
Consequently a single shift and sign determine all characters nontrivial on every selected factor. For each such $\chi$,
$$
 \chi(B)=\epsilon\,2u\,\chi(g)^c .
$$
This follows by cancelling the nonzero product of differences at $\chi$.

## 5. A two-prime exclusion

Suppose $u=p^a q^b v$ with $p,q$ distinct odd primes, $a,b>0$ and $\gcd(v,pq)=1$. Write $P=p^a$ and $Q=q^b$. If each prime has even multiplicative order modulo the other, then
$$
 PQ+\max(P,Q)\le 4v^2. \tag{4}
$$

Indeed the half-order power is $-1$ modulo the other prime, by uniqueness of the nontrivial square root of one in a field of odd characteristic. If $x\equiv-1\bmod q^k$ for $k\ge1$, the binomial theorem gives $x^q\equiv-1\bmod q^{k+1}$. Thus a power of $p$ is $-1$ modulo $q^{2b}$ and also modulo $2q^{2b}$ by oddness. Interchanging the primes gives the other congruence in (1) for
$$
 d=2P^2Q^2,\qquad r=2v^2 .
$$
Applying (2) in both orders gives $P(Q+1)\le 2r$ and $Q(P+1)\le 2r$, proving (4).

For instance $u=3\cdot5\cdot13$ is excluded. We have $5^2\equiv-1\bmod 13$ and $13^2\equiv-1\bmod 5$. With $P=5$, $Q=13$, $v=3$ the left side of (4) is $78$ and the right side is $36$. On the same quotient the separate one-prime bounds $5\le18$ and $13\le18$ both hold.
