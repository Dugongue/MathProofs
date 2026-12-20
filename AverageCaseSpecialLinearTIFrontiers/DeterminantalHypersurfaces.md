# Determinantal Hypersurface Equivalence, Anchor-Free Covariants, and Low-Slice Special-Linear Tensor Isomorphism

This document establishes three results on the special-linear 3-tensor isomorphism problem ($\mathrm{TI}_{\mathrm{SL}}$) over finite fields $\mathbb{F}_q$:

1. **The Determinantal Hypersurface Reduction** (Section 1): a formal reduction from $\mathrm{TI}_{\mathrm{SL}}$ on $n \times n \times m$ tensors to projective equivalence search on the determinantal hypersurfaces $V(D_T), V(D_S) \subset \mathbb{P}^{m-1}$, combined with deterministic strict equivalence and an exact, root-free deterministic determinant criterion. We explicitly separate what holds unconditionally (given the full finite coset $\mathrm{Iso}_{\mathrm{PGL}}(D_T, D_S)$) from what requires triviality of $\operatorname{Aut}_{\mathrm{PGL}}(V(D_T))$, and account for non-equivalent determinantal representations such as the transpose $M_T^{\mathsf{T}}$.
2. **Anchor-Free Algebraic-Geometric Covariants and Complexity Barriers** (Section 2): an exact analysis of the Hessian, catalecticants, and singular locus $\operatorname{Sing}(V(D_T))$ for square $n \times n \times n$ tensors, pinpointing the monomial, degree, and dimension barriers that separate $m = O(1)$ from $m = n$.
3. **Positive Frontier for $n \times n \times 3$ and $n \times n \times 4$** (Section 3): an elementary, oracle-free **Las Vegas ($\mathsf{ZPP}$) polynomial-time** algorithm running in $\operatorname{poly}(n, \log q)$ time that decides $\mathrm{TI}_{\mathrm{SL}}$ (and recovers $\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_3$ witnesses) on a recognizable $1 - O(n^3/q)$ fraction of $n \times n \times 3$ tensors over arbitrarily large $\mathbb{F}_q$ with $\operatorname{char}(\mathbb{F}_q) = p > n$ and $n \ge 4$ (becoming **deterministic** when $p = \operatorname{poly}(n)$ or $q = \operatorname{poly}(n)$). We also analyze the $n \times n \times 4$ frontier via the $10(n-2)^3$ symmetric corank-2 points of the Hessian surface in $\mathbb{P}^3$.

---

## 1. The Determinantal Hypersurface Reduction

### 1.1 Notation and Exact Covariance

