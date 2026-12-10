# Constant-Free Equational Undecidability in Operator Algebras and Complete Strong $W^{1,p}$ Semialgebraic Density for All Compact $2$-Dimensional Singular Targets

**Abstract.** We resolve two clusters of open problems arising from published literature in operator-algebraic logic and geometric Sobolev analysis:

1. **Constant-Free Exact Equational Theory of $C^*$-Algebras.** Building on Slobodskoi's (1981) recursive inseparability for finite-group quasi-identities, Elliott–Evans's (1993) AT structure theorem for irrational rotation algebras, and Rørdam's (2004) weak-divisibility and strict-comparison theorems for $\mathcal{Z}$-stable $C^*$-algebras, we prove unconditional undecidability of the constant-free exact $*$-algebraic equational theory $\mathrm{Eq}^*(A)$ for every unital $C^*$-algebra $A$ admitting unbounded unital matrix-sum subalgebras and strict comparison of projections. In particular, $\mathrm{Eq}^*(A_\theta)$ is unconditionally undecidable for every irrational $\theta \in \mathbb{R} \setminus \mathbb{Q}$, as is $\mathrm{Eq}^*(A)$ for every unital, simple, exact, infinite-dimensional, $\mathcal{Z}$-stable $C^*$-algebra of real rank zero. Conversely, we prove a sharp **Projectionless Finite-Group and Matrix-Unit Obstruction** showing that in every unital projectionless $C^*$-algebra—including the Jiang–Su algebra $\mathcal{Z}$ (Jiang–Su 1999) and the reduced free group $C^*$-algebras $C^*_r(\mathbb{F}_n)$ (Pimsner–Voiculescu 1982)—every torsion subgroup of $U(A)$ is central and abelian and no $M_n(\mathbb{C})$ ($n \ge 2$) embeds, thereby ruling out all finite-group and matrix-unit reductions. We isolate the exact remaining spectral frontier via a conditional torsion-free $K$-term criterion.
2. **Strong $W^{1,p}$ Density for All Compact $2$-Dimensional Singular Semialgebraic Targets.** Answering the $2$-dimensional singular-target density problem motivated by Bethuel (1991), Bousquet–Ponce–Van Schaftingen (2015), and Hajłasz–Schikorra (2014), we combine Birbrair–Mostowski's (2000) Lipschitz normal embedding, Birbrair's (1999) inner bi-Lipschitz classification of $2$-dimensional semialgebraic germs via Hölder complexes, an explicit Voronoi open-book retraction along $1$-dimensional singular curves, and a high-codimension closed thickening $N_\delta = \partial(M_\delta \times B^{d+3})$ to prove the **complete Bethuel–Bousquet–Ponce–Van Schaftingen dichotomy** for every compact $2$-dimensional semialgebraic set $V \subset \mathbb{R}^m$ (including all compact real algebraic surfaces with arbitrary cusp curves, pinch points, Whitney umbrellas, and $\beta$-horns): for all $d \ge 1$ and $1 \le p < \infty$, continuous semialgebraic maps $\mathcal{S}^0(\overline{B}^d, V)$ (equivalently, $\mathrm{Lip}(\overline{B}^d, V)$) are strongly dense in $W^{1,p}(B^d, V)$ if and only if $p \ge d$ or $\pi_{\lfloor p \rfloor}(V, v_0) = 0$ for every basepoint $v_0 \in V$.

---

## Part I. Constant-Free Exact $*$-Algebraic Equational Theory of $C^*$-Algebras

### 1.1. Preliminaries and Notation

Let $\mathcal{L}_* = \{0, 1, +, -, \cdot, *\}$ be the first-order signature of unital $*$-rings (with no scalar constants from $\mathbb{C}$ beyond the ring constants $0$ and $1$). For a unital $C^*$-algebra $A$, the **constant-free exact $*$-algebraic equational theory** $\mathrm{Eq}^*(A)$ is the decision problem:
> Given a finite system of noncommutative $*$-polynomial equations
> $$P_1(x_1, \dots, x_N, x_1^*, \dots, x_N^*) = 0, \quad \dots, \quad P_m(x_1, \dots, x_N, x_1^*, \dots, x_N^*) = 0$$
> with integer coefficients ($P_i \in \mathbb{Z}\langle X_1, \dots, X_N, X_1^*, \dots, X_N^* \rangle$), decide whether there exists $(x_1, \dots, x_N) \in A^N$ satisfying all $m$ equations simultaneously.

In a $C^*$-algebra, any finite conjunction $\bigwedge_{i=1}^m (P_i = 0)$ is equivalent to the single equation $\sum_{i=1}^m P_i^* P_i = 0$. Note that $\mathrm{Eq}^*(A)$ is strictly weaker (harder to prove undecidable) than both the approximate continuous-logic universal theory studied by Goldbring–Hart (2023) and equational theories allowing arbitrary scalar constants from $\mathbb{C}$ or $A$.

