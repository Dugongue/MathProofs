# Invariants of compiled systems see only arithmetical shadows

Status: informal, not independently audited.

## 0. Setting

A *rule* is a c.e. relation $R\subseteq\mathbb N^2$ with an integer core $\mathcal P^R(x,y;\bar w)$: $R(x,y)$ iff $\exists\bar w\in\mathbb Z^m\ \mathcal P^R(x,y;\bar w)=0$, and $\mathcal P^R=0$ forces $x,y\ge0$. Every $\Sigma^1_1$ problem has a rule (companion packages *UniversalSigmaOneOneDiophantineEquations* [U], Thm 1.1, and *CompilingInfinitaryWitnessProblemsIntoRingEquations* [C]). The compiled objects are:

* $\Psi_R$ over $(W(\mathbb Z);+,\cdot,F_2,V_2)$: unknowns $N,Y,\bar X$; equations $F_2N=2N$, $(V_2(1)-2)(N-2)=0$, $\mathcal Q^R=(2N)^D\mathcal P^R(\Delta_1/N,\Delta_2/2N,\bar\Xi/N)=0$, with $\Delta_1=F_2Y-Y$, $\Delta_2=F_2^2Y-F_2Y$, $\Xi_j=F_2X_j-X_j$ ([U, §3]);
* $\Phi_R$ over $\mathcal O(\mathbb C^2)$ with $z_j,q_j=e^{2\pi iz_j}$, $s_j=q_j-1$: unknowns $F,G,\bar W,\bar T$ and witnesses; integrality lifts (a), (b); couplings (c) at $(n,n)$ and (d) at $(n+1,n)$ ([U, §4]).

Each is solvable iff $R$ has an infinite chain. For a tree $T$, the rule is $\mathrm{Succ}_T$ and chains are paths.

The question: for a concrete invariant from Witt theory, algebraic geometry, local–global arithmetic or Nevanlinna theory, what exactly does it say about the original problem?

## 1. Local data carry no information

**Robust core.** Given a core $\mathcal P=(\mathcal P_1,\dots,\mathcal P_r)$, let $\mathcal P^\sharp=(\rho\mathcal P_1,\dots,\rho\mathcal P_r)$ with two new witness unknowns $u,v$ and
$$\rho=(2u-1)(3v-1).$$
Over $\mathbb Z$, $\rho\ne0$, so $\mathcal P^\sharp$ and $\mathcal P$ have the same integer solvability for every $(x,y)$. Write $\Psi^\sharp_R,\Phi^\sharp_R$ for the compilations of $\mathcal P^\sharp$ (degree raised by $2$, two more witness unknowns). By Theorem 1.2 of [C] they still compile the original problem.

**Dwork's lemma in the form needed.** Let $A$ be a torsion-free ring in which, for every prime $\ell$, either $\ell$ is a unit or $A/\ell A$ has the identity as Frobenius ($x^\ell\equiv x$). Then the ghost image of $W(A)$ is the set of sequences with $a_n\equiv a_{n/\ell}\pmod{\ell^{v_\ell(n)}A}$ for all primes $\ell\mid n$. The congruences for unit $\ell$ are empty. This holds for $\mathbb Z[1/6]$, the localisations $\mathbb Z_{(p)}$, $\mathbb Z_p$, and every $\mathbb Q$-algebra ($\mathbb Q_p,\mathbb Q,\mathbb R,\mathbb C$, where the ghost map is bijective). This is the form of Dwork's lemma used in DiophantineProblemsOverWittVectors.

**Theorem 1.1 (Witt side).** For every rule $R$, $\Psi^\sharp_R$ is solvable over $W(A)$ for every
$$A\in\{\mathbb Z[1/6]\}\cup\{\mathbb Z_{(p)},\ \mathbb Z_p,\ \mathbb Q_p: \ p\text{ prime}\}\cup\{\mathbb Q,\mathbb R,\mathbb C\},$$
while over $W(\mathbb Z)$ it is solvable iff $R$ has an infinite chain.

*Proof.* Every listed $A$ contains $\tfrac12$ or $\tfrac13$ ($\mathbb Z_{(2)},\mathbb Z_2,\mathbb Q_2$ contain $\tfrac13$; the others contain $\tfrac12$). Take $N$ with ghost $2^{v_2(n)+1}$ (it lies in $W(\mathbb Z)\subseteq W(A)$), $Y=0$, and all $X_j=0$ except one:

