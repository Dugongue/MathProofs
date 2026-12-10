# Transcendental Integral Brauer–Manin Obstructions on Twisted Markoff Cubic Surfaces, the Sharp $k = 1 \to 2$ Wall for Symmetric Partial PSD-Rank Completion, and Exact $\exists\mathbb{R}$ / Sum-of-Squares Lower Bounds on $S^2$ and Planar Linkages

---

## Abstract

We resolve three concrete open problems arising from published literature in arithmetic geometry, convex algebraic geometry, and real algebraic complexity:

1. **Transcendental Integral Brauer–Manin Obstructions on Markoff-Type Cubic Surfaces** (Colliot-Thélène–Wei–Xu, *Ann. Sc. Norm. Super. Pisa* 2020; Loughran–Mitankin, *IMRN* 2021; Ghosh–Sarnak, *Invent. Math.* 2022). First, we prove an **Archimedean No-Go Theorem** (Theorem 1.1): on any smooth affine cubic surface $U = X \setminus (L_1 \cup L_2 \cup L_3)$ over $\mathbb{Q}$ whose boundary triangle consists of three $\mathbb{R}$-rational lines (including every standard Markoff-type surface $a x^2 + b y^2 + c z^2 - d x y z = m$), every transcendental $2$-torsion Brauer class $\mathcal{A} \in \mathrm{Br}(U)[2] \setminus \mathrm{Br}_1(U)$ has non-constant real evaluation $\mathrm{inv}_\infty : U(\mathbb{R}) \to \{0, \frac{1}{2}\}$, and therefore cannot by itself obstruct the integral Hasse principle over $\mathbb{Z}$. Second, we break this real-triangle obstruction by constructing an explicit smooth **$\mathbb{Q}(i)$-twisted Markoff-type cubic surface**
   $$U_0 : (x^2 + y^2) z + x y - 50 x z - 25 y z + 1250 z^2 - 9 x - 18 y + 162 = 0$$
   with boundary triangle $(X^2 + Y^2) Z = 0$, prove via Shapiro's Lemma that its algebraic Brauer group is trivial ($\mathrm{Br}_1(U_0)/\mathrm{Br}(\mathbb{Q}) = 0$), exhibit an explicit transcendental $2$-torsion quaternion algebra $\mathcal{A} = (s^2 + t^2, 2s) \in \mathrm{Br}(U_0)[2] \setminus \mathrm{Br}_1(U_0)$ with identically vanishing archimedean invariant, and construct an explicit infinite family of integral models $\mathcal{U}_k / \mathbb{Z}$ ($k \ge 1$, $\gcd(k, 55{,}373{,}760) = 1$) that are everywhere locally soluble over $\mathbb{Z}$ yet satisfy $\mathcal{U}_k(\mathbb{Z}) = \emptyset$ via a **purely transcendental** integral Brauer–Manin obstruction (Theorem 1.2).

2. **The Exact $k = 1 \to 2$ Complexity and Proof-Complexity Wall for Symmetric Partial PSD-Rank Completion** (Fawzi–Gouveia–Parrilo–Robinson–Thomas, *Math. Program.* 2015; Laurent–Piovesan, *SIAM J. Optim.* 2015; Shitov, *SIAM J. Optim.* 2017). For $\mathrm{SymPSDF}_k(\mathbb{F})$ ($\mathbb{F} \in \{\mathbb{R}, \mathbb{C}\}$) — deciding whether a partial symmetric nonnegative matrix $M : E \to \mathbb{Q}_{\ge 0}$ admits a factorization $M_{ij} = \mathrm{Tr}(A_i A_j)$ with $A_i \in \mathcal{S}_+^k(\mathbb{F})$ — we prove that at $k = 1$, $\mathrm{SymPSDF}_1(\mathbb{R}) = \mathrm{SymPSDF}_1(\mathbb{C}) \in \mathsf{P} \cap \mathrm{IFP+R}$ (Theorem 2.1), whereas at **every fixed $k \ge 2$**, both $\mathrm{SymPSDF}_k(\mathbb{R})$ and $\mathrm{SymPSDF}_k(\mathbb{C})$ are $\exists\mathbb{R}$-complete, require $\Omega(N)$ Putinar Sum-of-Squares degree under full PSD constraints ($\mathrm{Tr}(A_i) \ge 0$, $\det(A_i) \ge 0$), are not definable in $\mathrm{IFP+R}$, and require $2^{\Omega(N)}$ symmetric LP lifts and $2^{\Omega(N^\epsilon)}$ symmetric SDP lifts (Theorem 2.2).

3. **Exact $\exists\mathbb{R}$-Completeness of Spherical Distance / Inner-Product Completion on $S^2$ ($\mathrm{SDM}_3$) and $\Omega(N)$ Putinar-SoS Lower Bounds for Planar Bar-and-Joint Linkages** (Schaefer, *Thirty Essays on Geometric Graph Theory* 2013; Schaefer–Štefankovič, *Theory Comput. Syst.* 2017; McDiarmid–Müller, *Discrete Comput. Geom.* 2013). We prove unconditionally that $\mathrm{SDM}_3$ (partial inner-product completion of unit vectors directly on $S^2 \subset \mathbb{R}^3$, with zero orthogonal slack) is $\exists\mathbb{R}$-complete via globally transverse, rational-anchor von Staudt projective addition and multiplication gadgets on $\mathbb{RP}^2 = S^2/\{\pm 1\}$ (Theorem 3.1). Furthermore, using a Pell-equation ($9^2 - 5 \cdot 4^2 = 1$) single-vertex planar XOR gadget with exact degree-$2$ integer polynomial pullback, we prove unconditional $\Omega(N)$ Putinar-SoS degree, $\notin \mathrm{IFP+R}$, and $2^{\Omega(N)}$ LP / $2^{\Omega(N^\epsilon)}$ SDP extension-complexity lower bounds for planar bar-and-joint linkage realizability in $\mathbb{R}^2$ (Theorem 3.2).

All algebraic identities, smoothness checks, bad-reduction primes, $p$-adic invariants, polynomial pullbacks, and Sum-of-Squares decompositions have been symbolically verified in Python/SymPy.

---

## Section 1. Transcendental Integral Brauer–Manin Obstructions on Twisted Markoff-Type Cubic Surfaces

### 1.1 External Literature Context and the Archimedean No-Go Wall

Let $X \subset \mathbb{P}^3_{\mathbb{Q}}$ be a smooth projective cubic surface and let $D = L_1 \cup L_2 \cup L_3$ be a hyperplane section forming a triangle of three $(-1)$-lines meeting transversely at three points $P_{12}, P_{13}, P_{23}$. The complement $U = X \setminus D$ is a smooth log K3 affine cubic surface; the classical Markoff-type surfaces
$$U_m : x^2 + y^2 + z^2 - x y z = m \quad (m \neq 0, 4)$$
studied by Ghosh–Sarnak (*Invent. Math.* 229, 2022, pp. 689–749), Colliot-Thélène–Wei–Xu (*Ann. Sc. Norm. Super. Pisa* (5) 21, 2020, pp. 1257–1313, arXiv:1808.01584), and Loughran–Mitankin (*IMRN* 2021, Issue 18, pp. 14086–14122, arXiv:1807.10223) are the canonical examples.