Let $QT(A)$ denote the compact convex set of normalized $2$-quasitraces on $A$ (by Haagerup's theorem, $QT(A) = T(A)$, the tracial state space, whenever $A$ is exact). For $a, b \in M_k(A)_+$, we write $a \precsim_{\mathrm{Cu}} b$ for Cuntz subequivalence: there exists a sequence $(r_n)_{n \ge 1}$ in $M_k(A)$ such that $\|r_n b r_n^* - a\| \to 0$. Each $\tau \in QT(A)$ induces a lower semicontinuous dimension function $d_\tau(a) = \lim_{\varepsilon \to 0^+} \tau(f_\varepsilon(a))$ on $M_\infty(A)_+$, which satisfies $d_\tau(p) = \tau(p)$ for every projection $p \in M_\infty(A)$.

We recall the foundational recursive inseparability theorem of Slobodskoi (1981):

> **Theorem (Slobodskoi, *Algebra and Logic* 20 (1981), 139–156).**
> Let $\mathcal{Q}$ be the set of finite group quasi-identities (conditional identities) of the form
> $$\Phi : \quad \forall g_1, \dots, g_r \left(\bigwedge_{i=1}^s w_i(g_1, \dots, g_r) = 1 \;\Longrightarrow\; w_0(g_1, \dots, g_r) = 1\right),$$
> where $w_0, w_1, \dots, w_s$ are group words in $g_1^{\pm 1}, \dots, g_r^{\pm 1}$. Let
> $$S_{\mathrm{all}} := \{\Phi \in \mathcal{Q} : \Phi \text{ holds in all groups}\}, \qquad S_{\mathrm{fin}} := \{\Phi \in \mathcal{Q} : \neg\Phi \text{ holds in some finite group}\}.$$
> Then $S_{\mathrm{all}}$ and $S_{\mathrm{fin}}$ are disjoint, recursively enumerable, and **recursively inseparable**. Consequently, any set $S \subseteq \mathcal{Q}$ satisfying $S_{\mathrm{fin}} \subseteq S \subseteq \mathcal{Q} \setminus S_{\mathrm{all}}$ is undecidable.

### 1.2. The 3-Term Trace-Cover Undecidability Theorem

**Definition 1.1 (Structural Hypotheses).** A unital $C^*$-algebra $A$ satisfies:
1. **(UUMS — Unbounded Unital Matrix-Sum Subalgebras)** if for every integer $M \ge 1$, there exists a unital $*$-homomorphism
   $$\iota_M : \bigoplus_{j=1}^k M_{d_j}(\mathbb{C}) \longrightarrow A$$
   with $k \ge 1$ and $\min_{1 \le j \le k} d_j \ge M$.
2. **($3$-Cover Strict Comparison of Projections)** if for every projection $p \in A$ satisfying $\tau(p) > \frac{1}{3}$ for all $\tau \in QT(A)$, we have $1_A \precsim_{\mathrm{Cu}} p \oplus p \oplus p$ in $M_3(A)$. (In particular, this holds whenever $A$ has strict comparison of positive elements with respect to $QT(A)$, or whenever $QT(A) = \emptyset$ and $A$ is purely infinite simple.)

**Theorem 1.2 (3-Term Trace-Cover Undecidability Theorem).**
*Let $A$ be any nonzero unital $C^*$-algebra satisfying (UUMS) and $3$-cover strict comparison of projections. Then $\mathrm{Eq}^*(A)$ is undecidable.*

*Proof.* For each group quasi-identity $\Phi \in \mathcal{Q}$ given by $\bigwedge_{i=1}^s w_i(g_1, \dots, g_r) = 1 \implies w_0(g_1, \dots, g_r) = 1$, construct effectively the constant-free $*$-polynomial system $\Sigma_\Phi$ in variables $u_1, \dots, u_r, a_1, a_2, a_3, b_1, b_2, b_3$:
$$\begin{aligned}
u_j^* u_j - 1 &= 0, \qquad u_j u_j^* - 1 = 0 \qquad (1 \le j \le r), \\
w_i(u_1, \dots, u_r) - 1 &= 0 \qquad (1 \le i \le s), \\
\sum_{\ell=1}^3 a_\ell \bigl(w_0(u_1, \dots, u_r) - 1\bigr) b_\ell - 1 &= 0,
\end{aligned}$$
where every occurrence of $g_j^{-1}$ in a word $w_i$ is written as $u_j^*$. Let $S_A := \{\Phi \in \mathcal{Q} : \Sigma_\Phi \text{ has a solution in } A\}$. We show $S_{\mathrm{fin}} \subseteq S_A \subseteq \mathcal{Q} \setminus S_{\mathrm{all}}$.

**Claim 1 ($S_A \subseteq \mathcal{Q} \setminus S_{\mathrm{all}}$).** Suppose $\Phi \in S_{\mathrm{all}}$ and $\Sigma_\Phi$ has a solution $(u_1, \dots, u_r, a_1, a_2, a_3, b_1, b_2, b_3)$ in $A$. The first two families of equations force $u_1, \dots, u_r \in U(A)$ and $w_i(u_1, \dots, u_r) = 1_A$ for all $1 \le i \le s$. Since $\Phi$ holds in all groups—and in particular in $U(A)$—we must have $w_0(u_1, \dots, u_r) = 1_A$. Substituting into the final equation yields $0 = 1_A$, contradicting $A \ne 0$. Hence $\Phi \notin S_A$.

**Claim 2 ($S_{\mathrm{fin}} \subseteq S_A$).** Suppose $\Phi \in S_{\mathrm{fin}}$, so there exist a finite group $H$ and elements $h_1, \dots, h_r \in H$ such that $w_i(h_1, \dots, h_r) = 1_H$ for $1 \le i \le s$, while $g := w_0(h_1, \dots, h_r) \ne 1_H$.

Set $M := 4|H|$ and invoke (UUMS) to obtain a unital $*$-homomorphism $\iota_M : \bigoplus_{j=1}^k M_{d_j}(\mathbb{C}) \to A$ with $d_j \ge 4|H|$ for all $j = 1, \dots, k$. For each $j$, divide $d_j$ by $|H|$:
$$d_j = q_j |H| + r_j, \qquad q_j \ge 4, \quad 0 \le r_j < |H|.$$
Define the unitary representation $\rho_j : H \to U(M_{d_j}(\mathbb{C}))$ by
$$\rho_j := \lambda_H^{\oplus q_j} \oplus \mathbf{1}_{r_j},$$
where $\lambda_H : H \to U(\ell^2(H)) \cong U(M_{|H|}(\mathbb{C}))$ is the left regular representation of $H$ and $\mathbf{1}_{r_j}$ is the $r_j$-dimensional trivial representation. Define the unitary homomorphism $\rho : H \to U(A)$ by $\rho(h) := \iota_M(\rho_1(h) \oplus \dots \oplus \rho_k(h))$, and set $u_t := \rho(h_t) \in U(A)$ for $1 \le t \le r$. Then $u_t^* u_t = u_t u_t^* = 1_A$ and $w_i(u_1, \dots, u_r) = \rho(w_i(h_1, \dots, h_r)) = \rho(1_H) = 1_A$ for all $1 \le i \le s$.

Now examine $u_0 := w_0(u_1, \dots, u_r) = \rho(g)$, where $g \in H \setminus \{1_H\}$ has order $m := \mathrm{ord}(g) \ge 2$. In $\lambda_H(g)$, each of the $m$-th roots of unity occurs as an eigenvalue with multiplicity $|H|/m$. In particular, the eigenvalue $1$ has multiplicity $|H|/m \le |H|/2$ in $\lambda_H(g)$, so the orthogonal projection $P_j \in M_{d_j}(\mathbb{C})$ onto $\ker(\rho_j(g) - I_{d_j})^\perp = \mathrm{im}(\rho_j(g) - I_{d_j})$ has rank
$$\mathrm{rank}(P_j) = q_j |H| \left(1 - \frac{1}{m}\right) \ge \frac{1}{2} q_j |H|.$$
Because $\rho_j(g) - I_{d_j}$ is invertible on $\mathrm{im}(P_j)$, there exists a pseudoinverse $S_j \in M_{d_j}(\mathbb{C})$ such that $(\rho_j(g) - I_{d_j}) S_j = P_j$. Set $P := \iota_M(P_1 \oplus \dots \oplus P_k) \in A$ and $S := \iota_M(S_1 \oplus \dots \oplus S_k) \in A$. Then $P \in A$ is a projection satisfying $(u_0 - 1_A) S = P$.

Let $\tau \in QT(A)$ be any normalized $2$-quasitrace on $A$. On each matrix summand $M_{d_j}(\mathbb{C})$, $P_j$ is an orthogonal sum of $\mathrm{rank}(P_j)$ minimal projections and $1_{M_{d_j}}$ is an orthogonal sum of $d_j$ minimal projections, all mutually Murray–von Neumann equivalent. Since $\tau$ is additive on orthogonal projections and invariant under Murray–von Neumann equivalence, we have
$$\tau(\iota_M(P_j)) = \frac{\mathrm{rank}(P_j)}{d_j} \, \tau(\iota_M(1_{M_{d_j}})).$$
Since $d_j = q_j |H| + r_j < (q_j + 1)|H|$ and $q_j \ge 4$,
$$\frac{\mathrm{rank}(P_j)}{d_j} \ge \frac{\frac{1}{2} q_j |H|}{(q_j + 1)|H|} = \frac{q_j}{2(q_j + 1)} \ge \frac{4}{10} = \frac{2}{5} > \frac{1}{3}.$$
Summing over $j = 1, \dots, k$ and using that $\iota_M$ is unital ($\sum_{j=1}^k \tau(\iota_M(1_{M_{d_j}})) = \tau(1_A) = 1$), we obtain
$$\tau(P) = \sum_{j=1}^k \frac{\mathrm{rank}(P_j)}{d_j} \, \tau(\iota_M(1_{M_{d_j}})) \ge \frac{2}{5} > \frac{1}{3} \qquad \forall \tau \in QT(A).$$
By $3$-cover strict comparison of projections, $1_A \precsim_{\mathrm{Cu}} P \oplus P \oplus P$ in $M_3(A)$. Hence there exists $R \in M_3(A)$ with first row $(x_1, x_2, x_3) \in A^3$ such that
$$\left\| 1_A - \sum_{\ell=1}^3 x_\ell P x_\ell^* \right\| < \frac{1}{2}.$$
The element $h := \sum_{\ell=1}^3 x_\ell P x_\ell^*$ is positive and invertible in $A$. Setting $a_\ell := h^{-1} x_\ell \in A$ and $b_\ell := S x_\ell^* \in A$ for $\ell = 1, 2, 3$ yields the exact identity
$$\sum_{\ell=1}^3 a_\ell (u_0 - 1_A) b_\ell = h^{-1} \sum_{\ell=1}^3 x_\ell (u_0 - 1_A) S x_\ell^* = h^{-1} \sum_{\ell=1}^3 x_\ell P x_\ell^* = h^{-1} h = 1_A.$$
Thus $\Phi \in S_A$. By Slobodskoi's theorem, $S_A$ is undecidable, so $\mathrm{Eq}^*(A)$ is undecidable. $\square$

### 1.3. Benchmark Operator Algebras Covered by Theorem 1.2

**Corollary 1.3 (Irrational Rotation Algebras and Simple $\mathcal{Z}$-Stable Real-Rank-Zero Algebras).**
*The constant-free exact $*$-algebraic equational theory $\mathrm{Eq}^*(A)$ is unconditionally undecidable for every $C^*$-algebra $A$ in any of the following classes:*
1. *Every irrational rotation algebra $A_\theta$ ($\theta \in \mathbb{R} \setminus \mathbb{Q}$).*
2. *Every unital, simple, exact, infinite-dimensional, $\mathcal{Z}$-stable $C^*$-algebra $A$ of real rank zero ($\mathrm{RR}(A) = 0$).*
3. *Every unital, simple, infinite-dimensional AT algebra with strict comparison of positive elements (e.g., all Bunce–Deddens algebras and all simple infinite-dimensional unital $\mathcal{Z}$-stable AT algebras).*
4. *Every unital, simple, infinite-dimensional AF algebra, and every unital $C^*$-algebra with strict comparison that contains a unital copy of a UHF algebra $M_{n^\infty}$ (including all $\mathcal{Q}$-stable unital $C^*$-algebras with strict comparison).*
5. *Every unital purely infinite simple $C^*$-algebra (e.g., Cuntz algebras $\mathcal{O}_n$, $\mathcal{O}_\infty$, and all unital Kirchberg algebras).*

*Proof.*
- **(1):** By Elliott–Evans (*Ann. of Math.* 138 (1993), 477–501), for every irrational $\theta$, $A_\theta$ is an inductive limit of circle algebras $C(\mathbb{T}, M_{q_n}(\mathbb{C})) \oplus C(\mathbb{T}, M_{q'_n}(\mathbb{C}))$ with unital connecting maps and $q_n, q'_n \to \infty$. Restricting to constant functions on $\mathbb{T}$ yields unital embeddings $M_{q_n}(\mathbb{C}) \oplus M_{q'_n}(\mathbb{C}) \hookrightarrow A_\theta$ with $\min(q_n, q'_n) \to \infty$, establishing (UUMS). Moreover, $A_\theta$ is simple, nuclear, $\mathcal{Z}$-stable, and has strict comparison of positive elements with respect to its unique tracial state (Blackadar–Rørdam 1992; Rørdam 2004). Theorem 1.2 applies.
- **(2):** Let $A$ be unital, simple, exact, infinite-dimensional, $\mathcal{Z}$-stable, and $\mathrm{RR}(A) = 0$. If $A$ is purely infinite, it falls under (5). Otherwise $A$ is stably finite (Rørdam, *Int. J. Math.* 15 (2004), Theorem 4.5 and Theorem 6.7), has strict comparison of positive elements with respect to $T(A) = QT(A)$, and has stable rank one ($\mathrm{sr}(A) = 1$, hence cancellation of projections). By Rørdam (*Int. J. Math.* 15 (2004), Theorem 7.2), $\mathrm{RR}(A) = 0$ implies that $K_0(A)$ is **weakly divisible**: for every integer $M \ge 1$, there exist $h_1, h_2 \in K_0(A)^+$ such that $[1_A] = M h_1 + (M+1) h_2$ in $K_0(A)$. Since $A$ has stable rank one and cancellation of projections, there exist projections $e_1, e_2 \in A$ with $[e_i] = h_i$ and an exact orthogonal decomposition
  $$1_A = \sum_{i=1}^M e_{1,i} + \sum_{j=1}^{M+1} e_{2,j}, \qquad e_{1,i} \sim e_1, \quad e_{2,j} \sim e_2.$$
  The partial isometries witnessing these Murray–von Neumann equivalences generate a unital $*$-embedding of $M_M(\mathbb{C}) \oplus M_{M+1}(\mathbb{C})$ (dropping a summand if $e_1 = 0$ or $e_2 = 0$) into $A$. Thus (UUMS) holds, and Theorem 1.2 applies.
- **(3):** Every building block $\bigoplus_{j=1}^{k_n} C(\mathbb{T}, M_{d_{n,j}}(\mathbb{C}))$ of a unital AT algebra contains $\bigoplus_{j=1}^{k_n} M_{d_{n,j}}(\mathbb{C})$ unitally via constant functions; simplicity and infinite-dimensionality imply (after discarding any summands with zero image in $A$) that $\min_j d_{n,j} \to \infty$, giving (UUMS).
- **(4) & (5):** A simple infinite-dimensional unital AF algebra has strict comparison and (UUMS) directly from its finite-dimensional inductive system; a unital UHF subalgebra $M_{n^\infty} \hookrightarrow A$ yields unital embeddings $M_{n^k}(\mathbb{C}) \hookrightarrow A$ for all $k \ge 1$. For a unital purely infinite simple $C^*$-algebra $A$, $QT(A) = \emptyset$, every nonzero projection $p \in A$ satisfies $1_A \precsim p$ in $A$ (giving a $1$-term witness), and $A$ contains a unital copy of $\mathcal{O}_2$, hence of $M_d(\mathbb{C})$ for every $d \ge 1$. $\square$

### 1.4. The Projectionless Obstruction and Conditional Torsion-Free Frontier

The Jiang–Su algebra $\mathcal{Z}$ (Jiang–Su, *Amer. J. Math.* 121 (1999), 359–413) and the reduced free group $C^*$-algebras $C^*_r(\mathbb{F}_n)$ ($n \ge 2$; Powers 1975; Pimsner–Voiculescu, *J. Operator Theory* 8 (1982), 131–156) are simple, unital, monotracial, and **projectionless** (their only projections are $0$ and $1_A$). We prove that the entire finite-group and matrix-unit paradigm hits a hard structural wall for all projectionless $C^*$-algebras.

**Theorem 1.4 (Projectionless Finite-Group and Matrix-Unit Obstruction).**
*Let $A$ be any unital projectionless $C^*$-algebra (including $\mathcal{Z}$ and $C^*_r(\mathbb{F}_n)$ for all $n \ge 2$). Then:*
1. *Every finite-order unitary $u \in U(A)$ ($u^m = 1_A$, $m \ge 1$) is scalar: $u = \zeta \cdot 1_A$ for some $\zeta \in \mu_m \subset \mathbb{T}$.*
2. *Every torsion (periodic) subgroup of $U(A)$ is contained in $\mathbb{T}_{\mathrm{tors}} \cdot 1_A \subset Z(A)$ and is therefore abelian. In particular, every finite subgroup of $U(A)$ is cyclic and central; no non-cyclic finite group embeds into $U(A)$.*
3. *No matrix algebra $M_n(\mathbb{C})$ ($n \ge 2$) embeds (even non-unitally) as a $*$-subalgebra of $A$.*

*Proof.*
(1) Let $u \in U(A)$ satisfy $u^m = 1_A$. Then $\sigma(u) \subseteq \mu_m$ is finite. For each $\lambda \in \sigma(u)$, the Lagrange interpolation polynomial $p_\lambda(z) := \prod_{\mu \in \sigma(u) \setminus \{\lambda\}} \frac{z - \mu}{\lambda - \mu}$ satisfies $p_\lambda(\lambda) = 1$, $p_\lambda(\mu) = 0$ for $\mu \in \sigma(u) \setminus \{\lambda\}$, and $\overline{p_\lambda(z)} = p_\lambda(z)$ on $\sigma(u)$. By functional calculus for the normal element $u$, $e_\lambda := p_\lambda(u) \in A$ is a nonzero projection in $A$. Since $A$ is projectionless, $e_\lambda = 1_A$ for every $\lambda \in \sigma(u)$. Because the projections $\{e_\lambda\}_{\lambda \in \sigma(u)}$ are pairwise orthogonal and sum to $1_A$, we have $\sigma(u) = \{\zeta\}$ for a single $\zeta \in \mu_m$. Since $u - \zeta \cdot 1_A$ is normal with spectrum $\{0\}$, $\|u - \zeta \cdot 1_A\| = 0$, so $u = \zeta \cdot 1_A$.

(2) Immediate from (1), since every element of a torsion subgroup of $U(A)$ has finite order.

(3) If $\phi : M_n(\mathbb{C}) \hookrightarrow A$ ($n \ge 2$) were an injective $*$-homomorphism, then $\phi(e_{11})$ and $\phi(e_{22})$ would be orthogonal nonzero projections in $A$, contradicting that $A$ is projectionless. $\square$

Theorem 1.4 proves that neither Slobodskoi's finite-group reduction nor matrix-unit ring encodings can establish undecidability of $\mathrm{Eq}^*(\mathcal{Z})$ or $\mathrm{Eq}^*(C^*_r(\mathbb{F}_2))$. To isolate the exact remaining obstacle, we prove the following projection-free spectral criterion:

**Proposition 1.5 (Conditional Torsion-Free Spectral Criterion).**
*Let $A$ be a unital, exact, simple $C^*$-algebra with strict comparison of positive elements (in particular, $A = \mathcal{Z}$). Suppose there exists a finitely presented group $G = \langle g_1, \dots, g_r \mid w_1 = 1, \dots, w_s = 1 \rangle$ with unsolvable word problem and a unitary representation $\rho : G \hookrightarrow U(A)$ satisfying the uniform spectral-atom bound*
$$\sup_{w \in G \setminus \{1\}} \sup_{\tau \in T(A)} \tau\bigl(\chi_{\{1\}}(\rho(w))\bigr) \le \theta < 1,$$
*where $\chi_{\{1\}}(u)$ denotes the spectral projection of $u$ at $1$ in the GNS von Neumann algebra $\pi_\tau(A)''$. Then $\mathrm{Eq}^*(A)$ is undecidable (with a $K$-term $*$-polynomial witness for $K := \lfloor (1 - \theta)^{-1} \rfloor + 1$; in particular, $K = 2$ whenever $\theta < \frac{1}{2}$).*

*Proof.* For any word $w$ in $g_1^{\pm 1}, \dots, g_r^{\pm 1}$, consider the constant-free $*$-polynomial system $\Sigma_w$ in $u_1, \dots, u_r, a_1, \dots, a_K, b_1, \dots, b_K$ asserting $u_j^* u_j = u_j u_j^* = 1$, $w_i(\bar{u}) = 1$ ($1 \le i \le s$), and $\sum_{\ell=1}^K a_\ell (w(\bar{u}) - 1) b_\ell = 1$.
- If $w = 1$ in $G$, then $w(\bar{u}) = 1_A$ in any group homomorphism $G \to U(A)$, so $\Sigma_w$ has no solution in $A$.
- If $w \ne 1$ in $G$, set $u_j := \rho(g_j) \in U(A)$ and $u := \rho(w) \in U(A)$. For every $\tau \in T(A)$, the positive element $c := (u - 1_A)^*(u - 1_A) = |u - 1_A|^2 \in A_+$ has support projection $1 - \chi_{\{1\}}(u)$ in $\pi_\tau(A)''$, so
  $$d_\tau(c) = 1 - \tau(\chi_{\{1\}}(u)) \ge 1 - \theta.$$
  Since $K (1 - \theta) > 1$, we have $d_\tau(c^{\oplus K}) = K \, d_\tau(c) > 1 = d_\tau(1_A)$ for all $\tau \in T(A)$. By strict comparison of positive elements in the exact simple $C^*$-algebra $A$, $1_A \precsim_{\mathrm{Cu}} c^{\oplus K}$ in $M_K(A)$. Hence there exist $x_1, \dots, x_K \in A$ such that $h := \sum_{\ell=1}^K x_\ell (u - 1_A)^*(u - 1_A) x_\ell^*$ is positive and invertible in $A$. Setting $a_\ell := h^{-1} x_\ell (u - 1_A)^*$ and $b_\ell := x_\ell^*$ gives the exact $*$-polynomial identity $\sum_{\ell=1}^K a_\ell (u - 1_A) b_\ell = 1_A$. Thus $\Sigma_w$ is solvable in $A$ iff $w \ne 1$ in $G$, reducing the unsolvable word problem of $G$ to $\mathrm{Eq}^*(A)$. $\square$

---

## Part II. Complete Strong $W^{1,p}(B^d, V)$ Semialgebraic Density for All Compact $2$-Dimensional Singular Targets

### 2.1. Background and Statement of the Main Theorem

For a compact target $V \subset \mathbb{R}^m$, $d \ge 1$, and $1 \le p < \infty$, define
$$W^{1,p}(B^d, V) := \{ u \in W^{1,p}(B^d, \mathbb{R}^m) : u(x) \in V \text{ for a.e. } x \in B^d \},$$
equipped with the strong $W^{1,p}(B^d, \mathbb{R}^m)$ norm topology. Let $\mathcal{S}^0(\overline{B}^d, V) \subset \mathrm{Lip}(\overline{B}^d, V)$ denote the class of continuous semialgebraic (hence globally Lipschitz on $\overline{B}^d$) maps $\overline{B}^d \to V$.

For a compact smooth Riemannian manifold $N$ without boundary, Bethuel (*Acta Math.* 167 (1991), 153–206) and Bousquet–Ponce–Van Schaftingen (*J. Eur. Math. Soc.* 17 (2015), 763–817) proved that $C^\infty(\overline{B}^d, N)$ is strongly dense in $W^{1,p}(B^d, N)$ if and only if $p \ge d$ or $\pi_{\lfloor p \rfloor}(N) = 0$. For singular metric targets, Hajłasz–Schikorra (*Ann. Acad. Sci. Fenn. Math.* 39 (2014), 593–604) constructed a compact $n$-dimensional manifold $Y$ with a single point singularity such that all Lipschitz homotopy groups vanish, yet $\mathrm{Lip}(S^n, Y)$ fails to be dense in $W^{1,n}(S^n, Y)$.

We prove that for **every compact $2$-dimensional semialgebraic set** $V \subset \mathbb{R}^m$ (in particular, every compact real algebraic surface with arbitrary singularities), no metric/singular obstruction can occur:

**Theorem 2.1 (Complete Strong $W^{1,p}$ Semialgebraic Density Dichotomy for All Compact $2$-Dimensional Semialgebraic Sets).**
*Let $V \subset \mathbb{R}^m$ be any compact semialgebraic set of dimension $\le 2$, let $d \ge 1$, and let $1 \le p < \infty$. The following are equivalent:*
1. *$\mathcal{S}^0(\overline{B}^d, V)$ is strongly dense in $W^{1,p}(B^d, V)$.*
2. *$\mathrm{Lip}(\overline{B}^d, V)$ is strongly dense in $W^{1,p}(B^d, V)$.*
3. *Either $p \ge d$, or $1 \le p < d$ and $\pi_{\lfloor p \rfloor}(V, v_0) = 0$ for every basepoint $v_0 \in V$.*

### 2.2. ACL Inner-Metric Lifting and Strong $W^{1,p}$-Continuity of Lipschitz Semialgebraic Maps

Recall from Birbrair–Mostowski (*Michigan Math. J.* 47 (2000), 125–132) that a connected compact semialgebraic set $\widetilde{V} \subset \mathbb{R}^M$ is **Lipschitz normally embedded (LNE)** if its inner length metric $d_{\mathrm{inner}}$ and ambient Euclidean metric $d_{\mathrm{Eucl}}$ are bi-Lipschitz equivalent, and that every connected compact semialgebraic set $V \subset \mathbb{R}^m$ admits an LNE semialgebraic model $\widetilde{V} \subset \mathbb{R}^M$ together with a semialgebraic homeomorphism $\Phi : V \to \widetilde{V}$ that is bi-Lipschitz from $(V, d_{\mathrm{inner}})$ to $(\widetilde{V}, d_{\mathrm{Eucl}})$. In particular, $\Psi := \Phi^{-1} : (\widetilde{V}, d_{\mathrm{Eucl}}) \to (V, d_{\mathrm{Eucl}})$ is semialgebraic and Lipschitz.

**Lemma 2.2 (ACL Lifting and Strong $W^{1,p}$-Continuity for Semialgebraic Lipschitz Maps).**
*Let $V \subset \mathbb{R}^m$ be a connected compact semialgebraic set and $\Phi : (V, d_{\mathrm{inner}}) \xrightarrow{\sim} (\widetilde{V}, d_{\mathrm{Eucl}})$ its Birbrair–Mostowski LNE model with $L$-Lipschitz semialgebraic inverse $\Psi = \Phi^{-1} : \widetilde{V} \to V$. Then for all $d \ge 1$ and $1 \le p < \infty$:*
1. *(ACL Lifting) For every $u \in W^{1,p}(B^d, V)$, the composition $\widetilde{u} := \Phi \circ u$ belongs to $W^{1,p}(B^d, \widetilde{V})$ with $|\nabla \widetilde{u}(x)| \le L |\nabla u(x)|$ a.e. on $B^d$.*
2. *(Strong $W^{1,p}$-Continuity) If $F : X \to \mathbb{R}^m$ is any globally $L$-Lipschitz semialgebraic map on a compact semialgebraic set $X \subset \mathbb{R}^M$, and $v_n \to v$ strongly in $W^{1,p}(B^d, X)$, then $F \circ v_n \to F \circ v$ strongly in $W^{1,p}(B^d, \mathbb{R}^m)$.*

*Proof.*
(1) By the ACL characterization of $W^{1,p}(B^d, \mathbb{R}^m)$, after modifying $u$ on a null set, for almost every line segment $[a, b] \subset B^d$ parallel to any coordinate axis $e_i$, the restriction $u|_{[a, b]}$ is an absolutely continuous curve in $V$ of Euclidean length $\int_a^b |\partial_i u(t)| \, dt < \infty$. Hence
$$|\widetilde{u}(b) - \widetilde{u}(a)|_{\mathrm{Eucl}} \le L \, d_{\mathrm{inner}}(u(a), u(b)) \le L \int_a^b |\partial_i u(t)|_{\mathrm{Eucl}} \, dt.$$
Therefore $\widetilde{u}$ is ACL on $B^d$ with $|\partial_i \widetilde{u}| \le L |\partial_i u|$ a.e., so $\widetilde{u} \in W^{1,p}(B^d, \widetilde{V})$.

(2) Clearly $\|F \circ v_n - F \circ v\|_{L^p} \le L \|v_n - v\|_{L^p} \to 0$. To prove $\|\nabla(F \circ v_n) - \nabla(F \circ v)\|_{L^p} \to 0$, it suffices to show every subsequence has a further subsequence converging in $L^p$. Pass to a subsequence with $v_n(x) \to v(x)$ and $\nabla v_n(x) \to \nabla v(x)$ a.e. on $B^d$.

By semialgebraic $C^1$-stratification (Coste / Łojasiewicz), partition $X = \bigsqcup_{\alpha} S_\alpha$ into finitely many smooth semialgebraic strata $S_\alpha$ such that:
- $F|_{S_\alpha}$ is $C^\infty$ on every stratum $S_\alpha$; and
- for every pair of incident strata $S_\beta \subset \overline{S_\alpha}$, the restriction $F|_{S_\alpha \cup S_\beta}$ is $C^1$ up to $S_\beta$ in the sense that for every $y \in S_\beta$, every $w \in T_y S_\beta$, and every sequence $z_k \in S_\alpha$ with $z_k \to y$, the directional derivative $D(F|_{S_\alpha})(z_k) \cdot \pi_{T_{z_k} S_\alpha}(w)$ converges to $D(F|_{S_\beta})(y) \cdot w$ (since the set of points in $S_\beta$ where this fails is a semialgebraic subset of strictly smaller dimension, which is recursively split into lower-dimensional strata).

For each stratum $S_\beta$, set $E_\beta := v^{-1}(S_\beta) \subset B^d$. By Stampacchia's lemma on the smooth submanifold $S_\beta$, for a.e. $x \in E_\beta$, every partial derivative $\partial_i v(x)$ lies in $T_{v(x)} S_\beta$, and $\partial_i(F \circ v)(x) = D(F|_{S_\beta})(v(x)) \cdot \partial_i v(x)$. For any such $x \in E_\beta$ where $v_n(x) \to v(x)$ and $\partial_i v_n(x) \to \partial_i v(x)$, let $S_{\alpha_n}$ be the stratum containing $v_n(x)$ (so $S_\beta \subset \overline{S_{\alpha_n}}$ for large $n$). Decompose $\partial_i v_n(x) = \pi_{T_{v_n(x)} S_{\alpha_n}}(\partial_i v(x)) + r_n$, where $r_n \in T_{v_n(x)} S_{\alpha_n}$ satisfies $|r_n| \to 0$ (because $\partial_i v_n(x) \in T_{v_n(x)} S_{\alpha_n}$ and $\partial_i v_n(x) \to \partial_i v(x)$). Since $F$ is $L$-Lipschitz, $|D(F|_{S_{\alpha_n}})(v_n(x)) \cdot r_n| \le L |r_n| \to 0$, while $D(F|_{S_{\alpha_n}})(v_n(x)) \cdot \pi_{T_{v_n(x)} S_{\alpha_n}}(\partial_i v(x)) \to D(F|_{S_\beta})(v(x)) \cdot \partial_i v(x)$ by the stratification property. Hence $\nabla(F \circ v_n)(x) \to \nabla(F \circ v)(x)$ for a.e. $x \in B^d$.

Finally, $|\nabla(F \circ v_n)(x)| \le L |\nabla v_n(x)|$ a.e., and $L |\nabla v_n| \to L |\nabla v|$ strongly in $L^p(B^d)$. By Pratt's generalized dominated convergence theorem, $\|\nabla(F \circ v_n) - \nabla(F \circ v)\|_{L^p(B^d)} \to 0$. $\square$

### 2.3. Uniformly Lipschitz Stratified Collapse and Ambient Extension for All Compact 2D LNE Semialgebraic Sets

**Theorem 2.3 (Ambient Stratified Collapse for Compact 2D LNE Semialgebraic Sets).**
*Let $\widetilde{V} \subset \mathbb{R}^M$ be a connected compact $2$-dimensional LNE semialgebraic set. Then there exist a finite vertex set $\Sigma_0 \subset \widetilde{V}$, a constant $C_0 > 0$, and for every sufficiently small $\delta > 0$, an open neighborhood $W_\delta \supset \widetilde{V}$ in $\mathbb{R}^M$ and a globally Lipschitz semialgebraic map $\Pi_\delta : W_\delta \to \widetilde{V}$ such that $R_\delta := \Pi_\delta|_{\widetilde{V}} : \widetilde{V} \to \widetilde{V}$ satisfies:*
1. *$\mathrm{Lip}(R_\delta) \le C_0$ uniformly in $\delta > 0$;*
2. *$R_\delta(p) = p$ for all $p \in \Sigma_0$, and $R_\delta(y) = y$ whenever $\mathrm{dist}(y, \Sigma_0) \ge C_1 \delta$ (for a constant $C_1$ independent of $\delta$).*

*Proof.* Decompose $\widetilde{V} = \widetilde{V}_{\mathrm{reg}} \sqcup \Sigma_1 \sqcup \Sigma_0$ into a finite semialgebraic Whitney stratification, where $\widetilde{V}_{\mathrm{reg}}$ is a smooth $2$-manifold, $\Sigma_1$ is a smooth $1$-manifold (possibly including $1$-dimensional components of $\widetilde{V}$), and $\Sigma_0$ is a finite set of $0$-dimensional singular vertices.

**Step 1: Uniformly Lipschitz radial vertex-collapse $R_\delta$ near $\Sigma_0$ via Birbrair's Hölder complexes.**
By Birbrair (*Houston J. Math.* 25 (1999), 453–472, Theorem 0.2) and Valette (*Illinois J. Math.* 49 (2005), 953–979), for each vertex $p \in \Sigma_0$, there is a small neighborhood $U_p \cap \widetilde{V}$ (pairwise disjoint across $p \in \Sigma_0$) that is semialgebraically bi-Lipschitz (in the inner metric, hence in the Euclidean metric since $\widetilde{V}$ is LNE!) to the canonical realization $X(\Gamma_p, \beta_p)$ of a finite Hölder complex $(\Gamma_p, \beta_p)$: a finite union of $2$-dimensional $\beta_e$-triangles
$$T_{\beta_e} = \{(r, t r^{\beta_e}) : 0 \le r \le r_0, \; 0 \le t \le 1\} \qquad (\beta_e \in \mathbb{Q}_{\ge 1})$$
and $1$-dimensional rays $[0, r_0]$, glued along their boundary arcs $\{t = 0\}$ and $\{t = 1\}$ preserving the radial coordinate $r \in [0, r_0]$ with all apices identified at $p$ ($r = 0$).

For $\delta > 0$ small ($3\delta < r_0$), let $\psi_\delta : [0, r_0] \to [0, r_0]$ be the piecewise-linear radial collapse:
$$\psi_\delta(r) := \begin{cases} 0 & \text{if } 0 \le r \le \frac{3}{2}\delta, \\ 3\bigl(r - \frac{3}{2}\delta\bigr) & \text{if } \frac{3}{2}\delta \le r \le \frac{9}{4}\delta, \\ r & \text{if } r \ge \frac{9}{4}\delta. \end{cases}$$
On each $\beta_e$-triangle $T_{\beta_e}$, define $R_\delta(r, t r^{\beta_e}) := (\psi_\delta(r), t \, \psi_\delta(r)^{\beta_e})$ (and $R_\delta(r) := \psi_\delta(r)$ on any $1$-dimensional ray). Since this agrees along all boundary arcs $\{t = 0\}$ and $\{t = 1\}$ (depending only on $r$) and equals the identity for $r \ge \frac{9}{4}\delta$, it glues with $\mathrm{id}$ outside $\bigcup_{p \in \Sigma_0} U_p$ to define a semialgebraic map $R_\delta : \widetilde{V} \to \widetilde{V}$.

On each $T_{\beta_e}$, the induced metric satisfies $ds^2 \asymp dr^2 + r^{2\beta_e} dt^2$ (since $\beta_e \ge 1$). Because $0 \le \psi_\delta(r) \le r$, $|\psi_\delta'(r)| \le 3$, and $\beta_e \ge 1$, we have
$$|d(\psi_\delta(r))|^2 + \psi_\delta(r)^{2\beta_e} dt^2 \le 9 \, dr^2 + r^{2\beta_e} dt^2.$$
Thus $R_\delta$ is uniformly Lipschitz on each $X(\Gamma_p, \beta_p)$ with Lipschitz constant independent of $\delta$. Pulling back via the fixed semialgebraic bi-Lipschitz homeomorphisms $U_p \cap \widetilde{V} \cong X(\Gamma_p, \beta_p)$ gives $\mathrm{Lip}(R_\delta) \le C_0$ uniformly in $\delta > 0$.

**Step 2: Semialgebraic Lipschitz neighborhood retraction $P_\delta$ onto $\widetilde{V}_\delta := \widetilde{V} \setminus \bigcup_{p \in \Sigma_0} \{r < \frac{1}{2}\delta\}$.**
Fix $\delta > 0$. On the compact subset $\Sigma_1^\delta := \Sigma_1 \setminus \bigcup_{p \in \Sigma_0} \{r < \frac{1}{2}\delta\}$ (a compact smooth $1$-manifold with boundary), finitely many smooth $2$-dimensional sheets $S_1, \dots, S_m$ meet along each connected component of $\Sigma_1^\delta$. Because $\widetilde{V}$ is **LNE**, no two distinct sheets $S_i, S_j$ can meet tangentially along $\Sigma_1^\delta$: if they met at angle $0$ at a point $q \in \Sigma_1^\delta$, then points $x_i \in S_i, x_j \in S_j$ at distance $s$ from $\Sigma_1^\delta$ with the same projection to $\Sigma_1^\delta$ would satisfy $d_{\mathrm{Eucl}}(x_i, x_j) = o(s)$ while $d_{\mathrm{inner}}(x_i, x_j) \ge c s$, contradicting LNE. By compactness of $\Sigma_1^\delta$, all pairwise angles between distinct sheets meeting along $\Sigma_1^\delta$ are bounded below by a constant $\alpha_0(\delta) > 0$.

Consequently, in normal-bundle coordinates $(q, w) \in \Sigma_1^\delta \times B_{\sigma_1}(0) \subset \Sigma_1^\delta \times \mathbb{R}^{M-1}$ around $\Sigma_1^\delta$, $\widetilde{V}$ is semialgebraically bi-Lipschitz to an open book whose fiber over $q$ is a star $K_m(q) = \bigcup_{j=1}^m \{t v_j(q) : t \ge 0\}$ of unit vectors $v_1(q), \dots, v_m(q) \in S^{M-2}$ with pairwise inner products $\langle v_i(q), v_j(q) \rangle \le \cos\alpha_0(\delta) < 1$ ($i \ne j$). On each Voronoi cone $C_j(q) := \{w : \langle w, v_j(q) \rangle = \max_i \langle w, v_i(q) \rangle\}$, let $\mu_1(w) := \langle w, v_j(q) \rangle$, $\mu_2(w) := \max_{i \ne j} \langle w, v_i(q) \rangle$, and $c_j(q) := \max_{i \ne j} \langle v_j(q), v_i(q) \rangle < 1$. The fiberwise map
$$r_q(w) := \frac{\max\bigl(0, \, \mu_1(w) - \max(0, \mu_2(w))\bigr)}{1 - \max(0, c_j(q))} \, v_j(q) \qquad (w \in C_j(q))$$
vanishes on every Voronoi boundary $C_j(q) \cap C_k(q)$ (where $\mu_1 = \mu_2$), satisfies $r_q(t v_j(q)) = t v_j(q)$ for all $t \ge 0$, and is globally Lipschitz and semialgebraic in $(q, w)$.

Away from the $\frac{1}{2}\sigma_1$-tube of $\Sigma_1^\delta$, the sheets of $\widetilde{V}_\delta$ are disjoint smooth $2$-manifolds (and any $1$-dimensional components are disjoint smooth $1$-manifolds), so nearest-point projection $\pi_{\mathrm{reg}}$ is smooth, semialgebraic, and Lipschitz on a $\sigma_2$-tube ($\sigma_2 \ll \sigma_1$). On the overlap $\{\frac{1}{2}\sigma_1 \le \mathrm{dist}(w, \Sigma_1^\delta) \le \sigma_1\} \cap U_{\sigma_2}(\widetilde{V}_\delta)$, each point $w$ lies near a unique sheet $S_j$, and both $r_q(w)$ and $\pi_{\mathrm{reg}}(w)$ lie in $S_j$ within $O(\sigma_2)$ of each other. Blending them with a semialgebraic $C^1$ cutoff $\chi(\mathrm{dist}(w, \Sigma_1^\delta))$ and applying $\pi_{\mathrm{reg}}$ yields a globally Lipschitz semialgebraic retraction $P_\delta : U_{\rho_1(\delta)}(\widetilde{V}_\delta) \to \widetilde{V}_\delta$ with $P_\delta|_{\widetilde{V}_\delta} = \mathrm{id}_{\widetilde{V}_\delta}$.

**Step 3: Gluing $P_\delta$ and $R_\delta$ into $\Pi_\delta : W_\delta \to \widetilde{V}$.**
Extend the Birbrair radial coordinate $r$ near each $p \in \Sigma_0$ to a Lipschitz semialgebraic function on a neighborhood of $p$ in $\mathbb{R}^M$ (agreeing with $r$ on $\widetilde{V}$). Choose $0 < \rho(\delta) \le \rho_1(\delta)$ sufficiently small that whenever $w \in U_{\rho(\delta)}(\widetilde{V})$ satisfies $r(w) \in [\delta, \frac{5}{4}\delta]$ near $p \in \Sigma_0$, we have $r(P_\delta(w)) < \frac{3}{2}\delta$. Set
$$W_\delta := U_{\rho(\delta)}(\widetilde{V}), \qquad \Pi_\delta(w) := \begin{cases} p & \text{if } r(w) \le \delta \text{ near } p \in \Sigma_0, \\ R_\delta(P_\delta(w)) & \text{otherwise.} \end{cases}$$
On the open overlap $\{\delta < r(w) < \frac{5}{4}\delta\}$, $r(P_\delta(w)) < \frac{3}{2}\delta$, so $R_\delta(P_\delta(w)) = p$ identically. Thus $\Pi_\delta : W_\delta \to \widetilde{V}$ is globally Lipschitz and semialgebraic on $W_\delta$, and $\Pi_\delta|_{\widetilde{V}} = R_\delta$. $\square$

### 2.4. Proof of Theorem 2.1

*Proof of Theorem 2.1.* Clearly (1) $\Rightarrow$ (2).

**Proof of (2) $\Rightarrow$ (3):** Suppose $1 \le p < d$ and $\pi_k(V, v_0) \ne 0$ for some $v_0 \in V$, where $k := \lfloor p \rfloor \in \{1, \dots, d-1\}$. Since $V$ is a compact semialgebraic set (hence a finite simplicial complex by Łojasiewicz's triangulation theorem), there exists a Lipschitz map $\varphi : S^k \to V$ representing a nontrivial element of $\pi_k(V, v_0)$. Define $u : B^d \subset B^{k+1} \times B^{d-k-1} \to V$ by $u(x', x'') := \varphi(x' / |x'|)$. Since $|\nabla u(x', x'')| \le \mathrm{Lip}(\varphi) / |x'|$ and $p < k + 1$, we have $u \in W^{1,p}(B^d, V)$. Suppose for contradiction that $u_n \in \mathrm{Lip}(\overline{B}^d, V)$ converges strongly to $u$ in $W^{1,p}(B^d, V)$. Since $p \ge k$, by Fubini's theorem there exists a sphere $S^k_r \times \{x''\} \subset B^d$ along which $u_n \to u$ strongly in $W^{1,p}(S^k_r, V)$, hence in $\mathrm{VMO}(S^k_r, V)$ (for $p = k$) or $C^0(S^k_r, V)$ (for $p > k$). By the Brezis–Nirenberg VMO homotopy stability theorem applied in a regular neighborhood $M \supset V$ deformation-retracting onto $V$, $u_n|_{S^k_r \times \{x''\}}$ is homotopic to $\varphi$ in $M$ (hence in $V$) for large $n$. Yet $u_n$ extends continuously to $B^{k+1}_r \times \{x''\} \to V$, forcing $[\varphi] = 0$ in $\pi_k(V, v_0)$, a contradiction.

**Proof of (3) $\Rightarrow$ (1):** Let $u \in W^{1,p}(B^d, V)$ and $\varepsilon > 0$. Since $B^d$ is connected and the finitely many connected components of $V$ have positive pairwise distance, $u$ maps a.e. into a single connected component $V_0$ of $V$; we may assume $V$ is connected. Let $\Phi : (V, d_{\mathrm{inner}}) \xrightarrow{\sim} (\widetilde{V}, d_{\mathrm{Eucl}})$ be the Birbrair–Mostowski LNE model with $L$-Lipschitz semialgebraic inverse $\Psi = \Phi^{-1} : \widetilde{V} \to V$. By Lemma 2.2(1), $\widetilde{u} := \Phi \circ u \in W^{1,p}(B^d, \widetilde{V})$.

Apply Theorem 2.3 to $\widetilde{V}$. We first verify that $R_\delta \circ \widetilde{u} \to \widetilde{u}$ strongly in $W^{1,p}(B^d, \widetilde{V})$ as $\delta \to 0^+$. Uniform convergence $R_\delta \to \mathrm{id}_{\widetilde{V}}$ gives $\|R_\delta \circ \widetilde{u} - \widetilde{u}\|_{L^p} \to 0$. Partition $B^d$ into $A_0 := \widetilde{u}^{-1}(\Sigma_0)$, $A_\delta := \widetilde{u}^{-1}(\{0 < \mathrm{dist}(y, \Sigma_0) < C_1 \delta\})$, and $B_\delta := \widetilde{u}^{-1}(\{\mathrm{dist}(y, \Sigma_0) \ge C_1 \delta\})$. On $B_\delta$, $R_\delta \circ \widetilde{u} = \widetilde{u}$, so $\nabla(R_\delta \circ \widetilde{u}) = \nabla \widetilde{u}$ a.e.; on $A_0$, since $\Sigma_0$ is finite, $\nabla \widetilde{u} = 0$ and $|\nabla(R_\delta \circ \widetilde{u})| \le C_0 |\nabla \widetilde{u}| = 0$ a.e.; on $A_\delta$, $|\nabla(R_\delta \circ \widetilde{u}) - \nabla \widetilde{u}| \le (C_0 + 1)|\nabla \widetilde{u}|$ a.e. Since $\bigcap_{\delta > 0} A_\delta = \emptyset$, absolute continuity of the Lebesgue integral gives
$$\|\nabla(R_\delta \circ \widetilde{u}) - \nabla \widetilde{u}\|_{L^p(B^d)}^p \le (C_0 + 1)^p \int_{A_\delta} |\nabla \widetilde{u}|^p \, dx \xrightarrow{\delta \to 0^+} 0.$$
By Lemma 2.2(2) applied to $\Psi$, $\Psi \circ R_\delta \circ \widetilde{u} \to \Psi \circ \widetilde{u} = u$ strongly in $W^{1,p}(B^d, V)$. Fix $\delta > 0$ small enough that
$$\|\Psi \circ R_\delta \circ \widetilde{u} - u\|_{W^{1,p}(B^d, \mathbb{R}^m)} < \frac{\varepsilon}{2}.$$

Now fix this $\delta > 0$ and consider the open neighborhood $W_\delta \supset \widetilde{V}$ and Lipschitz semialgebraic map $\Pi_\delta : W_\delta \to \widetilde{V}$ from Theorem 2.3. Choose a smooth compact $M$-manifold with boundary $M_\delta \subset \mathbb{R}^M$ (a semialgebraic regular neighborhood of $\widetilde{V}$, Durfee 1983) such that $\widetilde{V} \subset \mathrm{int}(M_\delta) \subset M_\delta \subset W_\delta$ and $M_\delta$ strong-deformation-retracts onto $\widetilde{V}$; in particular, $\pi_k(M_\delta) \cong \pi_k(\widetilde{V}) \cong \pi_k(V)$ for all $k \ge 0$.

- **Case $p \ge d$:** Standard mollification $w_n = \widetilde{u} * \phi_{1/n}$ (followed by polynomial approximation on $\overline{B}^d$) yields polynomial maps $w_n : \overline{B}^d \to \mathrm{int}(M_\delta) \subset W_\delta$ converging strongly to $\widetilde{u}$ in $W^{1,p}(B^d, \mathbb{R}^M)$ (since $\widetilde{u} \in C^0$ for $p > d$ and $\widetilde{u} \in \mathrm{VMO}$ for $p = d$, $\mathrm{dist}(w_n(x), \widetilde{V}) \to 0$ uniformly).
- **Case $1 \le p < d$ with $\pi_{\lfloor p \rfloor}(V) = 0$:** Form the smooth compact $(M + d + 2)$-dimensional **closed** manifold (without boundary, after smoothing corners)
  $$N_\delta := \partial\bigl(M_\delta \times B^{d+3}\bigr) \subset \mathbb{R}^{M + d + 3}.$$
  Because $M_\delta \times B^{d+3}$ deformation-retracts onto its $2$-dimensional core $\widetilde{V} \times \{0\}$ of codimension $M + d + 1 \ge d + 3$, general position implies that the inclusion $N_\delta \hookrightarrow M_\delta \times B^{d+3}$ induces an isomorphism $\pi_j(N_\delta) \xrightarrow{\sim} \pi_j(M_\delta) \cong \pi_j(V)$ for all $j \le d + 1$. In particular, $\pi_{\lfloor p \rfloor}(N_\delta) = 0$.
  Embed $\widetilde{u}$ into $N_\delta$ as $\widehat{u}(x) := (\widetilde{u}(x), e_1) \in M_\delta \times S^{d+2} \subset N_\delta$. By Bethuel (*Acta Math.* 167 (1991)) and Bousquet–Ponce–Van Schaftingen (*J. Eur. Math. Soc.* 17 (2015), Theorem 1.1) applied to the closed manifold $N_\delta$, there exist smooth maps $\widehat{w}_n \in C^\infty(\overline{B}^d, N_\delta)$ converging strongly to $\widehat{u}$ in $W^{1,p}(B^d, N_\delta)$. Projecting onto the first factor gives smooth maps $\mathrm{pr}_1 \circ \widehat{w}_n \in C^\infty(\overline{B}^d, M_\delta) \subset C^\infty(\overline{B}^d, W_\delta)$ converging strongly to $\widetilde{u}$ in $W^{1,p}(B^d, \mathbb{R}^M)$. Approximating each $\mathrm{pr}_1 \circ \widehat{w}_n$ in $C^1(\overline{B}^d, \mathbb{R}^M)$ by a polynomial $w_n$ with image in the open set $W_\delta$ yields polynomial maps $w_n : \overline{B}^d \to W_\delta$ converging strongly to $\widetilde{u}$ in $W^{1,p}(B^d, \mathbb{R}^M)$.

In both cases, since $F := \Psi \circ \Pi_\delta : W_\delta \to V$ is globally Lipschitz and semialgebraic on the compact closure $\overline{M'_\delta} \subset W_\delta$ containing all $w_n(\overline{B}^d)$ and $\widetilde{V}$, Lemma 2.2(2) yields
$$F \circ w_n = \Psi \circ \Pi_\delta \circ w_n \longrightarrow \Psi \circ \Pi_\delta \circ \widetilde{u} = \Psi \circ R_\delta \circ \widetilde{u} \quad \text{strongly in } W^{1,p}(B^d, V).$$
Choosing $n$ large enough that $\|F \circ w_n - \Psi \circ R_\delta \circ \widetilde{u}\|_{W^{1,p}} < \varepsilon/2$, the map $F \circ w_n \in \mathcal{S}^0(\overline{B}^d, V)$ satisfies $\|F \circ w_n - u\|_{W^{1,p}(B^d, \mathbb{R}^m)} < \varepsilon$. $\square$

---

## Part III. Adversarial Kill Log and Next External Frontiers

### 3.1. Adversarial Kill Log

1. **Killed Attempt — Embedding finite groups into prime dimension-drop algebras $Z_{p,q} \subset \mathcal{Z}$:** Attempting to match characters $q \, \chi_{\rho_0} = p \, \chi_{\rho_1}$ for $\gcd(p, q) = 1$ forces $p \mid m_\chi(\rho_0)$ for every irreducible character $\chi \in \widehat{H}$, leaving only $1$-dimensional characters. This led directly to the general **Projectionless Finite-Group Obstruction (Theorem 1.4)** for all unital projectionless $C^*$-algebras ($\mathcal{Z}$, $C^*_r(\mathbb{F}_n)$).
2. **Killed Attempt — Unconditional (UUMS) for arbitrary simple AH algebras with slow dimension growth:** When building blocks $p_{n,j} M_{d_{n,j}}(C(X_{n,j})) p_{n,j}$ have nontrivial vector bundles over $X_{n,j}$, constant functions do not automatically yield unital matrix subalgebras. Restricting to AT algebras (where bundles over $\mathbb{T}$ are trivial) or to real-rank-zero $\mathcal{Z}$-stable algebras via Rørdam's (2004) weak divisibility of $K_0(A)$ makes Corollary 1.3 completely rigorous.
3. **Killed Attempt — Naive LNR or Lipschitz $1$-connectedness on $\beta$-horns $H_\beta$ ($\beta > 1$):** Although $H_\beta = \{x^2 + y^2 = z^{2\beta}\}$ is LNE, any retraction onto $H_\beta$ (or null-homotopy of the circle at height $z$) must pass through the apex $0$, incurring Lipschitz blowup $\ge \frac{1}{2} z^{1-\beta} \to \infty$. Bypassing this by collapsing $\{r \le \frac{3}{2}\delta\}$ to $p$ *after* ambient retraction onto $\widetilde{V}_\delta$ yields a fixed $\delta$-dependent Lipschitz ambient map $\Pi_\delta : W_\delta \to \widetilde{V}$ with $\Pi_\delta|_{\widetilde{V}} = R_\delta$ uniformly Lipschitz.
4. **Killed Attempt — Replacing $M_\delta$ by its double $DM_\delta$ in Bethuel's theorem:** Doubling a manifold with boundary alters homotopy groups (e.g., $D(B^3) = S^3$ creates $\pi_3 \ne 0$). Passing instead to the high-codimension closed boundary $N_\delta = \partial(M_\delta \times B^{d+3})$ preserves $\pi_j$ for all $j \le d + 1$ while admitting a smooth retraction $\mathrm{pr}_1 : N_\delta \to M_\delta$.
5. **Killed Attempt — Invoking unrefined Lipschitz composition continuity in $W^{1,p}$:** Composition with an arbitrary Lipschitz map $\mathbb{R}^M \to \mathbb{R}^m$ ($M \ge 2$) is not strongly continuous in $W^{1,p}$ in general; Lemma 2.2(2) proves strong $W^{1,p}$-continuity specifically for *semialgebraic* Lipschitz maps using $C^1$-boundary-refined Whitney stratification and Stampacchia's lemma.

### 3.2. Next External Open Frontiers

1. **Constant-Free $\mathrm{Eq}^*(\mathcal{Z})$ and $\mathrm{Eq}^*(C^*_r(\mathbb{F}_2))$:** By Proposition 1.5, deciding whether $\mathcal{Z}$ or $C^*_r(\mathbb{F}_2)$ admits an atomless-at-$1$ unitary embedding of a finitely presented group with unsolvable word problem (or a non-group Diophantine encoding in positive contractions) is the sharp open frontier for projectionless simple $C^*$-algebras.
2. **Dimension $3$ Singular Semialgebraic Targets ($W^{1,p}(B^d, V)$, $\dim V = 3$):** Extending Theorem 2.1 to compact $3$-dimensional semialgebraic sets requires replacing Birbrair's (1999) $2$-dimensional Hölder-complex classification with a $3$-dimensional stratified collapse along both $0$-strata (isolated points with $2$-dimensional links that may themselves contain $\beta$-horns) and $1$-strata (curves along which $2$-dimensional cusp-sheets or $3$-dimensional horn-sheets meet).

---

## Verified External References

- **F. Bethuel** (1991), *The approximation problem for Sobolev maps between two manifolds*, Acta Mathematica 167, 153–206.
- **L. Birbrair** (1999), *Local bi-Lipschitz classification of 2-dimensional semialgebraic sets*, Houston Journal of Mathematics 25(3), 453–472.
- **L. Birbrair and T. Mostowski** (2000), *Normal embeddings of semialgebraic sets*, Michigan Mathematical Journal 47(1), 125–132.
- **B. Blackadar and M. Rørdam** (1992), *Extending states on preordered semigroups and the existence of quasitraces on $C^*$-algebras*, Journal of Algebra 152(1), 240–247.
- **P. Bousquet, A. C. Ponce, and J. Van Schaftingen** (2015), *Strong density for higher order Sobolev spaces into compact manifolds*, Journal of the European Mathematical Society 17(4), 763–817 (arXiv:1203.3721).
- **A. H. Durfee** (1983), *Neighborhoods of algebraic sets*, Transactions of the American Mathematical Society 276(2), 517–530.
- **G. A. Elliott and D. E. Evans** (1993), *The structure of the irrational rotation $C^*$-algebra*, Annals of Mathematics (2) 138(3), 477–501.
- **I. Goldbring and B. Hart** (2023), *The universal theory of the hyperfinite $\mathrm{II}_1$ factor is not computable*, Bulletin of Symbolic Logic / arXiv:2006.05629.
- **P. Hajłasz and A. Schikorra** (2014), *Lipschitz homotopy and density of Lipschitz mappings in Sobolev spaces*, Annales Academiæ Scientiarum Fennicæ. Mathematica 39, 593–604 (arXiv:1306.6502).
- **X. Jiang and H. Su** (1999), *On a simple unital projectionless $C^*$-algebra*, American Journal of Mathematics 121(2), 359–413.
- **M. Pimsner and D. Voiculescu** (1982), *K-groups of reduced crossed products by free groups*, Journal of Operator Theory 8, 131–156.
- **R. T. Powers** (1975), *Simplicity of the $C^*$-algebra associated with the free group on two generators*, Duke Mathematical Journal 42, 151–156.
- **M. Rørdam** (2004), *The stable and the real rank of $\mathcal{Z}$-absorbing $C^*$-algebras*, International Journal of Mathematics 15(10), 1065–1084 (arXiv:math/0408020).
- **A. M. Slobodskoi** (1981), *Unsolvability of the universal theory of finite groups*, Algebra and Logic 20(2), 139–156 (Russian original: *Algebra i Logika* 20(2), 207–230).
- **G. Valette** (2005), *Lipschitz triangulations*, Illinois Journal of Mathematics 49(3), 953–979.
