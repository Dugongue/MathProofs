# A prime that tests coupled Pell recurrences for every choice of coefficients

**Status.** This argument assumes [OpenAI, The p-adic Schanuel conjecture, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/paper.pdf). Only the explicit bound on the test prime uses [OpenAI, The extended Riemann hypothesis for Dedekind zeta functions, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). These are informal deductions, with no claim to certify either input or establish priority.

## The concrete test at 23

For $D=2,3,6$ use the Pell units
$$
\epsilon_2=3+2\sqrt2,\qquad \epsilon_3=2+\sqrt3,\qquad
\epsilon_6=5+2\sqrt6.
$$
Write $\epsilon_D^n=U_D(n)+V_D(n)\sqrt D$ for $n\in\mathbb Z$. Both coordinates are integers, including for negative $n$. For two unknown indices $x=(x_1,x_2)$ form a column $Y(x)$ of the twelve coordinates $U_D(x_j),V_D(x_j)$. Consider any system
$$
M(x)Y(x)=b(x)
$$
with integral affine entries and twelve columns in $M$. Suppose that on every geometrically consistent fiber the coordinates are uniquely determined by $x$. For example, it suffices that a twelve-row minor has constant nonzero determinant. These are bilinear equations in the indices and recurrence coordinates with additional restrictions specifying the two vectors, as in the setting of [Manin, §7](https://arxiv.org/pdf/2007.10632).

**Conclusion.** There are finitely many solutions, and one can list them all. There is an integer solution if and only if for every $h\ge1$ there is a solution modulo $23^h$ using integer indices, possibly different indices for different $h$. At precision $h$, it suffices to test both indices modulo $11\cdot23^h$. In particular nonexistence has a finite congruence certificate. The prime is independent of the number of rows and all coefficients.

For the numerical check, the embeddings $\sqrt2\mapsto5,\sqrt3\mapsto7,\sqrt6\mapsto12$ modulo 23 give residues $13,9,6$ respectively. All three have order 11. Each displayed unit generates the positive norm-one units in its quadratic integer ring. For $D=2,3,6$ those rings are $\mathbb Z[\sqrt D]$, and direct inspection of $v=1,2$ in $u^2-Dv^2=1$ gives the least unit greater than one in each case.

## General statement

Take any $r$ distinct real quadratic fields $K_i=\mathbb Q(\sqrt{D_i})$ for squarefree $D_i>1$. In a chosen real embedding let $\epsilon_i>1$ generate their positive norm-one units. The group is cyclic by the real quadratic unit theorem, or by discreteness of the logarithms and existence of a Pell unit. See [the discussion of real quadratic units in §4.6 of Samuel](https://web.math.ucsb.edu/~agboola/teaching/2021/fall/225A/samuel.pdf#page=60). Use an integral basis $1,\omega_i$, allowing half-integral coordinates in the usual square-root basis. Put
$$
\epsilon_i^n=U_i(n)+V_i(n)\omega_i .
$$
With any number $s$ of indices form the array $Y(x)$ of the $2rs$ coordinates.

Let $V$ be the affine variety over $\mathbb Q$ defined by the proposed integral polynomial equations in formal variables $x,Y$, together with the norm-one equation on each pair of coordinates. Require both of the following geometric conditions over $\overline{\mathbb Q}$.

* $\dim V<r$.
* For each $x$, at most one $Y$ occurs in $V$.

Both can be tested by polynomial ideal algorithms. For uniqueness, compare two copies over $x$ and exclude the diagonal one coordinate at a time by adjoining an inverse to the corresponding difference. The empty case is allowed. If the equations are affine linear in $Y$ with full column rank on consistent fibers, their graph has dimension at most $s$ by Cramer's rule. Thus $s<r$ suffices in that case. Extra algebraic equations on $x$ can give the dimension condition even with arbitrarily many indices.

**Theorem.** Choose an odd prime $p$ split in every $K_i$ such that the reductions of all $\epsilon_i$ have odd multiplicative order. Write $H$ for their least common multiple. Then the concrete conclusion holds with $p$ in place of 23 and $H$ in place of 11. Such primes exist, with an explicit upper bound below. The uniqueness hypothesis can even be weakened to require that every geometric point above rational $x$ has rational coordinates, if that property is known by other means.

## Proof of the test

**Independence.** The $\epsilon_i$ are multiplicatively independent. In the multiquadratic compositum the nontrivial quadratic characters $\chi_i$ corresponding to the distinct fields are distinct, including when some radicands multiply to another. A relation with exponents $m_i$ gives
$$
\sum_i m_i\chi_i(\sigma)\log\epsilon_i=0
$$
for every automorphism $\sigma$, since conjugation replaces a norm-one unit by its inverse. Character orthogonality proves $m_i=0$ for every $i$.

Fix one embedding of the compositum in $\mathbb Q_p$ and put $L_i=\log_p(\epsilon_i^H)$. The conjugate embedding of an individual field gives the inverse unit, of the same order. Since $\epsilon_i^H\in1+p\mathbb Z_p$, the $L_i$ are rationally independent and Theorem A gives their algebraic independence.

**Interpolation.** Use a branch $x_j=c_j+Ht_j$ with $0\le c_j<H$ and $t_j\in\mathbb Z_p$. Define
$$
z_{ij}=\epsilon_i^{c_j}\exp_p(t_jL_i),\qquad
U_{ij}+V_{ij}\omega_i=z_{ij},\qquad
U_{ij}+V_{ij}\omega_i'=z_{ij}^{-1}
$$
where the prime on $\omega_i$ denotes conjugation. The two linear equations uniquely determine integral local coordinates since $p$ is split and unramified. These formulas agree with the recurrences at integer indices. Increasing an index by $Hp^h$ leaves all coordinates unchanged modulo $p^h$ by the principal unit property. This proves the finite precision assertion. The space of all branches is a finite disjoint union of compact polydisks. If every congruence is solvable, the nested closed sets of solutions there have a common point.

**Rationality of the indices.** At such a point, $t_j$ and $\exp_p(t_jL_i)$ are algebraic linear expressions in coordinates of $V$ and constants. Hence their joint transcendence degree for each $j$ is less than $r$. We recall why this forces $t_j\in\mathbb Q$, following the one-variable method of [Bacik, Ouaknine, Purser and Worrell, revised Lemma 10 and Theorem 11](https://arxiv.org/pdf/2504.14413).

For irrational $t$, any relation on $L_i,tL_i$ expresses $t$ as a fraction of two nonproportional rational linear forms in $L$. Those forms are coprime. By algebraic independence of $L$, any second expression gives the identical rational function, so the relations have dimension at most one. Without a relation, Theorem A gives transcendence degree at least $2r$ for $(L,t,\exp_p(tL_i))$. Removing $L$ loses at most $r$. With one relation the bound becomes $2r-1$ and removing $L$ loses at most $r-1$, since the relation is linear and nonzero over $\mathbb Q(t)$. Both cases contradict the bound at our point. Therefore all $x_j$ are rational.

**From rational to integral.** A nonempty singleton geometric fiber above a rational point is rational by Galois invariance. The same conclusion applies to our local coordinates, since a zero-dimensional fiber over $\mathbb Q$ has only algebraic coordinates over any extension. Thus $z_{ij}$ is the image of an element of $K_i$ of norm one. For $x_j=a/b$ in lowest terms with $b>0$, interpolation gives
$$
z_{ij}^{bH}=\epsilon_i^{aH}.
$$
Indeed $bHt_j=a-bc_j$ is an integer. The identity holds in $K_i$ by injectivity of the embedding. All finite valuations of $z_{ij}$ vanish. In the real quadratic field it follows that $z_{ij}=\pm\epsilon_i^m$ for an integer $m$. Taking real absolute values gives $bm=a$, whence $b=1$. The sign is positive because $H$ is odd and $z_{ij}^H=\epsilon_i^{aH}$. We have recovered the actual recurrence coordinates at the integer index $x_j=a$. Reduction modulo $p$ also gives $a\equiv c_j\bmod H$, since the orders of the units have least common multiple $H$. The reverse implication from integral solutions to congruences is immediate.

**Listing all solutions.** For each branch and index project $V$ to $(t_j,\exp_p(t_jL_1),\ldots,\exp_p(t_jL_r))$ by the displayed affine coordinate formulas. The Zariski closure has dimension less than $r$, so at least one nonzero polynomial over algebraic numbers vanishes on it. Upon substitution that polynomial becomes a nonzero analytic function $\sum_m P_m(t)\exp_p((m\cdot L)t)$ with distinct slopes. Nonvanishing follows by applying $(d/dt-m\cdot L)^{1+\deg P_m}$ for every term except one. The remaining term has nonzero leading polynomial coefficient. The series converges on a disk of radius greater than one, so its isolated zeros on the compact unit disk form a finite set. This proves finiteness of all interpolated solutions.

For an explicit terminating method, enumerate genuine integer solutions and find an isolating neighborhood of each within its branch. At an integer solution the corresponding $t_j$ is integral by the branch congruences just proved. At that center the exponential values are algebraic. Each Taylor coefficient of the chosen one-variable function is a polynomial in the $L_i$ with algebraic coefficients. Algebraic independence therefore decides whether it is zero. Scale the polynomial first to have integral local coefficients. The Taylor coefficients are then integral because $v_p(L_i)\ge1$ and $v_p(k!)\le k/(p-1)$. Find the first nonzero coefficient, of valuation $v$, by exact tests and increasing precision. In the disk of radius $p^{-h}$ with $h>v$ this leading term dominates off the center. The product of the isolating disks over all $j$ contains no further solution. In parallel enumerate disks excluded by failure of a congruence. Compactness gives a finite cover by these two kinds of disks, testable at common depth. At that point the list is complete. $\square$

## Choosing the prime without using the size of the Pell units

Set $T_i=\epsilon_i+\epsilon_i^{-1}\in\mathbb Z$, and let $b_i$ be the positive squarefree part of $T_i+2$. Since $T_i^2-4=D_i u_i^2$ for an integer $u_i$ in the standard integral basis and $\gcd(T_i-2,T_i+2)\mid4$, every odd prime dividing $b_i$ divides $D_i$. Thus $b_i\mid2D_i$. The identity
$$
\sqrt{\epsilon_i}=\frac{\epsilon_i+1}{\sqrt{T_i+2}}
$$
puts all the square roots in the totally real multiquadratic field $F=\mathbb Q(\sqrt{D_i},\sqrt{b_i}:1\le i\le r)$.

Take $L=F(\sqrt{-1})$. A rational prime whose Frobenius is complex conjugation in $L/\mathbb Q$ splits in $F$ and is $3\bmod4$. Every $\epsilon_i$ then reduces to a square in $\mathbb F_p^\times$, of odd order. Chebotarev gives infinitely many. For $g=[L: \mathbb Q]\le2^{2r+1}$, [Grenié and Molteni, p. 2, $k=0$](https://arxiv.org/pdf/1906.01994) give such a prime at most
$$
\big(1.075\log|\operatorname{disc}L|+2g+15\big)^2 .
$$
An elementary tower bound is
$$
\log|\operatorname{disc}L|\le\frac g2
\left(\log4+\sum_i(\log(4D_i)+\log(8D_i))\right).
$$
Indeed adjoining a square root of $\delta$ in a nontrivial quadratic step adds at most $\tfrac12\log(4|\delta|)$ to the logarithmic root discriminant by the discriminant of the basis $1,\sqrt\delta$. Redundant generators add nothing. For fixed $r$ this gives $p=O_r((1+\sum_i\log D_i)^2)$ even when the units themselves are enormous. No comparable bound on the required congruence depth is asserted.

**Why the choice matters.** For $D=2,3$, prescribe $x=0$ and prescribe the two Pell elements at that index to be $-1,1$ respectively. This zero-dimensional system satisfies the geometric hypotheses and has no integer solution. At 5 it passes every congruence. Indeed $\epsilon_2^3=99+70\sqrt2\equiv-1$ and $\epsilon_3^3=26+15\sqrt3\equiv1$ modulo 5. The indices $3\cdot5^h$ give the prescribed residues modulo $5^h$ by the binomial theorem. This is the sign ambiguity excluded above. Compare [Bacik, Theorems 5 and 17 and Example 26](https://arxiv.org/pdf/2609.16392) on twisted rational zeros and the need for two primes in more general simultaneous recurrence tests.
