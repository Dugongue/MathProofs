# Σ¹₁-complete Diophantine problems over rings of entire functions in two variables

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Theorems 1, 2 and Corollary 6 verified; Theorems 3, 4 verified as implications; Proposition 5 verified with a clarified reading. Changes are marked "Corrected:".

## 0. Setting

Throughout, $K$ is $\mathbb C$ or $\mathbb C_p$ (any prime $p$). $\mathcal A=\mathcal O(K)$ is the ring of entire functions of one variable $z$ over $K$, and $\mathcal R=\mathcal O(K^2)$ the ring of entire functions of two variables $z_1,z_2$. Over $\mathbb C_p$, "entire" means a power series converging on all of $K$ (resp. $K^2$); for $r>0$ we use the Gauss norms $|f|_r=\max|a_{ij}|r^{i+j}$, which are multiplicative: $|fg|_r=|f|_r|g|_r$.

Languages (always with $0,1,+,\cdot$):

* $L_{\mathbb C}=\{z_1,z_2,q_1,q_2\}$ on $\mathcal O(\mathbb C^2)$, with $q_j=e^{2\pi i z_j}$.
* $L_p=\{z_1,z_2,s_1,s_2\}$ on $\mathcal O(\mathbb C_p^2)$, with $s_j=s(z_j)$ and $s(z)=\prod_{n\ge0}(1-p^nz)$. The coefficients of $s$ are rational (Euler: the coefficient of $z^k$ is $(-1)^kp^{k(k-1)/2}/\prod_{j=1}^k(1-p^j)$), and its zeros are the points $a_n=p^{-n}$, $n\ge0$, all simple, with $|a_n|=p^n\to\infty$.
* $L_0=\{z_1,z_2\}$ on $\mathcal O(\mathbb C^2)$ (the plain language).

$\mathrm{H10}(\mathcal R,L)$ is the set of finite systems of polynomial equations with coefficients in $\mathbb Z[L]$ that have a solution in $\mathcal R$. Equivalently (since $\mathcal R$ is an integral domain), the set of positive-existential $L$-sentences true in $\mathcal R$.

$\Sigma^1_1$ is the first level of the analytical hierarchy. By Kleene, $\mathrm{IF}=\{e:\ T_e\text{ has an infinite path}\}$ is $\Sigma^1_1$-complete under many-one reductions, where $T_e\subseteq\mathbb N^{<\mathbb N}$ ranges over computable trees.

Corrected: the family $(T_e)$ must be uniformly computable (membership of $\sigma$ in $T_e$ decidable uniformly in $e,\sigma$), otherwise $\mathrm{Succ}_{T_e}$ below is not uniformly decidable. Take, for a $\Sigma^1_1$ set $A=\{e:\exists f\,\forall n\,R(e,f\restriction n)\}$ with $R$ computable (Kleene normal form), $T_e=\{\sigma:\forall\tau\sqsubseteq\sigma\ R(e,\tau)\}$; then $e\in A$ iff $T_e$ has an infinite path, and the reduction below is applied to this family.

## 1. Results

**Theorem 1.** $\mathrm{H10}(\mathcal O(\mathbb C^2),L_{\mathbb C})$ is $\Sigma^1_1$-complete.

**Theorem 2.** For every prime $p$, $\mathrm{H10}(\mathcal O(\mathbb C_p^2),L_p)$ is $\Sigma^1_1$-complete.

**Theorem 3 (plain language, conditional).** Suppose that in $\mathcal O(\mathbb C)$ with the constant $z$:

* (H$_\mathbb Z$) the set $\mathbb Z$ of integer constants is positive-existentially definable, and
* (H$_S$) there is a positive-existential formula $\sigma(S)$ such that every $S$ satisfying $\sigma$ vanishes at every $n\in\mathbb N$, and $e^{2\pi iz}-1$ satisfies $\sigma$.

Then $\mathrm{H10}(\mathcal O(\mathbb C^2),L_0)$ is $\Sigma^1_1$-complete. Both hypotheses follow from

* (E) the set $\{(c,e^{cz}):c\in\mathbb C\}$ is positive-existentially definable in $\mathcal O(\mathbb C)$,

so (E) implies that $\mathrm{H10}(\mathcal O(\mathbb C^2),L_0)$ is $\Sigma^1_1$-complete.

**Theorem 4 (one variable, conditional).** Suppose that in $\mathcal O(\mathbb C)$ with $z$:

