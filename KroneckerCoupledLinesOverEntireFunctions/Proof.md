# Kronecker-coupled lines over entire functions of two variables

Status: written proof, not independently audited.

## 0. Setting and the known theorem used

$\mathcal R=\mathcal O(\mathbb C^2)$, the ring of entire functions of $z_1,z_2$. For a set $L$ of entire functions, $\mathrm{H10}(\mathcal R,L)$ is the set of finite polynomial systems with coefficients in $\mathbb Z[L]$ solvable in $\mathcal R$ (positive-existential $L$-sentences true in $\mathcal R$; $\mathcal R$ is a domain, so disjunctions are products).

For $\omega\in\mathbb C$ put
$$q=e^{2\pi i z_1},\qquad r_\omega=e^{2\pi i(z_2-\omega z_1)},\qquad L_\omega=\{z_1,z_2,q,r_\omega\},\qquad L^{1}_\omega=\{z_1,z_2,r_\omega\}.$$
$L_0$ is the language $\{z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}\}$.

**Theorem 0 (known to us from the companion package "Analytic completeness of Diophantine problems in two variables", written proof).** $\mathrm{H10}(\mathcal R,L_0)$ is $\Sigma^1_1$-complete. The hardness is by a computable map $e\mapsto\Phi_e(z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2})$ from indices of computable trees to systems with integer coefficients, with $\Phi_e$ solvable iff the tree $T_e$ has an infinite path.

We also use the following facts from that package, all elementary:

