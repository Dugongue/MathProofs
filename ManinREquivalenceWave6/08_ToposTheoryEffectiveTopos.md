# Manin $R$-Equivalence in Topos Theory: Hyland's Effective Topos, the Rosolini Dominance, and Grothendieck Finite-Étale Toposes

This chapter establishes three crossover theorems connecting the universal Manin $R$-equivalence constructions of `EightManinClassTheorems/EightManinClassTheorems.md` and `UniversalManinREquivalence/UniversalRChains.md` with topos theory: specifically, Hyland's Effective Topos $\mathcal{E}\mathrm{ff}$, synthetic computability via the Rosolini dominance $\Sigma \hookrightarrow \Omega$, the category $\mathbf{Mod}(\mathcal{E}\mathrm{ff})$ of modest sets (partial equivalence relations), and Grothendieck finite-étale toposes $\mathrm{Sh}_{\mathrm{f\acute et}}$.

---

## Preliminaries and Notation

We work over Kleene's first applicative algebra $\mathcal{K}_1 = (\mathbb N, \cdot)$ with a fixed primitive recursive pairing bijection $\langle \cdot, \cdot \rangle \colon \mathbb N^2 \xrightarrow{\sim} \mathbb N$ with projections $p_1, p_2$, and standard Kleene $T$-predicate $T(e, n, t)$ and result-extracting function $U(t)$, so that $W_e = \{n \in \mathbb N : \exists t \in \mathbb N\, T(e, n, t)\}$ is the standard effective enumeration of all computably enumerable (c.e.) subsets of $\mathbb N$.

In Hyland's Effective Topos $\mathcal{E}\mathrm{ff}$ (Hyland 1982; van Oosten 2008, Ch. 3):

- $N = (\mathbb N, =_N)$ denotes the **natural numbers object** (NNO), with $[n =_N m] = \{n\}$ if $n = m$ and $\varnothing$ otherwise.
- $\Omega = (\mathcal{P}(\mathbb N), \leftrightarrow)$ denotes the **subobject classifier**, where $[A \leftrightarrow B] = \{\langle c, d \rangle : (\forall a \in A,\, c \cdot a \downarrow \in B) \land (\forall b \in B,\, d \cdot b \downarrow \in A)\}$.
- The **Rosolini dominance** (Sierpiński space of semidecidable propositions) is the subobject $\Sigma \hookrightarrow \Omega$ defined in the internal logic of $\mathcal{E}\mathrm{ff}$ by
  $$\Sigma := \bigl\{ p \in \Omega \;\big|\; \exists \alpha \in 2^N\, \bigl(p \leftrightarrow \exists k \in N\, (\alpha(k) = 1)\bigr) \bigr\}.$$
- An object $X$ of $\mathcal{E}\mathrm{ff}$ is **$\neg\neg$-separated** (equivalently, an **assembly**, $X \in \mathbf{Asm}(\mathcal{E}\mathrm{ff})$) if $\mathcal{E}\mathrm{ff} \models \forall x, y \in X\, (\neg\neg(x =_X y) \to x =_X y)$. An assembly $(X, E_X)$ is a **modest set** ($X \in \mathbf{Mod}(\mathcal{E}\mathrm{ff}) \simeq \mathbf{PER}$) if distinct elements have disjoint sets of realizers: $x \neq y \implies E_X(x) \cap E_X(y) = \varnothing$.
- We use three standard principles valid in the internal logic of $\mathcal{E}\mathrm{ff}$ (Hyland 1982, §6; van Oosten 2008, §3.2):
  1. **Markov's Principle ($\mathrm{MP}$):** $\mathcal{E}\mathrm{ff} \models \forall \alpha \in 2^N\, \bigl(\neg\neg \exists k \in N\, (\alpha(k) = 1) \to \exists k \in N\, (\alpha(k) = 1)\bigr)$; equivalently, every $p \in \Sigma$ is $\neg\neg$-closed ($\neg\neg p \to p$).
  2. **Countable Choice ($\mathrm{AC}_{N, X}$):** $N$ is projective in $\mathcal{E}\mathrm{ff}$, so for every object $X$ and internal relation $R \hookrightarrow N \times X$, $\mathcal{E}\mathrm{ff} \models (\forall n \in N\, \exists x \in X\, R(n, x)) \to \exists f \in X^N\, \forall n \in N\, R(n, f(n))$.
  3. **Church's Thesis ($\mathrm{CT}_0$):** $\mathcal{E}\mathrm{ff} \models \forall g \in N^N\, \exists c \in N\, \forall m \in N\, \exists t \in N\, \bigl(T(c, m, t) \land U(t) = g(m)\bigr)$.

---

## Theorem 1: Geometric Realization of the Rosolini Dominance and Universal Surjection onto $\Sigma^N$ in $\mathcal{E}\mathrm{ff}$

### Statement

Let $Y / \mathbb Q$ be the smooth projective geometrically simply connected variety with rational anchor $a \in Y(\mathbb Q)$, let $E \colon y^2 = x^3 - 2$ with $P = (3, 5) \in E(\mathbb Q)$, and let $d, N_0 \ge 1$ and the smooth proper closed family $L \subset Y^{N_0} \times E^2$ over $E^2$ (defined over $\mathbb Q$) be as in `EightManinClassTheorems/EightManinClassTheorems.md` §1, satisfying
$$L_{eP, nP}(K) \cap [a^{N_0}]_{R, Y^{N_0}(K)} \neq \varnothing \iff n \in W_e \qquad (e, n \in \mathbb N)$$
over every field $K / \mathbb Q$. Fix a projective embedding $Y \subseteq \mathbb P^M$ over $\mathbb Q$, and let $\mathrm{Chain}_L(e, n, w)$ be the primitive recursive predicate on $\mathbb N^3$ asserting that $w$ is the Gödel code of a finite $\mathbb Q$-rational $R$-chain in $Y^{N_0}$ joining $a^{N_0}$ to a $\mathbb Q$-rational point of the fibre $L_{eP, nP}(\mathbb Q)$.

In Hyland's Effective Topos $\mathcal{E}\mathrm{ff}$, define the internal Manin $R$-incidence predicate $\Phi_L \colon N \times N \to \Omega$ by
$$\Phi_L(e, n) :\equiv \exists w \in N\, \mathrm{Chain}_L(e, n, w).$$
Then unconditionally:
1. *(Factorization through the Rosolini dominance)* $\Phi_L$ factors through $\Sigma \hookrightarrow \Omega$:
   $$\mathcal{E}\mathrm{ff} \models \forall e, n \in N\, \bigl(\Phi_L(e, n) \in \Sigma\bigr).$$
2. *(Internal equivalence with the Kleene $T$-predicate)*
   $$\mathcal{E}\mathrm{ff} \models \forall e, n \in N\, \Bigl(\Phi_L(e, n) \;\longleftrightarrow\; \exists t \in N\, T(e, n, t)\Bigr).$$
3. *(Universal surjection onto $\Sigma^N$ and $\Sigma$)* The exponential transpose $\widehat{\Phi}_L \colon N \to \Sigma^N$ is an epimorphism in $\mathcal{E}\mathrm{ff}$:
   $$\mathcal{E}\mathrm{ff} \models \forall S \in \Sigma^N\, \exists e \in N\, \forall n \in N\, \bigl(S(n) \leftrightarrow \Phi_L(e, n)\bigr).$$
   In particular, $e \mapsto \Phi_L(e, 0)$ is an epimorphism $N \twoheadrightarrow \Sigma$ in $\mathcal{E}\mathrm{ff}$, and the subobject $U_L := \{(e, n) \in N \times N : \Phi_L(e, n)\} \hookrightarrow N \times N$ is a universal $\Sigma$-open subobject of $N$ in $\mathcal{E}\mathrm{ff}$.
