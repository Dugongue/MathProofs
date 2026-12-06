# Counting simultaneous monomial twists over finite fields

Fix $n,s\ge1$ and pairs of integers $(a_j,b_j)$ for $1\le j\le s$. For a monomial matrix $P$, define $P^{[a]}$ by raising its nonzero entries to the $a$-th power, with the zero positions fixed. Let a monomial group act on $(\mathrm{GL}_n(\mathbb F_q))^s$ by

$$
(M_j)_j\longmapsto \bigl(P^{[a_j]}M_j(P^{[b_j]})^{-1}\bigr)_j.
$$

Fix a permutation subgroup $\Pi\le S_n$, a positive integer $d$, and $\epsilon\in\{0,1\}$. Use the subgroup of monomial matrices with permutation in $\Pi$ and

$$
\operatorname{sgn}(P)^\epsilon\,\prod\nolimits_{\text{nonzero entries }u}u
    \in (\mathbb F_q^\times)^d ,
$$

where $\operatorname{sgn}(P)$ is the sign of the underlying permutation.

**Theorem.** The number of orbits of this action is polynomial on residue classes of $q$, for all prime powers. In particular, for any fixed dimension and fixed arities, this holds for isomorphism classes of simultaneous multilinear products admitting a common natural basis in which mixed products vanish and the diagonal products of each arity form a basis. It also holds with the prescribed group restriction on natural-coordinate changes.

The simultaneous-products assertion uses $(a_j,b_j)=(1,b_j)$ with $b_j\ge2$. For these exponents put $g=\gcd(d,q-1)$, $u=\gcd_j(b_j-1)$ and $z_q=\gcd(u,q-1,n(q-1)/g)$. For $n\ge3$, the leading term on each infinite residue class is

$$
\frac{g z_q}{|\Pi|}\,q^{sn^2-n}.
$$

