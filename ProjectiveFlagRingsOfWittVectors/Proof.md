# Projective flag rings of Witt vectors: proofs

Status: informal, not independently audited.

## 0. Setting

$X=\mathbb N^{\mathbb N}$ (Baire space). For a set $I$, $\mathbb Z^I$ is the ring of all functions $I\to\mathbb Z$. Big Witt vectors commute with products: Witt coordinates, the ring operations, $F_m$ and $V_m$ are given by universal integer polynomials coordinatewise, so
$$W(\mathbb Z^I)=\prod_{i\in I}W(\mathbb Z)\quad\text{as rings with }F_2,V_2,$$
and the projection $\pi_i$ to the factor $i$ is a homomorphism commuting with $F_2,V_2$. Through the ghost map ($\mathbb Z^I$ is torsion-free) an element is a family of ghost sequences $(a_n(i))_{n\ge1}$, each satisfying Dwork's congruences (D).

We use the notation of the companion package OrdinalCalibrationOfUnsolvableWittSystems: $F=F_2$, $E=V_2(1)$, $v=v_2$, $\delta_k(Y)=(y_{2^k}-y_{2^{k-1}})/2^k$, and the scaling system $\nu(N)$: $F(N)=2N$, $(E-2)(N-2)=0$, with unique solution $N_n=2^{v(n)+1}$.

**Encoding a real.** For $x\in\mathbb Z^{\mathbb N_{\ge1}}$ let $\mathrm{enc}(x)\in W(\mathbb Z)$ have ghost coordinates $\mathrm{enc}(x)_n=\sum_{k=1}^{v(n)}2^kx(k)$. It satisfies (D) (for odd $\ell$ the coordinates at $n$ and $n/\ell$ agree; for $\ell=2$ they differ by $2^{v(n)}x(v(n))$), and $\delta_k(\mathrm{enc}(x))=x(k)$.

**The tautological element.** $\xi\in W(\mathbb Z^X)$ is the element with $\pi_x(\xi)=\mathrm{enc}(x)$ for every $x\in X$. More generally, for $X^m$ and $1\le j\le m$, $\xi_j\in W(\mathbb Z^{X^m})$ has $\pi_{(x_1,\dots,x_m)}(\xi_j)=\mathrm{enc}(x_j)$.

**Rings and sorts.**
* The *product ring* $R=W(\mathbb Z^X)$ with $+,\cdot,F_2,V_2$ and the named element $\xi$.
* The *pair* $(R,R_0)$, where $R_0\subseteq R$ is the subring of constant families (the diagonal copy of $W(\mathbb Z)$, closed under $F_2,V_2$).
* The *flag of depth $m$*: $R_m=W(\mathbb Z^{X^m})\supseteq R_{m-1}\supseteq\dots\supseteq R_0$, where $R_j$ is the subring of families depending only on $(x_1,\dots,x_j)$ (the image of $W(\mathbb Z^{X^j})$ under pullback along the projection, an injective homomorphism commuting with $F_2,V_2$), with named $\xi_1,\dots,\xi_m\in R_m$.

$\mathrm{H10}$ of a sorted structure is the set of finite systems of polynomial equations over $\mathbb Z[\text{named elements}]$, with $F_2,V_2$ allowed in terms, each unknown carrying a sort, that have a solution with each unknown in its sort. For the product ring all unknowns have sort $R$.

## 1. The fibre principle

**Lemma 1.1.** Let $\Phi(\bar Z)$ be a system over $W(\mathbb Z^I)$ whose named elements are $\bar p$. Then $\Phi$ is solvable in $W(\mathbb Z^I)$ iff for every $i\in I$ the system $\Phi_i$ (named elements replaced by $\pi_i(\bar p)$) is solvable in $W(\mathbb Z)$.

*Proof.* ($\Rightarrow$) apply $\pi_i$. ($\Leftarrow$) by the axiom of choice pick a solution $\bar z_i$ of each $\Phi_i$; the family $(\bar z_i)_i$ is an element of $\prod_iW(\mathbb Z)=W(\mathbb Z^I)$ and satisfies $\Phi$ because equations are checked factorwise. $\square$