* (H$_I$) $I_{\mathbb N}=\{f: f(n)\in\mathbb Z\text{ for all }n\in\mathbb N\}$ is positive-existentially definable, and
* (H$_{\mathrm{sh}}$) there is a positive-existential $\chi(f,g)$ such that $\chi(f,g)$ implies $g(n)=f(n+1)$ for all $n\in\mathbb N$, and for every $f$ some $g$ satisfies $\chi(f,g)$.

Then $\mathrm{H10}(\mathcal O(\mathbb C),\{z\})$ is $\Sigma^1_1$-complete.

**Proposition 5 (coupling is necessary for the method).** Let PW be the class of systems "there is $W\in\mathcal O(\mathbb C)^k$ with $Q_1(z,W),\dots,Q_r(z,W)\in I_{\mathbb N}$", $Q_i\in\mathbb Z[\sqrt2][z,w]$. Solvability of PW-systems is $\Pi^0_2$-complete.

Corrected: the original put "Assume (H$_I$)" in front. The $\Pi^0_2$-completeness of PW-solvability is unconditional (it is a statement about the set of tuples $(Q_1,\dots,Q_r)$). (H$_I$) is needed only to read PW-systems as instances of $\mathrm{H10}(\mathcal O(\mathbb C),\{z\})$. The sentence below is a heuristic about one syntactic class, not a theorem about all uncoupled methods.

So evaluation by divisibility and interpolation, even with integrality on $\mathbb N$, give only $\Pi^0_2$ when the values at different points are not coupled. In one variable, the quotient $\mathcal O(\mathbb C)/(\sin\pi z)$ is the product $\prod_{n\in\mathbb Z}\mathbb C$ of fields, whose Diophantine theory is decidable factor by factor. The second variable makes the quotient $\mathcal O(\mathbb C^2)/(\sin\pi z_2)\cong\prod_n\mathcal O(\mathbb C)$, a product of rings with undecidable Diophantine theory, and the crossing lines give the coupling.

**Corollary 6.** The problems of Theorems 1 and 2 (and of Theorem 3 under (E)) are not arithmetical and not hyperarithmetical. In particular they are not $\Sigma_1$, not $1$-equivalent to the halting set, and the Myhill collapse for Diophantine problems does not extend to them. Their complements are $\Pi^1_1$-complete.

## 2. Upper bound

**Proposition 2.1.** For $K\in\{\mathbb C,\mathbb C_p\}$ and a language whose extra constants have computable Taylor coefficients, $\mathrm{H10}(\mathcal O(K^2),L)\in\Sigma^1_1$. The same holds for $\mathcal O(K)$.

*Proof.* $K$ is a computable Polish space ($\mathbb Q(i)$ resp. $\overline{\mathbb Q}$ dense, with computable metric). A tuple of entire functions is coded by its Taylor coefficient arrays, an element of Baire space. "The code converges on every polydisc" is arithmetical in the code. For an identity $P(z,X)=0$, each Taylor coefficient of $P(z,X)$ is a finite polynomial expression (Cauchy product) in the coefficients of the codes and of the constants, and its vanishing is $\Pi^0_1$ in the codes. (Corrected: the original said "absolutely convergent series"; the coefficients of a product of power series are finite sums. Harmless.) Solvability is "there exists a code with an arithmetical property", which is $\Sigma^1_1$. $\square$

## 3. Structure of the rings

Fix the data of the two cases.

* Complex: $D=\mathbb Z$, $\mu(w)=w+1$, $s=q-1=e^{2\pi iz}-1$ (zeros $\mathbb Z$, simple).
* $p$-adic: $D=\{a_n=p^{-n}:n\ge0\}$, $\mu(w)=w/p$, $s$ as in §0. Then $\mu(a_n)=a_{n+1}$.

In both cases $s_j=s(z_j)$ is in the language (complex: $s_j=q_j-1$).

**(R1) Restriction.** For $F\in\mathcal R$ and $d\in K$, $F(\cdot,d)$ and $F(d,\cdot)$ lie in $\mathcal A$, and restriction is a ring homomorphism sending $z_1\mapsto z$, $z_2\mapsto d$, $q_1\mapsto q$, $s_1\mapsto s$, $q_2\mapsto e^{2\pi id}$, $s_2\mapsto s(d)$ (horizontal case; vertical case symmetric).

