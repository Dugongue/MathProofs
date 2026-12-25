# Transvections and the exact probability that a random alternating matrix space is non-rigid

We determine, for every fixed $m \ge 3$ and every prime power $q$, the probability that a uniformly random
$m$-dimensional space of alternating $n\times n$ matrices over $\mathbb F_q$ has a non-scalar automorphism, up to a
factor $1+O(q^{-(m-2)n+O(m^2)})$. This answers Question 10.2 of *Random alternating matrix spaces are rigid
exactly from dimension three* (Hexagon 2612.04193), cited below as [R]. The dominant obstruction is a vector $v$
such that all of the space but one direction has $v$ in its radical; it produces a root group of transvections
fixing the space pointwise. We also determine the second-order term of the enumeration of congruence classes, the
typical automorphism group of a non-rigid space, and the true order of the event "fixed by a map conjugate to
$\mathrm{diag}(a,\dots,a,b)$" that is suggested in [R] as the extremal one.

All arguments below are self-contained; the few lemmas we share with [R] are proved again.

---

## 1. Setting and statements

Throughout, $q$ is a prime power, $F = \mathbb F_q$, $\bar F$ is an algebraic closure of $F$, $V = F^n$ (column
vectors) and $V^*$ its dual; a functional $f\in V^*$ is written as a column vector with $f(x) = f^{T}x$, so that
$vf^{T}$ is the rank-one map $x\mapsto f(x)v$. Let $U$ be the space of alternating bilinear forms on $V$, i.e. bilinear $\omega$ with
$\omega(x,x) = 0$ for all $x$; identifying $\omega$ with the matrix $M$ such that $\omega(x,y) = x^{T}My$, $U$ is the
space $\Lambda(n,q)$ of alternating matrices ($M^T = -M$, zero diagonal). Put $N = \dim U = \binom n2$ and
$[k]_q = (q^k-1)/(q-1)$.

For $R \in \mathrm{GL}_n(F)$ let $X_R : U \to U$, $(X_R\omega)(x,y) = \omega(Rx,Ry)$; in matrices
$X_R(M) = R^{T}MR$. For a subspace $S \le U$ put
$$\mathrm{Aut}(S) = \{R \in \mathrm{GL}_n(F) : X_R S = S\}.$$
Since $X_{\lambda I} = \lambda^2\cdot\mathrm{id}$, always $F^\times I \subseteq \mathrm{Aut}(S)$; $S$ is *rigid* if
equality holds. $S$ denotes a uniformly random element of the Grassmannian $\mathrm{Gr}(m,U)$, and $\Pr$ refers to
this distribution.

**Definition.** For $v \in V$ let $\iota_v : U \to V^*$, $\iota_v\omega = \omega(v,\cdot)$. A nonzero $v \in V$ is a
*near-radical vector* of $S$ if $\dim \iota_v(S) \le 1$. Let $\mathcal E$ be the event that $S$ has a near-radical
vector, and $\mathrm{rad}(S) = \{v : \iota_v(S) = 0\}$.

Let $r(a) = 1 + (q^a-1)(q^m-1)/(q-1)$, the number of $a\times m$ matrices over $F$ of rank at most $1$, and
$$M = M(n,m,q) = [n]_q\, r(n-1)\, q^{-m(n-1)} .$$
A direct expansion gives
$$M = \alpha\, q^{-(m-2)(n-1)+(m-1)},\qquad
\alpha = \alpha(n,m,q) = \frac{1-q^{-n}}{1-q^{-1}}\Big(\frac{(1-q^{1-n})(1-q^{-m})}{1-q^{-1}} + q^{-(n+m-2)}\Big). \tag{1.1}$$
As $n\to\infty$, $\alpha \to (1-q^{-m})/(1-q^{-1})^2$ uniformly in $q$, and this limit lies strictly between $1$ and
$q^2$.

Let $K_m = 4 + \lceil 2(m+3)/(m-2)\rceil$ and
$$n_0(m) = \max\Big(4m+5,\ 2K_m,\ \Big\lceil \frac{(3m-2)(K_m-2)+2m}{m-2}\Big\rceil\Big).$$
Thus $n_0(3) = 104$, $n_0(4) = 49$, $n_0(5) = 38$, $n_0(6) = 31$ and $n_0(m) = 4m+5$ for $m \ge 7$. In particular
$n \ge n_0(m)$ holds for all $3 \le m \le (n-5)/4$ as soon as $n \ge 104$. In every case $n\ge n_0(m)$ implies
$$(m-2)n \ \ge\ m^2+5m+9,\qquad N \ge (2m+2)n. \tag{1.2}$$
(For $m\le 6$ use the listed values of $n_0$; for $m\ge7$, $(m-2)(4m+5) - (m^2+5m+9) = 3m^2-8m-19 > 0$; and
$N = n(n-1)/2 \ge (2m+2)n$ is equivalent to $n \ge 4m+5$.)

**Theorem 1 (answer to Question 10.2 of [R]).** Let $m \ge 3$ and $n \ge n_0(m)$. Then
$$\Pr[\mathrm{Aut}(S) \ne F^\times I] = M(n,m,q)\,(1+\theta),\qquad |\theta| \le q^{-(m-2)n+m^2+5m+8},$$
and the same estimate holds for $\Pr[\mathcal E]$. Consequently, for fixed $m\ge3$, uniformly in $q$,
$$\Pr[\mathrm{Aut}(S)\ne F^\times I] = q^{-(m-2)(n-1)+c_n},\qquad
c_n = m-1+\log_q\frac{1-q^{-m}}{(1-q^{-1})^2} + o(1)\quad (n\to\infty),$$
and the logarithmic term lies in $(0,2)$.