**Corollary 1.2 (parameters are needed).** If $\Phi$ has no named elements, $\Phi$ is solvable in $W(\mathbb Z^I)$ ($I\ne\emptyset$) iff it is solvable in $W(\mathbb Z)$. So without the tautological element the product ring has exactly the $\Sigma^1_1$-complete $\mathrm{H10}$ of $W(\mathbb Z)$.

## 2. The fibre system with real parameters

**Lemma 2.1.** Let $u\ge0$ and let $R^{\bar w}(\sigma)$ be a relation, primitive recursive uniformly in finite strings, defining for each $\bar w=(w_1,\dots,w_u)\in(\mathbb Z^{\mathbb N_{\ge1}})^u$ the tree $S^{\bar w}=\{\sigma: \forall\tau\sqsubseteq\sigma\ R(\bar w\restriction|\tau|,\tau)\}$. There is a system $\Lambda_R(P_1,\dots,P_u;\bar U)$ over $(W(\mathbb Z);F_2,V_2)$, computable from an index of $R$, such that for all $P_1,\dots,P_u\in W(\mathbb Z)$:
(a) if $\Lambda_R(\bar P;\bar U)$ is solvable, then $S^{\bar w}$ has an infinite path, where $w_j=(\delta_k(P_j))_{k\ge1}$;
(b) if $P_j=\mathrm{enc}(w_j)$ for all $j$ and $S^{\bar w}$ has a path, then $\Lambda_R(\bar P;\bar U)$ is solvable.

*Proof.* Let $\mathrm{Succ}_R(a,b,e_1,\dots,e_u)$ say: $a=\langle\rho_1,\dots,\rho_u,\sigma\rangle$ with all $|\rho_j|=|\sigma|$, $b=\langle\rho_1^\frown e_1,\dots,\rho_u^\frown e_u,\sigma^\frown t\rangle$ for some $t$, and $R(\bar\rho^\frown\bar e,\tau)$ for every $\tau\sqsubseteq\sigma^\frown t$ (with $\bar\rho^\frown\bar e$ cut to length $|\tau|$). This is decidable; let $P_R(a,b,\bar e,\bar c)$, $\bar c=(c_1,\dots,c_m)$, be an integer Diophantine representation (MRDP). Homogenise: with $D\ge\deg P_R$,
$$Q_R(N,A,B,\bar G,\bar C)=(2N)^DP_R\big(A/N,\ B/(2N),\ G_1/N,\dots,G_u/N,\ C_1/N,\dots,C_m/N\big)\in\mathbb Z[N,A,B,\bar G,\bar C].$$
$\Lambda_R$ has unknowns $\bar U=(N,Y,X_1,\dots,X_m)$ and equations
$$\nu(N),\quad (E-2)(FY-Y)=0,\quad Q_R\big(N,\ FY-Y,\ F^2Y-FY,\ FP_1-P_1,\dots,FP_u-P_u,\ FX_1-X_1,\dots,FX_m-X_m\big)=0 .$$
At $n=2^{k-1}$: $N_n=2^k$, $(FZ-Z)_n=N_n\delta_k(Z)$ for every $Z$, $(F^2Y-FY)_n=2N_n\delta_{k+1}(Y)$. So the last equation at $n$ is $(2N_n)^DP_R(\delta_k(Y),\delta_{k+1}(Y),\delta_k(\bar P),\delta_k(\bar X))=0$.

(a) Hence $\mathrm{Succ}_R(\delta_k(Y),\delta_{k+1}(Y),w_1(k),\dots,w_u(k))$ for all $k\ge1$; the root equation gives $\delta_1(Y)=0=\langle\emptyset,\dots,\emptyset\rangle$. By induction $\delta_{k+1}(Y)=\langle w_1\restriction k,\dots,w_u\restriction k,\sigma_{k}\rangle$ with $|\sigma_k|=k$, $\sigma_k\sqsubseteq\sigma_{k+1}$ and $\sigma_k\in S^{\bar w}$. The union of the $\sigma_k$ is a path.