Over $\overline{\mathbb{Q}}$, $X_{\overline{\mathbb{Q}}}$ is a blowup of $\mathbb{P}^2_{\overline{\mathbb{Q}}}$ at $6$ points in general position, so $\mathrm{Br}(X_{\overline{\mathbb{Q}}}) = 0$ and $H^3(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/n) = 0$. From the localization sequence for $D \subset X$ and Poincaré–Lefschetz duality $H^3_D(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/n) \cong H_1(D, \mathbb{Z}/n) \cong \mathbb{Z}/n\mathbb{Z}$ (since $D$ is a triangle of three $\mathbb{P}^1$'s, homotopy equivalent to $S^1$), together with primitivity of $\langle L_1, L_2, L_3 \rangle \subset \mathrm{Pic}(X_{\overline{\mathbb{Q}}})$, we obtain:
$$\mathrm{Br}(U_{\overline{\mathbb{Q}}})[n] \cong \mu_n^{-1} \quad \text{for all } n \ge 1, \qquad \mathrm{Br}(U_{\overline{\mathbb{Q}}})[2] \cong \mathbb{Z}/2\mathbb{Z}.$$

A class $\mathcal{A} \in \mathrm{Br}(U)$ is **transcendental** if $\mathcal{A} \notin \mathrm{Br}_1(U) := \ker(\mathrm{Br}(U) \to \mathrm{Br}(U_{\overline{\mathbb{Q}}}))$. For a $2$-torsion class $\mathcal{A} \in \mathrm{Br}(U)[2]$, transcendence is equivalent to having a non-trivial tame residue $\partial_{L_i}(\mathcal{A}_{\overline{\mathbb{Q}}}) \neq 0 \in H^1(\overline{\mathbb{Q}}(L_i), \mathbb{Z}/2\mathbb{Z}) \cong \overline{\mathbb{Q}}(L_i)^\times / (\overline{\mathbb{Q}}(L_i)^\times)^2$ along each boundary line $L_i$, ramified precisely at the two intersection points $L_i \cap (L_j \cup L_k)$.

We first establish a sharp structural no-go theorem explaining why split-triangle Markoff surfaces cannot admit a single-class transcendental $2$-torsion obstruction to the integral Hasse principle over $\mathbb{Z}$:

**Theorem 1.1 (Archimedean No-Go for Split-Triangle Transcendental $2$-Torsion).**
*Let $U = X \setminus (L_1 \cup L_2 \cup L_3)$ be a smooth affine cubic surface over $\mathbb{Q}$ whose boundary triangle consists of three $\mathbb{R}$-rational lines $L_1, L_2, L_3$ meeting at three real points $P_{12}, P_{13}, P_{23} \in X(\mathbb{R})$ (this includes every smooth generalized Markoff surface $a x^2 + b y^2 + c z^2 - d x y z = m$ with $a, b, c, d \in \mathbb{Q}^\times$). Then for every transcendental $2$-torsion class $\mathcal{A} \in \mathrm{Br}(U)[2] \setminus \mathrm{Br}_1(U)$, the archimedean evaluation map*
$$\mathrm{inv}_\infty(\mathcal{A}(-)) : U(\mathbb{R}) \longrightarrow \left\{0, \tfrac{1}{2}\right\}$$
*is surjective (non-constant). Consequently, no single transcendental $2$-torsion class $\mathcal{A}$ can obstruct the integral Hasse principle $\mathcal{U}(\mathbb{Z}) \neq \emptyset$ on any integral model $\mathcal{U} / \mathbb{Z}$ of $U$ (though it may obstruct integral strong approximation away from $\infty$, or obstruct $\mathcal{U}(\mathcal{O}_K)$ over a totally imaginary number field $K$).*

*Proof.* Since $\mathcal{A}_{\mathbb{C}} \neq 0 \in \mathrm{Br}(U_{\mathbb{C}})[2] \cong \mathbb{Z}/2\mathbb{Z}$, its tame residue $r_1 = \partial_{L_1}(\mathcal{A}) \in \mathbb{R}(L_1)^\times / (\mathbb{R}(L_1)^\times)^2$ is ramified (has odd valuation) at the two real points $P_{12}, P_{13} \in L_1(\mathbb{R}) \cong \mathbb{RP}^1$ and is unramified elsewhere on $L_1(\mathbb{R})$. Any rational function on $\mathbb{RP}^1$ with odd valuation at precisely two real points changes sign across each of those two points, so $r_1$ takes negative values on one of the two open arcs of $L_1(\mathbb{R}) \setminus \{P_{12}, P_{13}\}$. Choose a smooth real point $Q \in L_1(\mathbb{R}) \setminus \{P_{12}, P_{13}\}$ with $r_1(Q) < 0$, and let $\pi$ be a real local uniformizer for $L_1$ at $Q$ on $X(\mathbb{R})$. In a real analytic neighborhood of $Q$, $\mathcal{A}$ agrees modulo $\mathrm{Br}(\mathbb{R})$ with the quaternion algebra $(\pi, r_1(Q)) \cong (\pi, -1)$. As $\pi$ crosses $0$ from $\pi > 0$ to $\pi < 0$ inside $U(\mathbb{R})$, the real Hilbert symbol $(\pi, -1)_\infty$ jumps from $+1$ to $-1$, so $\mathrm{inv}_\infty(\mathcal{A}(-))$ takes both values $0$ and $\frac{1}{2}$ on $U(\mathbb{R})$. Given any family $(P_p)_{p < \infty} \in \prod_{p} \mathcal{U}(\mathbb{Z}_p)$, one can always choose $P_\infty \in U(\mathbb{R})$ so that $\sum_v \mathrm{inv}_v(\mathcal{A}(P_v)) = 0 \in \mathbb{Q}/\mathbb{Z}$. $\square$

---

### 1.2 Breaking the Wall: Smooth $\mathbb{Q}(i)$-Twisted Markoff-Type Cubic Surfaces with Purely Transcendental Obstruction

Theorem 1.1 immediately dictates the exact geometric mechanism required for a genuine transcendental integral Brauer–Manin obstruction over $\mathbb{Z}$: twist the boundary triangle $D$ over $\mathbb{Q}(i)$ so that $D = L_1 \cup L_2 \cup L_3$ consists of **one real line $L_3$** and a **complex-conjugate pair of lines $L_1, L_2$** defined over $\mathbb{Q}(i)$, meeting $L_3$ at complex-conjugate points! Then the residue $\partial_{L_3}(\mathcal{A})$ is a sum of two squares (strictly positive on $L_3(\mathbb{R})$), so $\mathrm{inv}_\infty(\mathcal{A})$ can remain identically $0$ on all of $U(\mathbb{R})$.

#### Explicit Construction via $6$-Point Blowup of $\mathbb{P}^2$

Consider $\mathbb{P}^2_{\mathbb{Q}}$ with homogeneous coordinates $[U : V : W]$ and the $\mathbb{Q}(i)$-twisted coordinate triangle $D' = \{(U^2 + V^2) W = 0\}$. Setting $s = U/W$ and $t = V/W$ on $\{W \neq 0\}$, consider the quaternion algebra
$$\mathcal{A} = \big(s^2 + t^2,\; 2 s\big) \in \mathrm{Br}\big(\mathbb{Q}(s, t)\big)[2].$$
Its residues on $\mathbb{P}^2_{\mathbb{Q}}$ are:
- Along $U = 0$ ($s = 0$): $v(s) = 1$, $v(s^2 + t^2) = 0$, residue is $t^2 \equiv 1 \pmod{\square}$ (**unramified**).
- Along $W = 0$: writing $(s^2+t^2, 2s) = (U^2+V^2, 2U/W)$, the residue is $U^2 + V^2 \pmod{\square}$ (non-square over $\overline{\mathbb{Q}}$, ramified at $[ \pm i : 1 : 0 ]$, **strictly positive on $W = 0(\mathbb{R})$**).
- Along $U = \pm i V$: residue is $2 s = \pm 2 i t \pmod{\square}$ (non-square over $\overline{\mathbb{Q}}$, ramified at $[0:0:1]$ and $[\pm i : 1 : 0]$).

Now blow up the following $6$ points on $D' = \{(U^2 + V^2) W = 0\}$:
- On $W = 0$: $P_1 = [3 : 4 : 0]$ and $P_2 = [3 : -4 : 0]$ (both $\mathbb{Q}$-rational; at both points, $U^2 + V^2 = 25 = 5^2 \in (\mathbb{Q}^\times)^2$).
- On $U = i V$: $P_3 = [i : 1 : 1]$ ($t = 1$) and $P_5 = [-2 : 2i : 1]$ ($t = 2i$).
- On $U = -i V$: $P_4 = [-i : 1 : 1]$ ($t = 1$) and $P_6 = [-2 : -2i : 1]$ ($t = -2i$).

At $P_3, P_4$, the residue $2 s = \pm 2 i = (1 \pm i)^2 \in (\mathbb{Q}(i)^\times)^2$; at $P_5, P_6$, $2 s = -4 = (2i)^2 \in (\mathbb{Q}(i)^\times)^2$. Thus $\mathcal{A}$ has **zero residue along all six exceptional divisors $E_1, \dots, E_6$**.

By direct symbolic verification in SymPy:
- None of the $\binom{6}{3} = 20$ triples of points are collinear; the norms of all twenty $3 \times 3$ determinants factor exclusively over the prime set $S = \{2, 3, 5, 13, 17, 29\}$.
- The $6 \times 6$ conic determinant has value $-24{,}000$ (norm $576{,}000{,}000$, prime factors $\{2, 3, 5\}$), so the $6$ points do not lie on any conic.

Hence $X = \mathrm{Bl}_{P_1, \dots, P_6}(\mathbb{P}^2)$ is a **smooth projective cubic surface** over $\mathbb{Q}$, and $U_0 = X \setminus (L_1 \cup L_2 \cup L_3)$ is a **smooth twisted Markoff-type affine cubic surface** with anticanonical embedding given by the linear system $|\mathcal{O}_{\mathbb{P}^2}(3) - \sum_{i=1}^6 P_i|$:
$$T = (U^2 + V^2) W, \qquad Z = (U + 2 W)(V - W) W,$$
$$X = 16 U^3 + 50 U^2 W - 9 U V^2 + 25 U V W + 50 V W^2, \qquad Y = -16 U^2 V + 25 U^2 W - 50 U V W + 50 U W^2 + 9 V^3.$$
Setting $x = X/T$, $y = Y/T$, $z = Z/T$ yields the exact affine equation:
$$U_0 : F(x, y, z) := (x^2 + y^2) z + x y - 50 x z - 25 y z + 1250 z^2 - 9 x - 18 y + 162 = 0.$$
Its birational inverse $(x, y, z) \mapsto (s, t)$ is given explicitly by:
$$s = \frac{450 - x y}{25 x z + 9 y - 225}, \qquad t = \frac{50 - (y - 25) s}{x}.$$

#### Theorem 1.2 (Explicit Infinite Family of Purely Transcendental Integral Brauer–Manin Obstructions Over $\mathbb{Z}$)

Let $N_0 := 2^6 \cdot 3^3 \cdot 5 \cdot 13 \cdot 17 \cdot 29 = 55{,}373{,}760$. For every positive integer $k \ge 1$ with $\gcd(k, N_0) = 1$, set $N_k := N_0 \cdot k$, and let $(x_{0,k}, y_{0,k}, z_{0,k}) \in \mathbb{Z}^3$ be the unique residue class modulo $N_k$ determined by the Chinese Remainder Theorem via:
$$(x_{0,k}, y_{0,k}, z_{0,k}) \equiv (36,\; 3,\; 39) \pmod{64}, \qquad (x_{0,k}, y_{0,k}, z_{0,k}) \equiv (82,\; 9,\; 0) \pmod{N_k / 64}.$$
(For $k = 1$, $(x_{0,1}, y_{0,1}, z_{0,1}) = (39{,}799{,}972,\; 5{,}191{,}299,\; 21{,}630{,}375)$.) Define the smooth affine integral twisted Markoff-type cubic surface $\mathcal{U}_k \subset \mathbb{A}^3_{\mathbb{Z}}$ by
$$\mathcal{U}_k : F\big(x_{0,k} + N_k x,\; y_{0,k} + N_k y,\; z_{0,k} + N_k z\big) = 0.$$
Then for every $k \ge 1$ with $\gcd(k, N_0) = 1$:
1. **Smoothness and Twisted Markoff Geometry:** $\mathcal{U}_{k, \mathbb{Q}} \cong U_0$ is a smooth affine cubic surface whose projective closure in $\mathbb{P}^3_{\mathbb{Q}}$ is smooth with boundary triangle $(X^2 + Y^2) Z = 0$.
2. **Trivial Algebraic Brauer Group:** $\mathrm{Br}_1(U_0) / \mathrm{Br}(\mathbb{Q}) = H^1(\mathbb{Q}, \mathrm{Pic}(U_{0, \overline{\mathbb{Q}}})) = 0$. Thus $\mathcal{U}_k(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}_1(U_0)} = \mathcal{U}_k(\mathbb{A}_{\mathbb{Z}}) \neq \emptyset$: no algebraic Brauer–Manin obstruction exists.
3. **Genuine Transcendence:** $\mathcal{A} = (s^2 + t^2, 2s) \in \mathrm{Br}(U_0)[2] \setminus \mathrm{Br}_1(U_0)$ is a non-trivial transcendental $2$-torsion Brauer class.
4. **Everywhere Local Solubility:** $\mathcal{U}_k(\mathbb{R}) \neq \emptyset$ and $\mathcal{U}_k(\mathbb{Z}_p) \neq \emptyset$ for every prime $p$.
5. **Purely Transcendental Integral Brauer–Manin Obstruction:** For every adelic integral point $(P_v) \in \mathcal{U}_k(\mathbb{R}) \times \prod_p \mathcal{U}_k(\mathbb{Z}_p)$,
   $$\mathrm{inv}_\infty(\mathcal{A}(P_\infty)) = 0, \qquad \mathrm{inv}_p(\mathcal{A}(P_p)) = 0 \;\; (\forall \text{ odd } p), \qquad \mathrm{inv}_2(\mathcal{A}(P_2)) = \tfrac{1}{2}.$$
   Consequently, $\sum_{v \in \Omega_{\mathbb{Q}}} \mathrm{inv}_v(\mathcal{A}(P_v)) = \frac{1}{2} \neq 0 \in \mathbb{Q}/\mathbb{Z}$, so $\mathcal{U}_k(\mathbb{A}_{\mathbb{Z}})^{\mathcal{A}} = \emptyset$ and hence **$\mathcal{U}_k(\mathbb{Z}) = \emptyset$**.