* if $\tfrac12\in A$: $X_u$ with ghost $x_n=2^{v_2(n)}-1$;
* otherwise: $X_v$ with ghost $x_n=\tfrac13(2^{v_2(n)+1}-2)$.

Membership in $W(A)$: for odd $\ell$ the coordinates at $n$ and $n/\ell$ coincide. For $\ell=2$ the difference is $2^{v-1}$, resp. $\tfrac23\,2^{v-1}$ ($v=v_2(n)$), which is divisible by $2^v$ in $A$ exactly because $\tfrac12\in A$, resp. $\tfrac13\in A$ (in the second case $2$ is not a unit, but $2^{v-1}\cdot\frac23=2^v\cdot\frac13$). At every index $n$: $(F_2X_u-X_u)_n/N_n=2^{v}/2^{v+1}=\tfrac12$, resp. $(F_2X_v-X_v)_n/N_n=\tfrac13$. So the factor $\rho$ of every homogenised core equation vanishes at every index: $(\mathcal Q^\sharp_i)_n=(2N_n)^D\cdot\mathcal P_i(\dots)\cdot0=0$. The two equations for $N$ hold. The statement over $W(\mathbb Z)$ is [C, Thm 1.2]. $\square$

**Corollary 1.2 (no sheaf property).** Inside $W(\mathbb Q)$, $W(\mathbb Z)=W(\mathbb Z[\tfrac12])\cap W(\mathbb Z[\tfrac13])$. (On ghost coordinates: the values lie in $\mathbb Z[\frac12]\cap\mathbb Z[\frac13]=\mathbb Z$; the $2$-adic congruences come from the second factor, the $3$-adic ones from the first, the others from either.) Every $\Psi^\sharp_R$ is solvable over both $W(\mathbb Z[\frac12])$ and $W(\mathbb Z[\frac13])$, while solvability over the intersection is $\Sigma^1_1$-complete. So solvability is not determined by solvability on the members of the open cover $\{\operatorname{Spec}\mathbb Z[\frac12],\operatorname{Spec}\mathbb Z[\frac13]\}$, nor by solvability over all localisations and completions together.

**Theorem 1.3 (analytic side).** For every rule $R$ and every point $x\in\mathbb C^2$, $\Phi^\sharp_R$ is solvable in the ring of germs $\mathcal O_{\mathbb C^2,x}$ and in its completion $\mathbb C[[z-x]]$. The same holds in $\mathcal O(\Omega)$ for every bounded open $\Omega\subseteq\mathbb C^2$ whose first projection omits $\tfrac12$ or omits $\tfrac13$.

*Proof.* Let $\gamma\in\{\frac12,\frac13\}$ be a value not taken by $z_1$ on $\Omega$ (for germs at $x$: $\gamma\ne x_1$). Let $c^*\notin\{0,1\}$ be a constant outside the closures of both projections of $\Omega$ (for germs: $c^*\notin\{0,1,x_1,x_2\}$). Put every one of $F,G,\bar W,\bar T$ equal to the constant $c^*$, except the robust witness ($u$ if $\gamma=\frac12$, $v$ if $\gamma=\frac13$), which is the constant $\gamma$. Lift witnesses for a constant $c\in\{c^*,\gamma\}$: $U=1/c$, $V=1/(c-1)$, $Q=(q_1-1)/(z_1-c)$ (resp. $(q_2-1)/(z_2-c)$ for the vertical lift), all $C_\ell=0$. These are holomorphic on $\Omega$ because $z_1-c$ and $z_2-c$ have no zeros there. So every lifted equation holds exactly. (c): $F-G=0$. (d): the left side contains $\rho=0$. All ideal witnesses are $0$. Formal completions follow from germs. $\square$

So the Σ¹₁ content is invisible to every local or semi-local test, analytic or arithmetic. On the analytic side it lives in a global fact on each line: Picard's theorem plus the zeros of $q_1-1$ at *all* integers. On the Witt side it lives in integrality at $2$ and at $3$ simultaneously.

## 2. The Witt truncation shadow