4. *(Internal refutation of LEM and WLPO)* The single algebraic predicate $\Phi_L$ internally refutes both the Law of Excluded Middle and the Weak Limited Principle of Omniscience in $\mathcal{E}\mathrm{ff}$:
   $$\mathcal{E}\mathrm{ff} \models \neg \forall e, n \in N\, \bigl(\Phi_L(e, n) \lor \neg \Phi_L(e, n)\bigr), \qquad \mathcal{E}\mathrm{ff} \models \neg \forall e, n \in N\, \bigl(\neg \Phi_L(e, n) \lor \neg\neg \Phi_L(e, n)\bigr).$$

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, §1 (construction of the smooth proper family $L \subset Y^{N_0} \times E^2$ over $\mathbb Q$, isomorphic over $E^2$ to $E^{2d} \times E^2$, whose Manin $R$-incidences enumerate every $W_e$), §2 and §4 (effective verification of finite $\mathbb Q$-rational $R$-chains and basepoint-freeness).
- Hyland (1982), *The Effective Topos*, in *The L.E.J. Brouwer Centenary Symposium* (internal logic of $\mathcal{E}\mathrm{ff}$, $\mathrm{AC}_{N, X}$, $\mathrm{CT}_0$, $\mathrm{MP}$).
- Rosolini (1986), *Continuity and Effectiveness in Topoi*; van Oosten (2008), *Realizability: An Introduction to its Categorical Side*, §§3.1–3.2 (Rosolini dominance $\Sigma \hookrightarrow \Omega$ and Kleene realizability).

### Proof

**Step 0: Primitive recursiveness of $\mathrm{Chain}_L(e, n, w)$.**
Fix the projective embedding $Y \subseteq \mathbb P^M$ over $\mathbb Q$, inducing $Y^{N_0} \subseteq (\mathbb P^M)^{N_0}$, and represent each rational point by its unique normalized homogeneous coordinate tuple over $\mathbb Q$ whose first nonzero entry is $1$. A code $w \in \mathbb N$ encodes a finite tuple $(y, \ell, (d_1, \dots, d_\ell), (f_1, \dots, f_\ell))$ where:
- $y$ is a normalized $\mathbb Q$-point of $(\mathbb P^M)^{N_0}$,
- $\ell \ge 0$ is the chain length, $d_i \ge 0$ are degrees, and each $f_i$ is an $N_0$-tuple of $(M+1)$-tuples of homogeneous polynomials in $\mathbb Q[s, t]$ of degree $d_i$.

To decide $\mathrm{Chain}_L(e, n, w)$, one:
1. computes the normalized rational coordinates of $eP, nP \in E(\mathbb Q)$ from $e, n$ by the group law on $E\colon y^2 = x^3 - 2$ (primitive recursive);
2. checks that $y$ satisfies the fixed defining homogeneous equations of the fibre $L_{eP, nP} \subset Y^{N_0}$ (finite rational arithmetic);
3. checks for each $i = 1, \dots, \ell$ that substituting $f_i$ into the fixed defining multihomogeneous equations of $Y^{N_0}$ yields identically zero polynomials, and that on each $\mathbb P^M$-factor the $M+1$ homogeneous polynomials of $f_i$ have no common zero over $\overline{\mathbb Q}$, which is checked by computing their univariate $\gcd$ on the affine chart $t = 1$ and checking non-simultaneous vanishing at $t = 0$ (as in `EightManinClassTheorems/EightManinClassTheorems.md` §§2, 4);
4. checks the endpoint identities $f_1(1:0) = a^{N_0}$, $f_i(0:1) = f_{i+1}(1:0)$ for $1 \le i < \ell$, and $f_\ell(0:1) = y$ in $(\mathbb P^M)^{N_0}$ (with $y = a^{N_0}$ when $\ell = 0$).

Every check is a bounded rational polynomial computation, so $\mathrm{Chain}_L(e, n, w)$ is primitive recursive. In $\mathcal{E}\mathrm{ff}$, its characteristic function $\chi_L \colon N \times N \times N \to 2$ is a morphism, and the realizability truth value of $\Phi_L(e, n)$ is
$$[\Phi_L(e, n)] = \bigl\{ w \in \mathbb N \;\big|\; \mathrm{Chain}_L(e, n, w) \bigr\}$$
(up to the canonical isomorphism with $\{\langle w, 0 \rangle : \mathrm{Chain}_L(e, n, w)\}$).

**Proof of (1).**
For each $e, n \in N$, define $\alpha_{e, n} \in 2^N$ by $\alpha_{e, n}(w) := \chi_L(e, n, w)$. Then internally in $\mathcal{E}\mathrm{ff}$,
$$\Phi_L(e, n) \;\longleftrightarrow\; \exists w \in N\, \bigl(\alpha_{e, n}(w) = 1\bigr).$$
Explicitly, by the $s$-$m$-$n$ theorem, there is a total computable function sending $\langle e, n \rangle$ to a Kleene index of $w \mapsto \chi_L(e, n, w)$, and the bi-implication is realized by the identity. Hence $\mathcal{E}\mathrm{ff} \models \forall e, n \in N\, (\Phi_L(e, n) \in \Sigma)$, so $\Phi_L$ factors through $\Sigma \hookrightarrow \Omega$.

**Proof of (2).**
We construct explicit partial computable realizers $r_1, r_2$ for the two directions of $\forall e, n \in N\, (\Phi_L(e, n) \leftrightarrow \exists t \in N\, T(e, n, t))$:
- Define $r_1(\langle e, n \rangle, w) := \mu t.\, T(e, n, t)$ (unbounded search for the least $t \in \mathbb N$ satisfying the primitive recursive predicate $T(e, n, t)$). If $w \in [\Phi_L(e, n)]$, then $w$ codes a valid $\mathbb Q$-rational $R$-chain witnessing $L_{eP, nP}(\mathbb Q) \cap [a^{N_0}]_{R, Y^{N_0}(\mathbb Q)} \neq \varnothing$. By the theorem of `EightManinClassTheorems/EightManinClassTheorems.md` §1 (for $K = \mathbb Q$), this implies $n \in W_e$, so $\exists t \in \mathbb N\, T(e, n, t)$ holds classically. Hence $r_1(\langle e, n \rangle, w) \downarrow$ and satisfies $T(e, n, r_1(\langle e, n \rangle, w))$.
- Define $r_2(\langle e, n \rangle, t) := \mu w.\, \mathrm{Chain}_L(e, n, w)$. If $T(e, n, t)$ holds, then $n \in W_e$. By `EightManinClassTheorems/EightManinClassTheorems.md` §1, $L_{eP, nP}(\mathbb Q) \cap [a^{N_0}]_{R, Y^{N_0}(\mathbb Q)} \neq \varnothing$, so there exists a finite $\mathbb Q$-rational $R$-chain from $a^{N_0}$ to $L_{eP, nP}(\mathbb Q)$, i.e., $\exists w \in \mathbb N\, \mathrm{Chain}_L(e, n, w)$ holds classically. Since $\mathrm{Chain}_L$ is decidable, $r_2(\langle e, n \rangle, t) \downarrow$ and lies in $[\Phi_L(e, n)]$.

Thus $\langle r_1, r_2 \rangle$ realizes $\forall e, n \in N\, (\Phi_L(e, n) \leftrightarrow \exists t \in N\, T(e, n, t))$ in $\mathcal{E}\mathrm{ff}$.