(b) Let $\alpha$ be a path, $d_k=\langle w_1\restriction(k-1),\dots,w_u\restriction(k-1),\alpha\restriction(k-1)\rangle$, $c(k)$ a witness tuple for $P_R(d_k,d_{k+1},w_1(k),\dots,w_u(k),\cdot)=0$. Take $y_n=f(v(n))$, $(x_l)_n=g_l(v(n))$ with $f(k)=f(k-1)+2^kd_k$, $g_l(k)=g_l(k-1)+2^kc_l(k)$, $f(0)=g_l(0)=0$. Since $P_j=\mathrm{enc}(w_j)$ has ghost coordinates depending only on $v(n)$, at *every* index $n$ (with $v=v(n)$) all relevant differences equal $2^{v+1}$ times $d_{v+1}$, $w_j(v+1)$, $c(v+1)$, and $(F^2Y-FY)_n=2^{v+2}d_{v+2}$, so the last equation holds at $n$. The root equation holds since $d_1=0$; (D) holds as in the companion proof. $\square$

Only the chain $1,2,4,\dots$ is read in (a); in (b) all chains $n_0\cdot2^j$ ($n_0$ odd) carry identical data. This asymmetry is harmless: soundness never needs the other chains, and completeness is only invoked with encoded parameters.

## 3. Upper and lower bounds

**Theorem 3.1.** $\mathrm{H10}(W(\mathbb Z^{\mathbb N^{\mathbb N}});F_2,V_2,\xi)$ is $\Pi^1_2$-complete.

*Proof.* Upper bound. By Lemma 1.1, $\Phi$ is solvable iff $\forall x\in X$: $\Phi_x$ (with $\xi\mapsto\mathrm{enc}(x)$) is solvable in $W(\mathbb Z)$. The latter is $\Sigma^1_1$ in $x$, uniformly in $\Phi$ ($\mathrm{enc}(x)$ is computable from $x$; then the companion upper bound). So the set is $\Pi^1_2$.

Lower bound. Every $\Pi^1_2$ set has the form $A=\{e: \forall x\in X\ \exists z\in X\ \forall n\ R(e,x\restriction n,z\restriction n)\}$ with $R$ primitive recursive. For fixed $e$ apply Lemma 2.1 with $u=1$ and the relation $R(e,\cdot,\cdot)$; let $\Phi_e=\Lambda_{R(e)}(\xi;\bar U)$. If $e\in A$, then for each $x$ the tree $S^x$ has a path and $\pi_x(\xi)=\mathrm{enc}(x)$, so each fibre is solvable by 2.1(b), and $\Phi_e$ is solvable by Lemma 1.1. If $\Phi_e$ is solvable, each fibre is, and 2.1(a) with $\delta_k(\mathrm{enc}(x))=x(k)$ gives a path through $S^x$ for every $x$, so $e\in A$. (Integer-valued $x$ versus $\mathbb N$-valued: restrict by a computable bijection inside $R$.) $\square$

**Theorem 3.2.** $\mathrm{H10}$ of the pair $(W(\mathbb Z^{\mathbb N^{\mathbb N}}),W(\mathbb Z))$ with $F_2,V_2,\xi$ is $\Sigma^1_3$-complete.

*Proof.* Upper bound. A solution consists of unknowns $\bar Y$ of sort $R_0$ (constants $\bar y\in W(\mathbb Z)$) and unknowns of sort $R$. By the proof of Lemma 1.1 applied with the $\bar Y$ fixed, $\Phi$ is solvable iff $\exists\bar y\in W(\mathbb Z)\ \forall x\ [\Phi_x(\bar y)$ solvable in $W(\mathbb Z)]$, which is $\exists\,\forall\,\Sigma^1_1=\Sigma^1_3$.