**Definition 2.1.** For a system $\mathfrak E$ over $(W(\mathbb Z);F_2,V_2)$ and $L\ge1$, $\mathrm{Sat}_L(\mathfrak E)$ means: some tuple in $W(\mathbb Z)$ satisfies every equation of $\mathfrak E$ at every ghost index $n\le L$. The *truncation shadow* is $\mathrm{Sh}(\mathfrak E):\iff\forall L\ \mathrm{Sat}_L(\mathfrak E)$. Every invariant defined through the finite-length Witt vectors $W_{\{1,\dots,M\}}(\mathbb Z)$ is a function of the $\mathrm{Sat}_L$.

**Lemma 2.2.** $\mathrm{Sat}_L(\mathfrak E)$ is $\Sigma^0_1$, uniformly in $(\mathfrak E,L)$. Hence $\mathrm{Sh}$ is $\Pi^0_2$.

*Proof.* The equations at indices $\le L$ involve ghost coordinates at indices $\le M=2^cL$, where $c$ bounds the nesting of $F_2$ in $\mathfrak E$. Ghost coordinates at indices $\le M$ are $\sum_{d\mid n}d\,x_d^{n/d}$ in the Witt coordinates $x_1,\dots,x_M$, which are arbitrary integers, and any such finite family extends (say by $x_d=0$ for $d>M$). So $\mathrm{Sat}_L$ is "there are integers $x_1..x_M$ (for each unknown) satisfying finitely many polynomial equations", a $\Sigma^0_1$ condition. $\square$

**Theorem 2.3 (shadow = finite chains).** Let $2^j\le L<2^{j+1}$. Then $\mathrm{Sat}_L(\Psi_R)$ holds iff $R$ has a finite chain $d_1,\dots,d_{j+2}$ ($j+1$ steps). Hence $\mathrm{Sh}(\Psi_R)$ holds iff $R$ has arbitrarily long finite chains.

*Proof.* At odd $n\le L$, $(V_2(1)-2)(N-2)=0$ gives $N_n=2$, and $F_2N=2N$ at indices $\le L$ gives $N_{2^tu}=2^{t+1}$ whenever $2^{t-1}u\le L$. For any $Y$, the numbers $\delta^{(u)}_t(Y)=(y_{2^tu}-y_{2^{t-1}u})/2^t$ ($u$ odd) are integers by Dwork's congruence at $\ell=2$. The core equation at the index $2^{t-1}u$ reads $(2N)^D\mathcal P^R(\delta^{(u)}_t(Y),\delta^{(u)}_{t+1}(Y),\delta^{(u)}_t(\bar X))=0$, exactly as in [U, Thm 3.2]. For $u=1$ the indices $2^{t-1}\le L$ are $t=1,\dots,j+1$. So $\mathrm{Sat}_L$ yields the chain $\delta_1(Y),\dots,\delta_{j+2}(Y)$.

Conversely, given a chain $d_1..d_{j+2}$ with core witnesses $c(1..j+1)$, put $f(0)=0$, $f(t)=f(t-1)+2^td_t$ for $t\le j+2$, and $y_n=f(\min(v_2(n),j+2))$; similarly for the $X_j$. Dwork's congruences hold (odd $\ell$: equal coordinates; $\ell=2$: differences $2^vd_v$ or $0$). At an index $n\le L$ with $v=v_2(n)\le j$ the core equation needs $(d_{v+1},d_{v+2})$, available since $v+2\le j+2$. $\square$

**Corollary 2.4 (the shadow for the four compiled families).**

| family | $\mathrm{Sh}$ says | gap between shadow and solvability |
|---|---|---|
| trees ($\mathrm{Succ}_T$) | $T$ has nodes of every length (height $\omega$) | well-founded trees of height $\omega$: a $\Pi^1_1$-complete set |
| ill-founded linear orders | the order has finite descending chains of every length: true for **every** infinite order | the whole problem |
| infinite cliques | the graph has finite cliques of every size | e.g. $\bigsqcup_nK_n$ |
| isomorphism | for every $t$ some finite partial isomorphism covers $\{0..t\}$ in domain and range | e.g. $A=\bigsqcup_nK_n$, $B=A\sqcup K_\omega$: shadow holds, $A\not\cong B$ |
| real algebraic orbits | orbits of every finite length exist | e.g. the countdown on $\mathbb R^2$: $x=s^2$, $x'=x-1$ |