**Proof of (3).**
Work in the internal logic of $\mathcal{E}\mathrm{ff}$. Let $S \in \Sigma^N$. By definition of $\Sigma$,
$$\forall n \in N\, \exists \alpha \in 2^N\, \bigl(S(n) \leftrightarrow \exists k \in N\, (\alpha(k) = 1)\bigr).$$
By Countable Choice $\mathrm{AC}_{N, 2^N}$ in $\mathcal{E}\mathrm{ff}$, there exists $F \in (2^N)^N \cong 2^{N \times N}$ such that
$$\forall n \in N\, \bigl(S(n) \leftrightarrow \exists k \in N\, (F(n, k) = 1)\bigr).$$
Using the pairing bijection $\langle \cdot, \cdot \rangle \colon N \times N \xrightarrow{\sim} N$, apply Church's Thesis $\mathrm{CT}_0$ to the function $g \in N^N$ given by $g(m) := F(p_1(m), p_2(m))$. This yields $c \in N$ such that
$$\forall n, k \in N\, \exists t \in N\, \bigl(T(c, \langle n, k \rangle, t) \land U(t) = F(n, k)\bigr).$$
Now let $s \colon N \to N$ be the primitive recursive $s$-$m$-$n$ function sending $c$ to an index $e = s(c)$ of the partial computable procedure that, on input $n$, dovetails over $k = 0, 1, 2, \dots$ computing $\varphi_c(\langle n, k \rangle)$ and halts as soon as it finds $k$ with $\varphi_c(\langle n, k \rangle) = 1$. Since $\varphi_c$ is total on $\mathbb N$, for every $n \in N$:
$$\exists k \in N\, (F(n, k) = 1) \;\longleftrightarrow\; \exists t \in N\, T(e, n, t)$$
(explicitly, from $k$ with $F(n, k) = 1$, unbounded search $\mu t.\, T(e, n, t)$ terminates; conversely, from $t$ with $T(e, n, t)$, unbounded search $\mu k.\, (\varphi_c(\langle n, k \rangle) = 1)$ terminates). Combining this with (2) yields
$$\forall n \in N\, \bigl(S(n) \leftrightarrow \Phi_L(e, n)\bigr).$$
Hence $\mathcal{E}\mathrm{ff} \models \forall S \in \Sigma^N\, \exists e \in N\, \forall n \in N\, (S(n) \leftrightarrow \Phi_L(e, n))$, i.e., $\widehat{\Phi}_L \colon N \twoheadrightarrow \Sigma^N$ is an epimorphism in $\mathcal{E}\mathrm{ff}$.

For $e \mapsto \Phi_L(e, 0)$: given any $p \in \Sigma$, apply surjectivity of $\widehat{\Phi}_L$ to the constant function $S_p \in \Sigma^N$ ($S_p(n) := p$) to obtain $e \in N$ with $p \leftrightarrow \Phi_L(e, 0)$. For universality of $U_L$: $\Sigma$-open subobjects of $N$ are classified by $\Sigma^N$, so surjectivity of $\widehat{\Phi}_L$ says precisely that every $\Sigma$-open subobject $U \hookrightarrow N$ is internally the pullback of $U_L$ along $\ulcorner e \urcorner \times \mathrm{id}_N \colon N \to N \times N$ for some $e \in N$.

**Proof of (4).**
Work in the internal logic of $\mathcal{E}\mathrm{ff}$. Suppose for contradiction that $\forall e, n \in N\, (\Phi_L(e, n) \lor \neg \Phi_L(e, n))$. Define $D \colon N \to \Omega$ by $D(n) :\equiv \neg \Phi_L(n, n)$. For each $n \in N$, since $\Phi_L(n, n) \lor \neg \Phi_L(n, n)$ holds, $D(n)$ is decidable (either $D(n) \leftrightarrow \top$ or $D(n) \leftrightarrow \bot$), hence $D(n) \in 2 \subseteq \Sigma$. Thus $D \in \Sigma^N$. By (3), there exists $e_0 \in N$ such that $\forall n \in N\, (D(n) \leftrightarrow \Phi_L(e_0, n))$. Setting $n = e_0$ gives $\neg \Phi_L(e_0, e_0) \leftrightarrow \Phi_L(e_0, e_0)$, which yields $\bot$. Therefore
$$\mathcal{E}\mathrm{ff} \models \neg \forall e, n \in N\, \bigl(\Phi_L(e, n) \lor \neg \Phi_L(e, n)\bigr).$$
Finally, suppose $\forall e, n \in N\, (\neg \Phi_L(e, n) \lor \neg\neg \Phi_L(e, n))$. By (1), each $\Phi_L(e, n)$ lies in $\Sigma$, so Markov's Principle in $\mathcal{E}\mathrm{ff}$ gives $\neg\neg \Phi_L(e, n) \to \Phi_L(e, n)$. Thus $\forall e, n \in N\, (\Phi_L(e, n) \lor \neg \Phi_L(e, n))$, contradicting the first assertion. Hence
$$\mathcal{E}\mathrm{ff} \models \neg \forall e, n \in N\, \bigl(\neg \Phi_L(e, n) \lor \neg\neg \Phi_L(e, n)\bigr). \qquad \square$$

### Why New

Classical presentations of the Rosolini dominance $\Sigma$ and its exponential $\Sigma^N$ in $\mathcal{E}\mathrm{ff}$ rely on syntactic Kleene indices and Turing machine $T$-predicates (Rosolini 1986; Bauer 2006; van Oosten 2008). Theorem 1 replaces the syntactic Halting predicate with the **rational-curve incidence predicate of a single smooth proper family $L \subset Y^{N_0} \times E^2$ of abelian-variety translates over $\mathbb Q$**, proving directly in the internal logic of $\mathcal{E}\mathrm{ff}$ that this algebraic family surjects onto the entire object $\Sigma^N$ of open subobjects of $N$ and internally witnesses the failure of LEM and WLPO.

### Weakest Step

The entire non-triviality of Theorem 1 rests on the external arithmetic input from `EightManinClassTheorems/EightManinClassTheorems.md` §1 (identifying $L_{eP, nP}(\mathbb Q) \cap [a^{N_0}]_{R, Y^{N_0}(\mathbb Q)} \neq \varnothing$ with $n \in W_e$), together with the use of $\mu$-recursion in Step (2) to convert between Kleene computation witnesses $t$ and geometric $R$-chain witnesses $w$. Because both $T(e, n, t)$ and $\mathrm{Chain}_L(e, n, w)$ are primitive recursive, the $\mu$-recursion step is completely rigorous, though non-primitive-recursive in runtime.

---

## Theorem 2: The Universal Manin $R$-Quotient $Q_R$ in $\mathcal{E}\mathrm{ff}$ — Modestness, Non-Projectivity, $\Sigma$-Orthogonality, and Universality

### Statement