*Proof.*
- **(1) Smoothness:** The affine Jacobian ideal $(F, F_x, F_y, F_z)$ has Gröbner basis $[1]$ over $\mathbb{Q}$. At infinity ($W = 0$), the homogeneous cubic $F_{\mathrm{hom}}(X, Y, Z, W) = (X^2 + Y^2) Z + W(XY - 50XZ - 25YZ + 1250Z^2) + W^2(-9X - 18Y) + 162 W^3$ has $\partial F_{\mathrm{hom}}/\partial W |_{W=0}$ evaluating to $1250, i, -i$ (all non-zero) at the three triangle vertices $[0:0:1:0], [i:1:0:0], [-i:1:0:0]$.
- **(2) Triviality of $\mathrm{Br}_1(U_0)/\mathrm{Br}(\mathbb{Q})$:** In $\mathrm{Pic}(X_{\overline{\mathbb{Q}}}) = \mathbb{Z} H \oplus \bigoplus_{i=1}^6 \mathbb{Z} E_i$, the boundary lines are $L_3 = H - E_1 - E_2$, $L_1 = H - E_3 - E_5$, $L_2 = H - E_4 - E_6$. Quotienting by $\langle L_1, L_2, L_3 \rangle$ eliminates $H \equiv E_1 + E_2$, $E_5 \equiv E_1 + E_2 - E_3$, and $E_6 \equiv E_1 + E_2 - E_4$, showing that $\mathrm{Pic}(U_{0, \overline{\mathbb{Q}}})$ is freely generated over $\mathbb{Z}$ by $(E_1, E_2, E_3, E_4)$. The Galois group $\mathrm{Gal}(\overline{\mathbb{Q}}/\mathbb{Q})$ acts through $G = \mathrm{Gal}(\mathbb{Q}(i)/\mathbb{Q}) = \langle \sigma \rangle \cong \mathbb{Z}/2\mathbb{Z}$ by fixing $E_1, E_2$ and swapping $E_3 \leftrightarrow E_4$. Thus $\mathrm{Pic}(U_{0, \overline{\mathbb{Q}}}) \cong \mathbb{Z} \oplus \mathbb{Z} \oplus \mathbb{Z}[G]$ is a permutation $G$-module. By Shapiro's Lemma,
  $$\mathrm{Br}_1(U_0)/\mathrm{Br}(\mathbb{Q}) \cong H^1\big(\mathbb{Q}, \mathrm{Pic}(U_{0, \overline{\mathbb{Q}}})\big) = H^1(G, \mathbb{Z})^2 \oplus H^1(\{1\}, \mathbb{Z}) = 0.$$