*Proof of the table.* Read Theorem 2.3 through each rule. Trees: a chain of length $L$ is a sequence of one-step extensions inside $T$. Height-$\omega$ well-founded trees are $\Pi^1_1$-complete: map $T$ to $T'=\{\emptyset\}\cup\{\langle0\rangle^\frown\sigma: \sigma\in T\}\cup\{\langle i+1\rangle^\frown0^l:l\le i\}$. $T'$ always has height $\omega$, and it is ill-founded iff $T$ is. Orders: any $L$ elements listed in decreasing order form a chain. Cliques: a chain of $L$ steps adds $L$ pairwise adjacent vertices. Isomorphism: for the example, every finite part of $K_\omega$ maps into a large enough $K_n$, distinct components to distinct components; but $B$ has an infinite clique and $A$ does not. Orbits: from $x_0=k\ge0$ the orbit survives $\lfloor k\rfloor+1$ steps and then needs $x<0=s^2$, so it stops; every finite length occurs. $\square$

**Proposition 2.5 (Mittag-Leffler).** Let $X_L$ be the set of chains of length $L$ and $X_{L+1}\to X_L$ truncation. Solvability of $\Psi_R$ is nonemptiness of $\varprojlim X_L$; the shadow is nonemptiness of every $X_L$. If the system $(X_L)$ satisfies the Mittag-Leffler condition (for each $t$ the images of $X_L$ in $X_t$ stabilise), then shadow implies solvability. The Mittag-Leffler condition is arithmetical ($\Pi^0_4$: the images are c.e. sets, and stabilisation is $\forall t\,\exists L_0\,\forall L\ge L_0$ equality of c.e. sets). So "shadow + Mittag-Leffler" is an arithmetical *sufficient* condition, and by $\Sigma^1_1$-completeness no arithmetical condition is also necessary.

*Proof.* The classical fact: an inverse sequence of nonempty sets with the Mittag-Leffler property has nonempty limit (pass to the stable images, which form a surjective inverse system). Complexity as indicated. $\square$

## 3. The growth dictionary over $\mathcal O(\mathbb C^2)$

For an entire function $H$ on $\mathbb C^2$ let $M_H(r)=\max_{|z_1|,|z_2|\le r}|H|$.

**Theorem 3.1 (lower bound).** For every solution of $\Phi_R$: $F$ is constant $c_n$ on the line $z_2=n$, $(c_n)_{n\ge0}$ is an $R$-chain, and $|c_n|\le M_F(n)$. Likewise the core witnesses $\bar w_n=\bar W(0,n)$ satisfy $|\bar w_n|\le M_{\bar W}(n)$.

*Proof.* Soundness of [U, Thm 4.2], and evaluation at $(0,n)$. $\square$

**Theorem 3.2 (upper bound).** There is a constant $K$ depending only on the core $\mathcal P^R$ (its degree and coefficients) such that for every chain $(d_n)_{n\ge0}$ with core witnesses $\bar w_n$, $\Phi_R$ has a solution all of whose components $H$ satisfy
$$\log M_H(r)\le K\,(r+1)\log(r+2)\,\big(1+\log B(2r+4)\big)\qquad(r\ge0),$$
where $B(s)=2+\max_{0\le n\le s}(|d_n|+|\bar w_n|)$.

*Proof.* **Interpolation in one variable.** Let $L_n(w)=(e^{2\pi iw}-1)/(2\pi i(w-n))$. Then $M_{L_n}(\rho)\le e^{2\pi(\rho+2)}$ for all $n$ and $\rho\ge0$ (bound the numerator where $|w-n|\ge1$; use the maximum principle on the disc $|w-n|\le1$ otherwise). For integers $(a_n)_{n\in\mathbb Z}$ let
$$\varphi(w)=a_0L_0(w)+\sum_{n\ne0}a_nL_n(w)\Big(\frac wn\Big)^{k_n},\qquad k_n=\Big\lceil|n|+\log_2(|a_n|+1)+\tfrac{2\pi}{\ln2}\big(\tfrac{|n|}2+2\big)\Big\rceil .$$
For $|w|\le r$ the terms with $|n|\ge2r$ are at most $2^{-|n|}$. The terms with $|n|<2r$ are at most $|a_n|e^{2\pi(r+2)}r^{k_n}$ with $k_n=O(r+\log(A+1))$, where $A=\max_{|n|<2r}|a_n|$. Hence $\varphi(n)=a_n$ and
$$\log M_\varphi(r)\le K_0\,(r+1)\log(r+2)\,\big(1+\log(A+2)\big)$$
with an absolute $K_0$.