* (κ) "$c$ is constant" is positive-existential in $\mathcal R$: $c(c-1)=0$, or $c$ and $c-1$ are units. Correct because an entire map $\mathbb C^2\to\mathbb C\setminus\{0,1\}$ is constant (little Picard on every complex line through a point).
* (Div) If $G\in\mathcal R$ vanishes on a complex line $\{\lambda=0\}$, $\lambda$ a nonconstant affine function, then $\lambda\mid G$.
* (Lines) For an entire function $s(w)$ with simple zeros exactly at $\mathbb Z$ and a linear form $\lambda$ with $\lambda\ne0$, the quotient $\mathcal R/(s\circ\lambda)$ is the product of the rings of entire functions on the lines $\lambda=n$, $n\in\mathbb Z$ (restriction is surjective by interpolation along the lines and injective by (Div)). The proofs are the ones of (R2), (R3$'$) in the companion package after a linear change of coordinates.

## 1. Results

**Theorem 1 (Kronecker coupling).** For every $\omega\in\mathbb C$, $\mathrm{H10}(\mathcal R,L_\omega)$ is $\Sigma^1_1$-hard, by a reduction that does not depend on $\omega$. It lies in $\Sigma^1_1(\omega)$. In particular it is $\Sigma^1_1$-complete for every computable $\omega$, and its complexity does not depend on any Diophantine-approximation property of $\omega$.

**Lemma 2 (the slope is definable).** For every $\omega$, the constant $\omega$ is the unique $c\in\mathcal R$ with
$$\kappa(c)\ \wedge\ \exists Q\ \ (z_2-c\,z_1)\,Q=r_\omega-1 .$$
The same formula defines $\omega$ in the language $L^1_\omega$.

**Theorem 3 (general linear forms with a rational normalisation).** Let $\ell_1,\ell_2$ be $\mathbb C$-linearly independent linear forms on $\mathbb C^2$, and suppose that for $j=1,2$ there is a point $p_j\in\mathbb Q(i)^2$ with $\ell_j(p_j)=1$. Let $L$ be any set of entire functions containing $z_1,z_2,e^{2\pi i\ell_1},e^{2\pi i\ell_2}$. Then $\mathrm{H10}(\mathcal R,L)$ is $\Sigma^1_1$-hard; it is $\Sigma^1_1$-complete when the Taylor coefficients of the members of $L$ are computable. This covers exponentials $e^{2\pi i\lambda}$ for $\lambda$ in any lattice of linear forms of rank $2,3,4$ that contains two independent normalised forms.

**Proposition 4 (one exponential).** For every $\omega$:

1. $\mathrm{H10}(\mathcal R,L^1_\omega)$ is $\Sigma_1$-hard.
2. Assume (H$_S$): there is a positive-existential formula $\sigma(S)$ in $(\mathcal O(\mathbb C),z)$ such that every $S$ satisfying $\sigma$ vanishes at every $n\in\mathbb N$, and $e^{2\pi iz}-1$ satisfies $\sigma$. Then $\mathrm{H10}(\mathcal R,L^1_\omega)$ is $\Sigma^1_1$-hard ($\Sigma^1_1$-complete for computable $\omega$).

The companion package needed both (H$_S$) and a one-variable definition of $\mathbb Z$ for the plain language $\{z_1,z_2\}$. With one exponential, (H$_S$) alone suffices, because the exponential supplies integrality on the transverse lines.

**Proposition 5 (scale obstruction, without normalisation).** Let $\ell=a z_1+bz_2\neq0$ be arbitrary and $e=e^{2\pi i\ell}$. In $(\mathcal R,z_1,z_2,e)$ the set of constants $c$ such that
$$\exists x,y\ \big[\kappa(x)\wedge\kappa(y)\wedge (xz_1+yz_2)\mid e-1\ \wedge\ (xz_1+yz_2-1)\mid e-1\ \wedge\ (xz_1+yz_2-c)\mid e-1\big]$$
is exactly $\mathbb Q$. For a fixed admissible $(x,y)$ the set of such $c$ is $\tfrac1m\mathbb Z$ for an integer $m\ne0$ that the formula cannot fix.

## 2. Proof of Lemma 2

Let $c$ be a constant. On the line $\{z_2=cz_1\}$, parametrised by $t\mapsto(t,ct)$, $r_\omega=e^{2\pi i(c-\omega)t}$. This is identically $1$ iff $c=\omega$. If $c=\omega$, then $r_\omega-1$ vanishes on the line, hence is divisible by $z_2-\omega z_1$ by (Div). If $c\neq\omega$, then $r_\omega-1$ does not vanish identically on the line, so it is not a multiple of $z_2-cz_1$. $\square$

## 3. Proof of Theorem 1

**Coordinates.** The map $\Psi(u,v)=(u,\ v+\omega u)$ is a biholomorphism of $\mathbb C^2$ with inverse $(z_1,z_2)\mapsto(z_1,z_2-\omega z_1)$. Composition $F\mapsto F\circ\Psi$ is a ring automorphism $\psi$ of $\mathcal R$ with
$$\psi(z_1)=u,\quad \psi(z_2-\omega z_1)=v,\quad \psi(q)=e^{2\pi iu},\quad \psi(r_\omega)=e^{2\pi iv}.$$

**Reduction.** Given $e$, let $\Phi_e(U,V,A,B)$ be the system of Theorem 0 with its four language constants replaced by the symbols $U,V,A,B$. Put
$$\Phi^\omega_e:\quad \exists W\ \Big[\kappa(W)\ \wedge\ \exists Q\,(z_2-Wz_1)Q=r_\omega-1\ \wedge\ \Phi_e(z_1,\ z_2-Wz_1,\ q,\ r_\omega)\Big].$$
This is a system with coefficients in $\mathbb Z[L_\omega]$, computed from $e$ without reference to $\omega$.

By Lemma 2, every solution has $W=\omega$, so $\Phi^\omega_e$ is solvable iff $\Phi_e(z_1,z_2-\omega z_1,q,r_\omega)$ is solvable in $\mathcal R$. Applying the automorphism $\psi$ to the unknowns, this holds iff $\Phi_e(u,v,e^{2\pi iu},e^{2\pi iv})$ is solvable, i.e. iff $\Phi_e$ is solvable in the language $L_0$ (rename $u,v$ as $z_1,z_2$). By Theorem 0 this holds iff $T_e$ has an infinite path. So $\mathrm{IF}\le_m\mathrm{H10}(\mathcal R,L_\omega)$ and the problem is $\Sigma^1_1$-hard.

**Upper bound.** The Taylor coefficients of $r_\omega$ are computable from $\omega$. The argument of the companion package (code a tuple of entire functions by its coefficient arrays; each coefficient of a polynomial identity is a finite Cauchy product) gives membership in $\Sigma^1_1(\omega)$, and in $\Sigma^1_1$ when $\omega$ is computable. $\square$

**What this kills.** The question was whether $\Sigma^1_1$-completeness is sensitive to $\omega$ being badly approximable or Liouville, or whether dense leaves destroy the product structure. Neither happens. The leaves $\{z_2-\omega z_1=n\}$ are disjoint closed complex lines for every $\omega$; density appears only for the real traces of the foliation, which play no role. The only property used is that $\omega$ is the unique slope along which $r_\omega$ is identically $1$, and that is positive-existential.

## 4. Proof of Theorem 3

Write $\ell_j=a_jz_1+b_jz_2$ and $p_j=(\alpha_j,\beta_j)\in\mathbb Q(i)^2$ with $a_j\alpha_j+b_j\beta_j=1$. Let $e_j=e^{2\pi i\ell_j}$.

*Claim.* $(a_j,b_j)$ is the unique pair of constants $(x,y)$ with
$$(xz_1+yz_2)\mid e_j-1\quad\text{and}\quad x\alpha_j+y\beta_j=1 .$$
(After clearing the denominators of $\alpha_j,\beta_j$ the second condition is a polynomial equation with integer coefficients.)

Proof. If $(x,y)\ne(0,0)$ and $xz_1+yz_2$ divides $e_j-1$, then $e_j\equiv1$ on the line $\{xz_1+yz_2=0\}$. On that line $\ell_j$ is linear in a parameter and $e^{2\pi i\ell_j}\equiv1$ forces $\ell_j\equiv0$ on it (a nonconstant linear function of $t$ has nonconstant exponential). So the kernels agree and $(x,y)=\lambda(a_j,b_j)$, $\lambda\neq0$. The normalisation gives $\lambda=1$. The pair $(0,0)$ violates the normalisation. Conversely $(a_j,b_j)$ satisfies both by (Div). $\square$

So $\ell_1,\ell_2$ are existentially definable as the terms $X_1z_1+Y_1z_2$, $X_2z_1+Y_2z_2$ with constant unknowns $X_j,Y_j$ pinned by the claim and by (κ). The map $(z_1,z_2)\mapsto(\ell_1,\ell_2)$ is a linear automorphism of $\mathbb C^2$. As in §3, $\Phi_e(\ell_1,\ell_2,e_1,e_2)$ is solvable iff $\Phi_e$ is solvable in $L_0$. Additional members of $L$ are not used by the reduction. The upper bound is as in §3. $\square$

## 5. Proof of Proposition 4

Lemma 2 gives $\omega$, so as in §3 we may work in coordinates $u=z_1$, $v=z_2-\omega z_1$ with the single constant $E=e^{2\pi iv}$. Write the system in these coordinates; it is then pulled back by $\psi$ exactly as in §3.

**(1) $\Sigma_1$-hardness.** For a constant $c$: $E-1\in(u,\ v-c)$ iff $E(0,c)=e^{2\pi ic}=1$ iff $c\in\mathbb Z$ (point ideals: a function vanishing at a point lies in the ideal of the point, by two applications of (Div)). So $\mathbb Z$ is positive-existentially definable as a set of constants, and the constants form the field $\mathbb C$, a subring containing $\mathbb Z$ with the induced operations. Every Diophantine equation over $\mathbb Z$ translates directly. $\square$

**(2) Under (H$_S$).** Let $\sigma^{(u)}(S_1)$ be $\sigma$ with $z$ replaced by $u$.

* For every $b\in\mathbb C$, restriction to the line $v=b$ is a ring homomorphism $\mathcal R\to\mathcal O(\mathbb C)$ sending $u\mapsto z$. Since $\sigma$ uses only $z$ and integers, $\sigma^{(u)}(S_1)$ implies $\sigma(S_1(\cdot,b))$, so $S_1(n,b)=0$ for $n\in\mathbb N$ and all $b$. Thus $S_1$ vanishes on the vertical lines $u=n$, $n\in\mathbb N$.
* The pullback $f\mapsto f(u)$ is a ring homomorphism $\mathcal O(\mathbb C)\to\mathcal R$ sending $z\mapsto u$; it maps a solution of $\sigma(e^{2\pi iz}-1)$ to a solution of $\sigma^{(u)}(e^{2\pi iu}-1)$.

Horizontal lines are $\{v=n\}$, the zero set of $s_2=E-1$. For a one-variable system $\varphi$, write $\varphi^h$ for "$\varphi$ holds modulo $s_2$" and $\varphi^v$ for "$\varphi$ holds modulo $S_1$", the latter with $v$ as the line variable. Lemma 3.1 of the companion package (linewise transfer) holds for $\varphi^h$ in both directions, and the direction "solution $\Rightarrow$ linewise solution" holds for $\varphi^v$ on every line $u=n$, $n\in\mathbb N$, because it uses only that $S_1$ vanishes there. Let $\zeta^v(G)$ be: $G$ is a constant on vertical lines ($\kappa^v(G)$) and $E-1=(v-G)A+S_1B$ for some $A,B$. On a vertical line $u=m$, $m\in\mathbb N$, this says $(t-g_m)\mid e^{2\pi it}-1$ in $\mathcal O(\mathbb C)$, so $g_m\in\mathbb Z$.

The system, for a tree $T$ with DPRM polynomial $P_T$ for its successor relation:

(a) $\sigma^{(u)}(S_1)$;
(b) $\kappa^h(F)$, $\kappa^h(W_j)$, $\kappa^h(T_i)$ ($i\le4$): constant on horizontal lines;
(c) $\zeta^v(G)$, $\zeta^v(W'_j)$, $\zeta^v(T'_i)$: integer constants on vertical lines with index in $\mathbb N$;
(d) $F-G,\ W_j-W'_j,\ T_i-T'_i\in(s_2,\ u-v)$;
(e) $(v+1+\sum_iT_i^2)\,P_T(F,G,W)\in(s_2,\ u-v-1)$;
(f) $F\in(u,v)$.

*Soundness.* Let $c_n,w_{j,n},t_{i,n}$ be the horizontal constants on $v=n$ and $g_m,\dots$ the vertical ones. For $n\in\mathbb N$, (d) at the point $(n,n)$ gives $c_n=g_n\in\mathbb Z$, and likewise $w_{j,n},t_{i,n}\in\mathbb Z$. (e) at $(n+1,n)$ gives $(n+1+\sum t_{i,n}^2)P_T(c_n,g_{n+1},w_n)=0$, and the first factor is $\ge1$. So $P_T(c_n,c_{n+1},w_n)=0$ with integer entries, i.e. $\mathrm{Succ}_T(c_n,c_{n+1})$ for all $n\ge0$, and $c_0=0$ by (f). So $T$ has an infinite path.

*Completeness.* Given a path $\alpha$, take $S_1=e^{2\pi iu}-1$, horizontal constants $c_n=\langle\alpha\restriction n\rangle$, DPRM witnesses $w_n$, $t_n=0$ for $n\ge0$; for $n<0$, $c_n=w_n=0$ and $t_n\in\mathbb Z^4$ with $\sum t_{i,n}^2=-n-1$. Vertical constants $g_m=c_m$ etc. for all $m\in\mathbb Z$. Interpolate along both line families (Lines). Every membership in (c)–(f) holds by the point-ideal property and Lemma 3.1 in the direction "linewise $\Rightarrow$ global", which is available because $S_1=e^{2\pi iu}-1$ has simple zeros exactly on $u\in\mathbb Z$. $\square$

## 6. Proof of Proposition 5

Let $(x,y)$ satisfy the first two divisibilities. If $(x,y)=(0,0)$ the second says $-1\mid e-1$, true, but the first says $0\mid e-1$, false since $e\neq1$. So $(x,y)\ne0$, and as in §4, $(x,y)=(a,b)/\lambda$ for some $\lambda\ne0$. On the line $\{xz_1+yz_2=c\}$ the function $\ell$ is the constant $\lambda c$, so $e-1$ vanishes on it iff $\lambda c\in\mathbb Z$. The second condition gives $\lambda=m\in\mathbb Z\setminus\{0\}$, and then the third gives $c\in\tfrac1m\mathbb Z$. Every $m\ne0$ occurs, so the union is $\mathbb Q$. $\square$

To run the construction of Theorem 1 one needs $\mathbb Z$ itself as the linewise constants. From the data above one obtains $\tfrac1m\mathbb Z$ for an unknown $m$, and singling out $m=\pm1$ ("$1$ generates the group") is a universal statement. We do not know whether $\mathrm{H10}(\mathcal R,\{z_1,z_2,e^{2\pi i\ell_1},e^{2\pi i\ell_2}\})$ is $\Sigma^1_1$-hard, or even $\Sigma_1$-hard, for unnormalised independent forms.

## 7. Open questions

1. Unnormalised forms (Proposition 5): is $\mathbb Z$ positive-existentially definable as constants?
2. One exponential without (H$_S$): is $\mathrm{H10}(\mathcal R,\{z_1,z_2,e^{2\pi iz_2}\})$ $\Sigma^1_1$-hard? Every positive-existential constraint modulo $E-1$ acts line by line; coupling across lines needs a transverse family of curves, and with one exponential the only transverse families we can force come from one-variable formulas in $u$.
3. Non-computable $\omega$: is $\mathrm{H10}(\mathcal R,L_\omega)$ $\Sigma^1_1(\omega)$-complete? This needs access to the digits of $\omega$; polynomial equations over $\mathbb C$ do not see the order of $\mathbb R$.
4. All exponentials in one direction, e.g. $\{z_1,z_2,e^{2\pi iz_1},e^{2\pi i\omega z_1}\}$ with $\omega\notin\mathbb Q$: the zero sets are $\mathbb Z$ and $\omega^{-1}\mathbb Z$ on the $z_1$-axis, with no transverse lines. Hardness above $\Sigma_1$ is open; this is the one-variable question in disguise.

## References

* Companion package: "Σ¹₁-complete Diophantine problems over entire functions in two variables" (same repository), Theorems 1 and 3, Lemma 3.1, (R2)–(R4).
* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955).
* M. Davis, H. Putnam, J. Robinson (1961); Y. Matiyasevich (1970): Diophantine representation of c.e. sets.