Lower bound. $A=\{e: \exists y\,\forall x\,\exists z\,\forall n\ R(e,y\restriction n,x\restriction n,z\restriction n)\}$, $R$ primitive recursive, $y\in\mathbb Z^{\mathbb N_{\ge1}}$. Let $\Phi_e$ be: one unknown $Y$ of sort $R_0$, and $\Lambda_{R(e)}(Y,\xi;\bar U)$ with $\bar U$ of sort $R$ (Lemma 2.1, $u=2$). If $e\in A$ with witness $y$, put $Y=\mathrm{enc}(y)$ (a constant family); for each $x$ the fibre has parameters $\mathrm{enc}(y),\mathrm{enc}(x)$ and $S^{y,x}$ has a path, so 2.1(b) and Lemma 1.1 give a solution. If $\Phi_e$ is solvable with $Y=\bar y\in W(\mathbb Z)$, put $y=(\delta_k(\bar y))_k$; for every $x$ the fibre is solvable, and 2.1(a) gives a path through $S^{y,x}$. So $e\in A$. $\square$

**Theorem 3.3 (flags).** For every $m\ge1$, $\mathrm{H10}$ of the flag $R_m\supseteq\dots\supseteq R_0$ with $F_2,V_2,\xi_1,\dots,\xi_m$ is $\Sigma^1_{2m+1}$-complete, and $\mathrm{H10}$ of the truncated flag $R_m\supseteq\dots\supseteq R_1$ (no constant sort) is $\Pi^1_{2m}$-complete.

*Proof.* Upper bound. An unknown of sort $R_j$ is a family $Y(x_1,\dots,x_j)$. Choosing families sort by sort and using the axiom of choice at each level (as in Lemma 1.1), solvability is equivalent to
$$\exists\bar y_0\ \forall x_1\ \exists\bar y_1\ \forall x_2\ \cdots\ \forall x_m\ \big[\Phi_{(x_1,\dots,x_m)}(\bar y_0,\dots,\bar y_{m-1})\text{ solvable in }W(\mathbb Z)\big],$$
where $\bar y_j\in W(\mathbb Z)$ is the value at $(x_1,\dots,x_j)$ of the sort-$R_j$ unknowns, and the bracket absorbs the sort-$R_m$ unknowns as a $\Sigma^1_1$ condition. (Direction $\Leftarrow$: choose $\bar y_j$ as functions of $(x_1,\dots,x_j)$ by AC.) The prefix $\exists\forall\cdots\forall$ has $2m$ real blocks followed by $\Sigma^1_1$: $\Sigma^1_{2m+1}$. Without $R_0$ the prefix starts with $\forall$: $\Pi^1_{2m}$.

Lower bound. Normal form $\exists y_0\forall x_1\exists y_1\cdots\forall x_m\exists z\forall n\,R$. Use Lemma 2.1 with parameters $Y_0,\dots,Y_{m-1}$ (unknowns of sorts $R_0,\dots,R_{m-1}$) and $\xi_1,\dots,\xi_m$; completeness takes $Y_j=\mathrm{enc}(y_j(x_1,\dots,x_j))$ for Skolem functions $y_j$ (AC), soundness reads $\delta$-sequences on the chain of $1$ in each fibre exactly as in Theorem 3.2. $\square$

So every projective set is many-one reducible to $\mathrm{H10}$ of some flag ring, and the flags realize the complete degrees $\Pi^1_2,\Sigma^1_3,\Pi^1_4,\Sigma^1_5,\dots$.

## 4. Absoluteness and independence

Each theorem above is provable in ZFC, uniformly: for each system $\Phi$ there is a projective sentence $\theta_\Phi$, computable from $\Phi$, with $\mathrm{ZFC}\vdash(\Phi\text{ solvable}\leftrightarrow\theta_\Phi)$, where the rings are interpreted in each model of ZFC by the same definitions; and conversely every projective sentence $\theta$ of the right class has a system $\Phi_\theta$ with $\mathrm{ZFC}\vdash(\theta\leftrightarrow\Phi_\theta\text{ solvable})$.

**Corollary 4.1 (product ring stays absolute).** For every system $\Phi$ over the product ring, "$\Phi$ is solvable" is equivalent to a $\Pi^1_2$ sentence, hence absolute between $V$, $L$ and all forcing extensions (Shoenfield). The ring has cardinality $2^{2^{\aleph_0}}$ and is not real-presented, yet no forcing independence arises. Its $\mathrm{H10}$ is strictly above $\Sigma^1_1$ and $\Pi^1_1$ (a $\Pi^1_2$-complete set is neither $\Sigma^1_2$ nor $\Pi^1_1$).

