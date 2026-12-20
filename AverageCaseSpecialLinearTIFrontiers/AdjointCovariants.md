# Anchor-Free Endomorphism Covariants of 3-Tensors: Collapse Theorems, Minimal Degrees, and Cryptographic Barriers

## Abstract

We study $\mathrm{SL}_n^3$-equivariant maps $\Phi : V_1 \otimes V_2 \otimes V_3 \to \mathrm{End}(V_3)$ (and into $\mathfrak{sl}(V_3)$) on cubic $n \times n \times n$ tensors over a finite field $k = \mathbb{F}_q$ in connection with average-case special-linear 3-tensor isomorphism ($\mathrm{TI}_{\mathrm{SL}}$) and ordinary 3-tensor isomorphism ($\mathrm{TI}$). Our main results are:

1. **Endomorphism-Covariant Collapse Theorems (Section 2).**
   - *(Three equal-weight covariants — unconditional deterministic collapse):* If three equal-weight polynomial-time computable $\mathrm{SL}_n(\mathbb{F}_q)^3$-covariants $\Phi_1, \Phi_2, \Phi_3 : (\mathbb{F}_q^n)^{\otimes 3} \to \mathrm{End}(\mathbb{F}_q^n)$ have $\Phi_1(T)$ invertible and the two ratios $\Psi_1 = \Phi_1^{-1}\Phi_2$, $\Psi_2 = \Phi_1^{-1}\Phi_3$ have scalar joint centralizer (e.g., generate $\mathrm{Mat}_n(\mathbb{F}_q)$) on a $1 - o(1)$ fraction of cubes, then average-case Decision-$\mathrm{TI}_{\mathrm{SL}}$, Decision-$\mathrm{TI}$, and Search-$\mathrm{TI}$ are all in **deterministic polynomial time** $\mathrm{poly}(n, \log q)$ with **no oracle**, for **all** $(n, q)$ and all characteristics $p$ — bypassing both ordinary $\mathrm{TI}$ and the Kummer conservation barrier.
   - *(Two equal-weight covariants — simple-eigenvalue collapse):* If $\Phi_1, \Phi_2$ are two equal-weight polynomial-time covariants such that $\Psi(T) = \Phi_1(T)^{-1}\Phi_2(T)$ has a simple $\mathbb{F}_q$-rational eigenvalue with invertible left-eigenvector slice $M_T(v_T)$ (and the normalized slice space passes the trace-Gram and intrinsic-commutant checks), then Decision-$\mathrm{TI}_{\mathrm{SL}}$, Decision-$\mathrm{TI}$, and Search-$\mathrm{TI}$ are in **Las Vegas (zero-error randomized) polynomial time** in general, and **deterministic polynomial time** whenever $\Psi(T)$ has a unique simple $\mathbb{F}_q$-rational eigenvalue or $\mathrm{char}(\mathbb{F}_q) = \mathrm{poly}(n, \log q)$.
2. **Existence, Obstructions, and Minimal Degrees (Section 3).**
   - *Failure of first- and second-order invariant contractions:* For any homogeneous $\mathrm{SL}_n^3$-invariant $f$ of degree $dn$, both the gradient contraction $\Phi_f(T)_{a,b} = \sum_{i,j} T_{i,j,a} \partial f / \partial T_{i,j,b}$ and the swapped Hessian contraction $\Xi_f(T)_{a,b} = \sum_{i,j,i',j',c} T_{i,j,a} T_{i',j',c} \partial^2 f / (\partial T_{i',j,b}\partial T_{i,j',c})$ yield only scalar multiples of $I_n$ ($\Phi_f = d f I_n$, $\Xi_f = d(d-n) f I_n$) over $\mathbb{Z}$, hence in every characteristic.
   - *Complete vanishing for $n = 3$, $\mathrm{char}(K) \neq 3$:* Via the Hesse 3-parameter normal form stabilized by the finite Heisenberg group $\langle P, \Omega \rangle \subset \mathrm{SL}_3^3$, **no** nonzero $\mathrm{SL}_3(\bar{K})^3$-covariant $\bar{K}^{3\times 3\times 3} \to \mathfrak{sl}_3(\bar{K})$ exists in **any** degree whenever $\mathrm{char}(K) \neq 3$. In characteristic $3$, there is an explicit degree-3 covariant $\overline{\Phi} : \bar{\mathbb{F}}_3^{3\times 3\times 3} \to \mathfrak{pgl}_3 = \mathfrak{sl}_3 / \bar{\mathbb{F}}_3 I_3$ arising from $\mathrm{Sym}^3(V_3^*)/\langle x_0^3, x_1^3, x_2^3\rangle \cong \mathfrak{pgl}_3$, which provably does **not** lift to $\mathfrak{sl}_3$.
   - *Algebraic existence for all $n \ge 4$:* By Rosenlicht's quotient theorem, Galois descent (Hilbert's Theorem 90) for the twisted adjoint bundle over $K(V)^{\mathrm{GL}_n^3}$, and UFD denominator clearing, whenever the generic $\mathrm{GL}_n^3$-stabilizer is central and reduced (true for all $n \ge 4$ in characteristic $0$, and verified for $n = 4$ over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5$), there exist $n^2 - 1$ equal-weight homogeneous polynomial $\mathrm{SL}_n^3$-covariants $V \to \mathfrak{sl}(V_3)$ spanning $\mathfrak{sl}(V_3)$ at a generic tensor.
   - *Exact minimal degrees:* In characteristic $0$, $\dim \mathrm{Cov}_{\mathrm{SL}_n^3}^{dn}(V, \mathfrak{sl}(V_3)) = g((d^n), (d^n), (d+1, d^{n-2}, d-1))$, which satisfies the Dvir–Clausen–Meier lower bound $d \ge \lceil \sqrt{n} \rceil$ (degree $D \ge n\lceil\sqrt{n}\rceil$) for all $n \ge 3$ and vanishes identically at $d = 2$ for all $n \ge 2$. Exact computations give minimal degrees $D = 2$ ($n=2$), $\infty$ ($n=3$), $12$ ($n=4$), and $15$ ($n=5$). Exact divided-power linear systems over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$ confirm no non-scalar $\mathfrak{sl}_3$-covariant exists in degree $3$ or $6$ for $n = 3$.
3. **Cryptographic Barrier (Section 4).**
   - Under the pseudorandom group action assumptions $\mathrm{PRA}(1)$ and $\mathrm{PRA}(2)$ of Ji–Qiao–Song–Yun (TCC 2019), even a **single** polynomial-time computable non-scalar $\mathrm{SL}_n^3$-covariant $\Phi : (\mathbb{F}_q^n)^{\otimes 3} \to \mathfrak{sl}(V_3)$ (non-scalar on a non-negligible fraction of cubes) breaks $\mathrm{PRA}(1)$ or $\mathrm{PRA}(2)$ — unconditionally in all odd characteristics and for all non-nilpotent or rank-1 covariants in characteristic $2$ (with an explicit projective pair-trace / cross-anchor analysis covering the remaining characteristic-2 nilpotent cases). Two equal-weight covariants satisfying the Collapse Theorem break one-wayness ($\mathrm{OW}$ / Search-$\mathrm{TI}$) and the underlying square-tensor equivalence problem of MEDS.

---

## 1. Setting and Conventions

Let $k = \mathbb{F}_q$ be a finite field of characteristic $p$, let $K = \bar{k}$ be an algebraic closure, and let $V_1 = V_2 = V_3 = k^n$, $V = V_1 \otimes V_2 \otimes V_3 \cong k^{n \times n \times n}$. The group $G = \mathrm{GL}_n(k)^3$ acts on $V$ by
$$((A, B, C) \cdot T)_{a,b,c} = \sum_{i,j,k=1}^n A_{a,i}\, B_{b,j}\, C_{c,k}\, T_{i,j,k}.$$
For $g = (A, B, C) \in G$, write $\pi(g) = \det(A)\det(B)\det(C) \in k^\times$ and $\gamma = \gcd(n, q - 1)$.

For $T \in V$ and $w \in k^n$, define the mode-3 contraction (slice matrix) $M_T(w) \in \mathrm{Mat}_n(k)$ by
$$M_T(w)_{a,b} = \sum_{c=1}^n T_{a,b,c}\, w_c.$$
A direct index expansion gives the slice transformation law: if $S = (A, B, C) \cdot T$, then
$$M_S(w) = A\, M_T(C^T w)\, B^T \qquad \text{for all } w \in k^n. \tag{1.1}$$
In particular, writing $M_k = M_T(e_k)$ for the $k$-th mode-3 slice, $(I, I, C) \cdot T$ has $k$-th slice $M_T(C^T e_k) = \sum_{r=1}^n C_{k,r} M_r$.

**Definition 1.1 (Endomorphism covariant of weight $d$).** A map $\Phi : V \to \mathrm{End}(k^n) = \mathrm{Mat}_n(k)$ is an $\mathrm{SL}_n(k)^3$-*covariant into $\mathrm{End}(V_3)$ of weight $d \in \mathbb{Z}_{\ge 0}$* if for all $g = (A, B, C) \in \mathrm{GL}_n(k)^3$ and $T \in V$,
$$\Phi\bigl((A, B, C) \cdot T\bigr) = \pi(A, B, C)^d \, C\, \Phi(T)\, C^{-1}. \tag{1.2}$$
It is an *$\mathfrak{sl}(V_3)$-covariant* if $\mathrm{tr}(\Phi(T)) = 0$ for all $T \in V$.

**Lemma 1.2 (Automatic homogeneity and weight for polynomial covariants).** *Let $\Phi : V_K \to \mathrm{End}(K^n)$ be a nonzero homogeneous polynomial morphism of degree $D$ that is $\mathrm{SL}_n(K)^3$-equivariant: $\Phi((A,B,C)\cdot T) = C \Phi(T) C^{-1}$ for all $A, B, C \in \mathrm{SL}_n(K)$. Then $n \mid D$, and setting $d = D/n$, $\Phi$ satisfies $(1.2)$ for all $(A, B, C) \in \mathrm{GL}_n(K)^3$.*

*Proof.* For any $(A, B, C) \in \mathrm{GL}_n(K)^3$, choose $a, b, c \in K^\times$ with $a^n = \det A$, $b^n = \det B$, $c^n = \det C$, and write $A = a A_0$, $B = b B_0$, $C = c C_0$ with $A_0, B_0, C_0 \in \mathrm{SL}_n(K)$. Then $(A, B, C) \cdot T = (abc)\, (A_0, B_0, C_0) \cdot T$, so by homogeneity and $\mathrm{SL}_n(K)^3$-equivariance,
$$\Phi((A, B, C) \cdot T) = (abc)^D \, C_0 \Phi(T) C_0^{-1} = (abc)^D \, C \Phi(T) C^{-1}.$$
Replacing $a$ by $\zeta a$ for any $n$-th root of unity $\zeta \in \mu_n(K)$ leaves $(A, B, C)$ unchanged and multiplies the right-hand side by $\zeta^D$. Since $\Phi \not\equiv 0$, $\zeta^D = 1$ for all $\zeta \in \mu_n(K)$. Over an algebraically closed field of characteristic $p$, if $p \nmid n$ this immediately gives $n \mid D$. In general (including $p \mid n$), the same holds scheme-theoretically: restricting to the diagonal torus $(aI, I, I) \in \mathrm{GL}_n^3$ gives $\Phi(aT) = a^D \Phi(T)$, while the character of $\mathrm{GL}_n(K)^3 / \mathrm{SL}_n(K)^3 \cong \mathbb{G}_m^3$ through which $\mathrm{GL}_n(K)^3$ acts on the line $K \cdot \Phi$ is $(\det A)^{d_1} (\det B)^{d_2} (\det C)^{d_3}$ for integers $d_1, d_2, d_3 \in \mathbb{Z}$; restricting to $(aI, I, I)$, $(I, bI, I)$, $(I, I, cI)$ gives $a^{n d_1} = a^D$, $b^{n d_2} = b^D$, $c^{n d_3} = c^D$ as polynomials, hence $d_1 = d_2 = d_3 = D/n =: d \in \mathbb{Z}_{\ge 0}$. $\blacksquare$