**(R2) Extension.** For every family $(f_d)_{d\in D}$ in $\mathcal A$ there is $F\in\mathcal R$ with $F(\cdot,d)=f_d$ for all $d\in D$. Symmetrically for vertical lines.

*Proof, complex.* Let $L_n(w)=(e^{2\pi iw}-1)/(2\pi i(w-n))$, entire, $L_n(n)=1$, $L_n(m)=0$ for $m\ne n$. For $n\neq0$ let $M_n=\sup_{|z_1|\le|n|/2}|f_n|\cdot\sup_{|w|\le|n|/2}|L_n|$ and choose $k_n\ge0$ with $M_n2^{-k_n}\le2^{-|n|}$. Put
$$F=f_0(z_1)L_0(z_2)+\sum_{n\ne0}f_n(z_1)L_n(z_2)(z_2/n)^{k_n}.$$
On the bidisc of radius $\rho$, every term with $|n|\ge2\rho$ is bounded by $2^{-|n|}$, so the series converges locally uniformly and $F$ is entire. $F(z_1,m)=f_m(z_1)$.

*Proof, $p$-adic.* Let $c_n=\prod_{m\ne n}(1-p^{m-n})$ (convergent) and $L_n(w)=s(w)/((1-p^nw)c_n)$. Then $L_n(a_n)=1$ and $L_n(a_m)=0$ for $m\ne n$. By multiplicativity, $|L_n|_r=|s|_r/(|1-p^nw|_r|c_n|)\le|s|_r$, because $|1-p^nw|_r=\max(1,p^{-n}r)\ge1$, and each factor of $c_n$ has absolute value $1$ ($m>n$) or $p^{n-m}>1$ ($m<n$). For $n\ge1$ choose $k_n$ with $|f_n|_{p^{n/2}}\,p^{-nk_n/2}\le p^{-n}$, and put $k_0=0$ (Corrected: for $n=0$ the condition cannot be met by any $k_0$; one term does not affect convergence). Put $F=\sum_nf_n(z_1)L_n(z_2)(p^nz_2)^{k_n}$. The factor $(p^nw)^{k_n}$ equals $1$ at $a_n$. For $r\le p^{n/2}$ the $n$-th term has Gauss norm at most $|f_n|_r|s|_r(p^{-n}r)^{k_n}\le|s|_r\,|f_n|_{p^{n/2}}p^{-nk_n/2}\le|s|_rp^{-n}$. So for each $r$ the terms tend to $0$ in $|\cdot|_r$, and the ultrametric series converges to an entire function. $\square$

