# A zero-set criterion for $\Sigma^1_1$-completeness of Hilbert's tenth problem over $\mathcal O(\mathbb C^2)$

Status: written proof, not independently audited.

Companion package *HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete* ([A]) proves $\Sigma^1_1$-completeness with the constants $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$. The proof there uses the exponential only for three things: lines $z_j\in\mathbb Z$ cut out by a function with simple zeros, the integers as Diophantine constants, and the shift $n\mapsto n+1$ to couple consecutive lines. We show the shift is not needed, and isolate what the named function must provide.

## 1. The criterion

For $D\subseteq\mathbb C$ write $(\mathbb C;D)$ for the field $\mathbb C$ with a unary predicate $D$. A set $S\subseteq\mathbb C$ is *Diophantine over $(\mathbb C;D)$* if there is a polynomial system $P(x,y,d)=0$ over $\mathbb Z$ with $x\in S\iff\exists y\in\mathbb C^a\,\exists d\in D^b\ P(x,y,d)=0$.

**Theorem 1.** Let $s\in\mathcal O(\mathbb C)$ be computable (as a point of the Fréchet space), with infinitely many zeros, all simple, zero set $D$. Suppose $\mathbb Z$ is Diophantine over $(\mathbb C;D)$. Then $\mathrm{H10}(\mathcal O(\mathbb C^2),\{z_1,z_2,s(z_1),s(z_2)\})$ is $\Sigma^1_1$-complete. The same holds if the Diophantine definition of $\mathbb Z$ uses finitely many further constants $c_1..c_r\in\mathbb C$, provided these are added to the language as constant functions.

**Corollary 2 (examples).** $\Sigma^1_1$-complete for the language $\{z_1,z_2,s(z_1),s(z_2)\}$ with:
1. $s=\sin\pi z$ ($D=\mathbb Z$);
2. $s=1/\Gamma$ ($D=-\mathbb N$; $\mathbb Z=D-D$);
3. $s=z\prod_{n\ge1}(1-z/n^k)$, $k\ge2$ ($D=\{n^k\}$; by Hilbert–Waring every natural number is a sum of $g(k)$ elements of $D$, so $\mathbb N=D+\dots+D$ and $\mathbb Z=\mathbb N-\mathbb N$);
4. $s=$ the Weierstrass $\sigma$-function of the lattice $\mathbb Z[i]$ ($D=\mathbb Z[i]$; $\mathbb Z$ is Diophantine over $\mathbb Z[i]$ by Denef 1975, and quantifiers over $\mathbb Z[i]$ are quantifiers over $D$);
5. $s=e^z-1$ together with the constant $\pi$ ($D=2\pi i\mathbb Z$; $x\in\mathbb Z\iff\exists y,d\ (y^2=-1\wedge d\in D\wedge d=2\pi yx)$, both signs of $y$ giving $D$).

Item 5 can also be seen through the automorphism $F(z)\mapsto F(z/2\pi i)$ of $\mathcal O(\mathbb C^2)$. Without $\pi$: $\mathbb Q$ is Diophantine over $(\mathbb C;2\pi i\mathbb Z)$ ($x\in\mathbb Q\iff\exists d,d'\in D\ (dx=d'\wedge d\ne0)$, with $d\neq0$ written as $\exists v\,dv=1$), and whether $\mathbb Z$ is remains OPEN here.

## 2. Proof of Theorem 1

Upper bound: [A, Prop. 3.1] ($s$ computable). Notation: $\mathcal A=\mathcal O(\mathbb C)$, $\mathcal R=\mathcal O(\mathbb C^2)$, $s_j=s(z_j)$.