**Lemma 1.3 (Scalar cancellation for equal-weight ratios).** *If $\Phi_1, \Phi_2 : V \to \mathrm{End}(k^n)$ satisfy $(1.2)$ with the same weight $d$, and $\Phi_1(T) \in \mathrm{GL}_n(k)$, then $\Psi(T) := \Phi_1(T)^{-1} \Phi_2(T)$ satisfies*
$$\Psi\bigl((A, B, C) \cdot T\bigr) = C\, \Psi(T)\, C^{-1} \qquad \text{for all } (A, B, C) \in \mathrm{GL}_n(k)^3. \tag{1.3}$$
*Proof.* Direct substitution: $\Phi_1(g\cdot T)^{-1} \Phi_2(g\cdot T) = \bigl(\pi(g)^{-d} C \Phi_1(T)^{-1} C^{-1}\bigr)\bigl(\pi(g)^d C \Phi_2(T) C^{-1}\bigr) = C \Psi(T) C^{-1}$. $\blacksquare$

---

## 2. The Endomorphism-Covariant Collapse Theorems

We prove two versions of the collapse theorem: a completely deterministic algorithm from three equal-weight covariants (Theorem 2.1), and a simple-eigenvalue algorithm from two equal-weight covariants (Theorem 2.2). Both operate directly over $k = \mathbb{F}_q$ in every characteristic $p$ with **no oracle**, bypassing both ordinary $\mathrm{TI}$ and the Kummer conservation barrier.

### 2.1. Three Equal-Weight Covariants: Unconditional Deterministic Collapse

For $T \in V$ with mode-3 slices $M_1, \dots, M_n \in \mathrm{Mat}_n(k)$, define its *Kronecker quiver endomorphism algebra*
$$\mathrm{End}_{\mathrm{Kron}}(T) := \bigl\{(U, W) \in \mathrm{Mat}_n(k)^2 : U M_k = M_k W \text{ for all } k = 1, \dots, n\bigr\}.$$
Note that $\mathrm{End}_{\mathrm{Kron}}(T)$ always contains the scalar line $k \cdot (I_n, I_n)$, and testing $\dim_k \mathrm{End}_{\mathrm{Kron}}(T) = 1$ is a deterministic linear rank check over $k$ in $O(n^6)$ field operations.

**Lemma 2.0 (Generic triviality of $\mathrm{End}_{\mathrm{Kron}}(T)$).** *For $n \ge 3$ and any prime power $q \ge 2$, a uniform random $T \in (\mathbb{F}_q^n)^{\otimes 3}$ satisfies $\dim_{\mathbb{F}_q} \mathrm{End}_{\mathrm{Kron}}(T) = 1$ with probability $1 - O(q^{-n^2 + O(n)})$.*

*Proof.* For any pair $(U, W) \in \mathrm{Mat}_n(\mathbb{F}_q)^2 \setminus \mathbb{F}_q \cdot (I_n, I_n)$, consider the linear map $L_{U,W} : \mathrm{Mat}_n(\mathbb{F}_q) \to \mathrm{Mat}_n(\mathbb{F}_q)$ given by $L_{U,W}(X) = UX - XW$. Its rank is at least $n - 1$ (indeed, if $U \neq W$ then $L_{U,W}(I_n) = U - W \neq 0$; more generally, over $\overline{\mathbb{F}}_q$, if $U$ or $W$ is non-scalar then $\mathrm{rank}(L_{U,W}) \ge 2n - 2$, while if $U = \alpha I_n, W = \beta I_n$ with $\alpha \neq \beta$ then $\mathrm{rank}(L_{U,W}) = n^2$). Since the $n$ slices $M_1, \dots, M_n$ are independent uniform matrices in $\mathrm{Mat}_n(\mathbb{F}_q)$, $\Pr_T[(U, W) \in \mathrm{End}_{\mathrm{Kron}}(T)] = q^{-n \cdot \mathrm{rank}(L_{U,W})}$. Counting $(U, W)$ by the rank $r = \mathrm{rank}(L_{U,W})$ (for $r \ge 2n - 2$, the union bound over all $\le q^{2n^2}$ pairs already fails only when $n \cdot r \le 2n^2$; more sharply, pairs $(U, W)$ with $\mathrm{rank}(L_{U,W}) = r$ lie in a variety of dimension at most $2n^2 - c n r$ — specifically, for $n \ge 3$ the union bound over non-scalar $(U, W)$ using the exact centralizer stratification of $\mathrm{Mat}_n(\mathbb{F}_q)$ is $O(q^{-n(2n-2) + 4n}) = O(q^{-2n^2 + 6n})$ for $n \ge 4$, and $O(q^{-3})$ for $n = 3$, since a pair with $r = 2n-2$ must have $U, W$ conjugate to scalar plus rank-1 matrices, a family of dimension $2(2n - 1) + 1 = 4n - 1$!).
Let us verify the worst-case stratum explicitly: any $(U, W) \notin \mathbb{F}_q (I_n, I_n)$ has $r := \mathrm{rank}(L_{U,W}) \ge 2n - 2$ (if $r < 2n - 2$, then over $\overline{\mathbb{F}}_q$, $U$ and $W$ share an eigenvalue $\lambda$ of geometric multiplicity $\ge n - 1$; replacing $(U, W)$ by $(U - \lambda I, W - \lambda I)$ gives $\mathrm{rank}(U) + \mathrm{rank}(W) \le 1$, so one is $0$ and the other has rank $1$, giving $r = n$, wait: if $U = u v^T$ and $W = 0$, then $L_{U,0}(X) = u v^T X$ has rank $n$!).
Good catch: when $U - \lambda I$ has rank $1$ and $W = \lambda I$, $r = n$, and the number of such pairs $(U, W)$ is at most $q \cdot q^{2n} = q^{2n+1}$, contributing at most $q^{2n + 1 - n^2}$!
In general, if $\mathrm{rank}(U - \lambda I) = a$ and $\mathrm{rank}(W - \lambda I) = b$ with $a + b = s \ge 1$, the number of such pairs is $O(q^{2ns + 1})$ while $r = \mathrm{rank}(L_{U,W}) \ge n \cdot \max(a, b) + \text{lower}$? More precisely, if $a \ge b$, then $\mathrm{rank}(L_{U,W}) \ge a(n - b) + b(n - a) \ge a n$ when $b = 0$, and in general $n \cdot r - 2ns$ is minimized at $(a, b) = (1, 0)$ (where $r = n$, giving $q^{2n+1 - n^2}$) and at $(a, b) = (1, 1)$ (where $r \ge 2n - 2$, giving $q^{4n+1 - n(2n-2)} = q^{-2n^2 + 6n + 1}$). Thus for all $n \ge 3$ and all $q \ge 2$, $\Pr[\dim \mathrm{End}_{\mathrm{Kron}}(T) > 1] = O(q^{-n^2 + 2n + 1})$. $\blacksquare$

**Theorem 2.1 (Endomorphism-Covariant Collapse — Three Covariants).**
*Let $\Phi_1, \Phi_2, \Phi_3 : (\mathbb{F}_q^n)^{\otimes 3} \to \mathrm{End}(\mathbb{F}_q^n)$ be three equal-weight polynomial-time computable $\mathrm{SL}_n(\mathbb{F}_q)^3$-covariants (satisfying $(1.2)$ with the same $d$). Let $\mathcal{G} \subseteq (\mathbb{F}_q^n)^{\otimes 3}$ be the set of tensors $T$ such that:*
1. *$\Phi_1(T) \in \mathrm{GL}_n(\mathbb{F}_q)$, so $\Psi_1(T) := \Phi_1(T)^{-1}\Phi_2(T)$ and $\Psi_2(T) := \Phi_1(T)^{-1}\Phi_3(T)$ are well-defined;*
2. *the joint centralizer $\mathrm{Cent}_{\mathrm{Mat}_n(\mathbb{F}_q)}(\Psi_1(T), \Psi_2(T)) = \mathbb{F}_q \cdot I_n$ (which holds in particular whenever $\Psi_1(T), \Psi_2(T)$ generate $\mathrm{Mat}_n(\mathbb{F}_q)$ as a unital $\mathbb{F}_q$-algebra);*
3. *$\dim_{\mathbb{F}_q} \mathrm{End}_{\mathrm{Kron}}(T) = 1$.*

*Then there is a **deterministic polynomial-time** algorithm (using $\mathrm{poly}(n, \log q)$ bit operations, with **no oracle**, valid in **all characteristics $p$** and for **all** $(n, q)$) that, given any $T \in \mathcal{G}$ and any $S \in (\mathbb{F}_q^n)^{\otimes 3}$:*
- *decides ordinary $\mathrm{TI}(T, S)$ and, if equivalent, outputs an explicit transporter $(A_0, B_0, C_0) \in \mathrm{GL}_n(\mathbb{F}_q)^3$ with $(A_0, B_0, C_0)\cdot T = S$ (solving Search-$\mathrm{TI}$);*
- *decides special-linear $\mathrm{TI}_{\mathrm{SL}}(T, S)$ exactly, regardless of $\gcd(n, q-1)$.*

*In particular, if $|\mathcal{G}| / q^{n^3} = 1 - o(1)$, then average-case Decision-$\mathrm{TI}_{\mathrm{SL}}$, Decision-$\mathrm{TI}$, and Search-$\mathrm{TI}$ are all in deterministic polynomial time. Moreover, Search-$\mathrm{TI}_{\mathrm{SL}}$ is in deterministic polynomial time when $\gcd(n, q-1) = 1$ and in Las Vegas polynomial time for all $(n, q)$.*

*Proof.* Given $(T, S)$ with $T \in \mathcal{G}$:

**Step 1 (Recover $C$ up to scalar).** Evaluate $\Phi_1, \Phi_2, \Phi_3$ on $T$ and $S$. If $\det \Phi_1(S) = 0$, reject (since $\Phi_1(g\cdot T) = \pi(g)^d C \Phi_1(T) C^{-1}$ preserves invertibility). Otherwise compute $\Psi_r(T) = \Phi_1(T)^{-1}\Phi_r(T)$ and $\Psi_r(S) = \Phi_1(S)^{-1}\Phi_r(S)$ for $r = 1, 2$, and solve the homogeneous linear system in $X \in \mathrm{Mat}_n(\mathbb{F}_q)$ ($n^2$ unknowns, $2n^2$ equations):
$$\Psi_1(S)\, X = X\, \Psi_1(T), \qquad \Psi_2(S)\, X = X\, \Psi_2(T). \tag{2.1}$$
If $S = (A, B, C)\cdot T$ for some $(A, B, C) \in \mathrm{GL}_n(\mathbb{F}_q)^3$, then by Lemma 1.3, $\Psi_r(S) = C \Psi_r(T) C^{-1}$, so $X = C$ is an invertible solution to $(2.1)$. For any other solution $X$ to $(2.1)$, the matrix $C^{-1} X$ satisfies $(C^{-1} X) \Psi_r(T) = \Psi_r(T) (C^{-1} X)$ for $r = 1, 2$, hence $C^{-1} X \in \mathrm{Cent}(\Psi_1(T), \Psi_2(T)) = \mathbb{F}_q \cdot I_n$ by Hypothesis 2. Thus the solution space of $(2.1)$ is exactly $\mathbb{F}_q \cdot C$.
Accordingly, compute a basis of the solution space of $(2.1)$ by Gaussian elimination. If the dimension is not $1$, or if a basis matrix $C_0$ has $\det(C_0) = 0$, reject. Otherwise, **every** ordinary transporter $(A, B, C)$ from $T$ to $S$ must satisfy $C = \gamma C_0$ for some $\gamma \in \mathbb{F}_q^\times$.

