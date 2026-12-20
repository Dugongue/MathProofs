# Transplanting Common Quotients of Evaluations, Translated Flags, and Frobenius Shear to Special-Linear 3-Tensor Isomorphism

## Abstract

We transplant three core mechanisms of the synthetic-intersection proof of the Birch and Swinnerton-Dyer rank conjecture (Family 386, Dec. 2026) — **common quotients of joint evaluations**, **Frobenius shear**, and **translated-flag Arakelov covolumes** — to the special-linear 3-tensor isomorphism problem ($\mathrm{TI}_{\mathrm{SL}}$) over finite fields $\mathbb{F}_q$ and over $\mathbb{Q}/\mathbb{R}$. We establish four main results:

1. **Finite-field common-quotient cokernel theorem for determinantal hypersurfaces and Kummer covers (Section 1).** For any 3-tensor $T \in \mathbb{F}_q^{n \times n \times m}$ ($m \ge 3$) with determinantal hypersurface $X_T = V(\det M_T(x)) \subset \mathbb{P}^{m-1}_{\mathbb{F}_q}$ (smooth or singular), the joint evaluation morphism $\Phi_{d,j} : H^0(X_T, \mathcal{O}(d)) \otimes \mathcal{O}_{X_T} \to \mathcal{O}_{X_T}(d) \oplus (F^j)^*\mathcal{O}_{X_T}(d)$ ($d, j \ge 1$) has skyscraper cokernel of exact length $\#X_T(\mathbb{F}_{q^j})$, realized in homogeneous coordinates as $\dim_{\mathbb{F}_q} \operatorname{coker}(\Phi_{d,j}^{(e)}) = \#X_T(\mathbb{F}_{q^j})$ for all sufficiently large $e$. For square $n \times n \times n$ tensors with $\gamma = \gcd(n, q-1) > 1$ and a nontrivial character $\chi : \mathbb{F}_q^\times \to \mathbb{C}^\times$ of order $d \mid \gamma$, the $\mu_d$-twisted Frobenius joint evaluation $\Phi_{Y,\zeta}$ on the cyclic Kummer cover $Y_{T,d} : y^d = \det M_T(x)$ has cokernel length $N_\zeta(T) = \#\operatorname{Fix}(\sigma_\zeta \circ F)$, and its $\mu_d$-Fourier transform recovers the non-algebraic Kummer character sum identically:
   $$
   \widetilde{\Sigma}_\chi(T) = \frac{1}{d} \sum_{\zeta \in \mu_d(\mathbb{F}_q)} \overline{\hat{\chi}(\zeta)}\, \operatorname{length}\bigl(\operatorname{coker} \Phi_{Y,\zeta}\bigr).
   $$
2. **Linear-algebraic Frobenius shear, Lang cocycles, and the $\mathbb{F}_q$-rational triviality obstruction (Section 2).** Comparing the slice evaluation map $M_T : V_3^* \to \operatorname{Hom}(V_2^*, V_1)$ with its Frobenius twist $M_{T^{(q)}}$ detects the Lang/Kummer Frobenius cocycle $z_h = h^{-1} F(h) \in Z_{\mathrm{SL}}(\mathbb{F}_{q^n})$ of an $\mathrm{SL}_n(\mathbb{F}_{q^n})^3$-transporter $h$ between $\mathbb{F}_q$-rational tensors $T, T'$. However, on $\mathbb{F}_q$-rational inputs directly, $T^{(q)} = T$ and $(T')^{(q)} = T'$, so direct Frobenius shear is identically trivial unless one first lifts through an $\mathbb{F}_{q^n}$-transporter (linking directly to Lang's theorem and the Kummer conservation law under change of scalars).
3. **Translated-flag Arakelov covolume and additive determinant-shift laws over $\mathbb{Q}/\mathbb{R}$ (Section 3).** Transplanting the flag covolume $-\deg W_Q = \log \operatorname{covol}(W_Q \cap \mathbb{Z}^N)$ to vanishing flags $F_x^k(d)$ and slice-image lattices $\Lambda_T(x) = M_T(x)\mathbb{Z}^n$ yields exact adelic and scale-invariant transformation laws under $(A, B, C) \in \mathrm{GL}_n(\mathbb{Q})^3$. Minimizing over $\mathrm{SL}_n^{\pm}(\mathbb{R})^3$ produces both the infimal Arakelov slice-covolume height $\mathcal{H}_{\mathrm{det}}(T)$ and the exact spherical $L^2$ determinantal height $\mathcal{H}_{L^2}(T)$, which are finite whenever $D_T$ is $\mathrm{SL}_n$-semistable and satisfy the exact additive shift law
   $$
   \mathcal{H}\bigl((A, B, C) \cdot T\bigr) = \mathcal{H}(T) + \log |\det A \det B \det C|,
   $$
   matching the Kempf–Ness capacity height $\mathcal{H}_{\mathrm{KN}}(T) = \frac{n}{2}\log\operatorname{cap}(T)$ and making $\mathcal{H}_{\mathrm{det}} - \mathcal{H}_{\mathrm{KN}}$ and $\mathcal{H}_{L^2} - \mathcal{H}_{\mathrm{KN}}$ genuine $\mathrm{GL}_n(\mathbb{R})^3$-invariants.
