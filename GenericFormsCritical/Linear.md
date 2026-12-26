# A linear range of Koszul exactness for powers of general linear forms

**Theorem.** For each real $C>0$ there exists $\varepsilon>0$ with the following property. Let $S=k[x_1,\ldots,x_n]$ over a field of characteristic zero. For $r\le Cn$ and integers $d_i\ge2$, take general linear forms $L_1,\ldots,L_r$. For every sublist $J$ we have
$$
 H_p(K((L_i^{d_i})_{i\in J};S))_t=0
 \qquad (p>0,\ 0\le t\le\varepsilon n).
$$
The same holds for general homogeneous forms of the respective degrees. In particular, through this degree the quotient Hilbert function in both cases is given by the coefficients of
$$
 \frac{\prod_{i\in J}(1-z^{d_i})}{(1-z)^n}.
$$

General means on a nonempty Zariski open subset for the specified parameters. The subscript denotes total degree including the Koszul shifts. The Hilbert function statement follows by Euler characteristic. It agrees with Fröberg truncation since in this range the coefficients are nonnegative and stay zero after any zero, by standard gradedness.

The proof for squares uses several orthonormal bases. A bound on their small transition submatrices controls interactions between distinct tensor positions. An entrywise square of the transition matrix controls interactions at the same position.

## 1. Choosing bases

Use Hermitian inner products linear in the second argument. For any fixed integer $h\ge2$ and $0<\delta<1$, there is a number $0<\rho<1$ such that for all sufficiently large $n$ one can choose $h$ orthonormal bases of $\mathbb C^n$ satisfying both bounds below for every pair of distinct bases $(u_i)$ and $(v_j)$. Write $U_{ij}=\langle u_i,v_j\rangle$ and $U^{\circ 2}=(U_{ij}^2)_{ij}$. All norms of matrices are operator norms on Euclidean spaces.
$$
 \begin{aligned}
 \|U_{I,J}\|&\le\delta &&(|I|,|J|\le\rho n),\\
 \|U^{\circ 2}\|&\le\delta .
 \end{aligned} \tag{1}
$$

Take independent Haar unitary bases. Each transition matrix is Haar unitary. For fixed unit vectors $x,y$,
$$
 \Pr\{|\langle x,Uy\rangle|>a\}=(1-a^2)^{n-1}
 \qquad (0<a<1).
$$
Indeed the squared moduli of a uniform complex unit vector have the distribution of independent mean-one exponentials divided by their sum, by normalizing independent complex Gaussians. Conditioning on all but the first exponential gives the formula.

Put $s=\lfloor\rho n\rfloor$. For each $s$-element coordinate set take a $1/4$-net of its unit sphere of size at most $9^{2s}$, by packing disjoint balls of radius $1/8$ about a maximal separated set in real dimension $2s$. If a submatrix norm exceeds $\delta$, approximating the two maximizing unit vectors by net points loses at most half the norm. Smaller sets extend to size $s$. Thus for $s\ge1$ the probability of violating the first bound is at most
$$
 \binom ns^2 9^{4s}\exp(-(n-1)\delta^2/4),
$$
which tends to zero for sufficiently small fixed $\rho$, using $\binom ns\le(en/s)^s$.

For the second bound let $W=U^{\circ 2}$. We estimate
$$
 \|W\|^4\le\operatorname{tr}((WW^*)^2)
 =\sum_{i,k}\left|\sum_j U_{ij}^2\overline{U_{kj}^2}\right|^2.
$$
For a uniform unit row $u$, write $Q=\sum_j|u_j|^4$. The same tail formula gives $\mathbb E Q=2/(n+1)$ and
$$
 \mathbb E Q^2\le\mathbb E\sum_j |u_j|^6=6/((n+1)(n+2)),
$$
by Cauchy–Schwarz. This bounds each diagonal summand in expectation.

For two different rows $u,v$, conditionally on $u$, the vector $v$ is uniform on the unit sphere of $u^\perp$. With $P_{\ell j}=\delta_{\ell j}-u_\ell\overline{u_j}$,
$$
 \mathbb E[v_\ell^2\overline{v_j^2}\mid u]=\frac{2P_{\ell j}^2}{(n-1)n}.