The constants $g$ and $z_q$ can be taken constant on the residue classes. The same leading term holds for $n=2$ and $s\ge2$. The assertion includes the ordinary perfect evolution-algebra action with $s=1$ and $b_1=2$. Wei and Zou give its monomial description and low-dimensional counts. The counting step below uses the monomial-equation method of Higman and Vaughan-Lee. [Wei–Zou](https://arxiv.org/abs/2310.12368) · [Vaughan-Lee](https://arxiv.org/abs/1707.09652)

## Burnside and cycle products

Entrywise powering on nonzero positions is a homomorphism of monomial groups. This follows because each nonzero entry in a product is the product of one entry from each factor. Multiplying the nonzero entries is also a homomorphism, so the specified subgroup is well defined. Its order is $|\Pi|(q-1)^n/g$, since the product of entries takes each nonzero value equally often in each permutation fiber.

Fix a permutation $\sigma\in\Pi$, with cycle lengths $\ell_1,\dots,\ell_t$. Let $v_i$ be the product of entries on cycle $i$. The number of monomial matrices with these products and this permutation is $(q-1)^{n-t}$, and the subgroup criterion depends only on the products. The matrix $P^{[a]}$ has a cyclic companion block $X^{\ell_i}-v_i^a$ on each cycle. For a coordinate $j$, a fixed invertible $M_j$ exists exactly when $P^{[a_j]}$ and $P^{[b_j]}$ are similar. When they are similar, the invertible intertwiners form a coset of the invertible centralizer of $P^{[a_j]}$. The fixed point count for the whole tuple is the product of these centralizer sizes, or zero if one similarity fails.

## Finite patterns for all the twists

Fix the characteristic $p$ when $p\le\max(n,2)$, and treat the larger characteristics as one regime. This can be done by residues of prime powers. The factorization $\ell_i=p^{u_i}m_i$ with $p\nmid m_i$ is constant in each regime. Work in $\mathbb F_{q^D}$ with $D=\operatorname{lcm}(1,\dots,n)$. It contains every root of every degree-at-most-$n$ cycle polynomial over $\mathbb F_q$. If $h=\operatorname{lcm}(m_1,\dots,m_t)$, it also contains all $h$-th roots of unity, since $X^{m_i}-1$ splits there for every $i$.

Introduce $w_i$ with $w_i^{\ell_i}=v_i$ and a primitive $h$-th root $\zeta$. For every tuple of cycle products there are exactly $\varphi(h)\prod_i m_i$ choices. The condition $v_i\in\mathbb F_q^\times$ is $w_i^{\ell_i(q-1)}=1$. For any exponent $a$ appearing in the action the distinct eigenvalue slots for the $i$-th block are

$$
w_i^a\zeta^{b h/m_i},\qquad 0\le b<m_i.
$$

Each slot contributes one Jordan block of size $p^{u_i}$, because the companion module of $X^{\ell_i}-v_i^a$ is cyclic. Record every equality between these finitely many slots and between a $q$-th power of a slot and any slot in the same list. This records the geometric eigenvalue classes, their Frobenius orbits, and the entire multiset of elementary divisors for each exponent. In particular it determines all required similarities.

An irreducible factor of degree $e$ with $t_i$ elementary divisors of length $i$ contributes

$$
q^{e\sum_{i,j}t_it_j\min(i,j)-e\sum_i t_i^2}
\prod_i|\mathrm{GL}_{t_i}(\mathbb F_{q^e})|
$$

to the centralizer. In fact the primary endomorphism algebra has dimension $e\sum t_it_j\min(i,j)$ by the homomorphisms between cyclic modules. Reducing same-length blocks modulo the irreducible factor gives its quotient $\prod_i M_{t_i}(\mathbb F_{q^e})$. The kernel is nilpotent. On a vector of valuation at least $v$ in a length-$i$ summand, a kernel map to length $j$ raises the weight $2v-i$ strictly, since it gains valuation $\max(j-i,0)$ when $j\ne i$ and gains at least one when $j=i$. Thus units lift, giving the formula. Distinct primary parts have no homomorphisms between them, and each fixed pattern contributes a fixed polynomial centralizer factor in $q$.

To impose the restriction on natural-coordinate changes, add a variable $x\in\mathbb F_q^\times$ satisfying

$$
x^d=\operatorname{sgn}(\sigma)^\epsilon\prod_i w_i^{\ell_i}.
$$

Each eligible tuple has exactly $g$ such lifts, a constant on residue classes modulo $d$. If the sign is negative in odd characteristic, introduce $y$ with $y^2=1$ and $y\ne1$ for that sign. The field condition for $x$ is $x^{q-1}=1$. Primitive-order conditions for $\zeta$, and all slot equalities, slot inequalities and group restrictions are therefore monomial equations or inequations with polynomial exponents in $q$.

## Counting a pattern

In a cyclic group of order $Q=q^D-1$, a system of monomial equations amounts to $A(q)v=0\bmod Q$ for an integral matrix with polynomial entries. If there are $k$ variables, the number of solutions is the index of the lattice generated in $\mathbb Z^k$ by the rows of $A(q)$ and by $QI_k$. Indeed the solutions are the homomorphisms from the lattice quotient into $\mathbb Z/Q$, and the quotient has exponent dividing $Q$. The index is the gcd of the $k$-row minors of the stacked matrix.

Factor the primitive polynomial gcd $D_0$ from those minors over $\mathbb Z[X]$. The remaining polynomials have gcd one over $\mathbb Q[X]$, so an integral polynomial combination equals a fixed nonzero integer after clearing denominators. Their evaluated gcd consequently depends only on the residue of $q$ modulo that integer's absolute value. The factor $D_0$ has no zero on $q>1$, since it divides the minor $(X^D-1)^k$. Its sign is constant, so the lattice index is polynomial on residue classes. Inclusion–exclusion gives the same conclusion for each equality-and-inequality pattern.

After weighting by the centralizer polynomials, divide by the uniform numbers of lifts. Burnside then divides $\sum_{\sigma,v} (q-1)^{n-t}$ times the appropriate fixed-point contributions by $|\Pi|(q-1)^n/g$. On a common residue class this produces a rational function with denominator a fixed constant times a power of $q-1$. Polynomial division writes it as a rational-coefficient polynomial plus a rational function tending to zero. The difference between an integer orbit count and the polynomial lies in a fixed discrete subgroup of $\mathbb Q$. The remainder therefore vanishes for all sufficiently large prime powers in the class. If infinitely many occur, its numerator is identically zero. If finitely many occur, use polynomial interpolation at those values. This proves the theorem for every prime power.

## Simultaneous products and the leading coefficient

For an arity $b_j\ge2$, the vanishing of a mixed product with $b_j-1$ inputs in column $v$ of a basis change and one in a different column $w$ forces $P_{iv}^{b_j-1}P_{iw}=0$ in each row. Here invertibility of the diagonal-product vectors supplies their independence. Thus the basis change is monomial. Conversely every monomial change preserves the mixed-product zeros, and its change of structure matrix has the prescribed form, up to replacing the basis change by its inverse. This proves the isomorphism interpretation.

In the simultaneous-products action the scalar matrices $\lambda I$ that fix all tuples are those with $\lambda^u=1$ in the subgroup. Their number is $z_q$, since the group condition requires $\lambda^{n(q-1)/g}=1$. Every nonscalar matrix has endomorphism-centralizer dimension at most $(n-1)^2+1$. Over an algebraic closure the dimension is a sum of squares of Jordan column lengths over the eigenvalues. Those lengths sum to $n$ and only a scalar can have a single length $n$. The nonscalar fixed point count in each tuple coordinate is thus at most $q^{n^2-2n+2}$. Their averaged contribution is $O(q^{s(n^2-2n+2)})$, whereas the scalar contribution is

$$
\frac{g z_q}{|\Pi|}\frac{|\mathrm{GL}_n(\mathbb F_q)|^s}{(q-1)^n}
=\frac{g z_q}{|\Pi|}\,q^{sn^2-n}+O(q^{sn^2-n-1}).
$$

Under the stated conditions the nonscalar exponent is strictly smaller than $sn^2-n$, proving the leading term. The same estimate before averaging shows that the fraction of tuples with a stabilizer larger than the fixing scalars is $O(q^{n-s(2n-2)})$.
