# P7 Partial Advance: Linear-Variable Elimination and Smith Normal Form Characterization of 3-Left-Unknown Bilinear Systems

## 1. Main Results

Consider a bilinear system over a commutative ring $R$ with $1$ (or over $\mathbb{N}$) with $m$ left scalar unknowns $(x_1, \dots, x_m)$ and $N$ right scalar unknowns $(y_1, \dots, y_N)$:
$$\sum_{i=1}^m \sum_{j=1}^N a_{ij}^{(q)} x_i y_j = c_q \qquad (1 \le q \le s).$$

**Theorem 1 (Linear-Variable Elimination to Right Unknowns).**
Let $R$ be any commutative ring with $1$, or the semiring $\mathbb{N}$. Let $M(z_1, \dots, z_k) \in R[z_1, \dots, z_k]^{s \times \ell}$ and $b(z_1, \dots, z_k) \in R[z_1, \dots, z_k]^s$ be any polynomial matrix and vector in $k$ nonlinear unknowns $z_1, \dots, z_k$. Then the system
$$M(z_1, \dots, z_k) w = b(z_1, \dots, z_k) \qquad (z \in R^k,\; w \in R^\ell)$$
reduces effectively (with an explicit bijection on solutions up to the unit factor $x_0 \in R^\times$, i.e., $2$-to-$1$ over $\mathbb{Z}$ and $1$-to-$1$ over $\mathbb{N}$) to a bilinear system over $R$ with **$k + 1$ left unknowns** $(x_0, x_1, \dots, x_k)$.

**Corollary 2 (Free constraints in $k+1$ left unknowns).**
Over $\mathbb{Z}$ (with $k+1$ left unknowns), any finite conjunction of:
- polynomial equations $P_i(z_1, \dots, z_k) = 0$,
- polynomial divisibilities $P_i(z_1, \dots, z_k) \mid Q_i(z_1, \dots, z_k)$,
- polynomial gcd-divisibilities $\gcd(P_1(z), \dots, P_r(z)) \mid Q(z)$ (including coprimality $\gcd(P_1(z), P_2(z)) = 1$),
- arbitrary linear systems $M(z) w = b(z)$,

reduces to an integer bilinear system with **$k + 1$ left unknowns**. Over $\mathbb{N}$, arbitrary polynomial inequalities $P_i(z) \le Q_i(z)$ are also free (encoded linearly via $P_i(z) + w_i = Q_i(z)$).

In particular ($k = 2$), **P7** (undecidability of 3-left-unknown integer bilinear systems) follows from undecidability of finite conjunctions of polynomial divisibilities $\bigwedge_i P_i(u,v) \mid Q_i(u,v)$ in **two** integer unknowns $(u,v) \in \mathbb{Z}^2$.

**Theorem 3 (Smith Normal Form Characterization and the $m=2 \to m=3$ Transition).**
For any $m$-left-unknown integer bilinear system $A(x_1, \dots, x_m) y = c$ ($A(x) = \sum_{i=1}^m x_i A_i \in \mathbb{Z}[x]^{s \times N}$):
1. For fixed $x \in \mathbb{Z}^m$, there exists $y \in \mathbb{Z}^N$ with $A(x) y = c$ if and only if there exists $r \in \{0, 1, \dots, \min(s, N)\}$ such that:
   - every $(r+1) \times (r+1)$ minor of $[A(x) \mid c]$ vanishes;
   - at least one $r \times r$ minor of $A(x)$ is nonzero;
   - $\gcd(\text{all } r \times r \text{ minors of } A(x)) \mid \Delta'$ for every $r \times r$ minor $\Delta'$ of $[A(x) \mid c]$.
2. Thus, 3-left-unknown integer bilinear systems ($m=3$) are many-one equivalent to finite disjunctions of polynomial equations and polynomial gcd-divisibility conditions in 3 homogeneous integer unknowns $(x_0, x_1, x_2) \in \mathbb{Z}^3$ (and, with a unit anchor $x_0 y_0 = 1$, precisely to polynomial-coefficient linear systems $M(u,v) w = b(u,v)$ in 2 inhomogeneous unknowns $(u,v) \in \mathbb{Z}^2$).
3. By contrast, at $m = 2$, factoring out $g = \gcd(x_0, x_1) \mid \gcd(c_1, \dots, c_s)$ (finitely many choices when $c \ne 0$) reduces each gcd-divisibility condition on homogeneous polynomials in $(x_0, x_1)$ via resultants in $\mathbb{Z}[x_0, x_1]$ to finitely many points and congruence classes, explaining directly why $m = 2$ is decidable (`ManinBilinearManuscript` Theorem D(2)) while $m = 3$ crosses into the non-PID regime of $\mathbb{Z}[u,v]$.

---

## 2. Proof of Theorem 1

Introduce left unknowns $x_0, x_1, \dots, x_k$ and right anchor $y_0$ with
$$x_0 y_0 = 1.$$
This forces $u := x_0 \in R^\times$ (in $\mathbb{N}$, $u = 1$). Set $z_i := u^{-1} x_i$ for $1 \le i \le k$.