$$
Indeed for a vector $w$ the conditional fourth moment of $|\langle w,v\rangle|$ is $2\|Pw\|^4/((n-1)n)$ by the sphere formula in dimension $n-1$, also valid in dimension one. Compare coefficients of $\overline{w_\ell}^2 w_j^2$. Hence the conditional expectation of an off-diagonal summand is at most
$$
 \frac{2}{(n-1)n}\sum_{j,\ell}|u_j|^2|u_\ell|^2 |P_{\ell j}|^2
 \le\frac{2(Q+Q^2)}{(n-1)n}.
$$
The trace expectation is therefore $O(1/n)$. Markov's inequality and a union bound over the finitely many pairs prove (1).

## 2. Tensor positions

Let $V=\mathbb C^n$ and $1\le m\le \rho n$. Suppose $\xi_i,\eta_j\in V^{\otimes m}$, where $\xi_i$ lies in the span of basis tensors containing $u_i$ at least once in the $u$ basis, and $\eta_j$ satisfies the analogous condition for $v_j$. We claim
$$
 \left|\sum_{i,j} U_{ij}\langle\xi_i,\eta_j\rangle\right|
 \le 5\delta
 \left(\sum_i\|\xi_i\|^2\right)^{1/2}
 \left(\sum_j\|\eta_j\|^2\right)^{1/2}. \tag{2}
$$

Split $\xi_i=\sum_{a=1}^m\xi_{ia}$ orthogonally according to the **first** occurrence of $u_i$ in its basis tensors. Split $\eta_j=\sum_b\eta_{jb}$ likewise. For $a=b$, the inner product factors out $U_{ij}$ from that position. The matrix acting on the remaining tensors is $U^{\circ 2}\otimes I$, so the same-position terms cost at most $\delta$ times the product of norms in (2) by Cauchy–Schwarz over $a$.

For $a\ne b$, choose a random subset $D$ of the positions by independent fair coins. Each ordered pair of distinct positions satisfies $a\in D,b\notin D$ with probability $1/4$. Thus the sum over unequal positions is four times the expected sum with these restrictions. For fixed $D$ put
$$
 \xi'_i=\sum_{a\in D}\xi_{ia},\qquad
 \eta'_j=\sum_{b\notin D}\eta_{jb}.
$$
Their norms do not exceed those of the original vectors. Expand both in the same product basis using $u$ on $D$ and $v$ on its complement. In each coordinate, a nonzero coefficient of $\xi'_i$ requires $i$ to occur on $D$, since the change of basis outside $D$ preserves this condition. A nonzero coefficient of $\eta'_j$ requires $j$ to occur off $D$. Hence at most $m$ row and $m$ column indices occur in that coordinate. The first bound in (1) applies coordinate by coordinate. Summing by Cauchy–Schwarz bounds the restricted sum by $\delta$ times the product of norms in (2). This proves (2).

## 3. Positivity of the Koszul Laplacian

Choose $h=\max\{2,\lceil C\rceil\}$ and $\delta=1/(22h)$, and take the bases from (1). Regard all their vectors as linear forms via $u\mapsto \sum_k u_k x_k$. Use any sublist of these $hn$ vectors, indexed by $i$, and write $u_i$ for the corresponding vectors regardless of basis. Give the polynomial ring the Hermitian inner product with monomials orthogonal and $\|x^\alpha\|^2=\alpha!$. Let $a_i^*$ be multiplication by $u_i$, so $a_i$ is differentiation with conjugate coefficients and
$$
 [a_i,a_j^*]=\langle u_i,u_j\rangle I.
$$
Give exterior powers the inner product with increasing basis wedges orthonormal. Denote contraction by $\iota_i$ and its adjoint exterior multiplication by $\epsilon_i$. Write $F_i=(a_i^*)^2/\sqrt2$. The Koszul differential is $\partial=\sum_i F_i\iota_i$ for the rescaled squares. Exterior anticommutation gives
$$
 \partial\partial^*+\partial^*\partial
 =\sum_i F_i F_i^*+\sum_{i,j}[F_i^*,F_j]\epsilon_i\iota_j. \tag{3}
$$
Writing $c_{ij}=\langle u_i,u_j\rangle$, direct commutation gives
$$
 [F_i^*,F_j]=2c_{ij}a_i a_j^*-c_{ij}^2 I. \tag{4}
$$

We bound the block matrix (4) on lists of degree-$l$ polynomials $w_i$ for $l+1\le\rho n$. Within one basis it is diagonal, and the diagonal quadratic form for basis $B$ equals
$$
 D_B=\sum_{i\in B}\left(2\|a_i^*w_i\|^2-\|w_i\|^2\right).