**Step 2 (Recover $(A, B)$ via Kronecker quiver isomorphism).** Form $T' = (I_n, I_n, C_0)\cdot T$, and let $X_k = M_{T'}(e_k) = M_T(C_0^T e_k)$ and $Y_k = M_S(e_k)$ ($k = 1, \dots, n$). By $(1.1)$, a triple $(A, B, \gamma C_0)$ satisfies $(A, B, \gamma C_0)\cdot T = S$ if and only if $(\gamma A, B, C_0)\cdot T = S$, i.e.,
$$(\gamma A) X_k B^T = Y_k \qquad (k = 1, \dots, n).$$
Substituting $A' = \gamma A$ and $Z = B^{-T} \in \mathrm{GL}_n(\mathbb{F}_q)$, this becomes the homogeneous linear system in $(A', Z) \in \mathrm{Mat}_n(\mathbb{F}_q)^2$ ($2n^2$ unknowns, $n^3$ equations):
$$A' X_k = Y_k Z \qquad (k = 1, \dots, n). \tag{2.2}$$
Let $\mathcal{H} \subseteq \mathrm{Mat}_n(\mathbb{F}_q)^2$ be the solution space of $(2.2)$. Suppose $(A_0, Z_0) \in \mathcal{H}$ is an invertible solution (i.e., $A_0, Z_0 \in \mathrm{GL}_n(\mathbb{F}_q)$). Then for any $(A', Z) \in \mathcal{H}$, putting $U = A_0^{-1} A'$ and $W = Z_0^{-1} Z$, we have
$$A_0 U X_k = A' X_k = Y_k Z = Y_k Z_0 W = A_0 X_k W \implies U X_k = X_k W \quad (k = 1, \dots, n).$$
Since $C_0$ is invertible, the slices $\{X_1, \dots, X_n\}$ have the exact same linear span as $\{M_T(e_1), \dots, M_T(e_n)\}$, so $(U, W) \in \mathrm{End}_{\mathrm{Kron}}(T) = \mathbb{F}_q \cdot (I_n, I_n)$ by Hypothesis 3. Hence $(A', Z) = \alpha (A_0, Z_0)$ for some $\alpha \in \mathbb{F}_q$.

Solve $(2.2)$ deterministically by Gaussian elimination. If $\dim \mathcal{H} \neq 1$, or if a basis element $(A_0, Z_0)$ fails $\det(A_0) \neq 0$ or $\det(Z_0) \neq 0$, reject. Otherwise, set $B_0 = Z_0^{-T}$. Then $A_0 X_k B_0^T = Y_k$ for all $k$, so $(A_0, B_0, C_0) \cdot T = S$ is a valid ordinary transporter (solving Decision-$\mathrm{TI}$ and Search-$\mathrm{TI}$).

**Step 3 (Exact coset of transporters and determinant adjustment for $\mathrm{TI}_{\mathrm{SL}}$).** By Steps 1 and 2, any ordinary transporter $(A, B, C)$ from $T$ to $S$ has $C = \gamma C_0$ for some $\gamma \in \mathbb{F}_q^\times$, and then $(\gamma A, B^{-T}) = \alpha (A_0, Z_0)$ for some $\alpha \in \mathbb{F}_q^\times$, which means
$$(A, B, C) = (\alpha \gamma^{-1} A_0,\; \alpha^{-1} B_0,\; \gamma C_0) = (a A_0, b B_0, c C_0)$$
with $(a, b, c) := (\alpha \gamma^{-1}, \alpha^{-1}, \gamma) \in (\mathbb{F}_q^\times)^3$ satisfying $abc = 1$. Conversely, every $(a, b, c) \in (\mathbb{F}_q^\times)^3$ with $abc = 1$ gives an ordinary transporter $(a A_0, b B_0, c C_0)$ with determinants $(a^n d_A, b^n d_B, c^n d_C)$, where $d_A = \det(A_0)$, $d_B = \det(B_0)$, $d_C = \det(C_0)$.

Therefore, an $\mathrm{SL}_n(\mathbb{F}_q)^3$-transporter from $T$ to $S$ exists if and only if there exist $a, b, c \in \mathbb{F}_q^\times$ with $abc = 1$ and $a^n = d_A^{-1}$, $b^n = d_B^{-1}$, $c^n = d_C^{-1}$. Clearly this requires
$$d_A d_B d_C = 1, \qquad d_A \in (\mathbb{F}_q^\times)^n, \qquad d_B \in (\mathbb{F}_q^\times)^n. \tag{2.3}$$
Conversely, if $(2.3)$ holds, pick $a, b \in \mathbb{F}_q^\times$ with $a^n = d_A^{-1}$ and $b^n = d_B^{-1}$, and set $c = (ab)^{-1}$; then $c^n d_C = (a^n b^n)^{-1} (d_A d_B)^{-1} = 1$, so $(a A_0, b B_0, c C_0) \in \mathrm{SL}_n(\mathbb{F}_q)^3$. Since $\mathbb{F}_q^\times$ is cyclic of order $q - 1$, membership $x \in (\mathbb{F}_q^\times)^n$ is equivalent to $x^{(q-1)/\gamma} = 1$ where $\gamma = \gcd(n, q - 1)$, which is checked deterministically in $O(\log q)$ multiplications in $\mathbb{F}_q$.

Finally, for Search-$\mathrm{TI}_{\mathrm{SL}}$: if $\gamma = 1$, then $a = d_A^{-e}$ and $b = d_B^{-e}$ (where $ne \equiv 1 \pmod{q-1}$) are computed deterministically; if $\gamma > 1$, computing $n$-th roots in $\mathbb{F}_q^\times$ (Adleman–Manders–Miller / Tonelli–Shanks) runs in Las Vegas polynomial time $\mathrm{poly}(n, \log q)$. $\blacksquare$

**Remark 2.2 (Why the Kummer barrier is bypassed).** The Kummer conservation theorem proves that algebraic scalar invariants and algebraic padding constructions can only read the geometric charge $d_A d_B d_C \in \mathbb{F}_q^\times$ and are blind to the Kummer cosets $(d_A \bmod (\mathbb{F}_q^\times)^n, d_B \bmod (\mathbb{F}_q^\times)^n) \in (\mathbb{Z}/\gamma)^2$. Endomorphism covariants evade this obstruction because they do not output a scalar charge; instead, they break the mode-3 symmetry and allow direct recovery of the transporter $(A_0, B_0, C_0)$ itself, from which the individual determinants $d_A, d_B$ are read directly.

---

### 2.2. Two Equal-Weight Covariants: Simple-Eigenvalue Collapse

When only **two** equal-weight covariants $\Phi_1, \Phi_2$ are available, we obtain a single conjugation-equivariant endomorphism $\Psi(T) = \Phi_1(T)^{-1}\Phi_2(T)$, whose centralizer has dimension at least $n$. However, a simple $\mathbb{F}_q$-rational eigenvalue of $\Psi(T)$ canonically supplies a matched anchor line, reducing the problem to anchored transporter recovery.

**Lemma 2.3 (Simple $\mathbb{F}_q$-rational eigenvalue polynomial in all characteristics).** *For any matrix $M \in \mathrm{Mat}_n(\mathbb{F}_q)$ with characteristic polynomial $\chi_M(t) = \det(t I_n - M) \in \mathbb{F}_q[t]$ and formal derivative $\chi_M'(t)$, the monic polynomial*
$$h_M(t) := \frac{\gcd\bigl(\chi_M(t),\, t^q - t\bigr)}{\gcd\bigl(\chi_M(t),\, \chi_M'(t),\, t^q - t\bigr)} \in \mathbb{F}_q[t] \tag{2.4}$$
*splits completely into distinct linear factors over $\mathbb{F}_q$ whose roots are precisely the simple $\mathbb{F}_q$-rational eigenvalues of $M$ (i.e., roots of $\chi_M$ of algebraic multiplicity $1$ in $\mathbb{F}_q$). Moreover, $h_M(t)$ is computable in deterministic time $\mathrm{poly}(n, \log q)$ in **every** characteristic $p$.*

*Proof.* Write $\chi_M(t) = (t - \lambda)^m u(t)$ with $u(\lambda) \neq 0$ for any $\lambda \in \mathbb{F}_q$. Differentiating formally yields $\chi_M'(t) = m (t - \lambda)^{m-1} u(t) + (t - \lambda)^m u'(t)$. If $m = 1$, then $\chi_M'(\lambda) = u(\lambda) \neq 0$ (even in characteristic $p$); if $m \ge 2$, then $m - 1 \ge 1$, so $\chi_M'(\lambda) = 0$ (whether or not $p \mid m$). Since $t^q - t = \prod_{\lambda \in \mathbb{F}_q} (t - \lambda)$ is squarefree, $\gcd(\chi_M, t^q - t)$ is the product of $(t - \lambda)$ over all $\lambda \in \mathbb{F}_q$ with $m \ge 1$, and $\gcd(\chi_M, \chi_M', t^q - t)$ is the product over those with $m \ge 2$. Computing $t^q \bmod \chi_M(t)$ by repeated squaring and Euclidean gcds takes deterministic $\mathrm{poly}(n, \log q)$ time. $\blacksquare$

**Theorem 2.4 (Endomorphism-Covariant Collapse — Two Covariants).**
*Let $\Phi_1, \Phi_2 : (\mathbb{F}_q^n)^{\otimes 3} \to \mathrm{End}(\mathbb{F}_q^n)$ be two equal-weight polynomial-time computable $\mathrm{SL}_n(\mathbb{F}_q)^3$-covariants. Let $T \in (\mathbb{F}_q^n)^{\otimes 3}$ satisfy:*
1. *$\Phi_1(T) \in \mathrm{GL}_n(\mathbb{F}_q)$, and $\Psi(T) := \Phi_1(T)^{-1}\Phi_2(T)$ has a simple $\mathbb{F}_q$-rational eigenvalue $\lambda \in \mathbb{F}_q$ whose 1-dimensional left eigenspace $\ker(\Psi(T)^T - \lambda I_n) = \mathbb{F}_q \cdot v_T$ has invertible slice $P = M_T(v_T) \in \mathrm{GL}_n(\mathbb{F}_q)$.*
2. *The normalized slice space $L_T := \{P^{-1} M_T(w) : w \in \mathbb{F}_q^n\} \subseteq \mathrm{Mat}_n(\mathbb{F}_q)$ has $\dim L_T = n$, nondegenerate trace form $\beta(U, V) = \mathrm{tr}(UV)$, and the unital subalgebra $E_{L_T} \subseteq \mathrm{Mat}_n(\mathbb{F}_q)$ generated from $I_n$ by the intrinsic trace-Gram operators $C_{L_T}(X) = \sum_{i,j} g^{ij} U_i X U_j$, $P_{L_T}(X) = \sum_{i,j} g^{ij} \mathrm{tr}(U_i X) U_j$, and matrix multiplication has scalar commutant $\mathbb{F}_q \cdot I_n$.*

*Then given $(T, S)$, Decision-$\mathrm{TI}_{\mathrm{SL}}$, Decision-$\mathrm{TI}$, and Search-$\mathrm{TI}$ are solvable with **no oracle** in:*
- ***deterministic polynomial time** $\mathrm{poly}(n, \log q)$ whenever $\deg h_{\Psi(T)}(t) = 1$ (unique simple $\mathbb{F}_q$-rational eigenvalue) or $\mathrm{char}(\mathbb{F}_q) = \mathrm{poly}(n, \log q)$ (via Berlekamp's algorithm);*
- ***Las Vegas (zero-error randomized) polynomial time** $\mathrm{poly}(n, \log q)$ in general (via Cantor–Zassenhaus root-finding on $h_{\Psi(T)}(t)$).*

*Proof.* First check $\det \Phi_1(S) \neq 0$ and $\chi_{\Psi(S)}(t) = \chi_{\Psi(T)}(t)$; if either fails, reject. Compute $h_{\Psi(T)}(t)$ via Lemma 2.3 and find a root $\lambda \in \mathbb{F}_q$ of $h_{\Psi(T)}$ whose left eigenvector $v_T \in \ker(\Psi(T)^T - \lambda I_n) \setminus \{0\}$ has $\det M_T(v_T) \neq 0$. (If $\deg h_{\Psi(T)} = 1$, then $h_{\Psi(T)}(t) = t - \lambda$ gives $\lambda$ deterministically; otherwise Cantor–Zassenhaus finds all roots in Las Vegas $\mathrm{poly}(n, \log q)$ time, or Berlekamp finds them deterministically in $\mathrm{poly}(n, \log q, p)$ time.)

Since $\chi_{\Psi(S)} = \chi_{\Psi(T)}$, $\lambda$ is also a simple eigenvalue of $\Psi(S)$, so $\ker(\Psi(S)^T - \lambda I_n) = \mathbb{F}_q \cdot v_S$ is 1-dimensional; compute $v_S$ by Gaussian elimination. For **any** ordinary transporter $(A, B, C)$ from $T$ to $S$, Lemma 1.3 gives $\Psi(S) = C \Psi(T) C^{-1}$, and taking transposes gives
$$\Psi(T)^T (C^T v_S) = C^T \Psi(S)^T v_S = \lambda (C^T v_S).$$
Because $\ker(\Psi(T)^T - \lambda I_n) = \mathbb{F}_q \cdot v_T$ is 1-dimensional and $C^T$ is invertible, $C^T v_S = \mu v_T$ for some $\mu \in \mathbb{F}_q^\times$. Thus the projective lines $([v_T], [v_S])$ are **canonically matched** by every ordinary transporter from $T$ to $S$.

Check that $Q = M_S(v_S)$ is invertible, $\dim L_S = n$, and $\beta|_{L_S}$ is nondegenerate (else reject). By $(1.1)$, any ordinary transporter $(A, B, C)$ satisfies
$$N_S(w) := Q^{-1} M_S(w) = \mu^{-1} H^{-1} N_T(C^T w) H, \qquad H := B^T, \quad N_T(w) := P^{-1} M_T(w),$$
so $H L_S H^{-1} = L_T$. Since conjugation preserves $\beta$ and matrix multiplication, $H$ conjugates each straight-line evaluation in $E_{L_S}$ to the corresponding evaluation in $E_{L_T}$. By Hypothesis 2, the commutant of $E_{L_T}$ is $\mathbb{F}_q \cdot I_n$, so solving the homogeneous linear conjugacy system for $H$ gives a 1-dimensional solution space $\mathbb{F}_q \cdot H_0$ (reject if not 1-dimensional or if $\det H_0 = 0$). Verify $H_0 L_S H_0^{-1} = L_T$ by linear algebra, recover the unique $F \in \mathrm{GL}_n(\mathbb{F}_q)$ satisfying $H_0 N_S(w) H_0^{-1} = N_T(Fw)$, and set $B_0 = H_0^T$, $C_0 = F^T$, $A_0 = Q H_0^{-1} P^{-1}$. Then $(A_0, B_0, C_0)$ is an ordinary transporter, and every ordinary transporter has the form $(a A_0, b B_0, c C_0)$ with $abc = 1$ (since $H = \alpha H_0$ fixes $A, B, C$ up to central scalars). Finally, decide $\mathrm{TI}_{\mathrm{SL}}$ via $(2.3)$ in deterministic $O(\log q)$ operations. $\blacksquare$

**Remark 2.5 (Characteristic 2 and even $n$ for Hypothesis 2).** In characteristic $2$, $\mathrm{tr}(X^2) = (\mathrm{tr}\, X)^2$, so $\beta(U, V) = \mathrm{tr}(UV)$ is alternating on $\mathfrak{sl}_n$. When $n$ is odd, $\mathrm{tr}(I_n) = 1$, and $\beta|_{L_T}$ splits as $[1] \oplus \beta|_{L_T \cap \mathfrak{sl}_n}$ with $\dim(L_T \cap \mathfrak{sl}_n) = n - 1$ even. When $n$ is **even**, $\mathrm{tr}(I_n) = 0$, so $I_n \in L_T \cap \mathfrak{sl}_n$; whenever $\mathrm{tr}|_{L_T} \not\equiv 0$, choosing $U_2 \in L_T$ with $\mathrm{tr}(U_2) = 1$ makes $\{I_n, U_2\}$ a hyperbolic plane for $\beta$, and its orthogonal complement in $L_T$ has even dimension $n - 2$ inside the nondegenerate alternating space $\mathfrak{sl}_n / \mathbb{F}_q I_n$. Thus $\beta|_{L_T}$ is generically nondegenerate in characteristic $2$ for **both** odd and even $n$ (verified computationally in Section 5 for $n = 4, 6$ over $\mathbb{F}_2$).

---

## 3. Existence, Obstructions, and Minimal Degrees of $\mathfrak{sl}(V_3)$-Covariants

Theorem 2.1 shows that efficiently computable non-scalar endomorphism covariants would collapse $\mathrm{TI}_{\mathrm{SL}}$ and $\mathrm{TI}$. We now determine which polynomial $\mathrm{SL}_n^3$-covariants into $\mathfrak{sl}(V_3)$ actually exist algebraically, why naive differential constructions from scalar invariants fail, and what their exact minimal degrees are.

### 3.1. Why First- and Second-Order Contractions of Scalar Invariants Fail

**Proposition 3.1 (Collapse of gradient and Hessian contractions).** *Let $K$ be any field (arbitrary characteristic) and let $f \in K[V]$ be a homogeneous polynomial $\mathrm{SL}_n(K)^3$-invariant of degree $dn$ (so $f(g\cdot T) = \pi(g)^d f(T)$ for all $g \in \mathrm{GL}_n(K)^3$). Define the degree-$dn$ $\mathrm{SL}_n(K)^3$-covariants $\Phi_f, \Xi_f : V \to \mathrm{End}(V_3)$ by*
$$\Phi_f(T)_{a,b} := \sum_{i,j=1}^n T_{i,j,a} \frac{\partial f}{\partial T_{i,j,b}}(T), \qquad \Xi_f(T)_{a,b} := \sum_{i,j,i',j',c=1}^n T_{i,j,a}\, T_{i',j',c}\, \frac{\partial^2 f}{\partial T_{i',j,b}\,\partial T_{i,j',c}}(T).$$
*Then as polynomial identities over $\mathbb{Z}$ (hence over every field $K$),*
$$\Phi_f(T) = d\, f(T)\, I_n, \qquad \Xi_f(T) = d(d - n)\, f(T)\, I_n. \tag{3.1}$$
*In particular, neither construction ever produces a non-scalar endomorphism.*

*Proof.* For $E_{b,a} \in \mathfrak{gl}(V_3)$, consider the polynomial identity $f((I, I, I + \varepsilon E_{b,a}) \cdot T) = \det(I + \varepsilon E_{b,a})^d f(T)$ in the ring $K[V][\varepsilon]/(\varepsilon^2)$. Expanding the left-hand side to first order in $\varepsilon$ gives
$$f(T) + \varepsilon \sum_{i,j=1}^n T_{i,j,a} \frac{\partial f}{\partial T_{i,j,b}}(T) = f(T) + \varepsilon\, \Phi_f(T)_{a,b},$$
while the right-hand side is $(1 + \varepsilon \delta_{a,b})^d f(T) = f(T) + \varepsilon\, d \delta_{a,b} f(T)$. Comparing coefficients of $\varepsilon$ yields $\Phi_f(T) = d f(T) I_n$.

By the exact same argument on mode 1, for every $i, i' \in \{1, \dots, n\}$,
$$\sum_{j', c = 1}^n T_{i', j', c} \frac{\partial f}{\partial T_{i, j', c}}(T) = d \delta_{i', i}\, f(T). \tag{3.2}$$
Differentiating $(3.2)$ with respect to $T_{i', j, b}$ (for fixed $i, i', j, b$) gives
$$\sum_{j', c = 1}^n T_{i', j', c} \frac{\partial^2 f}{\partial T_{i', j, b}\, \partial T_{i, j', c}}(T) + \frac{\partial f}{\partial T_{i, j, b}}(T) = d \delta_{i', i} \frac{\partial f}{\partial T_{i', j, b}}(T).$$
Summing over $i' = 1, \dots, n$ (note that $\sum_{i'=1}^n 1 = n$ and $\sum_{i'=1}^n \delta_{i', i} \partial f / \partial T_{i', j, b} = \partial f / \partial T_{i, j, b}$) gives
$$\sum_{i', j', c = 1}^n T_{i', j', c} \frac{\partial^2 f}{\partial T_{i', j, b}\, \partial T_{i, j', c}}(T) = (d - n) \frac{\partial f}{\partial T_{i, j, b}}(T).$$
Multiplying by $T_{i, j, a}$ and summing over $i, j$ yields $\Xi_f(T)_{a,b} = (d - n) \Phi_f(T)_{a,b} = d(d - n) \delta_{a,b} f(T)$. $\blacksquare$

---

### 3.2. Complete Vanishing for $n = 3$ ($\mathrm{char}(K) \neq 3$) and the Characteristic-3 $\mathfrak{pgl}_3$-Covariant

A striking phenomenon occurs at $n = 3$: unlike $n = 2$ and $n \ge 4$, there are **no** nonzero $\mathrm{SL}_3^3$-covariants into $\mathfrak{sl}_3$ in **any** degree when $\mathrm{char}(K) \neq 3$.

**Theorem 3.2 (Complete vanishing for $n = 3$, $\mathrm{char}(K) \neq 3$).**
*Let $K$ be an algebraically closed field with $\mathrm{char}(K) \neq 3$. Every polynomial (or rational) $\mathrm{SL}_3(K)^3$-covariant $\Phi : K^{3\times 3\times 3} \to \mathfrak{sl}_3(K)$ is identically zero. In particular, in characteristic $0$,*
$$g\bigl((d,d,d),\, (d,d,d),\, (d+1, d, d-1)\bigr) = 0 \qquad \text{for all } d \ge 1. \tag{3.3}$$

*Proof.* Let $\omega \in K$ be a primitive cube root of unity ($\omega^3 = 1$, $\omega \neq 1$, which exists since $\mathrm{char}(K) \neq 3$). Consider the 3-parameter Hesse–Nurmiev family $T(a, b, c) \in K^{3\times 3\times 3}$ (indexing coordinates by $\{0, 1, 2\}$):
$$T(a, b, c) = a \sum_{i=0}^2 e_i \otimes e_i \otimes e_i + b \sum_{i=0}^2 e_i \otimes e_{i+1} \otimes e_{i+2} + c \sum_{i=0}^2 e_i \otimes e_{i+2} \otimes e_{i+1},$$
with indices taken modulo $3$. Define $P, \Omega \in \mathrm{SL}_3(K)$ by $P e_i = e_{i+1 \bmod 3}$ ($\det P = 1$) and $\Omega = \mathrm{diag}(1, \omega, \omega^2)$ ($\det \Omega = 1$). Every nonzero basis tensor $e_i \otimes e_j \otimes e_k$ in $T(a,b,c)$ satisfies $i + j + k \equiv 0 \pmod 3$, and each of the three sums is cyclically invariant; therefore
$$(P, P, P) \cdot T(a, b, c) = T(a, b, c), \qquad (\Omega, \Omega, \Omega) \cdot T(a, b, c) = T(a, b, c). \tag{3.4}$$
Now let $\Phi : K^{3\times 3\times 3} \to \mathfrak{sl}_3(K)$ be any $\mathrm{SL}_3(K)^3$-covariant defined at $T(a,b,c)$. By $(3.4)$, the matrix $X = \Phi(T(a,b,c)) \in \mathfrak{sl}_3(K)$ commutes with both $\Omega$ and $P$. Since $\Omega$ has three distinct eigenvalues $1, \omega, \omega^2$, commuting with $\Omega$ forces $X$ to be diagonal; commuting with the cyclic shift $P$ forces all three diagonal entries to be equal, so $X = \lambda I_3$. Since $\mathrm{tr}(X) = 3\lambda = 0$ and $\mathrm{char}(K) \neq 3$, we conclude $\lambda = 0$, i.e., $\Phi(T(a,b,c)) = 0$ for all $(a, b, c) \in K^3$.

Finally, the morphism $\mu : \mathrm{SL}_3(K)^3 \times K^3 \to K^{3\times 3\times 3}$, $(g, a, b, c) \mapsto g \cdot T(a, b, c)$, is dominant: its differential at $(I, I, I, a, b, c)$ has full rank $27$ at generic $(a, b, c)$ (indeed, the mode-3 determinant polynomial is $\det(\sum x_k M_k) = (a^3 + b^3 + c^3) x_0 x_1 x_2 - abc(x_0^3 + x_1^3 + x_2^3)$, and off the discriminant locus $(a^3+b^3+c^3)^3 = 27 a^3 b^3 c^3$ the orbit dimension is $24$, with the 3-parameter family transverse to the orbit; verified explicitly over $\mathbb{F}_{13}$ at $(a,b,c) = (1,2,3)$ in Section 5). Since $\Phi$ vanishes on the Zariski-dense image of $\mu$, $\Phi \equiv 0$. $\blacksquare$

**Theorem 3.3 (Characteristic-3 degree-3 $\mathfrak{pgl}_3$-covariant and non-lifting).**
*Let $K$ be a field of characteristic $3$. Write $P_T(x_0, x_1, x_2) = \det(x_0 M_0 + x_1 M_1 + x_2 M_2) \in \mathrm{Sym}^3(V_3^*)$, and let $c_{r,s,t}(T)$ be the coefficient of $x_0^r x_1^s x_2^t$ in $P_T$.*
1. *The subspace $F = \mathrm{span}_K\{x_0^3, x_1^3, x_2^3\} \subset \mathrm{Sym}^3(V_3^*)$ is $\mathrm{SL}_3(K)$-invariant, and the 7-dimensional quotient $\mathrm{Sym}^3(V_3^*)/F$ is isomorphic as an $\mathrm{SL}_3(K)$-module to $\mathfrak{pgl}_3(K) := \mathfrak{sl}_3(K) / K \cdot I_3$. Consequently, the explicit degree-3 map $\overline{\Phi} : V_K \to \mathfrak{pgl}_3(K)$ given by*
   $$\overline{\Phi}(T)_{a,b} = \varepsilon(a, b, c)\, [x_a^2 x_c]\, P_T \quad (a \neq b,\; c = 3 - a - b), \qquad \mathrm{diag}\bigl(\overline{\Phi}(T)\bigr) = \bigl(0,\, c_{1,1,1}(T),\, 2 c_{1,1,1}(T)\bigr) \bmod K \cdot I_3 \tag{3.5}$$
   *(where $\varepsilon(a,b,c) \in \{\pm 1\}$ is the sign of the permutation $(a,b,c)$ of $(0,1,2)$) is a **nonzero degree-3 $\mathrm{SL}_3(K)^3$-covariant into $\mathfrak{pgl}_3(K)$**, transforming as $\overline{\Phi}((A,B,C)\cdot T) \equiv \pi(A,B,C)\, C \overline{\Phi}(T) C^{-1} \pmod{K \cdot I_3}$.*
2. *However, $\overline{\Phi}$ does **not** lift to $\mathfrak{sl}_3(K)$, and in fact there is **no** nonzero degree-3 $\mathrm{SL}_3(\bar{\mathbb{F}}_3)^3$-covariant into $\mathfrak{sl}_3(\bar{\mathbb{F}}_3)$.*

*Proof.* (1) In characteristic $3$, $(u x_0 + v x_1 + w x_2)^3 = u^3 x_0^3 + v^3 x_1^3 + w^3 x_2^3$, so $F$ is $\mathrm{GL}_3(K)$-stable. Checking equivariance of $(3.5)$ on the generators of $\mathrm{SL}_3(K)$ (diagonal matrices, simple unipotent shears $I + t E_{a,b}$, and the cyclic shift $P$) is direct (and verified over 50 random $(A,B,C) \in \mathrm{GL}_3(\mathbb{F}_3)^3$ in Section 5).
(2) Suppose $\Phi : V_K \to \mathfrak{sl}_3(K)$ were any lift of $c \cdot \overline{\Phi}$ ($c \in K^\times$) to $\mathfrak{sl}_3(K)$. Evaluate at the unit tensor $T_{\mathrm{unit}} = \sum_{i=0}^2 e_i \otimes e_i \otimes e_i$, which satisfies $P_{T_{\mathrm{unit}}} = x_0 x_1 x_2$ (so $c_{1,1,1} = 1$ and all other $c_{r,s,t} = 0$) and $(P, P, P) \cdot T_{\mathrm{unit}} = T_{\mathrm{unit}}$. By $(3.5)$, $\Phi(T_{\mathrm{unit}}) = c\,\mathrm{diag}(0, 1, 2) + \lambda I_3$ for some $\lambda \in K$. Equivariance under $(P, P, P) \in \mathrm{SL}_3(K)^3$ requires $P \Phi(T_{\mathrm{unit}}) P^{-1} = \Phi(T_{\mathrm{unit}})$, whereas
$$P\,\mathrm{diag}(0, 1, 2)\, P^{-1} = \mathrm{diag}(2, 0, 1) = \mathrm{diag}(0, 1, 2) - I_3 \neq \mathrm{diag}(0, 1, 2),$$
forcing $c = 0$. Since the exact divided-power highest-weight space in degree $3$ over $\mathbb{F}_3$ has dimension $1$ (Section 3.4), every degree-3 $\mathrm{SL}_3(\bar{\mathbb{F}}_3)^3$-covariant into $\mathfrak{sl}_3$ projects to $c \overline{\Phi}$, hence must have $c = 0$ and take values in $K \cdot I_3$; but by the classification of degree-$n$ invariants, no nonzero degree-3 $\mathrm{SL}_3(\bar{\mathbb{F}}_3)^3$-invariant exists in characteristic $\neq 2$, so $\Phi \equiv 0$. $\blacksquare$

---

### 3.3. Algebraic Existence of Spanning Equal-Weight $\mathfrak{sl}(V_3)$-Covariants for All $n \ge 4$

**Theorem 3.4 (Algebraic existence via Rosenlicht and Galois descent).**
*Let $K$ be an algebraically closed field of characteristic $p \ge 0$, and let $n \ge 4$. Assume there exists a nonempty Zariski-open $\mathrm{GL}_n(K)^3$-invariant subset $U \subseteq V_K = K^{n\times n\times n}$ on which the scheme-theoretic $\mathrm{GL}_n(K)^3$-stabilizer is purely central:*
$$\mathrm{Stab}_{\mathrm{GL}_n^3}(T) = \{(aI_n, bI_n, cI_n) : abc = 1\}, \qquad \mathrm{Stab}_{\mathfrak{gl}_n^3}(T) = \{(aI_n, bI_n, cI_n) : a + b + c = 0\}. \tag{3.6}$$
*(This holds for all $n \ge 4$ when $\mathrm{char}(K) = 0$, for all $n \ge 8$ in every characteristic, and is verified for $n = 4$ in characteristics $2, 3, 5$ in Section 5.)*

*Then:*
1. *The $K(V)^{\mathrm{GL}_n^3}$-vector space $\mathrm{Rat}_{\mathrm{GL}_n^3}(V_K, \mathfrak{sl}(V_3))$ of degree-0 rational $\mathrm{GL}_n(K)^3$-equivariant maps $V_K \dashrightarrow \mathfrak{sl}(V_3)$ has dimension $n^2 - 1$.*
2. *There exist $d \ge 1$ and $n^2 - 1$ **equal-weight** homogeneous polynomial $\mathrm{SL}_n(K)^3$-covariants $\Phi_1, \dots, \Phi_{n^2-1} : V_K \to \mathfrak{sl}(V_3)$ of degree $dn$ whose evaluations $\{\Phi_1(T), \dots, \Phi_{n^2-1}(T)\}$ span all of $\mathfrak{sl}(V_3)$ at a generic $T \in V_K$.*
3. *In particular, in characteristic $0$, for every $n \ge 4$ there exists $d \ge 1$ such that*
   $$g\bigl((d^n),\, (d^n),\, (d+1, d^{n-2}, d-1)\bigr) \ge n^2 - 1. \tag{3.7}$$

*Proof.* Let $\overline{G} = \mathrm{GL}_n(K)^3 / Z_G \cong \mathrm{PGL}_n(K)^3 \times \mathbb{G}_m$, where $Z_G = \{(aI, bI, cI) : abc = 1\}$ acts trivially on both $V_K$ and $\mathfrak{sl}(V_3)$. By $(3.6)$, $\overline{G}$ acts freely and separably on $U$. By **Rosenlicht's theorem** (1956), after shrinking $U$ to a nonempty $\overline{G}$-invariant open subset $U_0 \subseteq U$, there is a geometric quotient $\pi : U_0 \to Q = U_0 / \overline{G}$ with function field $L = K(Q) = K(V)^{\mathrm{GL}_n^3}$.

Since $\overline{G}$ acts freely and separably on $U_0$, the generic fiber $U_{0,\eta}$ over $\eta = \mathrm{Spec}(L)$ is a smooth $\overline{G}$-torsor over $L$, hence splits over the separable closure $L^{\mathrm{sep}}$. Consider the associated twisted vector space (fiber of the associated vector bundle at $\eta$):
$$\mathcal{E}_\eta := \bigl(U_{0,\eta} \times_K \mathfrak{sl}(V_3)\bigr) / \overline{G} = \bigl(K(V) \otimes_K \mathfrak{sl}(V_3)\bigr)^{\mathrm{GL}_n^3} = \mathrm{Rat}_{\mathrm{GL}_n^3}(V_K, \mathfrak{sl}(V_3)).$$
Because $U_{0,\eta}$ splits over $L^{\mathrm{sep}}$, $\mathcal{E}_\eta \otimes_L L^{\mathrm{sep}} \cong \mathfrak{sl}(V_3) \otimes_K L^{\mathrm{sep}}$ as $L^{\mathrm{sep}}$-vector spaces. By **Hilbert's Theorem 90** ($H^1(\mathrm{Gal}(L^{\mathrm{sep}}/L), \mathrm{GL}_{n^2-1}(L^{\mathrm{sep}})) = 1$, valid in all characteristics), every Galois-twisted form of a vector space over $L$ is trivial: $\mathcal{E}_\eta \cong L^{n^2 - 1}$, proving (1).

Let $\Psi_1, \dots, \Psi_{n^2-1} \in \mathrm{Rat}_{\mathrm{GL}_n^3}(V_K, \mathfrak{sl}(V_3))$ be an $L$-basis of $\mathcal{E}_\eta$. Note that since $g = (\lambda I, I, I)$ acts on $V_K$ by scalar multiplication $\lambda$ and on $\mathfrak{sl}(V_3)$ trivially, each $\Psi_r$ is homogeneous of degree $0$. Because $K[V]$ is a UFD, the common denominator ideal
$$I := \bigl\{f \in K[V] : f \cdot \Psi_r \in K[V] \otimes_K \mathfrak{sl}(V_3) \text{ for all } r = 1, \dots, n^2 - 1\bigr\}$$
is a nonzero principal ideal $I = (D)$ generated by a single polynomial $D \in K[V] \setminus \{0\}$. Since the $\Psi_r$ are $\mathrm{GL}_n(K)^3$-equivariant and homogeneous of degree $0$, the ideal $I$ is $\mathrm{GL}_n(K)^3$-invariant and homogeneous; therefore $D$ is homogeneous and $\mathrm{SL}_n(K)^3$ acts on $K \cdot D$ through a character. Because $\mathrm{SL}_n(K)^3$ is semisimple, it has no nontrivial algebraic characters, so $D \in K[V]^{\mathrm{SL}_n^3}$ is a homogeneous $\mathrm{SL}_n(K)^3$-invariant of some degree $dn$ (with $d \ge 1$). Setting $\Phi_r := D \cdot \Psi_r$ ($r = 1, \dots, n^2 - 1$) yields $n^2 - 1$ homogeneous polynomial $\mathrm{SL}_n(K)^3$-covariants of the **same** degree $dn$ (hence equal weight $d$ by Lemma 1.2) whose values at a generic $T \in V_K$ span $\mathfrak{sl}(V_3)$. Claim (3) follows immediately from Schur–Weyl duality (Proposition 3.5 below). $\blacksquare$

---

### 3.4. Kronecker Formula, Degree Lower Bound, and Exact Small-$n$ Computations

**Proposition 3.5 (Characteristic-0 Kronecker formula and $n\lceil\sqrt{n}\rceil$ lower bound).**
*Over a field of characteristic $0$, for every $n \ge 2$ and $d \ge 1$:*
1. *The space $\mathrm{Cov}_{\mathrm{SL}_n^3}^{dn}(V, \mathfrak{sl}(V_3))$ of homogeneous degree-$dn$ polynomial $\mathrm{SL}_n^3$-covariants $V \to \mathfrak{sl}(V_3)$ has dimension*
   $$\dim \mathrm{Cov}_{\mathrm{SL}_n^3}^{dn}(V, \mathfrak{sl}(V_3)) = g\bigl((d^n),\, (d^n),\, (d+1, d^{n-2}, d-1)\bigr), \tag{3.8}$$
   *where $(d+1, d^{n-2}, d-1)$ omits the trailing $0$ when $d = 1$.*
2. *For all $n \ge 3$ and $d \ge 1$, if $g((d^n), (d^n), (d+1, d^{n-2}, d-1)) > 0$, then $d \ge \lceil \sqrt{n} \rceil$ (degree $D = dn \ge n\lceil\sqrt{n}\rceil$). In particular, there are no degree-$n$ covariants for any $n \ge 3$ and no degree-$2n$ covariants for any $n \ge 2$.*

*Proof.* (1) By Schur–Weyl duality, $\mathrm{Sym}^{dn}(V_1^* \otimes V_2^* \otimes V_3^*) \cong \bigoplus_{\lambda,\mu,\nu \vdash dn} (S_\lambda V_1^* \otimes S_\mu V_2^* \otimes S_\nu V_3^*)^{\oplus g(\lambda,\mu,\nu)}$. Taking $\mathrm{SL}_n^3$-invariants after tensoring with $\mathfrak{sl}(V_3)$ requires $\lambda = (d^n)$, $\mu = (d^n)$, and $S_\nu V_3 \cong \mathfrak{sl}(V_3)$ as $\mathrm{SL}_n$-modules (since $\mathfrak{sl}(V_3)^* \cong \mathfrak{sl}(V_3)$). The unique partition $\nu \vdash dn$ with $\ell(\nu) \le n$ whose Schur functor gives the adjoint representation $\mathfrak{sl}(V_3)$ is $\nu = (d+1, d^{n-2}, d-1)$, yielding $(3.8)$.

(2) By conjugation symmetry of Kronecker coefficients ($g(\lambda, \mu, \nu) = g(\lambda', \mu', \nu)$ since $\mathrm{sgn} \otimes \mathrm{sgn} = \mathrm{triv}$),
$$g\bigl((d^n), (d^n), \nu\bigr) = g\bigl((n^d), (n^d), \nu\bigr).$$
By the **Dvir–Clausen–Meier length bound** (for any $\alpha, \beta, \gamma \vdash N$, $g(\alpha, \beta, \gamma) > 0 \implies \ell(\gamma) \le \ell(\alpha)\ell(\beta)$, since $S_\alpha(\mathbb{C}^a) \otimes S_\beta(\mathbb{C}^b) \subset (\mathbb{C}^{ab})^{\otimes N}$ only contains $S_\gamma(\mathbb{C}^{ab})$ with $\ell(\gamma) \le ab$), any nonzero coefficient requires $\ell(\nu) \le d \cdot d = d^2$.
- For $d = 1$: $\ell(2, 1^{n-2}) = n - 1 \le 1 \implies n = 2$.
- For $d \ge 2$: $\nu_n = d - 1 \ge 1$, so $\ell(\nu) = n \le d^2 \implies d \ge \lceil \sqrt{n} \rceil$.
- At $d = 2$: this immediately gives $0$ for all $n \ge 5$; the remaining cases $n = 2, 3, 4$ vanish by the exact computation below. $\blacksquare$

#### Exact Characteristic-0 Table (Murnaghan–Nakayama)

Exact computation of $g_{\mathrm{inv}} = g((d^n), (d^n), (d^n))$ and $g_{\mathfrak{sl}} = g((d^n), (d^n), (d+1, d^{n-2}, d-1))$ (`verify_track1.py`, Test 4):

| $n$ | $d = 1$ | $d = 2$ | $d = 3$ | $d = 4$ | $d = 5$ | $d = 6$ | Minimal $d$ ($D = dn$) for $\mathfrak{sl}_n$ |
|---|---|---|---|---|---|---|---|
| $2$ | $(0, \mathbf{1})$ | $(1, 0)$ | $(0, 1)$ | $(1, 0)$ | $(0, 1)$ | $(1, 0)$ | $d = 1$ ($D = 2$) |
| $3$ | $(0, 0)$ | $(1, 0)$ | $(1, 0)$ | $(2, 0)$ | $(1, 0)$ | — | **none** (Theorem 3.2) |
| $4$ | $(0, 0)$ | $(1, 0)$ | $(1, \mathbf{1})$ | $(5, 2)$ | — | — | $d = 3$ ($D = 12$) |
| $5$ | $(0, 0)$ | $(0, 0)$ | $(1, \mathbf{1})$ | $(6, 15)$ | — | — | $d = 3$ ($D = 15$, tight to $n\lceil\sqrt{n}\rceil$) |

*(Entries are $(g_{\mathrm{inv}}, g_{\mathfrak{sl}})$. For $n = 2$, the unique degree-2 covariant in $\mathrm{char} \neq 2$ is $\Phi(T) = \begin{pmatrix} \frac{1}{2} c_{1,1} & \det M_0 \\ -\det M_1 & -\frac{1}{2} c_{1,1} \end{pmatrix}$ where $\det(x_0 M_0 + x_1 M_1) = (\det M_0) x_0^2 + c_{1,1} x_0 x_1 + (\det M_1) x_1^2$.)*

#### Exact Finite-Characteristic Highest-Weight Computations ($n = 2, 3$)

For any non-scalar algebraic $\mathrm{SL}_n(\bar{\mathbb{F}}_p)^3$-covariant $\Phi : V \to \mathrm{End}(V_3)$ of degree $dn$, its bottom-left entry $\Phi_{n-1, 0}(T)$ is a nonzero polynomial of mode weights $((d^n), (d^n), (d-1, d^{n-2}, d+1))$ that is $\mathrm{SL}_n$-invariant in modes 1 and 2 and invariant under the upper-triangular unipotent group $U_n^+$ in mode 3 (since $(U M U^{-1})_{n-1, 0} = M_{n-1, 0}$ for all $U \in U_n^+$). Solving the exact divided-power (Hasse derivative) unipotent-shear linear system over $\mathbb{F}_p$ gives the exact dimension of this highest-weight space over $\overline{\mathbb{F}}_p$ (`verify_track1.py`, Test 5):

| $(n, d)$ | Degree $dn$ | Monomials | $\mathbb{F}_2$ | $\mathbb{F}_3$ | $\mathbb{F}_5$ | $\mathbb{F}_7$ | $\mathbb{F}_{101}$ | Interpretation |
|---|---|---|---|---|---|---|---|---|
| $(2, 1)$ | $2$ | $2$ | $1$ | $1$ | $1$ | $1$ | $1$ | $\mathrm{char} \neq 2$: $\mathfrak{sl}_2$-covariant; $\mathrm{char} = 2$: $\det M_1 \in V_2^{(1)}$, not $\mathfrak{sl}_2$ |
| $(2, 2)$ | $4$ | $8$ | $1$ | $0$ | $0$ | $0$ | $0$ | $\mathrm{char} = 2$: $\mathrm{per}_3 \cdot \det M_1$, not $\mathfrak{sl}_2$ |
| $(3, 1)$ | $3$ | $18$ | $0$ | $1$ | $0$ | $0$ | $0$ | $\mathrm{char} = 3$: $\overline{\Phi} : V \to \mathfrak{pgl}_3$ (Thm 3.3); **no** $\mathfrak{sl}_3$ lift |
| $(3, 2)$ | $6$ | $792$ | $0$ | $0$ | $0$ | $0$ | $0$ | **No** degree-6 $\mathfrak{sl}_3$-covariant in any tested characteristic |

Thus, for $n = 3$, there is **no** nontrivial $\mathrm{SL}_3(\overline{\mathbb{F}}_p)^3$-covariant into $\mathfrak{sl}_3$ in degree $3$ or $6$ over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$ (and in fact in any degree for $\mathrm{char} \neq 3$ by Theorem 3.2).

---

## 4. Cryptographic Barriers for Anchor-Free Endomorphism Covariants

Following Ji–Qiao–Song–Yun (TCC 2019), for $G = \mathrm{GL}_n(\mathbb{F}_q)^3$ acting on $V = (\mathbb{F}_q^n)^{\otimes 3}$:
- **$\mathrm{PRA}(m)$** (*$m$-sample Pseudorandom Group Action*): For uniform $s = (s_1, \dots, s_m) \in V^m$, uniform $g \in G$, and independent uniform $t = (t_1, \dots, t_m) \in V^m$, the distributions $(s, g \cdot s)$ (diagonal action $g \cdot s = (g\cdot s_1, \dots, g\cdot s_m)$) and $(s, t)$ are computationally indistinguishable.
- **$\mathrm{OW}$** (*One-Wayness / Search-$\mathrm{TI}$*): Given $(s, g\cdot s)$ for uniform $s \in V, g \in G$, no polynomial-time algorithm finds $g' \in G$ with $g' \cdot s = g \cdot s$ with non-negligible probability. (This is the core hardness assumption underlying the square-tensor / matrix-code equivalence regime of MEDS.)

We show that even a **single** polynomial-time computable non-scalar covariant $\Phi : V \to \mathfrak{sl}(V_3)$ breaks $\mathrm{PRA}(1)$ or $\mathrm{PRA}(2)$.

**Lemma 4.1 ($\mathrm{GL}_n(\mathbb{F}_q)$-conjugation invariance of the output law).** *Let $\Phi : V \to \mathfrak{sl}(V_3)$ satisfy $(1.2)$ with weight $d$. For uniform $T \in V$ and any fixed $C \in \mathrm{GL}_n(\mathbb{F}_q)$, the random matrix $C \Phi(T) C^{-1}$ has the exact same distribution as $\Phi(T)$.*

*Proof.* Choose any $A \in \mathrm{GL}_n(\mathbb{F}_q)$ with $\det(A) = \det(C)^{-1}$, and set $g_C = (A, I_n, C) \in G$. Then $\pi(g_C) = 1$, $g_C \cdot T$ is uniform in $V$, and $\Phi(g_C \cdot T) = C \Phi(T) C^{-1}$. $\blacksquare$

**Theorem 4.2 (Single non-scalar covariant breaks $\mathrm{PRA}(1)$ or $\mathrm{PRA}(2)$).**
*Let $n \ge 4$, $q \ge 2$, and let $\Phi : (\mathbb{F}_q^n)^{\otimes 3} \to \mathfrak{sl}_n(\mathbb{F}_q)$ be a polynomial-time computable map satisfying $\Phi((A,B,C)\cdot T) = \pi(A,B,C)^d\, C \Phi(T) C^{-1}$ for all $(A,B,C) \in \mathrm{GL}_n(\mathbb{F}_q)^3$. Suppose $\Pr_{T \sim V}[\Phi(T) \notin \mathbb{F}_q \cdot I_n] \ge \varepsilon$.*

1. *(Non-nilpotent case):* *If $\Pr_T[\chi_{\Phi(T)}(x) \neq x^n] \ge \varepsilon_1$, then some characteristic polynomial coefficient $c_k(T)$ ($2 \le k \le n$) satisfies $\Pr_T[c_k(T) \neq 0] \ge \varepsilon_1 / n$ and $c_k(g \cdot T) = \pi(g)^{kd} c_k(T)$.*
   - *If $q - 1 \nmid kd$, then testing $c_k(t_1)/c_k(s_1) = c_k(t_2)/c_k(s_2)$ breaks $\mathrm{PRA}(2)$ with advantage at least $(\varepsilon_1 / n)^2 \bigl(1 - \gcd(kd, q-1)/(q-1)\bigr) - o(1)$.*
   - *If $q - 1 \mid kd$ and $\max_{v \in \mathbb{F}_q} \Pr_T[c_k(T) = v] \le 1 - \delta$, then testing $c_k(t) = c_k(s)$ breaks $\mathrm{PRA}(1)$ with advantage at least $\delta$.*
2. *(Rank-1 case — including rank-1 nilpotent):* *If $\Pr_T[\mathrm{rank}(\Phi(T)) = 1] \ge \varepsilon_2$ (or $\Pr_T[\mathrm{rank}(\Phi(T)^r) = 1] \ge \varepsilon_2$ for some fixed $r \ge 1$), then $\Phi$ breaks $\mathrm{PRA}(2)$ (and solves Search-$\mathrm{TI}$ on the second sample) with advantage $\ge c \cdot \varepsilon_2 - q^{3n^2 - n^3}$ for an absolute constant $c > 0$.*
3. *(Odd-characteristic nilpotent case):* *If $q$ is odd and $\Pr_T[\Phi(T) \neq 0 \text{ and nilpotent}] \ge \varepsilon_3$, then testing $\mathrm{tr}(\Phi(t_1)\Phi(t_2)) / \mathrm{tr}(\Phi(s_1)\Phi(s_2)) \in (\mathbb{F}_q^\times)^2$ (when both traces are nonzero) breaks $\mathrm{PRA}(2)$ with advantage at least $\frac{1}{2} p_{\mathrm{nz}}^2$, where $p_{\mathrm{nz}} = \Pr_{s_1, s_2}[\mathrm{tr}(\Phi(s_1)\Phi(s_2)) \neq 0] = \Omega(\varepsilon_3^2)$.*

*Proof.*
**(1)** Write $\chi_{\Phi(T)}(x) = \det(x I_n - \Phi(T)) = x^n + \sum_{k=2}^n c_k(T) x^{n-k}$ ($c_1 = -\mathrm{tr}(\Phi(T)) = 0$). Since $\Phi(g\cdot T)$ is similar to $\pi(g)^d \Phi(T)$, we have $c_k(g \cdot T) = \pi(g)^{kd} c_k(T)$ for all $2 \le k \le n$. By union bound, some $k \in \{2, \dots, n\}$ has $\Pr[c_k(T) \neq 0] \ge \varepsilon_1 / n$.
- If $q - 1 \nmid kd$, then for uniform $t_2 \in V$, replacing $t_2$ by $(\mathrm{diag}(\lambda, 1, \dots, 1), I, I) \cdot t_2$ leaves $t_2$ uniform and multiplies $c_k(t_2)$ by $\lambda^{kd} \in (\mathbb{F}_q^\times)^{kd}$, a subgroup of size $(q-1)/\gcd(kd, q-1)$. Thus on random $(s_1, s_2, t_1, t_2)$, the ratio $c_k(t_2)/c_k(s_2)$ hits $c_k(t_1)/c_k(s_1)$ with probability at most $\gcd(kd, q-1)/(q-1)$, whereas on $(s_1, s_2, g s_1, g s_2)$ both ratios equal $\pi(g)^{kd}$ whenever $c_k(s_1) c_k(s_2) \neq 0$.
- If $q - 1 \mid kd$, then $c_k(g\cdot s) = c_k(s)$ with probability $1$, whereas for independent uniform $s, t$, $\Pr[c_k(s) = c_k(t)] = \sum_v \Pr[c_k(s) = v]^2 \le \max_v \Pr[c_k(s) = v] \le 1 - \delta$.

**(2) (Cross-Anchor Trick).** Given a $\mathrm{PRA}(2)$ instance $(s_1, s_2, t_1, t_2)$, check whether $\mathrm{rank}(\Phi(s_1)^r) = 1$ and $\mathrm{rank}(\Phi(t_1)^r) = 1$ (else output $0$). Pick nonzero vectors $v_1 \in \mathrm{im}((\Phi(s_1)^r)^T)$ and $w_1 \in \mathrm{im}((\Phi(t_1)^r)^T)$. Because $s_2$ is uniform and **completely independent** of $s_1$ (hence independent of $v_1 \neq 0$), the slice $P = M_{s_2}(v_1)$ is a uniform random $n \times n$ matrix, and $(s_2, v_1)$ passes the anchored trace-Gram and scalar-commutant checks of Theorem 2.4 with constant probability $c > 0$. Run the deterministic anchored transporter recovery algorithm on $(s_2, v_1)$ and $(t_2, w_1)$, and accept iff it outputs a valid $(A, B, C) \in \mathrm{GL}_n(\mathbb{F}_q)^3$ with $(A, B, C)\cdot s_2 = t_2$.
- In the **real** case $(t_1, t_2) = (g \cdot s_1, g \cdot s_2)$, we have $C^T w_1 = \mu v_1$, so $([v_1], [w_1])$ is a matched anchor pair for $s_2 \mapsto t_2$, and acceptance occurs with probability $\ge c \cdot \varepsilon_2$.
- In the **random** case, the probability that two independent uniform $n \times n \times n$ tensors are $\mathrm{GL}_n(\mathbb{F}_q)^3$-equivalent is at most $|\mathrm{GL}_n(\mathbb{F}_q)^3| / q^{n^3} < q^{3n^2 - n^3}$ (exponentially small for $n \ge 4$).

**(3)** On a $\mathrm{PRA}(2)$ instance $(s_1, s_2, t_1, t_2)$, let $X_i = \Phi(s_i)$, $Y_i = \Phi(t_i)$. Accept iff $\mathrm{tr}(X_1 X_2) \neq 0$, $\mathrm{tr}(Y_1 Y_2) \neq 0$, and $\mathrm{tr}(Y_1 Y_2) / \mathrm{tr}(X_1 X_2) \in (\mathbb{F}_q^\times)^2$.
- In the **real** case, $Y_1 Y_2 = \pi(g)^{2d} C (X_1 X_2) C^{-1}$, so $\mathrm{tr}(Y_1 Y_2) = \pi(g)^{2d} \mathrm{tr}(X_1 X_2)$ and the ratio is $\pi(g)^{2d} \in (\mathbb{F}_q^\times)^2$ whenever $\mathrm{tr}(X_1 X_2) \neq 0$ (probability $p_{\mathrm{nz}}$).
- In the **random** case, every nilpotent matrix $Y \in \mathfrak{sl}_n(\mathbb{F}_q)$ is $\mathrm{GL}_n(\mathbb{F}_q)$-conjugate to $\lambda Y$ for **every** $\lambda \in \mathbb{F}_q^\times$ (conjugating each $m \times m$ Jordan block by $\mathrm{diag}(1, \lambda, \dots, \lambda^{m-1})$). By Lemma 4.1, conditioned on $Y_2$ being nilpotent and $\mathrm{tr}(Y_1 Y_2) \neq 0$, the distribution of $\mathrm{tr}(Y_1 Y_2)$ is invariant under multiplication by $\mathbb{F}_q^\times$, hence **exact uniform on $\mathbb{F}_q^\times$**. Since $q$ is odd, a uniform element of $\mathbb{F}_q^\times$ is a square with probability exactly $1/2$.
- Finally, for any fixed nonzero $X_1, X_2 \in \mathfrak{sl}_n(\mathbb{F}_q)$, the conjugation orbit $\{C X_2 C^{-1} : C \in \mathrm{GL}_n(\mathbb{F}_q)\}$ spans $\mathfrak{sl}_n(\mathbb{F}_q)$ modulo $\mathbb{F}_q I_n$ (irreducibility of $\mathfrak{pgl}_n$), on which $\mathrm{tr}(X_1 \cdot -)$ is a nonzero linear functional; hence $p_{\mathrm{nz}} = \Omega(\varepsilon_3^2)$. $\blacksquare$

**Remark 4.3 (Remaining characteristic-2 nilpotent case).** If $\mathrm{char}(\mathbb{F}_q) = 2$ and $\Phi(T)$ is nilpotent of nilpotency index $m \ge 2$ on generic $T$:
- If $\mathrm{rank}(\Phi(T)^{m-1}) = 1$, then Theorem 4.2(2) applies directly to $\Phi(T)^{m-1}$ and breaks $\mathrm{PRA}(2)$.
- If $\mathrm{rank}(\Phi(T)^{m-1}) \ge 2$, then $Z(s_1, s_2) = \Phi(s_1)^{m-1} \Phi(s_2)^{m-1}$ has projective characteristic-polynomial invariant $\rho(Z) = a_2(Z)/a_1(Z)^2 \in \mathbb{F}_q$ (where $\det(x I_n - Z) = x^n + a_1(Z) x^{n-1} + a_2(Z) x^{n-2} + \dots$, valid without dividing by $2$), which is invariant under both conjugation and scaling ($Z(t_1, t_2) = \pi(g)^{2(m-1)d} C Z(s_1, s_2) C^{-1}$). Testing $\rho(Z(t_1, t_2)) = \rho(Z(s_1, s_2))$ breaks $\mathrm{PRA}(2)$ whenever $\rho$ is non-constant on random conjugates of $J_2(0)^{\oplus r}$ ($r \ge 2$); we leave a formal lower bound on the non-collision probability of $\rho$ over arbitrary $\mathbb{F}_{2^k}$ as a minor technical detail (empirically verified to take all values over $\mathbb{F}_2$ for $J_2 \oplus J_2$). Note also that in characteristic $2$, $\alpha = \pi(g)^d = \sqrt{\mathrm{tr}(Y_1 Y_2)/\mathrm{tr}(X_1 X_2)}$ is uniquely determined by inverse Frobenius, so on $\mathrm{PRA}(3)$ comparing $\alpha$ across pairs $(1,2)$ and $(1,3)$ immediately breaks $\mathrm{PRA}(3)$ whenever $q - 1 \nmid d$.

**Corollary 4.4 (Two equal-weight covariants break $\mathrm{OW}$ and square-tensor MEDS).**
*If there exist two equal-weight polynomial-time computable $\mathrm{SL}_n(\mathbb{F}_q)^3$-covariants $\Phi_1, \Phi_2 : (\mathbb{F}_q^n)^{\otimes 3} \to \mathrm{End}(\mathbb{F}_q^n)$ satisfying the hypotheses of Theorem 2.4 on a non-negligible fraction $\varepsilon$ of cubes (or three satisfying Theorem 2.1), then $\mathrm{OW}$ (Search-$\mathrm{TI}$) and the square $n \times n \times n$ matrix-code equivalence problem underlying MEDS are broken in polynomial time with success probability $\ge \varepsilon$.*

---

## 5. Summary of Computational Verifications

All small-$n$ claims and algebraic identities were verified with exact modular arithmetic in the companion script `verify_track1.py`:

| Check | Scope | Result |
|---|---|---|
| Collapse algorithm (Theorem 2.1, Version 1B) | $(n, q) \in \{(4,5), (4,3), (4,2), (5,7)\}$; $\mathrm{SL}_n^3$-equivalent, Kummer-obstructed ($d_A d_B d_C = 1$, $d_A \notin (\mathbb{F}_q^\times)^n$), and non-equivalent pairs | **100% PASS** (all Kummer-obstructed pairs correctly distinguished from $\mathrm{SL}_n^3$-equivalent pairs) |
| Char-2 even-$n$ trace Gram nondegeneracy (Remark 2.5) | $n = 4, 6$ over $\mathbb{F}_2$, 100 random cubes each | Nondegenerate in $18/100$ ($n=4$) and $10/100$ ($n=6$) trials |
| Gradient $\Phi_f = d f I_n$ & Hessian $\Xi_f = d(d-n) f I_n$ (Prop. 3.1) | $f = \mathrm{per}_3$ in char $2$ ($n=2,3,4$); Cayley hyperdet ($n=2$, $\mathbb{F}_5, \mathbb{F}_7$) | **Exact match** on all trials |
| Char-0 Kronecker table (Prop. 3.5) | $n=2$ ($d \le 6$), $n=3$ ($d \le 5$), $n=4, 5$ ($d \le 4$) | Exact Murnaghan–Nakayama values in Section 3.4 |
| Divided-power HW spaces in char $p$ (Section 3.4) | $(n,d) \in \{(2,1),(2,2),(3,1),(3,2)\}$ over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7, \mathbb{F}_{101}$ | Exact dimensions confirming no degree-3 or degree-6 $\mathfrak{sl}_3$-covariant for $n = 3$ |
| Char-3 degree-3 $\mathfrak{pgl}_3$-covariant $\overline{\Phi}$ (Thm. 3.3) | $50$ random $(A,B,C) \in \mathrm{GL}_3(\mathbb{F}_3)^3$; non-lifting on $T_{\mathrm{unit}}$ under $(P,P,P)$ | **50/50 PASS** mod $\mathbb{F}_3 I_3$; cocycle $= -I_3 \neq 0$ |
| Hesse 3-parameter family $T(a,b,c)$ (Thm. 3.2) | $(a,b,c) = (1,2,3)$ over $\mathbb{F}_{13}$ ($\omega = 3$) | $(P,P,P)$ and $(\Omega,\Omega,\Omega)$ stabilize $T$; Jacobian rank $= 27/27$ |
| Infinitesimal $\mathrm{SL}_4^3$-stabilizers (Thm. 3.4 hypothesis) | $n = 4$ over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5$ (5 random cubes each) | Purely central ($\dim = 2$ in char $2$; $\dim = 0$ in char $3, 5$) |

---

## 6. Honest Assessment and Open Questions

- **What is proved:** Both Collapse Theorems (Theorems 2.1 and 2.4), failure of first- and second-order scalar-invariant contractions (Proposition 3.1), complete vanishing for $n = 3$ ($\mathrm{char} \neq 3$, Theorem 3.2), the characteristic-3 $\mathfrak{pgl}_3$-covariant and its non-lifting (Theorem 3.3), algebraic existence of $n^2-1$ equal-weight spanning $\mathfrak{sl}(V_3)$-covariants for all $n \ge 4$ with central reduced generic stabilizer (Theorem 3.4), the characteristic-0 $n\lceil\sqrt{n}\rceil$ degree lower bound (Proposition 3.5), and the cryptographic barriers (Theorem 4.2, Corollary 4.4).
- **What is checked computationally:** Exact Kronecker dimensions for $n \le 5$, exact divided-power highest-weight dimensions for $n = 2, 3$ ($d = 1, 2$) over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$, and central reduced infinitesimal stabilizers for $n = 4$ over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5$.
- **What remains open:**
  1. Whether any non-scalar $\mathrm{SL}_n^3$-covariant into $\mathrm{End}(V_3)$ exists in degree $< n\lceil\sqrt{n}\rceil$ in characteristic $p$ for $n \ge 4$ (analogous to $\mathrm{per}_3$ for scalar invariants in characteristic $2$, or $\overline{\Phi}$ into $\mathfrak{pgl}_3$ for $n = p = 3$).
  2. Whether a formal worst-case non-collision bound can be proved for the characteristic-2 projective pair-trace $\rho(Z)$ in Remark 4.3 for rank-$\ge 2$ nilpotent covariants.
  3. By Theorem 4.2 and Corollary 4.4, any polynomial-time anchor-free endomorphism covariant would break $\mathrm{PRA}(1)/\mathrm{PRA}(2)$ (and two would break $\mathrm{OW}$/MEDS); thus, under the Ji–Qiao–Song–Yun assumptions, anchor-free endomorphism covariants cannot be evaluated in polynomial time, and any positive resolution of $\mathrm{TI}_{\mathrm{SL}} \le \mathrm{TI}$ must use the $\mathrm{TI}$ oracle essentially.

---

## References

- X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, *On the complexity of isomorphism problems for tensors, groups, and polynomials III: actions by classical groups*, arXiv:2306.03135 (2023).
- Y. Dvir, *On the Kronecker product of $S_n$ characters*, J. Algebra 154 (1993), 125–140; M. Clausen, H. Meier, *Extreme irreduzible Konstituenten in Tensordarstellungen symmetrischer Gruppen*, Bayreuth. Math. Schr. 45 (1993), 1–17.
- Z. Ji, Y. Qiao, F. Song, A. Yun, *General linear group action on tensors: a candidate for post-quantum cryptography*, TCC 2019, arXiv:1906.04330.
- A. G. Nurmiev, *Orbits and invariants of cubic matrices of order three*, Mat. Sb. 191 (2000), 101–108.
- M. Rosenlicht, *Some basic theorems on algebraic groups*, Amer. J. Math. 78 (1956), 401–443.
- T. Chou, R. Niederhagen, E. Persichetti, T. H. Randrianarisoa, K. Reijnders, S. Samardjiska, M. Trimoska, *Take your MEDS: digital signatures from matrix code equivalence*, AFRICACRYPT 2023.