Let $Y / \mathbb Q$, the closed embedding $j \colon B_0 \hookrightarrow Y$ of $B_0 = E^8$, the rational point $b \in B_0(\mathbb Q)$, the finite presentation $q \colon F_r \twoheadrightarrow G$ of a Higman-universal group $G$ with universal c.e. word equality, and the matrix automorphisms $A_w \in \mathrm{Aut}(B_0)$ ($w \in F_r$) be as in `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix, "The coupled group and arithmetic actions"), satisfying
$$j(A_u b) \sim_{R, Y(K)} j(A_v b) \iff q(u) = q(v) \text{ in } G \qquad (u, v \in F_r)$$
over every field $K / \mathbb Q$. Fix a computable bijection $\gamma \colon \mathbb N \xrightarrow{\sim} F_r$, and let $\mathrm{Chain}_R(u, v, w)$ be the primitive recursive predicate asserting that $w \in \mathbb N$ codes a finite $\mathbb Q$-rational $R$-chain in $Y$ from $j(A_{\gamma(u)} b)$ to $j(A_{\gamma(v)} b)$.

In $\mathcal{E}\mathrm{ff}$, define the internal binary relation $R_{\mathrm{wp}} \colon N \times N \to \Omega$ by
$$R_{\mathrm{wp}}(u, v) :\equiv \exists w \in N\, \mathrm{Chain}_R(u, v, w),$$
and form the quotient object $Q_R := N / R_{\mathrm{wp}}$ in $\mathcal{E}\mathrm{ff}$ with canonical regular epimorphism $q_R \colon N \twoheadrightarrow Q_R$. Then unconditionally:
1. *(Modestness and $\neg\neg$-separatedness)* $R_{\mathrm{wp}}$ is an internal $\Sigma$-equivalence relation on $N$ that is $\neg\neg$-closed in $\mathcal{E}\mathrm{ff}$. Consequently, $Q_R$ is $\neg\neg$-separated and is a **modest set** in $\mathcal{E}\mathrm{ff}$, isomorphic to the PER $(\mathbb N, \sim_{R_{\mathrm{wp}}})$ with assembly existence predicate $E_{Q_R}([u]) = [u] \subseteq \mathbb N$.
2. *(Internal undecidability of equality)*
   $$\mathcal{E}\mathrm{ff} \models \neg \forall x, y \in Q_R\, \bigl(x =_{Q_R} y \lor x \neq_{Q_R} y\bigr).$$
3. *(Non-splitting regular epimorphism and failure of projectivity)* The canonical regular epimorphism $q_R \colon N \twoheadrightarrow Q_R$ admits no internal section:
   $$\mathcal{E}\mathrm{ff} \models \neg \exists s \in N^{Q_R}\, \forall x \in Q_R\, \bigl(q_R(s(x)) =_{Q_R} x\bigr).$$
   In particular, $Q_R$ is not projective in $\mathcal{E}\mathrm{ff}$, and $q_R$ refutes the internal Axiom of Choice for $Q_R$.
4. *(Internal $\Sigma$-orthogonality)* Every internal morphism $\Sigma \to Q_R$ is constant:
   $$\mathcal{E}\mathrm{ff} \models \forall f \in Q_R^\Sigma\, \forall p, q \in \Sigma\, \bigl(f(p) =_{Q_R} f(q)\bigr).$$
   Equivalently, the canonical morphism $Q_R \to Q_R^\Sigma$ is an isomorphism in $\mathcal{E}\mathrm{ff}$.
5. *(Universality among $\Sigma$-quotients of $N$)* For every internal $\Sigma$-equivalence relation $R \hookrightarrow N \times N$ in $\mathcal{E}\mathrm{ff}$, the quotient $N / R$ embeds into $Q_R$ as a $\neg\neg$-closed subobject in $\mathcal{E}\mathrm{ff}$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, Appendix ("The coupled group and arithmetic actions", citing Higman and Nies–Sorbi for universal word-equality groups).
- `UniversalManinREquivalence/UniversalRChains.md`, §§1–4 (for the fixed-degree-4 conditional variant and the unconditional counter-machine variant noted in the Remark below).
- Hyland (1982); van Oosten (2008), §§3.2.2–3.2.3 (assemblies, modest sets / PERs, exponential ideal property of $\mathbf{Mod}(\mathcal{E}\mathrm{ff})$, Markov's Principle).

### Proof

**Proof of (1).**
First, from $u \in \mathbb N$, the reduced word $\gamma(u) \in F_r$, the integer matrix entries of $A_{\gamma(u)}$, and the normalized projective $\mathbb Q$-coordinates of $j(A_{\gamma(u)} b) \in Y(\mathbb Q)$ are primitive recursively computable. As in Theorem 1 (Step 0), $\mathrm{Chain}_R(u, v, w)$ is primitive recursive, so $R_{\mathrm{wp}}$ factors through $\Sigma \hookrightarrow \Omega$.

We verify that $R_{\mathrm{wp}}$ is an internal equivalence relation on $N$ in $\mathcal{E}\mathrm{ff}$:
- *Reflexivity:* The length-$0$ chain at $j(A_{\gamma(u)} b)$ has a code computable from $u$.
- *Symmetry:* Given a code $w$ of a chain $(f_1, \dots, f_\ell)$ from $j(A_{\gamma(u)} b)$ to $j(A_{\gamma(v)} b)$, reversing the order of the curves and precomposing each $f_i \colon \mathbb P^1_{\mathbb Q} \to Y_{\mathbb Q}$ with the involution $[s:t] \mapsto [t:s]$ computably produces a code $w^{\mathrm{rev}}$ satisfying $\mathrm{Chain}_R(v, u, w^{\mathrm{rev}})$.
- *Transitivity:* Given codes $w_1$ for $(u, v)$ and $w_2$ for $(v, z)$, concatenating the two chains computably produces a code $w_1 * w_2$ satisfying $\mathrm{Chain}_R(u, z, w_1 * w_2)$.

Next, because $R_{\mathrm{wp}}(u, v) \in \Sigma$ for all $u, v \in N$, Markov's Principle in $\mathcal{E}\mathrm{ff}$ directly gives
$$\mathcal{E}\mathrm{ff} \models \forall u, v \in N\, \bigl(\neg\neg R_{\mathrm{wp}}(u, v) \to R_{\mathrm{wp}}(u, v)\bigr).$$
(Explicitly, $[\neg\neg R_{\mathrm{wp}}(u, v)]$ is nonempty iff $\exists w\, \mathrm{Chain}_R(u, v, w)$ holds classically, in which case $\mu w.\, \mathrm{Chain}_R(u, v, w)$ computes a realizer of $R_{\mathrm{wp}}(u, v)$.) Since $\mathcal{E}\mathrm{ff}$ is a topos, every internal equivalence relation is effective, so $q_R(u) =_{Q_R} q_R(v) \leftrightarrow R_{\mathrm{wp}}(u, v)$ holds internally; hence $Q_R$ is $\neg\neg$-separated.

To identify $Q_R$ explicitly as a modest set, let $\sim_{R_{\mathrm{wp}}}$ be the classical equivalence relation $u \sim_{R_{\mathrm{wp}}} v \iff \exists w \in \mathbb N\, \mathrm{Chain}_R(u, v, w)$ on $\mathbb N$, and let $M = (\mathbb N / {\sim_{R_{\mathrm{wp}}}}, E_M)$ be the modest set (PER) with $E_M([u]) := [u] \subseteq \mathbb N$. Distinct classes $[u] \neq [v]$ are disjoint subsets of $\mathbb N$, so $M \in \mathbf{Mod}(\mathcal{E}\mathrm{ff})$. The map $\pi \colon N \to M$, $u \mapsto [u]$, is tracked by $\mathrm{id}_{\mathbb N}$ and is a regular epimorphism in $\mathcal{E}\mathrm{ff}$ (for any $[u] \in M$ and any $u' \in E_M([u]) = [u]$, $\pi(u') = [u]$, so $\mathrm{id}_{\mathbb N}$ tracks surjectivity). Its kernel pair in $\mathcal{E}\mathrm{ff}$ is internally equivalent to $R_{\mathrm{wp}}$:
- if $w \in [\mathrm{Chain}_R(u, v, w)]$, then $[u] = [v]$, and $(u, v, w) \mapsto u \in E_M([u])$ realizes $\pi(u) =_M \pi(v)$;
- if $r \in [\pi(u) =_M \pi(v)]$, then $[u] = [v]$, so $\exists w\, \mathrm{Chain}_R(u, v, w)$ holds classically, and $(u, v, r) \mapsto \mu w.\, \mathrm{Chain}_R(u, v, w)$ realizes $R_{\mathrm{wp}}(u, v)$.

By uniqueness of quotients (coequalizers of kernel pairs) in $\mathcal{E}\mathrm{ff}$, $Q_R \cong M \in \mathbf{Mod}(\mathcal{E}\mathrm{ff})$.

**Proof of (2).**
Suppose $r \in \mathbb N$ realizes $\forall x, y \in Q_R\, (x =_{Q_R} y \lor x \neq_{Q_R} y)$. Because $u \in E_{Q_R}([u])$ for every $u \in \mathbb N$, for all $u, v \in \mathbb N$ the application $(r \cdot u) \cdot v$ must halt and output a tagged pair $\langle b(u, v), z \rangle$ with $b(u, v) = 0$ if $[u] = [v]$ and $b(u, v) = 1$ if $[u] \neq [v]$. Thus $(u, v) \mapsto p_1((r \cdot u) \cdot v)$ is a total computable decision procedure for $u \sim_{R_{\mathrm{wp}}} v$, i.e., for $q(\gamma(u)) = q(\gamma(v))$ in $G$. This contradicts the undecidability of the word problem of $G$ (`EightManinClassTheorems/EightManinClassTheorems.md`, Appendix). Therefore $[\forall x, y \in Q_R\, (x =_{Q_R} y \lor x \neq_{Q_R} y)] = \varnothing$, so every $n \in \mathbb N$ realizes its negation.

**Proof of (3).**
Work in the internal logic of $\mathcal{E}\mathrm{ff}$. Suppose there exists $s \in N^{Q_R}$ such that $\forall x \in Q_R\, (q_R(s(x)) =_{Q_R} x)$. Then $s$ is injective: for any $x, y \in Q_R$,
$$s(x) =_N s(y) \implies x =_{Q_R} q_R(s(x)) =_{Q_R} q_R(s(y)) =_{Q_R} y,$$
and conversely $x =_{Q_R} y \implies s(x) =_N s(y)$. Hence $\forall x, y \in Q_R\, (x =_{Q_R} y \leftrightarrow s(x) =_N s(y))$. Since equality on $N$ is decidable in $\mathcal{E}\mathrm{ff}$ ($\mathcal{E}\mathrm{ff} \models \forall m, n \in N\, (m =_N n \lor m \neq_N n)$), this implies $\forall x, y \in Q_R\, (x =_{Q_R} y \lor x \neq_{Q_R} y)$, contradicting (2). Thus $\mathcal{E}\mathrm{ff} \models \neg \exists s \in N^{Q_R}\, \forall x \in Q_R\, (q_R(s(x)) =_{Q_R} x)$. In particular, no global section $s \colon Q_R \to N$ exists in $\mathcal{E}\mathrm{ff}$, so $Q_R$ is not projective.

**Proof of (4).**
In $\mathcal{E}\mathrm{ff}$, the Rosolini dominance $\Sigma$ is a 2-element modest set with underlying set $\{\bot, \top\}$ and realizers $E_\Sigma(\bot) = \{e \in \mathbb N : W_e = \varnothing\}$ and $E_\Sigma(\top) = \{e \in \mathbb N : W_e \neq \varnothing\}$ (disjoint, with $E_\Sigma(\bot) \cup E_\Sigma(\top) = \mathbb N$). Because $\mathbf{Mod}(\mathcal{E}\mathrm{ff})$ is an exponential ideal in $\mathcal{E}\mathrm{ff}$ (van Oosten 2008, Proposition 3.2.8), the exponential $Q_R^\Sigma$ in $\mathcal{E}\mathrm{ff}$ is the PER whose elements are set functions $f \colon \{\bot, \top\} \to \mathbb N / {\sim_{R_{\mathrm{wp}}}}$ realized by codes $c \in \mathbb N$ such that $\varphi_c$ is defined on all of $E_\Sigma(\bot) \cup E_\Sigma(\top) = \mathbb N$ (hence total computable!) and satisfies
$$\varphi_c(E_\Sigma(\bot)) \subseteq f(\bot) \qquad \text{and} \qquad \varphi_c(E_\Sigma(\top)) \subseteq f(\top).$$
We claim that every such $f$ satisfies $f(\bot) = f(\top)$. Suppose for contradiction that $f(\bot) \neq f(\top)$. Then $f(\bot)$ and $f(\top)$ are disjoint equivalence classes of $\sim_{R_{\mathrm{wp}}}$, so
$$\varphi_c^{-1}(f(\bot)) = E_\Sigma(\bot) = \{e \in \mathbb N : W_e = \varnothing\}.$$
Pick any representative $u_0 \in f(\bot)$. Then $e \in E_\Sigma(\bot) \iff \varphi_c(e) \sim_{R_{\mathrm{wp}}} u_0 \iff \exists w \in \mathbb N\, \mathrm{Chain}_R(\varphi_c(e), u_0, w)$. Since $\varphi_c$ is total computable and $\mathrm{Chain}_R$ is primitive recursive, this shows that $\{e \in \mathbb N : W_e = \varnothing\}$ is c.e. ($\Sigma^0_1$), contradicting Rice's theorem (the emptiness problem is $\Pi^0_1$-complete).

Therefore $f(\bot) = f(\top)$ for every $f \in Q_R^\Sigma$. To verify that $\mathcal{E}\mathrm{ff} \models \forall f \in Q_R^\Sigma\, \forall p, q \in \Sigma\, (f(p) =_{Q_R} f(q))$, let $c \in E_{Q_R^\Sigma}(f)$ and $e_1 \in E_\Sigma(p)$, $e_2 \in E_\Sigma(q)$. Then $f(p) = f(q)$ holds in $Q_R$, and $\varphi_c(e_1) \in E_{Q_R}(f(p))$ is computed uniformly from $(c, e_1, e_2)$, realizing $f(p) =_{Q_R} f(q)$ in the assembly $Q_R$. It follows immediately that $\mathrm{const} \colon Q_R \to Q_R^\Sigma$ and $\mathrm{ev}_\bot \colon Q_R^\Sigma \to Q_R$ are mutually inverse morphisms in $\mathcal{E}\mathrm{ff}$.

**Proof of (5).**
Let $R \hookrightarrow N \times N$ be any internal $\Sigma$-equivalence relation on $N$ in $\mathcal{E}\mathrm{ff}$. Because $R \colon N \times N \to \Sigma$ is realized by a computable family of total computable functions $\chi_{u, v} \colon \mathbb N \to \{0, 1\}$ with $R(u, v) \leftrightarrow \exists k\, (\chi_{u, v}(k) = 1)$, the classical equivalence relation $u \sim_R v \iff \exists k \in \mathbb N\, (\chi_{u, v}(k) = 1)$ is computably enumerable. By the same argument as in (1), $N / R$ is isomorphic in $\mathcal{E}\mathrm{ff}$ to the modest set $(\mathbb N / {\sim_R}, E_R)$ with $E_R([u]_R) = [u]_R$.

Because $R_{\mathrm{wp}}$ realizes word equality in the Higman-universal group $G$, which is a universal c.e. equivalence relation (`EightManinClassTheorems/EightManinClassTheorems.md`, Appendix), there exists a total computable function $f \colon \mathbb N \to \mathbb N$ such that for all $u, v \in \mathbb N$:
$$u \sim_R v \iff f(u) \sim_{R_{\mathrm{wp}}} f(v).$$
Then $f$ tracks a well-defined morphism $\bar{f} \colon N / R \to Q_R$, $[u]_R \mapsto [f(u)]_{R_{\mathrm{wp}}}$, in $\mathbf{Mod}(\mathcal{E}\mathrm{ff}) \subset \mathcal{E}\mathrm{ff}$. Since $\bar{f}$ is injective on underlying sets and the inclusion $\mathbf{Asm}(\mathcal{E}\mathrm{ff}) \hookrightarrow \mathcal{E}\mathrm{ff}$ preserves monomorphisms (equivalently, $\bar{f}([u]_R) = \bar{f}([v]_R) \implies [u]_R = [v]_R$ is tracked by $u \in E_R([u]_R)$), $\bar{f} \colon N / R \hookrightarrow Q_R$ is a monomorphism in $\mathcal{E}\mathrm{ff}$.

Finally, membership in the image of $\bar{f}$ is given internally for $y = q_R(v) \in Q_R$ by
$$y \in \mathrm{im}(\bar{f}) \;\longleftrightarrow\; \exists u \in N\, R_{\mathrm{wp}}(f(u), v) \;\longleftrightarrow\; \exists z \in N\, \mathrm{Chain}_R\bigl(f(p_1(z)), v, p_2(z)\bigr).$$
Since $\mathrm{Chain}_R(f(p_1(z)), v, p_2(z))$ is decidable, $y \in \mathrm{im}(\bar{f})$ lies in $\Sigma$ and is therefore $\neg\neg$-closed in $\mathcal{E}\mathrm{ff}$ by Markov's Principle. Thus $\bar{f}$ embeds $N / R$ as a $\neg\neg$-closed subobject of $Q_R$. $\square$

### Remark (Fixed-Degree-4 Variant)

Under the assumption that $\mathbb Z$ is Diophantine in $\mathbb Q$, the marked-point $R$-equivalence relation $P_i \sim_R P_j$ on $Y_{\mathrm{univ}}(\mathbb Q)$ from `UniversalManinREquivalence/UniversalRChains.md` (§§1–4) defines a quotient object $Q_R^{\mathrm{univ}} = N / R_{\mathrm{univ}}$ in $\mathcal{E}\mathrm{ff}$ satisfying the exact same properties (1)–(5), with the additional geometric feature that every nontrivial equality realizer is a rational point of the coarse evaluation fibre $M_{P_i, P_j}$ of degree-4 genus-0 stable maps (chain length exactly $4$). Unconditionally, the counter-machine variant in `UniversalManinREquivalence/UniversalRChains.md` §4 yields the same conclusions with unbounded degree.

### Why New

While $\Sigma$-quotients of $N$ in $\mathcal{E}\mathrm{ff}$ are known in realizability theory, Theorem 2 identifies a **single geometric Manin $R$-quotient $Q_R$ on a smooth projective variety $Y / \mathbb Q$** that simultaneously exhibits the exact topos-theoretic signature of a non-decidable, non-projective, internally $\Sigma$-orthogonal modest set, and serves as a **universal $\neg\neg$-closed ambient object** for all $\Sigma$-quotients of $N$ in $\mathcal{E}\mathrm{ff}$. In particular, the subtlety that Markov's Principle forces $Q_R$ to be $\neg\neg$-separated (a modest set) and $\Sigma$-orthogonal even while destroying decidability and projectivity has no classical counterpart in $\mathbf{Set}$.

### Weakest Step

Part (5) uses universality of the word problem of $G$ among c.e. equivalence relations (`EightManinClassTheorems/EightManinClassTheorems.md`, Appendix, citing Higman and Nies–Sorbi) to produce the computable reduction $f$, and Part (4) uses the exponential ideal property of $\mathbf{Mod}(\mathcal{E}\mathrm{ff})$ in $\mathcal{E}\mathrm{ff}$ together with Rice's theorem ($\{e : W_e = \varnothing\} \notin \Sigma^0_1$). Every realizability check is explicit and complete.

---

## Theorem 3: Blindness of the Grothendieck Finite-Étale Topos vs. Faithfulness of the Effective Topos

### Statement

Let $K / \mathbb Q$ be any field of characteristic zero, with algebraic closure $\bar{K}$, absolute Galois group $G_K = \mathrm{Gal}(\bar{K}/K)$, and Boolean Grothendieck Galois topos $\mathbf{B} G_K \simeq \mathrm{Sh}_{\mathrm{f\acute et}}(\operatorname{Spec} K)$.

1. *(Finite-étale collapse for $Y$, $Y^{N_0}$, and $L$ of `EightManinClassTheorems/EightManinClassTheorems.md`)* Let $Y / \mathbb Q$, $j \colon B_0 \hookrightarrow Y$, $b \in B_0(\mathbb Q)$, $x_u := j(A_{\gamma(u)} b) \in Y(\mathbb Q)$ ($u \in \mathbb N$), and $L \subset Y^{N_0} \times E^2$ be as in Theorems 1 and 2. Then:
   - (a) The structure morphisms induce equivalences of Grothendieck finite-étale toposes
     $$\mathrm{Sh}_{\mathrm{f\acute et}}(Y_K) \xrightarrow{\;\simeq\;} \mathbf{B} G_K, \qquad \mathrm{Sh}_{\mathrm{f\acute et}}(Y^{N_0}_K) \xrightarrow{\;\simeq\;} \mathbf{B} G_K.$$
   - (b) All marked points $x_u \colon \operatorname{Spec} K \to Y_K$ ($u \in \mathbb N$) induce **pairwise naturally isomorphic** geometric morphisms $\mathbf{B} G_K \to \mathrm{Sh}_{\mathrm{f\acute et}}(Y_K)$.
   - (c) For every $(e, n) \in \mathbb N^2$, the fibre $L_{eP, nP, K}$ satisfies $\mathrm{Sh}_{\mathrm{f\acute et}}(L_{eP, nP, K}) \simeq \mathbf{B}\pi_1^{\mathrm{\acute et}}(E^{2d}_K)$, and the fibre inclusions $\iota_{e, n} \colon L_{eP, nP, K} \hookrightarrow Y^{N_0}_K$ induce **pairwise naturally isomorphic** geometric morphisms $\mathrm{Sh}_{\mathrm{f\acute et}}(L_{eP, nP, K}) \to \mathrm{Sh}_{\mathrm{f\acute et}}(Y^{N_0}_K) \simeq \mathbf{B} G_K$, independent of whether $n \in W_e$.

2. *(Finite-étale collapse of the exceptional fibre $Z_{\mathrm{univ}} \subset Y_{\mathrm{univ}}$ of `UniversalManinREquivalence/UniversalRChains.md`)* Let $Z_{\mathrm{univ}} \subset \mathbb P^m_{\mathbb Q}$ be any reduced geometrically connected nonempty projective scheme of positive dimension, and let $Y_{\mathrm{univ}} \subset \mathbb P^m \times B_*$ ($B_* = C^N$, $p_* = p^N \in B_*(\mathbb Q)$) be the smooth projective envelope of dimension $D_0 \ge m + \dim Z_{\mathrm{univ}}$ constructed in `UniversalManinREquivalence/UniversalRChains.md` §3, with projection $\pi \colon Y_{\mathrm{univ}} \to B_*$ and scheme-theoretic special fibre $\pi^{-1}(p_*) = Z_{\mathrm{univ}}$. Then:
   - (a) The projection $\pi$ induces an equivalence of Grothendieck finite-étale toposes
     $$\pi_* \colon \mathrm{Sh}_{\mathrm{f\acute et}}(Y_{\mathrm{univ}, K}) \xrightarrow{\;\simeq\;} \mathrm{Sh}_{\mathrm{f\acute et}}(B_{*, K}).$$
   - (b) The geometric morphism $\mathrm{Sh}_{\mathrm{f\acute et}}(Z_{\mathrm{univ}, K}) \to \mathrm{Sh}_{\mathrm{f\acute et}}(Y_{\mathrm{univ}, K})$ factors up to natural isomorphism through the single point $p_* \colon \mathbf{B} G_K \to \mathrm{Sh}_{\mathrm{f\acute et}}(B_{*, K})$.
   - (c) Consequently, all marked rational points $P_i \in Z_{\mathrm{univ}}(K)$ induce pairwise naturally isomorphic geometric morphisms $\mathbf{B} G_K \to \mathrm{Sh}_{\mathrm{f\acute et}}(Y_{\mathrm{univ}, K})$.

3. *(Topos-theoretic dichotomy)* For the same smooth projective varieties $Y, Y^{N_0}$ and family $L$ over $\mathbb Q$, the Grothendieck finite-étale topos $\mathrm{Sh}_{\mathrm{f\acute et}}$ collapses all Manin $R$-equivalence data into the Boolean Galois topos $\mathbf{B} G_K$ (which satisfies full internal LEM, and over $\bar{K}$ is $\mathbf{Set}$), whereas Hyland's Effective Topos $\mathcal{E}\mathrm{ff}$ faithfully captures both the universal surjection $N \twoheadrightarrow \Sigma^N$ (Theorem 1) and the universal non-decidable, non-projective modest set $Q_R$ (Theorem 2).

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, §1 (isomorphism $L \cong E^{2d} \times E^2$ over $E^2$) and Appendix (geometric simple connectedness of $Y$ by Grothendieck's Lefschetz theorem).
- `UniversalManinREquivalence/UniversalRChains.md`, §3 (complete-intersection construction of $Y_{\mathrm{univ}} \subset \mathbb P^m \times B_*$ with $\pi^{-1}(p_*) = Z_{\mathrm{univ}}$) and §4 (étale Brauer–Manin nonemptiness of $M_{x, y}$).
- Grothendieck, SGA 1 (Exposé V §7, Exposé IX Théorème 6.1, Exposé X Corollaire 1.7) and SGA 2 (Exposé XII Corollaire 3.5); Hartshorne, *Algebraic Geometry* (Ch. III, Cor. 10.9, Bertini's theorem).

### Proof

**Proof of (1).**
By `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix, "A smooth simply connected target"), $Y$ is smooth, projective, geometrically integral, and geometrically simply connected, meaning $\pi_1^{\mathrm{\acute et}}(Y_{\bar{K}}, \bar{y}) = 1$ for any geometric point $\bar{y}$ of $Y_K$ (say lying over $a \in Y(\mathbb Q)$). By Grothendieck's fundamental exact sequence (SGA 1, Exposé IX, Théorème 6.1),
$$1 \longrightarrow \pi_1^{\mathrm{\acute et}}(Y_{\bar{K}}, \bar{y}) \longrightarrow \pi_1^{\mathrm{\acute et}}(Y_K, \bar{y}) \xrightarrow{\;(p_Y)_*\;} G_K \longrightarrow 1,$$
the structure morphism $p_Y \colon Y_K \to \operatorname{Spec} K$ induces an isomorphism $\pi_1^{\mathrm{\acute et}}(Y_K, \bar{y}) \xrightarrow{\sim} G_K$. By Grothendieck's Galois theory (SGA 1, Exposé V, §7), the finite-étale topos $\mathrm{Sh}_{\mathrm{f\acute et}}(Y_K) \simeq \mathbf{B}\pi_1^{\mathrm{\acute et}}(Y_K, \bar{y})$ is therefore equivalent via $(p_Y)_*$ to $\mathrm{Sh}_{\mathrm{f\acute et}}(\operatorname{Spec} K) \simeq \mathbf{B} G_K$.

