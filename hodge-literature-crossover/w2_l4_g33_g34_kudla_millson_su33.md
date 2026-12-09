# Wave 2 — Slot L4 Deep Technical Extraction: $G_{33}/G_{34}$ Ball Quotients, Special Cycles on $\mathrm{SU}(3,3)$ Shimura Varieties, & Kudla–Millson / Bergeron–Millson–Moeglin

**Slot:** L4 (Wave 2 — Deep Technical Extraction)  
**Scope:**
- **Front A:** $G_{33}$ (rank 5, Burkhardt) and $G_{34}$ (rank 6, Mitchell) complex reflection groups as monodromy groups of ramified covers of $\mathbb{P}^1$, Prym–Tyurin realizations, stabilizer subgroups $H$, covering curve genera $g(C_s)$, and Schoen compensation from split $(4,4)$ to arbitrary-discriminant $(3,3)$.
- **Front B:** Kudla–Millson / Bergeron–Millson–Moeglin / Funke–Millson / Greer–Tayou theta lifts on $\mathrm{Sh}(\mathrm{U}(3,3))$ vs. fiber cohomology $H^6(A_t)$ (Weil classes $W_K(A_t)$), and an honest obstruction audit of $\mathrm{Sh}(\mathrm{U}(2,2)\times \mathrm{U}(1,1)) \hookrightarrow \mathrm{Sh}(\mathrm{U}(3,3))$ and Hecke correspondences.

---

## (a) Verified Literature Table

All arXiv IDs and HexagonMath entries below were verified via live web search. Epistemic status is tagged explicitly: **[Peer-Reviewed / arXiv]**, **[arXiv Preprint]**, or **[HexagonMath — Non-Peer-Reviewed / AI-Assisted Repository]**.

