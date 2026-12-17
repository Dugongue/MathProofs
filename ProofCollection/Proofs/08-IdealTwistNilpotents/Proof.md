# Why Non-Commutativity Is Essential for Ideal-Twist Nilpotents in $K_0(\mathrm{Var}_k)$: The Dedekind Non-Nilpotence Theorem and Universal Dimension-2 Realization Over Imaginary Quadratic Fields

## Proofs

## 1. Proof of Lemma 1.1

(1) For $M = N = \mathcal{O}$, the map is the identity on $\mathcal{O} = \mathrm{End}_k^{\mathrm{ab}}(A)$; by finite additivity it is an isomorphism for finite free modules $\mathcal{O}^r, \mathcal{O}^s$. Cutting out direct summands by idempotents $e \in M_r(\mathcal{O})$, $f \in M_s(\mathcal{O})$, $-\otimes_{\mathcal{O}} A$ maps $\mathrm{Hom}_{\mathcal{O}}(M, N) = f M_{s \times r}(\mathcal{O}) e$ isomorphically onto $f \mathrm{Hom}_k^{\mathrm{ab}}(A^r, A^s) e = \mathrm{Hom}_k^{\mathrm{ab}}(M \otimes_{\mathcal{O}} A, N \otimes_{\mathcal{O}} A)$.

(2) The first equivalence follows from (1). For the second, composing any $k$-variety isomorphism $\varphi : B_1 \xrightarrow{\sim} B_2$ with translation by $-\varphi(0_{B_1}) \in B_2(k)$ yields a $k$-group isomorphism. For the third, any birational map $\psi : B_1 \times_k \mathbb{P}^r_k \dashrightarrow B_2 \times_k \mathbb{P}^s_k$ gives a morphism $\mathrm{pr}_{B_2} \circ \psi : B_1 \times_k \mathbb{P}^r_k \to B_2$ (every rational map from a smooth variety to an abelian variety extends to a morphism), which is constant on geometric $\mathbb{P}^r$-fibers and hence factors over $k$ via $f(a) := (\mathrm{pr}_{B_2} \circ \psi)(a, p_0)$ (for any $p_0 \in \mathbb{P}^r(k)$); the inverse gives $g : B_2 \to B_1$ with $g \circ f = \mathrm{id}_{B_1}$ and $f \circ g = \mathrm{id}_{B_2}$.

(3) Since $(M \oplus N) \otimes_{\mathcal{O}} A \cong_k (M \otimes_{\mathcal{O}} A) \times_k (N \otimes_{\mathcal{O}} A)$ and $0 \otimes_{\mathcal{O}} A = \mathrm{Spec}\,k$, $\Psi : \mathcal{M}(\mathcal{O}) \hookrightarrow \mathrm{SB}_k$ is an injective monoid homomorphism by (2). Hence $\widetilde{\Psi} = \mathbb{Z}[\Psi] : \mathbb{Z}[\mathcal{M}(\mathcal{O})] \hookrightarrow \mathbb{Z}[\mathrm{SB}_k]$ is injective, and so is $\iota$. $\square$

---

## 2. Proof of Theorem 2.1

(1) Since $\mathcal{O} = \mathrm{End}_k(A)$ is a commutative order in the finite-dimensional semisimple commutative $\mathbb{Q}$-algebra $\mathcal{O} \otimes_{\mathbb{Z}} \mathbb{Q}$ (a finite product of number fields), $G := \mathrm{Pic}(\mathcal{O})$ is a finite abelian group (by Jordan–Zassenhaus, or the conductor Mayer–Vietoris sequence comparing $\mathcal{O}$ with its maximal order $\widetilde{\mathcal{O}}$). On the submonoid $\mathcal{M}_{\mathrm{const}}(\mathcal{O})$ of constant-rank projective $\mathcal{O}$-modules, rank and determinant define a monoid homomorphism $\delta([M]) := (\mathrm{rank}_{\mathcal{O}}(M), [\bigwedge^{\mathrm{rank}} M]) \in \mathbb{Z}_{\ge 0} \times G$, inducing a ring homomorphism
$$\Delta := \mathbb{Z}[\delta] : \mathbb{Z}[\mathcal{M}_{\mathrm{const}}(\mathcal{O})] \longrightarrow \mathbb{Z}[G][T], \qquad [M] \longmapsto \det(M) \cdot T^{\mathrm{rank}_{\mathcal{O}}(M)}.$$
Because $G$ is finite abelian, $\mathbb{Q}[G] \cong \prod_\chi \mathbb{Q}(\chi)$ is a product of cyclotomic fields, hence reduced; therefore $\mathbb{Q}[G][T]$ and its subring $\mathbb{Z}[G][T]$ are reduced. For $\tilde{\alpha} := \sum_j c_j [I_j]$, $\Delta(\tilde{\alpha}) = (\sum_j c_j [I_j]) T \ne 0$ in $\mathbb{Z}[G][T]$, so $\Delta(\tilde{\alpha}^n) = \Delta(\tilde{\alpha})^n \ne 0$ for all $n \ge 1$. Hence $\tilde{\alpha}^n \ne 0$, and Lemma 1.1(3) gives $\Phi(\alpha^n) = \widetilde{\Psi}(\tilde{\alpha}^n) \ne 0$ for all $n \ge 1$.

