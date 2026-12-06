# Reverse Mathematics and Proof Complexity of Manin $R$-Equivalence

This chapter connects the arithmetic and descriptive-set-theoretic realizations of Manin $R$-equivalence in `EightManinClassTheorems/EightManinClassTheorems.md` and `UniversalManinREquivalence/UniversalRChains.md` with **Reverse Mathematics** ($\mathsf{RCA}_0, \mathsf{WKL}_0, \mathsf{ACA}_0, \mathsf{ATR}_0, \Pi^1_1\text{-}\mathsf{CA}_0$, following Simpson's *Subsystems of Second Order Arithmetic*) and **Proof Complexity** (Cook–Reckhow proof systems, Dehn functions, and Gödel speed-up).

A central methodological theme throughout is the sharp distinction between **unrelativized** statements (concerning a single fixed $\mathbb Q$-variety or even all finitely coded $\mathbb Q$-varieties) and **parameterized/relativized** statements (in which an arbitrary set $X \subseteq \mathbb N$ or an arbitrary countable field $K/\mathbb Q$ enters). Unrelativized existence principles for $R$-classes or real incidence uncountability yield exact single-set comprehension principles ($\exists 0'$ and $\exists \mathcal O$), which are strictly weaker than $\mathsf{ACA}_0$ and $\Pi^1_1\text{-}\mathsf{CA}_0$ (and incomparable with $\mathsf{WKL}_0$ and $\mathsf{ATR}_0$, respectively), whereas their natural parameterized counterparts yield exact equivalences with $\mathsf{ACA}_0$ and $\Pi^1_1\text{-}\mathsf{CA}_0$ over $\mathsf{RCA}_0$.

---

## Preliminaries on Formalization in $\mathsf{RCA}_0$

We work over the base system $\mathsf{RCA}_0$ of second-order arithmetic (recursive comprehension plus $\Sigma^0_1$-induction; Simpson, Ch. II).

1. **Countable fields and projective varieties.** A *countable field of characteristic zero* $K/\mathbb Q$ is coded by a set $K \subseteq \mathbb N$ together with functions $+_K, \cdot_K : K^2 \to K$ satisfying the field axioms and containing an isomorphic copy of $\mathbb Q$. By effective quantifier elimination for $\mathsf{ACF}_0$, the complete theory $\mathsf{ACF}_0 \cup \operatorname{Diag}(K)$ is $\Delta^0_1(K)$; hence the effective Henkin construction yields a countable algebraically closed extension $\overline{K} \supseteq K$ directly in $\mathsf{RCA}_0$. A *projective algebraic set* $X \subseteq \mathbb P^M_K$ is coded by a finite tuple of homogeneous polynomials $f_1, \dots, f_c \in K[x_0, \dots, x_M]$. Points of $X(K)$ are represented by normalized homogeneous coordinate vectors (first nonzero coordinate equal to $1$).
2. **Manin $R$-chains.** For $x, y \in X(K)$, a *$K$-rational $R$-chain* of length $\ell \ge 0$ and degree bound $D \ge 1$ from $x$ to $y$ consists of $\ell$ tuples of homogeneous polynomials $(P_{i,0}(s,t), \dots, P_{i,M}(s,t)) \in K[s,t]^{M+1}$ of common degree $d_i \le D$ ($1 \le i \le \ell$) such that: (i) each $f_k(P_{i,0}, \dots, P_{i,M})$ vanishes identically in $K[s,t]$; (ii) each tuple is basepoint-free over $\overline{K}$ (equivalently, $\bigvee_j P_{i,j}(0,1) \neq 0$ and $\gcd(P_{i,0}(1,t), \dots, P_{i,M}(1,t)) = 1$ in $K[t]$, checkable by the Euclidean algorithm in $K[t]$); and (iii) the endpoints match: $P_1(1,0) \propto x$, $P_\ell(0,1) \propto y$, and $P_i(0,1) \propto P_{i+1}(1,0)$ for $1 \le i < \ell$. Write $[a]_{R, X(K)}$ for the set of $p \in X(K)$ reachable from $a \in X(K)$ by a finite $K$-rational $R$-chain. The relation $p \in [a]_{R, X(K)}$ is uniformly $\Sigma^0_1(K)$ in the codes of $X, a, p$.
3. **Closed sets in $\mathbb R$.** Following Simpson §II.5, a *closed set* $F \subseteq \mathbb R$ is coded by a sequence of rational open intervals $(u_j, v_j)_{j \in \mathbb N}$ whose union is $\mathbb R \setminus F$. A closed set $P \subseteq \mathbb R$ is *perfect* if it has no isolated points.

---

## Theorem 1: Exact $\mathsf{ACA}_0$ Equivalence for Parameterized Manin $R$-Classes and Incidence Pullbacks, vs. Unrelativized Strength

### Statement

Let $Y/\mathbb Q$ with rational anchor $a \in Y(\mathbb Q)$ and the smooth proper family $L \subset Y^N \times E^2$ (over $E : y^2 = x^3 - 2$, $P = (3,5)$) be the fixed geometric data of `EightManinClassTheorems/EightManinClassTheorems.md` §1 and Appendix.

**(A) Exact $\mathsf{ACA}_0$ equivalence (parameterized/relativized).** There exists a single fixed smooth projective geometrically integral canonically polarized variety $V/\mathbb Q$ with a rational point $a_V \in V(\mathbb Q)$ such that, over $\mathsf{RCA}_0$, the following four assertions are equivalent:
1. $\mathsf{ACA}_0$.
2. For every countable field $K/\mathbb Q$, every smooth projective variety $X/K$, and every $a \in X(K)$, the Manin $R$-equivalence class $[a]_{R, X(K)}$ exists as a set.
3. For the single fixed variety $V/\mathbb Q$ and anchor $a_V \in V(\mathbb Q)$, for every countable field $K/\mathbb Q$, the Manin $R$-equivalence class $[a_V]_{R, V(K)}$ exists as a set.
4. For the single fixed variety $Y^N/\mathbb Q$ and family $L \subset Y^N \times E^2$, for every set $X \subseteq \mathbb N$, the pullback incidence set
   $$I_L(X) = \bigl\{n \in \mathbb N : \exists k \in X,\; L_{kP, nP}(\mathbb Q) \cap [a^N]_{R, Y^N(\mathbb Q)} \neq \varnothing\bigr\}$$
   exists as a set.

**(B) Sharp separation for unrelativized $\mathbb Q$-varieties.** Over $\mathsf{RCA}_0$, the following three assertions are equivalent:
1. The halting set $0'$ exists.
2. For the single fixed variety $Y/\mathbb Q$ and anchor $a \in Y(\mathbb Q)$, the $R$-equivalence class $[a]_{R, Y(\mathbb Q)}$ exists as a set.
3. For *every* smooth projective variety $X/\mathbb Q$ and every $a \in X(\mathbb Q)$, the $R$-equivalence class $[a]_{R, X(\mathbb Q)}$ exists as a set.

Moreover, these three assertions are **strictly weaker than $\mathsf{ACA}_0$** and **incomparable with $\mathsf{WKL}_0$** over $\mathsf{RCA}_0$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, §1 (the universal incidence family $L \subset Y^N \times E^2$) and Appendix (the Fermat hypersurface $D$ without rational curves through $p$ via De Bondt's Wronskian proof, the smooth envelope construction, and the universal word-problem readout on $j : E^8 \to Y$).
- `UniversalManinREquivalence/UniversalRChains.md`, §2–3 (the unconditional two-cone construction with equator $W$ and its bipartite graph metric).
- Simpson, *Subsystems of Second Order Arithmetic*, Lemma III.1.3 (equivalence of $\mathsf{ACA}_0$ with range existence for injections), Ch. II (formalization of countable fields and $\mathsf{RCA}_0$), and the Low Basis Theorem / $\omega$-model separations.
- Matiyasevich / Gaifman–Dimitracopoulos (formalization of the DPRM theorem in $I\Delta_0 + \mathrm{Exp} \subseteq \mathsf{RCA}_0$).

### Proof

#### Construction of the fixed variety $V/\mathbb Q$

Let $E/\mathbb Q$ be the elliptic curve $y^2 = x^3 - 2$ with origin $O$. Let $\widetilde{C}/\mathbb Q$ be the smooth projective hyperelliptic curve of genus $2$ with affine model $y^2 = u^6 - 2$, equipped with the finite degree-$2$ morphism $\psi : \widetilde{C} \to E$ given on affine points by $\psi(u, y) = (u^2, y)$ and sending the two rational points $\infty_+, \infty_- \in \widetilde{C}(\mathbb Q)$ to $O \in E(\mathbb Q)$. For every field $K/\mathbb Q$ and every affine point $p = (x, y) \in E(K)$, we have $p \in \psi(\widetilde{C}(K))$ if and only if $x \in K^2$.

Apply the unconditional two-cone construction of `UniversalManinREquivalence/UniversalRChains.md` §2 to $W = \widetilde{C}$ with $f : \widetilde{C} \to E$ the constant morphism $O$ and $g = \psi : \widetilde{C} \to E$. This produces a reduced geometrically connected projective surface $Z \subset \mathbb P^m_{\mathbb Q}$ formed by gluing the left cone (apex $E_L \cong E$, equator $\widetilde{C}$, projection $f$) and the right cone (apex $E_R \cong E$, equator $\widetilde{C}$, projection $g$) along $\widetilde{C}$. Now embed $Z$ as the scheme-theoretic fibre over $p = (1 : \dots : 1)$ of a smooth projective geometrically integral canonically polarized variety $V \subset \mathbb P^m \times D$ over $\mathbb Q$, using the smooth envelope construction of `EightManinClassTheorems/EightManinClassTheorems.md` Appendix (with $D \subset \mathbb P^{N+1}$ the Fermat hypersurface $X_1^d + \dots + X_{N+1}^d = (N+1)X_{N+2}^d$, $d > (N+2)N$, $N > c + m + 5$). Let $a_V = O_L \in E_L(\mathbb Q) \subset V(\mathbb Q)$ and let $j_R : E \hookrightarrow V$ be the closed immersion of the right apex $E_R$.

**Lemma 1.1 ($\mathsf{RCA}_0$).** *For every countable field $K/\mathbb Q$ and every affine point $p = (x, y) \in E(K)$,*
$$j_R(p) \in [a_V]_{R, V(K)} \quad \Longleftrightarrow \quad x \in K^2.$$

*Proof of Lemma 1.1 in $\mathsf{RCA}_0$.* ($\Leftarrow$) If $x = u^2$ with $u \in K$, then $w = (u, y) \in \widetilde{C}(K)$, and the left ruling line from $a_V = O_L$ to $w$ followed by the right ruling line from $w$ to $j_R(p) = p_R$ gives an explicit two-step $K$-rational $R$-chain in $V(K)$.

($\Rightarrow$) Form a countable algebraically closed extension $\overline{K} \supseteq K$ in $\mathsf{RCA}_0$ via $\mathsf{ACF}_0$-quantifier elimination. We verify in $\mathsf{RCA}_0$ that:
1. Every morphism $\varphi : \mathbb P^1_{\overline{K}} \to D_{\overline{K}}$ passing through $p = (1 : \dots : 1)$ is constant: this is De Bondt's Wronskian argument (`EightManinClassTheorems/EightManinClassTheorems.md`, Appendix), which uses only polynomial gcd, formal differentiation, Wronskian determinants, and degree bounds in $\overline{K}[t]$.
2. Every morphism $\varphi : \mathbb P^1_{\overline{K}} \to E_{\overline{K}}$ is constant: write affine coordinates $x(t) = f/h^2$, $y(t) = g/h^3$ with $f, g, h \in \overline{K}[t]$ coprime, so $f^3 - 2h^6 - g^2 = 0$. If not all constant, Mason–Stothers for polynomials in $\overline{K}[t]$ (proved directly from the Wronskian $(f^3)'(-2h^6) - f^3(-2h^6)'$) yields $M := \max(3\deg f, 6\deg h, 2\deg g) < \deg\operatorname{rad}(fgh) \le \deg f + \deg g + \deg h \le (\tfrac{1}{3} + \tfrac{1}{6} + \tfrac{1}{2})M = M$, a contradiction.
3. Consequently, by $\Sigma^0_1$-induction on the length $\ell$ of any $K$-rational $R$-chain starting at $a_V \in Z(K)$, every component $\varphi_i : \mathbb P^1_K \to V_K$ projects constantly to $p \in D(K)$ and hence factors through $Z_K$. By integrality of $\mathbb P^1_{\overline{K}}$, each $\varphi_i$ lies in one cone; its projection to the apex $E$ is constant by (2), and if it is not contained in the apex, its projection to $\widetilde{C}$ extends across the finitely many apex preimages and is constant because $\psi : \widetilde{C} \to E$ is finite and $\mathbb P^1_{\overline{K}} \to E_{\overline{K}}$ is constant. Thus each step moves at most one edge in the bipartite graph on $E_L(K) \sqcup E_R(K)$ with edges $(f(w), g(w)) = (O_L, \psi(w)_R)$ for $w \in \widetilde{C}(K)$. Since $f$ is constant at $O_L$, this bipartite graph is a star centered at $O_L$ with leaves $\{\psi(w)_R : w \in \widetilde{C}(K)\}$. Hence $j_R(p) \in [a_V]_{R, V(K)}$ forces $p \in \psi(\widetilde{C}(K))$, so $x \in K^2$. $\blacksquare$

#### Proof of Part (A)

- **(1) $\Rightarrow$ (2) and (1) $\Rightarrow$ (4):** For any countable field $K/\mathbb Q$, projective variety $X/K$, and $a \in X(K)$, membership $p \in [a]_{R, X(K)}$ is $\Sigma^0_1(K)$, so $[a]_{R, X(K)}$ exists by $\mathsf{ACA}_0$. Similarly, $n \in I_L(X) \iff \exists k\, (k \in X \land L_{kP, nP}(\mathbb Q) \cap [a^N]_{R, Y^N(\mathbb Q)} \neq \varnothing)$ is $\Sigma^0_1(X)$, so $I_L(X)$ exists by $\mathsf{ACA}_0$.
- **(2) $\Rightarrow$ (3):** Immediate specialization to $X = V_K$ and $a = a_V$.
- **(3) $\Rightarrow$ (1):** By Simpson's Lemma III.1.3, over $\mathsf{RCA}_0$ it suffices to show that the range of every injection $f : \mathbb N \to \mathbb N$ exists. Let $f : \mathbb N \to \mathbb N$ be an injection. Define the countable field $L_0/\mathbb Q$ to be the fraction field of the integral domain $\bigotimes_{n \in \mathbb N} \mathbb Q[x_n, y_n]/(y_n^2 - x_n^3 + 2)$ (the function field of countably many independent copies of $E$); $L_0$ has a primitive recursive field presentation with independent $L_0$-points $p_n = (x_n, y_n) \in E(L_0)$.

  Now define a field extension $K = L_0(\{\sqrt{x_{f(m)}} : m \in \mathbb N\})$ by taking its elements to be finite formal $L_0$-linear combinations $\sum_{S} c_S e_S$, indexed by finite subsets $S \subset \mathbb N$, with multiplication determined by
  $$e_{S_1} \cdot e_{S_2} = \left(\prod_{m \in S_1 \cap S_2} x_{f(m)}\right) e_{S_1 \triangle S_2}.$$
  Because $f$ is injective, the indices $f(m)$ are pairwise distinct. We verify in $\mathsf{RCA}_0$ that $K$ is a field (with operations $\Delta^0_1(f)$): every nonzero element lies in a finite-dimensional subalgebra $K_F = \operatorname{span}_{L_0}\{e_S : S \subseteq F\}$ for a finite $F \subset \mathbb N$. We prove by finite induction on $|F|$ that $K_F$ is a field and that $x_n \notin K_F^2$ whenever $n \notin f(F)$. For the inductive step, if $m \notin F$ and $n = f(m) \notin f(F)$, suppose $u^2 = x_n$ in $K_F$. Applying the $L_0$-automorphisms $\sigma_r(e_S) = (-1)^{|S \cap \{r\}|} e_S$ ($r \in F$) shows that $u$ must be a single term $c e_S$ ($c \in L_0$, $S \subseteq F$), giving $c^2 \alpha = x_n$ where $\alpha = \prod_{r \in S} x_{f(r)}$ lies in the fraction field $F_n$ of the variables $(x_k, y_k)_{k \neq n}$. Writing $c = (A(x_n) + B(x_n) y_n)/D(x_n)$ with $A, B, D \in F_n[x_n]$, we get $\alpha (A^2 + B^2(x_n^3 - 2)) = x_n D^2$ and $2\alpha A B = 0$. If $B = 0$, $\alpha A^2 = x_n D^2$ contradicts parity of $\deg_{x_n}$. If $A = 0$, $\alpha B^2(x_n^3 - 2) = x_n D^2$ contradicts parity of the order of vanishing at $x_n = 0$ (even on the left, odd on the right). Hence $K_F[\sqrt{x_{f(m)}}] = K_{F \cup \{m\}}$ is a field, and division in $K_F$ is computable by linear algebra over $L_0$.

  This same induction proves that for every $n \in \mathbb N$, $x_n \in K^2 \iff n \in \operatorname{ran}(f)$. By (3), the set $[a_V]_{R, V(K)}$ exists. By Lemma 1.1,
  $$n \in \operatorname{ran}(f) \iff x_n \in K^2 \iff j_R(p_n) \in [a_V]_{R, V(K)},$$
  which is $\Delta^0_1([a_V]_{R, V(K)} \oplus f)$. Hence $\operatorname{ran}(f)$ exists in $\mathsf{RCA}_0$, proving $\mathsf{ACA}_0$.

- **(4) $\Rightarrow$ (1):** Let $f : \mathbb N \to \mathbb N$ be any total function. Choose a primitive recursive strictly increasing function $g : \mathbb N \to \mathbb N$ such that for every $z = \langle m, n \rangle \in \mathbb N$, $g(z)$ is an index of the singleton c.e. set $W_{g(\langle m, n \rangle)} = \{n\}$ in the standard effective enumeration $(W_e)_{e \ge 0}$ realized by $L$. Since $g$ is strictly increasing and primitive recursive, the set
  $$X = \bigl\{k \in \mathbb N : \exists m, n < k\, \bigl(k = g(\langle m, n \rangle) \land f(m) = n\bigr)\bigr\}$$
  is $\Delta^0_1(f)$ and therefore exists in $\mathsf{RCA}_0$.

  We note that the equivalence $L_{kP, nP}(\mathbb Q) \cap [a^N]_{R, Y^N(\mathbb Q)} \neq \varnothing \iff n \in W_k$ is provable in $\mathsf{RCA}_0$: the DPRM theorem is provable in $\mathsf{RCA}_0$, the forward construction of an $R$-chain from an integer solution uses $\Sigma^0_1$-induction on the finite powers of $T^{\pm 1}$, and the reverse direction uses only De Bondt's Wronskian proof on $D$, Mason–Stothers on $E$, and Nagell–Lutz for $P = (3,5)$ (all elementary polynomial/integer algebra in $\mathsf{RCA}_0$). Therefore, by (4), $I_L(X)$ exists, and
  $$n \in I_L(X) \iff \exists k \in X\, (n \in W_k) \iff \exists m \in \mathbb N\, (n \in W_{g(\langle m, f(m) \rangle)}) \iff \exists m \in \mathbb N\, (f(m) = n),$$
  so $I_L(X) = \operatorname{ran}(f)$. By Simpson's Lemma III.1.3, $\mathsf{ACA}_0$ holds.

#### Proof of Part (B)

- **(1) $\Rightarrow$ (3):** Every projective variety $X/\mathbb Q$ and point $a \in X(\mathbb Q)$ is coded by a single natural number. Hence $p \in [a]_{R, X(\mathbb Q)}$ is $\Sigma^0_1$ with only number parameters, so it is $\Delta^0_1(0')$ and exists by $\Delta^0_1$-comprehension from $0'$.
- **(3) $\Rightarrow$ (2):** Immediate.
- **(2) $\Rightarrow$ (1):** By `EightManinClassTheorems/EightManinClassTheorems.md` Appendix (and its elementary verification in $\mathsf{RCA}_0$ via De Bondt's Wronskian proof on $D$, Mason–Stothers on $E$, and determinant cancellation on $B_0 = E^8$), for the universal word-problem group $G$ there is a primitive recursive reduction $e \mapsto w_e \in F_r$ such that $e \in 0' \iff j(A_{w_e} b) \in [a]_{R, Y(\mathbb Q)}$ (provable in $\mathsf{RCA}_0$ via Britton's lemma for HNN extensions / DPRM). Hence $0'$ is $\Delta^0_1([a]_{R, Y(\mathbb Q)})$ and exists in $\mathsf{RCA}_0$.
- **Model-theoretic separations:** In the $\omega$-model $\Delta^0_2 = \{A \subseteq \mathbb N : A \le_T 0'\}$, we have $\Delta^0_2 \models \mathsf{RCA}_0 + \exists 0'$, while $\Delta^0_2 \not\models \mathsf{ACA}_0$ (since $0'' \notin \Delta^0_2$) and $\Delta^0_2 \not\models \mathsf{WKL}_0$ (a $0'$-computable infinite binary tree with no $0'$-computable path exists by relativizing Kleene's tree to $0'$). Conversely, by the Low Basis Theorem (iterated to build a Scott set of low sets), there is an $\omega$-model $\mathcal M \models \mathsf{WKL}_0$ in which every set is low, hence $0' \notin \mathcal M$. Thus $\exists 0'$ is strictly weaker than $\mathsf{ACA}_0$ and incomparable with $\mathsf{WKL}_0$ over $\mathsf{RCA}_0$. $\square$

### Why New

This theorem gives the first exact reverse-mathematical calibration of Manin $R$-equivalence, and cleanly resolves the dichotomy between fixed-field/unrelativized varieties (which are equivalent to $\exists 0'$, strictly below $\mathsf{ACA}_0$ and incomparable with $\mathsf{WKL}_0$) and parameterized families or varying countable fields (which are equivalent to $\mathsf{ACA}_0$). In particular, constructing the unconditional star-graph variety $V/\mathbb Q$ with hyperelliptic equator $\widetilde{C} : y^2 = u^6 - 2 \to E$ realizes $\mathsf{ACA}_0$ from a *single fixed* smooth projective variety over $\mathbb Q$ as the base field $K/\mathbb Q$ varies.

### Weakest Step

The proof of (4) $\Rightarrow$ (1) and (2) $\Rightarrow$ (1) relies on the formalization of the DPRM theorem (and Britton's lemma for the universal group $G$) inside $\mathsf{RCA}_0$. While DPRM is well-known to be provable in $I\Delta_0 + \mathrm{Exp} \subset \mathsf{RCA}_0$ (Gaifman–Dimitracopoulos 1982), and for (4) $\Rightarrow$ (1) one only needs DPRM for the specific primitive recursive family of singleton sets $W_{g(\langle m,n \rangle)} = \{n\}$, writing out the full arithmetization of the fixed Diophantine circuit for $L$ is omitted and cited from the standard literature.

---

## Theorem 2: Exact $\Pi^1_1\text{-}\mathsf{CA}_0$ Equivalence for Cantor–Bendixson Decomposition of Real Manin Incidence Closures, vs. Unrelativized Strength

### Statement

Let $L \subset Y^N \times E^2$ be the fixed smooth proper family of `EightManinClassTheorems/EightManinClassTheorems.md` §1 and §6. For any set $X \subseteq \mathbb N$, define its real Manin incidence readout and real closure
$$H_L(X) = \bigl\{x(nP) : n \ge 1,\; \exists k \in X,\; L_{kP, nP}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \neq \varnothing\bigr\} \subset \mathbb R, \qquad K_L(X) = \overline{H_L(X)}^{\,\mathbb R}.$$
For a single parameter $e \in \mathbb N$, write $H_e = H_L(\{e\})$ and $K_e = K_L(\{e\}) = \overline{H_e}^{\,\mathbb R}$ as in `EightManinClassTheorems/EightManinClassTheorems.md` §6.

**(A) Exact $\Pi^1_1\text{-}\mathsf{CA}_0$ equivalence (parameterized/relativized).** Over $\mathsf{RCA}_0$, the following are equivalent:
1. $\Pi^1_1\text{-}\mathsf{CA}_0$.
2. (**Cantor–Bendixson for real Manin incidence closures**) For every set $X \subseteq \mathbb N$, the closure $K_L(X)$ admits a decomposition $K_L(X) = P \cup C$, where $P \subseteq \mathbb R$ is a closed perfect set (coded as a closed set) and $C = \{z_j : j \in \mathbb N\}$ is a countable sequence of reals.

**(B) Sharp separation for the unrelativized family.** Consider the assertion $(\mathrm{Unc}_L)$: *there exists a set $U_L \subseteq \mathbb N$ such that for all $e \in \mathbb N$, $e \in U_L$ if and only if $K_e$ is uncountable (i.e., $K_e$ is not contained in any countable sequence of reals; equivalently, in $\mathrm{ARITH}(\mathcal O)$, $K_e$ admits a Cantor scheme of closed rational intervals meeting $H_e$).* Over $\mathsf{RCA}_0$:
1. $(\mathrm{Unc}_L)$ implies the existence of Kleene's $\mathcal O$ (the complete $\Pi^1_1$ set of computable well-founded trees).
2. $(\mathrm{Unc}_L)$ is **not provable in $\mathsf{ATR}_0$** (in fact, it fails in $\mathrm{HYP}$ and in an $\omega$-model of $\mathsf{ATR}_0$).
3. $(\mathrm{Unc}_L)$ is **strictly weaker than $\Pi^1_1\text{-}\mathsf{CA}_0$** (it holds in the $\omega$-model $\mathrm{ARITH}(\mathcal O)$, which satisfies $\mathsf{ACA}_0$ and fails $\Delta^1_1\text{-}\mathsf{CA}_0$, $\mathsf{ATR}_0$, and $\Pi^1_1\text{-}\mathsf{CA}_0$).

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, §1 and §6 (the $\Sigma^1_1$-complete ternary-block tree coding $E_T \subset (2,3)$ and elliptic approximation of $\overline{E_T}$ by $H_e$).
- Simpson, *Subsystems of Second Order Arithmetic*, Lemma VI.1.1 (reduction of $\Pi^1_1\text{-}\mathsf{CA}_0$ to existence of $\{k : T_k \text{ has an infinite path}\}$ for sequences of trees), Theorem VI.1.6 (Cantor–Bendixson theorem in $\Pi^1_1\text{-}\mathsf{CA}_0$), Theorem II.4.9 (Cantor's uncountability theorem in $\mathsf{RCA}_0$), and Ch. VIII ($\omega$-models of $\mathsf{ATR}_0$).
- Gandy's Basis Theorem (1960) and Kleene's Basis Theorem (1955) for $\Sigma^1_1$ classes.

### Proof

#### Elementary density lemma in $\mathsf{RCA}_0$

**Lemma 2.1 ($\mathsf{RCA}_0$).** *For every $M \in \mathbb N$ and every nonempty rational open interval $(u, v) \subset (2, 3)$, there exists $n > M$ such that $x(nP) \in (u, v)$.*

*Proof of Lemma 2.1 in $\mathsf{RCA}_0$.* On the real circle $E(\mathbb R) : y^2 = x^3 - 2$, $P = (3,5)$ has infinite order by Nagell–Lutz (provable in $\mathsf{RCA}_0$). Given $\varepsilon = (v - u)/4 > 0$, partition the compact real locus $E(\mathbb R)$ into finitely many rational arcs of diameter $< \delta$ (chosen using the uniform continuity of the algebraic addition map on the compact curve $E(\mathbb R)$ so that points within $\delta$ have $x$-coordinates within $\varepsilon$). By the finite pigeonhole principle in $\mathsf{RCA}_0$, there exist $1 \le i < j$ such that $iP$ and $jP$ lie in the same arc; hence $d := j - i \ge 1$ satisfies $dP \neq O$ and $dP$ lies within $\delta$ of $O$. The multiples $m(dP)$ ($m = 1, 2, \dots$) step around the circle in steps of size $< \delta$ and therefore enter every arc of diameter $\ge \delta$ infinitely often; in particular, for some $m$ with $md > M$, $x(mdP) \in (u, v)$. $\blacksquare$

#### Proof of Part (A)

- **(1) $\Rightarrow$ (2):** Assume $\Pi^1_1\text{-}\mathsf{CA}_0$ (which includes $\mathsf{ACA}_0$). Given $X \subseteq \mathbb N$, the set $I_L(X) = \{n \in \mathbb N : \exists k \in X,\, L_{kP, nP}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \neq \varnothing\}$ exists by $\mathsf{ACA}_0$ (note that over $\mathbb R$, $L_{kP, nP}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \neq \varnothing \iff n \in W_k$ is $\Sigma^0_1$ by `EightManinClassTheorems/EightManinClassTheorems.md` §1). By $\mathsf{ACA}_0$ again, the set of rational open intervals $(u, v)$ disjoint from $H_L(X)$ is $\Pi^0_1(I_L(X))$ and hence exists, giving a closed-set code for $K_L(X)$. Applying the Cantor–Bendixson theorem in $\Pi^1_1\text{-}\mathsf{CA}_0$ (Simpson, Theorem VI.1.6) yields $K_L(X) = P \cup C$ with $P$ closed perfect and $C$ countable.

- **(2) $\Rightarrow$ (1):** Assume (2) over $\mathsf{RCA}_0$. First observe that for any set $A \subseteq \mathbb N$, using the primitive recursive strictly increasing index function $g$ with $W_{g(n)} = \{n\}$ from Theorem 1, the set $\widetilde{A} = \{g(n) : n \in A\}$ is $\Delta^0_1(A)$ (hence exists in $\mathsf{RCA}_0$) and satisfies $I_L(\widetilde{A}) = A$, so $K_L(\widetilde{A}) = \overline{\{x(nP) : n \ge 1,\, n \in A\}}^{\,\mathbb R}$. Thus (2) provides a Cantor–Bendixson decomposition for $K_A := \overline{\{x(nP) : n \ge 1,\, n \in A\}}^{\,\mathbb R}$ for every $A \subseteq \mathbb N$.

  **Step 1: (2) $\Rightarrow$ $\mathsf{ACA}_0$.** Let $f : \mathbb N \to \mathbb N$ be an injection. Define pairwise disjoint closed rational intervals $I_k = [a_k, b_k] \subset (2, 3)$ converging to $2$ by $a_k = 2 + 3 \cdot 2^{-k-3}$ and $b_k = 2 + 4 \cdot 2^{-k-3}$ (so $b_{k+1} < a_k$). Inside each $\operatorname{int}(I_k)$, fix a standard computable middle-thirds Cantor set $Q_k \subset \operatorname{int}(I_k)$ with left endpoint $q_k := (a_k + b_k)/2$. Construct a set $A \subseteq \mathbb N$ in stages $s = 1, 2, \dots$: at stage $s$, for each $m \le s$ and each of the $2^s$ rational endpoints $z$ of the stage-$s$ intervals of $Q_{f(m)}$, use Lemma 2.1 to pick the least integer $n$ strictly greater than all previously chosen integers such that $x(nP) \in \operatorname{int}(I_{f(m)})$ and $|x(nP) - z| < 2^{-s}$, and place $n$ in $A$. Because the chosen $n$'s are strictly increasing, $A$ is $\Delta^0_1(f)$ and exists in $\mathsf{RCA}_0$.

  Apply (2) to $K_A$, obtaining $K_A = P \cup C$ where $\mathbb R \setminus P = \bigcup_{j \in \mathbb N} (u_j, v_j)$ and $C = \{z_j : j \in \mathbb N\}$.
  - If $k \notin \operatorname{ran}(f)$, then $H_A \cap I_k = \varnothing$, so $K_A \cap I_k = \varnothing$, hence $q_k \notin P$.
  - If $k \in \operatorname{ran}(f)$, then $Q_k \subseteq K_A \cap I_k$. For every $\varepsilon > 0$, $Q_k \cap (q_k - \varepsilon, q_k + \varepsilon)$ contains a homeomorphic copy of $2^{\mathbb N}$, which cannot be contained in the countable sequence $C$ (by Cantor's diagonalization in $\mathsf{RCA}_0$, Simpson Theorem II.4.9); hence $P \cap (q_k - \varepsilon, q_k + \varepsilon) \neq \varnothing$. Since $P$ is closed, $q_k \in P$.

  Therefore $k \notin \operatorname{ran}(f) \iff q_k \notin P \iff \exists j\, (q_k \in (u_j, v_j))$, which is $\Sigma^0_1(P)$. Since $\operatorname{ran}(f)$ is $\Sigma^0_1(f)$, $\operatorname{ran}(f)$ is $\Delta^0_1(P \oplus f)$ and exists in $\mathsf{RCA}_0$. By Simpson's Lemma III.1.3, $\mathsf{ACA}_0$ holds.

  **Step 2: (2) + $\mathsf{ACA}_0$ $\Rightarrow$ $\Pi^1_1\text{-}\mathsf{CA}_0$.** By Simpson's Lemma VI.1.1, it suffices to show that for every sequence of trees $(T_k)_{k \in \mathbb N}$ with $T_k \subseteq \mathbb N^{<\mathbb N}$, the set $S = \{k \in \mathbb N : T_k \text{ has an infinite path}\}$ exists. For each $k \in \mathbb N$, inside $I_k = [a_k, b_k]$ choose a computable sequence of pairwise disjoint closed rational subintervals $I_{k, m} \subset (a_k, b_k)$ ($m \ge 1$) converging to the left endpoint $a_k$. In each $\operatorname{int}(I_{k, m})$, embed the finite-code set $E_{T_k}^{(m)}$ of `EightManinClassTheorems/EightManinClassTheorems.md` §6 via an affine rescaling $\alpha_{k, m} : [0, 1] \to \operatorname{int}(I_{k, m})$: every node $\sigma \in T_k$ coupled with every binary word $\tau \in \{0, 1\}^{|\sigma|}$ is sent to the ternary sequence in $\{0, 2\}^{\mathbb N}$ whose $j$-th block is $0^{\sigma_j} 2 (2\tau_j)$, followed by zeros forever.

  Construct $A \subseteq \mathbb N$ in stages $s = 1, 2, \dots$: at stage $s$, for all $k, m \le s$, all $\sigma \in T_k$ of length $\le s$ with entries $\le s$, and all $\tau \in \{0, 1\}^{|\sigma|}$, use Lemma 2.1 to pick the least $n$ strictly greater than all previously chosen integers such that $x(nP) \in \operatorname{int}(I_{k, m})$ and $|x(nP) - \alpha_{k, m}(\sigma, \tau)| < 2^{-s}$, and place $n$ in $A$. Again $A$ is $\Delta^0_1((T_k))$ and exists in $\mathsf{RCA}_0$. Notice that $K_A \cap I_k = \{a_k\} \cup \bigcup_{m \ge 1} (K_A \cap I_{k, m})$, and for each $k, m$, $K_A \cap I_{k, m}$ lies in $\overline{E_{T_k}^{(m)}} \cup \{x(nP) : n \in A\}$.

  Apply (2) to $K_A$, obtaining $K_A = P \cup C$ with $\mathbb R \setminus P = \bigcup_{j \in \mathbb N} (u_j, v_j)$. We claim that for every $k \in \mathbb N$:
  $$T_k \text{ has an infinite path} \quad \Longleftrightarrow \quad a_k \in P.$$
  - ($\Rightarrow$) If $f \in \mathbb N^{\mathbb N}$ is an infinite path through $T_k$, then for every $m \ge 1$, the map $g \mapsto \alpha_{k, m}(f, g)$ embeds $2^{\mathbb N}$ continuously and injectively into $\overline{E_{T_k}^{(m)}} \subseteq K_A \cap I_{k, m}$. By Cantor's diagonalization in $\mathsf{RCA}_0$, there is a point $p_{k, m} \in (K_A \cap I_{k, m}) \setminus C \subseteq P \cap I_{k, m}$. Since $I_{k, m} \to a_k$ and $P$ is closed, $a_k \in P$.
  - ($\Leftarrow$) Suppose $a_k \in P$. Since $P$ is perfect, $a_k$ is not isolated in $P$, so $P$ meets $I_{k, m}$ for some $m \ge 1$. Because $I_{k, m}$ is clopen in $K_A$, $P' := P \cap I_{k, m}$ is a nonempty closed perfect subset of $\overline{E_{T_k}^{(m)}} \cup \{x(nP) : n \in A\}$. Using $\mathsf{ACA}_0$ (which includes Heine–Borel / $\mathsf{WKL}_0$), for any closed rational interval $J$ the predicate $P' \cap J \neq \varnothing$ is equivalent to $\forall M\, (J \not\subseteq \bigcup_{j < M} (u_j, v_j))$, which is $\Pi^0_1(P')$. Enumerate the countable set $D = \{x(nP) : n \in A\} \cup E_{T_k}^{(m)} = \{d_0, d_1, \dots\}$. Using $(P')'$ (available in $\mathsf{ACA}_0$), inductively choose nested closed rational intervals $J_0 \supset J_1 \supset \dots$ with $\operatorname{diam}(J_s) \le 2^{-s}$, $P' \cap \operatorname{int}(J_s) \neq \varnothing$, and $d_s \notin J_s$ (possible since $P'$ has no isolated points). The unique point $r \in \bigcap_s J_s$ lies in $P' \setminus D \subseteq \overline{E_{T_k}^{(m)}} \setminus E_{T_k}^{(m)}$. Parsing the ternary expansion of $\alpha_{k, m}^{-1}(r) \in \{0, 2\}^{\mathbb N}$ (as in `EightManinClassTheorems/EightManinClassTheorems.md` §6) extracts an infinite sequence of blocks whose natural-number lengths form an infinite path through $T_k$.

  Thus $k \in S \iff a_k \in P \iff \forall j\, (a_k \notin (u_j, v_j))$, which is $\Pi^0_1(P)$. By $\mathsf{ACA}_0$, $S$ exists. Hence $\Pi^1_1\text{-}\mathsf{CA}_0$ holds.

#### Proof of Part (B)

1. **($\mathrm{Unc}_L \Rightarrow \exists \mathcal O$):** Given any computable tree $T \subseteq \mathbb N^{<\mathbb N}$, the construction of `EightManinClassTheorems/EightManinClassTheorems.md` §6 computably produces an index $g(T) \in \mathbb N$ such that: if $T$ has an infinite path, then $K_{g(T)}$ contains a continuous injective image of $2^{\mathbb N}$ and hence is not contained in any sequence of reals (provable in $\mathsf{RCA}_0$ by Cantor diagonalization); if $T$ is well-founded, then every point of $K_{g(T)}$ lies in the countable set $E_T \cup H_{g(T)}$ (by ternary parsing, provable in $\mathsf{RCA}_0$), which is enumerated by a sequence of reals in $\mathsf{RCA}_0$. Thus $T \in \mathcal O \iff g(T) \notin U_L$, so $\mathcal O$ is $\Delta^0_1(U_L)$ and exists in $\mathsf{RCA}_0$.
2. **($\mathsf{ATR}_0 \not\vdash \mathrm{Unc}_L$):** The class of all reals $M \subseteq \mathbb N$ coding an $\omega$-model $\mathcal M = (X_n)_{n \in \mathbb N}$ of $\mathsf{ATR}_0$ is nonempty and arithmetical (hence $\Sigma^1_1$): each axiom of $\mathsf{ATR}_0$ is a single $L_2$-sentence whose truth in $\mathcal M$ is arithmetical in $M$. By Gandy's Basis Theorem, there exists an $\omega$-model $\mathcal M \models \mathsf{ATR}_0$ whose code satisfies $\mathcal O \not\le_h M$, so $\mathcal O \notin \mathcal M$. By (1), $\mathcal M \not\models \mathrm{Unc}_L$. (In particular, $\mathrm{Unc}_L$ also fails in $\mathrm{HYP}$, since $\mathcal O \notin \mathrm{HYP}$.)
3. **($\mathrm{Unc}_L$ is strictly weaker than $\Pi^1_1\text{-}\mathsf{CA}_0$):** Consider the $\omega$-model $\mathcal M = \mathrm{ARITH}(\mathcal O) = \{A \subseteq \mathbb N : \exists n\, (A \le_T \mathcal O^{(n)})\}$. Clearly $\mathcal M \models \mathsf{ACA}_0$ and $U_L \in \mathcal M$ (since $U_L \equiv_m \mathbb N \setminus \mathcal O \le_T \mathcal O$). Moreover, for every $e \in \mathbb N$, $K_e$ is a $\Pi^0_1(0')$ closed set, so the set of Cantor schemes of closed rational intervals meeting $H_e$ is a $\Pi^0_2$ (hence $\Sigma^1_1$) class of reals; by Kleene's Basis Theorem, whenever $e \in U_L$ this class contains a Cantor scheme computable in $\mathcal O$, hence in $\mathcal M$. Thus $K_e$ is uncountable in $\mathcal M$ if and only if $e \in U_L$, so $\mathcal M \models \mathrm{Unc}_L$. On the other hand, inside $\mathcal M$, for each $n \in \mathbb N$ there is a unique $H \in \mathcal M$ coding the $n$-step Turing jump hierarchy $(\mathcal O^{(0)}, \dots, \mathcal O^{(n)})$, so the $\omega$-jump $\mathcal O^{(\omega)} = \{(n, e) : e \in \mathcal O^{(n)}\}$ is $\Pi^1_1(\mathcal O)$-definable (and even $\Delta^1_1(\mathcal O)$-definable) in $\mathcal M$, yet $\mathcal O^{(\omega)} \notin \mathcal M$. Hence $\mathcal M \not\models \Delta^1_1\text{-}\mathsf{CA}_0$, so $\mathcal M \not\models \mathsf{ATR}_0$ and $\mathcal M \not\models \Pi^1_1\text{-}\mathsf{CA}_0$. $\square$

### Why New

This theorem establishes the first exact $\Pi^1_1\text{-}\mathsf{CA}_0$ calibration in algebraic geometry via Manin $R$-equivalence, upgrading the $\Sigma^1_1$-completeness of `EightManinClassTheorems/EightManinClassTheorems.md` §6 into a full reverse-mathematical equivalence for the Cantor–Bendixson decomposition of parameterized real Manin incidence closures $K_L(X)$, while proving via Gandy's and Kleene's Basis Theorems that the unrelativized uncountability set $U_L$ is incomparable with $\mathsf{ATR}_0$ and strictly weaker than $\Pi^1_1\text{-}\mathsf{CA}_0$.

### Weakest Step

In Step 2 of Part (A), showing that $a_k \in P \implies T_k$ is ill-founded requires first bootstrapping $\mathsf{ACA}_0$ in Step 1 so that Heine–Borel makes $P' \cap J \neq \varnothing$ arithmetical in $P'$; and in Part (B)(3), verifying absoluteness of uncountability inside $\mathrm{ARITH}(\mathcal O)$ relies on Kleene's Basis Theorem for $\Sigma^1_1$ classes of Cantor schemes. Both steps are completely rigorous, though the direct extraction of a path from $P'$ in Step 2 would fail without the Step 1 bootstrap to $\mathsf{ACA}_0$.

---

## Theorem 3: Bounded- vs. Unbounded-Complexity Separation, Non-Computable Proof-Length Lower Bounds, and Explicit Gödel Speed-Up for Manin $R$-Chains

### Statement

Let $Y/\mathbb Q$, anchor $a \in Y(\mathbb Q)$, and the universal word-problem group $q : F_r \to G$ with marked embedding $j : E^8 \to Y$ and points $j(A_w b) \in Y(\mathbb Q)$ ($w \in F_r$) be as in `EightManinClassTheorems/EightManinClassTheorems.md` Appendix. For each word $w \in F_r$, let $\varphi_w$ be the $\Sigma^0_1$ sentence asserting $j(A_w b) \in [a]_{R, Y(\mathbb Q)}$, and let $\psi_w := \neg \varphi_w$ be the $\Pi^0_1$ non-equivalence sentence $j(A_w b) \notin [a]_{R, Y(\mathbb Q)}$.

**(a) Decidability of bounded-length, bounded-degree $R$-equivalence over $\mathbb R$.** For every smooth projective variety $X/\mathbb Q$ embedded in $\mathbb P^M_{\mathbb Q}$, the bounded real $R$-equivalence relation
$$R_{X, \mathbb R}^{\le L, \le D}(x, y) \iff \text{there is an } \mathbb R\text{-rational } R\text{-chain of length } \le L \text{ and degree } \le D \text{ from } x \text{ to } y$$
is uniformly definable by a quantifier-free $\mathcal L_{\mathrm{or}}$-formula computable from $(L, D)$; in particular, its restriction to rational points $\{(L, D, x, y) : x, y \in X(\mathbb Q),\; R_{X, \mathbb R}^{\le L, \le D}(x, y)\}$ is **computable** (provably decidable in $\mathsf{RCA}_0$). By contrast, on $Y(\mathbb R)$, bounding the degree alone to $D = 2$ yields the full undecidable class $U_a^{\le 2} = U_a$ (`EightManinClassTheorems/EightManinClassTheorems.md` §8), whereas over $\mathbb Q$ on the conditional variety of `UniversalManinREquivalence/UniversalRChains.md` (assuming Bhargava–Burungale), bounding *both* $L = 4$ and $D = 4$ already yields a universal c.e. (undecidable) relation.

**(b) Dehn-function lower bound and non-computable proof lengths for true $R$-equivalences.**
1. For every word $w \in F_r$ with $q(w) = 1$, the shortest length $L_{\min}(w)$ of a $\mathbb Q$-rational $R$-chain in $Y(\mathbb Q)$ from $a$ to $j(A_w b)$ dominates the Dehn area of $w$ in $G$:
   $$L_{\min}(w) \ge \mathrm{Area}_G(w).$$
2. Let $\mathcal P$ be **any** sound computably enumerable proof system (in the sense of Cook–Reckhow) for the sentences $\{\varphi_w : w \in F_r\}$. Then for every computable function $B : \mathbb N \to \mathbb N$, there exist infinitely many words $w \in F_r$ with $j(A_w b) \in [a]_{R, Y(\mathbb Q)}$ for which $\varphi_w$ has either no $\mathcal P$-proof or shortest $\mathcal P$-proof length strictly greater than $B(|w|)$.

**(c) Necessary incompleteness and explicit Gödel speed-up for Manin non-equivalences.** Let $T$ be any sound computably enumerable first-order theory extending $\mathsf{RCA}_0$.
1. There exists a word $w_0 \in F_r$ such that $j(A_{w_0} b) \notin [a]_{R, Y(\mathbb Q)}$ is true, yet $T \not\vdash \psi_{w_0}$ (in fact, the set of true unprovable $\psi_w$ is infinite).
2. Let $T' := T + \psi_{w_0}$. Then $T'$ achieves **arbitrary computable Gödel speed-up over $T$ on the Manin non-equivalence family $\{\psi_w : w \in F_r\}$**: for every computable function $F : \mathbb N \to \mathbb N$, there exist infinitely many words $w \in F_r$ such that both $T \vdash \psi_w$ and $T' \vdash \psi_w$, yet
   $$\mathrm{len}_T(\psi_w) > F\bigl(\mathrm{len}_{T'}(\psi_w)\bigr),$$
   where $\mathrm{len}_S(\theta)$ denotes the length of the shortest $S$-proof of $\theta$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, §4, §8 ($U_a^{\le 2} = U_a$ in characteristic zero), and Appendix (Mihailova subgroup $H \le F_r \times F_r$, scalar edges $[2], [M_0]$, and universal word-problem group $G$).
- `UniversalManinREquivalence/UniversalRChains.md`, §1–4 (the degree-$4$, length-$4$ universal $R$-equivalence over $\mathbb Q$ under Bhargava–Burungale).
- Tarski–Seidenberg quantifier elimination for real closed fields (primitive recursive, formalizable in $\mathsf{RCA}_0$).
- Cook–Reckhow (1979), *The relative efficiency of propositional proof systems*; Gödel (1936), *Über die Länge von Beweisen*; Kleene–Rosser computable inseparability.

### Proof

#### Proof of Part (a)

Fix $X \subseteq \mathbb P^M_{\mathbb Q}$ cut out by homogeneous polynomials $f_1, \dots, f_c \in \mathbb Q[x_0, \dots, x_M]$, and fix $L, D \ge 1$. To express $R_{X, \mathbb R}^{\le L, \le D}(x, y)$ in $\mathcal L_{\mathrm{or}} = (+, \cdot, 0, 1, <)$, take a finite disjunction over all $\ell \le L$ and all degree tuples $(d_1, \dots, d_\ell) \in \{0, \dots, D\}^\ell$. For each choice, existentially quantify the real coefficients of $\ell$ tuples of homogeneous polynomials $(P_{i,0}(s,t), \dots, P_{i,M}(s,t))$ of degree $d_i$:
- The condition $f_k(P_{i,0}, \dots, P_{i,M}) \equiv 0$ is a finite conjunction of polynomial equations in the coefficients.
- Basepoint-freeness over $\mathbb C$ is equivalent to $\bigvee_{j=0}^M P_{i,j}(0, 1) \neq 0$ together with $\gcd(P_{i,0}(1,t), \dots, P_{i,M}(1,t)) = 1$ in $\mathbb R[t]$, which by Bézout's identity is equivalent to the existence of polynomials $A_0, \dots, A_M \in \mathbb R[t]$ of degree $< d_i$ with $\sum_{j=0}^M A_j(t) P_{i,j}(1,t) = 1$ — an existential polynomial condition in the coefficients of $A_j$ and $P_{i,j}$.
- Endpoint matching $P_1(1,0) \propto x$, $P_\ell(0,1) \propto y$, and $P_i(0,1) \propto P_{i+1}(1,0)$ is expressed using nonzero scalar multipliers $\lambda_i \in \mathbb R^\times$.

Thus $R_{X, \mathbb R}^{\le L, \le D}(x, y)$ is given uniformly by an existential $\mathcal L_{\mathrm{or}}$-formula. Applying primitive recursive Tarski–Seidenberg quantifier elimination (formalizable in $\mathsf{RCA}_0$) computes an equivalent quantifier-free $\mathcal L_{\mathrm{or}}$-formula $\theta_{L, D}(x, y)$. Evaluating $\theta_{L, D}(x, y)$ on rational coordinates $x, y \in X(\mathbb Q)$ is primitive recursive, proving decidability in $\mathsf{RCA}_0$. The contrasts with $U_a^{\le 2} = U_a$ on $Y(\mathbb R)$ and with $L = D = 4$ over $\mathbb Q$ follow directly from `EightManinClassTheorems/EightManinClassTheorems.md` §8 and `UniversalManinREquivalence/UniversalRChains.md` §4.

#### Proof of Part (b)

1. Suppose $j(A_w b)$ is joined to $a = j(b)$ by a $\mathbb Q$-rational $R$-chain in $Y(\mathbb Q)$ of length $L$. By `EightManinClassTheorems/EightManinClassTheorems.md` Appendix, every step traverses one of the finitely many graph edges on $B_0 = E^8$: either a generator of the Mihailova subgroup $H = \langle (g_i, g_i), (r_j, 1) \rangle \le F_r \times F_r$ (or its inverse), or a scalar edge $[2]^{\pm 1}, [M_0]^{\pm 1}$. Commuting all scalar edges to the outside gives $l h b = m' A_w b$ for positive integers $l, m'$ and a word $h = s_1 \cdots s_t \in H$ of length $t \le L$ in the generators of $H$ and their inverses. Taking determinants in one $2 \times 2$ block yields $l^2 = (m')^2$, hence $l = m'$ and $h = (w, 1)$.

   Moving all diagonal factors $(g_i, g_i)^{\pm 1}$ to the right by conjugation using $(u, u)(r_j, 1)^{\pm 1}(u, u)^{-1} = (u r_j^{\pm 1} u^{-1}, 1)$ rewrites $h$ as
   $$(w, 1) = \left(\prod_{\alpha=1}^m u_\alpha r_{j_\alpha}^{\pm 1} u_\alpha^{-1},\; 1\right) \cdot (v, v),$$
   where $m \le t \le L$ is the number of $(r_j, 1)^{\pm 1}$ factors in $s_1 \cdots s_t$. Comparing second coordinates forces $v = 1$ in $F_r$, so $w = \prod_{\alpha=1}^m u_\alpha r_{j_\alpha}^{\pm 1} u_\alpha^{-1}$ in $F_r$. Hence $\mathrm{Area}_G(w) \le m \le L$. Taking the minimum over $L$ gives $L_{\min}(w) \ge \mathrm{Area}_G(w)$.

2. Let $\mathcal P$ be any sound c.e. proof system for $\{\varphi_w : w \in F_r\}$, and let $B : \mathbb N \to \mathbb N$ be any computable function. Suppose for contradiction that only finitely many words $w \in F_r$ with $q(w) = 1$ fail to have a $\mathcal P$-proof of $\varphi_w$ of length $\le B(|w|)$; let $E \subset F_r$ be this finite set of exceptions. Then we obtain a decision algorithm for the word problem of $G$: given $w \in F_r$, if $w \in E$ output YES; otherwise search all finitely many strings $\pi \in \{0, 1\}^{\le B(|w|)}$ and output YES iff some $\pi$ is a valid $\mathcal P$-proof of $\varphi_w$. By soundness of $\mathcal P$ and the definition of $E$, this algorithm outputs YES if and only if $q(w) = 1$, contradicting the undecidability of the word problem of $G$.

#### Proof of Part (c)

1. Since $T$ is c.e. and sound, the set $P_T = \{w \in F_r : T \vdash \psi_w\}$ is a c.e. subset of the $\Pi^0_1$-complete set $L_{\mathrm{neg}} = \{w \in F_r : q(w) \neq 1\}$. Since $L_{\mathrm{neg}}$ is not c.e., $L_{\mathrm{neg}} \setminus P_T$ is infinite; in particular, there exists $w_0 \in L_{\mathrm{neg}} \setminus P_T$.

2. Let $T' = T + \psi_{w_0}$, and let $(A_0, B_0)$ be a computably inseparable pair of c.e. subsets of $\mathbb N$ whose disjointness is provable in $\mathsf{RCA}_0$ (explicitly, $A_0 = \{e \in \mathbb N : \Phi_e(e) \downarrow = 0\}$ and $B_0 = \{e \in \mathbb N : \Phi_e(e) \downarrow = 1\}$). Consider the c.e. predicate
   $$C(e) \iff \bigl(q(w_0) = 1\bigr) \land \bigl(e \in A_0\bigr).$$
   By the universality of the word problem of $G$ (`EightManinClassTheorems/EightManinClassTheorems.md` §4 and Appendix), there is a primitive recursive map $e \mapsto w_e \in F_r$ such that $q(w_e) = 1 \iff C(e)$, and this equivalence is provable uniformly in $\mathsf{RCA}_0$ (using the finitary simulation and Britton's lemma for HNN extensions in $\mathsf{RCA}_0$):
   $$\mathsf{RCA}_0 \vdash \forall e\, \Bigl(\varphi_{w_e} \leftrightarrow \bigl(\varphi_{w_0} \land e \in A_0\bigr)\Bigr), \qquad \text{hence} \qquad \mathsf{RCA}_0 \vdash \forall e\, \Bigl(\psi_{w_e} \leftrightarrow \bigl(\psi_{w_0} \lor e \notin A_0\bigr)\Bigr).$$
   We now compare proof lengths in $T'$ and $T$ on $\{\psi_{w_e} : e \in \mathbb N\}$:
   - **Short proofs in $T'$:** Because $T' = T + \psi_{w_0} \supseteq \mathsf{RCA}_0$ proves $\forall e\, (\psi_{w_0} \to \psi_{w_e})$ by a single fixed proof, instantiating $e$ with its binary numeral gives a constant $c > 0$ such that for *every* $e \in \mathbb N$, $T' \vdash \psi_{w_e}$ with
     $$\mathrm{len}_{T'}(\psi_{w_e}) \le c \cdot (\log_2(e + 2) + 1).$$
   - **Behavior in $T$ on $A_0$ and $B_0$:**
     - If $e \in B_0$, then "$e \in B_0$" is a true $\Sigma^0_1$ sentence, so $T \vdash (e \in B_0)$ (by $\Sigma^0_1$-completeness of $T \supseteq \mathsf{RCA}_0$). Since $\mathsf{RCA}_0 \vdash (e \in B_0 \to e \notin A_0)$, we get $T \vdash (e \notin A_0)$ and hence $T \vdash \psi_{w_e}$.
     - If $e \in A_0$, then "$e \in A_0$" is a true $\Sigma^0_1$ sentence, so $T \vdash (e \in A_0)$. If $T \vdash \psi_{w_e}$, then $T \vdash (\psi_{w_0} \lor e \notin A_0)$ together with $T \vdash (e \in A_0)$ would yield $T \vdash \psi_{w_0}$, contradicting $w_0 \notin P_T$. Hence $T \not\vdash \psi_{w_e}$.

   Now let $F : \mathbb N \to \mathbb N$ be any computable function, and suppose for contradiction that only finitely many $e \in B_0$ satisfy $\mathrm{len}_T(\psi_{w_e}) > F(\mathrm{len}_{T'}(\psi_{w_e}))$; let $E \subset B_0$ be this finite set of exceptions. Define the computable bound $H(e) := \max_{k \le c(\log_2(e+2)+1)} F(k)$, and define the **computable** set
   $$S := E \cup \bigl\{e \in \mathbb N : \exists \pi \text{ with } |\pi| \le H(e) \text{ such that } \pi \text{ is a } T\text{-proof of } \psi_{w_e}\bigr\}.$$
   Then $B_0 \subseteq S$ (by definition of $E$ and $H$) and $A_0 \cap S = \varnothing$ (since $E \subseteq B_0$ is disjoint from $A_0$, and no $e \in A_0$ has any $T$-proof of $\psi_{w_e}$). Thus $S$ computably separates $(A_0, B_0)$, a contradiction. Therefore infinitely many $e \in B_0$ satisfy both $T \vdash \psi_{w_e}$, $T' \vdash \psi_{w_e}$, and $\mathrm{len}_T(\psi_{w_e}) > F(\mathrm{len}_{T'}(\psi_{w_e}))$. $\square$

### Why New

This theorem brings algebraic geometry of rational chains into direct contact with Cook–Reckhow proof complexity and Gödel speed-up. Specifically: (i) Part (a) isolates the exact geometric-logical boundary between Tarski–Seidenberg decidability (bounded length and degree over $\mathbb R$) and undecidability (unbounded length over $\mathbb R$ even at degree $2$, or bounded length and degree $4$ over $\mathbb Q$); (ii) Part (b)(1) proves an explicit geometric inequality $L_{\min}(w) \ge \mathrm{Area}_G(w)$ linking shortest Manin $R$-chain length to the Dehn function of $G$; and (iii) Part (c)(2) gives a self-contained proof of arbitrary computable Gödel speed-up *restricted specifically to the geometric family of Manin non-equivalence statements $\psi_w$* upon adding a single true Manin non-equivalence axiom $\psi_{w_0}$.

### Weakest Step

In Part (c)(2), the uniform provability $\mathsf{RCA}_0 \vdash \forall e\, (\varphi_{w_e} \leftrightarrow (\varphi_{w_0} \land e \in A_0))$ relies on the formalization of the universal word-problem reduction for $G$ (Britton's lemma for HNN extensions / Higman–Boone–Novikov) in $\mathsf{RCA}_0$. Note that if one replaces the word-problem statements $\psi_w$ by the smooth-family non-incidence statements $L_{kP, nP}(\mathbb Q) \cap [a^N]_{R, Y^N(\mathbb Q)} = \varnothing$ of `EightManinClassTheorems/EightManinClassTheorems.md` §1, the exact same proof goes through using only DPRM in $\mathsf{RCA}_0$, without invoking Britton's lemma at all.

---

## Candidates Examined and Killed

| # | Candidate Statement | Verdict | Exact Reason Killed |
|---|---|---|---|
| 1 | *Over $\mathsf{RCA}_0$, $\mathsf{ACA}_0$ is equivalent to: for every smooth projective variety $X/\mathbb Q$ and $a \in X(\mathbb Q)$, $[a]_{R, X(\mathbb Q)}$ exists.* | **Killed (False)** | Every projective variety $X/\mathbb Q$ is defined by finitely many rational homogeneous polynomials, hence coded by a single natural number. Thus $[a]_{R, X(\mathbb Q)}$ is $\Sigma^0_1$ with no set parameters and exists for *all* $X/\mathbb Q$ in the $\omega$-model $\Delta^0_2 \models \mathsf{RCA}_0 + \neg\mathsf{WKL}_0 + \neg\mathsf{ACA}_0$. Over $\mathsf{RCA}_0$, this statement is equivalent to $\exists 0'$ (Theorem 1(B)). |
| 2 | *Over $\mathsf{RCA}_0$, $\mathsf{ACA}_0$ is equivalent to: for the fixed variety $Y/\mathbb Q$ of `EightManinClassTheorems/EightManinClassTheorems.md`, for every countable field $K/\mathbb Q$, $[a]_{R, Y(K)}$ exists.* | **Killed (Blocked)** | In $Y$, the marked slices $i(E^2)$ and $j(E^8)$ have $R$-equivalence readouts *invariant* under field extension $K/\mathbb Q$, and the remaining graph edges on $B_0 \times E^2$ are automorphisms and fixed isogenies $[2], [M_0]$, whose backward steps on $b$ probe only a single tower of division points rather than infinitely many independent bits of an arbitrary injection $f : \mathbb N \to \mathbb N$. Replaced by the unconditional star-graph variety $V/\mathbb Q$ with hyperelliptic equator $\widetilde{C} : y^2 = u^6 - 2 \to E$ (Theorem 1(A)(3)). |
| 3 | *For the single fixed family $L \subset Y^N \times E^2$, existence of $U_L = \{e : K_e \text{ is uncountable}\}$ implies $\Pi^1_1\text{-}\mathsf{CA}_0$ (or is equivalent to $\mathsf{ATR}_0$) over $\mathsf{RCA}_0$.* | **Killed (False)** | $U_L$ is a single $\Sigma^1_1$-complete set ($\equiv_m \mathbb N \setminus \mathcal O$), so it exists in $\mathrm{ARITH}(\mathcal O) \models \mathsf{ACA}_0 + \neg\Delta^1_1\text{-}\mathsf{CA}_0 + \neg\mathsf{ATR}_0 + \neg\Pi^1_1\text{-}\mathsf{CA}_0$ (with Cantor schemes absolute by Kleene's Basis Theorem). Conversely, $\mathsf{ATR}_0 \not\vdash \exists U_L$ by Gandy's Basis Theorem. Thus $\exists U_L$ is incomparable with $\mathsf{ATR}_0$ and strictly weaker than $\Pi^1_1\text{-}\mathsf{CA}_0$ (Theorem 2(B)). |
| 4 | *Bounding the degree of constituent rational curves to $D = 2$ makes $R$-equivalence on $Y(\mathbb R)$ decidable in $\mathsf{RCA}_0$.* | **Killed (False)** | By `EightManinClassTheorems/EightManinClassTheorems.md` §8, $U_a^{\le 2} = U_a$ in characteristic zero, so degree $D = 2$ alone retains full $\Sigma^0_1$-completeness. One must bound *both* degree $D$ and chain length $L$ over $\mathbb R$ to obtain Tarski–Seidenberg decidability (Theorem 3(a)). |
| 5 | *In Theorem 3(b)(2), the worst-case shortest $\mathcal P$-proof length $\ell_{\mathcal P}(n) = \max_{|w| \le n,\, q(w)=1} \mathrm{len}_{\mathcal P}(\varphi_w)$ eventually dominates every computable function $B(n)$ (for all sufficiently large $n$).* | **Killed (Gap)** | A nondecreasing function that is not bounded by any computable function can still fall below a fast-growing computable function infinitely often if the hard words occur at sufficiently sparse lengths. The airtight conclusion is that for every computable $B$, there are *infinitely many* $w$ with $q(w) = 1$ whose shortest $\mathcal P$-proof exceeds $B(|w|)$ (Theorem 3(b)(2)). |
