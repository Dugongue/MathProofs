# Rank-Four Coxeter Automorphisms, Order-$2^{10}$ Fusion Systems, and Cubic-Graph $\{0,1\}$-Box Bisections in the Manin Hierarchy

> **Status**: Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00887` or `hexagon:2612.00890`.

---

## Summary of Main Results

This package establishes sharp crossover theorems uniting two December 2026 group-theory preprints (`arXiv:2612.13222` and `arXiv:2612.12978`) and two December 2026 cubic-graph works (`hexagon:2612.00887` and `hexagon:2612.00890`) with the Manin project's bilinear-form rigidity hierarchy, finite-group equation complexity walls (`OneRelatorHopfGeomorphismsAndGroupManinCrossover`), and $\Delta = 3$ $\{0,1\}$-box complexity stratification (`InterleavedCodesQAC0ForcingAndBilinearManinCrossover`):

| Theorem | Primary Input(s) | Core Statement | Status / Hypotheses |
|---|---|---|---|
| **Theorem 1A** (Bilinear Gram Rigidity & Square-Diagram $\operatorname{Out}(W)$ Computability) | `arXiv:2612.13222` (Mahato–Naik–Patro) + Tits (1969) | Every rank-$4$ Coxeter system $(W, S)$ is uniquely recovered from its $4 \times 4$ symmetric bilinear Gram matrix $B_M$ ($B_{ij} = -\cos(\pi/m_{ij})$), whose inertia $(p_+, p_0, p_-)$ is effectively decidable; every such $W$ is linear, residually finite, Hopfian, and has decidable word problem. For the square defining graph $C_4$, strong rigidity (`arXiv:2612.13222`) yields $\operatorname{Aut}(W) = \operatorname{Inn}(W) \cdot \operatorname{Aut}_{\mathrm{diag}}(W, S)$, so $|\operatorname{Out}(W)| \mid 8$, every automorphism preserves $B_M$ up to $D_4$-permutation congruence and $W$-conjugacy in $O(B_M)$, and Coxeter-system isomorphism reduces to $O(1)$ permutation-congruence of $4 \times 4$ Gram matrices (contrasting with $\Sigma^0_1$-complete geomorphism/isomorphism problems in `OneRelatorHopfGeomorphismsAndGroupManinCrossover`). | Gram recovery, inertia, Hopfian/word-problem properties unconditional; $C_4$ rigidity & $\operatorname{Out}(W)$ finiteness unconditional modulo `arXiv:2612.13222` |
| **Theorem 1B** (Sharp Rank-$4$ Diagram Dichotomy: Infinite $\operatorname{Out}(W)$ on the Paw Diagram) | `arXiv:2612.13222` + Bass–Serre theory | For the rank-$4$ paw Coxeter group $W = \tilde{A}_2 *_{\langle s_3 \rangle} (C_2 \times C_2)$ ($m_{12} = m_{23} = m_{31} = 3$, $m_{34} = 2$, $m_{14} = m_{24} = \infty$), the element $t = (s_1 s_3 s_2)^2 \in \tilde{A}_2$ has infinite order and commutes with $s_3$, and the Dehn-twist family $\phi_k(s_4) = t^k s_4 t^{-k}$ ($\phi_k(s_i) = s_i$ for $i \le 3$) embeds $\mathbb{Z} \hookrightarrow \operatorname{Out}(W)$. Thus strong rigidity and finite $\operatorname{Out}(W)$ fail sharply across rank-$4$ Coxeter defining graphs. | Unconditional |
| **Theorem 2A** ($2$-Local Fusion Ignition of Global $\mathrm{NP}$-Completeness & Exponential Word-Map Entropy) | `arXiv:2612.13383` + Goldmann–Russell (2002) + Frobenius (1901) | Every nontrivial finite $2$-group $S$ sits on the nilpotent complexity floor ($\mathsf{EQN}(S) \in \mathrm{P}$, $d(S) = 1$). Yet for *every* finite group $G$ realizing a nontrivial saturated fusion system $\mathcal{F} = \mathcal{F}_S(G) \neq \mathcal{F}_S(S)$, $G$ is necessarily non-nilpotent, forcing $\mathsf{EQN}(G)$ to be $\mathrm{NP}$-complete, $d(G) \ge 2$, and worst-case straight-line program complexity $\Omega(n^{c(G)-1} d(G)^n)$. Under $O_{2'}(G) = 1$, $G$ is nilpotent $\iff \mathcal{F}_S(G) = \mathcal{F}_S(S) \iff \mathsf{EQN}(G) \in \mathrm{P}$; $S_3 = C_3 \rtimes C_2$ shows $O_{2'}(G) = 1$ is sharp. | Unconditional modulo `arXiv:2612.13383` |
| **Theorem 2B** (Exact $2^{10}$ Exotic-Decoupling Threshold) | `arXiv:2612.12978` (Burrell–Gautam–Lynd–van Beek) + `arXiv:2612.13383` | For every $2$-group $S$ of order $|S| \le 2^9$, every nontrivial saturated fusion system $\mathcal{F} \neq \mathcal{F}_S(S)$ is realized by a finite non-nilpotent group $G$ with $\mathsf{EQN}(G)$ $\mathrm{NP}$-complete and $d(G) \ge 2$. At $|S| = 2^{10}$, the Benson–Solomon system $\mathcal{F}_{\mathrm{Sol}}(3)$ on $S \in \mathrm{Syl}_2(\mathrm{Spin}_7(3))$ is the *unique* exotic saturated fusion system of order $\le 2^{10}$, giving the exact minimal order where nontrivial $2$-local fusion decouples from realizable $\mathrm{NP}$-complete global equation complexity. | Unconditional modulo `arXiv:2612.12978`, `arXiv:2612.13383` |
| **Theorem 3A** ($\{0,1\}$-Box Ban–Linial Characterization, Isomorphic-Matching Identity, Greedy Unbalanced Solvability & Petersen Kneser Obstruction) | Elementary graph theory + Erdős–Ko–Rado | For every cubic graph $G$ on $2m$ vertices: (1) Ban–Linial bisections coincide with $\{0,1\}$-box solutions of $2 - 2x_v \le \sum_{u \in N(v)} x_u \le 3 - 2x_v$ ($\forall v$), $\sum_v x_v = m$ (equivalently $s_v \sum_{u \in N(v)} s_u \le -1$, $\sum_v s_v = 0$ on $\{-1,+1\}^V$); (2) every Ban–Linial bisection automatically induces isomorphic matchings $G[A] \cong G[B]$ and a balanced cut of size $e(A, B) \ge 2m = \frac{2}{3}|E(G)|$; (3) dropping balance yields an $O(n)$-time greedy local-max-cut solver; (4) the Petersen graph $P_{10} = \mathrm{KG}(5, 2)$ admits *no* Ban–Linial bisection. | Unconditional |
| **Theorem 3B** ($\mathrm{TFNP}$ Totality & Three-Tier Cubic $\{0,1\}$-Box Complexity Stratification) | `hexagon:2612.00887` + Bui–Chaudhuri–Leighton–Sipser (1987) + `arXiv:2612.13418` | Conditionally on `hexagon:2612.00887`, the Ban–Linial bisection search problem on connected bridgeless cubic graphs $G \not\cong P_{10}$ is total ($\in \mathrm{TFNP}$, decision version in $\mathrm{P}$), forming a sharp three-tier $\Delta = 3$ $\{0,1\}$-box hierarchy alongside unconditional $\mathrm{NP}$-completeness of cubic $\mathsf{MIN\text{-}BISECTION}$ and $\Sigma_2^p$-completeness of worst-case coordinate pinning at $\Delta \le 3$ (`InterleavedCodesQAC0ForcingAndBilinearManinCrossover`, Thm 3.2). | **Conditional on `hexagon:2612.00887`** (for $\mathrm{TFNP}$ totality); $\mathrm{NP}$-completeness and $\Sigma_2^p$-completeness unconditional (modulo `arXiv:2612.13418`) |
| **Theorem 3C** (Generalized Petersen Graphs: Polylogarithmic Monoid-Cayley Decidability & Retract-Core Collapse) | `hexagon:2612.00890` + `hexagon:2612.00887` | Every generalized Petersen graph $G(n, k)$ ($0 < k < n/2$) is connected, bridgeless, and cubic, and is bipartite iff $n$ is even and $k$ is odd (unconditionally yielding a $0$-monochromatic-edge Ban–Linial bisection). Conditionally on `hexagon:2612.00890`, $2$-generator monoid Cayley realizability of $G(n, k)$ is decidable in $O(\log^2 n)$ deterministic time via the congruence test $(n,k) \in \{(5,2),(10,3)\} \lor k^2 \equiv 1 \pmod n \lor k^2 \equiv \pm k \pmod n$, and every endomorphism image of a non-bipartite $G(n, k)$ is a retract (admitting an idempotent $r^2 = r$ onto it). | Structural/bipartite properties unconditional; monoid-Cayley decidability & retract collapse **Conditional on `hexagon:2612.00890`** |

---

## 1. Pillar I: Rank-$4$ Coxeter Automorphisms, Bilinear Gram Rigidity, and the $\operatorname{Out}(W)$ Dichotomy

### 1.1 Preliminaries and Cited Results from `arXiv:2612.13222`

Let $(W, S)$ be a Coxeter system of finite rank $n = |S|$ with Coxeter matrix $M = (m_{st})_{s, t \in S}$, where $m_{ss} = 1$ and $m_{st} = m_{ts} \in \mathbb{Z}_{\ge 2} \cup \{\infty\}$ for $s \neq t$, so that
$$W = \big\langle S \;\big|\; (st)^{m_{st}} = 1 \text{ for all } s, t \in S \text{ with } m_{st} < \infty \big\rangle.$$
The **defining graph** (or presentation diagram) $\Gamma(W, S)$ is the edge-labeled simple graph with vertex set $S$ in which distinct vertices $s, t \in S$ are joined by an edge labeled $m_{st}$ whenever $m_{st} < \infty$ (and non-adjacent when $m_{st} = \infty$). A **diagram automorphism** is a permutation $\alpha \in \operatorname{Sym}(S)$ satisfying $m_{\alpha(s)\alpha(t)} = m_{st}$ for all $s, t \in S$; the group of diagram automorphisms is denoted $\operatorname{Aut}_{\mathrm{diag}}(W, S) \le \operatorname{Aut}(W)$.

Associated to $(W, S)$ is its canonical **$n \times n$ symmetric bilinear Gram matrix** $B_M = (B_{st})_{s, t \in S} \in \mathbb{R}^{S \times S}$ defined by
$$B_{st} := \begin{cases} 1 & \text{if } s = t, \\ -\cos(\pi / m_{st}) & \text{if } s \neq t \text{ and } m_{st} < \infty, \\ -1 & \text{if } m_{st} = \infty. \end{cases}$$
Let $V = \mathbb{R}^S$ equipped with the symmetric bilinear form $B_M$. The **Tits geometric representation** $\sigma : W \to \mathrm{GL}(V)$ defined on generators by the reflections
$$\sigma(s)(v) := v - 2 B_M(v, e_s) e_s \qquad (s \in S,\ v \in V)$$
is faithful and preserves $B_M$ identically, i.e., $\sigma(W) \le O(V, B_M)$ (Tits 1969; Bourbaki, *Lie Groups and Lie Algebras*, Ch. V, §4).

In `arXiv:2612.13222` (*"Automorphisms of rank four Coxeter groups"*), Arijit Mahato, Tushar Kanta Naik, and A Rameswar Patro analyze $\operatorname{Aut}(W)$ for rank-$4$ Coxeter systems $(W, S)$ according to their $4$-vertex defining graphs. Beyond the previously settled or straightforward cases, they establish:
- **(MNP-1)** For the **square defining graph** ($C_4$), $(W, S)$ is **strongly rigid**, and $\operatorname{Aut}(W) = \operatorname{Inn}(W) \cdot \operatorname{Aut}_{\mathrm{diag}}(W, S)$ (the product of the inner and diagram automorphisms).
- **(MNP-2)** For the **path defining graph** ($P_4$), $\operatorname{Aut}(W)$ is generated by inner automorphisms, diagram automorphisms, transvections, and partial conjugations.
- **(MNP-3)** For the **paw** ($K_3$ plus a pendant edge) and **diamond** ($K_4 - e$) defining graphs, $W$ splits as an amalgamated free product of proper standard parabolic subgroups, and this splitting governs $\operatorname{Aut}(W)$.

---

### 1.2 Theorem 1A (Bilinear Gram Rigidity and Square-Diagram $\operatorname{Out}(W)$ Computability)

**Theorem 1A.** *Let $(W, S)$ be a Coxeter system of rank $4$ with Coxeter matrix $M = (m_{ij})_{1 \le i,j \le 4}$ and $4 \times 4$ symmetric bilinear Gram matrix $B_M$.*
1. *(Unconditional Gram Recovery, Inertia Decidability, and Hopfian/Word-Problem Regularity)*
   - *The map $M \mapsto B_M$ is injective and effectively invertible: $m_{ij} = \infty$ iff $B_{ij} = -1$, and $m_{ij} = \pi / \arccos(-B_{ij})$ otherwise.*
   - *The Sylvester inertia $(p_+, p_0, p_-)$ of $B_M$ (hence whether $W$ is finite/spherical [$p_+ = 4$], irreducible affine [$p_+ = 3, p_0 = 1$], or infinite non-affine [$p_- \ge 1$]) is decidable in exact algebraic arithmetic over the real cyclotomic field $K_M := \mathbb{Q}(\{\cos(\pi/m_{ij}) : m_{ij} < \infty\})$.*
   - *Every rank-$4$ Coxeter group $W$ is finitely generated linear over $\mathbb{R}$, hence residually finite and Hopfian, and has a decidable word problem.*
2. *(Square-Diagram Strong Rigidity, Bilinear-Form Invariance, and $O(1)$ Isomorphism Reduction — modulo `arXiv:2612.13222`)* *Suppose the defining graph $\Gamma(W, S)$ is the square $C_4$. Then:*
   - *$\operatorname{Out}(W) = \operatorname{Aut}(W)/\operatorname{Inn}(W)$ is a quotient of $\operatorname{Aut}_{\mathrm{diag}}(W, S) \le D_4$, hence is finite of order dividing $8$ and explicitly computable from the four finite edge labels of $C_4$.*
   - *Every automorphism $\phi \in \operatorname{Aut}(W)$ is realized inside the orthogonal group $O(V, B_M)$ up to a diagram permutation: there exist $w \in W$ and $\alpha \in \operatorname{Aut}_{\mathrm{diag}}(W, S)$ with permutation matrix $P_\alpha \in S_4 \cap O(V, B_M)$ such that*
     $$\sigma(\phi(x)) = \sigma(w) P_\alpha \, \sigma(x) \, P_\alpha^{-1} \sigma(w)^{-1} \qquad (\forall x \in W),$$
     *so $\phi$ preserves the bilinear Gram matrix $B_M$ identically via the orthogonal transformation $\sigma(w) P_\alpha \in O(V, B_M)$.*
   - *For any other Coxeter system $(W', S')$, $W \cong W'$ as abstract groups if and only if $|S'| = 4$ and there exists a permutation matrix $P \in S_4$ such that $P^\top B_M P = B_{M'}$, which is decidable in at most $24$ matrix comparisons ($O(1)$ arithmetic operations).*

**Proof.**

*Part 1.* On the extended interval $[2, \infty]$, the function $f(x) := -\cos(\pi / x)$ (with $f(\infty) := -1$) is strictly decreasing from $f(2) = 0$ to $f(\infty) = -1$. Hence $B_{ij} = f(m_{ij})$ uniquely determines $m_{ij} \in \mathbb{Z}_{\ge 2} \cup \{\infty\}$ for all $i \neq j$.

For inertia decidability, each entry $B_{ij} = -\cos(\pi/m_{ij})$ (when $m_{ij} < \infty$) is a real algebraic integer of degree $\varphi(2m_{ij})/2$ over $\mathbb{Q}$ (as the real part of $-e^{i\pi/m_{ij}}$). Hence $B_M$ has entries in the finite-degree computable real algebraic number field $K_M \subset \mathbb{R}$. Its characteristic polynomial $\chi_{B_M}(t) = \det(t I_4 - B_M) \in K_M[t]$ is a monic degree-$4$ polynomial with all roots real (since $B_M$ is real symmetric). By Descartes's rule of signs (since all roots are real, the number of positive roots equals the number of sign changes in the coefficient sequence of $\chi_{B_M}(t)$, the multiplicity of $0$ is the lowest degree of a nonzero term, and $p_- = 4 - p_+ - p_0$), and exact sign determination in the real algebraic field $K_M$, the inertia $(p_+, p_0, p_-)$ is effectively decidable.

Finally, the Tits representation $\sigma : W \hookrightarrow \mathrm{GL}_4(\mathbb{R})$ is faithful, so $W$ is a finitely generated linear group over $\mathbb{R}$. By Mal'cev's theorem (1940), every finitely generated linear group over a field is residually finite and therefore Hopfian. The word problem in $W$ is decidable both by Tits's M-operation algorithm (Tits 1969) and directly by multiplying the $4 \times 4$ matrices $\sigma(s_i) \in \mathrm{GL}_4(K_M)$ in exact algebraic arithmetic and testing equality with $I_4$.

*Part 2.* Assume $\Gamma(W, S) \cong C_4$. By **(MNP-1)** (`arXiv:2612.13222`), $\operatorname{Aut}(W) = \operatorname{Inn}(W) \cdot \operatorname{Aut}_{\mathrm{diag}}(W, S)$. Therefore the composite homomorphism
$$\operatorname{Aut}_{\mathrm{diag}}(W, S) \hookrightarrow \operatorname{Aut}(W) \twoheadrightarrow \operatorname{Aut}(W)/\operatorname{Inn}(W) = \operatorname{Out}(W)$$
is surjective, so $\operatorname{Out}(W)$ is isomorphic to a quotient of $\operatorname{Aut}_{\mathrm{diag}}(W, S)$. Every diagram automorphism of $(W, S)$ is in particular a graph automorphism of the underlying $4$-cycle $C_4$, whose automorphism group is the dihedral group $D_4$ of order $8$. Hence $|\operatorname{Out}(W)| \mid |\operatorname{Aut}_{\mathrm{diag}}(W, S)| \mid 8$.

Let $\phi \in \operatorname{Aut}(W)$. By **(MNP-1)**, we may write $\phi = \operatorname{ad}_w \circ \alpha$ for some $w \in W$ and $\alpha \in \operatorname{Aut}_{\mathrm{diag}}(W, S)$. Let $P_\alpha \in \mathrm{GL}_4(\mathbb{R})$ be the permutation matrix defined by $P_\alpha e_s = e_{\alpha(s)}$ ($s \in S$). Since $m_{\alpha(s)\alpha(t)} = m_{st}$ for all $s, t \in S$, we have $B_M(P_\alpha e_s, P_\alpha e_t) = B_{\alpha(s)\alpha(t)} = B_{st} = B_M(e_s, e_t)$, so $P_\alpha \in O(V, B_M)$ and $P_\alpha^\top B_M P_\alpha = B_M$. Moreover, for every generator $s \in S$ and $v \in V$,
$$\big(P_\alpha \sigma(s) P_\alpha^{-1}\big)(v) = P_\alpha\!\left(P_\alpha^{-1} v - 2 B_M(P_\alpha^{-1} v, e_s) e_s\right) = v - 2 B_M(v, P_\alpha e_s) P_\alpha e_s = \sigma(\alpha(s))(v).$$
Since $S$ generates $W$, we have $\sigma(\alpha(x)) = P_\alpha \sigma(x) P_\alpha^{-1}$ for all $x \in W$, and hence
$$\sigma(\phi(x)) = \sigma(w \alpha(x) w^{-1}) = \sigma(w) P_\alpha \, \sigma(x) \, P_\alpha^{-1} \sigma(w)^{-1}.$$
Because both $\sigma(w)$ and $P_\alpha$ belong to $O(V, B_M)$, their product $\sigma(w) P_\alpha$ lies in $O(V, B_M)$ and preserves $B_M$ identically.

Finally, strong rigidity of $(W, S)$ (`arXiv:2612.13222`) means that any two Coxeter generating sets of $W$ are conjugate in $W$. If $\psi : W' \xrightarrow{\sim} W$ is an isomorphism from another Coxeter system $(W', S')$, then $\psi(S')$ is a Coxeter generating set of $W$, so there exists $w \in W$ such that $w \psi(S') w^{-1} = S$. Thus $\operatorname{ad}_w \circ \psi$ restricts to a bijection $S' \to S$ preserving all pairwise orders $m'_{s't'} = m_{st}$, i.e., $|S'| = 4$ and there exists $P \in S_4$ with $P^\top B_M P = B_{M'}$. Conversely, $P^\top B_M P = B_{M'}$ implies $M$ and $M'$ are permutation-equivalent by Part 1, hence $W \cong W'$. Checking all $|S_4| = 24$ permutations decides isomorphism in $O(1)$ operations. $\square$

**Remark (Contrast with Group-Manin $\Sigma^0_1$-Completeness).** In `OneRelatorHopfGeomorphismsAndGroupManinCrossover` (Theorems 2A–2B), fixed-target geomorphism-image realizability and degree-$1$ geomorphism isomorphism testing are $\Sigma^0_1$-complete, and the one-relator group $\mathrm{BS}(2,3)$ exhibits non-Hopfian wildness. Theorem 1A places square-diagram rank-$4$ Coxeter groups at the opposite extreme of the group-Manin hierarchy: Hopfian, residually finite, with finite $\operatorname{Out}(W)$ of order dividing $8$, exact orthogonal Gram invariance, and $O(1)$-decidable Coxeter-system isomorphism.

---

### 1.3 Theorem 1B (Sharp Rank-$4$ Diagram Dichotomy: Infinite $\operatorname{Out}(W)$ on the Paw Diagram)

We now prove unconditionally that strong rigidity and finiteness of $\operatorname{Out}(W)$ fail sharply among rank-$4$ Coxeter groups as soon as the defining graph admits an amalgamated free product splitting (`arXiv:2612.13222`, **(MNP-3)**).

**Theorem 1B (Unconditional).** *Let $(W, S)$ be the rank-$4$ Coxeter system with paw defining graph ($K_3$ on $\{s_1, s_2, s_3\}$ plus pendant edge $\{s_3, s_4\}$) and Coxeter matrix*
$$m_{12} = m_{23} = m_{31} = 3, \qquad m_{34} = 2, \qquad m_{14} = m_{24} = \infty.$$
*Let $t := (s_1 s_3 s_2)^2 \in W_{\{1,2,3\}} \cong \tilde{A}_2$. Then:*
1. *$t$ has infinite order in $W$ and commutes with $s_3$.*
2. *For every $k \in \mathbb{Z}$, the assignment*
   $$\phi_k(s_i) := s_i \quad (i \in \{1, 2, 3\}), \qquad \phi_k(s_4) := t^k s_4 t^{-k}$$
   *extends to a well-defined automorphism $\phi_k \in \operatorname{Aut}(W)$ with $\phi_k \circ \phi_\ell = \phi_{k+\ell}$.*
3. *For every $k \neq 0$, $\phi_k \notin \operatorname{Inn}(W)$; consequently, $k \mapsto [\phi_k]$ defines an injective homomorphism $\mathbb{Z} \hookrightarrow \operatorname{Out}(W)$, and $\operatorname{Out}(W)$ is infinite.*

**Proof.**

*Part 1.* We first verify $s_3 t s_3 = t$ purely algebraically from the braid relations $s_3 s_1 s_3 = s_1 s_3 s_1$, $s_3 s_2 s_3 = s_2 s_3 s_2$, and $s_1 s_2 s_1 = s_2 s_1 s_2$ of $W_{\{1,2,3\}} \cong \tilde{A}_2$:
$$\begin{aligned}
s_3 t s_3 &= (s_3 s_1 s_3) s_2 s_1 (s_3 s_2 s_3) \\
&= (s_1 s_3 s_1) s_2 s_1 (s_2 s_3 s_2) \\
&= s_1 s_3 (s_1 s_2 s_1) s_2 s_3 s_2 \\
&= s_1 s_3 (s_2 s_1 s_2) s_2 s_3 s_2 \\
&= s_1 s_3 s_2 s_1 s_3 s_2 = t,
\end{aligned}$$
where the last step uses $s_2^2 = 1$. Since $s_3^2 = 1$, this gives $s_3 t = t s_3$.

To see that $t$ has infinite order, consider the standard Euclidean reflection representation $\rho : \tilde{A}_2 \to \operatorname{Isom}(\mathbb{R}^2)$ across the sides of the equilateral triangle with vertices $A = (0, \sqrt{3})$, $B = (-1, 0)$, and $C = (1, 0)$, where $\rho(s_3)$ reflects across $BC$ ($y = 0$), $\rho(s_1)$ reflects across $AC$ (unit normal $n_1 = (\frac{\sqrt{3}}{2}, \frac{1}{2})$), and $\rho(s_2)$ reflects across $AB$ (unit normal $n_2 = (-\frac{\sqrt{3}}{2}, \frac{1}{2})$). The mirrors meet pairwise at angle $\pi/3$, so $\rho$ is a well-defined homomorphism. The linear part of $\rho(s_3 s_2)$ is rotation by $-2\pi/3$, so the linear part of $\rho(s_1 s_3 s_2)$ is a reflection; hence $\rho(t) = \rho(s_1 s_3 s_2)^2$ is a pure translation of $\mathbb{R}^2$. Evaluating $\rho(t)$ on $B = (-1, 0)$:
- $\rho(s_2)(B) = B = (-1, 0)$ and $\rho(s_3)(B) = (-1, 0)$;
- $\rho(s_1)(-1, 0) = (-1, 0) - 2\big((-2, 0) \cdot n_1\big) n_1 = (-1, 0) + 2\sqrt{3}(\frac{\sqrt{3}}{2}, \frac{1}{2}) = (2, \sqrt{3})$;
- $\rho(s_2)(2, \sqrt{3}) = (2, \sqrt{3}) - 2\big((3, \sqrt{3}) \cdot n_2\big) n_2 = (2, \sqrt{3}) + 2\sqrt{3}(-\frac{\sqrt{3}}{2}, \frac{1}{2}) = (-1, 2\sqrt{3})$;
- $\rho(s_3)(-1, 2\sqrt{3}) = (-1, -2\sqrt{3})$;
- $\rho(s_1)(-1, -2\sqrt{3}) = (-1, -2\sqrt{3}) - 2\big((-2, -2\sqrt{3}) \cdot n_1\big) n_1 = (-1, -2\sqrt{3}) + 4\sqrt{3}(\frac{\sqrt{3}}{2}, \frac{1}{2}) = (5, 0)$.

Thus $\rho(t)$ is translation by $(6, 0)$, so $\rho(t^k)(B) = (-1 + 6k, 0) \neq B$ for all $k \neq 0$. Therefore $t$ has infinite order in $\tilde{A}_2 \le W$.

*Part 2.* Because $m_{14} = m_{24} = \infty$, the defining presentation of $W$ is the amalgamated free product
$$W = A *_C B, \qquad A := W_{\{1,2,3\}} \cong \tilde{A}_2, \quad B := W_{\{3,4\}} \cong C_2 \times C_2, \quad C := \langle s_3 \rangle \cong C_2.$$
For each $k \in \mathbb{Z}$, $\phi_k$ restricts to the identity on $A$ (hence preserves all relations of $A$), sends $s_4$ to the involution $t^k s_4 t^{-k}$, and satisfies
$$\phi_k(s_3)\phi_k(s_4) = s_3 t^k s_4 t^{-k} = t^k s_3 s_4 t^{-k} = t^k s_4 s_3 t^{-k} = (t^k s_4 t^{-k}) s_3 = \phi_k(s_4)\phi_k(s_3)$$
since $t$ commutes with $s_3$ by Part 1. Hence $\phi_k$ defines an endomorphism of $W$. Because $\phi_k(t) = t$ (as $t \in A$), we have
$$(\phi_k \circ \phi_\ell)(s_4) = \phi_k(t^\ell s_4 t^{-\ell}) = t^\ell (t^k s_4 t^{-k}) t^{-\ell} = t^{k+\ell} s_4 t^{-(k+\ell)} = \phi_{k+\ell}(s_4),$$
and $(\phi_k \circ \phi_\ell)(s_i) = s_i = \phi_{k+\ell}(s_i)$ for $i \le 3$. In particular $\phi_k \circ \phi_{-k} = \mathrm{id}_W$, so $\phi_k \in \operatorname{Aut}(W)$ and $k \mapsto \phi_k$ is a homomorphism $\mathbb{Z} \to \operatorname{Aut}(W)$.

*Part 3.* Suppose $\phi_k = \operatorname{ad}_w$ for some $w \in W$ and $k \in \mathbb{Z}$. Since $\phi_k$ fixes $A = W_{\{1,2,3\}}$ pointwise, $w$ centralizes $A$. Let $T$ be the Bass–Serre tree of the splitting $W = A *_C B$, and let $v_A \in V(T)$ be the vertex with stabilizer $A$. Since $A \not\le C = \langle s_3 \rangle$ (indeed $A$ is infinite while $|C| = 2$), $A$ fixes no edge incident to $v_A$, so $v_A$ is the **unique** vertex of $T$ fixed by $A$. Because $w A w^{-1} = A$, $w$ must preserve the fixed-point set $\{v_A\}$ of $A$, whence $w \in \operatorname{Stab}_W(v_A) = A$.

Thus $w \in Z(A) = Z(\tilde{A}_2)$. In the faithful Euclidean representation $\rho : \tilde{A}_2 \hookrightarrow \operatorname{Isom}(\mathbb{R}^2)$, any isometry commuting with the reflections $\rho(s_1), \rho(s_2), \rho(s_3)$ must preserve each of the three non-parallel mirror lines $AC, AB, BC$, hence must fix all three triangle vertices $A, B, C$ and therefore be the identity of $\operatorname{Isom}(\mathbb{R}^2)$. Thus $Z(A) = \{1\}$, forcing $w = 1$ and $\phi_k = \mathrm{id}_W$.

In particular, $t^k s_4 t^{-k} = s_4$, i.e., $t^k s_4 t^{-k} s_4 = 1$ in $A *_C B$. If $k \neq 0$, then $t^k \in A \setminus C$ (since $t$ has infinite order while $|C| = 2$) and $s_4 \in B \setminus C$, so $t^k \cdot s_4 \cdot t^{-k} \cdot s_4$ is a reduced alternating word of length $4$ in $A *_C B$ and hence cannot equal $1$ (by the normal form theorem for amalgamated free products). Therefore $k = 0$. This proves $\ker(\mathbb{Z} \to \operatorname{Out}(W)) = \{0\}$, so $\mathbb{Z} \hookrightarrow \operatorname{Out}(W)$. $\square$

---

## 2. Pillar II: Saturated Fusion Systems at Order $2^{10}$ vs. Global Finite-Group Equation Complexity

### 2.1 Preliminaries and Cited Results from `arXiv:2612.12978` and `arXiv:2612.13383`

Let $p$ be a prime and $S$ a finite $p$-group. A **fusion system** $\mathcal{F}$ on $S$ is a category whose objects are the subgroups of $S$ and whose morphisms $\operatorname{Hom}_{\mathcal{F}}(P, Q)$ consist of injective group homomorphisms $P \hookrightarrow Q$ containing all $S$-conjugation maps $\operatorname{Hom}_S(P, Q)$ and closed under factorization into isomorphisms followed by inclusions. A fusion system $\mathcal{F}$ is **saturated** if it satisfies the Sylow and extension axioms (Broto–Levi–Oliver 2003; Aschbacher–Kessar–Oliver 2011).

For any finite group $G$ with Sylow $p$-subgroup $S \in \mathrm{Syl}_p(G)$, the **$p$-local fusion system** $\mathcal{F}_S(G)$ has morphisms $\operatorname{Hom}_{\mathcal{F}_S(G)}(P, Q) := \{ c_g|_P : g \in G,\ g P g^{-1} \le Q \}$, and is always saturated. A saturated fusion system $\mathcal{F}$ on $S$ is **realizable** if $\mathcal{F} = \mathcal{F}_S(G)$ for some finite group $G$ with $S \in \mathrm{Syl}_p(G)$, and **exotic** otherwise. The minimal saturated fusion system on $S$ is the **trivial fusion system** $\mathcal{F}_S(S)$, in which every morphism is induced by conjugation in $S$ itself.

In `arXiv:2612.12978` (*"Fusion systems on groups of order $2^{10}$"*), David Burrell, Pete Gautam, Justin Lynd, and Martin van Beek classify all reduced, indecomposable saturated fusion systems on $2$-groups of order $2^{10}$, and deduce:
- **(BGLvB)** *The only exotic saturated fusion system on a $2$-group of order at most $2^{10}$ is the Benson–Solomon fusion system $\mathcal{F}_{\mathrm{Sol}}(3)$* (whose underlying $2$-group $S \in \mathrm{Syl}_2(\mathrm{Spin}_7(3))$ has order $|S| = (3^2 - 1)_2 (3^4 - 1)_2 (3^6 - 1)_2 = 2^3 \cdot 2^4 \cdot 2^3 = 2^{10}$).

On the finite-group complexity side, for a finite group $G$, let $\mathsf{EQN}(G)$ denote the decision problem of determining whether a given system of word equations with constants from $G$ has a solution in $G$, let $f_G(n)$ be the number of distinct $n$-ary word functions $G^n \to G$ (the free spectrum of the variety $\mathrm{Var}(G)$), and let $C_G(n)$ be the worst-case straight-line program (group-circuit) complexity of $n$-ary word functions on $G$. Recall from `OneRelatorHopfGeomorphismsAndGroupManinCrossover` (Theorem 3B, combining `arXiv:2612.13383` and Goldmann–Russell 2002):
- **(GR-XYY)** For every nontrivial finite group $G$, $\log_2 f_G(n) = \Theta(n^{c(G)} d(G)^n)$ for a unique integer $d(G) \in \{1, \dots, |G|\}$ and $c(G) \in \mathbb{Z}_{\ge 0}$, and:
  - $G$ is **nilpotent** $\iff d(G) = 1 \iff C_G(n) = O(n^{c})$ (polynomial) $\iff \mathsf{EQN}(G) \in \mathrm{P}$ (assuming $\mathrm{P} \neq \mathrm{NP}$ for the reverse implication from $\mathsf{EQN}(G) \in \mathrm{P}$; the forward implications are unconditional);
  - $G$ is **non-nilpotent** $\iff d(G) \ge 2 \iff C_G(n) = \Omega(n^{c(G)-1} d(G)^n)$ (unconditionally exponential) $\iff \mathsf{EQN}(G)$ is $\mathrm{NP}$-complete.

---

### 2.2 Theorem 2A ($2$-Local Fusion Ignition of Global $\mathrm{NP}$-Completeness and Exponential Word-Map Entropy)

**Theorem 2A (Unconditional modulo `arXiv:2612.13383`).** *Let $S$ be a nontrivial finite $2$-group.*
1. *(Nilpotent Floor of $S$ and $2$-Local Conjugacy)* *The group $S$ itself satisfies $\mathsf{EQN}(S) \in \mathrm{P}$, $d(S) = 1$, and polynomial straight-line program complexity $C_S(n) = O(n^c)$. Moreover, for any fixed saturated fusion system $\mathcal{F}$ on $S$, deciding $\mathcal{F}$-conjugacy of tuples in $S$ is computable in $O(1)$ time.*
2. *(Fusion-Induced Global Complexity Ignition)* *Let $\mathcal{F}$ be any **nontrivial** saturated fusion system on $S$ (i.e., $\mathcal{F} \neq \mathcal{F}_S(S)$). Then **every** finite group $G$ realizing $\mathcal{F}$ (with $S \in \mathrm{Syl}_2(G)$ and $\mathcal{F}_S(G) = \mathcal{F}$) is necessarily **non-nilpotent**, and hence satisfies:*
   - *$\mathsf{EQN}(G)$ is $\mathrm{NP}$-complete;*
   - *$d(G) \ge 2$ and $\log_2 f_G(n) = \Theta(n^{c(G)} d(G)^n)$ grows exponentially;*
   - *$C_G(n) = \Omega(n^{c(G)-1} d(G)^n)$ is unconditionally exponential.*
3. *(Exact Equivalence for Odd-Core-Free Groups and Sharpness)* *For any finite group $G$ with Sylow $2$-subgroup $S$ and trivial odd core $O_{2'}(G) = 1$, the following are equivalent: (i) $G$ is nilpotent; (ii) $G = S$; (iii) $\mathcal{F}_S(G) = \mathcal{F}_S(S)$; (iv) $d(G) = 1$. Without the hypothesis $O_{2'}(G) = 1$, the converse to Part 2 fails sharply: $G = S_3 = C_3 \rtimes C_2$ has trivial $2$-local fusion $\mathcal{F}_{C_2}(S_3) = \mathcal{F}_{C_2}(C_2)$, yet $S_3$ is non-nilpotent with $\mathsf{EQN}(S_3)$ $\mathrm{NP}$-complete and $d(S_3) \ge 2$.*

**Proof.**

*Part 1.* Every finite $2$-group $S$ is nilpotent, so $\mathsf{EQN}(S) \in \mathrm{P}$, $d(S) = 1$, and $C_S(n) = O(n^c)$ follow immediately from **(GR-XYY)**. For a fixed saturated fusion system $\mathcal{F}$ on the finite $2$-group $S$, $\mathcal{F}$ has finitely many objects and morphisms (at most $2^{|S|}$ subgroups and finitely many maps between them), so $\mathcal{F}$-conjugacy of elements or tuples is a fixed finite lookup.

*Part 2.* Suppose $G$ is a finite group with $S \in \mathrm{Syl}_2(G)$ and $\mathcal{F}_S(G) = \mathcal{F} \neq \mathcal{F}_S(S)$. If $G$ were nilpotent, then $G$ would decompose as the direct product of its Sylow subgroups, $G = S \times O_{2'}(G)$, where $O_{2'}(G)$ is the product of all Sylow $q$-subgroups of $G$ for odd primes $q$. For any $g = (s, h) \in S \times O_{2'}(G)$ and any $x \in S$, we have $g x g^{-1} = s x s^{-1}$, so every $G$-conjugation map between subgroups of $S$ is already an $S$-conjugation map, giving $\mathcal{F}_S(G) = \mathcal{F}_S(S)$, a contradiction. Hence $G$ is non-nilpotent. Applying **(GR-XYY)** yields $\mathrm{NP}$-completeness of $\mathsf{EQN}(G)$, $d(G) \ge 2$, and the exponential lower bound $C_G(n) = \Omega(n^{c(G)-1} d(G)^n)$.

*Part 3.* Assume $O_{2'}(G) = 1$.
- **(i) $\Rightarrow$ (ii)**: If $G$ is nilpotent, then $G = S \times O_{2'}(G) = S$.
- **(ii) $\Rightarrow$ (iii)**: Immediate since $\mathcal{F}_S(S) = \mathcal{F}_S(S)$.
- **(iii) $\Rightarrow$ (i)**: By Frobenius's normal $p$-complement theorem (1901) for $p = 2$, a finite group $G$ with $S \in \mathrm{Syl}_2(G)$ satisfies $\mathcal{F}_S(G) = \mathcal{F}_S(S)$ if and only if $G$ is $2$-nilpotent, i.e., $G = O_{2'}(G) \rtimes S$. Since $O_{2'}(G) = 1$, this forces $G = S$, which is a $2$-group and hence nilpotent.
- **(i) $\Leftrightarrow$ (iv)**: Direct from **(GR-XYY)**.

For sharpness, let $G = S_3 = C_3 \rtimes C_2$ with Sylow $2$-subgroup $S = C_2$. Since $S$ is cyclic of order $2$, $\operatorname{Aut}(S) = \{1\}$ and the only nontrivial subgroup of $S$ is $S$ itself, so $\mathcal{F}_S(S_3) = \mathcal{F}_S(S)$. Yet $S_3$ is non-nilpotent (as $C_2$ acts nontrivially on $O_{2'}(S_3) = C_3$), so by **(GR-XYY)** $\mathsf{EQN}(S_3)$ is $\mathrm{NP}$-complete and $d(S_3) \ge 2$. $\square$

---

### 2.3 Theorem 2B (Exact $2^{10}$ Exotic-Decoupling Threshold)

**Theorem 2B (Unconditional modulo `arXiv:2612.12978` and `arXiv:2612.13383`).** *Let $S$ be a nontrivial finite $2$-group and let $\mathcal{F}$ be a saturated fusion system on $S$.*
1. *(Below the Threshold: $|S| \le 2^9$)* *Every saturated fusion system $\mathcal{F}$ on $S$ is realizable. Consequently, there is an exact dichotomy:*
   - *either $\mathcal{F} = \mathcal{F}_S(S)$ (realized by the nilpotent $2$-group $S$ on the $\mathrm{P}$-floor with $d(S) = 1$);*
   - *or $\mathcal{F} \neq \mathcal{F}_S(S)$, in which case $\mathcal{F}$ is realized by at least one finite group $G$, and **every** realizing group $G$ is non-nilpotent with $\mathsf{EQN}(G)$ $\mathrm{NP}$-complete, $d(G) \ge 2$, and exponential straight-line program complexity $C_G(n) = \Omega(n^{c(G)-1} d(G)^n)$.*
2. *(Exact Exotic Decoupling at $|S| = 2^{10}$)* *Among all saturated fusion systems on $2$-groups of order $|S| \le 2^{10}$, the Benson–Solomon fusion system $\mathcal{F}_{\mathrm{Sol}}(3)$ on $S \in \mathrm{Syl}_2(\mathrm{Spin}_7(3))$ ($|S| = 2^{10}$) is the **unique** system that is nontrivial ($\mathcal{F}_{\mathrm{Sol}}(3) \neq \mathcal{F}_S(S)$) yet admits **no** realizing finite group $G$ (and hence no finite-group equation problem $\mathsf{EQN}(G)$ realizing its $2$-local conjugation structure), even though its underlying $2$-group $S$ sits on the $\mathrm{P}$-floor ($\mathsf{EQN}(S) \in \mathrm{P}$, $d(S) = 1$).*

**Proof.**
By **(BGLvB)** (`arXiv:2612.12978`), the unique exotic saturated fusion system on a $2$-group of order at most $2^{10}$ is $\mathcal{F}_{\mathrm{Sol}}(3)$, whose underlying $2$-group has order $2^{10}$.

For Part 1, if $|S| \le 2^9 < 2^{10}$, then $\mathcal{F}$ cannot be isomorphic to $\mathcal{F}_{\mathrm{Sol}}(3)$ and is therefore realizable by some finite group $G$ with $S \in \mathrm{Syl}_2(G)$. If $\mathcal{F} = \mathcal{F}_S(S)$, then $S$ itself realizes $\mathcal{F}$ on the $\mathrm{P}$-floor; if $\mathcal{F} \neq \mathcal{F}_S(S)$, then Part 2 of Theorem 2A applies to every realizing finite group $G$.

For Part 2, at $|S| \le 2^{10}$, every saturated fusion system $\mathcal{F} \neq \mathcal{F}_{\mathrm{Sol}}(3)$ is realizable and falls into the dichotomy of Part 1, whereas $\mathcal{F}_{\mathrm{Sol}}(3)$ is nontrivial (indeed it is reduced and indecomposable, with $\operatorname{Out}_{\mathcal{F}}(E) \cong \mathrm{GL}_3(2)$ on elementary abelian subgroups of rank $3$, whereas $\mathcal{F}_S(S)$ has $2$-group automorphism groups) and exotic (no finite group $G$ satisfies $\mathcal{F}_S(G) \cong \mathcal{F}_{\mathrm{Sol}}(3)$). Meanwhile $S \in \mathrm{Syl}_2(\mathrm{Spin}_7(3))$ is a finite $2$-group, so $\mathsf{EQN}(S) \in \mathrm{P}$ and $d(S) = 1$ by Theorem 2A(1). Thus $|S| = 2^{10}$ is the exact sharp order threshold at which nontrivial $2$-local fusion first decouples from realizable $\mathrm{NP}$-complete finite-group equation complexity. $\square$

---

## 3. Pillar III: Cubic-Graph ($\Delta = 3$) $\{0,1\}$-Box Bisections, the Petersen Obstruction, and Generalized Petersen Decidability

### 3.1 Preliminaries and Provenance of `hexagon:2612.00887` and `hexagon:2612.00890`

Let $G = (V, E)$ be a finite simple **cubic** ($3$-regular) graph. By the handshaking lemma, $3|V| = 2|E|$, so $|V| = 2m$ is necessarily even and $|E| = 3m$. A **bisection** of $G$ is a partition $V = A \sqcup B$ with $|A| = |B| = m$. Following Ban and Linial (2016), a **Ban–Linial bisection** (also called an *exact $1$-defective bisection* or *internal-degree-$\le 1$ bisection*) is a bisection $V = A \sqcup B$ such that every vertex has at most one neighbor in its own part:
$$\Delta(G[A]) \le 1 \qquad \text{and} \qquad \Delta(G[B]) \le 1.$$

We cite two December 2026 Hexagon works — **both are AI-assisted/AI-written and not independently audited**, and every result below depending on either work is explicitly marked **Conditional**:
- **`hexagon:2612.00887`** (Mingchang Liu, *"Exact bisections of bridgeless cubic graphs"*, `authorshipMode: mixed`, `humanUnderstanding: some`, published 2026-12-09): claims that every finite simple connected bridgeless cubic graph other than the Petersen graph $P_{10}$ admits a Ban–Linial bisection.
- **`hexagon:2612.00890`** (Linh V. H. Le, *"Affirmative Resolution of Conjectures 3.18 and 4.1 on Generalized Petersen Graphs"*, `authorshipMode: no-human-author-claimed`, `humanUnderstanding: none`, published 2026-12-09): claims affirmative proofs of Conjectures 3.18 and 4.1 of García-Marco and Knauer (*J. Algebraic Combin.* 59, 2024) on generalized Petersen graphs $G(n, k)$ ($0 < k < n/2$).

---

### 3.2 Theorem 3A (Unconditional $\{0,1\}$-Box Ban–Linial Characterization, Isomorphic-Matching Identity, Greedy Unbalanced Solvability, and Kneser Obstruction for $P_{10}$)

**Theorem 3A (Unconditional).** *Let $G = (V, E)$ be any finite simple cubic graph on $n = 2m$ vertices.*
1. *(Exact $\{0,1\}$-Box and $\{-1,+1\}$-Box Formulations)* *A subset $A \subseteq V$ with indicator vector $x \in \{0,1\}^V$ (and spin vector $s = 2x - \mathbf{1} \in \{-1, +1\}^V$) defines a Ban–Linial bisection $V = A \sqcup (V \setminus A)$ if and only if $x$ satisfies the linear $\{0,1\}$-box system $\mathcal{BL}(G)$:*
   $$2 - 2 x_v \;\le\; \sum_{u \in N(v)} x_u \;\le\; 3 - 2 x_v \qquad (\forall v \in V), \qquad \sum_{v \in V} x_v = m,$$
   *equivalently, if and only if $s \in \{-1, +1\}^V$ satisfies the bilinear local-max-cut system with balance constraint:*
   $$s_v \sum_{u \in N(v)} s_u \;\le\; -1 \qquad (\forall v \in V), \qquad \sum_{v \in V} s_v = 0.$$
2. *(Automatic Isomorphic-Matching Identity and Cut-Size Floor)* *For **every** Ban–Linial bisection $V = A \sqcup B$ of $G$, the induced subgraphs $G[A]$ and $G[B]$ are isomorphic matchings ($G[A] \cong G[B] \cong t K_2 \sqcup (m - 2t) K_1$ with $0 \le t \le \lfloor m/2 \rfloor$), and the cut size $e(A, B)$ satisfies*
   $$e(A, B) = 3m - 2t \;\ge\; 2m = n = \frac{2}{3}|E(G)|.$$
3. *(Linear-Time Unbalanced Solvability)* *Dropping the balance constraint $\sum_{v \in V} s_v = 0$, the local-max-cut system $s_v \sum_{u \in N(v)} s_u \le -1$ ($\forall v \in V$) is solvable on **every** cubic graph $G$ in $O(n)$ deterministic time.*
4. *(Petersen Obstruction)* *The Petersen graph $P_{10}$ admits **no** Ban–Linial bisection ($\mathcal{BL}(P_{10}) = \emptyset$).*

**Proof.**

*Part 1.* For any $v \in V$, let $d_A(v) := \sum_{u \in N(v)} x_u \in \{0, 1, 2, 3\}$ be the number of neighbors of $v$ in $A$.
- If $x_v = 1$ ($v \in A$), the condition $2 - 2x_v \le d_A(v) \le 3 - 2x_v$ reads $0 \le d_A(v) \le 1$, which holds iff $v$ has at most one neighbor in $A$.
- If $x_v = 0$ ($v \in B = V \setminus A$), the condition reads $2 \le d_A(v) \le 3$, which holds iff $v$ has at most $3 - 2 = 1$ neighbor in $B$.

Together with $\sum_{v \in V} x_v = m$ ($|A| = |B| = m$), this is equivalent to $V = A \sqcup B$ being a Ban–Linial bisection. In spin variables $s_v = 2x_v - 1 \in \{-1, +1\}$, if $v$ has $k \in \{0, 1, 2, 3\}$ neighbors of its own sign and $3 - k$ neighbors of opposite sign, then $s_v \sum_{u \in N(v)} s_u = k - (3 - k) = 2k - 3$. Thus $s_v \sum_{u \in N(v)} s_u \le -1 \iff 2k - 3 \le -1 \iff k \le 1$, and $\sum_{v \in V} s_v = 0 \iff |A| = |B|$.

*Part 2.* Let $V = A \sqcup B$ be any bisection of $G$, and let $e(A) := |E(G[A])|$, $e(B) := |E(G[B])|$. Summing degrees in $G$ over $A$ and over $B$ gives
$$3m = \sum_{v \in A} \deg_G(v) = 2 e(A) + e(A, B), \qquad 3m = \sum_{v \in B} \deg_G(v) = 2 e(B) + e(A, B).$$
Subtracting yields $e(A) = e(B) =: t$. If in addition $\Delta(G[A]) \le 1$ and $\Delta(G[B]) \le 1$, then every connected component of $G[A]$ and of $G[B]$ is either $K_2$ or $K_1$. Since both graphs have $m$ vertices and $t$ edges, both consist of $t$ disjoint copies of $K_2$ and $m - 2t$ isolated vertices $K_1$, so $G[A] \cong G[B]$. Moreover, $2t \le m$ implies $e(A, B) = 3m - 2t \ge 2m = n = \frac{2}{3}|E(G)|$.

*Part 3.* Start with any spin assignment $s \in \{-1, +1\}^V$. While there exists a vertex $v \in V$ with $s_v \sum_{u \in N(v)} s_u > -1$ (i.e., $v$ has at least $2$ neighbors of its own sign, so $s_v \sum_{u \in N(v)} s_u \in \{+1, +3\}$), flip $s_v \mapsto -s_v$. Each such flip strictly increases the cut size $e(A, B)$ by at least $2 - 1 = 1$ (in fact, by $+1$ or $+3$ edges: replacing $2$ monochromatic + $1$ bichromatic edges by $1$ monochromatic + $2$ bichromatic increases $e(A, B)$ by $+1$; replacing $3$ monochromatic by $3$ bichromatic increases $e(A, B)$ by $+3$). Since $0 \le e(A, B) \le |E(G)| = \frac{3}{2} n$, the loop terminates in at most $\frac{3}{2} n$ flips. Maintaining the list of violated vertices takes $O(1)$ time per flip (each vertex has degree $3$), giving $O(n)$ total deterministic time.

*Part 4.* Identify $P_{10}$ with the Kneser graph $\mathrm{KG}(5, 2)$, whose vertices are the $10$ two-element subsets of $[5] = \{1, 2, 3, 4, 5\}$ and where two vertices are adjacent iff they are disjoint. Suppose for contradiction that $V(P_{10}) = A \sqcup B$ is a Ban–Linial bisection, so $|A| = |B| = 5$ and $P_{10}[A] \cong P_{10}[B] \cong t K_2 \sqcup (5 - 2t) K_1$ with $t \in \{0, 1, 2\}$ (by Part 2).

First observe that every independent set of size $4$ in $\mathrm{KG}(5, 2)$ is an intersecting family of $4$ two-subsets of $[5]$, hence must be a **star** $I_x := \{ \{x, y\} : y \in [5] \setminus \{x\} \}$ for some $x \in [5]$ (any non-star intersecting family of $2$-subsets has size at most $3$, namely a triangle $\{\{a,b\},\{b,c\},\{c,a\}\}$). In particular, the independence number of $P_{10}$ is $\alpha(P_{10}) = 4 < 5$, ruling out $t = 0$.

If $t = 1$, then $P_{10}[A] \cong K_2 \sqcup 3K_1$. Deleting one endpoint $u$ of the unique edge of $P_{10}[A]$ leaves an independent set $A \setminus \{u\}$ of size $4$, which must be a star $I_x$ for some $x \in [5]$. Then $u \in V(P_{10}) \setminus I_x$ is a $2$-subset $\{y, z\} \subseteq [5] \setminus \{x\}$, which is disjoint from *two* elements of $I_x$ (namely $\{x, w\}$ for both $w \in [5] \setminus \{x, y, z\}$). Thus $u$ has degree $2$ in $P_{10}[A]$, contradicting $\Delta(P_{10}[A]) \le 1$. This rules out $t = 1$.

Finally, if $t = 2$, then $P_{10}[A] \cong 2K_2 \sqcup K_1$. Let $w \in A$ be the isolated vertex of $P_{10}[A]$; by symmetry of $\mathrm{KG}(5, 2)$, assume $w = \{1, 2\}$. Because $w$ is non-adjacent to all four vertices in $A \setminus \{w\}$, every vertex in $A \setminus \{w\}$ must intersect $\{1, 2\}$, so $A \setminus \{w\} \subseteq S_1 \cup S_2$, where
$$S_1 := \{\{1,3\}, \{1,4\}, \{1,5\}\}, \qquad S_2 := \{\{2,3\}, \{2,4\}, \{2,5\}\}.$$
Both $S_1$ and $S_2$ are independent sets, and $\{1, a\}$ is adjacent to $\{2, b\}$ iff $a \neq b$; thus the induced subgraph on $S_1 \cup S_2$ is the $6$-cycle $C_6$ with edges $\{1,3\}\text{--}\{2,4\}\text{--}\{1,5\}\text{--}\{2,3\}\text{--}\{1,4\}\text{--}\{2,5\}\text{--}\{1,3\}$. The only $4$-vertex subsets of $C_6$ inducing $2K_2$ are pairs of opposite edges of $C_6$, whose complement in $S_1 \cup S_2$ is a pair of opposite vertices $\{\{1, c\}, \{2, c\}\}$ for some $c \in \{3, 4, 5\}$. By symmetry, take $c = 5$, so $B$ contains $\{1, 5\}$, $\{2, 5\}$, and all three vertices of $\binom{\{3,4,5\}}{2}$. Then the vertex $\{3, 4\} \in B$ is disjoint from *both* $\{1, 5\} \in B$ and $\{2, 5\} \in B$, so $\deg_{P_{10}[B]}(\{3, 4\}) \ge 2$, contradicting $\Delta(P_{10}[B]) \le 1$. Thus $\mathcal{BL}(P_{10}) = \emptyset$. $\square$

---

### 3.3 Theorem 3B ($\mathrm{TFNP}$ Totality and Three-Tier Cubic $\{0,1\}$-Box Complexity Stratification)

**Theorem 3B.** *On finite simple cubic ($\Delta = 3$) graphs, $\{0,1\}$-box constraint systems satisfy the following sharp three-tier complexity stratification:*
1. *(Tier 1 — $\mathrm{P}$ Decision / $\mathrm{TFNP}$ Search for Ban–Linial Bisections — **Conditional on `hexagon:2612.00887`**)* *Conditionally on `hexagon:2612.00887`, for every finite simple connected bridgeless cubic graph $G$, the Ban–Linial $\{0,1\}$-box system $\mathcal{BL}(G)$ is satisfiable if and only if $G \not\cong P_{10}$. Consequently:*
   - *the decision problem for $\mathcal{BL}(G)$ on connected bridgeless cubic graphs is in $\mathrm{P}$ (indeed, $O(1)$-time after checking $|V(G)| = 10$ and isomorphism to $P_{10}$);*
   - *the associated search problem — given a connected bridgeless cubic graph $G \not\cong P_{10}$, output a Ban–Linial bisection $x \in \mathcal{BL}(G)$ (automatically certifying isomorphic induced matchings $G[A] \cong G[B]$ and a balanced cut of size $\ge \frac{2}{3}|E(G)|$ by Theorem 3A(2)) — belongs to the total search class $\mathrm{TFNP}$.*
2. *(Tier 2 — Unconditional $\mathrm{NP}$-Completeness of Exact-Cut Cubic Bisection)* *Deciding whether a cubic graph $G$ on $2m$ vertices admits a bisection $x \in \{0,1\}^V$ ($\sum_v x_v = m$) with cut size $\sum_{uv \in E} x_u(1 - x_v) \le k$ ($\mathsf{MIN\text{-}BISECTION}$ on cubic graphs) is $\mathrm{NP}$-complete.*
3. *(Tier 3 — Unconditional $\Sigma_2^p$-Completeness of Worst-Case Pinning at $\Delta \le 3$, modulo `arXiv:2612.13418`)* *For bipartite graphs of maximum degree $\Delta \le 3$, deciding the worst-case coordinate-pinning parameters $\mathrm{pin}_1^{\max}$ and $\mathrm{pin}_0^{\max}$ of the pure bilinear $\{0,1\}$-box matching system $X Y^\top = I_n$ is $\Sigma_2^p$-complete (`InterleavedCodesQAC0ForcingAndBilinearManinCrossover`, Theorem 3.2).*

**Proof.**
*Part 1.* Conditionally on `hexagon:2612.00887`, every finite simple connected bridgeless cubic graph $G \not\cong P_{10}$ admits a Ban–Linial bisection, while Theorem 3A(4) proves unconditionally that $\mathcal{BL}(P_{10}) = \emptyset$. Testing whether an input graph $G$ is connected, bridgeless, and cubic takes linear time $O(|V| + |E|)$ (via DFS and Tarjan's bridge-finding algorithm), and testing $G \cong P_{10}$ takes $O(1)$ time (only needed when $|V| = 10$). Hence the decision problem is in $\mathrm{P}$. For the search problem on connected bridgeless cubic graphs $G \not\cong P_{10}$, a candidate $x \in \{0,1\}^V$ is verifiable in $O(|V|)$ time by checking the inequalities of $\mathcal{BL}(G)$ in Theorem 3A(1), and totality is guaranteed by `hexagon:2612.00887`; hence the search problem lies in $\mathrm{TFNP}$.

*Part 2.* Unconditional by Bui–Chaudhuri–Leighton–Sipser (1987, Theorem 3.1), who proved that $\mathsf{MIN\text{-}BISECTION}$ remains $\mathrm{NP}$-complete when restricted to $3$-regular graphs.

*Part 3.* Direct from Theorem 3.2 of `InterleavedCodesQAC0ForcingAndBilinearManinCrossover` (modulo `arXiv:2612.13418`). $\square$

---

### 3.4 Theorem 3C (Generalized Petersen Graphs: Polylogarithmic Monoid-Cayley Decidability and Retract-Core Collapse)

For integers $n \ge 3$ and $0 < k < n/2$, recall that the **generalized Petersen graph** $G(n, k)$ has $2n$ vertices $\{u_0, \dots, u_{n-1}, v_0, \dots, v_{n-1}\}$ and $3n$ edges consisting of the outer $n$-cycle $\{u_i u_{i+1}\}$, the spokes $\{u_i v_i\}$, and the inner edges $\{v_i v_{i+k}\}$ (indices modulo $n$). Note that $G(5, 2) \cong P_{10}$.

**Theorem 3C.** *Let $n \ge 3$ and $0 < k < n/2$.*
1. *(Unconditional Bridgeless Cubic Structure & Bipartite Ban–Linial Criterion)* *Every generalized Petersen graph $G(n, k)$ is a finite simple connected bridgeless cubic graph. Moreover, $G(n, k)$ is bipartite if and only if $n$ is even and $k$ is odd; in that case, $A := \{u_{2j}, v_{2j+1} : 0 \le j < n/2\}$ and $B := V \setminus A$ give an explicit Ban–Linial bisection with $0$ monochromatic edges and cut size $3n = |E(G(n, k))|$.*
2. *(Polylogarithmic $2$-Generator Monoid-Cayley Decidability — **Conditional on `hexagon:2612.00890`**)* *Conditionally on `hexagon:2612.00890` (resolution of García-Marco–Knauer Conjecture 3.18), $G(n, k)$ is isomorphic to a monoid Cayley graph $\mathrm{Cay}(M, C)$ with $|C| = 2$ if and only if*
   $$(n, k) \in \{(5, 2), (10, 3)\} \quad \text{or} \quad k^2 \equiv 1 \pmod n \quad \text{or} \quad k^2 \equiv \pm k \pmod n.$$
   *Consequently, given $(n, k)$ in binary, deciding $2$-generator monoid-Cayley realizability of $G(n, k)$ lies in deterministic time $O(\log^2 n)$ (polynomial in the bit-length $\log n$, avoiding exponential search over monoids of order $2n$).*
3. *(Retract-Core Collapse for Non-Bipartite $G(n, k)$ — **Conditional on `hexagon:2612.00890`**)* *Conditionally on `hexagon:2612.00890` (resolution of García-Marco–Knauer Conjecture 4.1), whenever $n$ is odd or $k$ is even (i.e., $G(n, k)$ is non-bipartite), the image $H = f(G(n, k))$ of every graph endomorphism $f \in \operatorname{End}(G(n, k))$ is a retract of $G(n, k)$: there exists an idempotent endomorphism $r \in \operatorname{End}(G(n, k))$ ($r^2 = r$) with $r(G(n, k)) = H$.*

**Proof.**

*Part 1.* Every vertex $u_i$ has degree $3$ (neighbors $u_{i-1}, u_{i+1}, v_i$) and every vertex $v_i$ has degree $3$ (neighbors $u_i, v_{i-k}, v_{i+k}$; since $0 < k < n/2$, $i - k \not\equiv i + k \pmod n$, so $G(n, k)$ is simple and $3$-regular). Every vertex $v_i$ lies on a spoke to the outer cycle $U = (u_0, \dots, u_{n-1})$, so $G(n, k)$ is connected. To see that $G(n, k)$ is bridgeless:
- deleting any outer edge $u_i u_{i+1}$ leaves $U \setminus \{u_i u_{i+1}\}$ connected, and all $v_j$ remain attached via spokes;
- deleting any inner edge $v_i v_{i+k}$ leaves $U$ and all spokes intact, hence connected;
- deleting any spoke $u_i v_i$ leaves $v_i$ connected to $v_{i+k}$, which is attached to $U$ by the intact spoke $u_{i+k} v_{i+k}$.

Hence $G(n, k)$ is bridgeless. For bipartiteness: if $n$ is even and $k$ is odd, then coloring $u_i \mapsto i \bmod 2$ and $v_i \mapsto (i + 1) \bmod 2$ gives opposite colors to every outer edge ($i$ vs. $i+1$), every spoke ($i$ vs. $i+1$), and every inner edge ($i+1$ vs. $i+k+1$, since $k$ is odd). Conversely, if $n$ is odd, then the outer cycle $U$ is an odd cycle; if $n$ is even and $k$ is even, then the closed walk $u_0, u_1, \dots, u_k, v_k, v_0, u_0$ has length $k + 3$ (odd), so $G(n, k)$ contains an odd cycle and is non-bipartite. In the bipartite case, $|A| = |B| = n$ and every edge crosses between $A$ and $B$, giving a Ban–Linial bisection with $0$ monochromatic edges.

*Part 2.* Direct from the characterization claimed in `hexagon:2612.00890` (Conjecture 3.18): checking $(n, k) \in \{(5, 2), (10, 3)\}$ and computing $k^2 \bmod n$ and comparing with $1, k, n - k \pmod n$ uses one integer multiplication and one division with remainder on $O(\log n)$-bit integers, taking $O(\log^2 n)$ bit operations.

*Part 3.* By Part 1, $G(n, k)$ is non-bipartite iff $n$ is odd or $k$ is even. Conditionally on `hexagon:2612.00890` (Conjecture 4.1), for every endomorphism $f : G(n, k) \to G(n, k)$, its image $H = f(G(n, k))$ is a retract of $G(n, k)$, meaning there exists a graph homomorphism $\rho : G(n, k) \to H$ with $\rho|_H = \mathrm{id}_H$. Composing $\rho$ with the inclusion $\iota : H \hookrightarrow G(n, k)$ yields an endomorphism $r := \iota \circ \rho \in \operatorname{End}(G(n, k))$ satisfying $r^2 = r$ and $r(G(n, k)) = H$. $\square$

**Remark (Dual Role of the Petersen Graph $G(5, 2)$).** Combining Theorems 3A–3C, the Petersen graph $G(5, 2) \cong P_{10}$ occupies a unique junction across both cubic-graph conjectures: unconditionally it has $\mathcal{BL}(P_{10}) = \emptyset$ (Theorem 3A(4)), conditionally on `hexagon:2612.00887` it is the *unique* connected bridgeless cubic exception to Ban–Linial bisection totality (Theorem 3B(1)), and conditionally on `hexagon:2612.00890` it is one of the *two sporadic* $2$-generator monoid Cayley graphs among all generalized Petersen graphs (Theorem 3C(2)).

---

## Open Questions

1. **Exact $\operatorname{Out}(W)$ Finiteness Classification Across All Rank-$4$ Coxeter Matrices**: Combining `arXiv:2612.13222` with Theorems 1A–1B, can the condition $|\operatorname{Out}(W)| < \infty$ for rank-$4$ path, paw, and diamond defining graphs be characterized by an explicit arithmetic predicate on the edge labels $m_{ij}$ (decidable in $O(1)$ operations on the $4 \times 4$ Gram matrix $B_M$)?
2. **Search Complexity of Ban–Linial Bisections Inside $\mathrm{TFNP}$**: Assuming `hexagon:2612.00887`, does the total search problem of finding a Ban–Linial bisection of a connected bridgeless cubic graph $G \not\cong P_{10}$ lie in $\mathrm{FP}$ (polynomial time), or is it $\mathrm{PLS}$-hard / $\mathrm{PPA}$-hard?
3. **Exotic Fusion Systems and Local-vs.-Global Equation Separation Above $2^{10}$**: For $p = 2$ and $|S| > 2^{10}$ (or odd primes $p$), what is the asymptotic density of exotic vs. realizable saturated fusion systems on $p$-groups of order $p^k$, and can exotic fusion systems be distinguished from realizable ones by a polynomial-time invariant of their orbit categories?

---

## References and Credits

- **Primary Sources**:
  - A. Mahato, T. K. Naik, A R. Patro, *"Automorphisms of rank four Coxeter groups"*, `arXiv:2612.13222` (2026).
  - D. Burrell, P. Gautam, J. Lynd, M. van Beek, *"Fusion systems on groups of order $2^{10}$"*, `arXiv:2612.12978` (2026).
  - M. Liu, *"Exact bisections of bridgeless cubic graphs"*, `hexagon:2612.00887v1` (2026) — AI-assisted, unaudited; all results depending on it are explicitly marked **Conditional on `hexagon:2612.00887`**.
  - L. V. H. Le, *"Affirmative Resolution of Conjectures 3.18 and 4.1 on Generalized Petersen Graphs"*, `hexagon:2612.00890v1` (2026) — AI-written, unaudited; all results depending on it are explicitly marked **Conditional on `hexagon:2612.00890`**.
- **Companion Manin Crossover Packages & Classical Results**:
  - `OneRelatorHopfGeomorphismsAndGroupManinCrossover` (Theorems 2A–2B, 3B; citing `arXiv:2612.13383`, Xue–Yang–Yao).
  - `InterleavedCodesQAC0ForcingAndBilinearManinCrossover` (Theorem 3.2; citing `arXiv:2612.13418`, Lü–Deng–Wu).
  - J. Tits, *"Le problème des mots dans les groupes de Coxeter"*, Symposia Mathematica 1 (1969), 175–185.
  - A. I. Mal'cev, *"On isomorphic matrix representations of infinite groups"*, Mat. Sb. 8 (1940), 405–422.
  - G. Frobenius, *"Über auflösbare Gruppen IV"*, Sitzungsber. Preuss. Akad. Wiss. (1901), 1216–1230.
  - M. Goldmann, A. Russell, *"The complexity of solving equations over finite groups"*, Inform. and Comput. 178 (2002), 253–262.
  - T. N. Bui, S. Chaudhuri, F. T. Leighton, M. Sipser, *"Graph bisection algorithms with good average case behavior"*, Combinatorica 7 (1987), 171–191.
  - A. Ban, N. Linial, *"Internal partitions of regular graphs"*, J. Graph Theory 83 (2016), 5–18.
  - I. García-Marco, K. Knauer, *"On the monoid of endomorphisms of generalized Petersen graphs"*, J. Algebraic Combin. 59 (2024), 473–495 (`arXiv:2202.06785`).