(2) When $\mathcal{O}$ is a Dedekind domain, Steinitz's theorem implies $\delta : \mathcal{M}(\mathcal{O}) \hookrightarrow \mathbb{Z}_{\ge 0} \times \mathrm{Cl}(\mathcal{O})$ is injective, so $\Delta : \mathbb{Z}[\mathcal{M}(\mathcal{O})] \hookrightarrow \mathbb{Z}[\mathrm{Cl}(\mathcal{O})][T]$ is injective. Since $R_{\mathcal{O}}(A) \cong \mathbb{Z}[\mathcal{M}(\mathcal{O})]$ by Lemma 1.1(3) and $\mathbb{Z}[\mathrm{Cl}(\mathcal{O})][T]$ is reduced, $R_{\mathcal{O}}(A)$ is reduced. $\square$

---

## 3. Proof of Proposition 3.1

For $r \ge 2$, $M_r(B) \otimes_{\mathbb{Q}} \mathbb{R} \cong M_r(\mathbb{H})$ satisfies the Eichler condition over $\mathbb{Q}$. By the Eichler–Swan cancellation theorem (Reiner, *Maximal Orders*, Thm. 35.14), rank-$2$ projective right $\mathcal{O}$-modules are classified by $\mathrm{Cl}^+(\mathbb{Z}) = \{1\}$, so $I \oplus I \cong_{\mathcal{O}} I \oplus \mathcal{O} \cong_{\mathcal{O}} \mathcal{O}^2$. Since $I \not\cong_{\mathcal{O}} \mathcal{O}$, Lemma 1.1(2) gives $\Phi(x) \ne 0$, while applying $-\otimes_{\mathcal{O}} A$ yields $(I \otimes_{\mathcal{O}} A)^2 \cong_k (I \otimes_{\mathcal{O}} A) \times_k A \cong_k A^2$ and hence $x^2 = [A^2] - 2[A^2] + [A^2] = 0$. $\square$

---

## 4. Proofs of Theorems 4.1 and 4.2

### Proof of Theorem 4.1
By the Lefschetz principle, take $\Omega = \mathbb{C}$, and suppose $A/\mathbb{C}$ is an abelian surface with $\mathrm{End}^0_{\mathbb{C}}(A) \cong B$ (definite quaternion algebra over $\mathbb{Q}$).
1. $V := H_1(A(\mathbb{C}), \mathbb{Q}) \cong B$ as a free rank-$1$ left $B$-module, so $V_{\mathbb{R}} \cong \mathbb{H}$.
2. The complex structure $J \in \mathrm{End}_{\mathbb{H}}(V_{\mathbb{R}}) = \mathbb{H}^{\mathrm{op}}$ acts by $J(x) = x q_0$ for a pure imaginary unit quaternion $q_0 \in \mathbb{H}$ ($q_0^2 = -1$).
3. A polarization gives a nondegenerate alternating $\mathbb{Q}$-bilinear Riemann form $E : V \times V \to \mathbb{Q}$ with $E(Jx, Jy) = E(x, y)$ and $E(x, Jx) > 0$ ($x \ne 0$). The unique positive involution on $\mathbb{H}$ is conjugation, so $E(\alpha x, y) = E(x, \bar{\alpha} y)$.
4. Writing $\lambda(z) := E(z, 1)$, we have $E(x, y) = \lambda(\bar{y} x)$ with $\lambda(\bar{z}) = -\lambda(z)$, so $\lambda(z) = \mathrm{trd}(cz)$ for a unique nonzero pure imaginary $c \in \mathbb{H}$ ($\bar{c} = -c$), giving $E(x, y) = \mathrm{trd}(x c \bar{y})$.
5. $J$-invariance forces $q_0 c \bar{q}_0 = c$, i.e., $q_0 c = c q_0$, so $c = \pm |c| q_0$; positivity $E(1, q_0) = \mathrm{trd}(-c q_0) > 0$ forces $c = |c| q_0$.
6. Because $E$ is $\mathbb{Q}$-valued on $V = B$, nondegeneracy of $\mathrm{trd}$ on $B$ forces $c \in B$. Then right multiplication $R_c : x \mapsto xc$ preserves $V = B$, commutes with $J = R_{q_0}$, and commutes with left multiplication by $B$, so $R_c \in \mathrm{End}^0_{\mathbb{C}}(A)$ generates $B \otimes_{\mathbb{Q}} \mathbb{Q}(c) \cong M_2(\mathbb{Q}(c)) \supsetneq B$, contradiction. $\square$