| Ref | Authors | Title | Verified ID / Venue | Epistemic Tag | Technical Relevance to Slot 1 / Fronts A & B |
|---|---|---|---|---|---|
| **[CHL05]** | W. Couwenberg, G. Heckman, E. Looijenga | *Geometric structures on the complement of a projective arrangement* | `arXiv:math/0311404` (*Publ. Math. IHÉS* 101, 2005) | [Peer-Reviewed / arXiv] | Constructs complex hyperbolic / ball quotient metrics on complements of reflection arrangements, including $G_{33}$ (Burkhardt) and $G_{34}$ (Mitchell). |
| **[NS20]** | A. Nagano, H. Shiga | *Geometric interpretation of Hermitian modular forms via Burkhardt invariants* | `arXiv:2004.08081` (*Transform. Groups*, 2024) | [Peer-Reviewed / arXiv] | Explicit theta expressions for Hermitian modular forms via rank-5 Burkhardt ($G_{33}$) invariants as inverse period maps of lattice-polarized K3s. |
| **[Der17]** | M. Deraux | *A new non-arithmetic lattice in $\mathrm{PU}(3,1)$* | `arXiv:1710.04463` | [arXiv Preprint] | Explicit geometry of $G_{33}$ (order $51{,}840$, 45 reflection mirrors) and ball-quotient sub-arrangements in $\mathrm{PU}(3,1)$. |
| **[Mar16]** | I. Marin | *Explicit cellular resolutions and homological properties for exceptional braid groups* | `arXiv:1605.06953` | [arXiv Preprint] | Explicit presentations, braid monoids, and computational data for $G_{34}$ (Mitchell's group, $6.\mathrm{PSU}_4(3).2$). |
| **[Bes06]** | D. Bessis | *The complement of a complex reflection arrangement is $K(\pi,1)$* | `arXiv:math/0610777` | [Peer-Reviewed / arXiv] | Topology and fundamental groups of reflection arrangements for well-generated/exceptional complex reflection groups including $G_{33}, G_{34}$. |
| **[LP07]** | H. Lange, C. Pauly | *Polarizations of Prym varieties for Weyl groups via abelianization* | `arXiv:math/0702055` (*J. Eur. Math. Soc.*, 2009) | [Peer-Reviewed / arXiv] | Prym–Tyurin varieties from Galois covers with reflection/Weyl monodromy via Kanev correspondence and polarization calculations. |
| **[EdGFS25]** | P. Engel, O. de Gaay Fortman, S. Schreieder | *Optimality of the Prym–Tyurin construction for $\mathcal{A}_6$* | `arXiv:2512.04902` | [arXiv Preprint] | Proves minimal algebraic multiple of the minimal curve class on a very general principally polarized abelian 6-fold is 6; benchmarks Prym–Tyurin constructions in $\mathcal{A}_6$. |
| **[Moo10]** | B. Moonen | *Special subvarieties arising from families of cyclic covers of the projective line* | *Doc. Math.* 15 (2010), 793–819 | [Peer-Reviewed] | Classifies the 20 special families of cyclic covers of $\mathbb{P}^1$; establishes the Chevalley–Weil / ball-quotient paradigm for curve families. |
| **[Roh07]** | J. C. Rohde | *Cyclic Coverings, Calabi–Yau Manifolds and Complex Multiplication* | `arXiv:0711.2195` (*Springer LNM* 1975) | [Peer-Reviewed / arXiv] | Towers of cyclic covers, CM fibers, and generic Mumford–Tate groups inside unitary Shimura varieties. |
| **[Yu24]** | C. Yu et al. | *Calabi–Yau Varieties via Cyclic Covers, and Complex Hyperbolic Structures for their Moduli Spaces* | `arXiv:2401.04006` | [arXiv Preprint] | Extends Voisin–Borcea–Rohde cyclic-cover families to ball quotients commensurable with Deligne–Mostow lattices. |
| **[Mar25a]** | E. Markman | *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds* | `arXiv:2502.03415` | [arXiv Preprint] | Proves algebraicity of Weil classes on split Weil sixfolds ($d=-1$), deducing the Hodge conjecture for all abelian fourfolds via Schoen compensation. |
| **[Mar25b]** | E. Markman | *Secant sheaves and Weil classes on abelian varieties* | `arXiv:2509.23403` | [arXiv Preprint] | Companion survey detailing the secant-sheaf strategy for Weil classes on abelian $2n$-folds. |
| **[FF25]** | S. Floccari, L. Fu | *The Hodge conjecture for Weil fourfolds with discriminant 1 via singular OG6-varieties* | `arXiv:2504.13607` | [arXiv Preprint] | Complementary geometric proof of Hodge for Weil fourfolds ($d=1$) via singular O'Grady sixfolds. |
| **[vG21]** | B. van Geemen | *Weil Classes and Decomposable Abelian Fourfolds* | `arXiv:2108.02087` | [arXiv Preprint] | Directly analyzes how codimension-2 Hodge classes on decomposable loci ($A_2 \times A_2$) fail/succeed to deform into $\mathrm{Sh}(\mathrm{U}(2,2))$ — exact lower-dimensional analogue of $\mathrm{U}(2,2)\times \mathrm{U}(1,1) \hookrightarrow \mathrm{U}(3,3)$. |
| **[vG22]** | B. van Geemen | *Fourfolds of Weil type and the spinor map* | `arXiv:2205.00483` | [arXiv Preprint] | Pedagogical treatment of Weil fourfolds ($d=1$), Kuga–Satake varieties, and spinor maps. |
| **[vGR26]** | B. van Geemen, A. Rapagnetta | *Hyperkähler sixfolds, abelian fourfolds of Weil type and a Hodge class* | `arXiv:2607.18341` | [arXiv Preprint] | Geometric correspondence between $K3^{[3]}$-type hyperkähler sixfolds and Weil fourfolds. |
| **[BMM16]** | N. Bergeron, J. Millson, C. Mœglin | *The Hodge conjecture and arithmetic quotients of complex balls* | `arXiv:1306.1515` (*Acta Math.*, 2016) | [Peer-Reviewed / arXiv] | Proves Hodge/Tate for **base** cohomology of unitary Shimura varieties outside middle range $]n/3, 2n/3[$ via Kudla–Millson theta lifts and Arthur–Mok endoscopy. |
| **[BMM11]** | N. Bergeron, J. Millson, C. Mœglin | *Hodge type theorems for arithmetic manifolds associated to orthogonal groups* | `arXiv:1110.3049` | [arXiv Preprint] | Special-cycle generation of low-degree cohomology on orthogonal locally symmetric spaces. |
| **[BML14]** | N. Bergeron, Z. Li, J. Millson, C. Mœglin | *The Noether–Lefschetz conjecture and generalizations* | `arXiv:1412.3774` (*Invent. Math.*, 2017) | [Peer-Reviewed / arXiv] | Extends special-cycle generation to non-compact orthogonal Shimura varieties. |
| **[FM04]** | J. Funke, J. Millson | *Cycles with local coefficients for orthogonal groups and vector-valued Siegel modular forms* | `arXiv:math/0408050` | [Peer-Reviewed / arXiv] | Generalizes Kudla–Millson to **twisted local systems** $\mathbb{V}_\lambda$ — key to auditing whether theta lifts reach fiber cohomology $R^6\pi_*\mathbb{Q}$. |
| **[BHKRY17a]** | J. H. Bruinier, B. Howard, S. S. Kudla, M. Rapoport, T. Yang | *Modularity of generating series of divisors on unitary Shimura varieties* | `arXiv:1702.07812` | [Peer-Reviewed / arXiv] | Modularity of special divisors in Chow and arithmetic Chow groups on $\mathrm{Sh}(\mathrm{U}(n-1,1))$. |
| **[BHKRY17b]** | J. H. Bruinier, B. Howard, S. S. Kudla, M. Rapoport, T. Yang | *Modularity of generating series of divisors on unitary Shimura varieties II* | `arXiv:1710.00628` | [Peer-Reviewed / arXiv] | Arithmetic intersection formulas and Colmez conjecture applications on unitary ball quotients. |
| **[LL20 / LL21]** | C. Li, Y. Liu | *Chow groups and $L$-derivatives of automorphic motives for unitary groups I & II* | `arXiv:2006.06139`, `arXiv:2101.09485` | [Peer-Reviewed / arXiv] | Special cycles in Chow groups of unitary Shimura varieties and arithmetic theta lifting. |
| **[GS18 / San13]** | L. E. García, S. Sankaran; S. Sankaran | *Green forms and the arithmetic Siegel–Weil formula*; *Unitary cycles on Shimura curves I* | `arXiv:1808.09313`, `arXiv:1302.4650` | [Peer-Reviewed / arXiv] | Green currents and Kudla–Millson intersection theory on unitary Shimura varieties. |
| **[FH19]** | J. Funke, E. Hofmann | *The construction of Green currents and singular theta lifts for unitary groups* | `arXiv:1903.00262` | [arXiv Preprint] | Singular theta lifts and Green currents for unitary groups $\mathrm{U}(p,q)$. |
| **[Gar23]** | L. E. García | *Kudla–Millson forms and one-variable degenerations of Hodge structure* | `arXiv:2301.08733` | [arXiv Preprint] | Boundary asymptotics of Kudla–Millson theta series for weight-2 PVHS via Schmid nilpotent orbits. |
| **[BRZ24]** | J. H. Bruinier, E. Rosu, S. Zemel | *Modularity of Special 0-Cycles on Toroidal Compactifications of Shimura Varieties* | `arXiv:2404.06254` | [arXiv Preprint] | Modularity of 0-cycle generating series in Chow groups of toroidal compactifications of orthogonal/unitary Shimura varieties. |
| **[GT25 / GT26]** | F. Greer, S. Tayou | *The cohomological Kudla conjecture for unitary Shimura varieties*; *Modularity of special cycles: a survey* | `arXiv:2507.13299`, `arXiv:2603.01251` | [arXiv Preprint] | Proves cohomological Kudla conjecture for $\mathrm{U}(n+1,1)$ up to middle codimension; surveys unitary/orthogonal modularity. |
| **[Sev-H1]** | B. Severn | *Algebraicity of Weil classes on abelian sixfolds of Weil type for $\mathbb{Q}(\sqrt{-3})$ with discriminant $-2$* | `hexagonmath.org` | **[HexagonMath — Non-Peer-Reviewed / AI-Assisted]** | Claims proof of algebraicity for $K=\mathbb{Q}(\sqrt{-3}), d=-2$ via $G_{32}$ Prym–Tyurin covers + Milne/Schoen transfer theorem + Baire category. **Must be independently verified; do not cite as established theorem.** |
| **[Sev-H2]** | B. Severn | *Weil classes on every abelian sixfold of Weil type for $\mathbb{Q}(\sqrt{-3})$* | `hexagonmath.org` | **[HexagonMath — Non-Peer-Reviewed / AI-Assisted]** | Claims proof for **all** discriminants over $\mathbb{Q}(\sqrt{-3})$ by applying transfer theorem to **$G_{34}$ with $r=20$ reflections** (split $(4,4)$ eightfolds) + **higher-dimensional Schoen compensation** down to all $(3,3)$ sixfolds. **High-value blueprint; treat every step as a hypothesis to verify independently.** |

---

## (b) Technical Blueprint & Honest Boundary Audit

### Front A: Explicit $G_{33}$ and $G_{34}$ Cover & Monodromy Blueprint

#### 1. Group-Theoretic Data for $G_{33}$ (Rank 5, Burkhardt) and $G_{34}$ (Rank 6, Mitchell)
Both $G_{33}$ and $G_{34}$ are irreducible exceptional complex reflection groups defined over $K = \mathbb{Q}(\sqrt{-3})$ (preserving an Eisenstein Hermitian lattice) whose reflections all have **order 2** and form a **single conjugacy class**:

| Invariant | $G_{33}$ (Burkhardt) | $G_{34}$ (Mitchell) |
|---|---|---|
| Rank $d = \dim_{\mathbb{C}} V$ | $5$ | $6$ |
| Order $|G|$ | $51{,}840 = 2^7 \cdot 3^4 \cdot 5$ | $39{,}191{,}040 = 2^9 \cdot 3^7 \cdot 5 \cdot 7$ |
| Center $Z(G)$ | $\{\pm I_5\} \cong C_2$ | $\mu_6 I_6 \cong C_6$ |
| Structure | $C_2 \times \mathrm{PSU}_4(2) \cong C_2 \times \mathrm{PSp}_4(3)$ | $6.\mathrm{PSU}_4(3).2$ |
| Basic invariant degrees | $4, 6, 10, 12, 18$ | $6, 12, 18, 24, 30, 42$ |
| # of reflections ($= \sum(d_i-1)$) | $45$ (all order 2, single class) | $126$ (all order 2, single class) |
| Canonical rank-$(d-1)$ parabolic $H$ | $G(3,3,4) \cong 3^3 : S_4$, $|H| = 648$ | $G_{33}$, $|H| = 51{,}840$ |
| Cover degree $N = [G : H]$ | **$80$** (double cover of degree-40 $D_s \to \mathbb{P}^1$) | **$756$** (cyclic 6-fold cover of degree-126 $D_s \to \mathbb{P}^1$) |
| Multiplicity $\dim_{\mathbb{C}} V^H$ | **$1$** | **$1$** |

*(Note on $G_{33}$ direct-product splitting: since $\det(-I_5) = (-1)^5 = -1$, $-I_5 \notin \ker(\det) = [G_{33}, G_{33}] \cong \mathrm{PSU}_4(2)$, so $G_{33} = \{\pm I_5\} \times \mathrm{PSU}_4(2)$ splits canonically.)*

#### 2. Explicit Ramified Cover Blueprint for $G_{33}$ ($r=14$ and $r=15$) on $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), d)$
For a Galois cover $\widetilde{C}_s \to \mathbb{P}^1$ branched at $r$ points with local monodromies $(g_1, \dots, g_r) \in G_{33}^r$ ($\prod g_i = 1$, generating $G_{33}$), the Chevalley–Weil formula for $V_5$ (with $V_5^{G_{33}} = 0$) gives:
$$\dim_{\mathbb{C}} \mathrm{Hom}_{G_{33}}(V_5, H^1(\widetilde{C}_s, \mathbb{C})) = \sum_{i=1}^r \mathrm{rk}(g_i - I_5) - 10, \qquad \dim_{\mathbb{C}} \mathrm{Hom}_{G_{33}}(V_5, H^0(\widetilde{C}_s, \Omega^1)) = \sum_{i=1}^r \mathrm{age}(g_i; V_5) - 5.$$
Each order-2 reflection $s$ has $\mathrm{rk}(s - I_5) = 1$, $\det(s) = -1$, and $\mathrm{age}(s; V_5) = \mathrm{age}(s; \overline{V}_5) = \frac{1}{2}$.

- **Blueprint A1 ($r = 14$, 2D fibers over $\mathcal{M}_3(K, d)$):**
  Take 13 order-2 reflections $s_1, \dots, s_{13}$ and 1 rank-3 element $g_{14} \in G_{33}$ with $\det(g_{14}) = -1$ and $\mathrm{age}(g_{14}; V_5) = \mathrm{age}(g_{14}; \overline{V}_5) = \frac{3}{2}$.
  * **Valid eigenvalue types for $g_{14}$:**
    1. Order 2, rank 3: eigenvalues $(-1, -1, -1, 1, 1)$ ($\det = -1$, $\mathrm{age} = 3/2$).
    2. Order 6, rank 3: eigenvalues $(-1, \omega, \omega^2, 1, 1)$ ($\det = -1$, $\mathrm{age} = \frac{1}{2} + \frac{1}{3} + \frac{2}{3} = \frac{3}{2}$).
    *(Note: order-3 rank-3 elements have $\det = +1$, violating $\prod \det(g_i) = (-1)^{13}\det(g_{14}) = 1$.)*
  * **Hodge numbers:** $\dim = 13(1) + 3 - 10 = 6$; $h^{1,0} = 13(\frac{1}{2}) + \frac{3}{2} - 5 = 3$; exact signature **$(3,3)$**.
  * **Fiber dimension:** $\dim \mathcal{H}_{14} - \dim \mathcal{M}_3 = (14 - 3) - 9 = \mathbf{2}$ (escapes Slot 1's 1D-Fiber Relative-Square No-Go!).
  * **Discriminant caveat to check computationally:** While 13 reflections contribute $2^{13} \equiv 2 \pmod{N(K^\times)}$, the rank-3 element $g_{14}$ also contributes to the Hermitian determinant of the $V_5$-isotypic lattice! Specifically, if $g_{14}$ is a product of 3 orthogonal reflections (eigenvalues $(-1,-1,-1,1,1)$), its local determinant factor could supply another $2^3 \equiv 2$, flipping $2^{13} \cdot 2^3 = 2^{16} \equiv 1$ (split), whereas $(-1, \omega, \omega^2, 1, 1)$ supplies $2 \cdot 3 \equiv 2$ (since $3 = N(\sqrt{-3}) \in N(K^\times)$) or $1$. **Slot 1 must compute the exact Hermitian Gram determinant of the $V_5$-isotypic homology lattice for each conjugacy class of $g_{14}$** rather than assuming $d = -2$ from $2^{13}$ alone.

- **Blueprint A2 ($r = 15$, 3D fibers over $\mathcal{M}_3(K, d)$):**
  Take 14 order-2 reflections $s_1, \dots, s_{14}$ and 1 rank-2 element $g_{15}$ with $\det(g_{15}) = +1$ and $\mathrm{age}(g_{15}; V_5) = 1$ — i.e., eigenvalues $(-1, -1, 1, 1, 1)$ (order 2) or $(\omega, \omega^2, 1, 1, 1)$ (order 3).
  * **Hodge numbers:** $\dim = 14(1) + 2 - 10 = 6$; $h^{1,0} = 14(\frac{1}{2}) + 1 - 5 = 3$; exact signature **$(3,3)$**.
  * **Fiber dimension:** $(15 - 3) - 9 = \mathbf{3}$.

- **Explicit Non-Galois Curve $C_s = \widetilde{C}_s / H \to \mathbb{P}^1$ and Genus $g(C_s)$:**
  Take the canonical rank-4 parabolic subgroup $H = G(3,3,4) \subset G_{33}$ ($|H| = 648$, index $N = 80$, $\dim V_5^H = 1$).
  * Since $-I_5 \notin H$, $C_s \to \mathbb{P}^1$ (degree 80) factors as a **degree-2 cover** $C_s \to D_s$ over $D_s = \widetilde{C}_s / (\{\pm I_5\} \times H) \to \mathbb{P}^1$ (degree 40).
  * Because $-I_5$ acts as $-1$ on $V_5$, the Weil sixfold $P_s$ embeds with multiplicity 1 directly inside the **classical Prym variety** $\mathrm{Prym}(C_s / D_s) \subset \mathrm{Jac}(C_s)$!
  * **Ramification of each order-2 reflection $s$ on $G_{33}/H$:** $H = G(3,3,4)$ contains $3 \binom{4}{2} = 18$ of the $45$ reflections of $G_{33}$. By double counting on the single conjugacy class of reflections:
    $$\#\mathrm{Fix}(s \curvearrowright G_{33}/H) = 80 \cdot \frac{18}{45} = 32 \implies 24 \text{ two-cycles} \implies R(s) = 24.$$
  * **Genus of $C_s$ (for $r=14$):**
    $$2g(C_s) - 2 = -2(80) + 13(24) + R(g_{14}) = 152 + R(g_{14}) \implies g(C_s) = 77 + \frac{R(g_{14})}{2}.$$
    (For $g_{14}$ of order 2 with $R(g_{14}) \le 40$, $g(C_s) \le 97$; fully tractable for explicit Prym–Tyurin geometry.)

#### 3. The $G_{34}$ ($r=20$) + Higher-Dimensional Schoen Compensation Route (Extracted from [Sev-H2] for Independent Verification)
An extraordinary strategic crossover emerged from HexagonMath ([Sev-H2]): **instead of targeting non-split sixfolds directly via $G_{33}$, target split eightfolds via $G_{34}$ ($r=20$) and descend to ALL sixfolds of EVERY discriminant via Schoen compensation!**

1. **$G_{34}$ with $r=20$ order-2 reflections:**
   - $\dim_{\mathbb{C}} \mathrm{Hom}_{G_{34}}(V_6, H^1) = 20(1) - 12 = 8$; $h^{1,0} = 20(\frac{1}{2}) - 6 = 4$ $\implies$ **abelian eightfolds of Weil type**, signature **$(4,4)$**.
   - Determinant $\prod_{i=1}^{20} \det(s_i) = (-1)^{20} = +1$; $2^{20} \equiv +1 \pmod{N(K^\times)}$ $\implies$ **split** discriminant $d = +1$.
   - Hurwitz space dimension $20 - 3 = 17$ vs. $\dim \mathrm{Sh}(\mathrm{U}(4,4)) = 16$ $\implies$ **1-dimensional fibers**!
   - Non-Galois realization via $H = G_{33} \subset G_{34}$: degree $N = 756$, factoring as a cyclic degree-6 cover $C_s \to D_s$ over a degree-126 cover $D_s \to \mathbb{P}^1$, with $\dim V_6^{G_{33}} = 1$.
   - *(Note on 1D fibers: [Sev-H2] bypasses the relative-square 1D-fiber no-go by using a **Milne/Schoen cyclic-quotient transfer theorem** + Brauer induction, NOT the relative square $C_s \times_B C_s$!)*
2. **Higher-Dimensional Schoen Compensation ($\mathrm{SU}(4,4)_{\mathrm{split}} \Longrightarrow \mathrm{SU}(3,3)_{\text{every } d}$):**
   This elementary Hodge-theoretic step is **completely rigorous and unconditional**:
   - Let $A$ be **any** polarized abelian sixfold of Weil type for $K = \mathbb{Q}(\sqrt{-3})$ of signature $(3,3)$ and arbitrary Hermitian discriminant $d_A = -c \in -\mathbb{Q}_{>0}/N(K^\times)$ ($c > 0$).
   - Choose a polarized abelian surface $B$ of Weil type for $K$, signature $(1,1)$, with Hermitian form $H_B = \mathrm{diag}(c, -1)$ on $K^2$. Its discriminant is $d_B = -c$.
   - Then $A \times B$ is a polarized abelian **eightfold** of Weil type for $K$, signature $(4,4)$, with discriminant:
     $$d_{A \times B} = d_A \cdot d_B = (-c)(-c) = c^2 \equiv +1 \pmod{N(K^\times)} \quad (\textbf{SPLIT!}).$$
   - Inside $H^8(A \times B, \mathbb{Q})$, we have $W_K(A \times B) = \bigwedge^8_K H^1(A \times B, \mathbb{Q}) \cong W_K(A) \otimes_K W_K(B)$.
   - Since $\dim B = 2$, $W_K(B) \subset H^2(B, \mathbb{Q}) \cap H^{1,1}(B)$ is algebraic by the **Lefschetz $(1,1)$-theorem**.
   - Therefore, if $W_K(A \times B)$ is algebraic on $A \times B$, then for any $\omega \in W_K(A)$ and nonzero $\eta \in W_K(B)$ with dual algebraic class $\beta \in W_K(B)^\vee$ ($\langle \eta, \beta \rangle \neq 0$), the pushforward
     $$(\mathrm{pr}_1)_*\!\left((\omega \otimes \eta) \cdot \mathrm{pr}_2^*(\beta)\right) = \langle \eta, \beta \rangle \cdot \omega$$
     proves that **$\omega \in W_K(A)$ is algebraic**!

---

### Front B: Honest Boundary Audit — Kudla–Millson / BMM on $\mathrm{Sh}(\mathrm{U}(3,3))$ & $\mathrm{Sh}(\mathrm{U}(2,2)\times \mathrm{U}(1,1))$

#### 1. Does Kudla–Millson / Bergeron–Millson–Moeglin Reach the Fiber Weil Classes $W_K(A_t) \subset H^6(A_t)$?
**HONEST VERDICT: NO — NOT DIRECTLY.** There is a fundamental Leray-filtration mismatch, compounded by a degree-range obstruction even on the base:

1. **Base vs. Fiber Cohomology (Leray Spectral Sequence Obstruction):**
   Let $\pi: \mathcal{A} \to S = \mathrm{Sh}(\mathrm{U}(3,3))$ be the universal abelian sixfold ($\dim S = 9$, $\dim \mathcal{A} = 15$). By Deligne's degeneration of the Leray spectral sequence,
   $$H^6(\mathcal{A}, \mathbb{Q}) \cong \bigoplus_{p+q=6} H^p(S, R^q\pi_*\mathbb{Q}).$$
   - The **Weil classes** $W_K(A_t) \subset H^6(A_t, \mathbb{Q})$ are flat sections over $S$, living in the **pure fiber term**
     $$H^0\!\left(S, R^6\pi_*\mathbb{Q}\right) = \left(\bigwedge^6 H^1(A_t, \mathbb{Q})\right)^{\pi_1(S)} \supset \bigwedge^6_K H^1(A_t, \mathbb{Q}) = W_K(A_t).$$
   - By contrast, the **Kudla–Millson theta lift** ([BMM16], [BHKRY17a], [GT25], [BRZ24]) constructs classes in the **base cohomology** $H^{2r}(S, \mathbb{Q}) = H^{2r}(S, R^0\pi_*\mathbb{Q})$ — dual to special sub-Shimura varieties $Z(T) \subset S$ of codimension $r$ (e.g., $\mathrm{Sh}(\mathrm{U}(3-r, 3)) \subset \mathrm{Sh}(\mathrm{U}(3,3))$). Pulling them back to $\mathcal{A}$ lands exclusively in $H^{2r}(S, R^0\pi_*\mathbb{Q})$, whose restriction to any smooth fiber $A_t$ is **identically zero** for $r \ge 1$!
   - **What about twisted Kudla–Millson lifts with local coefficients ([FM04], [LL20])?** Funke–Millson ([FM04]) constructs theta lifts into $H^p(S, \mathbb{V}_\lambda)$ for nontrivial irreducible algebraic representations $\mathbb{V}_\lambda$ of $\mathrm{U}(V)$ (which correspond to Kuga–Sato / fiber-power cohomology $H^p(S, R^q\pi_*\mathbb{Q})$ for $p > 0$). However, the Weil subspace $W_K = \bigwedge^6_K V$ is the **trivial representation of $\mathrm{SU}(3,3)$** (twisted only by $\det_K$ on $\mathrm{U}(3,3)$), living in **$p = 0$** ($H^0(S, \mathbb{V}_{\mathrm{triv}})$)! Theta lifts into $H^0(S, \mathbb{C})$ only produce constant functions (the fundamental class $[S]$), NOT algebraic cycles in the fiber $A_t$.
2. **Base Degree-Range Obstruction in [BMM16]:**
   Even for base cohomology of $\mathrm{Sh}(\mathrm{U}(p,q))$, Bergeron–Millson–Moeglin ([BMM16], `1306.1515`) proves special-cycle generation only away from the middle degree (for $\mathrm{U}(n,1)$, outside $]n/3, 2n/3[$; for general $\mathrm{U}(p,q)$, for degrees strictly below $\min(p,q)$ or restricted ranges), and [GT25] (`2507.13299`) is specifically for signature $(n+1, 1)$ (ball quotients), NOT signature $(3,3)$.
3. **What Kudla–Millson / BMM *Can* Contribute:**
   While Kudla–Millson cannot construct $W_K(A_t)$ directly, **special cycles $Z(T) \subset \mathrm{Sh}(\mathrm{U}(3,3))$** provide the exact geometric loci where the fiber $A_t$ splits (e.g., $A_t \sim A_4 \times A_2$ on $\mathrm{Sh}(\mathrm{U}(2,2)\times\mathrm{U}(1,1))$), and modularity of special cycles controls intersection numbers of curve families (like our $G_{33}$ Hurwitz spaces) with special divisors inside $\mathrm{Sh}(\mathrm{U}(3,3))$.

#### 2. Can $\mathrm{Sh}(\mathrm{U}(2,2)\times \mathrm{U}(1,1)) \hookrightarrow \mathrm{Sh}(\mathrm{U}(3,3))$ and Hecke Correspondences Spread Weil Classes?
**HONEST VERDICT: NO — TWO HARD OBSTRUCTIONS BLOCK SPREADING FROM DECOMPOSABLE LOCI.**

For any discriminant $d = -c$ ($c > 0$), $\mathrm{Sh}(\mathrm{U}(3,3))_d$ contains the 5-dimensional special sub-Shimura variety
$$\iota: \mathrm{Sh}(\mathrm{U}(2,2)_{+1} \times \mathrm{U}(1,1)_{-c}) \hookrightarrow \mathrm{Sh}(\mathrm{U}(3,3))_{-c} \qquad (\text{codimension } 9 - 5 = 4),$$
whose fibers are decomposable sixfolds $A_t = A_4 \times A_2$. By Markman ([Mar25a], `2502.03415`) on $A_4$ and Lefschetz $(1,1)$ on $A_2$, $W_K(A_4 \times A_2) = W_K(A_4) \otimes_K W_K(A_2)$ **is unconditionally algebraic** on every fiber over $\mathrm{Im}(\iota)$.

However, this **cannot** be spread to a general fiber of $\mathrm{Sh}(\mathrm{U}(3,3))_{-c}$ by either deformation or Hecke correspondences:
1. **Deformation Obstruction (cf. van Geemen [vG21], `2108.02087`):**
   Although $W_K(A_t)$ remains a $(3,3)$ Hodge class throughout $\mathrm{Sh}(\mathrm{U}(3,3))_{-c}$, the algebraic 3-cycle realizing $W_K(A_4) \otimes W_K(A_2)$ on the product $A_4 \times A_2$ is generically obstructed from deforming off the codimension-4 locus $\mathrm{Im}(\iota)$ (the variational Hodge conjecture is open in this setting).
2. **Hecke Orbit Obstruction:**
   Every Hecke correspondence $T_g$ ($g \in \mathrm{GU}(V)(\mathbb{A}_f)$) relates fibers $A_t$ and $A_{t'}$ that are **$K$-linearly isogenous**. Therefore:
   - $T_g$ preserves both the Hermitian discriminant $d \in \mathbb{Q}^\times / N(K^\times)$ **and** the Mumford–Tate group / decomposability of $A_t$.
   - The full Hecke orbit $\bigcup_g T_g(\mathrm{Im}(\iota))$ is a **countable union of codimension-4 subvarieties** parameterizing exclusively decomposable sixfolds $A_t \sim A_4 \times A_2$.
   - Although analytically dense in $\mathrm{Sh}(\mathrm{U}(3,3))_{-c}$ (just like CM points), a countable union of proper subvarieties misses every very general simple fiber (where $\mathrm{MT}(A_t) = \mathrm{GU}(3,3)$), and **Baire category / Hilbert-scheme specialization fails** because the isogeny degrees along an infinite Hecke orbit are unbounded, so the degrees of the translated cycles blow up.

**Key Takeaway (Direction of Schoen Compensation):**
- **Going UP from $(2,2)\times(1,1) \hookrightarrow (3,3)$ FAILS** (codimension-4 special locus cannot deform or spread via Hecke).
- **Going DOWN from $(4,4)_{\text{split}} \supset (3,3)_d \times (1,1)_d$ SUCCEEDS UNCONDITIONALLY** (Schoen compensation: proving algebraicity on a *single* split 16-dimensional Shimura variety $\mathrm{Sh}(\mathrm{U}(4,4))_{+1}$ immediately proves algebraicity on $\mathrm{Sh}(\mathrm{U}(3,3))_d$ for **every** discriminant $d$!).

---

## (c) Concrete Next-Round Computational Tests for Slot 1

Slot 1 should run the following 4 self-contained computational checks (in Python/GAP/Magma) to decide between the **$G_{33}$ ($r=14/15$, direct $\ge 2$D fibers)** route and the **$G_{34}$ ($r=20$, split $(4,4)$ + Schoen compensation)** route:

### Test 1: Exact $G_{33}$ ($r=14, 15$) Conjugacy-Class & Hermitian Discriminant Audit
- **Input:** Explicit 5×5 matrix generators of $G_{33}$ over $\mathbb{Q}(\sqrt{-3})$ (preserving the standard Hermitian form $H_5$).
- **Compute:**
  1. Enumerate all conjugacy classes of $G_{33}$ with $(\mathrm{rk}(g - I_5), \det(g), \mathrm{age}(g; V_5)) \in \{(3, -1, 3/2), (2, +1, 1)\}$.
  2. For each class $C$, find an explicit generating tuple $(s_1, \dots, s_{13}, g_{14})$ (for $r=14$) or $(s_1, \dots, s_{14}, g_{15})$ (for $r=15$) with $\prod g_i = I_5$ and $\langle g_1, \dots, g_r \rangle = G_{33}$.
  3. Compute the exact Hermitian Gram matrix of the $V_5$-isotypic homology lattice $H_1(\widetilde{C}_s, \mathbb{Z})[V_5]$ (using the Reidemeister–Schreier / Fox calculus or braid-monodromy intersection pairing on the $r$-punctured sphere) and evaluate $\det(H) \bmod N(\mathbb{Q}(\sqrt{-3})^\times)$.
- **Pass/Fail Criterion:** Identify which $(r, C)$ tuples yield **non-split $d = -2$** (vs. split $d = -1$) AND verify period map differential rank $= 9$ (full dominance onto $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), d)$ with 2D or 3D fibers).

### Test 2: $G_{33}$ Stabilizer Subgroup Lattice & Minimal Curve Genus $g(C_s)$
- **Input:** The subgroup lattice of $G_{33} \cong C_2 \times \mathrm{PSU}_4(2)$.
- **Compute:**
  1. For all subgroups $H \subset G_{33}$ of index $\le 120$, compute $\dim_{\mathbb{C}} V_5^H$. Confirm $H = G(3,3,4)$ (index $80$, order $648$) is the minimal-index subgroup with $\dim_{\mathbb{C}} V_5^H = 1$ (checking explicitly that the index-54 subgroup $2^4 : A_5$ has $\dim V_5^H = 0$).
  2. For each passing tuple from Test 1, compute the exact cycle type of $g_{14}$ (or $g_{15}$) on $G_{33}/H$ (80 cosets) and the exact genus $g(C_s)$ and $g(D_s)$ of the double cover $C_s \to D_s$ ($D_s = \widetilde{C}_s / (\{\pm I_5\} \times H)$).
- **Pass/Fail Criterion:** Confirm $P_s \subset \mathrm{Prym}(C_s / D_s)$ has multiplicity 1 and record exact $(g(C_s), g(D_s))$.

### Test 3: Independent Verification of the $G_{34}$ ($r=20$) Monodromy & Dominance Claim ([Sev-H2])
- **Input:** Explicit 6×6 matrix generators of $G_{34}$ over $\mathbb{Q}(\sqrt{-3})$ (126 order-2 reflections).
- **Compute:**
  1. Construct an explicit generating tuple $(s_1, \dots, s_{20})$ of 20 order-2 reflections in $G_{34}$ with $\prod_{i=1}^{20} s_i = I_6$ and $\langle s_1, \dots, s_{20} \rangle = G_{34}$.
  2. Verify the period map differential $\mathrm{d}\Phi: T_s \mathcal{H}_{20} \to T_{\Phi(s)} \mathrm{Sh}(\mathrm{U}(4,4))$ has **full rank 16** (either numerically at a smooth point or via a maximal degeneration / nilpotent orbit as outlined in [Sev-H2]).
  3. Check the **cyclic-quotient transfer condition** (Brauer induction on $\mathbb{Q}$-characters of $G_{34}$): verify whether $V_6$ is a $\mathbb{Q}$-linear combination of characters induced from cyclic subgroups of $G_{34}$ whose intermediate curves have known algebraic Weil/Hodge classes (testing the exact mechanism claimed in [Sev-H2] without relying on its proof).
- **Pass/Fail Criterion:** If rank $= 16$ and the transfer lattice condition passes, then combined with the unconditional Schoen compensation ($A_6 \times B_2 \in \mathrm{Sh}(\mathrm{U}(4,4))_{+1}$), this resolves **every** discriminant $d$ for $K = \mathbb{Q}(\sqrt{-3})$ in one stroke.

### Test 4: Relative-Square / 2D-Fiber Cycle Test on $G_{33}$ ($r=14$)
- **Input:** A dominant 2D-fiber tuple from Test 1 ($G_{33}, r=14$, $d=-2$).
- **Compute:** Over a general fiber $F_t \subset \mathcal{H}_{14}$ ($\dim F_t = 2$) of the period map $\Phi: \mathcal{H}_{14} \to \mathcal{M}_3(K, -2)$, test whether the Abel–Jacobi / Prym correspondence $\mathcal{C}|_{F_t} \to A_t$ (now a **3-fold** total space $\mathcal{C}|_{F_t}$ mapping to the 6-fold $A_t$!) sweeps out a nontrivial 3-cycle in $H_6(A_t, \mathbb{Q})$ with nonzero projection onto $W_K(A_t)$ (computing the infinitesimal variation of Hodge structure / normal function of the 2-parameter family of curves $C_s \subset A_t$ for $s \in F_t$).
- **Pass/Fail Criterion:** A nonzero projection onto $W_K(A_t)$ would give a **direct, purely geometric 3-cycle** on generic non-split $A_t$ ($d=-2$) — completely independent of Brauer/Milne transfer theorems!