**Corollary 4.2 (forcing independence at $\Sigma^1_3$).** Let $\theta_L$ be "there is a real not in $L$". The set $\{x:x\in L\}$ is $\Sigma^1_2$ (Gödel; Shoenfield), so $\theta_L$ is $\Sigma^1_3$. The fixed system $\Phi_L:=\Phi_{\theta_L}$ over the pair is solvable in a Cohen extension of $L$ and unsolvable in $L$. Hence "$\Phi_L$ is solvable" is independent of ZFC (if ZFC is consistent), by forcing.

**Corollary 4.3 (inaccessible strength at $\Pi^1_4$).** Let $\theta_{\mathrm{in}}$ be "$\omega_1^{L[a]}<\omega_1$ for every real $a$". Then $\theta_{\mathrm{in}}$ is $\Pi^1_4$, so there is a fixed system $\Phi_{\mathrm{in}}$ over the truncated flag of depth 2 with $\mathrm{ZFC}\vdash(\Phi_{\mathrm{in}}\text{ solvable}\leftrightarrow\theta_{\mathrm{in}})$, and
$$\mathrm{Con}(\mathrm{ZFC}+\Phi_{\mathrm{in}}\text{ solvable})\iff\mathrm{Con}(\mathrm{ZFC}+\text{there is an inaccessible cardinal}).$$
$\Phi_{\mathrm{in}}$ is unsolvable in $L$.

*Proof.* Complexity: every ordinal below $\omega_1^{L[a]}$ is coded by a real in $L[a]$, so $\theta_{\mathrm{in}}\iff\forall a\,\exists b\,[b\in\mathrm{WO}\wedge\forall c\,((c\in L[a]\wedge c\in\mathrm{WO})\to|c|<|b|)]$. Here $c\in L[a]$ is $\Sigma^1_2(a,c)$, $\mathrm{WO}$ is $\Pi^1_1$, and $|c|<|b|$ for well-orders is $\Sigma^1_1$; the matrix in $c$ is $\Pi^1_2$, the bracket is $\Sigma^1_3$, and $\theta_{\mathrm{in}}$ is $\Pi^1_4$.
($\Rightarrow$) Assume $\theta_{\mathrm{in}}$. Then $\omega_1$ is regular in $V$, hence in $L$. For $\alpha<\omega_1$ take a real $a$ coding $\alpha$; then $(\alpha^+)^L\le(\alpha^+)^{L[a]}\le\omega_1^{L[a]}<\omega_1$ (in $L[a]$, $\alpha$ is countable, so $(\alpha^+)^{L[a]}=\omega_1^{L[a]}$). So $\omega_1$ is a regular limit cardinal of $L$, i.e. inaccessible in $L$, and $L\models$ ZFC + an inaccessible.
($\Leftarrow$) If $\kappa$ is inaccessible, after the Lévy collapse $\mathrm{Col}(\omega,{<}\kappa)$ we have $\kappa=\omega_1$ and every real lies in an intermediate extension by $\mathrm{Col}(\omega,{<}\alpha)$ for some $\alpha<\kappa$, in which $\omega_1$ is below $\kappa$; so $\omega_1^{L[a]}<\kappa=\omega_1$. These are the standard properties of the Lévy collapse used by Solovay (1970); we did not re-open a source, so this direction is labelled classical.
In $L$, $\omega_1^{L[0]}=\omega_1$, so $\theta_{\mathrm{in}}$ fails. $\square$

## 5. The projective barrier: what flags cannot carry

**Theorem 5.1.** Assume ZFC is consistent. No parameter-free projective sentence $\theta$ satisfies $\mathrm{ZFC}\vdash(\theta\leftrightarrow\mathrm{CH})$ or $\mathrm{ZFC}\vdash(\theta\leftrightarrow\neg\mathrm{CH})$, and none satisfies $\mathrm{ZFC}\vdash(\theta\leftrightarrow\mathrm{SH})$ or $\mathrm{ZFC}\vdash(\theta\leftrightarrow\neg\mathrm{SH})$ (SH: the Suslin hypothesis). Consequently no system over any real-presented ring whose presentation is parameter-free definable, over the product ring, the pair, or any flag ring has solvability ZFC-provably equivalent to CH, $\neg$CH, SH or $\neg$SH.