For $Y^{N_0}_K$: since $Y_{\bar{K}}$ is proper over an algebraically closed field of characteristic zero, the Künneth formula for $\pi_1^{\mathrm{\acute et}}$ (SGA 1, Exposé X, Corollaire 1.7) gives $\pi_1^{\mathrm{\acute et}}(Y^{N_0}_{\bar{K}}) \cong \pi_1^{\mathrm{\acute et}}(Y_{\bar{K}})^{N_0} = 1$, so the same argument yields $(p_{Y^{N_0}})_* \colon \mathrm{Sh}_{\mathrm{f\acute et}}(Y^{N_0}_K) \xrightarrow{\sim} \mathbf{B} G_K$. This proves (1a).

For (1b): for every $u \in \mathbb N$, $p_Y \circ x_u = \mathrm{id}_{\operatorname{Spec} K}$, so $(p_Y)_* \circ (x_u)_* \simeq \mathrm{id}_{\mathbf{B} G_K}$. Since $(p_Y)_*$ is an equivalence of toposes, $(x_u)_*$ is quasi-inverse to $(p_Y)_*$ for every $u$, and hence $(x_u)_* \simeq (x_v)_*$ as geometric morphisms $\mathbf{B} G_K \to \mathrm{Sh}_{\mathrm{f\acute et}}(Y_K)$ for all $u, v \in \mathbb N$.

