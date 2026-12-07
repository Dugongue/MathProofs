# Chapter 4: Arithmetic Intersection Theory, Faltings Heights, and Bogomolov–Yuan–Zhang Equidistribution for Manin $R$-Equivalence Varieties

This chapter develops three crossover theorems linking **Arakelov geometry** (Faltings heights, Néron–Tate canonical metrizations, Zhang's essential minimum, the Bogomolov conjecture of Ullmo and Zhang, and Szpiro–Ullmo–Zhang / Yuan equidistribution) with the arithmetic $R$-equivalence constructions of `EightManinClassTheorems/EightManinClassTheorems.md` and `UniversalManinREquivalence/UniversalRChains.md`.

Throughout, for a smooth projective variety $X/\mathbb Q$, a Hermitian line bundle $\overline{\mathcal L} = (\mathcal L, \|\cdot\|)$ on a projective flat integral model $\mathcal X \to \operatorname{Spec} \mathbb Z$ of $X$ denotes a line bundle $\mathcal L$ on $\mathcal X$ together with a smooth Hermitian metric $\|\cdot\|$ on $\mathcal L(\mathbb C)$ invariant under complex conjugation; its induced Arakelov height on $X(\overline{\mathbb Q})$ is denoted $h_{\overline{\mathcal L}}$. On an elliptic curve $E/\mathbb Q$, we write $\widehat{h}_E := \widehat{h}_{\mathcal O_E(O)} : E(\overline{\mathbb Q}) \to \mathbb R_{\ge 0}$ for the canonical Néron–Tate height associated to the symmetric divisor $(O)$ (equivalently, half the canonical height of the affine $x$-coordinate).

---

## Theorem 4.1 (Exact Chowla–Selberg Faltings Height of the Manin Anchor Curve and Vertex Variety, Quartic Height Growth of the Manin $R$-Orbit, and Real–Complex Anti-Equidistribution)

### Statement

Let $Y/\mathbb Q$, $a \in Y(\mathbb Q)$, the vertex abelian variety $B = E^{10} = B_0 \times E^2$, the anchor elliptic curve $E : y^2 = x^3 - 2$ with $P = (3, 5) \in E(\mathbb Q)$, and the closed embedding $i : E^2 \hookrightarrow Y$ over $\mathbb Q$ be as constructed in `EightManinClassTheorems/EightManinClassTheorems.md`, so that the Manin $R$-class $U_{\mathbb Q} = [a]_{R, Y(\mathbb Q)}$ satisfies
$$i^{-1}(U_{\mathbb Q}) = \{(mP, m^2 P) : m \in \mathbb Z\}.$$
Write $Q_m := i(mP, m^2 P) \in U_{\mathbb Q}$ for $m \in \mathbb Z$.

1. **(Exact stable Faltings heights of $E$ and $B = E^{10}$).** Let $h_F^{\mathrm{Fal}}$ denote the stable Faltings height normalized by the archimedean $L^2$-metric $\|\alpha\|_{\sigma, \mathrm{Fal}}^2 = \left(\frac{i}{2}\right)^g (-1)^{g(g-1)/2} \int_{A_\sigma(\mathbb C)} \alpha \wedge \overline{\alpha}$ on $\det H^0(A_\sigma, \Omega^1)$, and let $h_F^{\mathrm{Del}}(A) = h_F^{\mathrm{Fal}}(A) + \frac{g}{2}\log\pi$ denote Deligne's normalization (with $\frac{i}{2\pi}$ in place of $\frac{i}{2}$). Then
   $$h_F^{\mathrm{Del}}(E) = -\frac{1}{2}\log 3 + \frac{3}{2}\log(2\pi) - 3\log\Gamma\!\left(\frac{1}{3}\right) = -\frac{1}{2}\frac{L'(0, \chi_{-3})}{L(0, \chi_{-3})} - \frac{1}{4}\log 3,$$
   $$h_F^{\mathrm{Fal}}(E) = -\frac{1}{2}\log 3 + \frac{3}{2}\log 2 + \log\pi - 3\log\Gamma\!\left(\frac{1}{3}\right),$$
   where $\chi_{-3} = \left(\frac{-3}{\cdot}\right)$ is the primitive quadratic Dirichlet character of conductor $3$, and for the vertex abelian variety $B = E^{10}$,
   $$h_F^{\mathrm{Del}}(B) = 10\, h_F^{\mathrm{Del}}(E), \qquad h_F^{\mathrm{Fal}}(B) = 10\, h_F^{\mathrm{Fal}}(E).$$

2. **(Exact quartic Arakelov height law).** Let $\overline{\mathcal L} = (\mathcal L, \|\cdot\|)$ be any Hermitian line bundle on a projective flat integral model $\mathcal Y/\mathbb Z$ of $Y$ whose generic fibre $L = \mathcal L_{\mathbb Q}$ is ample on $Y$. Set $M := i^* L \in \operatorname{Pic}(E^2)$, $M^+ := M \otimes [-1]^* M$, $M^- := M \otimes ([-1]^* M)^{-1}$, and let $d_2 := \deg(\iota_2^* M) \ge 1$ where $\iota_2 : E \hookrightarrow E^2$, $y \mapsto (O, y)$. Then there exist real constants $c_4, c_3, c_2, c_1$ depending only on $M$ such that for all $m \in \mathbb Z$,
   $$h_{\overline{\mathcal L}}(Q_m) = c_4 m^4 + c_3 m^3 + c_2 m^2 + c_1 m + O(1),$$
   with strictly positive leading coefficient
   $$c_4 = d_2\,\widehat{h}_E(P) > 0.$$
   Whenever $M$ is symmetric ($M^- \cong \mathcal O_{E^2}$), one has $c_1 = 0$ and $c_2 = d_1\,\widehat{h}_E(P) > 0$, where $d_1 = \deg(\iota_1^* M)$ for $\iota_1(x) = (x, O)$.

3. **(Real equidistribution despite quartic height divergence).** The real locus $E^2(\mathbb R)$ is a compact connected $2$-dimensional real Lie group isomorphic to $(\mathbb R / \mathbb Z)^2$. Although $h_{\overline{\mathcal L}}(Q_m) \to +\infty$ quartically (and no infinite subsequence of $\{Q_m\}$ can satisfy the smallness hypothesis of Szpiro–Ullmo–Zhang or Yuan equidistribution), the empirical probability measures
   $$\mu_N := \frac{1}{N} \sum_{m=1}^N \delta_{Q_m} \quad \text{and} \quad \widetilde{\mu}_N := \frac{1}{2N+1} \sum_{m=-N}^N \delta_{Q_m}$$
   converge weakly as $N \to \infty$ on $Y(\mathbb C)$ to the pushforward $i_* \mu_{E^2(\mathbb R)}$ of the normalized Haar measure on $E^2(\mathbb R)$—a measure supported on the $2$-dimensional totally real torus $i(E^2(\mathbb R)) \subset i(E^2(\mathbb C))$, which is singular with respect to the $4$-dimensional complex canonical Haar measure $i_* \mu_{E^2(\mathbb C)}$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (introduction and Appendix: construction of $Y$, $a$, $B = E^{10}$, $E : y^2 = x^3 - 2$, $P = (3,5)$, and the square-orbit readout $i^{-1}(U_K) = \{(mP, m^2 P)\}$).
- Faltings (1983), *Endlichkeitssätze für abelsche Varietäten über Zahlkörpern*, Invent. Math. 73; Deligne (1985), *Preuve des conjectures de Tate et Shafarevitch*, Astérisque 127.
- Chowla–Selberg (1967), *On Epstein's zeta-function*, J. Reine Angew. Math. 227; Colmez (1993), *Périodes des variétés abéliennes à multiplication complexe*, Ann. of Math. 138; Silverman (1986), *Heights and Elliptic Curves*, in Cornell–Silverman, *Arithmetic Geometry*.
- Néron (1965) / Hindry–Silverman (2000), *Diophantine Geometry*, Ch. B (Néron–Tate canonical height decomposition).
- Weyl (1916), *Über die Gleichverteilung von Zahlen mod. Eins*, Math. Ann. 77.

### Proof

**Part 1.** The elliptic curve $E : y^2 = x^3 - 2$ has $j(E) = 0$ and carries the order-$3$ automorphism $(x, y) \mapsto (\zeta_3 x, y)$ over $K = \mathbb Q(\sqrt{-3})$, so $\operatorname{End}_{\overline{\mathbb Q}}(E) \cong \mathcal O_K = \mathbb Z[\zeta_3]$, the maximal order of discriminant $D = -3$ (class number $h_K = 1$, unit group order $w_K = 6$). Since $j(E) = 0 \in \mathbb Z$, $E$ has potential good reduction everywhere; let $L/\mathbb Q$ be a finite extension over which $E_L$ has everywhere good reduction, with Néron model $\mathcal E \to \operatorname{Spec} \mathcal O_L$ and Hodge bundle $\omega_{\mathcal E/\mathcal O_L} = e^* \Omega^1_{\mathcal E/\mathcal O_L}$.

Choose a global Weierstrass equation $Y^2 = X^3 + A X + B$ of $E_L$ over $L$ with invariant differential $\eta = \frac{dX}{2Y}$ and discriminant $\Delta = -16(4A^3 + 27B^2)$. At every finite place $v$ of $L$, a local minimal Weierstrass equation has unit discriminant $\Delta_v \in \mathcal O_{L,v}^\times$ (by good reduction) and minimal differential $\omega_v$ generating $\omega_{\mathcal E/\mathcal O_L, v}$. Writing $\eta = \lambda_v \omega_v$ with $\lambda_v \in L_v^\times$, the Weierstrass scaling $X = \lambda_v^{-2} X_v$, $Y = \lambda_v^{-3} Y_v$ gives $\Delta = \lambda_v^{-12} \Delta_v$, hence $\operatorname{ord}_v(\lambda_v) = -\frac{1}{12} \operatorname{ord}_v(\Delta)$ and $|\lambda_v|_v^{-1} = |\Delta|_v^{1/12}$. By the product formula on $L^\times$,
$$\log \#(\omega_{\mathcal E/\mathcal O_L} / \mathcal O_L \eta) = \sum_{v \nmid \infty} \log |\lambda_v|_v^{-1} = \frac{1}{12} \sum_{v \nmid \infty} \log |\Delta|_v = -\frac{1}{12} \sum_{\sigma : L \hookrightarrow \mathbb C} \log |\sigma(\Delta)|,$$
where the left-hand side is interpreted as the Arakelov degree of the fractional ideal $(\eta)$ in $\omega_{\mathcal E/\mathcal O_L}$.

For each archimedean embedding $\sigma : L \hookrightarrow \mathbb C$, let $E_\sigma(\mathbb C) \cong \mathbb C / (\mathbb Z \omega_1 + \mathbb Z \omega_2)$ with $\tau_\sigma = \omega_2/\omega_1 \in \mathbb H$ and $dz = \eta$. Because $\operatorname{End}_{\overline{\mathbb Q}}(E) = \mathbb Z[\zeta_3]$ has class number $1$, every $\tau_\sigma$ is $\mathrm{SL}_2(\mathbb Z)$-equivalent to $\rho = \frac{-1 + i\sqrt{3}}{2}$. From the classical Weierstrass uniformization $X = \wp(z)$, $2Y = \wp'(z)$, we have $\sigma(\Delta) = \omega_1^{-12} (2\pi)^{12} \eta_{\mathrm{Ded}}(\tau_\sigma)^{24}$ and $\|\eta\|_{\sigma, \mathrm{Fal}}^2 = \frac{i}{2}\int_{\mathbb C/\Lambda} dz \wedge d\overline{z} = |\omega_1|^2 \operatorname{Im}(\tau_\sigma)$. Consequently,
$$|\sigma(\Delta)| \cdot \|\eta\|_{\sigma, \mathrm{Fal}}^{12} = (2\pi)^{12} |\eta_{\mathrm{Ded}}(\tau_\sigma)|^{24} \operatorname{Im}(\tau_\sigma)^6 = (2\pi)^{12} \bigl(|\eta_{\mathrm{Ded}}(\rho)|^2 \operatorname{Im}(\rho)^{1/2}\bigr)^{12},$$
using the $\mathrm{SL}_2(\mathbb Z)$-invariance of $|\eta_{\mathrm{Ded}}(\tau)|^2 \operatorname{Im}(\tau)^{1/2}$. Substituting into the definition of $h_F^{\mathrm{Fal}}(E)$ yields
$$h_F^{\mathrm{Fal}}(E) = \frac{1}{[L:\mathbb Q]}\left(\log \#(\omega_{\mathcal E/\mathcal O_L}/\mathcal O_L \eta) - \sum_{\sigma : L \hookrightarrow \mathbb C} \log \|\eta\|_{\sigma, \mathrm{Fal}}\right) = -\log(2\pi) - \log\bigl(|\eta_{\mathrm{Ded}}(\rho)|^2 \operatorname{Im}(\rho)^{1/2}\bigr).$$

By the Chowla–Selberg formula for $K = \mathbb Q(\sqrt{-3})$ ($|D| = 3$, $h_K = 1$, $w_K = 6$, $\chi_{-3}(1) = 1$, $\chi_{-3}(2) = -1$),
$$|\eta_{\mathrm{Ded}}(\rho)|^2 \operatorname{Im}(\rho)^{1/2} = \bigl(4\pi \sqrt{3}\bigr)^{-1/2} \left(\frac{\Gamma(1/3)}{\Gamma(2/3)}\right)^{3/2}.$$
By Euler's reflection formula, $\Gamma(1/3)\Gamma(2/3) = \frac{\pi}{\sin(\pi/3)} = \frac{2\pi}{\sqrt{3}}$, so $\frac{\Gamma(1/3)}{\Gamma(2/3)} = \frac{\sqrt{3}}{2\pi}\Gamma(1/3)^2$, and hence
$$|\eta_{\mathrm{Ded}}(\rho)|^2 \operatorname{Im}(\rho)^{1/2} = \frac{1}{2 \cdot 3^{1/4} \sqrt{\pi}} \cdot \frac{3^{3/4}}{(2\pi)^{3/2}} \Gamma\!\left(\frac{1}{3}\right)^3 = \frac{\sqrt{3}}{4\sqrt{2}\,\pi^2}\Gamma\!\left(\frac{1}{3}\right)^3.$$
Taking $-\log$ and subtracting $\log(2\pi)$ gives
$$h_F^{\mathrm{Fal}}(E) = -\log(2\pi) - \frac{1}{2}\log 3 + \frac{5}{2}\log 2 + 2\log\pi - 3\log\Gamma\!\left(\frac{1}{3}\right) = -\frac{1}{2}\log 3 + \frac{3}{2}\log 2 + \log\pi - 3\log\Gamma\!\left(\frac{1}{3}\right).$$
Adding $\frac{1}{2}\log\pi$ gives Deligne's normalization:
$$h_F^{\mathrm{Del}}(E) = -\frac{1}{2}\log 3 + \frac{3}{2}\log(2\pi) - 3\log\Gamma\!\left(\frac{1}{3}\right).$$
To verify the $L$-value identity, recall that $L(s, \chi_{-3}) = 3^{-s}\bigl(\zeta(s, 1/3) - \zeta(s, 2/3)\bigr)$; differentiating at $s = 0$ and using $\zeta(0, x) = \frac{1}{2} - x$, $\zeta'(0, x) = \log\Gamma(x) - \frac{1}{2}\log(2\pi)$, and $L(0, \chi_{-3}) = \frac{1}{3}$ yields
$$\frac{L'(0, \chi_{-3})}{L(0, \chi_{-3})} = -\log 3 + 3\log\frac{\Gamma(1/3)}{\Gamma(2/3)} = \frac{1}{2}\log 3 - 3\log(2\pi) + 6\log\Gamma\!\left(\frac{1}{3}\right),$$
so $-\frac{1}{2}\frac{L'(0,\chi_{-3})}{L(0,\chi_{-3})} - \frac{1}{4}\log 3 = -\frac{1}{2}\log 3 + \frac{3}{2}\log(2\pi) - 3\log\Gamma(1/3) = h_F^{\mathrm{Del}}(E)$.

Finally, over $L$, the Néron model of $B_L = E_L^{10}$ is $\mathcal E^{10}$, whose Hodge line bundle is $\omega_{\mathcal E^{10}/\mathcal O_L} \cong \omega_{\mathcal E/\mathcal O_L}^{\otimes 10}$. For $\eta^{\boxtimes 10} := \pi_1^*\eta \wedge \cdots \wedge \pi_{10}^*\eta$, Fubini's theorem gives $\|\eta^{\boxtimes 10}\|_{\sigma, \mathrm{Fal}} = \|\eta\|_{\sigma, \mathrm{Fal}}^{10}$ and $\|\eta^{\boxtimes 10}\|_{\sigma, \mathrm{Del}} = \|\eta\|_{\sigma, \mathrm{Del}}^{10}$, while $\#(\omega_{\mathcal E^{10}}/\mathcal O_L \eta^{\boxtimes 10}) = \#(\omega_{\mathcal E}/\mathcal O_L \eta)^{10}$. Therefore $h_F^{\mathrm{Fal}}(B) = 10\,h_F^{\mathrm{Fal}}(E)$ and $h_F^{\mathrm{Del}}(B) = 10\,h_F^{\mathrm{Del}}(E)$.

**Part 2.** Since $\overline{\mathcal L}$ is a smooth Hermitian line bundle on an integral model $\mathcal Y$ of $Y$ with generic fibre $L$, its Arakelov height $h_{\overline{\mathcal L}}$ differs from any Weil height $h_L$ on $Y(\overline{\mathbb Q})$ by a bounded function $O(1)$. Pulling back along $i : E^2 \hookrightarrow Y$, we have $h_{\overline{\mathcal L}}(i(u)) = h_M(u) + O(1)$ for all $u \in E^2(\overline{\mathbb Q})$, where $M = i^* L$ is ample on $E^2$.

Write $M^{\otimes 2} \cong M^+ \otimes M^-$ with $M^+ = M \otimes [-1]^* M$ symmetric and ample, and $M^- = M \otimes ([-1]^* M)^{-1} \in \operatorname{Pic}^0(E^2)$ antisymmetric. By the Néron–Tate canonical height theorem on abelian varieties,
$$h_M(u) = q_M(u) + \ell_M(u) + O(1) \qquad (u \in E^2(\overline{\mathbb Q})),$$
where $q_M(u) = \frac{1}{2}\widehat{h}_{M^+}(u)$ is a quadratic form on $E^2(\overline{\mathbb Q})$ (positive definite on $E^2(\mathbb Q) \otimes \mathbb R$) and $\ell_M(u) = \frac{1}{2}\widehat{h}_{M^-}(u)$ is a $\mathbb Z$-linear form. Let $B_M(u, v) = \frac{1}{2}(q_M(u+v) - q_M(u) - q_M(v))$ be the associated symmetric bilinear form, and set $e_1 = (P, O)$ and $e_2 = (O, P)$ in $E^2(\mathbb Q)$. Evaluating at $u = (mP, m^2 P) = m e_1 + m^2 e_2$ gives
$$h_{\overline{\mathcal L}}(Q_m) = q_M(e_2)\, m^4 + 2 B_M(e_1, e_2)\, m^3 + \bigl(q_M(e_1) + \ell_M(e_2)\bigr) m^2 + \ell_M(e_1)\, m + O(1).$$
Thus the expansion holds with $c_4 = q_M(e_2)$, $c_3 = 2 B_M(e_1, e_2)$, $c_2 = q_M(e_1) + \ell_M(e_2)$, and $c_1 = \ell_M(e_1)$.

For the leading coefficient, $\iota_2^* M^+$ is a symmetric line bundle on the elliptic curve $E$ of degree $2\deg(\iota_2^* M) = 2 d_2 \ge 2$. Since $\operatorname{NS}(E) \cong \mathbb Z$, the difference $\iota_2^* M^+ \otimes \mathcal O_E(-2 d_2 O)$ is a symmetric element of $\operatorname{Pic}^0(E)$, hence $2$-torsion in $\operatorname{Pic}^0(E)$, so its canonical height vanishes identically. Thus $\widehat{h}_{\iota_2^* M^+} = 2 d_2 \widehat{h}_E$, and
$$c_4 = q_M(O, P) = \frac{1}{2}\widehat{h}_{\iota_2^* M^+}(P) = d_2\,\widehat{h}_E(P).$$
The point $P = (3, 5) \in E(\mathbb Q)$ has infinite order by Nagell–Lutz (the discriminant of $x^3 - 2$ is $-108$, and $5^2 = 25 \nmid 108$), so $\widehat{h}_E(P) > 0$ and hence $c_4 > 0$. If $M$ is symmetric, then $M^- \cong \mathcal O_{E^2}$, so $\ell_M \equiv 0$, $c_1 = 0$, and the same degree argument on $\iota_1^* M^+$ gives $c_2 = q_M(P, O) = d_1\,\widehat{h}_E(P) > 0$.

**Part 3.** Because the cubic $x^3 - 2$ has discriminant $-108 < 0$, it has a unique real root $2^{1/3}$, so $E(\mathbb R)$ is connected and isomorphic as a compact real Lie group to $\mathbb R / \mathbb Z$. Fix a Lie group isomorphism $\phi : E(\mathbb R) \xrightarrow{\sim} \mathbb R / \mathbb Z$ and set $\alpha := \phi(P) \in \mathbb R / \mathbb Z$. Since $P$ has infinite order in $E(\mathbb Q) \subset E(\mathbb R)$, any lift of $\alpha$ to $\mathbb R$ is irrational.

Under $\phi \times \phi : E^2(\mathbb R) \xrightarrow{\sim} (\mathbb R / \mathbb Z)^2$, the point $(mP, m^2 P)$ maps to $(m\alpha, m^2 \alpha) \pmod{\mathbb Z^2}$. Let $(h, k) \in \mathbb Z^2 \setminus \{(0, 0)\}$ be any nontrivial character of $(\mathbb R / \mathbb Z)^2$.
- If $k \neq 0$, the polynomial $f(m) = (k\alpha) m^2 + (h\alpha) m$ has irrational leading coefficient $k\alpha \notin \mathbb Q$, so Weyl's polynomial equidistribution theorem gives $\lim_{N\to\infty} \frac{1}{N}\sum_{m=1}^N e^{2\pi i (k\alpha m^2 + h\alpha m)} = 0$.
- If $k = 0$ and $h \neq 0$, then $h\alpha \notin \mathbb Z$, so the geometric series gives $\bigl|\frac{1}{N}\sum_{m=1}^N e^{2\pi i h\alpha m}\bigr| \le \frac{2}{N |1 - e^{2\pi i h\alpha}|} \to 0$.

By Weyl's criterion on $(\mathbb R / \mathbb Z)^2$, the measures $\frac{1}{N}\sum_{m=1}^N \delta_{(mP, m^2 P)}$ converge weakly to $\mu_{E^2(\mathbb R)}$; the identical argument with $m \mapsto -m$ yields the same limit for $\frac{1}{2N+1}\sum_{m=-N}^N \delta_{(mP, m^2 P)}$. Pushing forward along the continuous closed embedding $i : E^2(\mathbb C) \hookrightarrow Y(\mathbb C)$ proves $\mu_N, \widetilde{\mu}_N \Rightarrow i_* \mu_{E^2(\mathbb R)}$. Since $i(E^2(\mathbb R))$ is a $2$-dimensional real submanifold of the $4$-dimensional real torus $i(E^2(\mathbb C))$, it has $i_* \mu_{E^2(\mathbb C)}$-measure zero, so $i_* \mu_{E^2(\mathbb R)}$ is singular with respect to $i_* \mu_{E^2(\mathbb C)}$. Finally, by Part 2, $h_{\overline{\mathcal L}}(Q_m) \to +\infty$ as $|m| \to \infty$, so no infinite subsequence of $\{Q_m\}$ is small. $\square$

### Why New

This theorem gives the first exact Arakelov invariants (Chowla–Selberg Faltings height of the anchor curve $E$ and vertex variety $B = E^{10}$, and exact quartic height asymptotics) for the Manin $R$-equivalence variety of `EightManinClassTheorems/EightManinClassTheorems.md`, and exhibits an explicit rational $R$-orbit that is *maximally anti-small* (quartic height divergence, Galois orbits of size $1$) yet equidistributes on a totally real subtorus—forming a sharp counterpoint to Szpiro–Ullmo–Zhang / Yuan equidistribution.

### Weakest Step

The exact leading constant $c_4 = d_2 \widehat{h}_E(P)$ relies on the non-explicit positive real number $\widehat{h}_E(P)$ (though $d_2 \ge 1$ is an explicit positive integer and $\widehat{h}_E(P) > 0$ is unconditional by Nagell–Lutz), and the error term $O(1)$ depends on the choice of integral model $\mathcal Y$ and smooth metric $\|\cdot\|$ on $\mathcal L$.

---

## Theorem 4.2 (Zhang's Essential Minimum, Explicit Bogomolov-Type Height Gap for the Manin $R$-Class Slice $i(E^2) \subset Y$, and Disjointness from Complex Equidistribution)

### Statement

Keep the notation of Theorem 4.1 for $Y/\mathbb Q$, $a = i(O, O)$, and $i : E^2 \hookrightarrow Y$, and recall from Section 8 of `EightManinClassTheorems/EightManinClassTheorems.md` the very ample polarization
$$A = \bigl(\mathcal O_{\mathbb P^m}(1) \boxtimes \mathcal O_D(b)\bigr)\big|_Y \qquad (b \ge 3),$$
where $Y \subset \mathbb P^m \times D \subset \mathbb P^m \times \mathbb P^{N+1}$. Let $\mathcal Y$ be the Zariski closure of $Y$ in $\mathbb P^m_{\mathbb Z} \times \mathbb P^{N+1}_{\mathbb Z}$, let $\mathcal X = \overline{i(E^2)} \subset \mathcal Y$ be the Zariski closure of $i(E^2)$, and equip $\mathcal A := (\mathcal O_{\mathbb P^m_{\mathbb Z}}(1) \boxtimes \mathcal O_{\mathbb P^{N+1}_{\mathbb Z}}(b))|_{\mathcal Y}$ with the restricted Fubini–Study metric $\overline{\mathcal A} = (\mathcal A, \|\cdot\|_{\mathrm{FS}})$. Set $M := i^* A$ and $M^+ := M \otimes [-1]^* M$ on $E^2$, and let $\overline{M}^+_{\mathrm{can}}$ be Zhang's canonical Néron–Tate semipositive adelic metrization on $M^+$.

1. **(Zhang's inequality for $\overline{\mathcal A}|_{i(E^2)}$ and exact vanishing for $\overline{M}^+_{\mathrm{can}}$).** The Hermitian line bundle $\overline{\mathcal A}|_{\mathcal X}$ is arithmetically nef (semipositive) and satisfies Zhang's fundamental inequality
   $$e_1\bigl(\overline{\mathcal A}|_{i(E^2)}\bigr) \ge \frac{h_{\overline{\mathcal A}}(i(E^2))}{3\,\deg_A(i(E^2))} \ge \frac{1}{3}\sum_{j=1}^3 e_j\bigl(\overline{\mathcal A}|_{i(E^2)}\bigr) \ge 0,$$
   where $h_{\overline{\mathcal A}}(i(E^2)) = \widehat{c}_1(\overline{\mathcal A}|_{\mathcal X})^3$ and $e_1 \ge e_2 \ge e_3$ are Zhang's successive minima. By contrast, for the canonical adelic metrization $\overline{M}^+_{\mathrm{can}}$,
   $$e_1(\overline{M}^+_{\mathrm{can}}) = \frac{h_{\overline{M}^+_{\mathrm{can}}}(E^2)}{3\,\deg_{M^+}(E^2)} = 0,$$
   and there is a constant $C > 0$ depending only on $\overline{\mathcal A}$ such that $\bigl|h_{\overline{\mathcal A}}(i(u)) - \frac{1}{2}\widehat{h}_{M^+}(u) - \frac{1}{2}\widehat{h}_{M^-}(u)\bigr| \le C$ for all $u \in E^2(\overline{\mathbb Q})$.

2. **(Explicit positive Bogomolov-type height gap for the entire algebraic Manin $R$-orbit).** Over $\overline{\mathbb Q}$, the entire non-anchor Manin $R$-orbit $i^{-1}(U_{\overline{\mathbb Q}}) \setminus \{(O, O)\}$ is separated from the zero-height torsion locus $E^2(\overline{\mathbb Q})_{\mathrm{tors}}$ by an explicit strictly positive canonical height gap:
   $$\inf_{u \in i^{-1}(U_{\overline{\mathbb Q}}) \setminus \{(O, O)\}} \widehat{h}_{M^+}(u) \ge \frac{\det G_{M^+}}{\widehat{h}_{M^+}(O, P)} > 0,$$
   where $G_{M^+}$ is the positive definite $2 \times 2$ Gram matrix of the quadratic form $\widehat{h}_{M^+}$ on $\{(P, O), (O, P)\}$. For the canonical principal product polarization $N_{\mathrm{prod}} = \mathcal O_E(O) \boxtimes \mathcal O_E(O)$ on $E^2$, the exact gap is
   $$\min_{u \in i^{-1}(U_{\overline{\mathbb Q}}) \setminus \{(O, O)\}} \widehat{h}_{N_{\mathrm{prod}}}(u) = 2\,\widehat{h}_E(P) > 0,$$
   attained precisely at $u = (\pm P, P)$. In particular, $i^{-1}(U_{\overline{\mathbb Q}}) \cap E^2(\overline{\mathbb Q})_{\mathrm{tors}} = \{(O, O)\}$.

3. **(Asymptotic avoidance of the real Manin locus by complex small-point equidistribution).** Let $(x_n)_{n \ge 1}$ be any generic sequence in $i(E^2)(\overline{\mathbb Q})$ that is $\overline{M}^+_{\mathrm{can}}$-small, i.e., $\widehat{h}_{M^+}(i^{-1}(x_n)) \to 0$. Then the Galois-orbit probability measures $\nu_{x_n}$ converge weakly on $i(E^2)(\mathbb C)$ to the complex Haar measure $i_* \mu_{E^2(\mathbb C)}$. Consequently, for every $\varepsilon > 0$ there exists an open neighborhood $W_\varepsilon$ of $i(E^2(\mathbb R))$ in $i(E^2(\mathbb C))$ such that $\limsup_{n\to\infty} \nu_{x_n}(W_\varepsilon) < \varepsilon$, and in particular $\lim_{n\to\infty} \nu_{x_n}(i(E^2(\mathbb R))) = 0$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (introduction, Section 8 polarization $A = \mathcal O_{\mathbb P^m}(1) \boxtimes \mathcal O_D(b)$, and persistence of the readout $i^{-1}(U_K) = \{(mP, m^2 P)\}$ over every $K/\mathbb Q$, in particular $K = \overline{\mathbb Q}$).
- Zhang (1995), *Positive line bundles on arithmetic varieties*, J. Amer. Math. Soc. 8, Theorem 1.10 (fundamental inequality for successive minima); Zhang (1995), *Small points and adelic metrics*, J. Algebraic Geom. 4, Theorem 2.2 (canonical adelic metrics on abelian varieties).
- Szpiro–Ullmo–Zhang (1997), *Équirépartition des petits points*, Invent. Math. 127, Theorem 1.1; Yuan (2008), *Big line bundles over arithmetic varieties*, Invent. Math. 173, Theorem 3.1.

### Proof

**Part 1.** On $\mathbb P^r_{\mathbb Z}$, the Fubini–Study Hermitian line bundle $\overline{\mathcal O}_{\mathbb P^r}(1)_{\mathrm{FS}}$ has strictly positive curvature form $\omega_{\mathrm{FS}}$ on $\mathbb P^r(\mathbb C)$, is ample on every finite fibre $\mathbb P^r_{\mathbb F_p}$, and has nonnegative Arakelov height everywhere: for any $x = [x_0 : \cdots : x_r] \in \mathbb P^r(K)$ normalized with some $x_{j_0} = 1$, every local contribution $\log \max_j |x_j|_v$ ($v \nmid \infty$) and $\frac{1}{2}\log \sum_j |\sigma(x_j)|^2$ ($\sigma : K \hookrightarrow \mathbb C$) is nonnegative. Thus $\overline{\mathcal O}_{\mathbb P^r}(1)_{\mathrm{FS}}$ is arithmetically nef (semipositive in Zhang's sense). Pullback and tensor product preserve arithmetic nefness, so $\overline{\mathcal A}|_{\mathcal X}$ is arithmetically nef and its generic fibre $A|_{i(E^2)}$ is ample on the $2$-dimensional variety $i(E^2)$. Applying Zhang's Theorem 1.10 (1995) to the $3$-dimensional arithmetic variety $\mathcal X$ yields
$$e_1\bigl(\overline{\mathcal A}|_{i(E^2)}\bigr) \ge \frac{h_{\overline{\mathcal A}}(i(E^2))}{3\,\deg_A(i(E^2))} \ge \frac{1}{3}\sum_{j=1}^3 e_j\bigl(\overline{\mathcal A}|_{i(E^2)}\bigr) \ge 0.$$

For the canonical adelic metrization $\overline{M}^+_{\mathrm{can}}$ on $E^2$, Tate's limiting construction provides the unique semipositive adelic metric on $M^+$ satisfying the isometry $[2]^*\overline{M}^+_{\mathrm{can}} \cong (\overline{M}^+_{\mathrm{can}})^{\otimes 4}$, whose induced height is $\widehat{h}_{M^+} \ge 0$. Since $[2] : E^2 \to E^2$ has degree $2^{2 \cdot 2} = 16$, the projection formula for arithmetic intersection numbers of semipositive adelic line bundles gives
$$16\,h_{\overline{M}^+_{\mathrm{can}}}(E^2) = \deg([2])\,\widehat{c}_1(\overline{M}^+_{\mathrm{can}})^3 = \widehat{c}_1([2]^*\overline{M}^+_{\mathrm{can}})^3 = 4^3\,\widehat{c}_1(\overline{M}^+_{\mathrm{can}})^3 = 64\,h_{\overline{M}^+_{\mathrm{can}}}(E^2),$$
forcing $h_{\overline{M}^+_{\mathrm{can}}}(E^2) = 0$. Since $\widehat{h}_{M^+} \ge 0$ everywhere and vanishes on the Zariski-dense torsion subgroup $E^2(\overline{\mathbb Q})_{\mathrm{tors}}$, we obtain $e_1(\overline{M}^+_{\mathrm{can}}) = 0 = \frac{h_{\overline{M}^+_{\mathrm{can}}}(E^2)}{3\deg_{M^+}(E^2)}$. The bounded-difference estimate $|h_{\overline{\mathcal A}}(i(u)) - \frac{1}{2}\widehat{h}_{M^+}(u) - \frac{1}{2}\widehat{h}_{M^-}(u)| \le C$ is the standard comparison between the Weil height $h_{\overline{\mathcal A}} \circ i$ for $M$ and its Néron–Tate canonical height $\frac{1}{2}\widehat{h}_{M^+} + \frac{1}{2}\widehat{h}_{M^-}$.

**Part 2.** Because the square-orbit readout in `EightManinClassTheorems/EightManinClassTheorems.md` persists over every extension of $\mathbb Q$, we have $i^{-1}(U_{\overline{\mathbb Q}}) = \{(mP, m^2 P) : m \in \mathbb Z\}$. Let $u = (mP, m^2 P)$ with $m \in \mathbb Z \setminus \{0\}$. Set $e_1 = (P, O)$ and $e_2 = (O, P)$ in $E^2(\mathbb Q)$. Since $P$ has infinite order in $E(\mathbb Q)$, the vectors $e_1, e_2$ are linearly independent in $E^2(\mathbb Q) \otimes \mathbb R$. Because $M^+$ is symmetric and ample, $\widehat{h}_{M^+}$ restricts to a positive definite quadratic form on $\mathbb R e_1 \oplus \mathbb R e_2$, with associated symmetric bilinear form $B$ and positive definite Gram matrix
$$G_{M^+} = \begin{pmatrix} \widehat{h}_{M^+}(e_1) & B(e_1, e_2) \\ B(e_1, e_2) & \widehat{h}_{M^+}(e_2) \end{pmatrix}, \qquad \det G_{M^+} > 0.$$
Completing the square for any $m \in \mathbb Z \setminus \{0\}$ (so $m^2 \ge 1$) yields
$$\begin{aligned}
\widehat{h}_{M^+}(m e_1 + m^2 e_2) &= m^2\Bigl(\widehat{h}_{M^+}(e_2)\, m^2 + 2 B(e_1, e_2)\, m + \widehat{h}_{M^+}(e_1)\Bigr) \\
&= m^2\left[\widehat{h}_{M^+}(e_2)\left(m + \frac{B(e_1, e_2)}{\widehat{h}_{M^+}(e_2)}\right)^2 + \frac{\det G_{M^+}}{\widehat{h}_{M^+}(e_2)}\right] \ge \frac{\det G_{M^+}}{\widehat{h}_{M^+}(O, P)} > 0.
\end{aligned}$$
For $N_{\mathrm{prod}} = \mathcal O_E(O) \boxtimes \mathcal O_E(O)$, we have $\widehat{h}_{N_{\mathrm{prod}}}(x, y) = \widehat{h}_E(x) + \widehat{h}_E(y)$, so
$$\widehat{h}_{N_{\mathrm{prod}}}(mP, m^2 P) = (m^2 + m^4)\,\widehat{h}_E(P) \ge 2\,\widehat{h}_E(P) > 0 \qquad (\forall m \in \mathbb Z \setminus \{0\}),$$
with equality precisely when $m = \pm 1$. Since $\widehat{h}_{M^+}$ vanishes identically on $E^2(\overline{\mathbb Q})_{\mathrm{tors}}$, no point of $i^{-1}(U_{\overline{\mathbb Q}}) \setminus \{(O, O)\}$ can be torsion, so $i^{-1}(U_{\overline{\mathbb Q}}) \cap E^2(\overline{\mathbb Q})_{\mathrm{tors}} = \{(O, O)\}$.

**Part 3.** Since $e_1(\overline{M}^+_{\mathrm{can}}) = \frac{h_{\overline{M}^+_{\mathrm{can}}}(E^2)}{3\deg_{M^+}(E^2)} = 0$, the Szpiro–Ullmo–Zhang equidistribution theorem (1997, Theorem 1.1; also Yuan 2008, Theorem 3.1) applies to any generic sequence $(x_n)$ in $i(E^2)(\overline{\mathbb Q})$ with $\widehat{h}_{M^+}(i^{-1}(x_n)) \to 0$: the Galois-orbit measures $\nu_{x_n}$ converge weakly to the pushforward along $i$ of the normalized Monge–Ampère measure $c_1(\overline{M}^+_{\mathrm{can}})^2 / \deg_{M^+}(E^2)$. Because $[2]^* c_1(\overline{M}^+_{\mathrm{can}}) = 4 c_1(\overline{M}^+_{\mathrm{can}})$, the smooth $(1,1)$-form $c_1(\overline{M}^+_{\mathrm{can}})$ is the unique translation-invariant Kähler form in the cohomology class $c_1(M^+)$, so its normalized square is precisely the normalized Haar measure $\mu_{E^2(\mathbb C)}$ on the $4$-dimensional real torus $E^2(\mathbb C)$.

Finally, $i(E^2(\mathbb R))$ is a compact $2$-dimensional real submanifold of $i(E^2(\mathbb C))$, hence $(i_* \mu_{E^2(\mathbb C)})(i(E^2(\mathbb R))) = 0$. By outer regularity of the Borel probability measure $i_* \mu_{E^2(\mathbb C)}$, for every $\varepsilon > 0$ there exists an open neighborhood $W_\varepsilon$ of $i(E^2(\mathbb R))$ in $i(E^2(\mathbb C))$ with $(i_* \mu_{E^2(\mathbb C)})(\overline{W_\varepsilon}) < \varepsilon$. The Portmanteau theorem for weak convergence of probability measures then gives
$$\limsup_{n\to\infty} \nu_{x_n}\bigl(i(E^2(\mathbb R))\bigr) \le \limsup_{n\to\infty} \nu_{x_n}(\overline{W_\varepsilon}) \le (i_* \mu_{E^2(\mathbb C)})(\overline{W_\varepsilon}) < \varepsilon.$$
Since $\varepsilon > 0$ is arbitrary, $\lim_{n\to\infty} \nu_{x_n}(i(E^2(\mathbb R))) = 0$. $\square$

### Why New

This theorem establishes an exact algebraic Bogomolov-type separation between the Manin $R$-class slice $i^{-1}(U_{\overline{\mathbb Q}}) \setminus \{(O, O)\}$ and the torsion locus of $E^2$ (ruling out all nontrivial algebraic torsion points in the $R$-class), and proves rigorously that the real locus $i(E^2(\mathbb R))$ supporting the Manin $R$-orbit's empirical Haar measure (Theorem 4.1) is asymptotically *avoided* by every generic small-point sequence governed by Szpiro–Ullmo–Zhang / Yuan equidistribution.

### Weakest Step

Part 1 proves only the general Zhang inequality $e_1(\overline{\mathcal A}|_{i(E^2)}) \ge \frac{h_{\overline{\mathcal A}}(i(E^2))}{3\deg_A(i(E^2))}$ for the Fubini–Study metrization $\overline{\mathcal A}$ without determining whether equality holds, so the equidistribution statement in Part 3 must be formulated for the canonical adelic metrization $\overline{M}^+_{\mathrm{can}}$ rather than directly for $\overline{\mathcal A}|_{i(E^2)}$.

---

## Theorem 4.3 (Bogomolov Rigidity, Positive Arakelov Self-Intersection, and Total Height Blindness on the Universal $R$-Equivalence Envelope $Y_{\mathrm{univ}}$)

### Statement

Let $Z = Z_{\mathrm{univ}} \subset \mathbb P^m_{\mathbb Q}$ be a reduced geometrically connected nonempty projective scheme of positive dimension containing a closed embedding $j : A \hookrightarrow Z$ of the elliptic curve $A : y^2 = x^3 - 2$, and let $Y_{\mathrm{univ}} \subset \mathbb P^m \times B_*$ (of dimension $D_0 > \dim Z$) be the smooth projective geometrically integral canonically polarized envelope constructed in Section 3 of `UniversalManinREquivalence/UniversalRChains.md` over $B_* = C^N$, where $C/\mathbb Q$ is a smooth projective geometrically integral curve of **genus $g(C) \ge 2$** with $C(\mathbb Q) = \{p\}$, $p_* = p^N \in B_*(\mathbb Q)$, and $\pi : Y_{\mathrm{univ}} \to B_*$ satisfies $\pi^{-1}(p_*) = Z_{\mathrm{univ}}$ scheme-theoretically and restricts to a closed immersion $Y_{\mathrm{univ}} \setminus Z_{\mathrm{univ}} \hookrightarrow B_* \setminus \{p_*\}$.

Let $j_p : C \hookrightarrow J_C$ be the Abel–Jacobi embedding sending $p \mapsto O_{J_C}$, let $j_{p_*} := j_p^N : B_* = C^N \hookrightarrow J_C^N$, let $L_J$ be a symmetric ample line bundle on $J_C$ with canonical Néron–Tate adelic metrization $\overline{L}_{J, \mathrm{can}}$, and set
$$\overline{\mathcal N} := (j_{p_*} \circ \pi)^* \bigl(\overline{L}_{J, \mathrm{can}}^{\boxtimes N}\bigr)$$
on $Y_{\mathrm{univ}}$, with induced pulled-back canonical Arakelov height $h_\pi(y) := h_{\overline{\mathcal N}}(y) = \sum_{k=1}^N \widehat{h}_{L_J}(j_p(\pi_k(y))) \ge 0$ for $y \in Y_{\mathrm{univ}}(\overline{\mathbb Q})$. Let $T_p := \{q \in C(\overline{\mathbb Q}) : j_p(q) \in J_C(\overline{\mathbb Q})_{\mathrm{tors}}\}$ be the torsion packet of $p$ in $C$.

Then (unconditionally for the geometric envelope $Y_{\mathrm{univ}}$ and its unconditional $R$-equivalence instances in `UniversalManinREquivalence/UniversalRChains.md` §4–5, and conditionally on $\mathbb Z$ being Diophantine in $\mathbb Q$ for the fixed-degree-four universal $R$-equivalence readout of §1):

1. **(Exact Bogomolov–Raynaud height-gap dichotomy on $Y_{\mathrm{univ}}(\overline{\mathbb Q})$).** The torsion packet $T_p$ is finite, and there exist a strictly positive Bogomolov threshold $\varepsilon_1(C) > 0$ (depending only on $(C, p, L_J)$) and a **finite** subset $\Sigma_{\mathrm{tors}} \subset (Y_{\mathrm{univ}} \setminus Z_{\mathrm{univ}})(\overline{\mathbb Q})$ with $|\Sigma_{\mathrm{tors}}| \le |T_p|^N - 1$ and $\Sigma_{\mathrm{tors}} \cap Y_{\mathrm{univ}}(\mathbb Q) = \varnothing$ such that:
   - $h_\pi(y) \ge \varepsilon_1(C) > 0$ for every $y \in Y_{\mathrm{univ}}(\overline{\mathbb Q}) \setminus \bigl(Z_{\mathrm{univ}}(\overline{\mathbb Q}) \cup \Sigma_{\mathrm{tors}}\bigr)$;
   - $h_\pi(y) = 0$ for every $y \in Z_{\mathrm{univ}}(\overline{\mathbb Q}) \cup \Sigma_{\mathrm{tors}}$.

2. **(Strict positivity of the Arakelov self-intersection and Zhang essential minimum on $Y_{\mathrm{univ}}$).** The semipositive adelic line bundle $\overline{\mathcal N}$ is nef and big on $Y_{\mathrm{univ}}$ (with $\deg_{\mathcal N}(Y_{\mathrm{univ}}) > 0$), its image $W_0 := (j_{p_*} \circ \pi)(Y_{\mathrm{univ}}) \subset J_C^N$ is not a translate of an abelian subvariety, and both its Arakelov self-intersection number and its Zhang essential minimum are strictly positive:
   $$\widehat{c}_1(\overline{\mathcal N})^{D_0 + 1} = h_{\overline{L}_{J, \mathrm{can}}^{\boxtimes N}}(W_0) > 0, \qquad e_1(\overline{\mathcal N}|_{Y_{\mathrm{univ}}}) \ge \max\!\left\{\varepsilon_1(C),\ \frac{\widehat{c}_1(\overline{\mathcal N})^{D_0 + 1}}{(D_0 + 1)\,\deg_{\mathcal N}(Y_{\mathrm{univ}})}\right\} > 0.$$

3. **(Total Arakelov blindness on the exceptional fibre $Z_{\mathrm{univ}}$).** The restriction $\overline{\mathcal N}|_{Z_{\mathrm{univ}}}$ is isometrically trivial, so $h_\pi|_{Z_{\mathrm{univ}}(\overline{\mathbb Q})} \equiv 0$, $e_1(\overline{\mathcal N}|_{Z_{\mathrm{univ}}}) = 0$, and $\widehat{c}_1(\overline{\mathcal N}|_{Z_{\mathrm{univ}}})^{\dim Z_{\mathrm{univ}} + 1} = 0$. In particular, every rational point $y \in Y_{\mathrm{univ}}(\mathbb Q) = Z_{\mathrm{univ}}(\mathbb Q)$, every geometric rational curve in $Y_{\mathrm{univ}}$, every marked point $P_i \in j(A)(\mathbb Q)$ realizing the wild $R$-equivalence relation, and the evaluation locus of every stable-map fibre $M_{x,y}$ lie entirely in the zero-height locus $\{h_\pi = 0\}$.

### Sources Combined

- `UniversalManinREquivalence/UniversalRChains.md` (§1–4: construction of $Z_{\mathrm{univ}}$, $Y_{\mathrm{univ}} \subset \mathbb P^m \times C^N$, the closed immersion $\pi : Y_{\mathrm{univ}} \setminus Z_{\mathrm{univ}} \hookrightarrow C^N \setminus \{p_*\}$, $Y_{\mathrm{univ}}(\mathbb Q) = Z_{\mathrm{univ}}(\mathbb Q)$, and containment of all geometric rational curves in $Z_{\mathrm{univ}}$).
- Raynaud (1983), *Courbes sur une variété abélienne et points de torsion*, Invent. Math. 71 (Manin–Mumford conjecture for curves).
- Ullmo (1998), *Positivité et discrétion des points algébriques des courbes*, Ann. of Math. 147, Theorem 1.1 (Bogomolov conjecture for curves).
- Zhang (1998), *Equidistribution of small points on abelian varieties*, Ann. of Math. 147, Theorem 1.1 & Corollary 1.2 (Bogomolov conjecture for subvarieties of abelian varieties).

### Proof

**Part 1.** Since $g(C) \ge 2$, Raynaud's theorem (Manin–Mumford conjecture) implies that the torsion packet $T_p = j_p^{-1}(J_C(\overline{\mathbb Q})_{\mathrm{tors}})$ is finite. By Ullmo's theorem (Bogomolov conjecture for curves, 1998), there exists $\varepsilon_0(C) > 0$ such that the set $S_{\varepsilon_0}(C) := \{q \in C(\overline{\mathbb Q}) : \widehat{h}_{L_J}(j_p(q)) < \varepsilon_0(C)\}$ is finite. Since $\widehat{h}_{L_J}(j_p(q)) > 0$ for every $q \in S_{\varepsilon_0}(C) \setminus T_p$ (a finite set), setting
$$\varepsilon_1(C) := \min\bigl(\{\varepsilon_0(C)\} \cup \{\widehat{h}_{L_J}(j_p(q)) : q \in S_{\varepsilon_0}(C) \setminus T_p\}\bigr) > 0$$
yields the exact equivalence on $C(\overline{\mathbb Q})$:
$$\widehat{h}_{L_J}(j_p(q)) < \varepsilon_1(C) \quad \Longleftrightarrow \quad \widehat{h}_{L_J}(j_p(q)) = 0 \quad \Longleftrightarrow \quad q \in T_p.$$

Now let $y \in Y_{\mathrm{univ}}(\overline{\mathbb Q})$ satisfy $h_\pi(y) = \sum_{k=1}^N \widehat{h}_{L_J}(j_p(\pi_k(y))) < \varepsilon_1(C)$. Because every summand is nonnegative, $\widehat{h}_{L_J}(j_p(\pi_k(y))) < \varepsilon_1(C)$ for each $k = 1, \dots, N$, hence $\pi_k(y) \in T_p$ for all $k$, i.e., $\pi(y) \in T_p^N$. In particular, $h_\pi(y) = 0$.
- If $\pi(y) = p_*$, then $y \in \pi^{-1}(p_*)(\overline{\mathbb Q}) = Z_{\mathrm{univ}}(\overline{\mathbb Q})$.
- If $\pi(y) \in T_p^N \setminus \{p_*\}$, define $\Sigma_{\mathrm{tors}} := \pi^{-1}(T_p^N \setminus \{p_*\})(\overline{\mathbb Q}) \subset (Y_{\mathrm{univ}} \setminus Z_{\mathrm{univ}})(\overline{\mathbb Q})$. Because $\pi : Y_{\mathrm{univ}} \setminus Z_{\mathrm{univ}} \hookrightarrow B_* \setminus \{p_*\}$ is a closed immersion (Section 3 of `UniversalManinREquivalence/UniversalRChains.md`), each point of $T_p^N \setminus \{p_*\}$ has at most one preimage in $Y_{\mathrm{univ}}(\overline{\mathbb Q})$. Thus $|\Sigma_{\mathrm{tors}}| \le |T_p^N \setminus \{p_*\}| = |T_p|^N - 1 < \infty$. Moreover, $B_*(\mathbb Q) = \{p_*\}$ implies $Y_{\mathrm{univ}}(\mathbb Q) = Z_{\mathrm{univ}}(\mathbb Q)$, so $\Sigma_{\mathrm{tors}} \cap Y_{\mathrm{univ}}(\mathbb Q) = \varnothing$.

Conversely, every $y \in Z_{\mathrm{univ}}(\overline{\mathbb Q}) \cup \Sigma_{\mathrm{tors}}$ maps into $T_p^N$ under $\pi$, so $h_\pi(y) = 0$. This proves Part 1.

**Part 2.** Set $f := j_{p_*} \circ \pi : Y_{\mathrm{univ}} \to J_C^N$ and $W_0 := f(Y_{\mathrm{univ}}) \subset J_C^N$. Because $j_{p_*} : C^N \hookrightarrow J_C^N$ is a closed immersion and $\pi$ restricts to a closed immersion on the dense open $Y_{\mathrm{univ}} \setminus Z_{\mathrm{univ}}$, the morphism $f : Y_{\mathrm{univ}} \to W_0$ is birational (of degree $1$) onto the $D_0$-dimensional integral subvariety $W_0 \subset J_C^N$. Since $L_{J^N} := L_J^{\boxtimes N}$ is ample on $J_C^N$, its pullback $\mathcal N = f^* L_{J^N}$ is nef and big on $Y_{\mathrm{univ}}$ with $\deg_{\mathcal N}(Y_{\mathrm{univ}}) = \deg_{L_{J^N}}(W_0) > 0$.

We claim that $W_0$ is not a translate of an abelian subvariety of $J_C^N$. Suppose to the contrary that $W_0 = t + A_0$ for some $t \in J_C^N(\overline{\mathbb Q})$ and an abelian subvariety $A_0 \subset J_C^N$ of dimension $D_0 \ge 1$. Because $W_0 \subset j_{p_*}(C^N)$ has positive dimension, at least one coordinate projection $\operatorname{pr}_k : W_0 \to j_p(C) \cong C$ is nonconstant. Precomposing with the translation isomorphism $A_0 \xrightarrow{\sim} W_0$ yields a nonconstant morphism $A_0 \to C$ from a complex torus $A_0(\mathbb C) \cong \mathbb C^{D_0}/\Lambda$ to a compact Riemann surface $C(\mathbb C)$ of genus $g(C) \ge 2$. Lifting to universal covers gives a nonconstant holomorphic map from $\mathbb C^{D_0}$ to the unit disk $\mathbb D$, contradicting Liouville's theorem.

Hence $W_0 \subset J_C^N$ is not a torsion translate of an abelian subvariety. By Zhang's Bogomolov theorem for abelian varieties (1998, Theorem 1.1 & Corollary 1.2), the canonical Arakelov height of $W_0$ is strictly positive: $h_{\overline{L}_{J^N, \mathrm{can}}}(W_0) > 0$. Since $f : Y_{\mathrm{univ}} \to W_0$ is birational and $\overline{\mathcal N} = f^*\overline{L}_{J^N, \mathrm{can}}$ is semipositive, the arithmetic projection formula gives
$$\widehat{c}_1(\overline{\mathcal N})^{D_0 + 1} = (\deg f)\,\widehat{c}_1(\overline{L}_{J^N, \mathrm{can}}|_{W_0})^{D_0 + 1} = h_{\overline{L}_{J^N, \mathrm{can}}}(W_0) > 0.$$
By Zhang's fundamental inequality (1995, Theorem 1.10; 1998, §1), $e_1(\overline{\mathcal N}|_{Y_{\mathrm{univ}}}) \ge \frac{\widehat{c}_1(\overline{\mathcal N})^{D_0+1}}{(D_0 + 1)\deg_{\mathcal N}(Y_{\mathrm{univ}})} > 0$. Independently, by Part 1, $U_0 := Y_{\mathrm{univ}} \setminus (Z_{\mathrm{univ}} \cup \Sigma_{\mathrm{tors}})$ is a nonempty Zariski open subset of $Y_{\mathrm{univ}}$ (since $\dim Z_{\mathrm{univ}} < D_0$ and $\Sigma_{\mathrm{tors}}$ is finite) on which $h_\pi \ge \varepsilon_1(C)$, giving $e_1(\overline{\mathcal N}|_{Y_{\mathrm{univ}}}) \ge \varepsilon_1(C) > 0$.

**Part 3.** Because $f(Z_{\mathrm{univ}}) = j_{p_*}(\pi(Z_{\mathrm{univ}})) = j_{p_*}(p_*) = O_{J_C^N}$ is a single $\mathbb Q$-rational torsion point (where the canonical adelic metric on $L_{J^N}$ has zero height), the pullback $\overline{\mathcal N}|_{Z_{\mathrm{univ}}}$ is the pullback of $\overline{L}_{J^N, \mathrm{can}}|_{O_{J_C^N}}$ along the constant morphism $Z_{\mathrm{univ}} \to \operatorname{Spec} \mathbb Q$, hence is isometrically trivial (up to a global constant scaling at $\infty$ that contributes zero to heights by the product formula). Therefore $h_\pi|_{Z_{\mathrm{univ}}(\overline{\mathbb Q})} \equiv 0$, $e_1(\overline{\mathcal N}|_{Z_{\mathrm{univ}}}) = 0$, and $\widehat{c}_1(\overline{\mathcal N}|_{Z_{\mathrm{univ}}})^{\dim Z_{\mathrm{univ}} + 1} = 0$. Since $Y_{\mathrm{univ}}(\mathbb Q) = Z_{\mathrm{univ}}(\mathbb Q)$ and every nonconstant geometric rational curve of $Y_{\mathrm{univ}}$ lies in $Z_{\mathrm{univ}}$ (`UniversalManinREquivalence/UniversalRChains.md` §3), all marked points $P_i \in j(A)(\mathbb Q)$, all $R$-chains, and the evaluation locus of every stable-map fibre $M_{x,y}$ lie entirely inside $\{h_\pi = 0\}$. $\square$

### Why New

This theorem combines Raynaud's Manin–Mumford theorem, Ullmo's curve Bogomolov theorem, and Zhang's abelian-variety Bogomolov theorem with the isolated-fibre envelope of `UniversalManinREquivalence/UniversalRChains.md` to prove a sharp Arakelov dichotomy: the ambient universal envelope $Y_{\mathrm{univ}}$ is Bogomolov-rigid (strictly positive Arakelov self-intersection and essential minimum, with only a finite non-rational torsion-packet exception set off $Z_{\mathrm{univ}}$), yet the pulled-back canonical Arakelov height is identically zero on—and thus completely blind to—the entire exceptional fibre $Z_{\mathrm{univ}}$ carrying the wild $R$-equivalence relation.

### Weakest Step

The Bogomolov threshold $\varepsilon_1(C) > 0$ from Ullmo's theorem and the positive self-intersection $\widehat{c}_1(\overline{\mathcal N})^{D_0+1} > 0$ from Zhang's theorem are qualitative (non-effective in terms of the defining equations of $C$ and $Y_{\mathrm{univ}}$), and the hypothesis $g(C) \ge 2$ must be explicitly imposed on the singleton-point curve $C$ of Section 3 of `UniversalManinREquivalence/UniversalRChains.md`.

---

## Candidates Examined and Killed

| Candidate Theorem / Claim | Verdict | Mathematical Barrier / Reason Killed |
|---|---|---|
| Strict pointwise Bogomolov gap $h_\pi(y) \ge \varepsilon_0(C) > 0$ for **all** $y \in (Y_{\mathrm{univ}} \setminus Z_{\mathrm{univ}})(\overline{\mathbb Q})$ | **Killed (False)** | Whenever the torsion packet $T_p = j_p^{-1}(J_C(\overline{\mathbb Q})_{\mathrm{tors}})$ strictly contains $\{p\}$ (e.g., hyperelliptic $C$ with $p$ a Weierstrass point), any point $y \in Y_{\mathrm{univ}}(\overline{\mathbb Q})$ lying over $T_p^N \setminus \{p_*\}$ has $h_\pi(y) = 0$ despite $y \notin Z_{\mathrm{univ}}$. Replaced in Theorem 4.3 by the exact finite exception set $\Sigma_{\mathrm{tors}}$ ($|\Sigma_{\mathrm{tors}}| \le |T_p|^N - 1$, disjoint from $Y_{\mathrm{univ}}(\mathbb Q)$). |
| Quartic height law $h_{\overline{\mathcal L}}(Q_m) = c_4 m^4 + c_3 m^3 + c_2 m^2 + O(1)$ (omitting $c_1 m$) for arbitrary ample $\overline{\mathcal L}$ on $Y$ | **Killed (False)** | Since $i(x,y) = (b, x, y)$ is a translate inside $B = E^8 \times E^2$, the pullback $M = i^* L$ need not be symmetric on $E^2$, so the antisymmetric Néron–Tate linear form $\ell_M(P, O)\, m$ can be nonzero. Corrected in Theorem 4.1 to include $c_1 m$, with $c_1 = 0$ when $M$ is symmetric. |
| Yuan equidistribution on $i(E^2)$ directly for the Fubini–Study metrization $\overline{\mathcal A} = \overline{\mathcal O}_{\mathbb P^m}(1)_{\mathrm{FS}} \boxtimes \overline{\mathcal O}_D(b)_{\mathrm{FS}}$ | **Killed (Blocked)** | Yuan's theorem requires a generic sequence with $h_{\overline{\mathcal A}}(x_n) \to \frac{h_{\overline{\mathcal A}}(i(E^2))}{3\deg_A(i(E^2))}$, which exists only when equality holds in Zhang's inequality $e_1 \ge \frac{h}{3\deg}$. Equality is not known (and generically fails) for non-canonical Fubini–Study metrics on abelian subvarieties. Formulated rigorously in Theorem 4.2 using $\overline{M}^+_{\mathrm{can}}$, where $e_1 = \frac{h}{3\deg} = 0$ holds unconditionally. |
| Bogomolov rigidity on $Y_{\mathrm{univ}}$ for any positive-genus singleton curve $C$ (including $g(C) = 1$) | **Killed (False)** | If $g(C) = 1$, then $C \cong J_C$ has infinitely many torsion points, Ullmo's theorem fails, and Liouville's theorem no longer rules out abelian translates inside $C^N$. Explicitly restricted to $g(C) \ge 2$ in Theorem 4.3. |
| Exact Chowla–Selberg Faltings height of the ambient variety $Y$ or its Albanese variety | **Killed (Trivial / Non-canonical)** | $Y$ in `EightManinClassTheorems/EightManinClassTheorems.md` is geometrically simply connected, so $\operatorname{Alb}(Y) = 0$ has trivial Faltings height $0$, whereas the Arakelov height of $Y$ itself depends on non-canonical high-degree hypersurface cuts in $\mathbb P^m \times D$. Focused in Theorem 4.1 on the canonical CM anchor curve $E$ and vertex abelian variety $B = E^{10}$. |