**The solution.** In the completeness proof of [U, Thm 4.2] all line data are constants. So take $F=\varphi_F(z_2)$, $\bar W=\bar\varphi_W(z_2)$, $\bar T=\bar\varphi_T(z_2)$, $G=\varphi_G(z_1)$, interpolating $c_n=g_n=d_n$ ($n\ge0$), $0$ ($n<0$), the witnesses, and the padding values ($|t_{i,n}|\le\sqrt{|n|}$). Lift witnesses: $U,V$ interpolate $1/c_n,1/(c_n-1)$ (bounded by $1$). $Q$ is glued from the line data $f_n(z_1)=(q_1-1)/(z_1-c_n)$, for which $M_{f_n}(\rho)\le2e^{2\pi(\rho+2)}$ uniformly in $n$, as $\sum_nf_n(z_1)L_n(z_2)(z_2/n)^{k'_n}$ with $k'_n=O(|n|)$; so $\log M_Q(r)=O((r+1)\log(r+2))$. The quotients $C_\ell$ and $A_0,A_i$ are residuals divided by $s_2$ (or $s_1$). For fixed $z_1$, use the maximum principle in $z_2$ on a circle $|z_2|=\rho\in[r,r+1]$ at distance $\ge\frac12$ from $\mathbb Z$, where $|e^{2\pi iz_2}-1|\ge c_0>0$ (an absolute constant). This gives $M_{\text{res}/s_2}(r)\le M_{\text{res}}(r+1)/c_0$. The $B$-witnesses are difference quotients, bounded by Cauchy's estimate: $M_B(r)\le M_{\text{res}}(2r+2)$ up to constants. Each residual is a fixed polynomial in the previous functions, so its $\log M$ is at most $\deg\mathcal P^R+3$ times the largest $\log M$ of its inputs, plus $O(\log r)$. Collecting these bounds, with the data on lines $|n|\le2r+4$ entering, gives the claim. $\square$

**Corollary 3.3 (two-sided dictionary).** Write $\mathrm{gr}(R)$ for the set of growth rates $n\mapsto\max_{m\le n}(|d_m|+|\bar w_m|)$ of chains with witnesses, and $\mathrm{gr}(\Phi_R)$ for the set of $r\mapsto\max_HM_H(r)$ over solutions. Then $\mathrm{gr}(\Phi_R)$ and $\mathrm{gr}(R)$ determine each other up to the explicit distortion
$$b\ \mapsto\ \exp\big(K(r+1)\log(r+2)(1+\log b(2r+4))\big)\qquad\text{and}\qquad M\mapsto M(n).$$
For decidable rules the minimal witnesses are computable from $(d_n,d_{n+1})$, so $\mathrm{gr}(R)$ is, up to a computable distortion, the growth of chains alone.

**Corollary 3.4 (Nevanlinna characteristic).** For any solution, the one-variable entire function $\psi(\zeta)=F(0,\zeta)$ has $\psi(n)=c_n$ and Nevanlinna characteristic
$$T(r,\psi)\ \ge\ \tfrac13\log\max_{0\le n\le r/2}|c_n| .$$
For the solution of Theorem 3.2, $T(r,\psi)\le\log^+M_F(r)$ is bounded by the right side there.

*Proof.* For entire $\psi$ and $|z|<R$, $\log|\psi(z)|\le\frac{R+|z|}{R-|z|}\,m(R,\psi)$. This follows from the Poisson integral representation of the harmonic majorant of the subharmonic function $\log^+|\psi|$ on the disc of radius $R$, with the Poisson kernel bounded by $\frac{R+|z|}{R-|z|}$. For entire $\psi$, $m=T$. Take $R=r$, $|z|=r/2$: $\log M_\psi(r/2)\le3T(r,\psi)$. $\square$

**Corollary 3.5 (no hyperarithmetical growth bound).** There is a rule $R=\mathrm{Succ}_T$, $T$ computable, such that $\Phi_R$ is solvable and for every solution and every hyperarithmetical $g: \mathbb N\to\mathbb N$, $M_F(r)>g(r)$ for infinitely many $r$. The same holds for $T(r,F(0,\cdot))$ in place of $M_F$. Moreover, for every solution, the growth function $r\mapsto\lceil M_F(r)\rceil$ computes a path of $T$ after one jump.

*Proof.* Use a coding with $\sigma(i)\le\langle\sigma\rangle$. Let $T$ be a computable tree with a path but no hyperarithmetical path (Kleene). Given a solution, $c_n=\langle\sigma_n\rangle$ codes the path $f=\bigcup\sigma_n$, and $f(i)\le c_{i+1}\le M_F(i+1)$. Put $g=\lceil M_F\rceil$. The $g$-bounded part of $T$ above $\sigma_0$ is a finitely branching tree, computable in $g$ with a bound computable in $g$, and it has a path ($f$). Its leftmost path is computable in $g'$. So if $M_F\le g$ held eventually for a hyperarithmetical $g$ (absorb finitely many exceptions into $\sigma_0$), $T$ would have a hyperarithmetical path. For $T(r,\psi)$ use Corollary 3.4. $\square$

**Theorem 3.6 (where growth decides: exactly the compact part).** For a uniformly c.e. family of rules $(R_e)_{e\in\mathcal F}$ with cores $\mathcal P^{R_e}$ computable from $e$, the following are equivalent:
1. there is a computable $g(e,r)$ such that every solvable $\Phi_{R_e}$ has a solution with $M_H(r)\le g(e,r)$ for all components;
2. there is a computable $h(e,n)$ such that every $R_e$ that has a chain has one with witnesses satisfying $|d_n|+|\bar w_n|\le h(e,n)$.

If they hold, solvability on $\mathcal F$ is $\Pi^0_1$ (relative to the membership problem for $\mathcal F$).

*Proof.* (1)⇒(2): Theorem 3.1. (2)⇒(1): Theorem 3.2. $\Pi^0_1$: under (2), $\Phi_{R_e}$ is solvable iff there is an $h$-bounded chain with witnesses. That is iff for every $L$ there is an $h$-bounded sequence $(d_n,\bar w_n)_{n\le L}$ with $\mathcal P^{R_e}(d_n,d_{n+1};\bar w_n)=0$ for $n<L$, by König's lemma for the finitely branching tree of such sequences. Each instance is a bounded search, hence decidable. $\square$

So Nevanlinna/growth information decides solvability on a family iff the original problem has computably bounded witnesses there, i.e. iff the family was arithmetical (indeed $\Pi^0_1$) from the start. Examples: finitely branching computable trees with computable branching bound; orbits in a compact phase space ([C, Prop 5.3]). Where the problem is genuinely $\Sigma^1_1$-hard, growth only measures how fast the witnesses grow, a recursion-theoretic invariant (domination properties of the class of paths), translated through Theorem 3.2.

| family | minimal solution growth $\asymp$ | decides on |
|---|---|---|
| trees | growth of the slowest path code | computably bounded trees ($\Pi^0_1$, König) |
| ill-founded orders | slowest descending sequence, as codes | orders whose descents are computably bounded |
| infinite cliques | slowest increasing enumeration of an infinite clique | graphs with computably sparse-bounded cliques |
| isomorphism | growth of $t\mapsto\max(h(\le t),h^{-1}(\le t))$ for the best isomorphism $h$ | pairs with computably bounded isomorphisms |
| real orbits | escape rate $\max_{t\le n}|\xi_t|$ of the slowest orbit (as box codes) | compact phase space ($\Pi^0_1$) |

## 4. Individual solutions carry no further invariants

**Proposition 4.1.** If $(F,G,\bar W,\bar T,\dots)$ solves $\Phi_R$, then for all entire $H,H'$ the tuple $(F+s_2H,\ G+s_1H',\ \bar W,\bar T)$ extends to a solution (with new lift and ideal witnesses).