For (1c): by `EightManinClassTheorems/EightManinClassTheorems.md` §1, $L \cong E^{2d} \times E^2$ over $E^2$, so every fibre $L_{eP, nP, K}$ is isomorphic over $K$ to $E^{2d}_K$, giving $\mathrm{Sh}_{\mathrm{f\acute et}}(L_{eP, nP, K}) \simeq \mathbf{B}\pi_1^{\mathrm{\acute et}}(E^{2d}_K)$. Moreover, $p_{Y^{N_0}} \circ \iota_{e, n} = p_{L_{eP, nP}}$ is the structure morphism to $\operatorname{Spec} K$. Since $(p_{Y^{N_0}})_*$ is an equivalence, under the identification $L_{eP, nP, K} \cong E^{2d}_K$ the geometric morphisms $(\iota_{e, n})_*$ all correspond to the same structure geometric morphism $\mathbf{B}\pi_1^{\mathrm{\acute et}}(E^{2d}_K) \to \mathbf{B} G_K$, independent of $(e, n)$ and hence independent of whether $n \in W_e$.

**Proof of (2).**
Let $V := \mathbb P^m \times B_*$. By `UniversalManinREquivalence/UniversalRChains.md` §3, $Y_{\mathrm{univ}, \bar{K}} \subset V_{\bar{K}}$ is a smooth complete intersection of $c$ sections $s_1, \dots, s_c \in H^0(V_{\bar{K}}, L_V)$ of the very ample line bundle $L_V = \mathcal O(a_0) \boxtimes H^b$, with $\dim Y_{\mathrm{univ}, \bar{K}} = D_0 \ge m + \dim Z_{\mathrm{univ}}$. Because $Z_{\mathrm{univ}} \subset \mathbb P^m_{\mathbb Q}$ has positive dimension, $m \ge 1$ and $\dim Z_{\mathrm{univ}} \ge 1$, so $D_0 \ge 2$.