### Proof of Theorem 4.2
(1) For $p \equiv 3 \pmod 4$, $(-1, -p)_\infty = -1$, $(-1, -p)_p = \left(\frac{-1}{p}\right) = -1$, and $(-1, -p)_2 = (-1)^{\frac{-1-1}{2}\cdot\frac{-p-1}{2}} = +1$ (since $4 \mid p + 1$), with $+1$ at all other primes. Thus $B = (-1, -p)_{\mathbb{Q}}$ is ramified precisely at $\{p, \infty\}$. By Eichler's class number formula,
$$h(\mathcal{O}) = \frac{p - 1}{12} + \frac{1}{2} + \frac{1}{3}\left(1 - \left(\frac{-3}{p}\right)\right),$$
so $h(\mathcal{O}) \ge 2$ for all $p \ge 11$ (and $h(\mathcal{O}) = 2$ for $p = 11, 19$).

(2) Write $E_0 : y^2 = x^3 + ax + b$ ($a, b \in K$), and let $\mathrm{Gal}(L/K) = \{1, \sigma\}$ ($\sigma(\sqrt{-p}) = -\sqrt{-p}$, $\sigma(i) = i$). Let $\phi_0(x, y) = (R(x), y S(x)) \in \mathrm{End}_L(E_0)$ represent $\sqrt{-p} \in \mathcal{O}_F$. On the $K$-defined invariant differential $\omega = dx/(2y)$, $\phi_0^* \omega = \pm\sqrt{-p}\,\omega$, so ${}^\sigma \phi_0 = -\phi_0$, i.e., $\sigma(R) = R$ and $\sigma(S) = -S$.

For the quadratic twist $E/L : \sqrt{-p}\,y^2 = x^3 + ax + b$ and its conjugate ${}^\sigma E : (-\sqrt{-p})y^2 = x^3 + ax + b$, the isomorphism $E \xrightarrow{\sim} E_0$, $(x, y) \mapsto (x, (-p)^{1/4}y)$ conjugates $\phi_0$ to $\phi_E(x, y) = (R(x), y S(x)) \in \mathrm{End}_L(E)$ (defined over $L$, with $\phi_E^2 = [-p]_E$), while $\phi_{{}^\sigma E}(x, y) := (R(x), y S(x)) = -{}^\sigma \phi_E(x, y)$. Since $i \in K$, $\psi : {}^\sigma E \xrightarrow{\sim} E$, $(x, y) \mapsto (x, iy)$ is an $L$-isomorphism with ${}^\sigma \psi(x, y) = (x, iy)$, $\psi \circ {}^\sigma \psi = [-1]_E$, and
$$\psi({}^\sigma \phi_E(x, y)) = (R(x), -i y S(x)) = -\phi_E(\psi(x, y)), \qquad {}^\sigma \psi(\phi_E(x, y)) = (R(x), i y S(x)) = -{}^\sigma \phi_E({}^\sigma \psi(x, y)).$$

On $A := \mathrm{Res}_{L/K}(E)$ ($A_L \cong E \times {}^\sigma E$ with $\sigma(P, Q) = (\sigma Q, \sigma P)$), the $\sigma$-equivariant endomorphisms
$$\mathbf{i}(P, Q) := \bigl(\phi_E(P), {}^\sigma \phi_E(Q)\bigr), \qquad \mathbf{j}(P, Q) := \bigl(\psi(Q), {}^\sigma \psi(P)\bigr)$$
lie in $\mathrm{End}_K(A)$ and satisfy $\mathbf{i}^2 = [-p]_A$, $\mathbf{j}^2 = [-1]_A$, $\mathbf{j}\mathbf{i} = -\mathbf{i}\mathbf{j}$, embedding $B = (-1, -p)_{\mathbb{Q}} \hookrightarrow \mathrm{End}^0_K(A)$. Meanwhile, $\mathrm{End}^0_L(A_L) \cong M_2(F)$ has $\mathbb{Q}$-dimension $8$, and the invertible central element $\lambda := (\phi_E, \phi_{{}^\sigma E}) = (\phi_E, -{}^\sigma \phi_E) \in \mathrm{End}^0_L(A_L)$ satisfies $\sigma(\lambda) = -\lambda$. Left multiplication by $\lambda$ exchanges the $+1$- and $-1$-eigenspaces of $\sigma$, forcing $\dim_{\mathbb{Q}} \mathrm{End}^0_K(A) = \frac{1}{2} \cdot 8 = 4$; hence $\mathrm{End}^0_K(A) \cong B$.

(3) Choosing a maximal order $\mathcal{O} \subset B$ containing $\mathrm{End}_K(A)$ with $N\mathcal{O} \subseteq \mathrm{End}_K(A)$, the $\mathrm{Gal}(\overline{K}/K)$-invariant finite subgroup $H := \bigoplus_{\ell \mid N} (\mathcal{O} \cdot T_\ell(A) / T_\ell(A))$ defines a $K$-isogeny $A \to A' := A/H$ with $\mathrm{End}_K(A') = \mathcal{O}$. Since $h(\mathcal{O}) \ge 2$, Proposition 3.1 gives $x = [I \otimes_{\mathcal{O}} A'] - [A']$ with $\Phi(x) \ne 0$ and $x^2 = 0$. $\square$