**(R3$'$) Division by $s_2$.** If $G\in\mathcal R$ vanishes on every line $z_2=d$, $d\in D$, then $G\in s_2\mathcal R$.

*Proof, complex.* Away from the lines $G/s_2$ is holomorphic. Near a point of $\{z_2=n\}$, $s_2=(z_2-n)u$ with $u$ a unit and $G=(z_2-n)\int_0^1\partial_2G(z_1,n+t(z_2-n))\,dt$. So $G/s_2$ is entire.
*Proof, $p$-adic.* Write $G=\sum_iG_i(z_2)z_1^i$. Each $G_i$ vanishes at every $a_n$, so $G_i=s\,H_i$ with $H_i\in\mathcal A$: on each closed disc, Weierstrass preparation writes $s$ as a polynomial with the zeros in the disc times a unit, and $G_i$ is divisible by that polynomial in the Tate algebra. Then $|H_i|_r=|G_i|_r/|s|_r$, so $\sum_iH_i(z_2)z_1^i$ converges and equals $G/s_2$. $\square$

**(R3) Point ideals.** Let $\lambda(z_2)$ be $z_2$ or $\mu(z_2)$, a polynomial with rational coefficients. If $Q\in\mathcal R$ vanishes at all points $(\lambda(d),d)$, $d\in D$, then $Q\in(s_2,\ z_1-\lambda(z_2))$. Also $Q(b_1,b_2)=0$ iff $Q\in(z_1-b_1,z_2-b_2)$.

*Proof.* $Q(z_1,z_2)-Q(\lambda(z_2),z_2)=(z_1-\lambda(z_2))B$ with $B$ entire. In the complex case $B=\int_0^1\partial_1Q(\lambda+t(z_1-\lambda),z_2)\,dt$. In the $p$-adic case $B=\sum_iQ_i(z_2)\sum_{j<i}z_1^j\lambda^{i-1-j}$ where $Q=\sum_iQ_i(z_2)z_1^i$; its Gauss norm on radius $r$ is bounded through $|Q_i|_{pr}(pr)^{i-1}\to0$. The one-variable function $Q(\lambda(w),w)$ vanishes on $D$, so it is $s(w)C(w)$ (simple zeros; in the $p$-adic case as in (R3$'$)). The single-point statement is the case of a point. $\square$

**(R4) One-variable definitions.** In $\mathcal A$ (a domain) with the constants of the line:

* $\kappa(c)$: "$c$ is constant". Complex: $c\in\{0,1\}$ or ($c$ and $c-1$ are units), correct by Picard's little theorem. $p$-adic: $c=0$ or $c$ is a unit, correct because a nonconstant entire function over the algebraically closed complete field $\mathbb C_p$ has a zero (Newton polygon), so the units are the nonzero constants.
* $\zeta(c)$: "$c\in\mathbb Z$". Complex: $\kappa(c)\wedge\exists Q\ (q-1=(z-c)Q)$. For constant $c$, $z-c$ divides $e^{2\pi iz}-1$ iff $e^{2\pi ic}=1$ iff $c\in\mathbb Z$. $p$-adic: $\kappa(c)\wedge\exists X,Y,Q\ \big(X^2-(z^2-1)Y^2=1\ \wedge\ Y-c=(z-1)Q\big)$. By Garcia-Fritz–Pasten (arXiv 1411.7109, Theorem 4.1, valid for every integral domain $R$ of characteristic $\ne2$ with a non-archimedean absolute value; for $R=\mathbb C_p$ this is the case of Lipshitz–Pheidas) the entire solutions of the Pell equation are $(\pm x_n,y_n)$, $n\in\mathbb Z$, with $x_n+y_n\sqrt{z^2-1}=(z+\sqrt{z^2-1})^n$. From $y_n=\sum_k\binom n{2k+1}z^{n-2k-1}(z^2-1)^k$ we get $y_n(1)=n$, and $y_{-n}=-y_n$. So $Y(1)$ ranges exactly over $\mathbb Z$.

Audit note (2026-12-07). Theorem 4.1 of arXiv 1411.7109 was read at the source: for an integral domain $R$ with a non-archimedean absolute value and $\mathrm{char}\,R\ne2$, the only solutions in $A_R$ (power series with $|c_n|r^n\to0$ for every $r$, i.e. entire functions when $R=\mathbb C_p$) of $X^2-(t^2-1)Y^2=1$ are $(\pm x_n,y_n)$. This matches the use. Independent re-derivation: put $z=(t+t^{-1})/2$, so $\sqrt{z^2-1}=(t-t^{-1})/2$; for entire $X,Y$ the function $h=X+Y\sqrt{z^2-1}$ is analytic on $\mathbb C_p^\times$ and $h(t)h(t^{-1})=X^2-(z^2-1)Y^2=1$. A unit of the ring of Laurent series converging on $\mathbb C_p^\times$ has a single dominant term at every radius (two tying terms give a zero on that circle), hence is $at^n$; then $h(t)h(t^{-1})=a^2=1$. So $h=\pm t^n$, $Y=\pm y_n=y_{\pm n}$.

Disjunctions of systems are systems in a domain: $\{A_i=0\}_i\vee\{B_j=0\}_j$ iff $A_iB_j=0$ for all $i,j$.

**Lemma 3.1 (linewise transfer).** Let $\varphi(\bar x)$ be a system $\exists\bar y\bigwedge_jP_j(z,\bar e,\bar x,\bar y)=0$ over $\mathcal A$, where $\bar e$ are the one-variable extra constants. Let $\varphi^{h}(\bar X)$ be the $\mathcal R$-system
$$\exists\bar Y\,\exists\bar C\ \bigwedge_jP_j(z_1,\bar e^{(1)},\bar X,\bar Y)=s_2C_j .$$
Then $\mathcal R\models\varphi^h(\bar X)$ iff $\mathcal A\models\varphi(\bar X(\cdot,d))$ for every $d\in D$. The vertical version $\varphi^v$ (roles of $z_1,z_2$ exchanged, $s_1$ in place of $s_2$) satisfies the same with vertical lines.

*Proof.* ($\Rightarrow$) Restrict to $z_2=d$ by (R1); $s_2$ restricts to $s(d)=0$. ($\Leftarrow$) For each $d$ pick witnesses $\bar y_d$ in $\mathcal A$, extend them by (R2) to $\bar Y$. Then $P_j(\dots)$ vanishes on every line $z_2=d$ and is divisible by $s_2$ by (R3$'$). $\square$

## 4. Proof of Theorems 1 and 2

Let $e$ be given, and $T=T_e$. If the root is not in $T$ (decidable), output a fixed unsolvable system. Fix a computable bijection $\langle\cdot\rangle:\mathbb N^{<\mathbb N}\to\mathbb N$ with $\langle\emptyset\rangle=0$. The relation
$$\mathrm{Succ}_T(a,b):\iff a,b\in\mathbb N,\ a=\langle\sigma\rangle,\ b=\langle\sigma^\frown k\rangle\text{ for some }k,\ \sigma^\frown k\in T$$
is decidable, uniformly in $e$. By the Davis–Putnam–Robinson–Matiyasevich theorem there is a polynomial $P_T\in\mathbb Z[a,b,w_1,\dots,w_m]$, computable from $e$, with $\mathrm{Succ}_T(a,b)\iff\exists w\in\mathbb Z^m\,P_T(a,b,w)=0$ for all $a,b\in\mathbb Z$.

**The system $\Phi_T$.** Unknowns $F,G,W_1,\dots,W_m,T_1,\dots,T_4$ and the witnesses of the formulas below.

(a) $\zeta^h(F)$, $\zeta^h(W_j)$, $\zeta^h(T_i)$: on every horizontal line of $D$ these are integer constants.
(b) $\zeta^v(G)$: on every vertical line $z_1=d$, $d\in D$, $G$ is an integer constant.
(c) $F-G\in(s_2,\ z_1-z_2)$.
(d) Complex: $(z_2+1+T_1^2+\dots+T_4^2)\cdot P_T(F,G,W)\in(s_2,\ z_1-z_2-1)$. $p$-adic: $P_T(F,G,W)\in(s_2,\ pz_1-z_2)$. (Corrected: the original wrote the generator $z_1-z_2/p$, whose coefficient $1/p$ is not in $\mathbb Z[L_p]$. Since $p$ is a unit of $\mathcal R$, $(s_2,pz_1-z_2)=(s_2,z_1-z_2/p)$, so (R3) applies unchanged and the membership is now a system over $\mathbb Z[L_p]$.)
(e) $F\in(z_1-a_0,\ z_2-a_0)$, where $a_0=0$ (complex) resp. $a_0=1$ ($p$-adic).

Ideal membership is existential ("$=s_2A+(z_1-\lambda)B$ for some $A,B$"), so $\Phi_T$ is a system over $\mathbb Z[L]$, computable from $e$.

Write $c_d=F(\cdot,d)$, $w_{j,d}$, $t_{i,d}$ for the horizontal constants and $g_d=G(d,\cdot)$ for the vertical ones. Index the line $a_n$ (resp. $n$) by $n$.

**Soundness.** Let $\Phi_T$ be solvable. By Lemma 3.1 and (R4), all $c_n,w_{j,n},t_{i,n},g_n$ are integers. By (R3) and (c), $c_n=g_n$, using the point $(d,d)$, which lies on the horizontal line $d$ and the vertical line $d$. By (d), at the point $(\mu(d),d)$, which lies on the horizontal line $d$ and the vertical line $\mu(d)$: complex, $(n+1+\sum_it_{i,n}^2)\,P_T(c_n,g_{n+1},w_n)=0$, and for $n\ge0$ the first factor is $\ge1$; $p$-adic, $P_T(c_n,g_{n+1},w_n)=0$ directly. So $\mathrm{Succ}_T(c_n,c_{n+1})$ for all $n\ge0$. By (e), $c_0=0=\langle\emptyset\rangle$. By induction $c_n=\langle\sigma_n\rangle$ with $\sigma_n\in T$ of length $n$, each extending the previous one. So $T$ has an infinite path.

**Completeness.** Let $\alpha$ be a path. Put $c_n=g_n=\langle\alpha\restriction n\rangle$ for $n\ge0$. Let $w_n$ be DPRM witnesses for $\mathrm{Succ}_T(c_n,c_{n+1})$ and $t_n=0$. In the complex case, for $n<0$ put $c_n=g_n=0$, $w_n=0$, and choose $t_n\in\mathbb Z^4$ with $\sum t_{i,n}^2=-n-1$ (Lagrange). Use (R2) to choose $F,W_j,T_i$ equal to these constants on the horizontal lines, and $G$ equal to $g_d$ on the vertical lines. Then (a), (b) hold by Lemma 3.1 (each constant integer satisfies $\zeta$ in $\mathcal A$). (c), (d), (e) hold by (R3), because the relevant polynomials vanish at all the relevant points. $\square$

Together with Proposition 2.1, the map $e\mapsto\Phi_{T_e}$ is a many-one reduction of IF, and Theorems 1 and 2 follow.

## 5. Proof of Theorem 3

**One-variable to two-variable.** The map $\iota_2:\mathcal O(\mathbb C)\to\mathcal O(\mathbb C^2)$, $f\mapsto f(z_2)$, is a ring homomorphism sending $z\mapsto z_2$. Restriction to a vertical line $z_1=a$ is a ring homomorphism back, sending $z_2\mapsto z$. So for a one-variable system $\psi$ with constant $z$, its copy $\psi^{(2)}$ (with $z_2$ for $z$) holds in $\mathcal O(\mathbb C^2)$ of $\bar X$ iff (by restriction) every vertical restriction satisfies $\psi$, and every pullback $\iota_2(\bar x)$ of a one-variable solution satisfies it.

**Lines.** Let $S_2$ satisfy $\sigma^{(2)}$ and $S_1$ satisfy $\sigma^{(1)}$. Every vertical restriction of $S_2$ vanishes on $\mathbb N$, so $S_2$ vanishes on the lines $z_2=n$, $n\in\mathbb N$; likewise $S_1$ on the lines $z_1=n$. In the system $\Phi_T$ replace $s_2,s_1$ by the unknowns $S_2,S_1$, add $\sigma^{(2)}(S_2)$ and $\sigma^{(1)}(S_1)$, replace $\zeta$ by the formula of (H$_\mathbb Z$), and keep $\kappa$ (Picard, in the plain language).

*Soundness* uses only the lines and points with index $n\in\mathbb N$, on which $S_1,S_2$ vanish. The ($\Rightarrow$) half of Lemma 3.1 needs only that $S_2$ vanishes on the line. (R3) is not needed for soundness. Extra zeros of $S_1,S_2$ only add conditions. So the argument of §4 goes through.

*Completeness*: take $S_j=e^{2\pi iz_j}-1$, which satisfies $\sigma^{(j)}$ by (H$_S$) and the pullback remark. Then everything is as in Theorem 1.

**(E) implies (H$_\mathbb Z$) and (H$_S$).** Let $\varepsilon(c,u)$ define $\{(c,e^{cz})\}$. Then $c\in\mathbb Z$ iff $\kappa(c)$ and $\exists u,u_1,Q$: $\varepsilon(1,u_1)\wedge\varepsilon(c,u)\wedge u-1=(u_1-1)Q$. This is the argument of ExponentialsAndTorusFibresOverEntireFunctions: $e^z-1$ has simple zeros at $2\pi i\mathbb Z$, and it divides $e^{cz}-1$ iff $c\in\mathbb Z$. For (H$_S$) take
$$\sigma(S):\ \exists\tau,v,U,Q\ \big(\kappa(\tau)\wedge\tau v=1\wedge\varepsilon(\tau,U)\wedge S=U-1\wedge S=(z-1)Q\big).$$
Then $S=e^{\tau z}-1$ with $e^\tau=1$, $\tau\ne0$, so $\tau=2\pi ik$, $k\ne0$, and $S$ vanishes on $\tfrac1k\mathbb Z\supseteq\mathbb Z$. $\tau=2\pi i$ gives $e^{2\pi iz}-1$. $\square$

## 6. Proof of Theorem 4 and Proposition 5

*Theorem 4.* Let $\iota$ define $I_{\mathbb N}$. Then $Q(n)=0$ for all $n\in\mathbb N$ iff $\iota(Q)\wedge\exists r\,(r^2=2\wedge\iota(rQ))$: an entire $r$ with $r^2=2$ is the constant $\pm\sqrt2$, and $Q(n),\sqrt2Q(n)\in\mathbb Z$ forces $Q(n)=0$. The system: $\iota(F)$, $\iota(W_j)$, $\chi(F,F')$, "$P_T(F,F',W)$ vanishes on $\mathbb N$", $z\mid F$. Soundness: $c_n=F(n)\in\mathbb Z$, $F'(n)=c_{n+1}$, $\mathrm{Succ}_T(c_n,c_{n+1})$, $c_0=0$. Completeness: interpolate $F$ with $F(n)=\langle\alpha\restriction n\rangle$ and $W_j$ with the witnesses (Weierstrass interpolation), and take $F'$ from (H$_{\mathrm{sh}}$). Then $P_T(F,F',W)$ vanishes on $\mathbb N$ and lies in $I_{\mathbb N}$. The upper bound is Proposition 2.1. $\square$

*Proposition 5.* By interpolation (Weierstrass–Mittag-Leffler), a PW-system is solvable iff for every $n\in\mathbb N$ there is $w\in\mathbb C^k$ with all $Q_i(n,w)\in\mathbb Z$. For fixed $n$ this is "$\exists m\in\mathbb Z^r\ \exists w\in\mathbb C^k\bigwedge_iQ_i(n,w)=m_i$", which is $\Sigma_1$ because the existential theory of $\mathbb C$ with algebraic parameters is decidable, uniformly. So the class is $\Pi^0_2$. Hardness: for a DPRM polynomial $P_e(n,x)$ describing the $n$-th instance of a $\Pi^0_2$-complete set such as $\{e:\varphi_e\text{ total}\}$, use the conditions $W_j\in I_{\mathbb N}$ (take $Q=W_j$) together with $P_e(z,W)\in I_{\mathbb N}$, $\sqrt2P_e(z,W)\in I_{\mathbb N}$. $\square$

*Remark (one variable without coupling).* Under only (H$_\mathbb Z$), all known Diophantine relations of $\mathcal O(\mathbb C)$ couple values at different points only through finitely many constants and through rigid transcendental witnesses. We do not know a positive-existential coupling of $f(n)$ with $f(n+1)$. Whether $\mathrm{H10}(\mathcal O(\mathbb C),\{z\})$ is $\Sigma^1_1$-hard under (E) is open. It is $\Sigma_1$-hard under (E), by the companion package.

## 7. Corollary 6

A $\Sigma^1_1$-complete set is not $\Pi^1_1$, hence not hyperarithmetical ($\Delta^1_1$, Suslin–Kleene) and not arithmetical. Its complement is $\Pi^1_1$-complete. A $1$-equivalence with the halting set would make it $\Sigma_1$. $\square$

## 8. What is not covered

* $\mathcal O(\mathbb C_p^2)$ in the plain language $\{z_1,z_2\}$. The obstruction: no known positive-existential formula forces a function with infinitely many zeros. All known witnesses over $\mathbb C_p$ (Pell solutions, constants) are polynomials or constants.
* Positive characteristic. Garcia-Fritz–Pasten interpret $\mathbb Z$ through indices of Pell solutions (and $\{t^n\}$), not as constants. Our coupling transports constants along lines, so it does not apply as is.
* One complex variable: Theorem 4 needs a shift-type coupling, which is not known to be Diophantine.
* Real rings ($C^\omega(\mathbb R^2)$, $C^0(\mathbb R^2)$ with $\sin\pi x_j$): the linewise definition of $\mathbb Z$ needs constancy, which Picard supplies over $\mathbb C$ and the absence of units supplies over $\mathbb C_p$. We have no real analogue.

## References

* J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978).
* L. Lipshitz, T. Pheidas, An analogue of Hilbert's tenth problem for p-adic entire functions, J. Symbolic Logic 60 (1995).
* N. Garcia-Fritz, H. Pasten, Uniform positive existential interpretation of the integers in rings of entire functions of positive characteristic, J. Number Theory 156 (2015); arXiv 1411.7109.
* T. Pheidas, X. Vidaux, Hilbert's tenth problem for complex meromorphic functions in several variables, arXiv 1711.09412.
* D. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux, The Diophantine problem for rings of exponential polynomials, Ann. Sc. Norm. Super. Pisa (2022); arXiv 2004.00612.
* H. Pasten, Hilbert's tenth problem for rings of holomorphic functions of bounded order, arXiv 2406.12791.
* R. M. Robinson, Undecidable rings, Trans. AMS 70 (1951).
* J. Becker, C. W. Henson, L. Rubel, First-order conformal invariants, Ann. of Math. 112 (1980).
* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955).
* Y. Matiyasevich, Enumerable sets are Diophantine (1970); M. Davis, H. Putnam, J. Robinson (1961).