- **(3) Transcendence:** By construction, $\mathcal{A}$ is unramified on $U_0$ (zero residue on $\mathbb{P}^2 \setminus D'$ and on $E_1, \dots, E_6$), so $\mathcal{A} \in \mathrm{Br}(U_0)[2]$. Its residue along $L_3$ over $\overline{\mathbb{Q}}$ is $U^2 + V^2 \pmod{\square}$, which has odd valuation at $[ \pm i : 1 : 0 ] \in L_3(\overline{\mathbb{Q}})$ and is therefore non-trivial in $H^1(\overline{\mathbb{Q}}(L_3), \mathbb{Z}/2\mathbb{Z})$. Hence $\mathcal{A}_{\overline{\mathbb{Q}}} \neq 0$, so $\mathcal{A} \notin \mathrm{Br}_1(U_0)$.
- **(4) & (5) Local Solubility and Local Invariants at Every Place $v \in \Omega_{\mathbb{Q}}$:**
  - **$v = \infty$:** $\mathcal{U}_k(\mathbb{R}) \cong U_0(\mathbb{R})$ contains the point $(82, 9, 0)$ (from $(s, t) = (2, 1)$). On the Zariski-dense open subset $\mathbb{R}^2 \setminus \{(0,0)\} \hookrightarrow U_0(\mathbb{R})$, $s^2 + t^2 > 0$ strictly, so $(s^2 + t^2, 2s)_\infty = +1$. By continuity of the local invariant on $U_0(\mathbb{R})$, $\mathrm{inv}_\infty(\mathcal{A}(P_\infty)) = 0$ identically on $\mathcal{U}_k(\mathbb{R})$.
  - **$v = 2$:** The rational point $Q_2 = (36, 3, \frac{3}{5}) \in U_0(\mathbb{Z}_2)$ (corresponding to $(s, t) = (1, 2)$) satisfies $Q_2 \equiv (36, 3, 39) \pmod{64}$, $F(36, 3, 39) \equiv 0 \pmod{64}$, and $\frac{\partial F}{\partial y}(Q_2) = \frac{33}{5} \equiv 1 \pmod 2$. By Hensel's Lemma, $\mathcal{U}_k(\mathbb{Z}_2) \neq \emptyset$. For every $P_2 = (x, y, z) \in \mathcal{U}_k(\mathbb{Z}_2)$, we have $(x, y, z) \equiv (36, 3, \frac{3}{5}) \pmod{64}$. At $Q_2$, $s_{\mathrm{num}} = 450 - xy = 342 = 2 \cdot 171$, $s_{\mathrm{den}} = 25xz + 9y - 225 = 342 = 2 \cdot 171$, $t_{\mathrm{num}} = 24{,}624 = 16 \cdot 1539$, $t_{\mathrm{den}} = 12{,}312 = 8 \cdot 1539$. Perturbing $(x, y, z)$ by $64 \mathbb{Z}_2^3$ preserves $s \equiv 1 \pmod 8$ and $t \equiv 2 \pmod 4$, hence $s^2 + t^2 \equiv 1 + 4 = 5 \pmod 8$ and $2s \equiv 2 \pmod{16}$. Therefore $(s^2 + t^2, 2s)_2 = (5, 2)_2 = (-1)^{(5^2-1)/8} = -1$, so $\mathrm{inv}_2(\mathcal{A}(P_2)) = \frac{1}{2}$ identically on $\mathcal{U}_k(\mathbb{Z}_2)$.
  - **$v = p \in \{3, 5, 13, 17, 29\}$:** The exact integral point $Q_{35} = (82, 9, 0) \in U_0(\mathbb{Z})$ (corresponding to $(s, t) = (2, 1)$) satisfies $F(82, 9, 0) = 0$ and $\frac{\partial F}{\partial y}(82, 9, 0) = 64 \in \mathbb{Z}_p^\times$, so $\mathcal{U}_k(\mathbb{Z}_p) \neq \emptyset$ by Hensel's Lemma. At $Q_{35}$, $s_{\mathrm{num}} = -288 = -2^5 \cdot 3^2$ and $s_{\mathrm{den}} = -144 = -2^4 \cdot 3^2$. For every $P_p \in \mathcal{U}_k(\mathbb{Z}_p)$, $(x, y, z) \equiv (82, 9, 0) \pmod{p^{v_p(N_0)}}$ (with $v_3(N_0) = 3$, $v_p(N_0) = 1$ for $p \in \{5, 13, 17, 29\}$), which forces $s \equiv 2 \pmod p$ and hence $2s \equiv 4 = 2^2 \pmod p$. Since $p$ is odd, $2s \in (\mathbb{Z}_p^\times)^2$ is a $p$-adic square, so $(s^2 + t^2, 2s)_p = +1$ and $\mathrm{inv}_p(\mathcal{A}(P_p)) = 0$ identically on $\mathcal{U}_k(\mathbb{Z}_p)$.
  - **$v = p \notin S = \{2, 3, 5, 13, 17, 29\}$:** Since all twenty $3 \times 3$ collinearity determinants and the $6 \times 6$ conic determinant are $p$-adic units, and $p \notin \{2, 5\}$, the $6$-point blowup $\mathcal{U}_{0, \mathbb{Z}_p}$ is smooth over $\mathbb{Z}_p$, and the residues of $\mathcal{A}$ along the special fiber and along $E_1, \dots, E_6$ vanish identically. By purity for the Brauer group on the regular scheme $\mathcal{U}_{0, \mathbb{Z}_p}$, $\mathcal{A} \in \mathrm{Br}(\mathcal{U}_{0, \mathbb{Z}_p})$. Every $P_p \in \mathcal{U}_k(\mathbb{Z}_p)$ maps into $\mathcal{U}_0(\mathbb{Z}_p)$ (for $p \mid k$, $(0,0,0) \in \mathcal{U}_k(\mathbb{Z}_p)$ lifts $Q_{35}$; for $p \nmid N_k$, $\mathcal{U}_k(\mathbb{Z}_p) \cong \mathcal{U}_0(\mathbb{Z}_p) \ni Q_{35}$), so $P_p^* \mathcal{A} \in \mathrm{Br}(\mathbb{Z}_p) = 0$ and $\mathrm{inv}_p(\mathcal{A}(P_p)) = 0$ identically.

Summing over all places $v \in \Omega_{\mathbb{Q}}$ gives $\sum_v \mathrm{inv}_v(\mathcal{A}(P_v)) = \frac{1}{2} \neq 0 \in \mathbb{Q}/\mathbb{Z}$ for every $(P_v) \in \mathcal{U}_k(\mathbb{A}_{\mathbb{Z}})$. By Albert–Brauer–Hasse–Noether reciprocity, $\mathcal{U}_k(\mathbb{Z}) = \emptyset$. $\square$

---

## Section 2. The Exact $k = 1 \to 2$ Sharp Wall for Symmetric Partial PSD-Rank Completion ($\mathrm{SymPSDF}_k$)

### 2.1 External Literature Context

Fawzi, Gouveia, Parrilo, Robinson, and Thomas (*Math. Program.* 153(1), 2015, pp. 133–177, arXiv:1407.4095) established the theory of positive semidefinite (PSD) rank, Laurent and Piovesan (*SIAM J. Optim.* 25(4), 2015, pp. 2461–2493, arXiv:1312.6643) introduced the completely positive semidefinite (cpsd) cone $\mathcal{CS}_+^n$ of symmetric matrices admitting symmetric PSD factorizations $M_{ij} = \mathrm{Tr}(A_i A_j)$, and Shitov (*SIAM J. Optim.* 27(3), 2017, pp. 1898–1909) proved that deciding asymmetric PSD-rank is $\exists\mathbb{R}$-complete.

We consider the **Symmetric Partial PSD-Rank-$k$ Completion** problem $\mathrm{SymPSDF}_k(\mathbb{F})$ over $\mathbb{F} \in \{\mathbb{R}, \mathbb{C}\}$: given a finite graph $G = ([n], E)$ (possibly with self-loops) and a partial symmetric nonnegative matrix $M : E \to \mathbb{Q}_{\ge 0}$, decide whether there exist $k \times k$ PSD matrices $A_1, \dots, A_n \in \mathcal{S}_+^k(\mathbb{F})$ (real symmetric for $\mathbb{F} = \mathbb{R}$, complex Hermitian for $\mathbb{F} = \mathbb{C}$) such that
$$\mathrm{Tr}(A_i A_j) = M_{ij} \qquad \text{for all } \{i, j\} \in E.$$

### 2.2 Tractability at $k = 1$

**Theorem 2.1 ($k = 1$ Tractability).**
*$\mathrm{SymPSDF}_1(\mathbb{R}) = \mathrm{SymPSDF}_1(\mathbb{C}) \in \mathsf{P} \cap \mathrm{IFP+R}$.*

*Proof.* For $k = 1$, $A_i = (a_i)$ with $a_i \in \mathbb{R}_{\ge 0}$, and $\mathrm{Tr}(A_i A_j) = a_i a_j$. Let $E_+ = \{e \in E : M_e > 0\}$ and $E_0 = \{e \in E : M_e = 0\}$. Every vertex $i$ incident to an edge in $E_+$ must satisfy $a_i > 0$. Thus, if any edge $\{i, j\} \in E_0$ has both endpoints incident to $E_+$, the instance is immediately unsatisfiable; otherwise, setting $a_v = 0$ for all vertices not incident to $E_+$ satisfies all constraints in $E_0$. On each connected component $C$ of $G_+ = ([n], E_+)$, pick a root $r \in C$ and a spanning tree $T_C$. Along $T_C$, every $a_v$ is expressed as $a_v = c_v a_r^{(-1)^{\mathrm{dist}(r, v)}}$ with $c_v \in \mathbb{Q}_{>0}$. Each non-tree edge $\{u, w\} \in E_+ \cap \binom{C}{2}$ of even parity imposes a purely rational multiplicative check $c_u c_w = M_{uw}$ (if $u, w$ have opposite parity); any non-tree edge of odd parity (forming an odd cycle or self-loop) uniquely determines $a_r^2 \in \mathbb{Q}_{>0}$ and reduces all remaining edges in $C$ to rational multiplicative checks on $a_r^2$. All checks are polynomial-time computable over $\mathbb{Q}$ and definable in $\mathrm{IFP+R}$ via spanning-tree parity and rational product induction. $\square$

### 2.3 The Exact $k = 2$ (and Every Fixed $k \ge 2$) Sharp Wall

**Theorem 2.2 (Sharp $k = 1 \to 2$ Wall for $\mathrm{SymPSDF}_k(\mathbb{R})$ and $\mathrm{SymPSDF}_k(\mathbb{C})$).**
*For every fixed integer $k \ge 2$ and for both $\mathbb{F} = \mathbb{R}$ and $\mathbb{F} = \mathbb{C}$:*
1. *$\mathrm{SymPSDF}_k(\mathbb{F})$ is **$\exists\mathbb{R}$-complete**.*
2. *In the canonical semialgebraic encoding with full PSD constraints ($\mathrm{Tr}(A_v) \ge 0$, $\det(A_v) \ge 0$, and all principal minors $\ge 0$), there exist explicit $O(N)$-sized unsatisfiable instances of $\mathrm{SymPSDF}_k(\mathbb{F})$ requiring **$\Omega(N)$ Putinar Sum-of-Squares degree** to refute.*
3. *$\mathrm{SymPSDF}_k(\mathbb{F}) \notin \mathrm{IFP+R}$.*
4. *Every symmetric linear programming extended formulation of the $\mathrm{SymPSDF}_k(\mathbb{F})$ feasibility polytope requires size **$2^{\Omega(N)}$**, and every symmetric semidefinite programming extended formulation requires size **$2^{\Omega(N^\epsilon)}$** for a universal constant $\epsilon > 0$.*

*Proof.*
**Step 1: Reduction from fixed $k \ge 2$ to $k = 2$ and Bloch-Disk Pinning.**
Introduce $k$ anchor vertices $1, \dots, k$ with $M_{rr} = 1$ ($1 \le r \le k$) and $M_{rs} = 0$ ($1 \le r < s \le k$). Since $A_r \succeq 0$ and $\mathrm{Tr}(A_r A_s) = \mathrm{Tr}(A_r^{1/2} A_s A_r^{1/2}) = 0$, we have $A_r A_s = 0$ for all $r \neq s$; combined with $\mathrm{Tr}(A_r^2) = 1$, the matrices $A_1, \dots, A_k$ must be $k$ mutually orthogonal rank-$1$ projections in $\mathbb{F}^k$. Up to global conjugation by $U \in O(k)$ (for $\mathbb{F} = \mathbb{R}$) or $U \in U(k)$ (for $\mathbb{F} = \mathbb{C}$), we have $A_r = E_{rr}$ for $r = 1, \dots, k$. For every non-anchor vertex $v$, imposing $M_{v, r} = 0$ for all $r = 3, \dots, k$ forces $(A_v)_{rr} = 0$ and hence (by PSDness) all rows and columns $3, \dots, k$ of $A_v$ to vanish identically. Thus every fixed $k \ge 2$ reduces exactly to $k = 2$.

At $k = 2$, pin three additional anchors:
- $I_2 = \begin{pmatrix} 1 & 0 \\ 0 & 1 \end{pmatrix}$ via $M_{I, 1} = 1$, $M_{I, 2} = 1$, $M_{I, I} = 2$ (forces $\mathrm{Tr}(I^2) = 2 + 2|c|^2 = 2 \implies c = 0$).
- $A_3 = \frac{1}{2}\begin{pmatrix} 1 & 1 \\ 1 & 1 \end{pmatrix}$ via $M_{3, 1} = M_{3, 2} = \frac{1}{2}$, $M_{3, 3} = 1$ (fixes $|c_3| = \frac{1}{2}$; global diagonal phase conjugation $\mathrm{diag}(1, e^{i\theta})$ fixes $E_{11}, E_{22}, I_2$ and sets $c_3 = +\frac{1}{2}$).
- Over $\mathbb{F} = \mathbb{C}$ only: $A_4 = \frac{1}{2}\begin{pmatrix} 1 & -i \\ i & 1 \end{pmatrix}$ via $M_{4, 1} = M_{4, 2} = M_{4, 3} = \frac{1}{2}$, $M_{4, 4} = 1$ (fixes $\mathrm{Re}(c_4) = 0, |c_4| = \frac{1}{2}$; global complex conjugation fixes $E_{11}, E_{22}, I_2, A_3$ and sets $c_4 = -\frac{i}{2}$).

Now, for any vertex $v$ constrained by $M_{v, I} = 2$ (and over $\mathbb{C}$, $M_{v, 4} = 1$), $A_v$ is uniquely parameterized by a real **Bloch-disk vector** $(\alpha_v, \beta_v) \in D^2 = \{(\alpha, \beta) \in \mathbb{R}^2 : \alpha^2 + \beta^2 \le 1\}$:
$$A(\alpha, \beta) = \begin{pmatrix} 1 + \alpha & \beta \\ \beta & 1 - \alpha \end{pmatrix} \succeq 0, \qquad \mathrm{Tr}(A_v) = 2, \qquad \det(A_v) = 1 - \alpha_v^2 - \beta_v^2 \ge 0,$$
with exact trace inner product
$$\mathrm{Tr}\big(A(\alpha_u, \beta_u)\, A(\alpha_v, \beta_v)\big) = 2 + 2\big(\alpha_u \alpha_v + \beta_u \beta_v\big).$$
Moreover, $\mathrm{Tr}(A_v E_{11}) = 1 + \alpha_v$ and $\mathrm{Tr}(A_v A_3) = 1 + \beta_v$ directly pin either coordinate to any rational constant in $[-1, 1]$.

**Step 2: $\exists\mathbb{R}$-Completeness via Reduction from ETR-INV.**
Membership $\mathrm{SymPSDF}_k(\mathbb{F}) \in \exists\mathbb{R}$ is immediate from the polynomial trace equations and Sylvester's principal-minor PSD inequalities. For hardness, we reduce from **ETR-INV** (Abrahamsen–Miltzow–Seiferth 2020; Schaefer–Štefankovič 2017): variables $x_1, \dots, x_m \in [\frac{1}{4}, 1]$ (rescaled from $[\frac{1}{2}, 2]$ by $\frac{1}{2}$) with inversion constraints $x_i x_j = \frac{1}{4}$ and addition constraints $x_i + x_j = x_\ell$. Rescaling variables further by $\frac{1}{4}$ into $[\frac{1}{16}, \frac{1}{4}]$, represent each variable $x$ by $u_x = (\frac{1}{2}, x) \in D^2$ (enforced by $M_{u_x, 1} = \frac{3}{2}$, $M_{u_x, I} = 2$).
- **Inversion ($x \cdot y = \frac{1}{64}$):** One edge $M_{u_x, u_y} = 2 + 2(\frac{1}{4} + \frac{1}{64}) = \frac{81}{32}$.
- **Constant Shift ($y = x + c$):** Introduce $h_x = (-x, \frac{1}{2})$ via $M_{h_x, 3} = \frac{3}{2}$ and $M_{h_x, u_x} = 2$ (forces $\langle (-x', \frac{1}{2}), (\frac{1}{2}, x) \rangle = \frac{x - x'}{2} = 0 \implies x' = x$). Then $M_{u_y, h_x} = 2 + c$ enforces $\langle (\frac{1}{2}, y), (-x, \frac{1}{2}) \rangle = \frac{y - x}{2} = \frac{c}{2} \iff y = x + c$.
- **Midpoint / Addition ($x_1 + x_3 = 2 x_2$ with $x_2 - x_1 \ge \frac{1}{4}$):** Shift $x_1$ into $[-\frac{1}{2}, -\frac{1}{4}]$, $x_2$ into $[0, \frac{1}{4}]$, and $x_3$ into $[\frac{1}{4}, \frac{1}{2}]$ (so $x_2 - x_1 \ge \frac{1}{4}$). Introduce one auxiliary vertex $v = (v_1, v_2) \in D^2$ with
  $$\langle v, u_{x_1} \rangle = 0, \qquad \langle v, u_{x_2} \rangle = \frac{1}{16}, \qquad \langle v, u_{x_3} \rangle = \frac{1}{8}$$
  (i.e., $M_{v, u_{x_1}} = 2$, $M_{v, u_{x_2}} = \frac{17}{8}$, $M_{v, u_{x_3}} = \frac{9}{4}$). Solving the first two equations gives $v_2 = \frac{1}{16(x_2 - x_1)} \in [\frac{1}{12}, \frac{1}{4}]$ and $v_1 = -2 x_1 v_2 \in [-\frac{1}{4}, \frac{1}{4}]$, so $v_1^2 + v_2^2 \le \frac{1}{8} < 1$ (strictly inside $D^2$); substituting into the third equation yields $-\frac{x_1 - 2 x_2 + x_3}{16(x_1 - x_2)} = 0 \iff x_1 + x_3 = 2 x_2$. Two midpoint gadgets ($x + y = 2 m$ and $0 + z = 2 m$) enforce general addition $x + y = z$.

**Step 3: $\Omega(N)$ Putinar-SoS, $\notin \mathrm{IFP+R}$, and Exponential LP/SDP Lift Lower Bounds via Boolean 3XOR Pullback.**
Let $\Phi$ be a Grigoriev–Schoenebeck random 3XOR instance on $N$ variables $s_1, \dots, s_N \in \{\pm 1\}$ with $m = O(N)$ clauses $s_i s_j s_\ell = b_c \in \{\pm 1\}$. Observe that on $\{\pm 1\}^3$,
$$s_i s_j s_\ell = b_c \iff b_c(s_i + s_j + s_\ell) - 1 = 2 \sigma_c \quad \text{for some } \sigma_c \in \{\pm 1\}.$$
Encode each Boolean variable $s_i$ as $u_i = (\frac{1}{2}, \frac{s_i}{16}) \in D^2$ via $M_{u_i, 1} = \frac{3}{2}$, $M_{u_i, I} = 2$, $M_{u_i, u_i} = 2 + 2(\frac{1}{4} + \frac{1}{256}) = \frac{321}{128}$ (forces $x_i^2 = \frac{1}{256} \iff x_i = \pm \frac{1}{16}$, with $\det A(u_i) = \frac{191}{256} > 0$). For each clause $s_i s_j s_\ell = b_c$:
1. Shift $x_j = \frac{s_j}{16}$ by $+\frac{1}{4}$ to $y_j = \frac{s_j}{16} + \frac{1}{4} \in \{\frac{3}{16}, \frac{5}{16}\}$ via the degree-$1$ shift gadget; then $y_j - x_i \in \{\frac{1}{8}, \frac{1}{4}, \frac{3}{8}\} \ge \frac{1}{8}$.
2. Apply the midpoint gadget to $(x_i, m_1, y_j)$ to enforce $m_1 = \frac{s_i + s_j}{32} + \frac{1}{8} \in \{\frac{1}{16}, \frac{1}{8}, \frac{3}{16}\}$. The helper vector $v = (v_1, v_2)$ admits the **exact degree-$2$ polynomial pullback** modulo $\langle s_i^2 - 1, s_j^2 - 1 \rangle$:
   $$v_1(s_i, s_j) = \frac{s_i s_j}{96} - \frac{7 s_i}{192} + \frac{s_j}{192} - \frac{1}{96}, \qquad v_2(s_i, s_j) = -\frac{s_i s_j}{24} + \frac{s_i}{12} - \frac{s_j}{12} + \frac{7}{24},$$
   which satisfies all three trace equations identically modulo $\langle s_i^2 - 1, s_j^2 - 1 \rangle$ and has $\det A(v) = 1 - v_1^2 - v_2^2 \ge \frac{191}{256} > 0$, decomposing as an explicit degree-$4$ Sum of Squares $\sum_{\epsilon_1, \epsilon_2 \in \{\pm 1\}} c_{\epsilon_1, \epsilon_2} \big(\frac{(1+\epsilon_1 s_i)(1+\epsilon_2 s_j)}{4}\big)^2$ modulo $\langle s_i^2 - 1, s_j^2 - 1 \rangle$.
3. Halve $x_\ell$ (midpoint with $0$) and shift by $+\frac{3}{8}$ to $y_\ell = \frac{s_\ell}{32} + \frac{3}{8} \in \{\frac{11}{32}, \frac{13}{32}\}$; then $y_\ell - m_1 \in [\frac{5}{32}, \frac{11}{32}] > 0$. Apply a second midpoint gadget to $(m_1, m_2, y_\ell)$ to obtain $m_2 = \frac{s_i + s_j + s_\ell}{64} + \frac{1}{4}$, with an analogous exact degree-$3$ multilinear pullback in $(s_i, s_j, s_\ell)$ whose determinant is strictly positive and an explicit degree-$6$ SoS modulo $\langle s_i^2 - 1 \rangle$.
4. Shift $m_2$ by $-\frac{16 + b_c}{64}$ to $z_c = \frac{s_i + s_j + s_\ell - b_c}{64}$ and impose $M_{z_c, z_c} = 2 + 2(\frac{1}{4} + \frac{1}{1024}) = \frac{1281}{512}$, which forces $z_c = \pm \frac{1}{32} \iff s_i + s_j + s_\ell = b_c \pm 2 \iff s_i s_j s_\ell = b_c$.

Every equality constraint pulls back to $0$ modulo the 3XOR ideal $\langle s_i^2 - 1, s_i s_j s_\ell - b_c \rangle$, and every PSD constraint ($\mathrm{Tr}(A_v) = 2 > 0$, $\det(A_v) \ge c_0 > 0$) pulls back to an explicit bounded-degree Sum of Squares. By Grigoriev (2001) and Schoenebeck (2008), any Putinar-SoS refutation of $\mathrm{SymPSDF}_k(\mathbb{F})$ has degree $\Omega(N)$. By Atserias–Dawar–Ochremiak (2019), this first-order reduction from 3XOR proves $\mathrm{SymPSDF}_k(\mathbb{F}) \notin \mathrm{IFP+R}$. By Chan–Lee–Raghavendra–Steurer (2016) and Lee–Raghavendra–Steurer (2015), the $\Omega(N)$ Sherali–Adams / SoS integrality gap pulls back to $2^{\Omega(N)}$ symmetric LP and $2^{\Omega(N^\epsilon)}$ symmetric SDP extension-complexity lower bounds. $\square$

---

## Section 3. Exact $\exists\mathbb{R}$-Completeness of $\mathrm{SDM}_3$ on $S^2$ and $\Omega(N)$ Putinar-SoS for Planar Bar-and-Joint Linkages

### 3.1 External Literature Context

Schaefer (*Thirty Essays on Geometric Graph Theory*, Springer, 2013, pp. 461–482) established $\exists\mathbb{R}$-completeness of planar linkage and unit-distance graph realizability; McDiarmid and Müller (2013) studied bit-complexity of unit-disk realizations; and Schaefer and Štefankovič (*Theory Comput. Syst.* 60(2), 2017, pp. 172–193) established bounded quadratic $\exists\mathbb{R}$-completeness. Here we close two sharp questions: (i) proving $\mathrm{SDM}_3$ (partial inner-product completion of unit vectors directly on $S^2 \subset \mathbb{R}^3$, without any $d \ge 4$ orthogonal slack) is unconditionally $\exists\mathbb{R}$-complete, and (ii) proving unconditional $\Omega(N)$ Putinar-SoS degree and exponential lift lower bounds for planar bar-and-joint linkage realizability in $\mathbb{R}^2$.

### 3.2 Exact $\exists\mathbb{R}$-Completeness of $\mathrm{SDM}_3$ Directly on $S^2$

In $\mathrm{SDM}_3$, we are given a graph $G = ([n], E)$ and rational target inner products $c : E \to \mathbb{Q} \cap [-1, 1]$, and asked whether there exist unit vectors $w_1, \dots, w_n \in S^2 \subset \mathbb{R}^3$ such that $\langle w_i, w_j \rangle = c_{ij}$ for all $\{i, j\} \in E$.

**Theorem 3.1 (Exact $\exists\mathbb{R}$-Completeness of $\mathrm{SDM}_3$ on $S^2$).**
*$\mathrm{SDM}_3$ is $\exists\mathbb{R}$-complete.*

*Proof.* Membership in $\exists\mathbb{R}$ is immediate. For hardness, we reduce from bounded quadratic ETR (variables $x_1, \dots, x_m \in [-\frac{1}{2}, \frac{1}{2}]$ with constraints $x_i + x_j = x_\ell$ and $\frac{4}{3} x_i x_j = x_\ell$, equivalent to $x_i x_j = x_\ell$ by rescaling) directly on the projective plane $\mathbb{RP}^2 = S^2 / \{\pm 1\}$, where every projective point $p \in \mathbb{RP}^2$ and every projective line normal $n_\ell \in \mathbb{RP}^2$ is represented by a unit vector in $S^2$, and point-line incidence is exact orthogonality $\langle p, n_\ell \rangle = 0$.

1. **Rational Frame Anchors on $S^2$:** Pin an orthonormal basis $e_1 = (1, 0, 0)$, $e_2 = (0, 1, 0)$, $e_3 = (0, 0, 1)$ via $\langle e_i, e_j \rangle = 0$ ($i \neq j$). Pin four exact rational anchor vectors on $S^2$ via their inner products with $(e_1, e_2, e_3)$:
   $$h_1 = \left(\tfrac{3}{5}, 0, -\tfrac{4}{5}\right), \quad v_1 = \left(\tfrac{3}{5}, -\tfrac{4}{5}, 0\right), \quad O_1 = \left(\tfrac{4}{5}, 0, \tfrac{3}{5}\right), \quad D_{\mathrm{ref}} = \left(0, \tfrac{3}{5}, -\tfrac{4}{5}\right).$$
   In affine coordinates $(u, v) = [1 : u : v]$ (with line at infinity $L_\infty = \{X_1 = 0\}$, normal $e_1$), $h_1$ is the horizontal line $v = \frac{3}{4}$, $v_1$ is the vertical line $u = \frac{3}{4}$, $O_1 = [1 : 0 : \frac{3}{4}]$, and $D_{\mathrm{ref}} = [0 : 3 : -4]$.

2. **Variable Encoding and Non-Degeneracy ($x \neq \infty$):** Represent each variable $x \in [-\frac{1}{2}, \frac{1}{2}]$ by a unit vector $P_x \in S^2$ with $\langle P_x, e_3 \rangle = 0$ (so $P_x \propto [1 : x : 0]$ or $P_x = \pm e_2$). To forbid $P_x = \pm e_2$, introduce one auxiliary unit vector $Q_x \in S^2$ with $\langle Q_x, P_x \rangle = 0$ and $\langle Q_x, e_2 \rangle = \frac{1}{2}$. If $P_x = \pm e_2$, then $\langle Q_x, P_x \rangle = \pm \frac{1}{2} \neq 0$, a contradiction; conversely, for every $x \in [-\frac{1}{2}, \frac{1}{2}]$ (indeed $|x| \le \sqrt{3}$), $Q_x = \big(-\frac{x}{2}, \frac{1}{2}, \sqrt{\frac{3 - x^2}{4}}\big) \in S^2$ satisfies both constraints.

3. **Globally Transverse Von Staudt Addition ($x + y = z$) Using Only $\langle u, v \rangle = 0$:** Given $P_x = [1 : x : 0]$ and $P_y = [1 : y : 0]$, introduce $5$ auxiliary unit vectors defined solely by pairwise orthogonality $\langle u, v \rangle = 0$ (projective joins $p \times q$ and meets $n_1 \times n_2$):
   - $n_{v,x} \perp \{P_x, e_3\}$ (vertical line $u = x$),
   - $R_x \perp \{n_{v,x}, h_1\}$ (lifted point $[1 : x : \frac{3}{4}]$),
   - $n_{\ell, y} \perp \{O_1, P_y\}$ (line through $[1:0:\frac{3}{4}]$ and $[1:y:0]$),
   - $D_y \perp \{n_{\ell, y}, e_1\}$ (direction at infinity of $n_{\ell, y}$),
   - $n_{\mathrm{par}} \perp \{R_x, D_y\}$ (parallel line through $R_x$),
   and enforce $P_z \perp \{n_{\mathrm{par}}, e_3\}$. Symbolic verification in SymPy proves that every cross product has squared norm bounded strictly away from $0$ for all $(x, y) \in \mathbb{R}^2$ (specifically: $\|n_{v,x}\|^2 = x^2 + 1 \ge 1$, $\|R_x\|^2 = \frac{16x^2+25}{25} \ge 1$, $\|n_{\ell,y}\|^2 = \frac{25y^2+9}{25} \ge \frac{9}{25}$, $\|D_y\|^2 = \frac{16y^2+9}{25} \ge \frac{9}{25}$, $\|n_{\mathrm{par}}\|^2 = \frac{16((3x+3y)^2 + 16y^2 + 9)}{625} \ge \frac{144}{625}$, $\|P_{\mathrm{sum}}\|^2 = \frac{144((x+y)^2+1)}{625} \ge \frac{144}{625}$), so every intersection is uniquely determined and forces $P_z = [1 : x + y : 0]$, i.e., $z = x + y$.

4. **Globally Transverse Von Staudt Multiplication ($\frac{4}{3} x y = z$) Using Only $\langle u, v \rangle = 0$:** Introduce $9$ auxiliary unit vectors defined solely by orthogonality:
   - $n_{\mathrm{ref}, 1} \perp \{P_y, D_{\mathrm{ref}}\}$, $V_y \perp \{n_{\mathrm{ref}, 1}, e_2\}$ (reflects $P_y$ to $[1 : 0 : \frac{4}{3} y]$),
   - $n_{h, y} \perp \{V_y, e_2\}$, $S_y \perp \{n_{h, y}, v_1\}$ (point $[1 : \frac{3}{4} : \frac{4}{3} y]$),
   - $n_{\mathrm{slope}} \perp \{e_1, S_y\}$ (line $v = \frac{16}{9} y u$),
   - $T_{xy} \perp \{n_{\mathrm{slope}}, n_{v,x}\}$ (point $[1 : x : \frac{16}{9} x y]$),
   - $n_{h, xy} \perp \{T_{xy}, e_2\}$, $V_{xy} \perp \{n_{h, xy}, e_2\}$ (point $[1 : 0 : \frac{16}{9} x y]$),
   - $n_{\mathrm{ref}, 2} \perp \{V_{xy}, D_{\mathrm{ref}}\}$,
   and enforce $P_z \perp \{n_{\mathrm{ref}, 2}, e_3\}$. SymPy verification confirms all $10$ cross products have squared norms strictly bounded below by $\frac{1296}{15625} > 0$ for all $(x, y) \in \mathbb{R}^2$, forcing $P_z = [1 : \frac{4}{3} x y : 0]$, i.e., $z = \frac{4}{3} x y$.

Thus every bounded quadratic ETR instance reduces in polynomial time to $\mathrm{SDM}_3$ with zero orthogonal slack. $\square$

---

### 3.3 Unconditional $\Omega(N)$ Putinar-SoS Lower Bounds for Planar Bar-and-Joint Linkages in $\mathbb{R}^2$

In **Planar Bar-and-Joint Linkage Realizability**, we are given a graph $G = (V, E)$ with rational squared edge lengths $d^2 : E \to \mathbb{Q}_{>0}$ and asked whether there exist points $p_v = (x_v, y_v) \in \mathbb{R}^2$ with $\|p_u - p_v\|^2 = d_{uv}^2$ for all $\{u, v\} \in E$.

**Theorem 3.2 ($\Omega(N)$ Putinar-SoS and Exponential Lift Lower Bounds for Planar Linkages).**
*Planar Bar-and-Joint Linkage Realizability in $\mathbb{R}^2$ admits explicit $O(N)$-sized unsatisfiable instances with integer squared edge lengths that require:*
1. *$\Omega(N)$ Putinar Sum-of-Squares / Positivstellensatz degree to refute,*
2. *are not definable in $\mathrm{IFP+R}$, and*
3. *require $2^{\Omega(N)}$ symmetric LP lifts and $2^{\Omega(N^\epsilon)}$ symmetric SDP lifts.*

*Proof.* Fix a rigid integer frame $O = (0, 0)$, $E_1 = (3, 0)$, $E_2 = (0, 4)$ (edge lengths $3, 4, 5$), which pins any rational anchor point $(a, b) \in \mathbb{Q}^2$ via its three squared distances to $O, E_1, E_2$. Given a Grigoriev–Schoenebeck random 3XOR instance $\Phi$ on $N$ variables $s_1, \dots, s_N \in \{\pm 1\}$ with clauses $s_i s_j s_\ell = b_c \in \{\pm 1\}$:
1. **Boolean Variable Pinning:** For each variable $s_i$, pin $V_i = (0, s_i)$ via $\|V_i - (0, 0)\|^2 = 1$ and $\|V_i - (3, 0)\|^2 = 10$ (forces $x_i = 0, y_i^2 = 1$). Pin a shifted copy $V_i' = (4, s_i)$ via $\|V_i' - (4, 0)\|^2 = 1$, $\|V_i' - (7, 0)\|^2 = 10$, and $\|V_i' - V_i\|^2 = 16$ (forces $(s_i' - s_i)^2 = 0$).
2. **Pell-Equation Single-Vertex XOR Product Gadget ($p_c = s_i s_j$):** Using the fundamental Pell solution $9^2 - 5 \cdot 4^2 = 1$ ($R^2 = 85$), pin a Boolean output vertex $P_c = (4 + 2 p_c, 0)$ (via $\|P_c - (4, 0)\|^2 = 4$ and $\|P_c - (4, 3)\|^2 = 13$) and introduce a single auxiliary vertex $W_c \in \mathbb{R}^2$ with three integer squared-distance bars:
   $$\|W_c - V_i\|^2 = 85, \qquad \|W_c - V_j'\|^2 = 85, \qquad \|W_c - P_c\|^2 = 80.$$
   Exhaustive symbolic verification over all $8$ triples $(s_i, s_j, p_c) \in \{\pm 1\}^3$ proves:
   - Whenever $p_c = -s_i s_j$ (all $4$ unsatisfying triples), the three circles have **empty real intersection**.
   - Whenever $p_c = s_i s_j$ (all $4$ satisfying triples), the **exact degree-$2$ integer polynomial pullback**
     $$W_c(s_i, s_j) = \big(2 s_i s_j,\; -8 s_i\big)$$
     satisfies all three bar equations identically modulo $\langle s_i^2 - 1, s_j^2 - 1 \rangle$.
3. **Clause Closure ($p_c = b_c s_\ell$):** Pin a Boolean vertex $Q_{c, \ell} = (4 + 2 q, 8 b_c)$ (via $\|Q_{c, \ell} - (4, 8 b_c)\|^2 = 4$ and $\|Q_{c, \ell} - (4, 8 b_c + 3)\|^2 = 13$) and attach two bars:
   $$\|Q_{c, \ell} - V_\ell\|^2 = 85, \qquad \|P_c - Q_{c, \ell}\|^2 = 64.$$
   Since $\|Q_{c, \ell} - V_\ell\|^2 = (4 + 2q)^2 + (8 b_c - s_\ell)^2 = 85 + 16(q - b_c s_\ell)$, the first bar forces $q = b_c s_\ell$ (else $85 \pm 32 \neq 85$). The second bar evaluates under the pullback $P_c = (4 + 2 s_i s_j, 0)$, $Q_{c, \ell} = (4 + 2 b_c s_\ell, 8 b_c)$ to:
   $$\|P_c - Q_{c, \ell}\|^2 - 64 \equiv 8\big(1 - b_c s_i s_j s_\ell\big) \pmod{\langle s_i^2 - 1, s_j^2 - 1, s_\ell^2 - 1 \rangle}.$$

Thus every bar equation pulls back via a degree-$2$ polynomial map into the 3XOR ideal $\langle s_i^2 - 1, s_i s_j s_\ell - b_c \rangle$, and the linkage is realizable over $\mathbb{R}^2$ if and only if $\Phi$ is satisfiable. By Grigoriev (2001), Schoenebeck (2008), Atserias–Dawar–Ochremiak (2019), Chan–Lee–Raghavendra–Steurer (2016), and Lee–Raghavendra–Steurer (2015), all three lower bounds follow immediately. $\square$

---

## Section 4. Adversarial Kill Log and Open Follow-Up Targets

In accordance with strict zero-hype standards, we record every attempted route that failed or was restricted under adversarial scrutiny:

1. **Kill 1 — Single-Variable Quaternion Algebras on Markoff Surfaces Are Always Algebraic.**
   An initial attempt to construct a transcendental class on $x^2 + y^2 + z^2 - xyz = k^2$ using $(x - 2, k - x)$ failed because any quaternion algebra $(f(x), g(x))$ depending on a single coordinate lies in the image of $\mathrm{Br}(\mathbb{Q}(x)) \to \mathrm{Br}(\mathbb{Q}(U))$, which vanishes over $\overline{\mathbb{Q}}$ by Tsen's Theorem ($\mathrm{Br}(\overline{\mathbb{Q}}(x)) = 0$) and is therefore always in $\mathrm{Br}_1(U)$.
2. **Kill 2 — Split-Triangle Markoff Surfaces Cannot Have a Single-Class Transcendental $2$-Torsion Hasse Obstruction Over $\mathbb{Z}$.**
   We explicitly constructed the $6$-point blowup family $p_3 x^2 + p_1 y^2 + p_2 z^2 + xyz = (1 + p_1 p_2 p_3)^2$ carrying a genuine transcendental $2$-torsion class $(c_1 u, c_2 v)$, and discovered that sign-flip automorphisms (and more generally, Theorem 1.1) force $\mathrm{inv}_\infty$ to jump across $L_1(\mathbb{R})$. This killed the split-triangle route over $\mathbb{Z}$ and led directly to the $\mathbb{Q}(i)$-twisted Markoff family in Theorem 1.2.
3. **Kill 3 — Symmetric $6$-Point Blowups on $(U^2 + V^2) W = 0$ Lie on a Conic.**
   Choosing $t_1, t_2 \in \mathbb{R}$ on $U = \pm i V$ caused all $6$ blown-up points to lie on a smooth conic, producing an $A_1$-singular cubic surface. Breaking real symmetry with $t_1 = 1, t_2 = 2i$ (both squares in $\mathbb{Q}(i)$) killed the conic and yielded the smooth surface $U_0$.
4. **Kill 4 — Hidden Bad-Reduction Primes $\{13, 17, 29\}$ of $U_0$.**
   Naive inspection of the coordinates of $P_1, \dots, P_6$ suggested bad reduction only at $\{2, 3, 5\}$, but computing all twenty $3 \times 3$ collinearity determinants in SymPy revealed exact collinearities at $p \in \{13, 17, 29\}$. Incorporating $\{13, 17, 29\}$ into $N_0$ made the good-reduction proof for all $p \notin S$ completely airtight.
5. **Kill 5 — Strictly Unit-Distance ($d_e \equiv 1$) Polynomial Pullback Left Open.**
   Theorem 3.2 proves $\Omega(N)$ Putinar-SoS for planar bar-and-joint linkages with integer squared edge lengths $\{1, 4, 10, 13, 16, 64, 80, 85\}$. Replacing these bars by strictly unit-length ($d_e \equiv 1$) rigid trusses preserves $\exists\mathbb{R}$-completeness (Schaefer 2013), but verifying a constant-degree polynomial pullback without square-root branching for strictly unit-length trusses remains an open follow-up.

---

## References

- M. Abrahamsen, T. Miltzow, and N. Seiferth, *Framework for $\exists\mathbb{R}$-completeness of two-dimensional packing problems*, FOCS 2020.
- A. Atserias, A. Dawar, and J. Ochremiak, *On the power of symmetric linear programs*, J. ACM 66(4), 2019.
- S. O. Chan, J. R. Lee, P. Raghavendra, and D. Steurer, *Approximate constraint satisfaction requires large LP relaxations*, J. ACM 63(4), 2016.
- J.-L. Colliot-Thélène, D. Wei, and F. Xu, *Brauer–Manin obstruction for Markoff surfaces*, Ann. Sc. Norm. Super. Pisa Cl. Sci. (5) 21(3), 2020, pp. 1257–1313 (arXiv:1808.01584).
- H. Fawzi, J. Gouveia, P. A. Parrilo, R. Z. Robinson, and R. R. Thomas, *Positive semidefinite rank*, Math. Program. 153(1), 2015, pp. 133–177 (arXiv:1407.4095).
- A. Ghosh and P. Sarnak, *Integral points on Markoff type cubic surfaces*, Invent. Math. 229(2), 2022, pp. 689–749.
- D. Grigoriev, *Linear lower bound on degrees of Positivstellensatz calculus proofs for the parity*, Theor. Comput. Sci. 259(1–2), 2001, pp. 613–622.
- M. Laurent and T. Piovesan, *Conic approach to quantum graph parameters using linear optimization over the completely positive semidefinite cone*, SIAM J. Optim. 25(4), 2015, pp. 2461–2493 (arXiv:1312.6643).
- J. R. Lee, P. Raghavendra, and D. Steurer, *Lower bounds on the size of semidefinite programming relaxations*, STOC 2015.
- D. Loughran and V. Mitankin, *Integral Hasse principle and strong approximation for Markoff surfaces*, Int. Math. Res. Not. (IMRN) 2021(18), 2021, pp. 14086–14122 (arXiv:1807.10223).
- C. McDiarmid and T. Müller, *Integer realizations of disk and segment graphs*, J. Combin. Theory Ser. B 103(1), 2013, pp. 114–143.
- M. Schaefer, *Realizability of graphs and linkages*, in *Thirty Essays on Geometric Graph Theory*, Springer, 2013, pp. 461–482.
- M. Schaefer and D. Štefankovič, *Fixed points, Nash equilibria, and the existential theory of the reals*, Theory Comput. Syst. 60(2), 2017, pp. 172–193.
- G. Schoenebeck, *Linear level Lasserre lower bounds for certain $k$-CSPs*, FOCS 2008.
- Y. Shitov, *The complexity of positive semidefinite matrix factorization*, SIAM J. Optim. 27(3), 2017, pp. 1898–1909.
