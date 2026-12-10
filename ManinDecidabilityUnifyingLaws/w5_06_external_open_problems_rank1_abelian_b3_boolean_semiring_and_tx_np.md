# External Open Problems at the Diophantine Frontier: Rank-1 Abelian Predicates in Groups, Polynomial Semirings over the Boolean Semiring, and the Complexity of Multiplicative Tropical Equations

**Abstract.** We investigate three concrete open problems from the published literature on Diophantine equations over non-commutative groups and idempotent semirings:
1. **Ciobanu–Garreta (2024, *IMRN*) & Büchi–Senger (1988/1990):** We prove a general **Fiber-Product Decoupling Theorem** showing that for any finitely generated group $G$ with torsion-free abelianization rank $b_1(G) = 1$, a central element $z \in Z(G)$ of nonzero image in $G^{\mathrm{ab}}/\mathrm{tors}$, and decidable $\mathcal{DP}(G/\langle z \rangle, \mathrm{Rec})$, the Diophantine problem with abelian predicates $\mathcal{DP}(G, \mathrm{ab})$ (even with arbitrary Presburger constraints on $G^{\mathrm{ab}}$) is **unconditionally decidable** (and in $\mathsf{PSPACE}$ whenever $G/\langle z \rangle$ is virtually free). This gives a self-contained five-line proof of decidability for the 3-strand braid group $B_3$, all odd dihedral Artin groups $A(I_2(2m+1))$, and all torus knot groups $G_{p,q}$ ($\gcd(p,q)=1$) — independently recovering the resolution of Problem 4 of Ciobanu–Garreta (2024, *IMRN*) due to Ciobanu–Gray–Levine, and extending it to all $b_1 = 1$ Seifert-type central extensions over hyperbolic orbifolds. For the remaining centerless rank-1 frontier $\mathcal{DP}(F_r, \varphi)$, we prove **Universal Rank-1 Automorphism Collapse** ($\mathcal{DP}(F_r, \varphi) \equiv_P \mathcal{DP}(F_r, \varphi_{x_1})$ for all nonzero $\varphi : F_r \to \mathbb{Z}$) and show that Büchi–Senger's (1988) open problem on word equations with equal-length constraints reduces in polynomial time to $\mathcal{DP}(F_2, \varphi_{x_1}, \mathrm{Rat})$.
2. **Jeż–Okhotin (2008/2010) Finite-Language Frontier ($\mathbb{B}[t]$ and $\mathbb{B}[t, u]$):** We prove that in $\mathbb{B}[t_1, \dots, t_k]$ ($k \ge 1$), the nonzero **multiplicatively cancellative** elements are *precisely* the monomials $\{t_1^{a_1} \cdots t_k^{a_k}\}$, yielding a universal ($\forall$) definition of singletons. As a consequence, $\mathrm{Th}_{\exists\forall}(\mathbb{B}[t])$ interprets $(\mathbb{N}; +, \mid)$ and **$\mathrm{Th}_{\exists\forall}(\mathbb{B}[t, u])$ interprets $(\mathbb{N}; +, \cdot)$ and is unconditionally undecidable**. Within the purely positive existential fragment $\mathrm{Th}_\exists^+$, we prove that the exact set of univariate intervals $\{0\} \cup \{1 + t + \dots + t^d : d \in \mathbb{N}\}$ is quantifier-free positive-equation definable ($z + 1 + tz = 1 + tz$), and that the multiplicative inequality $c \le a \cdot b$ is $\exists^+$-definable in $\mathbb{B}[t, u]$ via a corner-forcing gadget.
3. **Grigoriev–Podolskii (2015/2018) Tropical Complexity Frontier ($T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$):** We prove a sharp complexity separation between the additive tropical semiring $(\mathbb{N}, \max, +)$ ($\mathsf{NP}$-complete) and the multiplicative tropical semiring $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$. Specifically, we prove that **Comparing Products of Powers (CPP)** reduces in polynomial time to degree-2 systems in $\mathrm{Th}_\exists^+(T_\times)$ via a repeated-squaring gadget. Thus $\mathrm{Th}_\exists^+(T_\times)$ is both $\mathsf{NP}$-hard and $\mathrm{CPP}$-hard, so placing $\mathrm{Th}_\exists^+(T_\times)$ unconditionally in $\mathsf{NP}$ is at least as hard as resolving the open problem $\mathrm{CPP} \in \mathsf{NP}$ (Etessami–Stewart–Yannakakis 2014; Allender et al. 2009).

---

## 1. Rank-1 Abelian Predicates in Groups: Fiber-Product Decoupling and the Free-Group Frontier

### 1.1 External Literature Context