$$
As $\|a_i^*w_i\|^2=\|w_i\|^2+\|a_iw_i\|^2$, this dominates both $\sum_{i\in B}\|a_i^*w_i\|^2$ and $\sum_{i\in B}\|w_i\|^2$. Use zero entries for omitted vectors.

For distinct bases $B,B'$ the first term of (4) contributes
$$
 2\sum_{i\in B,j\in B'}c_{ij}\langle a_i^*w_i,a_j^*w_j\rangle .
$$
The degree-$m$ polynomial space embeds isometrically into $V^{\otimes m}$ by sending products of $m$ linear forms to $\sqrt{m!}$ times their averaged symmetrization, as seen on monomials. A product containing $u_i$ maps into the span of tensors containing $u_i$ in its basis. Taking $m=l+1$, (2) bounds the absolute value by $10\delta\sqrt{D_BD_{B'}}$. The second term of (4) costs at most $\delta\sqrt{D_BD_{B'}}$ by (1). Summing the ordered cross terms, the full block quadratic form is at least
$$
 (1-11\delta(h-1))\sum_B D_B\ \ge\ \tfrac12\sum_i\|w_i\|^2. \tag{5}
$$

For a vector $\psi$ in exterior degree $p>0$ and total degree $t\le\rho n$, the polynomial degree is $l=t-2p$. If $l<0$ this space is zero. Otherwise $l+1\le\rho n$. Apply (5) to $w_i=\iota_i\psi$ separately in every exterior coordinate of degree $p-1$. By adjointness this bounds the second term in (3) from below in quadratic form by
$$
 \tfrac12\sum_i\|\iota_i\psi\|^2=\tfrac p2\|\psi\|^2.
$$
The first term in (3) is positive semidefinite. A cycle orthogonal to boundaries is killed by both $\partial$ and $\partial^*$, so is zero. This proves the desired exactness for squares over $\mathbb C$, since rescaling generators by nonzero constants leaves the complex isomorphic.

## 4. Raising powers and passing to general tuples

Suppose every sublist is exact in positive homological degrees through total degree $T$. Fix a square $L_i^2$ and any sublist of the others generating an ideal $I$. Multiplication by $L_i^2$ on $S/I$ is injective in source degrees $u\ge0$ with $u+2\le T$. Indeed, a relation in such a target degree is a Koszul boundary, so its coefficient at $i$ belongs to $I$. Consequently multiplication by $L_i^d$ is injective for $d\ge2$ in source degrees with $u+d\le T$. For an element killed by $L_i^d$, injectivity for the square removes two factors at a time. If one remains, an element killed by $L_i$ is also killed by its square and $u+2\le T$.

Adjoining $L_i^d$ to the other sublist gives the mapping cone of multiplication by $L_i^d$ on its Koszul complex shifted by $d$. In each total degree up to $T$, both copies have zero positive homology, and the map on degree-zero homology is the injection just proved. The long exact sequence gives zero positive homology for the enlarged list. This works for every sublist, so we may raise each exponent in succession.

For sufficiently large $n$ we have therefore found complex witnesses for the prescribed powers, also witnesses in the full spaces of forms. In each strand exactness at a positive term is the open condition that the two adjacent ranks sum to the dimension of the term. The differentials for the unscaled forms have polynomial entries with integer coefficients in the respective parameters. The finitely many simultaneous rank conditions hold on a nonempty open set over any characteristic-zero field since the product of witnessing minors is a nonzero polynomial over $\mathbb Q$. Finally, decrease $\varepsilon$ from $\rho$ if necessary so that $\varepsilon n<2$ for the finitely many smaller $n$, where the assertion is then automatic. $\square$

## Scope

For comparison, [Boij, Dannetun and Lundqvist](https://arxiv.org/abs/2605.03872v2) treat generic forms through degree $2d-1$ for fixed common degree and sufficiently many variables. [Vojdanovski](https://hexagonmath.org/2610.00195v1) reports a bound through $2d$ for all generator counts in that regime. For powers of linear forms, [Boij and Lundqvist](https://arxiv.org/abs/2608.22823) study the full series for $n+2$ generators and failures of the Iarrobino–Fröberg prediction. The theorem here concerns an initial interval growing linearly with $n$ for any fixed upper bound on $r/n$. It makes no assertion of agreement in all degrees.