We construct a flag of smooth projective complete intersections $Y_{\mathrm{univ}, \bar{K}} = W_c \subset W_{c-1} \subset \cdots \subset W_1 \subset W_0 = V_{\bar{K}}$ by Bertini's theorem. Let $E := \mathrm{span}_{\bar{K}}(s_1, \dots, s_c) \subseteq H^0(V_{\bar{K}}, L_V)$. Because $Y_{\mathrm{univ}, \bar{K}}$ is nonempty (it contains $Z_{\mathrm{univ}, \bar{K}}$) and has codimension $c$ in $V_{\bar{K}}$, the sections $s_1, \dots, s_c$ form a regular sequence at every point of $Y_{\mathrm{univ}, \bar{K}}$, so $\dim_{\bar{K}} E = c$, and their differentials $ds_1, \dots, ds_c$ are linearly independent at every point of $Y_{\mathrm{univ}, \bar{K}}$. Inductively for $j = 1, \dots, c - 1$, assume $W_{j-1} = V(s_1', \dots, s_{j-1}')$ is smooth projective of codimension $j-1$ in $V_{\bar{K}}$, with $s_1', \dots, s_{j-1}' \in E$ linearly independent. On the smooth quasi-projective variety $W_{j-1} \setminus Y_{\mathrm{univ}, \bar{K}}$, the linear system $|E|$ restricted to $W_{j-1}$ is basepoint-free (its base locus is $Y_{\mathrm{univ}, \bar{K}}$). By Bertini's theorem in characteristic zero (Hartshorne, Ch. III, Cor. 10.9), a general $s_j' \in E$ (in particular, linearly independent of $s_1', \dots, s_{j-1}'$) cuts out a divisor $W_j = W_{j-1} \cap V(s_j')$ that is smooth on $W_{j-1} \setminus Y_{\mathrm{univ}, \bar{K}}$. At every point $y \in Y_{\mathrm{univ}, \bar{K}}$, linear independence of $s_1', \dots, s_j'$ in $E$ implies linear independence of $ds_1', \dots, ds_j'$ in the cotangent space of $V_{\bar{K}}$ at $y$, so $W_j$ is smooth at $y$ as well. Setting $W_c = Y_{\mathrm{univ}, \bar{K}}$ completes the flag.

For every $j = 1, \dots, c$, $W_j$ is a smooth ample divisor in the smooth projective variety $W_{j-1}$ of dimension $\dim W_{j-1} \ge D_0 + 1 \ge 3$. Inductively, each $W_j$ is connected and Grothendieck's Lefschetz theorem for $\pi_1^{\mathrm{\acute et}}$ (SGA 2, Exposé XII, Corollaire 3.5) yields isomorphisms
$$\pi_1^{\mathrm{\acute et}}(Y_{\mathrm{univ}, \bar{K}}) \xrightarrow{\;\sim\;} \pi_1^{\mathrm{\acute et}}(W_{c-1}) \xrightarrow{\;\sim\;} \cdots \xrightarrow{\;\sim\;} \pi_1^{\mathrm{\acute et}}(V_{\bar{K}}).$$
By the Künneth formula (SGA 1, Exposé X, Corollaire 1.7) and $\pi_1^{\mathrm{\acute et}}(\mathbb P^m_{\bar{K}}) = 1$, the projection $V_{\bar{K}} = \mathbb P^m_{\bar{K}} \times B_{*, \bar{K}} \to B_{*, \bar{K}}$ induces an isomorphism $\pi_1^{\mathrm{\acute et}}(V_{\bar{K}}) \xrightarrow{\sim} \pi_1^{\mathrm{\acute et}}(B_{*, \bar{K}})$. Hence $\pi_* \colon \pi_1^{\mathrm{\acute et}}(Y_{\mathrm{univ}, \bar{K}}, \bar{y}) \xrightarrow{\sim} \pi_1^{\mathrm{\acute et}}(B_{*, \bar{K}}, \pi(\bar{y}))$ for any geometric point $\bar{y}$ of $Z_{\mathrm{univ}}$ over $p_*$. Applying the five lemma to Grothendieck's fundamental exact sequences (SGA 1, Exposé IX, Théorème 6.1) for $Y_{\mathrm{univ}, K}$ and $B_{*, K}$ gives $\pi_* \colon \pi_1^{\mathrm{\acute et}}(Y_{\mathrm{univ}, K}, \bar{y}) \xrightarrow{\sim} \pi_1^{\mathrm{\acute et}}(B_{*, K}, \pi(\bar{y}))$, and therefore an equivalence of finite-étale toposes
$$\pi_* \colon \mathrm{Sh}_{\mathrm{f\acute et}}(Y_{\mathrm{univ}, K}) \xrightarrow{\;\simeq\;} \mathrm{Sh}_{\mathrm{f\acute et}}(B_{*, K}),$$
proving (2a).

