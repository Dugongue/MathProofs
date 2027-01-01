# No small proper divisor, even over the algebraic closure

Write $\tau$ for the number of nonzero monomials. The characteristic-zero sparsity example of [Bhargava, Hu and Shaaban, Theorem 3.1](https://arxiv.org/abs/2612.07697v1) has a dense divisor. [Ye, §5](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper) obtains a dense irreducible factor over the rationals and gives a separate obstruction to finding any small proper divisor in prime characteristic. Here the rational lower bound holds simultaneously for **all** nonconstant proper divisors.

**Theorem.** Fix $k\ge2$. For infinitely many $d$ there are homogeneous integral polynomials $F$ of maximum individual degree $d$, with $O_k(d)$ variables, total degree $O_k(d)$ and coefficient bit length $O_k(d\log d)$. Each is a product of exactly $k$ distinct absolutely irreducible rational factors. With $s=\tau(F)$, every nonconstant proper divisor over any characteristic-zero extension of the rationals has at least

$$
 s^{\Omega_k(d^{1/3}/\log d)}
$$

terms. Moreover, for each of these fixed $d$ there are arbitrarily large inputs retaining the support bound and the same number of factors, now with growing total degree and variable count. Even finding one proper divisor in expanded form cannot have bit cost $g(d)\ell^C$ for arbitrary input bit length $\ell$, a fixed constant $C$ and a finite function $g$.

## A family of sparse multiples with no common factor

Take $r\ge3$, $u=r^3$, $d=u+r-1$, and $b=\binom r2$. Let $L_i$ be the sum of the $r^2$ distinct variables in row $i$ of an $r$-row array. Write $h=h_u(L_1,\ldots,L_r)$ for the sum of all monomials of degree $u$ in the $L_i$, and put

$$
 V=\prod_{i<j}(L_i-L_j),\qquad A=Vh,\qquad C_e=V/(L_i-L_j)\quad(e=\{i,j\},\ i<j).
$$

The $C_e$ have gcd one over every extension since their defining linear forms are pairwise nonproportional. The polynomial $h$ has exactly $\binom{2u-1}u$ terms by positivity and row degrees. Yet

$$
 \log\tau(C_e),\quad\log\tau(h C_e)=O(r^2\log r).
$$

Indeed $A$ is the alternant on exponents $d,r-2,r-3,\ldots,0$. Expand in the first column and divide by $V$ to get $\sum_i L_i^d/\prod_{j\ne i}(L_i-L_j)$, the coefficient of $z^u$ in $\prod_i(1-L_i z)^{-1}$ by partial fractions. In each determinant term the largest power has at most $(d+1)^{r^2}$ monomials, and the remaining exponents sum to at most $b$. The same estimate works for $V$. Dividing either determinant by one specified difference preserves this logarithmic bound. Pair permutations interchanging the two indicated rows. The difference of powers quotient replaces their row product by at most $d$ products with row exponents at most $d$. Even counting both rows and the original largest row separately costs at most $(d+1)^{3r^2}$, with at most $(r^2)^b$ choices on the remaining rows and at most $r!$ permutations. The same expansion bounds absolute coefficient sums by $r!d(r^2)^{u+b}$ up to a constant factor.

## A cycle of irreducibles

Place an independent array on each arc of a directed $k$-cycle. Denote the data on the arc leaving $j$ by subscript $j$, reading indices cyclically. With fresh labels and fresh $W_j$ put

$$
 G_j=\sum_e (Y_{je} h_j+T_{je} W_j^u) C_{j-1,e},\qquad F=\prod_jG_j.
$$

These polynomials are homogeneous. The coefficients in each linear form in the labels have gcd one, since $h_j$ and $W_j$ are coprime and the incoming cofactors have gcd one. The form is irreducible over the fraction field in the other variables. Gauss's lemma works over the algebraic closure. Private labels distinguish the factors.

Each label choice in $F$ leaves on each arc just $C_e$ or $h C_e$, up to a monomial outside the array. Hence $\log s=O_k(r^2\log r)$. Individual degrees are at most $d$ by the alternant and division. Equality holds by choosing an edge avoiding the first row, since division then preserves degree $d$ in any first-row variable. Distinct label choices cannot cancel. The size and height assertions follow from the preceding estimates and $k$ being fixed.

For any proper nonempty set of vertices, take an arc leaving the set. Choosing a $Y$ label at its tail exposes a whole $h$ on that array, with no incoming cofactor from the absent head. The remaining nonzero polynomials involve disjoint variables from this array. The coefficient of this label choice therefore has at least $2^{u-1}$ terms. Unique factorization finishes the proof for one array per arc.

## Repetition at fixed individual degree

On each arc take $m$ disjoint arrays, replace $h$ by the product of all $m$ copies and $V$ by their product, and index $C_e$ by **one** edge of **one** array, deleting its linear form from the full product. Replace $W_j^u$ by a product of $m$ private $u$-th powers in distinct variables. The gcd argument is unchanged. Now the intact arrays in the full product carry $V$ or $A$, and the exceptional array carries one of the two quotients above. Thus

$$
 \log s=O_k(mr^2\log r),\qquad
 \min_{P\mid F,\ 0<\deg P<\deg F}\log\tau(P)\ge m(u-1)\log 2.
$$

For fixed $r,k$ the number of variables and the coefficient bit length are $O_{r,k}(m)$, so $\ell\le s\,\mathrm{poly}_{r,k}(m)$ in the term table model. First choose $r$ large enough to beat any proposed constant exponent, then let $m$ grow. The conclusion concerns writing expanded answers. It puts no such restriction on circuits.

## An extremal transfer independent of the alternant

Let $f=gh$ be any product over any field with $\tau(f)=s>1$, of individual degree at most $d\ge1$. Either factor can be the denser one. On the directed cycle use $m$ disjoint copies per arc. At each vertex put the primitive form with private labels

$$
 \sum_{j,l=1}^m Y_{jl}\prod_{i\ne l} g_i^{\rm out}\prod_{i\ne j} h_i^{\rm in}.
$$

The superscripts indicate the outgoing and incoming arc arrays at this vertex. For $m\ge 2$ every prime is omitted by some coefficient. In the whole product all but at most two copies per arc carry $f$, so its term count is at most $m^{2k}(s^m\max(1,\tau(g),\tau(h))^2)^k$. Every nontrivial proper subproduct exposes both an outgoing and a distinct incoming arc, giving at least $(\tau(g)\tau(h))^{m-1}$ terms. Individual degree stays at most $d$. Thus at fixed individual degree, the worst exponent for expansion of an arbitrary divisor transfers, up to a factor $k$, to the **minimum** exponent for a proper divisor among inputs with precisely $k$ absolute factors. This last statement follows by taking $m\to\infty$ for each initial example. It does not require either initial factor to be irreducible.