**Structure.** (R1) restriction to lines $z_2=d$ is a homomorphism $\mathcal R\to\mathcal A$ with $z_1\mapsto z$, $s_1\mapsto s$, $s_2\mapsto0$ for $d\in D$. (R2) For every family $(f_d)_{d\in D}$ there is $F\in\mathcal R$ with $F(\cdot,d)=f_d$: list $D=\{d_0,d_1,\dots\}$ by nondecreasing modulus, $L_j(w)=s(w)/((w-d_j)s'(d_j))$ (entire, $L_j(d_i)=\delta_{ij}$), and $F=\sum_jf_{d_j}(z_1)L_j(z_2)(z_2/d_j)^{k_j}$ with $k_j$ chosen so that the $j$-th term is $\le2^{-j}$ on the bidisc of radius $|d_j|/2$ (for $d_j=0$ omit the factor); since $|d_j|\to\infty$ the series converges locally uniformly. (R3$'$) If $G$ vanishes on all lines $z_2=d$, $d\in D$, then $G\in s_2\mathcal R$ (simple zeros; local division). Hence Lemma 4.1 of [A] (linewise transfer of positive-existential formulas in the one-variable language $\{z,s\}$) holds verbatim.

**Points with a variable abscissa.** Let $\Lambda\in\mathcal R$ be constant on each line $z_2=d$, with value $\lambda_d$. Then $Q\in(s_2,\ z_1-\Lambda)\iff Q(\lambda_d,d)=0$ for all $d\in D$. ($\Leftarrow$: $Q-Q(\Lambda,z_2)=(z_1-\Lambda)B$ with $B=\int_0^1\partial_1Q(\Lambda+t(z_1-\Lambda),z_2)\,dt$; the function $Q(\Lambda(z_1,z_2),z_2)$ equals $Q(\lambda_d,d)=0$ on the line $z_2=d$, so it lies in $s_2\mathcal R$ by (R3$'$).) Special case $\Lambda=z_2$: the points $(d,d)$.

**One-variable formulas** (in $\mathcal A$ with $z,s$): $\kappa(c)$: $c$ is constant (little Picard, as in [A, 5.1]); $\delta(c)$: $\kappa(c)\wedge\exists Q\ s=(z-c)Q$, defines $D$ among constants; $\zeta(c)$: $\kappa(c)\wedge$ the Diophantine definition of $\mathbb Z$ over $(\mathbb C;D)$ with its $\mathbb C$-variables replaced by unknowns satisfying $\kappa$ and its $D$-variables by unknowns satisfying $\delta$. In $\mathcal A$, $\zeta$ defines the integer constants. Superscripts $h$/$v$ denote the linewise lifts of Lemma 4.1 on horizontal lines $z_2\in D$ / vertical lines $z_1\in D$.

**The system $\Phi_e$** for a computable tree $T_e$ (with $\mathrm{Succ}_e$, $P_e$ from DPRM as in [A, §6]). Unknowns: horizontal $F$ (path codes), $I$ (labels), $W_1..W_m$ (DPRM witnesses), $\Lambda$ (successor line); vertical $G_F$, $G_I$; a constant $c^*$; witnesses.
1. $\zeta^h(F),\zeta^h(I),\zeta^h(W_j)$; $\delta^h(\Lambda)$; $\zeta^v(G_F),\zeta^v(G_I)$; $\kappa(c^*)$ and $s_1\in(z_1-c^*)$ (so $c^*\in D$).
2. $F-G_F$, $I-G_I\in(s_2,z_1-z_2)$.
3. $G_I-I-1\in(s_2,z_1-\Lambda)$ and $P_e(F,G_F,W)\in(s_2,z_1-\Lambda)$ (each equation of $P_e$).
4. $I,\ F\in(z_1-c^*,z_2-c^*)$.

*Soundness.* On the horizontal line $d\in D$: integers $f_d,i_d,w_d$ and $\lambda_d\in D$; on the vertical line $d'\in D$: integers $g_{d'},j_{d'}$. (2) at $(d,d)$: $g_d=f_d$, $j_d=i_d$. (3) at $(\lambda_d,d)$, which lies on the horizontal line $d$ and on the vertical line $\lambda_d\in D$: $i_{\lambda_d}=i_d+1$ and $P_e(f_d,f_{\lambda_d},w_d)=0$, i.e. $\mathrm{Succ}_e(f_d,f_{\lambda_d})$. (4): $i_{c^*}=0$, $f_{c^*}=0=\langle\emptyset\rangle$. Put $d^0=c^*$, $d^{n+1}=\lambda_{d^n}$. Then $f_{d^n}=\langle\sigma_n\rangle$ with $\sigma_n\in T_e$ of length $n$ and $\sigma_{n+1}\supset\sigma_n$, by induction; so $T_e$ has a path. (The labels $i_{d^n}=n$ are not needed for soundness; they make the chain injective, which is harmless and shows $D$ is used along an infinite set of lines.)

*Completeness.* Let $\alpha\in[T_e]$. Enumerate $D=\{d^0,d^1,\dots\}$ bijectively, $c^*=d^0$, and set $\lambda_{d^n}=d^{n+1}$, $i_{d^n}=n$, $f_{d^n}=\langle\alpha\restriction n\rangle$, $w_{d^n}$ a DPRM witness for $\mathrm{Succ}_e(f_{d^n},f_{d^{n+1}})$; vertical functions $g_{d^n}=f_{d^n}$, $j_{d^n}=n$. Every condition holds on every line, because every line carries a nonnegative label: no padding for "negative" lines is needed. Glue all data and all one-variable witnesses (of $\kappa,\delta,\zeta$: constants, the quotients $s/(z-c)$, and the witnesses of the definition of $\mathbb Z$, which exist since the values are integers) with (R2); (R3$'$) and the point lemma give the ideal memberships. $\square$

*Self-check.* Quantifier order: the successor map $d\mapsto\lambda_d$ is existentially chosen by the solution, so no Diophantine definition of an ordering of $D$ is needed. The only global constant is $c^*$. Uniformity: $e\mapsto\Phi_e$ is computable since the Diophantine definition of $\mathbb Z$ is fixed. The language is exactly $\{z_1,z_2,s_1,s_2\}$ (plus the $c_i$ in the parametric version).

## 3. What the criterion leaves open

1. **One transcendental function in one variable only**, e.g. $\{z_1,z_2,e^{2\pi iz_2}\}$: modulo $s_2$ the ring is $\prod_{n}\mathcal O(\mathbb C)$, and any coupling between lines must come from a Diophantine family of functions rigid across lines (such as functions independent of $z_2$, or integer-constant on transverse curves); none is known. OPEN.
2. **$\{z_1,z_2,e^{z_1},e^{z_2}\}$ without $\pi$**: reduces to whether $\mathbb Z$ is Diophantine over $(\mathbb C;2\pi i\mathbb Z)$. OPEN.
3. **Zero sets without arithmetic**: if $D$ is, e.g., $\{\log n\}$, the criterion needs $\mathbb Z$ Diophantine over $(\mathbb C;D)$, which we do not know.
4. **Other domains.** Bidisc, products of annuli, $\mathbb C\times\mathbb D$: on disc-like lines little Picard fails and no Diophantine definition of the constants is available, so the mechanism stops at the constants. Real-analytic or $C^\infty$ functions on $\mathbb R^2$ with $\sin\pi x_j$: same obstacle (constants). The plain languages $\{z_1,z_2\}$ and one-variable $\mathcal O(\mathbb C)$ are known open problems and are not addressed.

## Weakest step

The convergence choice in (R2) for an arbitrary discrete zero set (the factors $(z_2/d_j)^{k_j}$ with $|d_j|\to\infty$); routine. Corollary 2(4) relies on Denef's theorem as cited.

## References

* [A] HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete (companion package).
* J. Denef, Hilbert's tenth problem for quadratic rings, Proc. AMS 48 (1975).
* D. Hilbert, Beweis für die Darstellbarkeit der ganzen Zahlen durch eine feste Anzahl n-ter Potenzen (Waringsches Problem), Math. Ann. 67 (1909).
* Davis, Putnam, Robinson, Matiyasevich (DPRM); S. C. Kleene ($\Sigma^1_1$-completeness of ill-founded trees).