For (2b) and (2c): since $\pi(Z_{\mathrm{univ}, K}) = \{p_*\}$, the composite $Z_{\mathrm{univ}, K} \hookrightarrow Y_{\mathrm{univ}, K} \xrightarrow{\pi} B_{*, K}$ factors through $p_* \colon \operatorname{Spec} K \to B_{*, K}$. Because $\pi_*$ is an equivalence of finite-étale toposes, $\mathrm{Sh}_{\mathrm{f\acute et}}(Z_{\mathrm{univ}, K}) \to \mathrm{Sh}_{\mathrm{f\acute et}}(Y_{\mathrm{univ}, K})$ factors up to natural isomorphism through $(p_*)_* \colon \mathbf{B} G_K \to \mathrm{Sh}_{\mathrm{f\acute et}}(B_{*, K})$. In particular, every marked point $P_i \colon \operatorname{Spec} K \to Z_{\mathrm{univ}, K} \hookrightarrow Y_{\mathrm{univ}, K}$ satisfies $\pi \circ P_i = p_*$, so all $(P_i)_* \colon \mathbf{B} G_K \to \mathrm{Sh}_{\mathrm{f\acute et}}(Y_{\mathrm{univ}, K})$ are pairwise naturally isomorphic.

**Proof of (3).**
For any profinite group $G_K$, $\mathbf{B} G_K$ is an atomic Grothendieck topos and hence Boolean (the complement of any $G_K$-invariant subset is $G_K$-invariant), so its internal logic satisfies full LEM; over $\bar{K}$, $G_{\bar{K}} = 1$ and $\mathbf{B} G_{\bar{K}} \simeq \mathbf{Set}$. Combining (1)–(2) with Theorems 1 and 2 yields the stated dichotomy. $\square$

### Remark (Étale Brauer–Manin Blindness on Evaluation Fibres)

In the conditional fixed-degree-4 setting of `UniversalManinREquivalence/UniversalRChains.md` §4 (and its unconditional counter-machine variant), even passing from $Y_{\mathrm{univ}}$ to the coarse evaluation fibres $M_{P_i, P_j}$ does not restore visibility to finite-étale invariants: every $M_{P_i, P_j}$ admits an étale Brauer–Manin adelic point $M_{P_i, P_j}(\mathbb A_{\mathbb Q})^{\mathrm{\acute et}, \mathrm{Br}} \neq \varnothing$, regardless of whether $M_{P_i, P_j}(\mathbb Q)$ is empty ($P_i \not\sim_R P_j$) or nonempty ($P_i \sim_R P_j$).

### Why New

`EightManinClassTheorems/EightManinClassTheorems.md` establishes geometric simple connectedness of $Y$, and `UniversalManinREquivalence/UniversalRChains.md` constructs $Y_{\mathrm{univ}}$ as a simultaneous complete intersection in $\mathbb P^m \times C^N$ without computing $\pi_1^{\mathrm{\acute et}}(Y_{\mathrm{univ}})$. Theorem 3 supplies the Bertini–Lefschetz proof that $\mathrm{Sh}_{\mathrm{f\acute et}}(Y_{\mathrm{univ}, K}) \simeq \mathrm{Sh}_{\mathrm{f\acute et}}(C^N_K)$ and frames the geometric phenomenon as a sharp **topos-theoretic dichotomy**: the classical Boolean Grothendieck topos $\mathrm{Sh}_{\mathrm{f\acute et}}$ collapses all marked $R$-equivalence points and incidence fibres to a single point, whereas the realizability topos $\mathcal{E}\mathrm{ff}$ faithfully detects the entire universal c.e. structure.

### Weakest Step

In Part (2), the Bertini-flag argument relies on characteristic zero (for Bertini's theorem, Hartshorne Ch. III Cor. 10.9, and Künneth for $\pi_1^{\mathrm{\acute et}}$ of proper varieties, SGA 1 Exposé X Cor. 1.7). In positive characteristic, wild ramification can obstruct both Künneth and Bertini smoothness.

---

## Candidates Examined and Killed

| Candidate Idea | Why Tempting | Reason Killed |
| :--- | :--- | :--- |
| **1. Claiming $Q_R = N / R_{\mathrm{wp}}$ is NOT $\neg\neg$-separated (not an assembly) in $\mathcal{E}\mathrm{ff}$.** | Since $R_{\mathrm{wp}}$ is undecidable, one might expect its quotient $Q_R$ to fail $\neg\neg$-separatedness in $\mathcal{E}\mathrm{ff}$. | **False.** In $\mathcal{E}\mathrm{ff}$, $N / R$ is $\neg\neg$-separated iff $R$ is $\neg\neg$-closed. Because $R_{\mathrm{wp}}$ is $\Sigma^0_1$ and **Markov's Principle** holds in $\mathcal{E}\mathrm{ff}$, $R_{\mathrm{wp}}$ *is* $\neg\neg$-closed, so $Q_R$ *is* $\neg\neg$-separated — in fact it is a **modest set (PER)**. Its genuine pathologies are failure of decidability and projectivity (Theorem 2(2)–(3)). |
| **2. Embedding the Rosolini dominance $\Sigma$ into $Q_R$ via universality of $R_{\mathrm{wp}}$ (Theorem 2(5)).** | Since $\Sigma$ is a quotient of $N$ in $\mathcal{E}\mathrm{ff}$ and $Q_R$ is universal for $\Sigma$-quotients of $N$, one might try to embed $\Sigma \hookrightarrow Q_R$. | **False.** The equivalence relation $e \sim_\Sigma e' \iff (W_e \neq \varnothing \leftrightarrow W_{e'} \neq \varnothing)$ defining $\Sigma$ is $\Delta^0_2$, *not* $\Sigma^0_1$ (the class of $\bot$ is $\Pi^0_1$-complete). In fact, as proved in Theorem 2(4), **every morphism $\Sigma \to Q_R$ in $\mathcal{E}\mathrm{ff}$ is constant** ($Q_R$ is internally $\Sigma$-orthogonal). |
| **3. Stating Theorem 3 for the full small étale topos $\mathrm{Sh}_{\mathrm{\acute et}}(Y_K)$ instead of $\mathrm{Sh}_{\mathrm{f\acute et}}(Y_K)$.** | Replacing $\mathrm{Sh}_{\mathrm{f\acute et}}(Y_K)$ by $\mathrm{Sh}_{\mathrm{\acute et}}(Y_K)$ would look like a stronger topos-theoretic blindness statement. | **False.** The small étale topos $\mathrm{Sh}_{\mathrm{\acute et}}(Y_K)$ distinguishes distinct rational points $x_u \neq x_v$ via skyscraper sheaves and stalk functors and remembers all higher $\ell$-adic cohomology $H^i_{\mathrm{\acute et}}(Y_{\bar{K}}, \mathbb Z_\ell)$. Only the **finite-étale topos** $\mathrm{Sh}_{\mathrm{f\acute et}}(Y_K) \simeq \mathbf{B}\pi_1^{\mathrm{\acute et}}(Y_K)$ collapses to $\mathbf{B} G_K$. |
| **4. Forming $Y(\mathbb R) / R$ over the Cauchy reals $\mathbb R_C$ in $\mathcal{E}\mathrm{ff}$ as a $\neg\neg$-separated $\Sigma$-quotient.** | Since $Y(\mathbb Q)/R$ is a modest set in $\mathcal{E}\mathrm{ff}$, one might attempt the same for $Y(\mathbb R)/R$ over the real numbers object $\mathbb R_C$. | **Blocked / False.** By `EightManinClassTheorems/EightManinClassTheorems.md` §§5–6, Manin $R$-equivalence over $\mathbb R$ reaches the analytical hierarchy ($\Sigma^1_1$-completeness for uncountability of incidence closures, $\Sigma^1_{s-1}$-completeness for prenex theories); $R$-equivalence on Cauchy reals is not $\Sigma^0_1$, so Markov's Principle does not apply to yield $\neg\neg$-closedness. |