In *Group Equations with Abelian Predicates* (*International Mathematics Research Notices (IMRN)*, Vol. 2024, Issue 5, pp. 4119–4159; arXiv:2204.13946), **L. Ciobanu and A. Garreta** initiated the systematic study of the Diophantine problem $\mathcal{DP}(G, \mathrm{ab})$ for a finitely generated group $G$ equipped with abelian predicates (linear constraints on the images of variables in the abelianization $G^{\mathrm{ab}} = G/[G, G]$). They proved:
- $\mathcal{DP}(G, \mathrm{ab})$ is **undecidable** for hyperbolic groups with torsion-free abelianization rank $b_1(G) \ge 2$ and for non-abelian right-angled Artin groups.
- $\mathcal{DP}(G, \mathrm{ab})$ is **decidable** for hyperbolic groups (and right-angled Coxeter groups) with finite abelianization ($b_1(G) = 0$).

They explicitly highlighted the **rank-1 regime** ($b_1(G) = 1$) as a central open problem, naming in particular (Problem 4) the 3-strand braid group $B_3 = \langle \sigma_1, \sigma_2 \mid \sigma_1 \sigma_2 \sigma_1 = \sigma_2 \sigma_1 \sigma_2 \rangle$, odd dihedral Artin groups $A(I_2(2m+1))$, torus knot groups $G_{p, q} = \langle x, y \mid x^p = y^q \rangle$ ($\gcd(p,q)=1$), hyperbolic groups with $b_1 = 1$, and Baumslag–Solitar groups $BS(p, q)$ ($p \ne q$). Subsequently, **Ciobanu, Gray, and Levine** (*The Diophantine Problem with constraints in some free-by-cyclic groups*) proved decidability of $\mathcal{DP}(G, \mathrm{ab})$ for torus knot groups and odd dihedral Artin groups.

Meanwhile, in formal language theory, **J. R. Büchi and S. Senger** (*Definability in the existential theory of concatenation and undecidable extensions of this theory*, *Math. Logic Quart.* 34(4), 1988, pp. 337–342; reprinted in *Collected Works*, Springer, 1990) proved that word equations over $\{a, b\}^*$ with two letter-counting predicates ($|w|_a$ and $|w|_b$) are undecidable, while the decidability of word equations with the single equal-length predicate $|u| = |v|$ (denoted $\mathrm{WEQ}_{|\cdot|}(\{a, b\}^*)$) remains a major open problem (see also **J. D. Day, V. Ganesh, P. He, F. Manea, and D. Nowotka**, arXiv:1802.00523, 2018; **A. Garreta and R. D. Gray**, *Information and Computation* 281, 2021).

---

### 1.2 Theorem A1: Fiber-Product Decoupling for Rank-1 Groups with Nontrivial Central Abelianization

**Theorem A1 (Fiber-Product Decoupling).** *Let $G$ be a finitely generated group such that:*
1. *$G^{\mathrm{ab}} \cong \mathbb{Z} \oplus T$ with $T$ finite, and let $\mathrm{ab}_0 : G \twoheadrightarrow \mathbb{Z}$ be the projection onto the torsion-free factor.*
2. *There exists a central element $z \in Z(G)$ with $\mathrm{ab}_0(z) = d > 0$.*
3. *The quotient $Q = G / \langle z \rangle$ has decidable Diophantine problem with recognizable (finite-index coset) constraints $\mathcal{DP}(Q, \mathrm{Rec})$.*

*Then $\mathcal{DP}(G, \mathrm{ab})$ — and indeed the Diophantine problem in $G$ augmented with arbitrary Presburger arithmetic constraints on $\mathrm{ab}_0(x_i)$ and arbitrary finite-index coset constraints in $Q$ — is **unconditionally decidable**. Moreover, if $\mathcal{DP}(Q, \mathrm{Rec}) \in \mathsf{PSPACE}$ (for instance, when $Q$ is virtually free), then $\mathcal{DP}(G, \mathrm{ab}) \in \mathsf{PSPACE}$.*

**Proof.** Let $\pi : G \twoheadrightarrow Q = G / \langle z \rangle$ be the quotient map. Consider the group homomorphism
$$\Phi : G \longrightarrow Q \times \mathbb{Z}, \qquad g \longmapsto \big(\pi(g), \, \mathrm{ab}_0(g)\big).$$
- **Injectivity:** If $g \in \ker(\Phi)$, then $\pi(g) = 1 \implies g = z^k$ for some $k \in \mathbb{Z}$, and $\mathrm{ab}_0(g) = k d = 0 \implies k = 0$ (since $d > 0$). Hence $\ker(\Phi) = \{1\}$.
- **Characterization of the image:** Since $\mathrm{ab}_0(z) = d$, the map $\mathrm{ab}_0$ descends to a well-defined homomorphism $\overline{\mathrm{ab}}_0 : Q \twoheadrightarrow \mathbb{Z}/d\mathbb{Z}$ satisfying $\overline{\mathrm{ab}}_0(\pi(g)) \equiv \mathrm{ab}_0(g) \pmod d$. We claim
  $$\Phi(G) = \big\{ (\bar{g}, m) \in Q \times \mathbb{Z} \;\big|\; \overline{\mathrm{ab}}_0(\bar{g}) \equiv m \pmod d \big\}.$$
  The inclusion $\subseteq$ is immediate. Conversely, if $(\bar{g}, m) \in Q \times \mathbb{Z}$ satisfies $\overline{\mathrm{ab}}_0(\bar{g}) \equiv m \pmod d$, choose any lift $g_0 \in G$ with $\pi(g_0) = \bar{g}$. Then $m - \mathrm{ab}_0(g_0) = k d$ for some $k \in \mathbb{Z}$, and setting $g = g_0 z^k \in G$ yields $\pi(g) = \bar{g}$ and $\mathrm{ab}_0(g) = \mathrm{ab}_0(g_0) + k d = m$.