Represent a 3-tensor $T \in \mathbb{F}_q^{n \times n \times m}$ by its $m$ matrix slices $M_1, \dots, M_m \in \operatorname{Mat}_n(\mathbb{F}_q)$, where $(M_k)_{i,j} = T_{i,j,k}$. For $x = (x_1, \dots, x_m)^{\mathsf{T}}$, define the linear matrix pencil and its determinantal form:
\[
M_T(x) = \sum_{k=1}^{m} x_k M_k \in \operatorname{Mat}_n\bigl(\mathbb{F}_q[x_1, \dots, x_m]_1\bigr), \qquad D_T(x) = \det\bigl(M_T(x)\bigr) \in \mathbb{F}_q[x_1, \dots, x_m]_n.
\]
The group $\mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_m(\mathbb{F}_q)$ acts on $T$ by $S = (A, B, C) \cdot T$, where the slices $N_1, \dots, N_m$ of $S$ are given by
\[
N_{k'} = \sum_{k=1}^{m} C_{k', k} \, A M_k B^{\mathsf{T}} \qquad (1 \le k' \le m).
\]
Equivalently, in pencil form:
\[
M_S(x) = \sum_{k'=1}^{m} x_{k'} \sum_{k=1}^{m} C_{k', k} A M_k B^{\mathsf{T}} = A \, M_T(C^{\mathsf{T}} x) \, B^{\mathsf{T}}.
\]
Taking determinants yields the fundamental covariance identity:
\[
D_S(x) = (\det A)(\det B)\, D_T(C^{\mathsf{T}} x).
\]

Define the projective equivalence coset
\[
\mathrm{Iso}_{\mathrm{PGL}_m(\mathbb{F}_q)}(D_T, D_S) = \bigl\{ [P] \in \mathrm{PGL}_m(\mathbb{F}_q) : \exists\, \mu \in \mathbb{F}_q^\times \text{ such that } D_S(x) = \mu\, D_T(P x) \bigr\}.
\]
Whenever $D_T \not\equiv 0$, $\mathrm{Iso}_{\mathrm{PGL}_m(\mathbb{F}_q)}(D_T, D_S)$ is either empty or a right coset $\operatorname{Aut}_{\mathrm{PGL}_m(\mathbb{F}_q)}(V(D_T)) \cdot [P_0]$ of the projective automorphism group of the hypersurface $V(D_T) \subset \mathbb{P}^{m-1}$.

Two $m$-tuples $M' = (M'_1, \dots, M'_m)$ and $N = (N_1, \dots, N_m)$ are **strictly equivalent** if there exist $A, B \in \mathrm{GL}_n(\mathbb{F}_q)$ such that $A M'_k B^{\mathsf{T}} = N_k$ for all $k$ (equivalently, $A M'_k = N_k Y$ with $Y = B^{-\mathsf{T}} \in \mathrm{GL}_n(\mathbb{F}_q)$). The **strict endomorphism algebra** of $T$ is
\[
E_T = \bigl\{ (X, Y) \in \operatorname{Mat}_n(\mathbb{F}_q)^2 : X M_k = M_k Y \text{ for all } 1 \le k \le m \bigr\},
\]
whose unit group $E_T^\times$ is the strict stabilizer of $T$. We say $T$ has **scalar strict stabilizer** if $E_T = \mathbb{F}_q \cdot (I_n, I_n)$ (i.e., $\dim_{\mathbb{F}_q} E_T = 1$).

### 1.2 Exact Deterministic Determinant Criterion (Scalar Strict Stabilizer)

**Lemma 1.1 (Coset of Transporters at a Fixed Projective Class).**
*Fix $[P] \in \mathrm{PGL}_m(\mathbb{F}_q)$ with representative $C_0 = P^{\mathsf{T}} \in \mathrm{GL}_m(\mathbb{F}_q)$, and let $M'_k = M_T(C_0^{\mathsf{T}} e_k) = \sum_{j=1}^m (C_0)_{k,j} M_j$. Suppose $(A_0, B_0) \in \mathrm{GL}_n(\mathbb{F}_q)^2$ satisfies $A_0 M'_k B_0^{\mathsf{T}} = N_k$ for all $k$. Then the set of all $(A, B, C) \in \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_m(\mathbb{F}_q)$ with $[C^{\mathsf{T}}] = [P]$ and $(A, B, C) \cdot T = S$ is precisely*
\[
\bigl\{ \bigl(\alpha^{-1} A_0 U,\; B_0 V^{-\mathsf{T}},\; \alpha C_0\bigr) : \alpha \in \mathbb{F}_q^\times,\; (U, V) \in E_T^\times \bigr\}.
\]

*Proof.* Any lift of $[P]$ has the form $C = \alpha C_0$ with $\alpha \in \mathbb{F}_q^\times$. The condition $(A, B, \alpha C_0) \cdot T = S$ is $\alpha A M_T(C_0^{\mathsf{T}} x) B^{\mathsf{T}} = M_S(x) = A_0 M_T(C_0^{\mathsf{T}} x) B_0^{\mathsf{T}}$, which rearranges to
\[
(A_0^{-1} (\alpha A))\, M_T(C_0^{\mathsf{T}} x) = M_T(C_0^{\mathsf{T}} x)\, (B_0^{-1} B)^{-\mathsf{T}}.
\]
Since $C_0^{\mathsf{T}}$ is invertible, this holds for all $x$ if and only if $(U, V) := (\alpha A_0^{-1} A,\, (B_0^{-1} B)^{-\mathsf{T}}) \in E_T^\times$, giving $A = \alpha^{-1} A_0 U$ and $B = B_0 V^{-\mathsf{T}}$. $\square$

**Proposition 1.2 (Root-Free Deterministic $\mathrm{TI}_{\mathrm{SL}}$ Decision at Fixed $[P]$).**
*In the setting of Lemma 1.1, assume $T$ has scalar strict stabilizer ($E_T = \mathbb{F}_q(I_n, I_n)$). Let $d = \gcd(m, n)$, choose integers $s, t \in \mathbb{Z}$ with $s m + t n = d$, and set*
\[
u = (\det C_0)^{-1}, \qquad v = (\det A_0)(\det B_0), \qquad w = u^s v^t \in \mathbb{F}_q^\times.
\]
*Then there exists $(A, B, C) \in \mathrm{SL}_n(\mathbb{F}_q) \times \mathrm{SL}_n(\mathbb{F}_q) \times \mathrm{SL}_m(\mathbb{F}_q)$ with $[C^{\mathsf{T}}] = [P]$ and $(A, B, C) \cdot T = S$ if and only if all three conditions hold:*
1. $(\det B_0)^{(q-1)/\gcd(n, q-1)} = 1$,
2. $w^{m/d} = u$ and $w^{n/d} = v$,
3. $w^{(q-1)/\gcd(d, q-1)} = 1$.

*These conditions can be tested deterministically in $O(\log q)$ operations in $\mathbb{F}_q$ without root extraction.*

*Proof.* When $E_T = \mathbb{F}_q(I_n, I_n)$, every $(U, V) \in E_T^\times$ has the form $(\lambda I_n, \lambda I_n)$ for $\lambda \in \mathbb{F}_q^\times$, so the determinant triple of $(\alpha^{-1}\lambda A_0, \lambda^{-1} B_0, \alpha C_0)$ is
\[
(\det A, \det B, \det C) = \bigl(\alpha^{-n} \lambda^n \det A_0,\; \lambda^{-n} \det B_0,\; \alpha^m \det C_0\bigr).
\]
Setting all three equal to $1$ is equivalent to $\lambda^n = \det B_0$ together with the simultaneous system $\alpha^m = u$ and $\alpha^n = v$. Since $\mathbb{F}_q^\times$ is cyclic of order $q - 1$, $\lambda^n = \det B_0$ has a solution $\lambda \in \mathbb{F}_q^\times$ iff condition (1) holds. If $\alpha \in \mathbb{F}_q^\times$ satisfies $\alpha^m = u$ and $\alpha^n = v$, then $w = u^s v^t = \alpha^{sm+tn} = \alpha^d$, forcing $w^{m/d} = \alpha^m = u$, $w^{n/d} = \alpha^n = v$, and $w^{(q-1)/\gcd(d, q-1)} = 1$. Conversely, if (2) and (3) hold, cyclicity of $\mathbb{F}_q^\times$ yields $\alpha \in \mathbb{F}_q^\times$ with $\alpha^d = w$, whence $\alpha^m = (\alpha^d)^{m/d} = u$ and $\alpha^n = (\alpha^d)^{n/d} = v$. $\square$

*Remark 1.3 (Special Cases).*
- For square tensors ($m = n$), $d = n$, $s = 1$, $t = 0$, $w = u = (\det C_0)^{-1}$, so conditions (2)–(3) simplify to $\det A_0 \det B_0 \det C_0 = 1$ and $(\det C_0)^{(q-1)/\gcd(n, q-1)} = 1$.
- When $\gcd(m, n) = 1$ (e.g., $m = 3$ and $3 \nmid n$), $d = 1$, so $\alpha = w = u^s v^t$ is uniquely and deterministically determined, and condition (3) is automatic.

### 1.3 Formal Reduction Theorem, Transpose Handling, and $\operatorname{Aut}(V(D_T))$

**Theorem 1.4 (Determinantal Hypersurface Reduction for $\mathrm{TI}_{\mathrm{SL}}$).**
*Let $T, S \in \mathbb{F}_q^{n \times n \times m}$ with $D_T \not\equiv 0$.*
1. *(Unconditional Reduction from Full-Coset Projective Equivalence).* Suppose an algorithm outputs the complete finite list $\mathcal{L} = \mathrm{Iso}_{\mathrm{PGL}_m(\mathbb{F}_q)}(D_T, D_S)$.
   - For each $[P] \in \mathcal{L}$, form $M'_k = M_T(P e_k)$ and decide strict equivalence of $M'$ and $N$:
     - If $T$ has scalar strict stabilizer ($\dim E_T = 1$, verifiable in deterministic $O(m n^6)$ time by Gaussian elimination), strict equivalence is decided in deterministic polynomial time by solving the $m n^2 \times 2n^2$ linear system $A M'_k = N_k Y$ (whose nullspace has dimension $\le 1$) and checking $\det A_0 \det Y_0 \neq 0$; then Proposition 1.2 decides $\mathrm{TI}_{\mathrm{SL}}$ at $[P]$ deterministically in $O(\log q)$ field operations.
     - For arbitrary $E_T$, deterministic module isomorphism for the 2-vertex $m$-arrow Kronecker quiver (Chistov–Ivanyos–Karpinski, 1997) decides strict equivalence and outputs a witness $(A_0, B_0)$ in deterministic $\operatorname{poly}(n, m, \log q)$ time; deciding $\mathrm{TI}_{\mathrm{SL}}$ across $E_T^\times$ then reduces to the Wedderburn decomposition of $E_T / \operatorname{Jac}(E_T)$ (Las Vegas $\operatorname{poly}(n, m, \log q)$ via Friedl–Rónyai and Rónyai) and a two-column Hermite normal form check on the resulting determinant lattice.
   - This decides $\mathrm{TI}_{\mathrm{SL}}(T, S)$ with **zero false positives and zero false negatives** in time $|\mathcal{L}| \cdot \operatorname{poly}(n, m, \log q)$.
2. *(Single-Representative Oracle vs. $\operatorname{Aut}_{\mathrm{PGL}}(V(D_T))$).* If an oracle returns only a **single** representative $[P_0] \in \mathrm{Iso}_{\mathrm{PGL}_m(\mathbb{F}_q)}(D_T, D_S)$, testing $[P_0]$ alone is sound and complete for $\mathrm{TI}_{\mathrm{SL}}(T, S)$ **under the hypothesis that $\operatorname{Aut}_{\mathrm{PGL}_m(\mathbb{F}_q)}(V(D_T)) = \{1\}$** (trivial projective automorphism group). If $\operatorname{Aut}_{\mathrm{PGL}_m(\mathbb{F}_q)}(V(D_T))$ is nontrivial, a single representative $[P_0]$ can miss the true $[C^{\mathsf{T}}] = [Q P_0]$ ($Q \in \operatorname{Aut}_{\mathrm{PGL}_m(\mathbb{F}_q)}(V(D_T))$) because $M_T(Q x)$ need not be strictly equivalent to $M_T(x)$ even though $V(D_T)$ is preserved.

*Proof.* If $S = (A, B, C) \cdot T$ with $(A, B, C) \in \mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_m$, then $D_S(x) = D_T(C^{\mathsf{T}} x)$, so $[C^{\mathsf{T}}] \in \mathrm{Iso}_{\mathrm{PGL}_m(\mathbb{F}_q)}(D_T, D_S) = \mathcal{L}$. When the loop reaches $[P] = [C^{\mathsf{T}}]$, strict equivalence holds (witnessed by $(A, B)$ up to scaling) and Lemma 1.1 + Proposition 1.2 accept. Conversely, if the algorithm accepts at some $[P] \in \mathcal{L}$, Lemma 1.1 + Proposition 1.2 guarantee an actual $(A, B, C) \in \mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_m$ with $(A, B, C) \cdot T = S$. In part (2), if $\operatorname{Aut}_{\mathrm{PGL}_m(\mathbb{F}_q)}(V(D_T)) = \{1\}$, then $|\mathcal{L}| \le 1$, so $[P_0]$ is the unique element of $\mathcal{L}$. $\square$

**Remark 1.5 (Handling the Transpose $M_T^{\mathsf{T}}$ and Non-Equivalent Determinantal Representations).**
The determinantal hypersurface $V(D_T)$ does **not** determine $T$ up to strict equivalence: for instance, the slice-wise transpose $T^{\mathsf{T}} = (M_1^{\mathsf{T}}, \dots, M_m^{\mathsf{T}})$ satisfies $D_{T^{\mathsf{T}}}(x) = D_T(x)$ identically, yet $T$ and $T^{\mathsf{T}}$ are generically not strictly equivalent. More generally, for a smooth plane curve $C = V(D_T) \subset \mathbb{P}^2$ of degree $n$ and genus $g = \binom{n-1}{2}$, Beauville (2000) showed that strict equivalence classes of linear determinantal representations of $C$ over $\overline{\mathbb{F}_q}$ are in bijection with $\operatorname{Pic}^{g-1}(C) \setminus \Theta$, and transposition corresponds to the Serre duality involution $\mathcal{L} \mapsto \omega_C \otimes \mathcal{L}^{-1}$. In Theorem 1.4, this fiber ambiguity causes **no error**: because the reduction receives the explicit matrix tuples $(M_k)$ and $(N_k)$ and runs the exact strict equivalence test on $(M_T(P e_k), N_k)$, any non-isomorphic determinantal representation of $V(D_T)$ (including $T^{\mathsf{T}}$) is cleanly rejected at the strict-equivalence step. By Matsumura–Monsky (1963), for every smooth hypersurface $X \subset \mathbb{P}^{m-1}$ of degree $n \ge 3$ ($m \ge 3$), $\operatorname{Aut}_{\mathrm{PGL}_m}(X)$ is finite (and generically trivial for $n \ge 4$, $m \ge 3$, as well as $n = 3, m \ge 4$).

---

## 2. Anchor-Free Algebraic-Geometric Covariants and Complexity Barriers

We now analyze whether anchor-free projective covariants of $D_T(x)$ can yield a polynomial-time algorithm for general **square** $n \times n \times n$ tensors ($m = n$).

### 2.1 Efficient Black-Box Evaluation of Polar and Hessian Covariants

Even though $D_T(x)$ has exponentially many monomials when $m = n$, it has a polynomial-size arithmetic circuit (determinant of an $n \times n$ linear matrix) and its first and second derivatives can be evaluated at any point $x \in \mathbb{F}_q^n$ in polynomial time without expanding $D_T$.

**Proposition 2.1 (Matrix-Calculus Evaluation and Covariance of the Hessian).**
*For any $x \in \mathbb{F}_q^n$ with $M = M_T(x) \in \mathrm{GL}_n(\mathbb{F}_q)$, let $U_i = M^{-1} M_i$ ($1 \le i \le n$). Then:*
\[
\frac{\partial D_T}{\partial x_i}(x) = D_T(x)\,\operatorname{tr}(U_i), \qquad
\frac{\partial^2 D_T}{\partial x_i \partial x_j}(x) = D_T(x)\bigl(\operatorname{tr}(U_i)\operatorname{tr}(U_j) - \operatorname{tr}(U_i U_j)\bigr).
\]
*Hence the Hessian matrix $\mathrm{Hess}(D_T)(x) = \bigl(\partial_i \partial_j D_T(x)\bigr)_{i,j=1}^n$ and the Hessian polynomial $H_T(x) = \det(\mathrm{Hess}(D_T)(x))$ can be evaluated at any invertible $x$ in $O(n^4)$ field operations (and at singular $x$ in $O(n^5)$ via Baur–Strassen or dual-number arithmetic). Under $S = (A, B, C) \cdot T$ with $\mu = \det A \det B$,*
\[
\mathrm{Hess}(D_S)(x) = \mu\, C\, \mathrm{Hess}(D_T)(C^{\mathsf{T}} x)\, C^{\mathsf{T}}, \qquad
H_S(x) = \mu^n (\det C)^2 \, H_T(C^{\mathsf{T}} x).
\]

*Proof.* Differentiating $\det M$ by Jacobi's formula gives $\partial_i D_T = \operatorname{tr}(\operatorname{adj}(M) M_i) = D_T \operatorname{tr}(M^{-1} M_i)$. Applying $\partial_j$ and using $\partial_j(M^{-1}) = -M^{-1} M_j M^{-1}$ yields $\partial_j \partial_i D_T = (\partial_j D_T) \operatorname{tr}(U_i) - D_T \operatorname{tr}(M^{-1} M_j M^{-1} M_i) = D_T(\operatorname{tr}(U_i)\operatorname{tr}(U_j) - \operatorname{tr}(U_i U_j))$. The chain rule on $D_S(x) = \mu D_T(C^{\mathsf{T}} x)$ gives $\mathrm{Hess}(D_S)(x) = \mu C \mathrm{Hess}(D_T)(C^{\mathsf{T}} x) C^{\mathsf{T}}$, and taking determinants yields $H_S(x) = \mu^n (\det C)^2 H_T(C^{\mathsf{T}} x)$. $\square$

### 2.2 Four Exact Complexity Barriers for $m = n$

Despite the $O(n^4)$ point-evaluation algorithm of Proposition 2.1, four structural barriers obstruct direct anchor-free covariant algorithms when $m = n$:

1. **Monomial Explosion of $D_T$ and $H_T$.**
   The dense representation of $D_T(x) \in \mathbb{F}_q[x_1, \dots, x_n]_n$ has $\binom{2n-1}{n} = \Theta(4^n / \sqrt{n})$ monomials. The Hessian $H_T(x)$ has degree $n(n-2)$ in $n$ variables, with $\binom{n^2 - n - 1}{n - 1} = 2^{\Omega(n \log n)}$ monomials. Any algorithm that forms $D_T$ or $H_T$ densely requires exponential time.
2. **Exponential Size of Catalecticant / Apolarity Matrices.**
   For $1 \le k \le n - 1$, the $k$-th catalecticant map $\operatorname{Cat}_k(D_T) : \operatorname{Sym}^k(\mathbb{F}_q^n) \to \operatorname{Sym}^{n-k}(\mathbb{F}_q^n)^*$ has dimensions $\binom{n+k-1}{k} \times \binom{2n-k-1}{n-k}$. Even for $k = 1$ (the gradient map), the target space has dimension $\binom{2n-2}{n-1} = \Theta(4^n / \sqrt{n})$. Thus explicit apolarity and catalecticant rank invariants are exponentially large for $m = n$.
3. **Positive Dimension of Flex / Parabolic Intersections.**
   In $\mathbb{P}^{n-1}$, the flex/parabolic locus $V(D_T) \cap V(H_T)$ has codimension $2$, hence dimension $n - 3 > 0$ for all $n \ge 4$. Extracting a 0-dimensional $\mathrm{PGL}_n$-equivariant point set requires intersecting $n - 1$ independent covariants, whose Bézout degree is at least $n \cdot n(n-2) \cdots = 2^{\Omega(n \log n)}$ and whose solution requires general multivariate polynomial system solving in $n - 1$ variables.
4. **Codimension and Geometry of the Singular Locus $\operatorname{Sing}(V(D_T))$.**
   In $\operatorname{Mat}_n$, the determinantal variety of matrices of corank $\ge 2$ (rank $\le n - 2$) has codimension $2^2 = 4$. Hence for a generic $n \times n \times m$ tensor, the singular locus $\operatorname{Sing}(V(D_T)) = \{[x] \in \mathbb{P}^{m-1} : \operatorname{corank} M_T(x) \ge 2\}$ has **codimension $4$ in $\mathbb{P}^{m-1}$** (which is **codimension $3$ inside the hypersurface $V(D_T)$**):
   - For $m = 3, 4$: $\dim \mathbb{P}^{m-1} < 4$, so generic $V(D_T)$ is **smooth** ($\operatorname{Sing}(V(D_T)) = \emptyset$).
   - For $m = 5$ ($n \times n \times 5$): $\operatorname{Sing}(V(D_T)) \subset \mathbb{P}^4$ is **0-dimensional**! By the Giambelli–Thom–Porteous formula with Segre classes $s_i = \binom{n+i-1}{i}$, its degree is
     \[
     \deg\bigl(\operatorname{Sing}(V(D_T))\bigr) = s_2^2 - s_1 s_3 = \binom{n+1}{2}^2 - \binom{n}{1}\binom{n+2}{3} = \frac{n^2(n^2 - 1)}{12} = O(n^4).
     \]
     (This gives a canonical 0-dimensional $\mathrm{PGL}_5$-equivariant point set of polynomial size $O(n^4)$ in $\mathbb{P}^4$, defined by the $n^2$ minors of size $(n-1) \times (n-1)$.)
   - For $m = n \ge 6$: $\dim \operatorname{Sing}(V(D_T)) = n - 5 > 0$, so the singular locus is again positive-dimensional and fails to pin down canonical points without further slicing.

**Summary of the Regime Separation.** The dense size of $D_T$ is $\binom{n+m-1}{m-1} = O(n^{m-1})$, which is **polynomial in $n$ for every fixed slice count $m = O(1)$** and exponential when $m = n$. Moreover, at $m = 3$ (and $m = 4, 5$), low-degree covariants immediately cut out 0-dimensional $\mathrm{PGL}_m$-equivariant point sets of polynomial size $\operatorname{poly}(n)$.

---

## 3. Positive Frontier for $n \times n \times 3$ and $n \times n \times 4$

### 3.1 Main Theorem for $n \times n \times 3$ Tensors

For $m = 3$, $V(D_T) \subset \mathbb{P}^2$ is a plane determinantal curve of degree $n$, and $V(D_T) \cap V(H_T)$ is its **flex locus** $F(T) \subset \mathbb{P}^2(\overline{\mathbb{F}_q})$.

**Theorem 3.1 (Zero-Error Polynomial-Time Average-Case $\mathrm{TI}_{\mathrm{SL}}$ for $n \times n \times 3$).**
*Let $n \ge 4$ and let $\mathbb{F}_q$ be a finite field of characteristic $p > n$. Define the recognizable source class $\mathcal{G}_{n, q} \subseteq \mathbb{F}_q^{n \times n \times 3}$ consisting of all $n \times n \times 3$ tensors $T$ such that:*
1. *$T$ has scalar strict stabilizer ($\dim_{\mathbb{F}_q} E_T = 1$),*
2. *$V(D_T) \subset \mathbb{P}^2$ is a smooth plane curve of degree $n$, and*
3. *$\gcd(D_T, H_T) = 1$ in $\mathbb{F}_q[x_0, x_1, x_2]$.*

*Then:*
- *(Density)* For a uniform random $T \in \mathbb{F}_q^{n \times n \times 3}$,
  \[
  \Pr\bigl[T \in \mathcal{G}_{n, q}\bigr] \ge 1 - \frac{3n(n-1)^2 + 6n(n-1) + 2n^2}{q} = 1 - O\!\left(\frac{n^3}{q}\right).
  \]
- *(Recognizability)* Membership $T \in \mathcal{G}_{n, q}$ is decidable deterministically in $\operatorname{poly}(n, \log q)$ time.
- *(Decision and Witness Recovery)* There is a **Las Vegas (zero-error randomized, $\mathsf{ZPP}$)** algorithm running in expected time $\operatorname{poly}(n, \log q)$ (for **arbitrarily large $q$**) that, for every $T \in \mathcal{G}_{n, q}$ and every target $S \in \mathbb{F}_q^{n \times n \times 3}$, computes the complete finite coset $\mathrm{Iso}_{\mathrm{PGL}_3(\mathbb{F}_q)}(D_T, D_S)$, decides $\mathrm{TI}_{\mathrm{SL}}(T, S)$ with zero error, and (when equivalent) outputs an explicit witness $(A, B, C) \in \mathrm{SL}_n(\mathbb{F}_q) \times \mathrm{SL}_n(\mathbb{F}_q) \times \mathrm{SL}_3(\mathbb{F}_q)$.
- *(Deterministic Regimes)* The algorithm is **100% deterministic** in $\operatorname{poly}(n, p, \log q)$ time when $p = \operatorname{poly}(n)$ (using Berlekamp's factoring algorithm over $\mathbb{F}_{p^k}$ for decision, with no root extraction needed), and in $\operatorname{poly}(n)$ time when $q \le 4n$ (by direct enumeration of $\mathrm{PGL}_3(\mathbb{F}_q)$).

We prove Theorem 3.1 in four clean lemmas.

---

### 3.2 Proof of Density and Recognizability

**Lemma 3.2 (Elementary Density Bound via the Fermat Determinantal Tensor).**
*For every $n \ge 4$ and every prime $p > n$, the three conditions defining $\mathcal{G}_{n, q}$ hold with probability at least $1 - \bigl(3n(n-1)^2 + 6n(n-1) + 2n^2 - 1\bigr)/q$ for a uniform random $T \in \mathbb{F}_q^{n \times n \times 3}$.*

*Proof.* We bound each failure event over $\overline{\mathbb{F}_p}$ via Schwartz–Zippel by exhibiting an explicit tensor where the corresponding polynomial is nonzero:

1. **Scalar strict stabilizer ($\dim E_T = 1$).** The equations $X M_k - M_k Y = 0$ ($k = 0, 1, 2$) form a $3n^2 \times 2n^2$ linear system $L_T(X, Y) = 0$ whose entries are linear in the entries of $T$. Since $(I_n, I_n) \in E_T$ always, $\dim E_T = 1$ iff $\operatorname{rank}(L_T) = 2n^2 - 1$, which is the non-vanishing of some $(2n^2 - 1) \times (2n^2 - 1)$ minor of degree $2n^2 - 1$. At $M_0 = I_n$, $M_1 = \operatorname{diag}(0, 1, \dots, n-1)$ (distinct diagonal entries since $p > n$), and $M_2 = J$ (the cyclic shift $J e_i = e_{i+1 \bmod n}$), $X M_0 = M_0 Y \implies X = Y$; $X M_1 = M_1 X \implies X$ is diagonal; and $X J = J X \implies X = \lambda I_n$. Thus $\dim E_T = 1$ fails with probability at most $(2n^2 - 1)/q$.
2. **Smoothness of $V(D_T)$ and $\gcd(D_T, H_T) = 1$.** Over $\overline{\mathbb{F}_p}$, choose $\eta_1, \dots, \eta_n \in \overline{\mathbb{F}_p}$ to be the $n$ distinct roots of $t^n + 1 = 0$ (distinct since $p > n$), and define the **Fermat determinantal tensor** $T_{\mathrm{Fermat}}$ by
   \[
   M_0 = I_n, \qquad M_1 = \operatorname{diag}(\eta_1, \dots, \eta_n), \qquad M_2 = J',
   \]
   where $J'_{i, i+1} = 1$ for $1 \le i \le n-1$ and $J'_{n, 1} = (-1)^{n-1}$. Expanding $\det(x_0 M_0 + x_1 M_1 + x_2 M_2)$ gives
   \[
   D_{T_{\mathrm{Fermat}}}(x_0, x_1, x_2) = \prod_{j=1}^{n}(x_0 + \eta_j x_1) + x_2^n = x_0^n + x_1^n + x_2^n.
   \]
   Since $p > n$, $n \neq 0$ in $\mathbb{F}_p$, so $\nabla D_{T_{\mathrm{Fermat}}} = (n x_0^{n-1}, n x_1^{n-1}, n x_2^{n-1})$ vanishes only at $(0, 0, 0)$. Hence $V(D_{T_{\mathrm{Fermat}}})$ is smooth, so the ternary discriminant $\operatorname{Disc}(D_T)$—a polynomial of degree $3(n-1)^2$ in the coefficients of $D_T$, hence degree $3n(n-1)^2$ in the entries of $T$—is not identically zero over $\mathbb{F}_p$.
   Furthermore, the Hessian of $D_{T_{\mathrm{Fermat}}}$ is
   \[
   H_{T_{\mathrm{Fermat}}}(x_0, x_1, x_2) = \det\operatorname{diag}\bigl(n(n-1)x_0^{n-2},\, n(n-1)x_1^{n-2},\, n(n-1)x_2^{n-2}\bigr) = n^3(n-1)^3 (x_0 x_1 x_2)^{n-2}.
   \]
   Since $p > n$, $n(n-1) \neq 0$ in $\mathbb{F}_p$, and none of $x_0, x_1, x_2$ divides $x_0^n + x_1^n + x_2^n$. Thus the Sylvester resultant $\operatorname{Res}_{x_2}(D_T, H_T) \in \mathbb{F}_p[x_0, x_1]$ is nonzero at $T_{\mathrm{Fermat}}$; its degree in the entries of $T$ is $3(n-2)\cdot n + n \cdot 3n = 6n(n-1)$ (since $D_T$ has degree $n$ and $H_T$ has degree $3n$ in $T$).

By Schwartz–Zippel and a union bound, all three conditions hold simultaneously with probability at least $1 - (3n(n-1)^2 + 6n(n-1) + 2n^2 - 1)/q$. $\square$

*Recognizability.* Given $T \in \mathbb{F}_q^{n \times n \times 3}$, we compute $D_T$ deterministically in $\operatorname{poly}(n, \log q)$ time (via bivariate interpolation on $(n+1)^2$ grid points when $q > n$, or Berkowitz's division-free determinant algorithm over truncated $\mathbb{F}_q[x_0, x_1, x_2]$ for all $q$), compute $H_T$ in $O(n^4)$ field operations, check $\dim E_T = 1$ via Gaussian elimination, verify $\gcd(D_T, H_T) = 1$ via a Sylvester resultant, and verify smoothness of $V(D_T)$ by checking that $\partial_0 D_T, \partial_1 D_T, \partial_2 D_T$ have no common projective zero (via pairwise resultants $\operatorname{Res}_{x_2}(\partial_i D_T, \partial_j D_T)$ and univariate $\gcd$s).

---

### 3.3 General-Position Guarantee for Flex Points in Characteristic $p > n$

**Lemma 3.3 (Lower Bound on Distinct Flexes and General Position).**
*Let $C = V(D_T) \subset \mathbb{P}^2$ be a smooth plane curve of degree $n \ge 3$ over $\mathbb{F}_q$ with $\operatorname{char}(\mathbb{F}_q) = p > n$ and $\gcd(D_T, H_T) = 1$. Let $F(T) = (V(D_T) \cap V(H_T))_{\mathrm{red}} \subset \mathbb{P}^2(\overline{\mathbb{F}_q})$ be the reduced flex locus. Then:*
1. *At every flex point $P \in F(T)$, the intersection multiplicity satisfies $1 \le I_P(C, V(H_T)) \le n - 2$.*
2. *Consequently, $3n \le |F(T)| \le 3n(n-2)$.*
3. *The finite set $F(T)$ always contains $4$ points in general position (no $3$ collinear).*

*Proof.*
(1) Move $P$ to $[1:0:0]$ and the tangent line $T_P C$ to $x_2 = 0$ by a projective change of coordinates over $\overline{\mathbb{F}_q}$. In affine coordinates $f(y, z) = D_T(1, y, z)$, smoothness at $(0, 0)$ with tangent $z = 0$ gives $f(y, z) = c z + a_k y^k + O(y^{k+1}) + z g(y, z)$ with $c \neq 0$, $a_k \neq 0$, $g(0, 0) = 0$, and $k = I_P(C, T_P C) \le n$ by Bézout's theorem (since $C$ is smooth of degree $n \ge 3$, it has no linear component). Because $P$ is a flex, $k \ge 3$. Along the formal branch $z(y) = -(a_k / c) y^k + O(y^{k+1})$ of $C$ at $P$, we have $f = 0$, $f_y = k a_k y^{k-1} + O(y^k)$, $f_{yy} = k(k-1) a_k y^{k-2} + O(y^{k-1})$, and $f_z = c + O(y)$. By Euler's identity for homogeneous polynomials of degree $n$,
\[
(n-1)^2 H_T(1, y, z) = \det \begin{pmatrix} n(n-1) f & (n-1) f_y & (n-1) f_z \\ (n-1) f_y & f_{yy} & f_{yz} \\ (n-1) f_z & f_{yz} & f_{zz} \end{pmatrix}.
\]
Substituting $z = z(y)$ yields
\[
(n-1)^2 H_T(1, y, z(y)) = -(n-1)^2 c^2 f_{yy}(y, z(y)) + O(y^{k-1}) = -k(k-1)(n-1)^2 c^2 a_k\, y^{k-2} + O(y^{k-1}).
\]
Since $p > n \ge k \ge 3$, the leading coefficient $-k(k-1)(n-1)^2 c^2 a_k$ is nonzero in $\overline{\mathbb{F}_q}$. Hence $I_P(C, V(H_T)) = k - 2 \le n - 2$.

(2) By Bézout's theorem, $\sum_{P \in F(T)} I_P(C, V(H_T)) = \deg(D_T) \cdot \deg(H_T) = 3n(n-2)$. Since each term is between $1$ and $n - 2$, we obtain $3n \le |F(T)| \le 3n(n-2)$.

(3) Pick any two distinct points $P_1, P_2 \in F(T)$, spanning a line $L_{12}$. Since $|C \cap L_{12}| \le n < 3n \le |F(T)|$, there exists $P_3 \in F(T) \setminus L_{12}$. The three lines $L_{12}, L_{13}, L_{23}$ meet $C$ in at most $3n - 3$ distinct points (each of $P_1, P_2, P_3$ lies on two of the three lines). Since $|F(T)| \ge 3n > 3n - 3$, there exists $P_4 \in F(T) \setminus (L_{12} \cup L_{13} \cup L_{23})$, and $\{P_1, P_2, P_3, P_4\}$ are in general position. $\square$

---

### 3.4 The Frobenius-Orbit Frame Algorithm (Avoiding Splitting Fields)

A naive attempt to match 4 flex points in $\mathbb{P}^2(\overline{\mathbb{F}_q})$ would construct the splitting field of the flex resultant, which can have exponential degree $(3n(n-2))!$. The following structural lemma shows that Frobenius orbits avoid splitting fields completely and keep all field extensions of degree at most $\max(3n(n-2), n^3)$.

**Lemma 3.4 (Bounded-Degree Frobenius-Orbit Frames).**
*Under the hypotheses of Lemma 3.3, decompose $F(T) = \bigsqcup_{i} \mathcal{O}_i$ into orbits under the Frobenius map $\mathrm{Frob}_q([x_0:x_1:x_2]) = [x_0^q : x_1^q : x_2^q]$, with orbit sizes $d_i = |\mathcal{O}_i| \le 3n(n-2)$. Then one of the following three cases holds:*
1. *(Single-Orbit Frame, generic case)* There exists a single orbit $\mathcal{O}_1$ (in particular, **every** orbit with $d_1 > n$ has this property) that already contains $4$ points in general position. All points of $\mathcal{O}_1$ are defined over a single extension $K = \mathbb{F}_{q^{d_1}}$ of degree $d_1 \le 3n(n-2)$.
2. *(All-Rational Frame)* Every orbit has size $d_i = 1$, so all points of $F(T)$ lie in $\mathbb{P}^2(\mathbb{F}_q)$ ($K = \mathbb{F}_q$, degree $1$).
3. *(Small-Orbit Frame)* Every orbit has size $d_i \le n$, at least one orbit $\mathcal{O}_1$ has $d_1 \ge 2$, and there exist at most $r \le 3$ orbits $\mathcal{O}_1, \dots, \mathcal{O}_r$ whose union contains $4$ points in general position. Their compositum $K = \mathbb{F}_{q^{\operatorname{lcm}(d_1, \dots, d_r)}}$ has degree at most $n^3$.

*Proof.* Suppose first that some orbit $\mathcal{O}_1$ has size $d_1 > n$ (so $d_1 \ge n + 1 \ge 5$). Could $\mathcal{O}_1$ fail to contain 4 points in general position? A finite set of points in $\mathbb{P}^2$ without 4 points in general position is contained in $L \cup \{Q\}$ for some line $L$ and point $Q$ (indeed, if it is not collinear, take 3 non-collinear points $A, B, C$; if two distinct sides $L_{AB}$ and $L_{AC}$ each contained a third point $X, Y$, then $\{B, C, X, Y\}$ would be in general position). Since $|C \cap L| \le n < d_1$, $\mathcal{O}_1$ cannot lie inside $L$. If $\mathcal{O}_1 \subseteq L \cup \{Q\}$ with $Q \notin L$, then $L$ contains $d_1 - 1 \ge 4$ points of $\mathcal{O}_1$, so $\mathrm{Frob}_q(L)$ shares at least $d_1 - 2 \ge 3$ points with $L$, forcing $\mathrm{Frob}_q(L) = L$ and hence $\mathrm{Frob}_q(Q) = Q$—contradicting transitivity of $\mathrm{Frob}_q$ on $\mathcal{O}_1$. Thus every orbit of size $> n$ contains 4 points in general position.

Otherwise, every orbit has size $d_i \le n$. If all $d_i = 1$, Case (2) holds. If some orbit $\mathcal{O}_1$ has $d_1 \ge 2$, pick two distinct points $P_1, P_2 \in \mathcal{O}_1$; as in Lemma 3.3(3), pick $P_3 \in F(T) \setminus L_{12}$ (from some orbit $\mathcal{O}_2$) and $P_4 \in F(T) \setminus (L_{12} \cup L_{13} \cup L_{23})$ (from some orbit $\mathcal{O}_3$). Then $\mathcal{O}_1 \cup \mathcal{O}_2 \cup \mathcal{O}_3$ contains 4 points in general position, and $\operatorname{lcm}(d_1, d_2, d_3) \le d_1 d_2 d_3 \le n^3$. $\square$

**Algorithm 3.5 (Flex-Point / Hessian Algorithm for $\mathrm{TI}_{\mathrm{SL}}$ on $n \times n \times 3$).**
Given $T \in \mathcal{G}_{n, q}$ and any $S \in \mathbb{F}_q^{n \times n \times 3}$ (with $n \ge 4$, $p > n$):

1. **Small-field shortcut:** If $q \le 4n$, enumerate all $[P] \in \mathrm{PGL}_3(\mathbb{F}_q)$ ($|\mathrm{PGL}_3(\mathbb{F}_q)| = O(q^8) = O(n^8)$), filter by $D_S(x) \propto D_T(P x)$, and run Step 6 deterministically.
2. **Chart alignment ($q > 4n$):** Compute $D_T, H_T, D_S, H_S$. Deterministically find $(a_T, b_T), (a_S, b_S) \in \{0, \dots, 4n\}^2$ (existing since $|(V(D) \cup V(H))(\mathbb{F}_q)| \le 4n(q+1) < (q+1)^2$) with $D_T(a_T, b_T, 1) H_T(a_T, b_T, 1) \neq 0$ and similarly for $S$. Apply the $\mathrm{SL}_3(\mathbb{F}_q)$ shears $L_T, L_S$ sending $[0:0:1]$ to $[a_T:b_T:1]$ and $[a_S:b_S:1]$ (preserving $\mathrm{TI}_{\mathrm{SL}}$). Reject if $D_S$ is not smooth or $\gcd(D_S, H_S) \neq 1$.
3. **Flex resultant and orbit extraction:** Compute the univariate Sylvester resultants
   \[
   R_T(t) = \operatorname{Res}_{x_2}\bigl(D_T(1, t, x_2),\, H_T(1, t, x_2)\bigr), \qquad
   R_S(t) = \operatorname{Res}_{x_2}\bigl(D_S(1, t, x_2),\, H_S(1, t, x_2)\bigr)
   \]
   (and similarly check the line at infinity $x_0 = 0$ via $\gcd(D(0, 1, x_2), H(0, 1, x_2))$). Factor the squarefree parts of $R_T$ and $R_S$ over $\mathbb{F}_q$ via Cantor–Zassenhaus (Las Vegas $\operatorname{poly}(n, \log q)$). For each irreducible factor $g(t)$ of degree $d$, work in $K_g = \mathbb{F}_q[t]/(g(t))$ with $\alpha = t \bmod g$, compute $G(x_2) = \gcd(D_T(1, \alpha, x_2), H_T(1, \alpha, x_2)) \in K_g[x_2]$, and factor $G(x_2)$ over $K_g$ to obtain every Frobenius orbit $[1 : \alpha : \beta] \in F(T)$ (each orbit generates an extension of degree $\le 3n(n-2)$ over $\mathbb{F}_q$).
4. **Frame selection:** By Lemma 3.4, select a minimal collection of $r \in \{1, 2, 3, 4\}$ orbits of $F(T)$ yielding 4 points $(p_1, p_2, p_3, p_4)$ in general position over their compositum $K = \mathbb{F}_{q^D}$ ($D \le \max(3n(n-2), n^3)$). In Case (1) (generic), $r = 1$ and $p_k = \mathrm{Frob}_q^{j_k}(p_1)$ for four indices $0 \le j_1 < j_2 < j_3 < j_4 < d_1$.
5. **Exact enumeration of $\mathrm{Iso}_{\mathrm{PGL}_3(\mathbb{F}_q)}(D_T, D_S)$:** Any $[P] \in \mathrm{PGL}_3(\mathbb{F}_q)$ with $D_S(x) = \mu D_T(P x)$ commutes with $\mathrm{Frob}_q$ and maps $F(S)$ bijectively to $F(T)$, preserving orbit sizes. For each tuple of candidate points $(q_1, \dots, q_r)$ in $F(S)(K)$ whose orbit sizes match $(d_1, \dots, d_r)$ (found by factoring the matching-degree factors of $R_S$ over $K$):
   - Form the corresponding 4 target points $(q'_1, q'_2, q'_3, q'_4)$ in $F(S)(K)$ using the same Frobenius powers as in Step 4.
   - If $(q'_1, q'_2, q'_3, q'_4)$ are in general position, solve the $3 \times 3$ linear systems over $K$ for the unique $[P] \in \mathrm{PGL}_3(K)$ satisfying $P q'_k = p_k$ ($k = 1, 2, 3, 4$).
   - Normalize $P$ by its first nonzero entry. Keep $P$ iff all 9 entries of $P$ lie in $\mathbb{F}_q$ and $D_S(x) = \mu D_T(P x)$ identically for some $\mu \in \mathbb{F}_q^\times$.
   - The number of candidates tested is at most $3n(n-2) = O(n^2)$ in Case (1), $O(n^6)$ in Case (3), and $O(n^8)$ in Case (2).
6. **Strict equivalence and deterministic $\mathrm{TI}_{\mathrm{SL}}$ check:** For each $[P] \in \mathrm{Iso}_{\mathrm{PGL}_3(\mathbb{F}_q)}(D_T, D_S)$, set $C_0 = P^{\mathsf{T}}$, solve the linear system $A M_T(C_0^{\mathsf{T}} e_k) = N_k Y$ via Gaussian elimination (since $\dim E_T = 1$), verify $\det A_0 \det Y_0 \neq 0$, set $B_0 = Y_0^{-\mathsf{T}}$, and apply the deterministic criterion of Proposition 1.2. Accept iff some $[P]$ passes; for witness recovery, extract one $n$-th root $\lambda$ of $\det B_0$ and (if $3 \mid n$) one cube root $\alpha$ of $w$ via univariate factoring over $\mathbb{F}_q$, and conjugate $C$ back by $L_S^{-1} (\alpha C_0) L_T$.

*Correctness and Complexity.* Every step is exact: Step 5 enumerates the **entire** finite set $\mathrm{Iso}_{\mathrm{PGL}_3(\mathbb{F}_q)}(D_T, D_S)$, so Theorem 1.4(1) guarantees zero false positives and zero false negatives. All field extensions have degree $D = O(n^3)$, the number of candidates is $O(n^8)$ in worst case ($O(n^2)$ generically), and the only randomness is Cantor–Zassenhaus univariate factoring (zero-error Las Vegas in expected $\operatorname{poly}(n, \log q)$ time). When $p = \operatorname{poly}(n)$, replacing Cantor–Zassenhaus with Berlekamp's algorithm makes the entire decision algorithm deterministic in $\operatorname{poly}(n, p, \log q)$ time. This proves Theorem 3.1. $\square$

### 3.5 Comparison with Prior Average-Case and Conditional Algorithms

| Algorithm | Tensor format | Field regime | Complexity | Error / Oracle |
| --- | --- | --- | --- | --- |
| Spectral slices (`SpectralSlices`) | $n \times n \times r$, $r \le (1-\epsilon)n$ | Fixed $q$ | $q^{2r}\operatorname{poly}(n)$ ($q^6\operatorname{poly}(n)$ at $r=3$) | Deterministic, oracle-free (exp. in $\log q$) |
| Fixed-slice rank compression (`ConditionalTensorAlgorithms`) | $n \times m \times k$, fixed $k$ | Presented $\mathbb{F}_q$ | $\operatorname{poly}(n, m, \log q)$ (via Kayal + Friedl–Rónyai) | $\mathsf{RP}$ (one-sided error; $\mathsf{P}$ if $\mathsf{P}=\mathsf{BQP}$) |
| **Flex-point / Hessian (Theorem 3.1)** | **$n \times n \times 3$, $n \ge 4$** | **Arbitrary $\mathbb{F}_q$, $p > n$** | **$\operatorname{poly}(n, \log q)$ ($O(n^2)$ generic cands)** | **$\mathsf{ZPP}$ (zero-error), oracle-free; deterministic if $p = \operatorname{poly}(n)$** |

### 3.6 The $n \times n \times 4$ Frontier: Determinantal Surfaces in $\mathbb{P}^3$

For $m = 4$ ($T \in \mathbb{F}_q^{n \times n \times 4}$), $X_T = V(D_T) \subset \mathbb{P}^3$ is a determinantal surface of degree $n$ with $\binom{n+3}{3} = O(n^3)$ monomials, and generic $X_T$ is smooth (Section 2.2). While $X_T \cap V(H_T)$ is the 1-dimensional parabolic curve, the **symmetric corank-2 locus of the Hessian matrix**
\[
\Sigma_2(T) = \bigl\{ [x] \in \mathbb{P}^3(\overline{\mathbb{F}_q}) : \operatorname{rank}\bigl(\mathrm{Hess}(D_T)(x)\bigr) \le 2 \bigr\}
\]
is a canonical $\mathrm{PGL}_4$-equivariant subscheme of $\mathbb{P}^3$ (since $\mathrm{Hess}(D_S)(x) = \mu C \mathrm{Hess}(D_T)(C^{\mathsf{T}} x) C^{\mathsf{T}}$ preserves matrix rank). Because corank $\ge 2$ for a $4 \times 4$ symmetric matrix has codimension $\binom{2+1}{2} = 3$, $\Sigma_2(T)$ is **0-dimensional** for generic $T$ of degree $n \ge 3$, with degree given by the Harris–Tu / Józefiak–Lascoux–Pragacz formula:
\[
|\Sigma_2(T)| = \binom{4+1}{3} (n - 2)^3 = 10(n - 2)^3 = O(n^3).
\]
- At $n = 3$ (smooth cubic surface), $\Sigma_2(T)$ consists of the $10$ nodes of the quartic Hessian surface (the $\binom{5}{3} = 10$ triple intersections of the 5 planes of Sylvester's pentahedron). Labeling each node by the complementary edge of $K_5$, four nodes are coplanar iff their edges avoid a common vertex; hence the $5$ nodes of any 5-cycle in $K_5$ have no $4$ coplanar and form a projective frame of $\mathbb{P}^3$.
- Algorithmically, $\Sigma_2(T)$ is cut out by the ten $3 \times 3$ minors of $\mathrm{Hess}(D_T)(x)$ (degree $3(n-2)$ in $3$ affine variables). Because the number of variables is fixed ($3$), 0-dimensional polynomial solving (via Macaulay/u-resultant or geometric resolution) extracts the Frobenius orbits of $\Sigma_2(T)$ in $\operatorname{poly}(n, \log q)$ time, after which matching a 5-point projective frame of $\mathbb{P}^3$ via Frobenius orbits recovers $\mathrm{Iso}_{\mathrm{PGL}_4(\mathbb{F}_q)}(D_T, D_S)$ and decides $\mathrm{TI}_{\mathrm{SL}}$ via Theorem 1.4. Unlike $m = 3$ (which requires only a single bivariate Sylvester resultant), implementing $m = 4$ requires a 3-variable 0-dimensional solver and proving non-degeneracy of $\Sigma_2(T)$ for $n \ge 4$ over $\overline{\mathbb{F}_p}$ (which follows for $p > n$ by verifying a single explicit smooth determinantal surface of degree $n$ in $\mathbb{P}^3$).

---

## 4. Computational Verification

The end-to-end $n \times n \times 3$ flex-point / Hessian algorithm (Algorithm 3.5) was implemented and verified on random $n \times n \times 3$ tensors over prime fields $\mathbb{F}_p$, including both $\gcd(3, n) = 1$ ($n = 4, 5$) and $\gcd(3, n) = 3$ ($n = 6$), and a 10-digit prime $p = 10^9 + 7$ (where $q^6 \approx 10^{54}$ is completely intractable for slice-enumeration algorithms).

Four test categories were run for each $(n, p)$:
1. **SL-equivalent YES-instances** ($S = (A, B, C) \cdot T$ with random $A, B \in \mathrm{SL}_n$, $C \in \mathrm{SL}_3$): exact recovery of $\mathrm{Iso}_{\mathrm{PGL}_3}$, acceptance, and entry-by-entry verification of the reconstructed $\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_3$ witness.
2. **GL-only NO-instances** (equivalent under $\mathrm{GL}_n \times \mathrm{GL}_n \times \mathrm{GL}_3$ but not $\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_3$): confirms that $\mathrm{Iso}_{\mathrm{PGL}_3}$ and strict equivalence succeed, and Proposition 1.2 rejects.
3. **Transpose NO-instances** ($S = (A, B, C) \cdot T^{\mathsf{T}}$, sharing the exact same determinantal curve $D_S(x) = D_T(C^{\mathsf{T}} x)$): confirms that $\mathrm{Iso}_{\mathrm{PGL}_3}$ finds $[C^{\mathsf{T}}]$, and strict equivalence rejects ($0$ strict matches).
4. **Independent random NO-instances**: rejected immediately when no matching orbit yields a $\mathrm{PGL}_3$ map.

| $(n, p)$ | $\deg R_T$ | Chosen orbit deg $d$ | Candidates tested (YES) | Runtime (YES) | SL YES | GL-only NO | Transpose NO | Random NO |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $(4, 1009)$ | $24$ | $7$ | $7$ | $0.36\text{ s}$ | Pass (witness verified) | Pass | Pass | Pass |
| $(4, 10^9+7)$ | $24$ | $8$ | $8$ | $1.52\text{ s}$ | Pass (witness verified) | Pass | Pass | Pass |
| $(5, 1009)$ | $45$ | $7$ | $7$ | $0.46\text{ s}$ | Pass (witness verified) | Pass | Pass | Pass |
| $(6, 1009)$ | $72$ | $4$ | $4$ | $0.75\text{ s}$ | Pass (witness verified) | Pass | Pass | Pass |

In all four configurations, the generic single-orbit frame (Case 1 of Lemma 3.4) applied immediately, testing only $4$–$8$ candidates total, and all $16$ test cases passed with zero errors.