4. **Honest capability and barrier assessment (Section 4).** We delineate precisely what these methods achieve (exact geometric realization of $\Sigma_\chi(T)$; exact determination of $|\det A \det B \det C|$ over $\mathbb{R}/\mathbb{Q}$ and of $\det A \det B \det C$ up to sign via $p$-adic covolumes; geometric explanation of torsion invisibility of finite-field Kummer charges) and what they cannot overcome (the $\mathsf{\#P}$-hardness/ETH and $\mathsf{PRA}$ barriers for finite-field $\mathrm{TI}_{\mathrm{SL}}$, the transporter bottleneck for Frobenius shear, and the sign/Kummer-class invisibility over $\mathbb{Q}$).

All finite-field cokernel dimensions, Kummer character sum recoveries, Lang cocycles, and integral/real covolume shift identities are verified computationally in `verify_common_quotients_flags.py`. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang ($\mathrm{TI}_{\mathrm{SL}} \le_p \mathrm{TI}$) remains open.

---

## Summary of Results

| Result | Statement | Status |
|---|---|---|
| Thm. 1.1 (Determinantal common-quotient cokernel) | For any $T \in \mathbb{F}_q^{n \times n \times m}$ ($m \ge 3$) and $d, j \ge 1$, $\operatorname{length}(\operatorname{coker} \Phi_{d,j}) = \#X_T(\mathbb{F}_{q^j})$ (smooth or singular), and $\dim_{\mathbb{F}_q}\operatorname{coker}(\Phi_{d,j}^{(e)}) = \#X_T(\mathbb{F}_{q^j})$ for $e \gg 0$ | Unconditional; verified |
| Thm. 1.2 ($\mu_d$-twisted Kummer cokernel & $\Sigma_\chi$) | On $Y_{T,d}: y^d = D_T(x)$ ($d \mid \gcd(n, q-1)$), $\operatorname{length}(\operatorname{coker} \Phi_{Y,\zeta}) = \#\operatorname{Fix}(\sigma_\zeta \circ F)$ and $\widetilde{\Sigma}_\chi(T) = \frac{1}{d}\sum_{\zeta \in \mu_d} \overline{\hat{\chi}(\zeta)}\operatorname{length}(\operatorname{coker}\Phi_{Y,\zeta})$ | Unconditional; verified |
| Prop. 2.1 (Frobenius shear & Lang cocycle) | For $\mathbb{F}_q$-rational strongly rigid $T, T' = g_0 \cdot T$ with $\pi(g_0) = 1$, an $\mathrm{SL}_n(\mathbb{F}_{q^n})^3$-transporter $h$ has Frobenius shear $z_h = h^{-1}F(h) = (\alpha^{q-1}I, \beta^{q-1}I, \gamma^{q-1}I)$ encoding the exact Kummer charge, whereas direct Frobenius shear on $(T, T')$ is trivial | Unconditional; verified |
| Prop. 3.1 (Adelic & scale-invariant flag covolumes) | Exact transformation laws for $h(gW) - h(W)$ (via Plücker adelic norms) and for $\widetilde{h}_T([x]) = \log(|D_T(x)|/\|x\|_2^n)$ under $\mathrm{GL}_n(\mathbb{Q})^3$ | Unconditional; verified |
| Thm. 3.2 (Infimal slice-covolume & $L^2$ height shift) | On tensors with $\mathrm{SL}_n$-semistable $D_T$, $\mathcal{H}_{\mathrm{det}}(T)$ and $\mathcal{H}_{L^2}(T)$ are finite, satisfy $\mathcal{H}((A,B,C)\cdot T) = \mathcal{H}(T) + \log|\det A \det B \det C|$, and differ from $\mathcal{H}_{\mathrm{KN}}(T)$ by $\mathrm{GL}_n(\mathbb{R})^3$-invariants | Unconditional on semistable $D_T$; verified |
| Prop. 4.1 (Barrier preservation) | Neither common-quotient cokernels nor translated-flag covolumes bypass $\mathsf{\#P}$/ETH, $\mathsf{PRA}$, or Kummer torsion invisibility | Unconditional (modulo cited hardness/PRA assumptions) |

---

## 1. Finite-Field Common-Quotient Formalism for 3-Tensors and Determinantal Hypersurfaces

### 1.1 Notation and Action Conventions

Let $\mathbb{F}_q$ be a finite field of cardinality $q = p^r$, and let $T \in \mathbb{F}_q^{n \times n \times m}$ be a 3-tensor with $m \ge 3$ matrix slices $M_1, \dots, M_m \in \operatorname{Mat}_n(\mathbb{F}_q)$. Its linear matrix pencil and determinantal form are
$$
M_T(x) = \sum_{k=1}^m x_k M_k \in \operatorname{Mat}_n\bigl(\mathbb{F}_q[x_1, \dots, x_m]_1\bigr), \qquad D_T(x) = \det M_T(x) \in \mathbb{F}_q[x_1, \dots, x_m]_n.
$$
The group $G = \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_m(\mathbb{F}_q)$ acts on $T$ by $T' = (A, B, C) \cdot T$, where $M_{T'}(x) = A M_T(C^{\mathsf{T}} x) B^{\mathsf{T}}$ and hence
$$
D_{T'}(x) = (\det A)(\det B)\, D_T(C^{\mathsf{T}} x).
$$
(For square tensors $m = n$, we also write $g = (g_1, g_2, g_3)$ when contracting mode $1$, in which case $M_{g \cdot T}(x) = g_2 M_T(g_1^{\mathsf{T}} x) g_3^{\mathsf{T}}$; both conventions are related by permuting modes, and the geometric charge is $\pi(g) = \det g_1 \det g_2 \det g_3 = \det A \det B \det C$.)

Assume $D_T \not\equiv 0$, and let $X_T = V(D_T) \subset \mathbb{P}^{m-1}_{\mathbb{F}_q}$ be the associated determinantal hypersurface of degree $n$, with homogeneous coordinate ring $S(X_T) = \mathbb{F}_q[x_1, \dots, x_m] / (D_T)$.

### 1.2 Joint Evaluation and Common-Quotient Cokernel Length on $X_T$

In the BSD proof (Definition `def:common-quotient`, Examples `iii:gluing` and `iii:graphs`), two evaluation maps from a common space of global sections $H^0(C, \mathcal{L})$ onto fibers $\mathcal{L}_Y$ and $\mathcal{L}_{F^j Y}$ along the diagonal $\Delta$ and the Frobenius graph $\Gamma_{F^j}$ admit a common quotient precisely at the fixed points $Y = F^j Y \in C(\mathbb{F}_{p^j})$, so the total cokernel length equals $\#C(\mathbb{F}_{p^j})$. We transplant this construction directly to $X_T \subset \mathbb{P}^{m-1}_{\mathbb{F}_q}$.

Let $F : X_T \to X_T$ denote the relative $q$-power Frobenius endomorphism (raising homogeneous coordinates to the $q$-th power). For any integers $d \ge 1$ and $j \ge 1$, set $\mathcal{L} = \mathcal{O}_{X_T}(d)$. Then $(F^j)^*\mathcal{L} \cong \mathcal{O}_{X_T}(q^j d)$, and we have the **joint evaluation morphism** of locally free $\mathcal{O}_{X_T}$-modules:
$$
\Phi_{d,j} : H^0(X_T, \mathcal{L}) \otimes_{\mathbb{F}_q} \mathcal{O}_{X_T} \longrightarrow \mathcal{L} \oplus (F^j)^*\mathcal{L}, \qquad f \otimes 1 \longmapsto \bigl(f,\, (F^j)^* f\bigr).
$$
On the geometric fiber at $x \in X_T(\overline{\mathbb{F}_q})$, this is $f \mapsto (f(x), f(F^j x))$.

**Theorem 1.1 (Common-Quotient Cokernel Length for Determinantal Hypersurfaces).**
*Let $X_T = V(D_T) \subset \mathbb{P}^{m-1}_{\mathbb{F}_q}$ ($m \ge 3$) be any determinantal hypersurface (smooth or singular), and let $d \ge 1$, $j \ge 1$. Then:*
1. *(Sheaf-theoretic cokernel length).* *The cokernel sheaf $\mathcal{Q}_{d,j} := \operatorname{coker}(\Phi_{d,j})$ is a finite-length skyscraper sheaf supported on the $\mathbb{F}_{q^j}$-rational points $X_T(\mathbb{F}_{q^j})$, with length $1$ at every geometric point $x \in X_T(\mathbb{F}_{q^j})$. In particular,*
   $$
   \operatorname{length}(\mathcal{Q}_{d,j}) = h^0(X_T, \mathcal{Q}_{d,j}) = \#X_T(\mathbb{F}_{q^j}).
   $$
2. *(Exact finite-dimensional linear-algebraic realization).* *For every integer $e \ge 0$, consider the $\mathbb{F}_q$-linear map on graded pieces of $S(X_T) = \mathbb{F}_q[x_1, \dots, x_m]/(D_T)$:*
   $$
   \Phi_{d,j}^{(e)} : S(X_T)_d \otimes_{\mathbb{F}_q} S(X_T)_e \longrightarrow S(X_T)_{d+e} \oplus S(X_T)_{q^j d + e}, \qquad f \otimes g \longmapsto \bigl(f g,\; f(x_1^{q^j}, \dots, x_m^{q^j})\, g\bigr).
   $$
   *Then for all sufficiently large $e$ (specifically whenever $H^1(X_T, \operatorname{im}(\Phi_{d,j})(e)) = 0$),*
   $$
   \dim_{\mathbb{F}_q} \operatorname{coker}\!\left(\Phi_{d,j}^{(e)}\right) = \#X_T(\mathbb{F}_{q^j}).
   $$

*Proof.*
Base change to $\overline{\mathbb{F}_q}$ commutes with forming $\operatorname{coker}(\Phi_{d,j})$ and preserves its length. Let $x \in X_T(\overline{\mathbb{F}_q})$ be a closed point.

*Case 1: $x \notin X_T(\mathbb{F}_{q^j})$.* Then $x \ne F^j(x)$ as points of $\mathbb{P}^{m-1}(\overline{\mathbb{F}_q})$. Because $m \ge 3$, $H^1(\mathbb{P}^{m-1}, \mathcal{O}(d - n)) = 0$, so the restriction $H^0(\mathbb{P}^{m-1}, \mathcal{O}(d)) \to H^0(X_T, \mathcal{O}_{X_T}(d))$ is surjective. Since $\mathcal{O}_{\mathbb{P}^{m-1}}(d)$ ($d \ge 1$) separates any two distinct points of $\mathbb{P}^{m-1}$, the fiber map $H^0(X_T, \mathcal{L}) \to \mathcal{L}_x \oplus \mathcal{L}_{F^j(x)}$ is surjective. By Nakayama's lemma, $(\Phi_{d,j})_x$ is surjective on stalks, so $(\mathcal{Q}_{d,j})_x = 0$.

*Case 2: $x \in X_T(\mathbb{F}_{q^j})$.* Choose a coordinate $x_0$ (reordering if needed) with $x_0(x) \ne 0$, and write $x = [1 : c_1 : \dots : c_{m-1}]$ with $c_i \in \mathbb{F}_{q^j}$. On the affine open $U = D_+(x_0) \cap X_T$, trivialize $\mathcal{L} = \mathcal{O}_{X_T}(d)$ by $s_0 = x_0^d$ and $(F^j)^*\mathcal{L} = \mathcal{O}_{X_T}(q^j d)$ by $(F^j)^* s_0 = x_0^{q^j d}$. Let $u_i = x_i / x_0 \in \mathcal{O}_{X_T}(U)$ ($1 \le i \le m-1$). Since $s_0$ and $x_0^{d-1} x_i$ lie in $H^0(X_T, \mathcal{L})$ with $\mathbb{F}_q$-coefficients, the stalk image $\operatorname{im}(\Phi_{d,j})_x \subset \mathcal{O}_{X_T, x} \oplus \mathcal{O}_{X_T, x}$ contains $(1, 1)$ and $(u_i, u_i^{q^j})$ for all $1 \le i \le m-1$. Set $v_i := u_i - c_i \in \mathfrak{m}_x$. Because $c_i \in \mathbb{F}_{q^j}$, we have $c_i^{q^j} = c_i$ and hence
$$
(v_i, v_i^{q^j}) = (u_i, u_i^{q^j}) - c_i(1, 1) \in \operatorname{im}(\Phi_{d,j})_x.
$$
Subtracting $v_i \cdot (1, 1)$ (using the $\mathcal{O}_{X_T, x}$-module structure) yields
$$
\bigl(0,\; v_i^{q^j} - v_i\bigr) = \bigl(0,\; v_i (v_i^{q^j - 1} - 1)\bigr) \in \operatorname{im}(\Phi_{d,j})_x.
$$
Since $v_i \in \mathfrak{m}_x$ and $q^j - 1 \ge 1$, the element $v_i^{q^j - 1} - 1$ is a unit in the local ring $\mathcal{O}_{X_T, x}$. Multiplying by its inverse gives $(0, v_i) \in \operatorname{im}(\Phi_{d,j})_x$ for every $i = 1, \dots, m-1$. As $v_1, \dots, v_{m-1}$ generate $\mathfrak{m}_x$, we have $(0, \mathfrak{m}_x) \subseteq \operatorname{im}(\Phi_{d,j})_x$. Conversely, on every $\mathbb{F}_q$-basis monomial $u^\alpha$, we have $(u^\alpha)^{q^j} \equiv c^{\alpha q^j} = c^\alpha \equiv u^\alpha \pmod{\mathfrak{m}_x}$, and since $\Phi_{d,j}$ is $\overline{\mathbb{F}_q}$-linear on $H^0(X_T, \mathcal{L}) \otimes_{\mathbb{F}_q} \overline{\mathbb{F}_q}$, every pair $(a, b) \in \operatorname{im}(\Phi_{d,j})_x$ satisfies $a \equiv b \pmod{\mathfrak{m}_x}$. Hence
$$
\operatorname{im}(\Phi_{d,j})_x = \bigl\{(a, b) \in \mathcal{O}_{X_T, x}^{\oplus 2} : a \equiv b \pmod{\mathfrak{m}_x}\bigr\},
$$
so $(\mathcal{Q}_{d,j})_x \cong \mathcal{O}_{X_T, x}/\mathfrak{m}_x \cong \kappa(x)$ has length $1$ — regardless of whether $x$ is a smooth or singular point of $X_T$. Summing over $x \in X_T(\mathbb{F}_{q^j})$ proves (1).

For (2), twist the exact sequence $0 \to \operatorname{im}(\Phi_{d,j}) \to \mathcal{O}_{X_T}(d) \oplus \mathcal{O}_{X_T}(q^j d) \to \mathcal{Q}_{d,j} \to 0$ by $\mathcal{O}_{X_T}(e)$. By Serre vanishing, $H^1(X_T, \operatorname{im}(\Phi_{d,j})(e)) = 0$ and $H^1(X_T, \ker(\Phi_{d,j})(e)) = 0$ for all $e \gg 0$. Since $S(X_T)_k = H^0(X_T, \mathcal{O}_{X_T}(k))$ for all $k \ge 0$ (as $H^1(\mathbb{P}^{m-1}, \mathcal{O}(k-n)) = 0$ for $m \ge 3$), taking global sections yields $\operatorname{coker}(\Phi_{d,j}^{(e)}) \cong H^0(X_T, \mathcal{Q}_{d,j}(e)) \cong H^0(X_T, \mathcal{Q}_{d,j})$, whose $\mathbb{F}_q$-dimension is $\#X_T(\mathbb{F}_{q^j})$. $\blacksquare$

### 1.3 Cyclic Kummer Covers and the $\chi$-Twisted Common-Quotient Formula for $\Sigma_\chi(T)$

Now specialize to square $n \times n \times n$ tensors $T \in \mathbb{F}_q^{n \times n \times n}$ with $\gamma = \gcd(n, q-1) > 1$, and let $\chi : \mathbb{F}_q^\times \to \mathbb{C}^\times$ be a nontrivial multiplicative character of order $d \mid \gamma$ (extended by $\chi(0) = 0$). Recall the projective and affine Kummer character sums:
$$
\widetilde{\Sigma}_\chi(T) = \sum_{p \in \mathbb{P}^{n-1}(\mathbb{F}_q)} \chi\bigl(D_T(x_p)\bigr), \qquad \Sigma_\chi(T) = \sum_{x \in \mathbb{F}_q^n} \chi\bigl(D_T(x)\bigr) = (q-1)\,\widetilde{\Sigma}_\chi(T).
$$
Set $k := n/d \in \mathbb{Z}_{\ge 1}$, and define the **cyclic Kummer cover** $\pi : Y_{T,d} \to \mathbb{P}^{n-1}_{\mathbb{F}_q}$ of degree $d$ branched along $X_T$ inside weighted projective space $\mathbb{P}(1^n, k)$ by
$$
Y_{T,d} : \quad y^d = D_T(x_1, \dots, x_n), \qquad \deg(x_i) = 1,\; \deg(y) = k.
$$
(When $d = n$, e.g. $n = 3$, $d = 3$, we have $k = 1$, so $Y_{T,3} \subset \mathbb{P}^3$ is an ordinary cubic surface.)

The group $\mu_d(\mathbb{F}_q) = \{\zeta \in \mathbb{F}_q^\times : \zeta^d = 1\}$ acts on $Y_{T,d}$ by deck transformations $\sigma_\zeta(x, y) = (x, \zeta y)$. Because $d \mid (q-1)$ and $\chi^d = 1$, there is a unique faithful character $\hat{\chi} : \mu_d(\mathbb{F}_q) \to \mathbb{C}^\times$ such that $\chi(a) = \hat{\chi}(a^{(q-1)/d})$ for all $a \in \mathbb{F}_q^\times$.

For each $\zeta \in \mu_d(\mathbb{F}_q)$, consider the **$\zeta$-twisted Frobenius** $\sigma_\zeta \circ F : Y_{T,d} \to Y_{T,d}$, $(x, y) \mapsto (x^q, \zeta y^q)$, and fix a very ample $\mathbb{F}_q$-rational line bundle $\mathcal{L}$ on $Y_{T,d}$ (for instance $\mathcal{L} = \mathcal{O}_{Y_{T,d}}(k)$, or $\mathcal{O}_{Y_{T,d}}(1)$ when $k = 1$). Define the **$\zeta$-twisted joint evaluation morphism**:
$$
\Phi_{Y, \zeta} : H^0(Y_{T,d}, \mathcal{L}) \otimes_{\mathbb{F}_q} \mathcal{O}_{Y_{T,d}} \longrightarrow \mathcal{L} \oplus (\sigma_\zeta \circ F)^* \mathcal{L}.
$$

**Theorem 1.2 ($\chi$-Twisted Common-Quotient Representation of $\Sigma_\chi(T)$).**
*For every $T \in \mathbb{F}_q^{n \times n \times n}$, every $d \mid \gcd(n, q-1)$ with $d \ge 2$, and every character $\chi$ of order $d$:*
1. *For each $\zeta \in \mu_d(\mathbb{F}_q)$, the cokernel of $\Phi_{Y, \zeta}$ is a skyscraper sheaf supported on $\operatorname{Fix}(\sigma_\zeta \circ F)$ with length $1$ at every fixed point, and its total length is*
   $$
   N_\zeta(T) := \operatorname{length}\bigl(\operatorname{coker} \Phi_{Y, \zeta}\bigr) = \#\operatorname{Fix}(\sigma_\zeta \circ F) = \#X_T(\mathbb{F}_q) + d \cdot \#\Bigl\{p \in \mathbb{P}^{n-1}(\mathbb{F}_q) \setminus X_T(\mathbb{F}_q) : D_T(x_p)^{(q-1)/d} = \zeta^{-1}\Bigr\}.
   $$
2. *The projective and affine Kummer character sums are exact $\mu_d$-Fourier transforms of these common-quotient cokernel lengths:*
   $$
   \widetilde{\Sigma}_\chi(T) = \frac{1}{d} \sum_{\zeta \in \mu_d(\mathbb{F}_q)} \overline{\hat{\chi}(\zeta)}\, \operatorname{length}\bigl(\operatorname{coker} \Phi_{Y, \zeta}\bigr), \qquad
   \Sigma_\chi(T) = \frac{q-1}{d} \sum_{\zeta \in \mu_d(\mathbb{F}_q)} \overline{\hat{\chi}(\zeta)}\, \operatorname{length}\bigl(\operatorname{coker} \Phi_{Y, \zeta}\bigr).
   $$

*Proof.*
For (1), note that $d(\sigma_\zeta \circ F) = d\sigma_\zeta \circ dF = 0$ on Zariski tangent spaces, so the exact same local-ring argument as in Theorem 1.1 shows that $\operatorname{coker}(\Phi_{Y,\zeta})$ has stalk $0$ off $\operatorname{Fix}(\sigma_\zeta \circ F)$ and stalk $\kappa(z)$ of length $1$ at every geometric point $z \in \operatorname{Fix}(\sigma_\zeta \circ F)$. A geometric point $z = [x : y] \in Y_{T,d}(\overline{\mathbb{F}_q})$ satisfies $(\sigma_\zeta \circ F)(z) = z$ iff $[x] = [x^q] \in \mathbb{P}^{n-1}(\mathbb{F}_q)$ and, upon choosing an $\mathbb{F}_q$-rational representative $x \in \mathbb{F}_q^n \setminus \{0\}$, we have $\zeta y^q = y$.
- If $D_T(x) = 0$ (so $[x] \in X_T(\mathbb{F}_q)$), then $y = 0$ is the unique solution, giving $1$ fixed point per point of $X_T(\mathbb{F}_q)$.
- If $D_T(x) \ne 0$, then $y \ne 0$ and $\zeta y^q = y \iff y^{q-1} = \zeta^{-1}$. Since $y^d = D_T(x) \in \mathbb{F}_q^\times$, we have $y^{q-1} = (y^d)^{(q-1)/d} = D_T(x)^{(q-1)/d}$. Thus every one of the $d$ distinct roots $y \in \overline{\mathbb{F}_q}^\times$ of $y^d = D_T(x)$ is fixed by $\sigma_\zeta \circ F$ if $D_T(x)^{(q-1)/d} = \zeta^{-1}$, and none are fixed otherwise.

This proves the formula for $N_\zeta(T)$. For (2), multiply by $\overline{\hat{\chi}(\zeta)} = \hat{\chi}(\zeta^{-1})$ and sum over $\zeta \in \mu_d(\mathbb{F}_q)$. Because $\chi$ is nontrivial, $\sum_{\zeta \in \mu_d} \overline{\hat{\chi}(\zeta)} = 0$, annihilating the $\#X_T(\mathbb{F}_q)$ term. Each $p \in \mathbb{P}^{n-1}(\mathbb{F}_q) \setminus X_T(\mathbb{F}_q)$ contributes $d \cdot \hat{\chi}(D_T(x_p)^{(q-1)/d}) = d \cdot \chi(D_T(x_p))$, and dividing by $d$ gives $\widetilde{\Sigma}_\chi(T)$. $\blacksquare$

---

## 2. Linear-Algebraic Frobenius Shear, Lang Cocycles, and the $\mathbb{F}_q$-Rational Obstruction

In the BSD proof, Frobenius graphs of different powers interact via **Frobenius shear** on a common quotient. We examine the exact linear-algebraic counterpart for the slice evaluation map of a 3-tensor $T \in \overline{\mathbb{F}_q}^{n \times n \times m}$,
$$
M_T : V_3^* \longrightarrow \operatorname{Hom}(V_2^*, V_1) \cong \operatorname{Mat}_n(\overline{\mathbb{F}_q}), \qquad x \longmapsto M_T(x) = \sum_{k=1}^m x_k M_k.
$$
For $j \ge 1$, let $T^{(q^j)}$ denote the entrywise $q^j$-power Frobenius twist of $T$, with slices $M_k^{(q^j)}$, and define the **Frobenius-sheared joint slice evaluation**
$$
\Psi_{T, j} : V_3^* \longrightarrow \operatorname{Mat}_n \oplus \operatorname{Mat}_n, \qquad x \longmapsto \bigl(M_T(x),\, M_{T^{(q^j)}}(x)\bigr).
$$

**Proposition 2.1 (Frobenius Shear, Kummer Lang Cocycles, and the $\mathbb{F}_q$-Rational Triviality Obstruction).**
*Let $T, T' \in \mathbb{F}_q^{n \times n \times n}$ be $\mathbb{F}_q$-rational 3-tensors, and suppose $T$ is strongly rigid over $\overline{\mathbb{F}_q}$, i.e., $\operatorname{Aut}(T)(\overline{\mathbb{F}_q}) = Z(\overline{\mathbb{F}_q}) = \{(\alpha I_n, \beta I_n, \gamma I_n) : \alpha\beta\gamma = 1\}$.*
1. *(Direct Frobenius shear on $\mathbb{F}_q$-rational tensors is trivial).* *Because $T^{(q^j)} = T$ and $(T')^{(q^j)} = T'$ for all $j \ge 1$, the joint slice evaluation $\Psi_{T,j}(x) = (M_T(x), M_T(x))$ has image equal to the diagonal $\Delta(\operatorname{im} M_T)$ and maximal common quotient $\operatorname{im} M_T$ itself. In particular, Frobenius shear applied directly to $T$ or $(T, T')$ produces zero information distinguishing $\mathrm{SL}_n(\mathbb{F}_q)^3$-orbits within a $\mathrm{GL}_n(\mathbb{F}_q)^3$-orbit.*
2. *(Lifting through an $\mathbb{F}_{q^n}$-transporter recovers the exact Kummer cocycle).* *Suppose $T' = g_0 \cdot T$ for some $g_0 = (g_{0,1}, g_{0,2}, g_{0,3}) \in \mathrm{GL}_n(\mathbb{F}_q)^3$ with geometric charge $\pi(g_0) = d_1 d_2 d_3 = 1$ ($d_i = \det g_{0,i} \in \mathbb{F}_q^\times$). Then:*
   - *There exists an $\mathrm{SL}_n(\mathbb{F}_{q^n})^3$-transporter $h = (\alpha I_n, \beta I_n, \gamma I_n)\, g_0 \in \mathrm{SL}_n(\mathbb{F}_{q^n})^3$ with $h \cdot T = T'$, where $\alpha, \beta \in \mathbb{F}_{q^n}^\times$ satisfy $\alpha^n = d_1^{-1}$, $\beta^n = d_2^{-1}$, and $\gamma := (\alpha\beta)^{-1} \in \mathbb{F}_{q^n}^\times$.*
   - *Its **Frobenius shear (Lang cocycle)** $z_h := h^{-1} F(h) \in Z_{\mathrm{SL}}(\overline{\mathbb{F}_q}) = \{(\zeta_1 I_n, \zeta_2 I_n, \zeta_3 I_n) : \zeta_i^n = 1,\, \zeta_1\zeta_2\zeta_3 = 1\}$ is given explicitly by*
     $$
     z_h = \bigl(\alpha^{q-1} I_n,\; \beta^{q-1} I_n,\; \gamma^{q-1} I_n\bigr).
     $$
   - *Under the Kummer isomorphism $H^1(\operatorname{Gal}(\overline{\mathbb{F}_q}/\mathbb{F}_q), Z_{\mathrm{SL}}) \cong (\mathbb{F}_q^\times / (\mathbb{F}_q^\times)^n)^2$, the cohomology class $[z_h]$ equals the exact Kummer charge $([d_1^{-1}], [d_2^{-1}])$. In particular, whenever $d \mid \gamma = \gcd(n, q-1)$ and $\alpha_0 = \alpha^{n/d}$, the scalar $\alpha_0^{q-1} = (d_1^{-1})^{(q-1)/d} \in \mu_d(\mathbb{F}_q)$ is literally the $d$-th power Kummer symbol of $d_1^{-1}$, and $T \cong_{\mathrm{SL}_n(\mathbb{F}_q)^3} T'$ if and only if $[z_h] = 1$ (equivalently $z_h = 1$ when $n \mid (q-1)$, or $\alpha^{q-1}, \beta^{q-1}$ are coboundaries in $\mu_n(\overline{\mathbb{F}_q})$).*

*Proof.*
Part (1) is immediate from $M_{T^{(q^j)}} = M_T$ when $T \in \mathbb{F}_q^{n \times n \times n}$.

For Part (2), every $a \in \mathbb{F}_q^\times$ is an $n$-th power in $\mathbb{F}_{q^n}^\times$. Indeed, for each prime $\ell \mid n$, if $\ell \nmid (q-1)$ then $\ell$-th powers are already surjective on $\mathbb{F}_q^\times$; if $\ell \mid (q-1)$ (and for $\ell = 2$ with $q \equiv 3 \pmod 4$, noting that $2 \mid n$ gives $4 \mid (q^2 - 1) \mid (q^n - 1)$), the lifting-the-exponent lemma yields $v_\ell((q^n - 1)/(q - 1)) \ge v_\ell(n)$, so $n \mid (q^n - 1)/(q - 1) \cdot \prod_{\ell \nmid (q-1)} \ell^{v_\ell(n)}$ and hence every element of $\mathbb{F}_q^\times$ has order dividing $(q^n - 1)/n$, i.e., lies in $(\mathbb{F}_{q^n}^\times)^n$. Thus there exist $\alpha, \beta \in \mathbb{F}_{q^n}^\times$ with $\alpha^n = d_1^{-1}$ and $\beta^n = d_2^{-1}$. Setting $\gamma := (\alpha\beta)^{-1} \in \mathbb{F}_{q^n}^\times$, we obtain $\alpha\beta\gamma = 1$ and $\gamma^n = \alpha^{-n}\beta^{-n} = d_1 d_2 = d_3^{-1}$ (using $d_1 d_2 d_3 = 1$). Hence $h := (\alpha I_n, \beta I_n, \gamma I_n) g_0 \in \mathrm{SL}_n(\mathbb{F}_{q^n})^3$ satisfies $h \cdot T = (\alpha\beta\gamma) (g_0 \cdot T) = T'$.

Applying the entrywise $q$-power Frobenius $F$ and using $F(g_0) = g_0$, we compute
$$
z_h = h^{-1} F(h) = g_0^{-1} (\alpha^{-1} I_n, \beta^{-1} I_n, \gamma^{-1} I_n) (\alpha^q I_n, \beta^q I_n, \gamma^q I_n) g_0 = (\alpha^{q-1} I_n, \beta^{q-1} I_n, \gamma^{q-1} I_n),
$$
since scalar matrices are central. Changing the choice of $\mathrm{SL}_n(\overline{\mathbb{F}_q})^3$-transporter $h \mapsto h \cdot u$ for $u \in \operatorname{Aut}_{\mathrm{SL}}(T)(\overline{\mathbb{F}_q}) = Z_{\mathrm{SL}}(\overline{\mathbb{F}_q})$ modifies $z_h$ by the coboundary $u^{-1} z_h F(u)$, leaving $[z_h] \in H^1(\operatorname{Gal}(\overline{\mathbb{F}_q}/\mathbb{F}_q), Z_{\mathrm{SL}})$ invariant. By Hilbert's Theorem 90 / Kummer theory, $[z_h] = 1$ iff $z_h = u F(u)^{-1}$ for some $u \in Z_{\mathrm{SL}}(\overline{\mathbb{F}_q})$, iff $h u \in \mathrm{SL}_n(\mathbb{F}_q)^3$ is an $\mathbb{F}_q$-rational $\mathrm{SL}_n^3$-transporter, iff $d_1, d_2 \in (\mathbb{F}_q^\times)^n$. $\blacksquare$

**Remark 2.2 (Link to Kummer Conservation under Change of Scalars).**
Proposition 2.1 gives the cohomological reason behind the Kummer conservation law (`SpecialLinearChargeUnderChangeOfScalars`, Results 3 and 8): base change from $\mathbb{F}_q$ to $\mathbb{F}_{q^n}$ annihilates the Kummer part $(\mathbb{F}_q^\times / (\mathbb{F}_q^\times)^n)^2$ precisely because it supplies the $\mathrm{SL}_n(\mathbb{F}_{q^n})^3$-transporter $h$. Recovering the Kummer charge from Frobenius shear $z_h = h^{-1} F(h)$ requires possessing $h$ itself — i.e., solving $\mathrm{TI}_{\mathrm{SL}}$ search over $\mathbb{F}_{q^n}$ (equivalently $\mathrm{TI}$ search over $\mathbb{F}_q$). Without an explicit transporter, Frobenius acts trivially on $(T, T')$ and cannot separate Kummer classes.

---

## 3. Translated-Flag Arakelov Covolume and Height Functionals over $\mathbb{Q}$ and $\mathbb{R}$

### 3.1 Arakelov Covolume of Rational Subspaces and Vanishing Flags

Following the BSD proof (Section `sec:overview-upper`, "The height of a space of sections"), endow $\mathbb{R}^N$ with the standard Euclidean norm $\|\cdot\|_2$. For a $k$-dimensional rational subspace $W \subset \mathbb{Q}^N$, its **arithmetic height** (negative Arakelov degree) is
$$
h(W) := -\widehat{\deg}(W) := \log \operatorname{covol}_{W_\mathbb{R}}\bigl(W \cap \mathbb{Z}^N\bigr) = \frac{1}{2} \log \det(B^{\mathsf{T}} B),
$$
where the columns of $B \in \mathbb{Z}^{N \times k}$ form a $\mathbb{Z}$-basis of $W \cap \mathbb{Z}^N$. For a hyperplane $W_x = \{a \in \mathbb{Q}^N : a^{\mathsf{T}} x = 0\}$ cut out by a primitive integer vector $x \in \mathbb{Z}^N_{\mathrm{prim}}$, we have the exact identity $h(W_x) = \log \|x\|_2$.

For a 3-tensor $T \in \mathbb{Z}^{n \times n \times n}$ (or $\mathbb{Q}^{n \times n \times n}$), each rational slice line $[x] \in \mathbb{P}^{n-1}(\mathbb{Q})$ (represented by $x \in \mathbb{Z}^n_{\mathrm{prim}}$) defines two natural flag structures:
1. **The vanishing flag on $H^0(\mathbb{P}^{n-1}, \mathcal{O}(d)) = \operatorname{Sym}^d(\mathbb{Q}^n)^*$:**
   $$
   F_x^k(d) := H^0\bigl(\mathbb{P}^{n-1}, \mathcal{I}_{[x]}^k(d)\bigr) = \bigl\{f \in \mathbb{Q}[X_1, \dots, X_n]_d : \partial^\alpha f(x) = 0 \ \forall |\alpha| < k\bigr\} \qquad (0 \le k \le d+1).
   $$
   In degree $d = 1$, $F_x^1(1) = W_x$ has $h(F_x^1(1)) = \log \|x\|_2$. Under $T' = (A, B, C) \cdot T$ with $(A, B, C) \in \mathrm{GL}_n(\mathbb{Q})^3$, the slice coordinate transforms by $x \mapsto C^{-\mathsf{T}} x$, translating the flag via $F_x^k(d) \mapsto F_{C^{-\mathsf{T}} x}^k(d) = \operatorname{Sym}^d(C) \cdot F_x^k(d)$.
2. **The slice-image lattice $\Lambda_T(x) := M_T(x)\mathbb{Z}^n \subset \mathbb{Q}^n$** (when $D_T(x) \ne 0$, with Euclidean covolume $\operatorname{covol}(\Lambda_T(x)) = |D_T(x)|$, and more generally the kernel/image flag $0 \subset \ker M_T(x) \subset \mathbb{Q}^n$ and $0 \subset \operatorname{im} M_T(x) \subset \mathbb{Q}^n$ on $X_T$).

### 3.2 Exact Adelic and Scale-Invariant Covolume Transformation Laws

**Proposition 3.1 (Adelic Subspace Covolume and Scale-Invariant Slice Height Transformation).**
1. *(Exact adelic covolume formula).* *Let $W \subset \mathbb{Q}^N$ be a $k$-dimensional subspace with any $\mathbb{Q}$-basis $w_1, \dots, w_k$, and let $\omega = w_1 \wedge \dots \wedge w_k \in \bigwedge^k \mathbb{Q}^N$. Then*
   $$
   \operatorname{covol}_{W_\mathbb{R}}(W \cap \mathbb{Z}^N) = \|\omega\|_\infty \prod_{p} \|\omega\|_p,
   $$
   *where $\|\omega\|_\infty$ is the Euclidean Plücker norm and $\|\omega\|_p = \max_I |\omega_I|_p$ is the $p$-adic Gauss norm. Consequently, for every $g \in \mathrm{GL}_N(\mathbb{Q})$,*
   $$
   h(gW) - h(W) = \log \frac{\|(\bigwedge^k g)\omega\|_\infty}{\|\omega\|_\infty} + \sum_{p} \log \frac{\|(\bigwedge^k g)\omega\|_p}{\|\omega\|_p}.
   $$
   *In particular, when $k = N$, $\log \operatorname{covol}(g\mathbb{Z}^N) = \log |\det g|$ (Archimedean shift), while for $g \in \mathrm{GL}_N(\mathbb{Z})$ all $p$-adic terms vanish.*
2. *(Scale-invariant slice height).* *For $T \in \mathbb{Q}^{n \times n \times n}$ and $[x] \in \mathbb{P}^{n-1}(\mathbb{Q}) \setminus X_T(\mathbb{Q})$ represented by $x \in \mathbb{Z}^n_{\mathrm{prim}}$, define the scale-invariant slice height combining the slice-image covolume and the hyperplane flag height:*
   $$
   \widetilde{h}_T([x]) := \log \operatorname{covol}\bigl(\Lambda_T(x)\bigr) - n\, h(W_x) = \log \frac{|D_T(x)|}{\|x\|_2^n}.
   $$
   *Under $T' = (A, B, C) \cdot T$ with $(A, B, C) \in \mathrm{GL}_n(\mathbb{Q})^3$, for $x' = C^{-\mathsf{T}} x$,*
   $$
   \widetilde{h}_{T'}([C^{-\mathsf{T}} x]) - \widetilde{h}_T([x]) = \log |\det A \det B| - n \log \frac{\|C^{-\mathsf{T}} x\|_2}{\|x\|_2}.
   $$

*Proof.*
For (1), if $w_1, \dots, w_k$ is a $\mathbb{Z}$-basis of $W \cap \mathbb{Z}^N$, then $\omega \in \bigwedge^k \mathbb{Z}^N$ is primitive (gcd of Plücker coordinates equals $1$), so $\|\omega\|_p = 1$ for all $p$ and $\|\omega\|_\infty = \det(B^{\mathsf{T}} B)^{1/2} = \operatorname{covol}(W \cap \mathbb{Z}^N)$. Any other $\mathbb{Q}$-basis changes $\omega$ by a nonzero rational scalar $c \in \mathbb{Q}^\times$, and the product formula $|c|_\infty \prod_p |c|_p = 1$ preserves $\|\omega\|_\infty \prod_p \|\omega\|_p$. Applying this to $gw_1, \dots, gw_k$ gives the transformation law.

For (2), $\widetilde{h}_T([x])$ is homogeneous of degree $0$ in $x$, so it is independent of scaling $x$. Using $D_{T'}(C^{-\mathsf{T}} x) = (\det A)(\det B) D_T(x)$ immediately yields
$$
\widetilde{h}_{T'}([C^{-\mathsf{T}} x]) - \widetilde{h}_T([x]) = \log \frac{|\det A \det B|\, |D_T(x)|}{\|C^{-\mathsf{T}} x\|_2^n} - \log \frac{|D_T(x)|}{\|x\|_2^n} = \log |\det A \det B| - n \log \frac{\|C^{-\mathsf{T}} x\|_2}{\|x\|_2}. \quad \blacksquare
$$

### 3.3 Infimal Arakelov Slice-Covolume Height and Exact Connection to Kempf–Ness Capacity

To absorb the slice-coordinate distortion $-n \log(\|C^{-\mathsf{T}} x\|_2 / \|x\|_2)$ into an exact additive shift in $|\det A \det B \det C|$, we average $\widetilde{h}_T([x])$ over the unit sphere $S^{n-1} \subset \mathbb{R}^n$ (with normalized Haar probability measure $d\sigma$) and minimize over $\mathrm{SL}_n^{\pm}(\mathbb{R})^3 = \{(s_1, s_2, s_3) \in \mathrm{GL}_n(\mathbb{R})^3 : |\det s_i| = 1\}$ — the direct tensor analogue of the optimal-flag height functional in the BSD proof and of Kempf–Ness capacity in `SpecialLinearTensorIsomorphismOverInfiniteFields`.

For any $T \in \mathbb{R}^{n \times n \times n}$, define three height functionals:
$$
\mathcal{H}_{\mathrm{det}}(T) := \inf_{s \in \mathrm{SL}_n^{\pm}(\mathbb{R})^3} \int_{S^{n-1}} \widetilde{h}_{s \cdot T}([x])\, d\sigma(x) = \inf_{s_3 \in \mathrm{SL}_n^{\pm}(\mathbb{R})} \int_{S^{n-1}} \log |D_T(s_3^{\mathsf{T}} x)|\, d\sigma(x),
$$
$$
\mathcal{H}_{L^2}(T) := \inf_{s \in \mathrm{SL}_n^{\pm}(\mathbb{R})^3} \log \|D_{s \cdot T}\|_{L^2(S^{n-1})} = \inf_{s_3 \in \mathrm{SL}_n^{\pm}(\mathbb{R})} \frac{1}{2} \log \int_{S^{n-1}} |D_T(s_3^{\mathsf{T}} x)|^2\, d\sigma(x),
$$
$$
\mathcal{H}_{\mathrm{KN}}(T) := \frac{n}{2} \log \operatorname{cap}(T) = \frac{n}{2} \inf_{s \in \mathrm{SL}_n^{\pm}(\mathbb{R})^3} \log \|s \cdot T\|_F^2.
$$

**Theorem 3.2 (Exact Additive Determinant-Shift Law and Kempf–Ness Comparison).**
*Let $T \in \mathbb{R}^{n \times n \times n}$ be a 3-tensor whose determinantal form $D_T \in \operatorname{Sym}^n(\mathbb{R}^n)^*$ is $\mathrm{SL}_n(\mathbb{C})$-semistable (which holds whenever $X_T$ is smooth of degree $n \ge 3$, and for Zariski-generic $T$).*
1. *(Finiteness and Mahler–$L^2$ equivalence).* *There exists a universal constant $C_n > 0$ depending only on $n$ such that*
   $$
   -\infty < \mathcal{H}_{L^2}(T) - C_n \le \mathcal{H}_{\mathrm{det}}(T) \le \mathcal{H}_{L^2}(T) < +\infty,
   $$
   *and $\mathcal{H}_{\mathrm{KN}}(T) \in \mathbb{R}$ is likewise finite.*
2. *(Exact additive height shift under $\mathrm{GL}_n(\mathbb{R})^3$).* *For every $g = (A, B, C) \in \mathrm{GL}_n(\mathbb{R})^3$ and every $\mathcal{H} \in \{\mathcal{H}_{\mathrm{det}},\, \mathcal{H}_{L^2},\, \mathcal{H}_{\mathrm{KN}}\}$,*
   $$
   \mathcal{H}\bigl((A, B, C) \cdot T\bigr) = \mathcal{H}(T) + \log |\det A \det B \det C|.
   $$
3. *(Induced $\mathrm{GL}_n(\mathbb{R})^3$-invariants).* *The differences $\mathcal{H}_{\mathrm{det}}(T) - \mathcal{H}_{\mathrm{KN}}(T)$ and $\mathcal{H}_{L^2}(T) - \mathcal{H}_{\mathrm{KN}}(T)$ are $\mathrm{GL}_n(\mathbb{R})^3$-invariant functions on the $\mathrm{SL}_n$-semistable locus of $D_T$.*
4. *(Non-Archimedean $p$-adic counterpart).* *For $T \in \mathbb{Q}^{n \times n \times n}$ with semistable $D_T$ and any prime $p$, the $p$-adic slice-covolume height $\mathcal{H}_{\mathrm{det}, p}(T) := \inf_{s \in \mathrm{SL}_n(\mathbb{Q}_p)^3} \sup_{x \in \mathbb{Z}_p^n} \log_p |D_{s \cdot T}(x)|_p$ is finite and satisfies*
   $$
   \mathcal{H}_{\mathrm{det}, p}\bigl((A, B, C) \cdot T\bigr) = \mathcal{H}_{\mathrm{det}, p}(T) - v_p(\det A \det B \det C).
   $$

*Proof.*
For (1), by Jensen's inequality, for every nonzero homogeneous polynomial $P \in \operatorname{Sym}^n(\mathbb{R}^n)^*$,
$$
\int_{S^{n-1}} \log |P(x)|\, d\sigma(x) = \frac{1}{2} \int_{S^{n-1}} \log |P(x)|^2\, d\sigma(x) \le \frac{1}{2} \log \int_{S^{n-1}} |P(x)|^2\, d\sigma(x) = \log \|P\|_{L^2(S^{n-1})}.
$$
Conversely, by the Carbery–Wright anticoncentration inequality for degree-$n$ polynomials on $S^{n-1}$ (or compactness of the unit sphere $\{P \in \operatorname{Sym}^n(\mathbb{R}^n)^* : \|P\|_{L^2(S^{n-1})} = 1\}$ together with $L^1$-continuity of the Mahler log-integral), there is a constant $C_n > 0$ depending only on $n$ such that $\int_{S^{n-1}} \log(|P(x)|/\|P\|_{L^2(S^{n-1})})\, d\sigma(x) \ge -C_n$ for all nonzero $P \in \operatorname{Sym}^n(\mathbb{R}^n)^*$. Taking the infimum over $s_3 \in \mathrm{SL}_n^{\pm}(\mathbb{R})$ gives $\mathcal{H}_{L^2}(T) - C_n \le \mathcal{H}_{\mathrm{det}}(T) \le \mathcal{H}_{L^2}(T)$. By the Kempf–Ness / Hilbert–Mumford criterion, $\inf_{s_3 \in \mathrm{SL}_n(\mathbb{C})} \|D_T \circ s_3^{\mathsf{T}}\|_{L^2} > 0$ iff $D_T$ is $\mathrm{SL}_n(\mathbb{C})$-semistable, so $\mathcal{H}_{L^2}(T) > -\infty$; moreover, since $D_T$ is $\mathrm{SL}_n^3$-invariant up to scaling and semistable, $T$ itself is $\mathrm{SL}_n(\mathbb{C})^3$-semistable, so $\operatorname{cap}(T) > 0$ and $\mathcal{H}_{\mathrm{KN}}(T) > -\infty$.

For (2), factor $A = |\det A|^{1/n} A_0$, $B = |\det B|^{1/n} B_0$, $C = |\det C|^{1/n} C_0$ with $A_0, B_0, C_0 \in \mathrm{SL}_n^{\pm}(\mathbb{R})$. Then for any $s = (s_1, s_2, s_3) \in \mathrm{SL}_n^{\pm}(\mathbb{R})^3$,
$$
s \cdot \bigl((A, B, C) \cdot T\bigr) = |\det A \det B \det C|^{1/n} \cdot \bigl((s_1 A_0, s_2 B_0, s_3 C_0) \cdot T\bigr).
$$
Taking the $n \times n$ determinant scales $D_T$ by $(|\det A \det B \det C|^{1/n})^n = |\det A \det B \det C|$. Because right multiplication by $(A_0, B_0, C_0)$ is a bijection on $\mathrm{SL}_n^{\pm}(\mathbb{R})^3$, taking $\log$ and the infimum over $s \in \mathrm{SL}_n^{\pm}(\mathbb{R})^3$ adds $\log |\det A \det B \det C|$ to each of $\mathcal{H}_{\mathrm{det}}$, $\mathcal{H}_{L^2}$, and $\mathcal{H}_{\mathrm{KN}}$.

Part (3) follows immediately from Part (2), and Part (4) follows by the same scaling argument over $\mathbb{Q}_p$ (using the $p$-adic Kempf–Ness / Bruhat–Tits finiteness of $\operatorname{cap}_p$ on semistable forms, as in `SpecialLinearTensorIsomorphismOverInfiniteFields`, Result 6). $\blacksquare$

---

## 4. What This Method Can and Cannot Do

We summarize honestly the positive capabilities and exact structural barriers of transplanting common quotients, Frobenius shear, and translated-flag covolumes to $\mathrm{TI}_{\mathrm{SL}}$.

### 4.1 What the Method Can Do

1. **Deciding $|\det A \det B \det C| = 1$ over $\mathbb{R}$ and $\mathbb{Q}$ without a transporter.** On any pair $(T, T')$ of isomorphic tensors over $\mathbb{R}$ or $\mathbb{Q}$ with $\mathrm{SL}_n$-semistable $D_T$, Theorem 3.2(2) shows that the height shift $\mathcal{H}(T') - \mathcal{H}(T) = \log |\det A \det B \det C|$ (for $\mathcal{H} \in \{\mathcal{H}_{\mathrm{det}}, \mathcal{H}_{L^2}, \mathcal{H}_{\mathrm{KN}}\}$) determines the exact Archimedean modulus $|\pi(g)|$ of any transporter $g = (A, B, C)$ purely from $(T, T')$. Combining with the $p$-adic covolume shifts $\mathcal{H}_{\mathrm{det}, p}(T') - \mathcal{H}_{\mathrm{det}, p}(T) = -v_p(\pi(g))$ over all primes $p$ determines the rational geometric charge $\pi(g) \in \mathbb{Q}^\times$ up to sign $\pm 1$.
2. **Exact algebraic-geometric realization of $\#X_T(\mathbb{F}_{q^j})$ and $\Sigma_\chi(T)$.** Theorems 1.1 and 1.2 express both the hypersurface point count $\#X_T(\mathbb{F}_{q^j})$ and the non-algebraic Kummer character sum $\Sigma_\chi(T)$ as finite-dimensional linear-algebraic cokernel dimensions of joint evaluation maps on $X_T$ and its cyclic Kummer cover $Y_{T,d}$.
3. **Geometric explanation of torsion invisibility.** Over $\mathbb{F}_q$, every absolute value (Archimedean or non-Archimedean) is trivial on $\mathbb{F}_q^\times$ (torsion invisibility, `SpecialLinearChargeUnderChangeOfScalars`, Result 9). Hence every height/covolume shift functional of the form $\mathcal{H}(g \cdot T) - \mathcal{H}(T)$ vanishes identically on the finite-field charge group $Q_{\mathbb{F}_q}$ — explaining geometrically why flag-covolume methods read $|\pi(g)|$ over $\mathbb{Q}/\mathbb{R}$ yet see nothing of the finite-field Kummer obstruction.

### 4.2 What the Method Cannot Do (Barriers)

**Proposition 4.1 (Preservation of Complexity, Cryptographic, and Arithmetic Barriers).**
1. *(Cannot break the $\mathsf{\#P}$ / ETH barrier for $\Sigma_\chi(T)$).* *Computing the cokernel length $\operatorname{length}(\operatorname{coker} \Phi_{Y, \zeta})$ for a general $n \times n \times n$ tensor over $\mathbb{F}_q$ via Theorem 1.2(1) requires homogeneous degree $e = \Omega(q)$ in $n + 1$ variables, where $\dim S(Y_{T,d})_e = \binom{n + e}{e} - \binom{n + e - n}{e - n}$ is exponential in $n$. By the diagonal-pencil $\#q\text{-COL}$ reduction (KummerCharacterSums.md, Theorem 3.1), computing $\Sigma_\chi(T)$ is $\mathsf{\#P}$-hard for every fixed $q \ge 3$ and nontrivial $\chi$ with $\chi^n = 1$, and requires $2^{\Omega(n)}$ time under ETH. Thus Theorem 1.2 is an exact structural identity, not a polynomial-time algorithm.*
2. *(Cannot break the $\mathsf{PRA}$ barrier).* *By KummerCharacterSums.md, Proposition 3.2, any oracle-free PPT algorithm computing $\Sigma_\chi(T)$ or the relative ratio $\Sigma_\chi(T')/\Sigma_\chi(T)$ breaks $\mathrm{PRA}(2)$ (resp. $\mathrm{PRA}(1)$) with constant advantage $\ge 0.05$.*
3. *(Cannot extract the Kummer cocycle from Frobenius shear without a transporter).* *By Proposition 2.1(1)–(2), direct Frobenius shear on $\mathbb{F}_q$-rational pairs $(T, T')$ is trivial; obtaining the nontrivial Lang cocycle $z_h = h^{-1} F(h)$ requires first computing an $\mathrm{SL}_n(\mathbb{F}_{q^n})^3$-transporter $h$, which is as hard as $\mathrm{TI}$ search.*
4. *(Sign, Kummer-class, and exact-optimization limits over $\mathbb{Q}$).* *Even over $\mathbb{Q}$, the Archimedean and $p$-adic covolume shifts $\mathcal{H}_{\mathrm{det}}, \mathcal{H}_{L^2}, \mathcal{H}_{\mathrm{KN}}, \mathcal{H}_{\mathrm{det}, p}$ are blind to the orientation $\operatorname{sgn}(\pi(g)) \in \{\pm 1\}$ and to the two rational Kummer classes $(d_1, d_2) \in (\mathbb{Q}^\times / \mathbb{Q}^{\times n})^2$. Moreover, exact polynomial-time testing of $\mathcal{H}(T') = \mathcal{H}(T)$ remains open because scaling algorithms approximate capacities only to additive error $\varepsilon$ and no polynomial height bound on transporters is known.*

---

## 5. Computational Verification Summary

All main identities were verified in `verify_common_quotients_flags.py`:

1. **Test 1 (Theorem 1.1 on $3 \times 3 \times 3$ plane cubics):** Across 9 random tensors over $\mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$ ($j = 1$), an explicit singular cubic over $\mathbb{F}_5$, and 2 random tensors over $\mathbb{F}_3$ with $j = 2$ (counting $\#X_T(\mathbb{F}_9)$ via $\mathbb{F}_3$-linear algebra), exact Gaussian elimination confirmed $\dim_{\mathbb{F}_q} \operatorname{coker}(\Phi_{1,j}^{(e)}) = \#X_T(\mathbb{F}_{q^j})$ in all 12 cases with zero discrepancy.
2. **Test 2 (Theorem 1.2 on the cubic Kummer surface $Y_{T,3} \subset \mathbb{P}^3$ over $\mathbb{F}_7$):** For random $3 \times 3 \times 3$ tensors over $\mathbb{F}_7$ and $\zeta \in \mu_3(\mathbb{F}_7) = \{1, 2, 4\}$, exact $\mathbb{F}_7$-linear algebra at degree $e = 11$ confirmed $\dim_{\mathbb{F}_7}\operatorname{coker}(\Phi_{Y,\zeta}^{(11)}) = \#\operatorname{Fix}(\sigma_\zeta \circ F)$ (e.g., $\{1: 43, 2: 64, 4: 64\}$ and $\{1: 71, 2: 50, 4: 50\}$), recovered $\widetilde{\Sigma}_\chi(T)$ via the $\mu_3$-Fourier transform to error $< 1.4 \times 10^{-14}$, and verified the $\mathrm{GL}_3(\mathbb{F}_7)^3$ Kummer transformation law.
3. **Test 3 (Proposition 2.1 over $\mathbb{F}_{7^3}$):** For $(d_1, d_2, d_3) = (3, 2, 6) \in (\mathbb{F}_7^\times)^3$ ($d_1 d_2 d_3 = 1$, $d_1, d_2$ non-cubes), constructing $h \in \mathrm{SL}_3(\mathbb{F}_{7^3})^3$ explicitly confirmed $z_h = h^{-1} F(h) = (4 I_3, 2 I_3, 1 I_3) \in \mu_3(\mathbb{F}_7)^3$, matching the exact Kummer symbols $((d_i^{-1})^2)_{i=1}^3 = (4, 2, 1)$.
4. **Test 4 (Proposition 3.1 and Theorem 3.2 over $\mathbb{Q}/\mathbb{R}$):**
   - Verified $h(W_x) = \log \|x_{\mathrm{prim}}\|_2$ for $n = 3, 4$ via explicit unimodular $\mathbb{Z}$-bases (error $< 10^{-12}$), the exact adelic Plücker covolume formula for $k = 2, 3$ in $\mathbb{Q}^4$, and the scale-invariant slice height transformation law (error $8.88 \times 10^{-16}$).
   - Verified the additive determinant shift $\mathcal{H}((A, B, C)\cdot T) - \mathcal{H}(T) = \log |\det A \det B \det C| = 6.84054653$ for $\mathcal{H}_{\mathrm{KN}}$ (error $5.33 \times 10^{-15}$), exact spherical $\mathcal{H}_{L^2}$ (error $1.78 \times 10^{-15}$), and 4000-point spherical quadrature $\mathcal{H}_{\mathrm{det}}$ (error $8.14 \times 10^{-3}$), and confirmed $\mathrm{GL}_3(\mathbb{R})^3$-invariance of $\mathcal{H}_{L^2} - \mathcal{H}_{\mathrm{KN}}$ to $3.55 \times 10^{-15}$.