*Proof.* A projective sentence quantifies only over naturals and reals, so its truth depends only on the set of reals; forcing that adds no reals preserves it. Let $M$ be any model of ZFC.
CH: the forcing $\mathrm{Col}(\omega_1,2^{\aleph_0})$ is countably closed, adds no reals and forces CH. If $\mathrm{ZFC}\vdash\theta\leftrightarrow\mathrm{CH}$, then $\theta$ holds in $M[G]$, hence in $M$. So $\theta$ holds in every model, $\mathrm{ZFC}\vdash\theta$, $\mathrm{ZFC}\vdash\mathrm{CH}$, contradicting Cohen. If $\mathrm{ZFC}\vdash\theta\leftrightarrow\neg\mathrm{CH}$, the same argument gives $\mathrm{ZFC}\vdash\neg\theta$, i.e. $\mathrm{ZFC}\vdash\mathrm{CH}$ again.
SH: adding a Cohen subset of $\omega_1$ with countable conditions is countably closed, adds no reals, and forces $\diamondsuit$, which implies $\neg$SH (Jensen). The same argument gives $\mathrm{ZFC}\vdash\neg\mathrm{SH}$, contradicting the consistency of SH (Solovay–Tennenbaum), in both cases ($\theta\leftrightarrow\mathrm{SH}$ forces $\neg\theta$ everywhere; $\theta\leftrightarrow\neg\mathrm{SH}$ forces $\theta$ everywhere).
The consequence: for all these rings, solvability is ZFC-provably equivalent to a projective sentence (Ceiling package Theorem 1 for real-presented rings; Section 3 here). $\square$

The forcing facts used (countably closed forcing adds no reals; $\mathrm{Col}(\omega_1,2^{\aleph_0})$ forces CH; countably closed $\mathrm{Add}(\omega_1,1)$ forces $\diamondsuit$; $\diamondsuit\Rightarrow\neg$SH; Con(SH)) are classical (Cohen, Jensen, Solovay–Tennenbaum) and were not re-opened.

**Remark 5.2 (where CH does live).** The Sierpiński ring $\mathbb F_2^{\mathbb R^2}/(V+H)$ of the Ceiling package carries CH because its ideals are defined by *countability of sections*, a condition on arbitrary subsets of $\mathbb R^2$, not on reals. Theorem 5.1 shows some such non-projective ingredient is necessary for CH- or SH-type independence.

**Remark 5.3 (large cardinals erase flag independence).** Under sufficiently strong large-cardinal hypotheses (a proper class of Woodin cardinals), projective statements are absolute between $V$ and its set-forcing extensions (Woodin; cited, not re-opened). Then every flag-ring solvability statement has a forcing-invariant truth value. The independence in Corollaries 4.2–4.3 is relative to ZFC alone, of the same kind as the independence of projective regularity properties.

## 6. What is left open

* A natural ring with $\Sigma^1_2$-complete (or $\Pi^1_3$, $\Sigma^1_4$, …) $\mathrm{H10}$. The flags realize only $\Pi^1_{2m}$ and $\Sigma^1_{2m+1}$ because every fibre contributes a full $\Sigma^1_1$ block. An even level would need a fibre ring whose $\mathrm{H10}$ with real parameters is arithmetical in the parameters, yet can still read the parameters. $W(\mathbb Z_p)$ is compact ($\Pi^0_1$) but cannot test membership of integer codes; growth-bounded entire functions ($\Sigma^0_2$, GrowthBounds package) are a candidate we did not verify.
* Borel sections instead of all sections. With $B(X,W(\mathbb Z))$ the fibre principle becomes a Borel-uniformization problem; the $\Sigma^1_2$ upper bound of the Ceiling package (§2.3) applies, and the exact level is open.
* Whether the sort predicates can be replaced by natural operators (an averaging or symmetrization operator on $W(\mathbb Z^X)$) while keeping $\Sigma^1_3$.