*Proof.* Line restrictions are unchanged ($s_2$ vanishes on $z_2=n$, $s_1$ on $z_1=n$), so the lifts hold by the linewise lemma ([A, Lemma 3.1]). $F+s_2H-G-s_1H'$ differs from $F-G$ by an element of $(s_2,s_1)$. Since $s_1-s_2$ vanishes on $z_1=z_2$, it lies in $(s_2,z_1-z_2)$, so (c) persists. For (d), $\mathcal P_i(F+s_2H,G+s_1H',\bar W)-\mathcal P_i(F,G,\bar W)\in(s_1,s_2)$. Moreover $s_1$ restricted to $\{z_1=z_2+1\}$ equals $s_2$ there, so $s_1\in(s_2,z_1-z_2-1)$. Then apply [A, (R3)]. $\square$

**Corollary 4.2 (value distribution is free).** Let $(F,\dots)$ solve $\Phi_R$ with chain values $c_n$. For every $a\in\mathbb C\setminus\{c_n:n\in\mathbb Z\}$ (with $c_n$ the line values, also for $n<0$) there is a solution whose restriction to the diagonal $\zeta\mapsto F(\zeta,\zeta)$ omits the value $a$. So $a$ is Picard-exceptional, with Nevanlinna deficiency $\delta(a)=1$. In particular deficiencies, defect relations and Picard exceptional values of solutions are not invariants of the instance. Only the values on the lattice $\{(n,n)\}$, i.e. the chain, and the infimal growth (Theorem 3.2) are.

