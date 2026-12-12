# Decoding to half the minimum distance by descending the radical

Let $A$ be a finite-dimensional unital associative algebra over $F=\mathbb F_q$, and $W\ne 0$ any finite-dimensional unital right $A$-module. Transmit a vector $w\in W$ as the table of the linear map

$$
C_w:A\longrightarrow W,\qquad x\longmapsto wx.
$$

Distances are ranks over $F$. The [rank-one decoder](../TensorMethodsCorner/Arithmetic.md) also works in some nonunique regimes. The result here instead handles arbitrary ranks throughout the guaranteed unique-decoding range.

**Theorem.** The minimum distance $d$ is the least $F$-dimension of a simple submodule of $W$. Given multiplication and action tables and $2t<d$, one can find the unique $w$ satisfying $\operatorname{rank}(B-C_w)\le t$, or reject if none exists, in zero-error expected time polynomial in $\dim_F A,\dim_F W,\log q$. Assume a standard explicit finite field. This includes $W=A$, with no commutativity or semisimplicity assumption.

Indeed $C_w$ has image $wA$, which for nonzero $w$ contains a simple submodule. Any nonzero element of a simple submodule generates it. If $2t\ge d$, split a minimum-rank difference into two maps of rank at most $t$. This gives a common corrupted observation, so the threshold is sharp for guaranteed uniqueness.

## Reading the simple pieces

Let $J$ be the Jacobson radical of $A$. The socle $S=\{w:wJ=0\}$ is the direct sum of simple submodules. Indeed $J$ is nilpotent, so on a simple submodule $U$, the alternative $UJ=U$ is impossible. Conversely $S$ is a module over the semisimple quotient $A/J$. All simple summands of $S$ therefore have dimension at least $d$, even if other composition factors of $W$ are smaller.

Compute $J$, its powers and the explicit decomposition $A/J\simeq\prod_i M_{m_i}(K_i)$ over finite extension fields using [finite algebra structure algorithms](https://www.sciencedirect.com/science/article/pii/S074771710880017X). The decomposition of $S$ can then be made by linear algebra. In each factor take a $K_i$-basis of the image of the first diagonal matrix unit acting on $S$. Acting on each basis vector by the first-row matrix units produces a copy of the standard simple row module $K_i^{m_i}$. The matrix unit identities give a direct sum spanning the corresponding factor.

Suppose $s\in S$ and the observation is $x\mapsto sx+E(x)$ with $\operatorname{rank} E\le t$. For one simple coordinate of type $K^m$, identify that row space with a field $L/K$ of degree $m$. For $z\in L$, right multiplication by $z$ on $L$ is a matrix in $M_m(K)$. Lift this matrix, zero on the other factors, to $\sigma(z)\in A$ by any $F$-linear section of the quotient. No multiplicative lifting is required. Evaluate the observation on $\sigma(z)$ and project to the chosen coordinate of $S$, extending the projection linearly to $W$. The result is

$$
Y(z)=cz+e(z),\qquad c\in L,\quad \operatorname{rank}_F e\le t.
$$

This reduction works because precomposition and postcomposition cannot increase error rank. The field degree $D=[L:F]$ is at least $d$.

**Interpolation.** Find any nonzero pair of linearized polynomials $U,V$ of $q$-degree at most $t$ with $U(Y(z))=V(z)$ on an $F$-basis of $L$. These are linear equations over $L$. A nonzero $U$ vanishing on the image of $e$ exists by imposing at most $t$ homogeneous conditions on $t+1$ coefficients. Then $V(Z)=U(cZ)$ works. Every nonzero pair has $U\ne0$, since a polynomial of ordinary degree at most $q^t$ cannot vanish on all of $L$ unless zero.

On $\ker e$, $U(cZ)-V(Z)$ vanishes at at least $q^{D-t}>q^t$ points. Thus for any nonzero coefficient $u_i$ of $Z^{q^i}$, the corresponding coefficient satisfies $v_i/u_i=c^{q^i}$. Invert Frobenius to recover $c$. This is the one-symbol case of [linearized interpolation decoding](https://comptes-rendus.academie-sciences.fr/mathematique/articles/10.1016/j.crma.2004.10.004/).

## Reaching the socle from an arbitrary message

Start with $w_0=0$ and $J^h=0$. For $k=h-1,h-2,\ldots,0$, maintain

$$
(w-w_0)J^{k+1}=0.
$$

For each basis element $y$ of $J^k$, with $J^0=A$, the vector $(w-w_0)y$ is in $S$. Decode it by the preceding procedure using

$$
x\longmapsto B(yx)-w_0(yx).
$$

Again the error is a precomposition of the original error. Solve simultaneously for $\delta\in W$ with $\delta y$ equal to these recovered vectors. Under the promise $w-w_0$ is a solution. Add any such $\delta$ to $w_0$. This establishes the invariant for the next layer. After processing $A$, the identity forces $w=w_0$. Reject on an inconsistent step or a failed final rank check. This last check handles arbitrary inputs even when an interpolated probe sees too much noise.

The radical has at most $\dim A+1$ layers. All probes and linear systems have polynomial dimensions. Finite field extensions can be constructed by sampling monic polynomials and testing irreducibility, with polynomial expected time. Large powers in the interpolation are evaluated by iterated Frobenius. The algorithm uses no enumeration of field elements.

## A rank-two test with a small hidden quotient

Let $R=\mathbb F_{32}[\epsilon]/(\epsilon^3)$ and take

$$
A=W=\left\{\begin{pmatrix}a&b\\0&c\end{pmatrix}:a\in\mathbb F_2,\ b,c\in R\right\}.
$$

The dimension is 31. The radical has $a=0,\ c\in\epsilon R$, with $b$ arbitrary, since this is a nilpotent ideal with semisimple quotient. The right socle has $a=0,\ b,c\in\epsilon^2R$. Thus $d=5$ despite the one-dimensional quotient reading $a$. A finite check uses the upper-right probe $\epsilon^2 z$ to read $a$ and lower-right probes $\epsilon^{2-i}z$ to read the coefficients of $b,c$ in degree $i=0,1,2$, by projecting to degree two. This specializes the general reduction. It tests 256 seeded rank-at-most-two errors and a rank-five difference split into ranks two and three. It uses explicit structure, without implementing general algebra decomposition.

**Scope.** The proposed transfer is the use of radical powers to probe only simple submodules, followed by extension-field interpolation. The individual algorithms are established. A targeted search did not establish priority for this combination.