1. **Monomial tree for $b(z)$:** Choose a finite prefix-closed set $\mathcal{M}_0 \subset \mathbb{N}^k$ containing $0$ and all exponent vectors occurring in $b(z)$. For each $\mu \in \mathcal{M}_0 \setminus \{0\}$, fix one predecessor $\mu - e_i \in \mathcal{M}_0$ and introduce a right unknown $y_\mu$ with the bilinear equation
   $$x_0 y_\mu - x_i y_{\mu - e_i} = 0.$$
   By induction on $|\mu|$, $u y_\mu = z^\mu$ for all $\mu \in \mathcal{M}_0$.

2. **Monomial trees for each linear unknown $w_j$ ($1 \le j \le \ell$):** Choose a finite prefix-closed set $\mathcal{M}_j \subset \mathbb{N}^k$ containing $0$ and all exponent vectors occurring in column $j$ of $M(z)$. Introduce right unknowns $v_{j,\mu}$ ($\mu \in \mathcal{M}_j$), where $v_{j,0}$ is free (not anchored to $1$), and set $w_j := u v_{j,0} \in R$. For each $\mu \in \mathcal{M}_j \setminus \{0\}$, fix one predecessor $\mu - e_i \in \mathcal{M}_j$ and impose
   $$x_0 v_{j,\mu} - x_i v_{j,\mu - e_i} = 0.$$
   By induction on $|\mu|$, $u v_{j,\mu} = z^\mu w_j$ for all $\mu \in \mathcal{M}_j$.

3. **Linear-system rows ($1 \le q \le s$):** Write $M_{q,j}(z) = \sum_{\mu \in \mathcal{M}_j} m_{q,j,\mu} z^\mu$ and $b_q(z) = \sum_{\nu \in \mathcal{M}_0} b_{q,\nu} z^\nu$. Impose the bilinear equation
   $$x_0 \left( \sum_{j=1}^\ell \sum_{\mu \in \mathcal{M}_j} m_{q,j,\mu} v_{j,\mu} - \sum_{\nu \in \mathcal{M}_0} b_{q,\nu} y_\nu \right) = 0.$$
   By the identities above, the left-hand side equals $\sum_{j=1}^\ell M_{q,j}(z) w_j - b_q(z)$.

Conversely, given any solution $(z, w) \in R^k \times R^\ell$ and any $u \in R^\times$, setting $x_0 = u$, $x_i = u z_i$, $y_\mu = u^{-1} z^\mu$, and $v_{j,\mu} = u^{-1} z^\mu w_j$ satisfies every equation (and over $\mathbb{N}$ with $u = 1$, every coordinate lies in $\mathbb{N}$). $\blacksquare$

---

## 3. Proof of Theorem 3

1. Over the PID $\mathbb{Z}$, a fixed integer linear system $A y = c$ is solvable in $y \in \mathbb{Z}^N$ if and only if $A$ and $[A \mid c]$ have the same rank $r$ and the same $r$-th determinantal ideal (i.e., $d_r(A) = d_r([A \mid c])$, where $d_r$ is the gcd of all $r \times r$ minors). Since every $r \times r$ minor of $A$ is also an $r \times r$ minor of $[A \mid c]$, we always have $d_r([A \mid c]) \mid d_r(A)$; thus equality holds if and only if $d_r(A) \mid \Delta'$ for every $r \times r$ minor $\Delta'$ of $[A \mid c]$. Applying this to $A = A(x_1, \dots, x_m)$ yields (1).
2. Immediate from (1) and Theorem 1.
3. For $m = 2$, if $c = 0$ then $y = 0$ is always a solution. If $c \ne 0$, any solution has $x = (x_0, x_1) \ne (0,0)$ and $g := \gcd(x_0, x_1) \mid \gcd(c_1, \dots, c_s)$ (since $A(x) y = g A(x/g) y = c$). For each of the finitely many positive divisors $g$, replace $c$ by $c/g$ and assume $\gcd(x_0, x_1) = 1$. Every $r \times r$ minor of $A(x_0, x_1)$ is homogeneous of degree $r$, while every $r \times r$ minor $\Delta'$ of $[A(x_0, x_1) \mid c]$ using $c$ is homogeneous of degree $r - 1$. Let $H(x_0, x_1) \in \mathbb{Z}[x_0, x_1]$ be the primitive polynomial gcd of all $r \times r$ minors of $A(x_0, x_1)$. Then $d_r(A(x_0, x_1)) = |H(x_0, x_1)| \cdot d'$ where $d'$ divides a fixed nonzero integer $R$ (the resultant of the primitive cofactors, since $\gcd(x_0, x_1) = 1$). Since $\deg \Delta' = r - 1 < r$, if $\deg H = r$ then $H(x_0, x_1) \mid \Delta'(x_0, x_1)$ forces either $\Delta' \equiv 0$ or $|H(x_0, x_1)| \le |\Delta'(x_0, x_1)|$, bounding $|x_0|, |x_1|$ unless $H$ divides $\Delta'$ in $\mathbb{Q}[x_0, x_1]$ (which is impossible for $\Delta' \not\equiv 0$ if $\deg H > \deg \Delta'$). If $\deg H \le r - 1$ and $H \nmid \Delta'$ in $\mathbb{Q}[x_0, x_1]$, their resultant again bounds $|x_0|, |x_1|$; if $H \mid \Delta'$ in $\mathbb{Q}[x_0, x_1]$, then divisibility reduces to a congruence modulo a fixed constant $D$. Thus every branch is decidable. $\blacksquare$