*Proof.* By Weierstrass interpolation choose entire $g$ with $e^{g(n)}=c_n-a$ for all $n\in\mathbb Z$, and put $f=a+e^g$, which omits $a$. Then $F(\zeta,\zeta)-f(\zeta)$ vanishes at every integer, so it equals $(e^{2\pi i\zeta}-1)h(\zeta)$ with $h$ entire (simple zeros). By Proposition 4.1 with $H(z_1,z_2)=-h(z_1)$, the function $F+s_2H$ belongs to a solution, and on the diagonal it equals $F(\zeta,\zeta)-(e^{2\pi i\zeta}-1)h(\zeta)=f(\zeta)$. $\square$

## 5. Algebraic invariants of the equation itself

Through the universal form ([U]), all instances of a $\Sigma^1_1$ problem are the equations $\mathfrak U_{k,e}$, $e\in\mathbb N$, whose coefficients are polynomials in $e$. Consider any invariant of the polynomial system as an algebraic object (over $\mathbb Q$, over $\mathbb Q(z_1,z_2,q_1,q_2)$, or of the fibre core $\{\mathcal P(k,e;x,y,\bar w)=0\}$) that is constructible in algebraic families. Examples are dimension, number of geometric components, smoothness, degree, Betti numbers and Euler characteristic. For fixed $k$, such an invariant is constant for all $e$ outside a finite set: the fibres over the generic point of the $e$-line spread out over a dense open subset, and a dense open subset of $\mathbb A^1$ misses finitely many points. Hence no such invariant determines solvability on any line $\{(k,e):e\in\mathbb N\}$ whose solvable set is infinite and coinfinite, in particular on a $\Sigma^1_1$-complete one.

(Status: proved modulo the classical constructibility theorems of EGA IV, cited without theorem numbers. A general barrier theorem of this type, for arbitrary tame invariants, is the subject of a parallel analysis and is not claimed here.)

## References

* B. Dwork; M. Hazewinkel, *Witt vectors I*, arXiv 0804.3888 (Dwork's lemma).
* S. C. Kleene (computable trees without hyperarithmetical paths); D. König.
* N. Bourbaki, *Théorie des ensembles*, Ch. III (Mittag-Leffler condition for inverse limits).
* R. Nevanlinna; W. K. Hayman, *Meromorphic functions* (characteristic, Poisson–Jensen; the inequality used is re-derived above).
* K. Weierstrass (interpolation); E. Picard.
* A. Grothendieck, EGA IV (constructibility).
* Companion packages: UniversalSigmaOneOneDiophantineEquations [U], CompilingInfinitaryWitnessProblemsIntoRingEquations [C], AnalyticCompletenessOfDiophantineProblemsInTwoVariables [A], DiophantineProblemsOverWittVectors, GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo, WitnessEffectivityLadderForAnalyticHilbertTenth.