**Theorem 2 (second-order term of the enumeration).** Let $g(n,m)$ be the number of congruence classes
($\mathrm{GL}_n(F)$-orbits) of $m$-dimensional subspaces of $U$, and define $\eta$ by
$g(n,m) = (1+\eta)\binom Nm_q/|\mathrm{PGL}_n(F)|$. For $m\ge3$ and $n \ge n_0(m)$,
$$\eta = (1+\theta')\,\frac{(q^n-1)(q^{n-1}-1)\,q^{-m(n-2)} + (q-2)(q^n-1)\,q^{n-1}\,q^{-m(n-1)}}{q-1},
\qquad |\theta'| \le q^{-(m-2)n+m^2+5m+8}.$$
Hence $\eta \sim q^{-(m-2)(n-2)+2}\,\dfrac{1+(q-2)q^{-m}}{1-q^{-1}}$. The first summand comes from transvections, the
second from maps conjugate to $\mathrm{diag}(a,\dots,a,b)$.

**Theorem 3 (structure of a non-rigid space).** For $m\ge3$ and $n\ge n_0(m)$,
$$\Pr\Big[\mathrm{Aut}(S) = F^\times\cdot\{I + c\,vf^{T} : c\in F\}\ \text{for some } v\ne0,\ f\ne0,\ f(v)=0
\ \Big|\ S \text{ non-rigid}\Big] \ \ge\ 1 - q^{-n+m^2+5m+11}.$$
So a typical non-rigid space has $|\mathrm{Aut}(S)| = q(q-1)$: the scalars times one root group.

**Proposition 4 (the diagonal candidate event).** Let $q\ge3$, $m\ge3$ and $n\ge 4m+5$. The probability that
$\mathrm{Aut}(S)$ contains an element conjugate in $\mathrm{GL}_n(F)$ to $\mathrm{diag}(a,\dots,a,b)$ with
$a\ne b$ equals $[n]_q\,q^{-m(n-1)}(1+\theta'')$ with $|\theta''| \le q^{-2n+2m}$. This is
$\asymp q^{-(m-1)(n-1)}$, smaller than $M$ by the factor $1/r(n-1) \asymp q^{-(n+m-2)}$. For $q = 2$ there are no
such elements.

**Corollary 5 ($p$-groups of class two).** Let $p$ be an odd prime, $m \ge 3$, $n\ge n_0(m)$, and let $G_S$ be the
group of class two and exponent $p$ attached to $S \in \mathrm{Gr}(m,\Lambda(n,p))$ in Section 9, so that
$|G_S/G_S'| = p^n$ and $|G_S'| = p^m$. Then $\Pr[|\mathrm{Aut}(G_S)| \ne (p-1)p^{nm}] = M(n,m,p)(1+\theta)$ with
$\theta$ as in Theorem 1, and conditionally on this event $|\mathrm{Aut}(G_S)| = (p-1)p^{nm+1}$ with probability at
least $1 - p^{-n+m^2+5m+11}$.

**Remark (codimension $m$).** Theorems 1–3 hold verbatim for uniformly random subspaces of codimension $m$
(Section 9).

---

## 2. Preliminaries

**Fact 2.1.** For $v \in V$, $f\in V^*$ and $R = I + vf^{T}$ (so $Rx = x + f(x)v$),
$$X_R\omega = \omega + f\wedge\iota_v\omega,\qquad (f\wedge g)(x,y) := f(x)g(y) - f(y)g(x),$$
and $\det R = 1 + f(v)$.

*Proof.* $\omega(x+f(x)v,\,y+f(y)v) = \omega(x,y) + f(x)\omega(v,y) - f(y)\omega(v,x) + f(x)f(y)\omega(v,v)$ and
$\omega(v,v) = 0$. The determinant of a rank-one perturbation of $I$ is $1+f(v)$. ∎

If $f \ne 0$ and $f\wedge g = 0$ then $g \in Ff$: choose $x$ with $f(x) = 1$; then $g(y) = f(y)g(x)$ for all $y$.

**Fact 2.2.** For $v \ne 0$, $\iota_v$ maps $U$ onto $v^\perp := \{g\in V^* : g(v) = 0\}$, and its kernel
$W_v = \{\omega : v \in \mathrm{rad}\,\omega\}$ has codimension $n-1$. For $v, v'$ linearly independent,
$W_v\cap W_{v'}$ has codimension $2n-3$.

*Proof.* $\iota_v\omega(v) = \omega(v,v) = 0$. In a basis with $e_1 = v$ (and $e_2 = v'$), $\iota_v\omega =
\sum_{j\ge2}\omega(e_1,e_j)e_j^*$, and the coordinates $\omega(e_a,e_b)$, $a<b$, of $U$ are free. The conditions
$\omega(e_1,e_j) = 0$ ($j\ge2$) and $\omega(e_2,e_j) = 0$ ($j\ge3$) are $2n-3$ distinct coordinates. ∎

Let $\mathcal D = \{f\wedge g : f,g\in V^*\}$, so $|\mathcal D| \le q^{2n}$, and let $\mathcal B$ be the event
$S\cap\mathcal D \ne \{0\}$.

**Fact 2.3 (subspace probabilities).** (a) For a fixed $\omega \ne 0$,
$\Pr[\omega\in S] = (q^m-1)/(q^N-1) \le q^{m-N}$.
(b) For a fixed subspace $W\le U$ of codimension $k$ with $k+m\le N$,
$$q^{-km}\big(1 - q^{k+m-N}\big)\ \le\ \Pr[S\subseteq W]\ \le\ q^{-km}.$$
(c) Let $A = (A_1,\dots,A_m)$ be uniform in $U^m$. Then $\Pr[A \text{ independent}] \ge 1 - q^{m-N}$, and conditionally
on independence $\mathrm{span}(A)$ is uniform in $\mathrm{Gr}(m,U)$.

*Proof.* (a) By transitivity of $\mathrm{GL}(U)$, $\Pr[\omega\in S]$ is the number of lines in an $m$-space divided by
the number of lines in $U$. (b) $\Pr[S\subseteq W] = \binom{N-k}{m}_q\big/\binom Nm_q =
\prod_{i=0}^{m-1}\frac{q^{N-k-i}-1}{q^{N-i}-1}$. Each factor is at most $q^{-k}$ and at least
$q^{-k}(1-q^{-(N-k-i)})$; and $\prod_i(1-x_i) \ge 1-\sum_ix_i$ with
$\sum_{i<m}q^{-(N-k-i)} = q^{k-N}(q^m-1)/(q-1) \le q^{k+m-N}$. (c) $\Pr[\text{independent}] =
\prod_{i<m}(1-q^{i-N}) \ge 1 - \sum_{i<m}q^{i-N} \ge 1-q^{m-N}$; every independent tuple spanning a given space
occurs equally often. ∎

---

## 3. Near-radical vectors and maps with a hyperplane eigenspace

**Lemma 3.1 ($\mathcal E$ implies non-rigid).** Let $n\ge2$ and let $v$ be a near-radical vector of $S$. There is
$f\ne0$ with $f(v)=0$ and $\iota_v(S)\subseteq Ff$. For every such $f$ the root group
$\{I+c\,vf^{T}:c\in F\}$ fixes $S$ pointwise; in particular $S$ is non-rigid.

*Proof.* If $\iota_v(S) = Fg$ with $g\ne0$, take $f = g$; $f\in v^\perp$ by Fact 2.2. If $\iota_v(S) = 0$, take any
$f \in v^\perp\setminus0$, which exists as $n\ge2$. By Fact 2.1, $X_{I+cvf^T}\omega = \omega + c\,f\wedge\iota_v\omega
= \omega$ for $\omega\in S$, because $\iota_v\omega\in Ff$. The matrix $I+cvf^T$ is invertible since $f(v) = 0$, and
for $c\neq 0$ it is not scalar since $vf^T$ has rank one and $n\ge2$. ∎

For $R\in\mathrm{GL}_n(F)$ let $s(R) = \max_{\lambda\in\bar F}\dim_{\bar F}\ker(R-\lambda)$ and $\rho(R) = n - s(R)$,
so $\rho(R) = 0$ iff $R$ is scalar.

**Lemma 3.2.** Let $n\ge3$.
(a) $\rho(R) = 1$ iff $R = \lambda(I+Z)$ with $\lambda\in F^\times$ and $Z\in M_n(F)$ of rank one with
$\mathrm{tr}\,Z\ne-1$. The pair $(\lambda,Z)$ is then unique.
(b) Write $Z = vf^{T}$. If $R = \lambda(I+Z)\in\mathrm{Aut}(S)$ and $S\notin\mathcal B$, then $\iota_v(S)\subseteq Ff$, so
$v$ is near-radical. If moreover $f(v)\ne0$, then $v\in\mathrm{rad}(S)$.

*Proof.* (a) If $\rho(R) = 1$, some $\lambda\in\bar F$ has $\dim\ker(R-\lambda) = n-1$. It is unique, since two such
eigenspaces would intersect trivially and $2(n-1) > n$. The Frobenius permutes the eigenvalues of $R$ and preserves
the dimensions of eigenspaces, so it fixes $\lambda$, i.e. $\lambda\in F$, and $\lambda\ne0$ as $R$ is invertible.
$R-\lambda I$ has rank one over $\bar F$, hence over $F$. Put $Z = \lambda^{-1}R - I$; then
$0\ne\det(I+Z) = 1+\mathrm{tr}\,Z$. Conversely $\lambda(I+Z)$ acts as $\lambda$ on the hyperplane $\ker Z$ and is not
scalar. Uniqueness follows from the uniqueness of $\lambda$.
(b) $X_R = \lambda^2X_{I+Z}$, so $X_{I+Z}S = S$. For $\omega\in S$, Fact 2.1 gives
$f\wedge\iota_v\omega = X_{I+Z}\omega - \omega \in S\cap\mathcal D = \{0\}$, hence $\iota_v\omega\in Ff$. If $f(v)\ne0$,
then $\iota_v\omega \in Ff\cap v^\perp = 0$. ∎

---

## 4. A first-moment bound for invariant subspaces

For a linear map $X$ on a finite-dimensional $F$-space $Y$ put
$\kappa(X) = \max_{\mu\in\bar F}\dim_{\bar F}\ker(X-\mu)$ (on $Y\otimes\bar F$) and $\delta(X) = \dim Y - \kappa(X)$.

**Lemma 4.1.** If $N\ge m+1$, then for every linear $X : U\to U$,
$$\Pr[XS\subseteq S] \le 2\,q^{m^2 - m\,\delta(X)} .$$

*Proof.* Let $A$ be uniform in $U^m$ as in Fact 2.3(c); $\Pr[A\text{ independent}]\ge 1-q^{-1}\ge\frac12$. If $A$ is
independent and $X\,\mathrm{span}(A)\subseteq\mathrm{span}(A)$, then $XA_i = \sum_jt_{ji}A_j$ for some
$T = (t_{ji})\in M_m(F)$. For fixed $T$ the set $\mathcal F_T$ of tuples satisfying these equations is a subspace of
$U^m$. Identifying $A$ with $\alpha: F^m\to U$, $e_i\mapsto A_i$, the equations say $X\alpha = \alpha T$, so
$\mathcal F_T = \mathrm{Hom}_{F[x]}\big((F^m,T),(U,X)\big)$. Its dimension does not change over $\bar F$. Over $\bar F$
the module $(\bar F^m,T)$ has a filtration $0 = M_0\subset\cdots\subset M_m$ with
$M_k/M_{k-1}\cong\bar F[x]/(x-\mu_k)$ (triangularise $T$). Left exactness of $\mathrm{Hom}(-,U)$ gives
$\dim\mathrm{Hom}(M_k,U)\le\dim\mathrm{Hom}(M_{k-1},U)+\dim\ker(X-\mu_k)$, so $\dim\mathcal F_T\le m\kappa(X)$ and
$\Pr[A\in\mathcal F_T]\le q^{m\kappa(X)-mN} = q^{-m\delta(X)}$. Summing over the $q^{m^2}$ matrices $T$ and dividing by
$\Pr[A\text{ independent}]$ gives the claim. ∎

Since $X_R$ is injective, $R\in\mathrm{Aut}(S)$ iff $X_RS\subseteq S$, so $\Pr[R\in\mathrm{Aut}(S)]\le
2q^{m^2-m\delta(X_R)}$.

---

## 5. Eigenspaces of $X_R$

For $R\in\mathrm{GL}_n(F)$ let $c(R) = \dim_F\{Z\in M_n(F) : ZR = RZ\}$ and $D(R) = n^2 - c(R)$. Over $\bar F$ let
$V_\lambda$ be the generalised eigenspaces of $R$, $n_\lambda = \dim V_\lambda$, and let $\pi^*_{\lambda,k}$ be the
number of Jordan blocks of $R$ at $\lambda$ of size at least $k$, so $\pi^*_{\lambda,1} = \dim\ker(R-\lambda)$ and
$\sum_k\pi^*_{\lambda,k} = n_\lambda$. We use the standard facts
$\dim\mathrm{Hom}_{\bar F[x]}\big(\bar F[x]/(x-a)^p,\bar F[x]/(x-a)^r\big) = \min(p,r)$, that $\mathrm{Hom}$ between
modules supported at different points vanishes, and hence, for modules at the same point with block sizes
$(p_a)$ and $(r_b)$, $\dim\mathrm{Hom} = \sum_{a,b}\min(p_a,r_b) = \sum_k\#\{a:p_a\ge k\}\cdot\#\{b:r_b\ge k\}$. In
particular $c(R) = \sum_\lambda c_\lambda$ with $c_\lambda = \sum_k(\pi^*_{\lambda,k})^2$.

**Lemma 5.1 (one large eigenspace).** Let $\rho = \rho(R)$ with $1\le\rho\le n/2$ and $s = n-\rho$. Then
$\delta(X_R)\ge\rho s - \rho(\rho+1)/2$.

*Proof.* Work over $\bar F$. Let $\lambda$ satisfy $\dim K = s$ for $K = \ker(R-\lambda)$. Every eigenspace for an
eigenvalue $\ne\lambda$ meets $K$ trivially and so has dimension at most $\rho$. Let $\mu\in\bar F$ and let $\omega$
be alternating with $\omega(Rx,Ry) = \mu\,\omega(x,y)$ (for $\mu = 0$ only $\omega = 0$ qualifies). For $x\in K$ this
reads $\omega\big(x,(\lambda R-\mu)y\big) = 0$, i.e. $\omega(K,L) = 0$ with $L = \mathrm{Im}(R-\mu/\lambda)$.

Let $k = \dim K$, $i = \dim L$, $j = \dim(K\cap L)$. Choose a basis $e_1,\dots,e_j$ of $K\cap L$, extend it by
$e_{j+1},\dots,e_k$ to a basis of $K$ and by $f_1,\dots,f_{i-j}$ to a basis of $L$; the union is a basis of $K+L$,
which we extend to $V$. The condition $\omega(K,L) = 0$ says that the coordinates $\omega(e_a,e_b)$ with $a<b\le j$,
the coordinates $\omega(e_a,e_b)$ with $b\le j<a\le k$, and the coordinates $\omega(e_a,f_c)$ with $a\le k$,
$c\le i-j$ vanish. These are distinct coordinates of an alternating form, so the subspace has codimension
$\binom j2+(k-j)j+k(i-j) = ki - j(j+1)/2$.

If $\mu = \lambda^2$, then $L = \mathrm{Im}(R-\lambda)$ has $i = \rho$ and $j\le\rho$, so the codimension is at least
$s\rho - \rho(\rho+1)/2$. If $\mu\ne\lambda^2$, then $\dim\ker(R-\mu/\lambda)\le\rho$, so $i\ge s$, $j\le k = s$, and
the codimension is at least $s^2 - s(s+1)/2 = s(s-1)/2$, which exceeds $s\rho-\rho(\rho+1)/2$ by
$(s-\rho)(s-\rho-1)/2\ge0$. Hence every eigenspace of $X_R$ has codimension at least $s\rho-\rho(\rho+1)/2$. ∎

For $\rho = 1$ the bound is $n-2$; it is attained by transvections, for which (Fact 2.1)
$\ker(X_R-1) = \{\omega:\iota_v\omega\in Ff\}$ has codimension $n-2$.

**Lemma 5.2 (unipotent maps; [R, Lemma 3.1]).** Let $u$ be a unipotent operator on a $d$-dimensional $\bar F$-space
$Y$ with Jordan block sizes $\pi_1,\dots,\pi_t$, and $c(u) = \sum_{i,j}\min(\pi_i,\pi_j)$. Then
$$\dim\{\omega\in\Lambda^2Y^* : \omega(u\cdot,u\cdot) = \omega\}\ \le\ \frac{c(u)+d}{2} - t,$$
in every characteristic.

*Proof.* Let $y = u-1$ and $Y = \bigoplus_i\bar F[y]e_i$ with $y^{\pi_i}e_i = 0$. Let $\omega$ be invariant. Then
$\omega(ux,z) = \omega(x,u^{-1}z)$, so $\omega(yx,z) = \omega(x,y'z)$ with $y' = u^{-1}-1 = -y(1+y)^{-1}$; also
$y = -y'(1+y')^{-1}$. Thus $y'^a = (-1)^ay^a+(\text{higher powers of } y)$ and $y^a = (-1)^ay'^a + (\text{higher powers
of } y')$. Put $z_{ij}(c) = \omega(e_i,y^ce_j)$.

(i) $\omega(y^ae_i,y^be_j) = \omega(e_i,y'^ay^be_j)$ is a linear combination of the $z_{ij}(c)$ with $c\ge a+b$, so
$\omega$ is determined by the numbers $z_{ij}(c)$.

(ii) $z_{ij}(c) = 0$ if $c\ge\min(\pi_i,\pi_j)$. Indeed $y^ce_j = 0$ if $c\ge\pi_j$; and writing
$y^c = \sum_{k\ge c}\kappa_ky'^k$ we get $z_{ij}(c) = \sum_{k\ge c}\kappa_k\,\omega(y^ke_i,e_j)$, which vanishes if
$c\ge\pi_i$.

(iii) $z_{ji}(c) = -\omega(y^ce_i,e_j) = -\omega(e_i,y'^ce_j) = -(-1)^cz_{ij}(c) - \sum_{k>c}\kappa'_kz_{ij}(k)$, so for
$i\ne j$ the family $(z_{ji}(c))_c$ is determined by $(z_{ij}(c))_c$. Also $z_{ii}(0) = \omega(e_i,e_i) = 0$.

Hence $\omega\mapsto\big((z_{ij}(c))_{i<j,\ c<\min(\pi_i,\pi_j)},\ (z_{ii}(c))_{1\le c<\pi_i}\big)$ is linear and
injective. Its target has dimension $\sum_{i<j}\min(\pi_i,\pi_j) + \sum_i(\pi_i-1) = \frac{c(u)-d}2 + d - t$. ∎

**Lemma 5.3 ([R, Lemma 4.1(a)]).** For every $R\in\mathrm{GL}_n(F)$, $\delta(X_R)\ge D(R)/2 - n$.

*Proof.* Over $\bar F$, $V = \bigoplus_\lambda V_\lambda$. Fix an order on the eigenvalues. An alternating form is the
same as the tuple of its restrictions to $V_\lambda\times V_\lambda$ (alternating) and to $V_\lambda\times V_{\lambda'}$
for $\lambda<\lambda'$ (arbitrary bilinear), and this decomposition is $X_R$-stable. Fix $\mu$. Then
$\dim\ker(X_R-\mu) = \sum_{\lambda<\lambda'}K_{\lambda\lambda'}+\sum_\lambda K_\lambda$, where:

* On bilinear forms on $V_\lambda\times V_{\lambda'}$, $X_R$ has the single eigenvalue $\lambda\lambda'$, so
  $K_{\lambda\lambda'} = 0$ unless $\lambda\lambda' = \mu$. In that case a form $\beta$ with
  $\beta(Rx,Ry) = \mu\beta(x,y)$ corresponds, via $\beta(x,y) = \varphi(x)(y)$, to
  $\varphi\in\mathrm{Hom}_{\bar F[x]}\big((V_\lambda,R),(V_{\lambda'}^*,\mu(R^*)^{-1})\big)$, where $R^*$ is the dual map.
  The target is supported at $\mu/\lambda' = \lambda$ with the Jordan type of $R|_{V_{\lambda'}}$. Hence
  $K_{\lambda\lambda'} = \sum_k\pi^*_{\lambda,k}\pi^*_{\lambda',k}\le(c_\lambda+c_{\lambda'})/2$.
* On $\Lambda^2V_\lambda^*$, $X_R$ has the single eigenvalue $\lambda^2$. If $\lambda^2 = \mu$, write
  $R|_{V_\lambda} = \lambda u$ with $u$ unipotent; the condition becomes $\omega(u\cdot,u\cdot) = \omega$, and Lemma 5.2
  gives $K_\lambda\le(c_\lambda+n_\lambda)/2$.

For fixed $\mu$, each $\lambda$ has at most one partner $\mu/\lambda$, and it is either paired with a different
eigenvalue or self-paired, not both. Therefore $\dim\ker(X_R-\mu)\le\frac12\sum_\lambda c_\lambda+\frac12\sum_\lambda
n_\lambda = (c(R)+n)/2$, and $\delta(X_R)\ge\binom n2-\frac{c(R)+n}2 = \frac{D(R)}2-n$. ∎

**Lemma 5.4.** $D(R)\ge n\,\rho(R)$.

*Proof.* With $s = s(R)$, $\pi^*_{\lambda,k}\le\pi^*_{\lambda,1}\le s$, so
$c(R) = \sum_{\lambda,k}(\pi^*_{\lambda,k})^2\le s\sum_{\lambda,k}\pi^*_{\lambda,k} = sn$. ∎

---

## 6. Counting matrices

**Lemma 6.1.** (a) For $1\le\rho<n/2$, $\#\{R\in\mathrm{GL}_n(F):\rho(R) = \rho\}\le q^{2n\rho-\rho^2+3}$.
(b) $M_n(F)$, hence $\mathrm{GL}_n(F)$, has at most $q^{2n-1}$ conjugacy classes.
(c) The $\mathrm{GL}_n(F)$-conjugacy class of $R$ has at most $2^nq^{D(R)}$ elements.

*Proof.* (a) As $s = n-\rho>n/2$, the eigenvalue $\lambda$ with $\dim\ker(R-\lambda) = s$ is unique and lies in
$F^\times$ (as in Lemma 3.2(a)). $R$ is determined by $\lambda$ ($\le q-1$ choices), by the $s$-dimensional subspace
$K = \ker(R-\lambda)$ of $F^n$, and by $R-\lambda I$, a linear map vanishing on $K$ ($q^{n\rho}$ choices). The number
of $\rho$-dimensional subspaces is $\prod_{i=0}^{\rho-1}\frac{q^{n-i}-1}{q^{\rho-i}-1}\le q^{\rho(n-\rho)}
\prod_{j\ge1}(1-2^{-j})^{-1}$, and $\prod_{j\ge1}(1-2^{-j})\ge\frac12\cdot\frac34\cdot\big(1-\sum_{j\ge3}2^{-j}\big)
= \frac9{32}$. Since $\frac{32}9(q-1)\le4q\le q^3$, the count is at most $q^{\rho(n-\rho)+n\rho+3}$.

(b) A class is given by its invariant factors $d_1\mid d_2\mid\cdots\mid d_t$, monic, with $\deg d_1\ge1$ and
$\sum\deg d_i = n$. Put $g_1 = d_1$ and $g_i = d_i/d_{i-1}$. Then $\sum_i(t-i+1)\deg g_i = n$. For a fixed degree
vector $(\deg g_i)_i$ there are at most $q^{\sum\deg g_i}\le q^n$ choices of the $g_i$. The degree vector is recovered
from the partition of $n$ having $\deg g_i$ parts equal to $t-i+1$ (its largest part is $t$ because
$\deg g_1\ge1$). So there are at most $p(n)q^n\le2^{n-1}q^n\le q^{2n-1}$ classes, where $p(n)\le 2^{n-1}$ because
every partition is a composition.

(c) The centraliser of $R$ in $\mathrm{GL}_n(F)$ is the unit group $A^\times$ of the centraliser algebra
$A = \{Z : ZR = RZ\}$, $\dim_FA = c(R)$ (an invertible $Z\in A$ has $Z^{-1}\in A$). Let $J$ be the Jacobson radical
of $A$; it is nilpotent, and $a\in A$ is a unit iff its image in $A/J$ is, so $|A^\times| = |J|\cdot|(A/J)^\times|$.
By the Wedderburn–Artin theorem and Wedderburn's little theorem, $A/J\cong\prod_tM_{r_t}(\mathbb F_{q^{d_t}})$. Take a
composition series of $V$ as an $A$-module. The elements of $A$ that act as $0$ on all composition factors map each
term of the series into the next smaller one, so they form a nilpotent ideal, contained in $J$; conversely $J$ kills
every simple module. Hence $A/J$ acts faithfully on the direct sum of the composition factors, which has
$F$-dimension $n$. A faithful module over $\prod_tM_{r_t}(\mathbb F_{q^{d_t}})$ contains each simple module
$\mathbb F_{q^{d_t}}^{r_t}$, so $\sum_tr_t\le\sum_td_tr_t\le n$. Using
$|\mathrm{GL}_r(Q)| = Q^{r^2}\prod_{i=1}^r(1-Q^{-i})\ge Q^{r^2}2^{-r}$,
$$|A^\times|\ \ge\ |J|\prod_tq^{d_tr_t^2}2^{-r_t}\ =\ |A|\,2^{-\sum_tr_t}\ \ge\ 2^{-n}q^{c(R)}.$$
So the class has $|\mathrm{GL}_n(F)|/|A^\times|\le q^{n^2}2^nq^{-c(R)}$ elements. ∎

---

## 7. Automorphisms with $\rho\ge2$ are negligible

**Proposition 7.1.** Let $m\ge3$, $K = K_m$ and $n\ge n_0(m)$. Then
$$\sum_{R:\ \rho(R)\ge2}\Pr[R\in\mathrm{Aut}(S)]\ \le\ q^{-2(m-2)n+m^2+7m+2}.$$

*Proof.* By Lemma 4.1, $\Pr[R\in\mathrm{Aut}(S)]\le2q^{m^2-m\delta(X_R)}$.

*Medium range $2\le\rho\le K-1$.* Here $\rho<n/2$ since $n\ge2K$. By Lemmas 6.1(a) and 5.1, and $2\le q$, the
contribution of a given $\rho$ is at most
$$q^{2n\rho-\rho^2+3}\cdot2q^{m^2-m(\rho(n-\rho)-\rho(\rho+1)/2)}\ \le\ q^{f(\rho)},\qquad
f(\rho) = -(m-2)n\rho+(m-1)\rho^2+\tfrac m2\rho(\rho+1)+m^2+4.$$
Now $f(\rho+1)-f(\rho) = -(m-2)n+(3m-2)\rho+2m-1\le-1$ for $\rho\le K-2$, because
$(m-2)n\ge(3m-2)(K-2)+2m$ by the definition of $n_0(m)$. Hence the medium range contributes at most
$q^{f(2)}\sum_{j\ge0}q^{-j}\le q^{f(2)+1} = q^{-2(m-2)n+m^2+7m+1}$.

*Large range $\rho\ge K$.* The quantities $\delta(X_R)$, $D(R)$ and $\rho(R)$ are invariant under conjugation. Group
the $R$ by conjugacy class and use Lemmas 6.1(b),(c), 5.3 and 5.4 ($D\ge n\rho\ge nK$): the contribution is at most
$$q^{2n-1}\cdot2^nq^{D}\cdot2q^{m^2-m(D/2-n)}\ \le\ q^{m^2+(m+3)n-(m-2)D/2}\ \le\ q^{m^2+(m+3)n-(m-2)nK/2}\
\le\ q^{m^2-2(m-2)n},$$
where the class with the largest bound is taken, and the last step uses $(m-2)K/2\ge 3m-1$, i.e.
$K\ge(6m-2)/(m-2) = 4+2(m+3)/(m-2)$.

Adding the two ranges gives the bound. ∎

---

## 8. The main term and the proofs of Theorems 1–3 and Proposition 4

**Proposition 8.1.** For $m\ge3$ and $n\ge4m+5$, $|\Pr[\mathcal E]-M|\le M\,q^{-(m-2)n+4m+4}$.

*Proof.* Let $A$ be uniform in $U^m$. For a line $\ell = Fv$ let $\mathcal E_\ell$ be the event that
$\iota_vA_1,\dots,\iota_vA_m$ span a space of dimension at most $1$. This depends only on $\mathrm{span}(A)$, since
$\iota_v(\mathrm{span}A) = \mathrm{span}(\iota_vA_i)$. By Fact 2.2 the $\iota_vA_i$ are independent and uniform in
$v^\perp\cong F^{n-1}$, so $\Pr_A[\mathcal E_\ell] = r(n-1)q^{-m(n-1)}$ and
$\sum_\ell\Pr_A[\mathcal E_\ell] = M$.

For $\ell = Fv\ne\ell' = Fv'$ choose a basis with $e_1 = v$, $e_2 = v'$. The coordinates $\omega(e_1,e_j)$ and
$\omega(e_2,e_j)$, $j\ge3$, of the $A_i$ are independent and uniform. $\mathcal E_\ell$ forces the $m$ vectors
$(A_i(e_1,e_j))_{j\ge3}$ to span a space of dimension $\le1$, and $\mathcal E_{\ell'}$ does the same for
$(A_i(e_2,e_j))_{j\ge3}$. So $\Pr_A[\mathcal E_\ell\cap\mathcal E_{\ell'}]\le p_2^2$ with
$p_2 = r(n-2)q^{-m(n-2)}\le3q^{-(m-1)(n-3)}$, using $r(a)\le1+2q^{a+m-1}\le3q^{a+m-1}$. By the Bonferroni inequalities
and $[n]_q\le2q^{n-1}$,
$$M-e_1\le\Pr_A[\mathcal E]\le M,\qquad e_1 = [n]_q^2p_2^2\le36\,q^{2n-2-2(m-1)(n-3)}.$$
Let $\varepsilon = q^{m-N}$, so $\Pr[A\text{ independent}]\ge1-\varepsilon$ and $\varepsilon\le\frac12$. Since
$\Pr[\mathcal E] = \Pr_A[\mathcal E\cap\{\text{indep}\}]/\Pr_A[\text{indep}]$, we get
$M-e_1-\varepsilon\le\Pr[\mathcal E]\le M/(1-\varepsilon)\le M(1+2\varepsilon)$. Moreover
$M\le2q^{n-1}\cdot3q^{n+m-2}\cdot q^{-m(n-1)} = 6q^{-(m-2)n+2m-3}\le1$, so
$|\Pr[\mathcal E]-M|\le e_1+3\varepsilon$.

For a lower bound on $M$: $[n]_q\ge q^{n-1}$ and $r(n-1)\ge(q^{n-1}-1)q^{m-1}\ge q^{n+m-2}/2$, so
$$M\ \ge\ q^{-(m-2)n+2m-3}/4. \tag{8.1}$$
Then $e_1/M\le144\,q^{-(m-2)n+4m-5}\le q^{-(m-2)n+4m+3}$ (as $144<2^8$), and
$3\varepsilon/M\le12\,q^{(m-2)n-m+3-N}\le q^{-(m-2)n}$ because $N\ge(2m+2)n$. Since
$q^{4m+3}+1\le q^{4m+4}$, the claim follows. ∎

**Proof of Theorem 1.** By Lemma 3.1, $\Pr[\text{non-rigid}]\ge\Pr[\mathcal E]$. Conversely, let $S$ be non-rigid and
pick a non-scalar $R\in\mathrm{Aut}(S)$. Either $\rho(R)\ge2$, or $\rho(R) = 1$ and then, by Lemma 3.2 ($n\ge3$),
$S\in\mathcal E\cup\mathcal B$. Hence
$$\Pr[\mathcal E]\ \le\ \Pr[\text{non-rigid}]\ \le\ \Pr[\mathcal E]+\Pr[\mathcal B]+\sum_{\rho(R)\ge2}\Pr[R\in\mathrm{Aut}(S)].$$
By Fact 2.3(a), $\Pr[\mathcal B]\le|\mathcal D|\,q^{m-N}\le q^{2n+m-N}$, and with (8.1),
$\Pr[\mathcal B]/M\le4q^{mn-N-m+3}\le q^{-(m-2)n}$ since $N\ge(2m+2)n$. By Proposition 7.1 and (8.1) the $\rho\ge2$
terms contribute relative error at most $4q^{-(m-2)n+m^2+5m+5}$, and Proposition 8.1 contributes
$q^{-(m-2)n+4m+4}$. The sum is at most $6q^{-(m-2)n+m^2+5m+5}\le q^{-(m-2)n+m^2+5m+8}$. The same bound holds for
$\Pr[\mathcal E]$ by Proposition 8.1.

For the asymptotic form, (1.1) gives $\Pr = q^{-(m-2)(n-1)+m-1}\alpha(1+\theta)$ with $\alpha\to
(1-q^{-m})/(1-q^{-1})^2$ and $\theta\to0$ uniformly in $q$ as $n\to\infty$ (for fixed $m$). The limit of $\alpha$
exceeds $1$ because $(1-q^{-1})^2<1-q^{-1}\le1-q^{-m}$, and is less than $q^2/(q-1)^2\le q^2$. ∎

**Proof of Theorem 2.** By Burnside's lemma, and since the $q-1$ scalar matrices fix every subspace,
$$g(n,m) = \frac1{|\mathrm{GL}_n(F)|}\sum_R\#\{S:X_RS = S\} = \frac{\binom Nm_q}{|\mathrm{PGL}_n(F)|}\Big(1+\frac1{q-1}
\sum_{R\notin F^\times I}\Pr[R\in\mathrm{Aut}(S)]\Big).$$
So $\eta = \frac1{q-1}\sum_{R\notin F^\times I}\Pr[R\in\mathrm{Aut}(S)]$.

By Lemma 3.2(a), the $R$ with $\rho(R) = 1$ are the $\lambda(I+Z)$, $\lambda\in F^\times$, $Z$ of rank one with
$\mathrm{tr}\,Z\ne-1$, and $\Pr[R\in\mathrm{Aut}(S)]$ does not depend on $\lambda$. So these $R$ contribute
$\sum_Z\pi(Z)$ to $\eta$, where $\pi(Z) = \Pr[X_{I+Z}S = S]$. Write $Z = vf^{T}$ and $X_{I+Z} = 1+N_Z$ with
$N_Z\omega = f\wedge\iota_v\omega$ (Fact 2.1). Then $X_{I+Z}S = S$ iff $N_ZS\subseteq S$. If $N_ZS\subseteq S$ but
$S\not\subseteq\ker N_Z$, then $S$ meets $\mathrm{Im}\,N_Z\setminus\{0\}$, and $\mathrm{Im}\,N_Z = f\wedge v^\perp$ has
at most $q^{n-1}$ elements. Hence, by Fact 2.3(a),
$$\Pr[S\subseteq\ker N_Z]\ \le\ \pi(Z)\ \le\ \Pr[S\subseteq\ker N_Z]+q^{n-1}q^{m-N}.$$
Now $\ker N_Z = \{\omega:\iota_v\omega\in Ff\}$. By Fact 2.2 it has codimension $k_Z = n-2$ if
$\mathrm{tr}\,Z = f(v) = 0$, and it equals $W_v$, of codimension $k_Z = n-1$, if $f(v)\ne0$ (as then
$Ff\cap v^\perp = 0$).

Rank-one matrices $Z = vf^T$ correspond to pairs $(v,f)$ of nonzero vectors modulo $(v,f)\sim(tv,t^{-1}f)$. There are
$(q^n-1)(q^{n-1}-1)/(q-1)$ with trace $0$ and $(q^n-1)q^{n-1}/(q-1)$ with any prescribed nonzero trace; the trace
$-1$ is excluded, leaving $q-2$ values (none if $q=2$). So
$H := \sum_Zq^{-k_Zm}$ is the main term displayed in Theorem 2, and the number of $Z$ is at most $q^{2n}$.

Error terms. By Fact 2.3(b), $|\sum_Z\Pr[S\subseteq\ker N_Z]-H|\le H\,q^{n-1+m-N}$. The image terms sum to at most
$q^{3n-1+m-N}$. The $\rho\ge2$ terms sum to at most $q^{-2(m-2)n+m^2+7m+2}$ by Proposition 7.1. Since
$H\ge\frac{q^n-1}{q-1}(q^{n-1}-1)q^{-m(n-2)}\ge q^{-(m-2)n+2m-2}/2$ and $N\ge(2m+2)n$, these are, relative to $H$, at
most $q^{-(m-2)n}$, $q^{-(m-2)n}$ and $2q^{-(m-2)n+m^2+5m+4}$. Their sum is at most
$q^{-(m-2)n+m^2+5m+6}$. The asymptotic form follows by comparing the two summands of $H$: the second is $(q-2)q^{-m}$
times the first, up to a factor $1+O(q^{1-n})$, and the first is
$q^{-(m-2)(n-2)+2}(1+O(q^{1-n}))/(1-q^{-1})$. ∎

**Proof of Theorem 3.** Consider the four events: $\mathcal B$; some $R\in\mathrm{Aut}(S)$ has $\rho(R)\ge2$; $S$ has
at least two near-radical lines; $\mathrm{rad}(S)\ne0$. Their probabilities are at most, respectively,
$q^{2n+m-N}$ (proof of Theorem 1), the bound of Proposition 7.1, $2e_1$ (the pair bound of Proposition 8.1,
divided by $\Pr[A\text{ independent}]\ge\frac12$), and $[n]_q\,q^{-m(n-1)} = M/r(n-1)\le4q^{-(n+m-2)}M$ (Fact
2.3(b)). Relative to $M$ these are at most $q^{-(m-2)n}$, $4q^{-(m-2)n+m^2+5m+5}$, $288q^{-(m-2)n+4m-5}$ and
$4q^{-(n+m-2)}$; as $m\ge3$ gives $(m-2)n\ge n$, their sum is at most $10\,q^{-n+m^2+5m+5}$.

Let $S$ be non-rigid and avoid all four events. Every non-scalar $R\in\mathrm{Aut}(S)$ has $\rho(R) = 1$, so
$R = \lambda(I+wg^{T})$, and by Lemma 3.2(b) $Fw$ is a near-radical line. So $Fw = Fv$ for the unique near-radical
line $Fv$; such a line exists because $S$ is non-rigid. As $\mathrm{rad}(S) = 0$, $\iota_v(S) = Ff$ with $f\ne0$, and
$f(v) = 0$ by Fact 2.2. By Lemma 3.2(b), $g(w)\ne0$ would force $w\in\mathrm{rad}(S)$, so $g(w) = 0$ and
$\iota_w(S)\subseteq Fg$; since $\iota_w(S) = \iota_v(S) = Ff\ne0$, $Fg = Ff$. Hence
$wg^{T}\in F^\times vf^{T}$ and $R\in F^\times\{I+c\,vf^{T}:c\in F\}$. Conversely, this whole set lies in
$\mathrm{Aut}(S)$ by Lemma 3.1. It is a group of order $q(q-1)$: $\{I+c\,vf^T\}$ is a group of order $q$ because
$(I+a\,vf^T)(I+b\,vf^T) = I+(a+b)vf^T$ (as $f(v) = 0$), the scalars are central, and the two subgroups meet only in
$I$.

By Theorem 1 and (1.2), $\Pr[\text{non-rigid}]\ge M/2$. Dividing, the conditional probability of failure is at most
$20\,q^{-n+m^2+5m+5}\le q^{-n+m^2+5m+11}$. ∎

**Proof of Proposition 4.** Since $q\ge3$, the elements of $\mathrm{GL}_n(F)$ conjugate to $\mathrm{diag}(a,\dots,a,b)$
with $a\ne b$ are exactly the matrices $a(I+vf^{T})$ with $f(v) = b/a-1\notin\{0,-1\}$: such a matrix acts as $a$ on
$\ker f$ and as $b$ on $v$, and conversely $R-aI$ has rank one for a diagonalisable $R$ of this type. If
$v\in\mathrm{rad}(S)$, choose $f$ with $f(v)\notin\{0,-1\}$ (possible as $q\ge3$); then $X_{I+vf^T}\omega = \omega$ for
$\omega\in S$ by Fact 2.1. Conversely, if such an element lies in $\mathrm{Aut}(S)$ and $S\notin\mathcal B$, then
$v\in\mathrm{rad}(S)$ by Lemma 3.2(b). So the probability lies between $\Pr[\mathrm{rad}(S)\ne0]$ and
$\Pr[\mathrm{rad}(S)\ne0]+\Pr[\mathcal B]$.

Let $G_k$ denote the probability that $S$ lies in a fixed subspace of codimension $k$. By Bonferroni and Fact 2.2,
$[n]_qG_{n-1}-\binom{[n]_q}2G_{2n-3}\le\Pr[\mathrm{rad}(S)\ne0]\le[n]_qG_{n-1}$. Relative to
$[n]_q\,q^{-m(n-1)}$, Fact 2.3 bounds the three error terms by $q^{n-1+m-N}$ (for $G_{n-1}$),
$[n]_q\,q^{-m(2n-3)}q^{m(n-1)}/2\le q^{-(m-1)n+2m-1}\le q^{-2n+2m-1}$ (the pair term), and
$q^{2n+m-N}q^{-(n-1)}q^{m(n-1)} = q^{n+1+mn-N}$ (for $\mathcal B$). With $N\ge(2m+2)n$ their sum is at most
$q^{-2n+2m}$. Finally $[n]_q\,q^{-m(n-1)}/M = 1/r(n-1)$ and $r(n-1)\asymp q^{n+m-2}$. For $q = 2$, $F^\times = \{1\}$
admits no $a\ne b$. ∎

---

## 9. $p$-groups and duality

**The group $G_S$.** Let $p$ be odd, $V = \mathbb F_p^n$ and $S\le\Lambda(n,p)$ of dimension $m$. Let $W = S^*$ and
$\beta:V\times V\to W$, $\beta(x,y)(\omega) = \omega(x,y)$; $\beta$ is alternating, and it is surjective because the
forms in $S$ are linearly independent. On $G_S = V\times W$ define
$(x,a)(y,b) = \big(x+y,\ a+b+\tfrac12\beta(x,y)\big)$. This is a group; $(x,a)^k = (kx,ka)$ since $\beta(x,x) = 0$, so
$G_S$ has exponent $p$; the commutator of $(x,a)$ and $(y,b)$ is $(0,\beta(x,y))$; and $\{0\}\times W$ is central.
Hence $G_S' = \{0\}\times W$ (the $\beta(x,y)$ span $W$), $G_S$ has class two, $|G_S'| = p^m$ and
$G_S/G_S'\cong V$.

**Lemma 9.1 ([R, Lemma 9.1]).** $|\mathrm{Aut}(G_S)| = p^{nm}\,|\mathrm{Aut}(S)|$.

*Proof.* An automorphism induces $R\in\mathrm{GL}(V)$ on $G_S/G_S'$ and $T\in\mathrm{GL}(W)$ on $G_S'$, and commutators
give $\beta(Rx,Ry) = T\beta(x,y)$. Conversely every such pair $(R,T)$ is induced by the automorphism
$(x,a)\mapsto(Rx,Ta)$. The automorphisms inducing $(1,1)$ are the maps $x\mapsto x\,\varphi(xG_S')$ with
$\varphi\in\mathrm{Hom}(G_S/G_S',G_S')$: such a map is an endomorphism because $\varphi$ takes central values, and it
is injective; conversely, for such an automorphism $\alpha$, $x\mapsto x^{-1}\alpha(x)$ is a homomorphism into the
centre that vanishes on $G_S'$. So $|\mathrm{Aut}(G_S)| = p^{nm}\cdot\#\{(R,T)\}$. Since $\beta$ is surjective, $T$
is determined by $R$. Finally $\beta(R\cdot,R\cdot) = T\beta$ for some $T$ iff $X_RS = S$: evaluating at $\omega\in S$,
the condition reads $X_R\omega = T^*\omega$ with $T^*$ the dual map on $W^* = S$; if $X_RS = S$ take
$T = (X_R|_S)^*$, and conversely the condition gives $X_RS\subseteq S$, hence equality. ∎

**Proof of Corollary 5.** By Lemma 9.1, $|\mathrm{Aut}(G_S)| = (p-1)p^{nm}$ iff $S$ is rigid, and
$|\mathrm{Aut}(G_S)| = (p-1)p^{nm+1}$ whenever $|\mathrm{Aut}(S)| = p(p-1)$. Apply Theorems 1 and 3 with $q = p$. ∎

**Duality.** For alternating matrices put $\langle X,Y\rangle = \sum_{i<j}X_{ij}Y_{ij}$, a nondegenerate symmetric
bilinear form on $U$. For alternating integer matrices, $2\langle X,Y\rangle = \mathrm{tr}(X^TY)$, so
$2\langle P^TXP,Y\rangle = \mathrm{tr}(P^TX^TPY) = \mathrm{tr}(X^TPYP^T) = 2\langle X,PYP^T\rangle$. Thus
$\langle P^TXP,Y\rangle = \langle X,PYP^T\rangle$ is an identity of polynomials with integer coefficients in the
entries of $P$, $X$, $Y$ (with $X$, $Y$ generic alternating), and it holds over every field, including
characteristic $2$. Hence $(P^TSP)^\perp = P^{-1}S^\perp P^{-T}$, and $P\in\mathrm{Aut}(S)$ iff
$P^{-T}\in\mathrm{Aut}(S^\perp)$: $\mathrm{Aut}(S^\perp) = \mathrm{Aut}(S)^{-T}$. Since $S\mapsto S^\perp$ is a bijection
$\mathrm{Gr}(m,U)\to\mathrm{Gr}(N-m,U)$ that intertwines the actions of $P$ and $P^{-T}$, rigidity, the number of
orbits and the order of $\mathrm{Aut}$ are preserved. Moreover, when $f(v) = 0$,
$(I+c\,vf^T)^{-T} = (I-c\,vf^T)^T = I-c\,fv^T$ is again a transvection, with vector $f$ and functional
$x\mapsto v^Tx$, and $v^Tf = f(v) = 0$; so the root-group structure of Theorem 3 is preserved. So Theorems 1–3 hold for subspaces of codimension $m$, with the same
bounds (and $g(n,N-m) = g(n,m)$, $\binom N{N-m}_q = \binom Nm_q$ in Theorem 2).

---

## 10. Why transvections and not diagonal maps (informal)

In a first-moment count over the group, the maps conjugate to $\mathrm{diag}(a,\dots,a,b)$ and the transvections
$I+vf^{T}$ with $f(v) = 0$ contribute to the expected number of automorphisms at comparable orders (the two summands
of Theorem 2 differ by the factor $(q-2)q^{-m}$). The probabilities behave differently because of overlaps. All
roughly $q^{n}$ diagonal-type maps with a given eigenvector $v$ fix $S$ for one and the same reason, namely
$v\in\mathrm{rad}(S)$, so their events coincide (Proposition 4). A transvection fixes $S$ for a reason attached to
the pair of lines $(Fv,Ff)$, and these events are essentially disjoint (Proposition 8.1). Thus the expected number
of automorphisms sees both families, while the probability of non-rigidity sees only the transvections.