- **Torsion part of $G^{\mathrm{ab}}$:** Since $T$ is finite and $\mathrm{ab}(z) = (d, t_0) \in \mathbb{Z} \oplus T$, replacing $z$ by $z^{|T|}$ (still central with $\mathrm{ab}_0(z^{|T|}) = d |T| > 0$) ensures $\mathrm{ab}(z^{|T|}) = (d|T|, 0)$, so the $T$-component of $\mathrm{ab}(g)$ factors completely through $Q = G / \langle z^{|T|} \rangle$ as a homomorphism $\tau : Q \to T$ (whose fibers are recognizable finite-index cosets in $Q$).
- **Decoupling of equations and constraints:** Let $\mathcal{S}(x_1, \dots, x_n)$ be a system of equations in $G$ together with a Presburger formula $\Psi(\mathrm{ab}_0(x_1), \dots, \mathrm{ab}_0(x_n))$ and torsion constraints $\tau(\pi(x_i)) = t_i$. Under $\Phi$, $(x_1, \dots, x_n) \in G^n$ is a solution if and only if there exist residues $(r_1, \dots, r_n) \in (\mathbb{Z}/d'\mathbb{Z})^n$ (where $d' = d |T|$), elements $(\bar{x}_1, \dots, \bar{x}_n) \in Q^n$, and integers $(m_1, \dots, m_n) \in \mathbb{Z}^n$ solving two **completely decoupled** systems:
  1. **Non-abelian system in $Q$:** $\pi(\mathcal{S})(\bar{x}_1, \dots, \bar{x}_n)$ together with the recognizable finite-index coset constraints $\overline{\mathrm{ab}}_0(\bar{x}_i) = r_i$ and $\tau(\bar{x}_i) = t_i$.
  2. **Abelian system in $\mathbb{Z}$:** $\mathrm{ab}_0(\mathcal{S})(m_1, \dots, m_n) \land \Psi(m_1, \dots, m_n) \land \bigwedge_{i=1}^n (m_i \equiv r_i \pmod{d'})$.

Since there are finitely many ($d'^n$) residue tuples $(r_1, \dots, r_n)$, decidability of $\mathcal{DP}(Q, \mathrm{Rec})$ and of Presburger arithmetic implies decidability of $\mathcal{DP}(G, \mathrm{ab})$. For complexity: nondeterministically guessing $(r_1, \dots, r_n) \in (\mathbb{Z}/d'\mathbb{Z})^n$ takes $O(n \log d')$ space, solving the linear/existential Presburger system takes $\mathsf{NP} \subseteq \mathsf{PSPACE}$, and solving $\mathcal{DP}(Q, \mathrm{Rec})$ takes $\mathsf{PSPACE}$; by Savitch's theorem ($\mathsf{NPSPACE} = \mathsf{PSPACE}$), the entire problem lies in $\mathsf{PSPACE}$. $\square$

**Corollary A1.1.** *$\mathcal{DP}(G, \mathrm{ab})$ is unconditionally decidable and lies in $\mathsf{PSPACE}$ for:*
1. *The 3-strand braid group $B_3 = \langle \sigma_1, \sigma_2 \mid \sigma_1 \sigma_2 \sigma_1 = \sigma_2 \sigma_1 \sigma_2 \rangle$, where $z = \Delta^2 = (\sigma_1 \sigma_2)^3$, $\mathrm{ab}(z) = 6$, and $B_3 / \langle z \rangle \cong \mathrm{PSL}_2(\mathbb{Z}) \cong C_2 * C_3$ (virtually free).*
2. *Every odd dihedral Artin group $A(I_2(2m+1)) = \langle a, b \mid (ab)^m a = (ba)^m b \rangle$ ($m \ge 1$), where $z = (ab)^{2m+1}$, $\mathrm{ab}(z) = 2(2m+1)$, and $Q \cong C_2 * C_{2m+1}$.*
3. *Every torus knot group $G_{p, q} = \langle x, y \mid x^p = y^q \rangle$ with $\gcd(p, q) = 1$ ($p, q \ge 2$), where $z = x^p$, $\mathrm{ab}(z) = pq$, and $Q \cong C_p * C_q$.*
4. *Every central extension $1 \to \mathbb{Z} \to G \to Q \to 1$ with $b_1(G) = 1$, $\mathrm{ab}_0(Z(G)) \ne \{0\}$, and $Q$ hyperbolic (using Dahmani–Guirardel 2010 for $\mathcal{DP}(Q, \mathrm{Rec})$).*

*(Computational verification: Verified in Python using the faithful representation of $B_3/\langle \Delta^2 \rangle \cong \mathrm{PSL}_2(\mathbb{Z}) = \langle X, Y \mid X^2 = Y^3 = 1 \rangle$ with $X = \sigma_1 \sigma_2 \sigma_1$, $Y = \sigma_1 \sigma_2$, confirming $X Y^{-1} = \sigma_2$, $Y^{-1} X = \sigma_1$, and $\Phi(B_3) = \{(\bar{g}, m) \in \mathrm{PSL}_2(\mathbb{Z}) \times \mathbb{Z} \mid \overline{\mathrm{ab}}(\bar{g}) \equiv m \pmod 6\}$.)*

---

### 1.3 Theorem A2 & A3: The Centerless Rank-1 Frontier $\mathcal{DP}(F_r, \varphi)$ and Büchi–Senger's Open Problem

When $Z(G) = \{1\}$ (as in free groups $F_r$ with a single rank-1 predicate, hyperbolic groups with $b_1 = 1$, or $BS(p, q)$ with $p \ne q$), Theorem A1 does not apply. We sharpen the free-group rank-1 frontier via two reductions.

**Theorem A2 (Universal Rank-1 Automorphism Collapse in $F_r$).** *For any integer $r \ge 2$ and any nonzero homomorphism $\varphi : F_r \to \mathbb{Z}$, the constrained Diophantine problem $\mathcal{DP}(F_r, \varphi)$ (systems of equations in $F_r$ with constants and the predicate $\varphi(w) = 0$) is polynomial-time equivalent to $\mathcal{DP}(F_r, \varphi_{x_1})$, where $\varphi_{x_1}(w) = |w|_{x_1}$ is the exponent sum of the first generator.*

**Proof.** Let $v = (\varphi(x_1), \dots, \varphi(x_r)) \in \mathbb{Z}^r \setminus \{0\}$, $d = \gcd(v_1, \dots, v_r) \ge 1$, and $v' = v / d$. Since $\gcd(v'_1, \dots, v'_r) = 1$, the primitive row vector $v'$ extends to a unimodular matrix $M \in \mathrm{SL}_r(\mathbb{Z})$ with first row $v'$. Because the natural map $\mathrm{Aut}(F_r) \twoheadrightarrow \mathrm{GL}_r(\mathbb{Z})$ is surjective (Nielsen's theorem), there exists an explicit automorphism $\alpha \in \mathrm{Aut}(F_r)$ inducing $M^{-1}$ on $F_r^{\mathrm{ab}} = \mathbb{Z}^r$. Then $\varphi(\alpha(w)) = d \cdot \varphi_{x_1}(w)$ for all $w \in F_r$, whence $\varphi(\alpha(w)) = 0 \iff \varphi_{x_1}(w) = 0$. Applying $\alpha$ and $\alpha^{-1}$ to constants and words gives mutual polynomial-time reductions. $\square$

**Theorem A3 (Büchi–Senger Reduction under Rational Constraints).** *Büchi–Senger's (1988) open problem $\mathrm{WEQ}_{|\cdot|}(\{a, b\}^*)$ (word equations over $\{a, b\}^*$ with the equal-length predicate $|u| = |v|$) reduces in polynomial time to $\mathcal{DP}(F_2, \varphi_{x_1}, \mathrm{Rat})$ (equations in $F_2 = \langle a, b \rangle$ with the single rank-1 predicate $|w|_a = 0$ and rational constraints).*

**Proof.** Embed $\{a, b\}^*$ into $F_2 = \langle a, b \rangle$ as the positive words (which form a rational subset $R_+ = \{a, b\}^* \subset F_2$ recognized by a 1-state automaton on reduced words). For $u, v \in R_+$, no cancellations occur in $u v$, so word equations in $\{a, b\}^*$ coincide with group equations in $F_2$, and $|u| = |v| \iff \varphi_{\mathrm{sum}}(u v^{-1}) = 0$, where $\varphi_{\mathrm{sum}}(w) = |w|_a + |w|_b$. Applying the Nielsen automorphism $\alpha \in \mathrm{Aut}(F_2)$ given by $\alpha(a) = a$, $\alpha(b) = a^{-1} b$ maps $\varphi_{\mathrm{sum}}$ to $\varphi_a$ and maps the rational subset $R_+$ to the rational subset $\alpha(R_+) = \{a, a^{-1} b\}^* \subset F_2$. Thus $\mathrm{WEQ}_{|\cdot|}(\{a, b\}^*) \le_P \mathcal{DP}(F_2, \varphi_a, \mathrm{Rat})$. $\square$

---

## 2. The Boolean Polynomial Semirings $\mathbb{B}[t]$ and $\mathbb{B}[t, u]$

### 2.1 External Literature Context

**A. Jeż and A. Okhotin** (*On the computational completeness of equations over sets of natural numbers*, *ICALP 2008* / *Information and Computation* 208, 2010) proved that systems of equations over **arbitrary** sets of natural numbers $(\mathcal{P}(\mathbb{N}), \cup, +)$ with finite/regular constants are computationally universal and undecidable. Over **finite** sets of natural numbers, the structure $(\mathcal{P}_{\mathrm{fin}}(\mathbb{N}), \cup, +)$ is isomorphic to the univariate polynomial semiring $\mathbb{B}[t]$ over the Boolean semiring $\mathbb{B} = (\{0, 1\}, \lor, \land)$, where $f \le g \iff f + g = g$ is the support-inclusion partial order.

### 2.2 Theorem B1: Exact Characterization of Multiplicative Cancellativity and Undecidability of $\mathrm{Th}_{\exists\forall}(\mathbb{B}[t, u])$

**Theorem B1 (Characterization of Monomials via Cancellativity).** *For any $k \ge 1$, a nonzero polynomial $f \in \mathbb{B}[t_1, \dots, t_k]$ is multiplicatively cancellative (i.e., $\forall g, h \in \mathbb{B}[t_1, \dots, t_k],\; f \cdot g = f \cdot h \implies g = h$) if and only if $f$ is a monomial $t_1^{a_1} \cdots t_k^{a_k}$.*

**Proof.** ($\Leftarrow$) Multiplication by a monomial $t^{\vec{a}}$ translates $\mathrm{supp}(g)$ by $\vec{a}$, which is injective.
($\Rightarrow$) Suppose $|\mathrm{supp}(f)| \ge 2$. For each $r \in \{1, \dots, k\}$, set
$$L_r = \max_{\vec{p} \in \mathrm{supp}(f)} p_r - \min_{\vec{p} \in \mathrm{supp}(f)} p_r.$$
Since $|\mathrm{supp}(f)| \ge 2$, the vector $\vec{L} = (L_1, \dots, L_k)$ is nonzero. Define the box $B = \prod_{r=1}^k \{0, 1, \dots, 2L_r\} \subset \mathbb{N}^k$, and let
$$g = \sum_{\vec{v} \in B} t^{\vec{v}}, \qquad h = \sum_{\vec{v} \in B \setminus \{\vec{L}\}} t^{\vec{v}}.$$
Clearly $h \ne g$ and $\mathrm{supp}(f \cdot h) \subseteq \mathrm{supp}(f \cdot g)$. To show equality, let $\vec{q} \in \mathrm{supp}(f)$; we must verify that $\vec{q} + \vec{L} \in \mathrm{supp}(f \cdot h)$. Because $|\mathrm{supp}(f)| \ge 2$, choose a distinct point $\vec{p} \in \mathrm{supp}(f) \setminus \{\vec{q}\}$, and set $\vec{d} = \vec{q} - \vec{p} \ne \vec{0}$. By definition of $L_r$, $|d_r| \le L_r$ for every $r$, so $0 \le L_r + d_r \le 2L_r$. Since $\vec{d} \ne \vec{0}$, we have $\vec{L} + \vec{d} \in B \setminus \{\vec{L}\} = \mathrm{supp}(h)$, whence
$$\vec{q} + \vec{L} = \vec{p} + (\vec{L} + \vec{d}) \in \mathrm{supp}(f \cdot h).$$
Therefore $f \cdot h = f \cdot g$ with $h \ne g$, so $f$ is not multiplicatively cancellative. $\square$

*(Computational verification: Verified exhaustively in Python across all 120 non-monomials in $\mathbb{B}[t]$ of degree $\le 6$ and all 502 non-monomials in $\mathbb{B}[t, u]$ of bidegree $\le (2, 2)$ with 0 failures.)*

**Corollary B1.1 (Unconditional Undecidability of $\mathrm{Th}_{\exists\forall}(\mathbb{B}[t, u])$).**
1. *In $\mathbb{B}[t]$, the set of monomials $\mathcal{M} = \{t^n : n \in \mathbb{N}\}$ is $\forall$-definable, and for $X = t^a$ ($a \ge 1$) and $W = t^c$ ($c \ge 1$), the equation $1 + X Z = Z + W$ has a solution $Z \in \mathbb{B}[t]$ if and only if $a \mid c$. Hence $\mathrm{Th}_{\exists\forall}(\mathbb{B}[t])$ interprets $(\mathbb{N}; +, \mid)$.*
2. *In $\mathbb{B}[t, u]$, the set of univariate $t$-monomials $\{t^a\}$ (resp. $u$-monomials $\{u^b\}$) is definable by a $\exists\forall$-formula (cancellative and bounded by an interval $I_d(t)$ defined below). For $X = t^a$, $Y = u^b$, $W = t^c$, the equation*
   $$1 + X u Z = Z + W u Y$$
   *has a solution $Z \in \mathbb{B}[t, u]$ if and only if $c = a(b + 1)$. Hence $\mathrm{Th}_{\exists\forall}(\mathbb{B}[t, u])$ interprets $(\mathbb{N}; +, \cdot)$ and is **unconditionally undecidable**.*

**Proof of (2).** In $1 + t^a u Z = Z + t^c u^{b+1}$, since $t^c u^{b+1}$ has $u$-degree $b+1 \ge 1$, the term $1 = t^0 u^0$ on the LHS must belong to $Z$. Every $(i, j) \in \mathrm{supp}(Z)$ with $j \ge 1$ must belong to $\mathrm{supp}(t^a u Z)$, so $(i - a, j - 1) \in \mathrm{supp}(Z)$; by downward induction on $j$, every term of $Z$ has the form $t^{ja} u^j$. Letting $j_{\max} = \max\{j : (ja, j) \in \mathrm{supp}(Z)\}$, the term $t^{(j_{\max}+1)a} u^{j_{\max}+1}$ appears on the LHS and not in $Z$, so it must equal $t^c u^{b+1}$, forcing $j_{\max} = b$ and $c = (b+1)a$. Conversely, $Z = \sum_{j=0}^b t^{ja} u^j$ is a solution. $\square$

---

### 2.3 Theorem B2: Quantifier-Free Intervals and $\exists^+$-Definability of $c \le a \cdot b$ in $\mathbb{B}[t, u]$

**Theorem B2 (Interval and Multiplication-Inequality Definability in $\mathrm{Th}_\exists^+$).**
1. *In both $\mathbb{B}[t]$ and $\mathbb{B}[t, u]$, the single quantifier-free positive equation*
   $$z + 1 + t \cdot z = 1 + t \cdot z$$
   *defines the exact set of univariate intervals $\mathcal{I}_t = \{0\} \cup \{I_d(t) : d \in \mathbb{N}\}$, where $I_d(t) = 1 + t + \dots + t^d$.*
2. *On $\mathcal{I}_t \setminus \{0\}$, multiplication implements integer addition ($I_a(t) \cdot I_b(t) = I_{a+b}(t)$) and addition implements maximum ($I_a(t) + I_b(t) = I_{\max(a,b)}(t)$).*
3. *In $\mathbb{B}[t, u]$, for $a, b, c \ge 1$ represented by $I_a(t) \in \mathcal{I}_t$, $I_b(u) \in \mathcal{I}_u$, and $I_c(t) \in \mathcal{I}_t$ (with $I_{c-1}(t)$ and $I_{b-1}(u)$ defined by $I_c(t) = 1 + t I_{c-1}(t)$ and $I_b(u) = 1 + u I_{b-1}(u)$), the $\exists^+$-system*
   $$\exists Z \in \mathbb{B}[t, u] : \quad Z + 1 + I_a(t) u Z = 1 + I_a(t) u Z \;\;\land\;\; Z + I_{c-1}(t) I_b(u) + I_c(t) I_{b-1}(u) = I_c(t) I_b(u)$$
   *is satisfiable **if and only if** $c \le a \cdot b$.*

**Proof.**
(1) The equation is equivalent to $z \le 1 + t z$. In $\mathbb{B}[t, u]$, if $(i, j) \in \mathrm{supp}(z)$ with $j > 0$, downward induction on $i$ yields $(0, j) \in \mathrm{supp}(z) \subseteq \mathrm{supp}(1 + tz)$, impossible since every term of $1 + tz$ with $t$-degree $0$ is $(0, 0)$. Hence $\mathrm{supp}(z) \subseteq \mathbb{N} \times \{0\}$; if $z \ne 0$, downward induction from $d = \max(\mathrm{supp}(z))$ yields $\mathrm{supp}(z) = \{0, \dots, d\} \times \{0\}$, i.e., $z = I_d(t)$.

(3) The first equation $Z \le 1 + I_a(t) u Z$ forces row $0$ of $Z$ to be $\subseteq \{(0, 0)\}$ and, by induction on $j$, forces every $(i, j) \in \mathrm{supp}(Z)$ to satisfy $i \le j \cdot a$. For the second equation, observe that $\mathrm{supp}(I_{c-1}(t) I_b(u) + I_c(t) I_{b-1}(u)) = ([0, c] \times [0, b]) \setminus \{(c, b)\}$. Thus the second equation holds iff $\mathrm{supp}(Z) \subseteq [0, c] \times [0, b]$ and $(c, b) \in \mathrm{supp}(Z)$. Combining both conditions forces $c \le b \cdot a$. Conversely, if $c \le a \cdot b$, then $Z = \sum_{j=0}^b I_{\min(ja, c)}(t) u^j$ satisfies both equations. $\square$

*(Computational verification: Verified exhaustively in Python for all subsets of $\{0, \dots, 7\}$ for (1) and all $1 \le a, b \le 4, 1 \le c \le 12$ for (3).)*

**Open Bottleneck for $\mathrm{Th}_\exists^+(\mathbb{B}[t])$ and $\mathrm{Th}_\exists^+(\mathbb{B}[t, u])$:** By Theorem B2 and Corollary B1.1, $\exists^+$-definability of singletons $\{t^n\}$ in $\mathbb{B}[t, u]$ (or of the reverse inequality $a \cdot b \le c$ on intervals) would immediately prove undecidability of $\mathrm{Th}_\exists^+(\mathbb{B}[t, u])$.

---

## 3. Exact Complexity Frontier of the Multiplicative Tropical Semiring $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$

### 3.1 External Literature Context

In the additive tropical semiring $(\mathbb{Z}, \max, +)$ (or $(\mathbb{N}, \max, +)$), **D. Grigoriev and V. V. Podolskii** (*Complexity of tropical and min-plus linear prevarieties*, *Computational Complexity* 24(1), 2015, pp. 31–64; *Tropical Effective Primary and Dual Nullstellensätze*, *Discrete & Computational Geometry* 59(3), 2018, pp. 507–552) and **T. Theobald** (*Journal of Symbolic Computation* 41, 2006) established that linear tropical feasibility lies in $\mathsf{NP} \cap \mathsf{coNP}$ (equivalent to mean payoff games), while general multivariate tropical polynomial systems are **$\mathsf{NP}$-complete**.

Meanwhile, in computational complexity and transcendental number theory, **K. Etessami, A. Stewart, and M. Yannakakis** (2014) and **E. Allender, P. Bürgisser, J. Kjeldgaard-Pedersen, and P. B. Miltersen** (*SIAM J. Comput.* 38(5), 2009) studied **Comparing Products of Powers (CPP)**: given positive integers $a_1, \dots, a_k, c_1, \dots, c_\ell$ and exponents $b_1, \dots, b_k, d_1, \dots, d_\ell$ in binary, decide whether $\prod_{i=1}^k a_i^{b_i} \le \prod_{j=1}^\ell c_j^{d_j}$. CPP reduces in polynomial time to **PosSLP**, hence lies in the Counting Hierarchy $\mathsf{CH} \subseteq \mathsf{PSPACE}$; it lies in $\mathsf{P}$ for a fixed constant number of terms by **Baker–Wüstholz (1993)**, and in general conditionally on the Lang–Waldschmidt / Baker–ABC conjecture, while unconditionally placing CPP even in $\mathsf{NP}$ is a major open problem.

### 3.2 Theorem C1: CPP-Hardness of $\mathrm{Th}_\exists^+(T_\times)$

**Theorem C1 (Complexity Separation via CPP-Hardness).** *The existential positive theory $\mathrm{Th}_\exists^+(T_\times)$ of the multiplicative tropical semiring $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$ with binary constants is **both $\mathsf{NP}$-hard and $\mathrm{CPP}$-hard**, already for systems of **degree-2** equations. Consequently, proving $\mathrm{Th}_\exists^+(T_\times) \in \mathsf{NP}$ unconditionally would immediately resolve the open problem $\mathrm{CPP} \in \mathsf{NP}$.*

**Proof.** Given a CPP instance $\prod_{i=1}^k a_i^{b_i} \le \prod_{j=1}^\ell c_j^{d_j}$ with exponents in binary of bit-length at most $L$:
1. For each base $a_i$ and binary expansion $b_i = \sum_{r=0}^{L-1} \beta_{i, r} 2^r$ ($\beta_{i,r} \in \{0, 1\}$), introduce variables $z_{i, 0}, \dots, z_{i, L-1}$ with the degree-2 equations
   $$z_{i, 0} = a_i, \qquad z_{i, r} = z_{i, r-1} \cdot z_{i, r-1} \quad (1 \le r \le L-1),$$
   which uniquely enforce $z_{i, r} = a_i^{2^r}$. Accumulate the active factors $z_{i, r}$ ($\beta_{i, r} = 1$) via $O(k L)$ auxiliary binary-multiplication variables to form $U = \prod_{i=1}^k a_i^{b_i}$.
2. Construct $V = \prod_{j=1}^\ell c_j^{d_j}$ symmetrically in $O(\ell L)$ degree-2 equations.
3. Add the single tropical equation $\max(U, V) = V$, which holds in $T_\times$ if and only if $U \le V$.

The resulting degree-2 system has $O((k + \ell) L)$ variables and equations and is satisfiable in $T_\times$ iff the CPP instance is a YES-instance. $\square$

*(Computational verification: Verified in Python on multi-prime CPP instances, confirming exact equivalence and linear equation count.)*

### 3.3 Theorem C2: Prime-Factorization Decomposition and Restricted Upper Bounds

**Theorem C2 (Structure of Solutions in $T_\times$).** *After nondeterministically guessing the maximizing monomials $(j_r^*, k_r^*)$ in each equation of a $T_\times$-system, satisfiability over $\mathbb{N}_{\ge 1}^n$ is equivalent to the existence of prime-exponent vectors $\vec{v}_{p_\ell} \in \mathbb{N}^n$ (for the constant primes $p_1, \dots, p_s$) and $\vec{w}_{q_u} \in \mathbb{N}^n$ (for finitely many extra primes $q_1, \dots, q_t$) such that:*
$$A \vec{v}_{p_\ell} = \vec{b}_{p_\ell} \;\; (1 \le \ell \le s), \qquad A \vec{w}_{q_u} = \vec{0} \;\; (1 \le u \le t), \qquad B \left(\sum_{\ell=1}^s (\log p_\ell) \vec{v}_{p_\ell} + \sum_{u=1}^t (\log q_u) \vec{w}_{q_u}\right) \le \vec{\gamma}.$$
*In particular:*
1. *On the 1-prime sub-semiring $T_\times^{(\{p\})} = (\{p^k : k \in \mathbb{N}\}, \max, \cdot) \cong (\mathbb{N}, \max, +)$, the existential positive theory is unconditionally **$\mathsf{NP}$-complete**.*
2. *For any fixed constant set of primes $S = \{p_1, \dots, p_K\}$, verifying any polynomial-bit-length factored witness $(v_{i, \ell})$ is in **$\mathsf{P}$** by Baker–Wüstholz (1993).*
3. *For unrestricted $T_\times$, verifying any polynomial-bit-length factored witness $(p_\ell, v_{i, \ell})$ reduces to a conjunction of linear equalities and CPP instances, hence lies in **$\mathsf{P}^{\mathrm{CPP}} \subseteq \mathsf{CH} \subseteq \mathsf{PSPACE}$**, placing the bounded-exponent-bit-length fragment in $\mathsf{NP}^{\mathrm{CPP}} \subseteq \mathsf{CH} \subseteq \mathsf{PSPACE}$.*

---

## 4. Adversarial Kill Log

1. **Killed Reduction ($\mathcal{DP}(B_3, \mathrm{ab}) \le_T \mathcal{DP}(F_2, \varphi_{\mathrm{sum}})$ via $P_3 = \langle \sigma_1^2, \sigma_2^2 \rangle \times \langle \Delta^2 \rangle$):** Attempting to decompose $B_3$ via the pure braid group $P_3 = \langle A, B \rangle \times \langle \Delta^2 \rangle$ ($A = \sigma_1^2, B = \sigma_2^2$) fails because conjugation by $\sigma_1$ produces $\sigma_1 B \sigma_1^{-1} = B^{-1} A^{-1} \Delta^2$, introducing a nonzero cross-term $\beta_{\sigma_1}(u) = |u|_B$ into the center $\langle \Delta^2 \rangle$. Replacing $P_3$ by the characteristic index-6 subgroup $[B_3, B_3] \times Z(B_3)$ — or directly by the fiber product $\Phi : B_3 \hookrightarrow \mathrm{PSL}_2(\mathbb{Z}) \times \mathbb{Z}$ — eliminates the cross-term completely and proves **unconditional decidability** (Theorem A1).
2. **Killed Classification ($BS(n, n)$ as rank-1):** $BS(n, n) = \langle a, t \mid t a^n t^{-1} = a^n \rangle$ has abelianization $\mathbb{Z}^2$ (torsion-free rank $b_1 = 2$, not $1$). The rank-1 Baumslag–Solitar groups are $BS(p, q)$ with $p \ne q$ (which have $b_1 = 1$ and trivial center for $|p| \ne |q|$).
3. **Killed Reduction ($\mathcal{DP}(F_r, \varphi_{x_1}) \le_P \mathcal{DP}(F_2, \varphi_a)$ for $r \ge 3$):** While $F_r$ embeds into $F_2$, $F_r$ is not a retract of $F_2$ (since $\mathbb{Z}^r$ is not a direct summand of $\mathbb{Z}^2$), and proper non-abelian subgroups of $F_2$ are not first-order definable (Kharlampovich–Myasnikov / Perin–Sklinos 2012). Thus Theorem A2 is stated sharply for fixed $r \ge 2$ ($\mathcal{DP}(F_r, \varphi) \equiv_P \mathcal{DP}(F_r, \varphi_{x_1})$).
4. **Killed Claim ($\mathrm{Th}_\exists^+(T_\times)$ unconditionally in $\mathsf{NP}$):** Unlike additive $(\mathbb{N}, \max, +)$, repeated squaring in $T_\times$ encodes arbitrary binary-exponent powers in linear size, yielding $\mathrm{CPP} \le_P \mathrm{Th}_\exists^+(T_\times)$ (Theorem C1). Thus an unconditional $\mathsf{NP}$ upper bound for $\mathrm{Th}_\exists^+(T_\times)$ is blocked by the major open problem $\mathrm{CPP} \in \mathsf{NP}$.
5. **Killed Shortcut (Convex-hull homomorphism on $\mathbb{B}[t]$):** The map $f \mapsto \sum_{k=v(f)}^{d(f)} t^k$ preserves multiplication in $\mathbb{B}[t]$ but fails to preserve addition when supports have gaps, so it cannot serve as an endomorphism obstruction against $\exists^+$-definability of singletons.
