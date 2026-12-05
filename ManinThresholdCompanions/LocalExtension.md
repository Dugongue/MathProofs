# Local and global extension: profinite extension is decidable at the cutoff

**Status.** Written informal proofs, not independently audited. Theorems 1 and 2 depend on two inputs that are not reproved here: (a) the four steps of the finite congruence model of [ManinExtensionProgram/FiniteCongruenceModel.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionProgram/FiniteCongruenceModel.md), with the twisted spaces below substituted for the split ones (the substitution is described, not rewritten line by line); (b) Ax's decidability of the existential theory of the rings $\mathbb Z/m\mathbb Z$, whose statement was read in Derakhshan–Macintyre but whose proof was not checked.

## 0. Setting

- $Y$ is a simply connected finite simplicial complex with minimal model $(\Lambda V,\partial)$, $V^1=0$, and $d_0=d_0(Y)$ is the least degree with $\partial|_{V^{d_0}}\neq0$. The first relation of $H^*(Y;\mathbb Q)$ is in degree $d_0+1$, and extension into $Y$ is decidable for $\mathrm{cd}(X,A)\le d_0$ and $\Sigma^0_1$-complete at $\dim X=\mathrm{cd}(X,A)=d_0+1$ when $d_0<\infty$ ([TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md), Theorem 2).
- A space is $\pi$-finite if it has finitely many components, finite homotopy groups and a finite Postnikov tower.
- $\mathrm{EXT}(Y)$: given a finite simplicial pair $(X,A)$ and simplicial $f:A\to Y$, does $f$ extend over $X$?
- $\mathrm{PEXT}(Y)$: does $A\to Y\to T$ extend over $X$ for every $\pi$-finite $T$ and every map $Y\to T$? This is the local, or profinite, extension problem. $\mathrm{Sha}(Y)=\mathrm{PEXT}(Y)\setminus\mathrm{EXT}(Y)$.
- $\hat{\mathbb Z}=\varprojlim\mathbb Z/k!=\prod_p\mathbb Z_p$.

**Main results.**
- **Theorem 1.** For $\mathrm{cd}(X,A)\le d_0+1$ (more generally while $V^{<D}$ is two-stage, §1), $f$ extends iff one of finitely many explicit integer polynomial systems has a $\mathbb Z$-point, and $f\in\mathrm{PEXT}$ iff one of the same systems has a $\hat{\mathbb Z}$-point. So the profinite problem is decidable at the dimension where the integral problem is $\Sigma^0_1$-complete.
- **Theorem 2.** For targets with a two-stage minimal model ($S^{2k}$, $\mathbb CP^n$, $\mathbb HP^n$, products with odd spheres) the profinite problem is decidable in every dimension, by one algorithm for each dimension bound.
- **Example 3.** A $4$-dimensional pair for $S^2$ in $\mathrm{PEXT}$ but not in $\mathrm{EXT}$, from $(x^2-2)(x^2-17)(x^2-34)$.
- **Remarks 4.** Short corollaries of the finite-witness theorem: the Hasse principle for extension holds exactly up to $d_0$, witnesses can be taken single-prime, Sha is empty below $d_0+1$ and $\Pi^0_1$-complete at $d_0+1$, any prime can carry the obstruction, and witnesses can be exponentially large.

---

## 1. Two-stage truncations

For $D\ge2$ say that $V^{<D}$ is **two-stage** if a minimal-model presentation of the sub-dga $\Lambda V^{<D}$ has $V^{<D}=U\oplus W$ with $\partial U=0$ and $\partial W\subseteq\Lambda U$. Put $D_2(Y)=\sup\{D: V^{<D}\text{ is two-stage}\}$.
- $D_2(Y)\ge d_0+1$: take $U=V^{<d_0}\oplus\ker(\partial|_{V^{d_0}})$ and $W$ a complement in $V^{d_0}$; then $\partial W\subseteq\Lambda V^{<d_0}$.
- $D_2(Y)=\infty$ when the whole model is two-stage. This holds for pure models ($U$ even, $W$ odd), hence for $S^{2k}$, $\mathbb CP^n$, $\mathbb HP^n$, and finite products of these and of odd spheres. It is also stated for simply connected homogeneous spaces $G/H$ of compact connected Lie groups via the Cartan model (Félix–Halperin–Thomas, §32; not reread in the source).

Fix such a presentation through degree $D-1$, with homogeneous bases $\{a\}$ of $U$ and $\{k\}$ of $W$. Write $\partial k=P_k(a)$, a rational polynomial of degree $|k|+1$ in the $a$'s, each monomial having at least two factors (minimality). Let $N_2\ge1$ clear denominators and put $\tilde P_k=N_2P_k$. Realise each monomial as an ordered cup product of cochains. For cocycles $z$ the cochain $\tilde P(z)$ is a cocycle, and any ordering represents the commutative class.

For $M\ge0$ (with $\mathbb Z/0=\mathbb Z$) define the simplicial set
$$B_M=\Bigl\{\bigl(z_a\in Z^{|a|}(\Delta^\bullet;\mathbb Z/M)\bigr)_a,\ \bigl(b_k\in C^{|k|}(\Delta^\bullet;\mathbb Z/M)\bigr)_k:\ \delta b_k=\tilde P_k(z)\Bigr\}.$$
For a simplicial set $X$, simplicial maps $X\to B_M$ are exactly tuples of normalised cochains on $X$ satisfying these equations (representability of $Z^n$ and $C^n$; May, *Simplicial Objects*, §23). Write $B=B_0$, $K^U_M=\prod_aK(\mathbb Z/M,|a|)$ and $K^W_M=\prod_kK(\mathbb Z/M,|k|)$. For $c\ge1$ let $F^{[c]}$ be defined like $B$ but with twist $\tilde P^{[c]}(z):=c^{-1}\tilde P(cz)$, which is integral because each monomial has at least two factors.

## 2. The twisted spaces

**Lemma T1 (structure).**
(a) $B_M$ is a Kan complex, and $B_M\to K^U_M$ is a Kan fibration with fibre $K^W_M$. Every $B_M$ and $F^{[c]}$ is simply connected; for $M>0$, $B_M$ is $\pi$-finite.
(b) For $M\mid M'$ (including $M'=0$), reduction $r_{M',M}:B_{M'}\to B_M$ is a Kan fibration.
(c) The fibre of $r_M=r_{0,M}$ over the base vertex is identified with $F^{[M]}$ by $(z,b)=M(z',b')$. Under this identification, for $M\mid M'$, the inclusion $\mathrm{fib}(r_{M'})\subseteq\mathrm{fib}(r_M)$ is $\mu_t:(z',b')\mapsto(tz',tb')$, $t=M'/M$, from $F^{[M']}$ to $F^{[M]}$.

*Proof.* (a) $\delta:C^n(\Delta^\bullet)\to Z^{n+1}(\Delta^\bullet)$ is a surjective homomorphism of simplicial groups (acyclicity of the simplex), hence a Kan fibration (Goerss–Jardine, Lemma I.3.4; not reread in the source). $B_M$ is its pullback along the simplicial map $K^U_M\to\prod_kZ^{|k|+1}(\Delta^\bullet)$, $z\mapsto\tilde P(z)$; here $\tilde P(z)$ is a cocycle because products of cocycles are cocycles. A pullback of a Kan fibration over a Kan complex is Kan, and the fibre over $z=0$ is $\prod_kZ^{|k|}=K^W_M$. Simple connectivity follows from the long exact sequence, since all degrees are at least $2$. $\pi$-finiteness for $M>0$ holds because the homotopy groups are finite and vanish above $D-1$.

(b) Factor $r_{M',M}$ as $B_{M'}\xrightarrow{\alpha}K^U_{M'}\times_{K^U_M}B_M\xrightarrow{\beta}B_M$. The map $\beta$ is a pullback of the Kan fibration $K^U_{M'}\to K^U_M$ (reduction of cocycles is surjective on a simplex, as in [ManinExtensionProgram/FiniteCongruenceModel.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionProgram/FiniteCongruenceModel.md)). Over a fixed $z\in K^U_{M'}$, $\alpha$ is the pullback of the homomorphism of simplicial groups
$$h:C^n(\mathbb Z/M')\to C^n(\mathbb Z/M)\times_{Z^{n+1}(\mathbb Z/M)}Z^{n+1}(\mathbb Z/M'),\qquad b\mapsto(\bar b,\delta b).$$
This $h$ is onto: given $(b_0,c)$, lift $b_0$ to $b'$. Then $c-\delta b'=Mc_1$, where $c_1$ is a cocycle with coefficients $\mathbb Z/(M'/M)$ of positive degree on a simplex, so $c_1=\delta e$ and $b'+Me\mapsto(b_0,c)$. Hence $h$ is a Kan fibration, so is $\alpha$, and so is the composite.

(c) $r_M(z,b)=0$ means $z=Mz'$ and $b=Mb'$, and then $\delta b'=M^{-1}\tilde P(Mz')$. An element of $\mathrm{fib}(r_{M'})$ is $M'(z',b')=M\cdot(tz',tb')$. $\square$

**Lemma T2 (twisted rescaling).** Let $F$ be a finite abelian group and $n_0\ge1$. There is $s\ge1$ such that for all $c,t$ with $t\mid c$ and $s^{n_0+1}\mid t$, the map $\mu_t:F^{[c]}\to F^{[c/t]}$ induces zero on $\tilde H^n(-;F)$ for $1\le n\le n_0$.

*Proof.* $F^{[c]}\to K^U$, $(z,b)\mapsto z$, is a principal Kan fibration with fibre $K^W$ (T1(a) for the twist $\tilde P^{[c]}$). The map $\mu_s:F^{[c]}\to F^{[c/s]}$ covers multiplication $[s]$ on $K^U$, with fibre map $[s]$ on $K^W$. Multiplication by a suitable integer kills reduced cohomology of a finite product of Eilenberg–Mac Lane spaces with finite coefficients in a bounded range of degrees ([ManinExtensionProgram/FiniteCongruenceModel.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionProgram/FiniteCongruenceModel.md), section "Finite-coefficient cohomology and descent"). Apply this to $K^W$ with $F$, and to $K^U$ with each of the finitely many finite groups $H^\tau(K^W;F)$, $\tau\le n_0$ (finite by Serre). This gives a common $s$ with $[s]^*=0$ on $\tilde H^{\le n_0}(K^W;F)$ and on $\tilde H^{\le n_0}(K^U;H^\tau(K^W;F))$; multiples of $s$ also work. In the Serre spectral sequences $E_2^{\sigma,\tau}=H^\sigma(K^U;H^\tau(K^W;F))$ (constant coefficients, $K^U$ simply connected), the morphism induced by $\mu_s$ is zero for $1\le\tau\le n_0$, because the coefficient map is zero, and zero for $\tau=0<\sigma\le n_0$, because the base map is zero. Hence for $1\le n\le n_0$ the induced map on $H^n$ sends $F^pH^n$ into $F^{p+1}H^n$. Since $F^{n+1}H^n=0$, any composite of $n+1$ maps of the form $\mu_s$ between successive twists is zero on $H^n$. Write $t=us^{n_0+1}$; then $\mu_t=\mu_s\circ\dots\circ\mu_s\circ\mu_u$ with $n_0+1$ factors $\mu_s$, and $\mu_u$ preserves filtrations. $\square$

**Lemma T3 (colimit, relative form).** Let $m_0\ge1$, let $E$ be a simply connected Kan complex with a map $E\to B_{m_0}$, put $P_m=B_m\times_{B_{m_0}}E$ for $m_0\mid m$ and $P=B\times_{B_{m_0}}E$, and let $F$ be finite abelian. The maps $\pi_m:P\to P_m$ induce an isomorphism $\varinjlim_{m_0\mid m}H^k(P_m;F)\cong H^k(P;F)$ for every $k$. (The absolute case is $E=B_{m_0}$. The untwisted case is the colimit statement of [ManinExtensionProgram/FiniteCongruenceModel.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionProgram/FiniteCongruenceModel.md).)

*Proof.* $P=B\times_{B_m}P_m$, so $\pi_m$ is the pullback of the Kan fibration $r_{0,m}$ (T1(b)) with fibre $F^{[m]}$ (T1(c)). $P_m\to E$ is the pullback of $r_{m,m_0}$, whose fibre is connected and simply connected. Since $E$ is simply connected, so is $P_m$, and all coefficient systems are constant. The Serre spectral sequence is $E_2^{s,t}(m)=H^s(P_m;H^t(F^{[m]};F))\Rightarrow H^{s+t}(P;F)$. For $m\mid m'$ the identity of $P$ over $P_{m'}\to P_m$ is a map of fibrations which is the identity on total spaces, the pullback on $E_2^{s,0}$, and $\mu_{m'/m}$ on fibres. Fix $k$ and take $s$ from T2 with $n_0=k$. If $s^{k+1}\mid m'/m$, then $E_2^{*,t}(m)\to E_2^{*,t}(m')$ vanishes for $1\le t\le k$. The multiples of $m_0$ are directed under divisibility, filtered colimits are exact, and the abutment is constant with finite filtrations. So the colimit spectral sequence has $E_r^{s,t}=0$ for $1\le t\le k$, $r\ge2$. In total degree $k$ only $E^{k,0}$ survives, and no nonzero differential enters or leaves it. Since $E_2^{k,0}(m)=H^k(P_m;F)$ and the edge map is $\pi_m^*$, the claim follows. $\square$

**Lemma T4 (descent, relative form).** In the setting of T3, let $C$ be a connected $\pi$-finite space ($\pi_1(C)$ may be nonzero). Every map $\varphi:P\to C$ is homotopic to $\psi\circ\pi_m$ for some $m$ and some $\psi:P_m\to C$.

*Proof.* Let $C_n$ be the Postnikov tower of $C$, with $k$-invariants $k_n\in H^{n+1}(C_{n-1};\pi_nC)$ in local coefficients (Whitehead, *Elements*, Ch. IX; not reread in the source), and $\varphi_n$ the composite to $C_n$. Induct on $n$.
- $n=1$: $P$ is simply connected, so $\varphi_1$ is null and factors through any $\pi_m$.
- Step: suppose $\varphi_{n-1}\simeq\psi_{n-1}\pi_m$. The local system $\mathcal M=\psi_{n-1}^*\pi_nC$ on the simply connected $P_m$ is a constant finite group. The obstruction $o=\psi_{n-1}^*k_n\in H^{n+1}(P_m;\mathcal M)$ satisfies $\pi_m^*o=\varphi_{n-1}^*k_n=0$. By T3 (injectivity into the colimit) there is $m\mid m'$ with $o$ pulling back to $0$ on $P_{m'}$, so $\psi_{n-1}\pi_{m',m}$ lifts to $\psi':P_{m'}\to C_n$. By homotopy lifting, $\varphi_n\simeq\varphi'_n$ with $\varphi'_n$ over $\psi_{n-1}\pi_m$. The maps $\varphi'_n$ and $\psi'\pi_{m'}$ are lifts of the same map; up to vertical homotopy they differ by the action of a class $\delta\in H^n(P;\mathcal M)$, and this action is natural in the source (Whitehead, Ch. VI; not reread in the source). By T3 (surjectivity), $\delta=\pi_{m''}^*\delta''$ for some $m'\mid m''$. Put $\psi_n=\delta''\cdot(\psi'\pi_{m'',m'})$; by naturality $\psi_n\pi_{m''}\simeq\varphi_n$.
- $C\simeq C_N$ for large $N$. $\square$

## 3. The comparison map

**Lemma T5.** There is a simplicial map $q:Y\to B$ inducing on $\pi_j$, $j\le D-1$, a homomorphism with finite kernel and finite cokernel. Hence its homotopy fibre $F_0$ is connected with $\pi_j(F_0)$ finite for $1\le j\le D-1$.

*Proof (weighted self-maps and a telescope).* $B$ has weighted self-maps
$$\sigma_s:\ z_a\mapsto s^{|a|}z_a,\qquad b_k\mapsto s^{|k|+1}b_k ,$$
well defined because $\tilde P_k$ is homogeneous of degree $|k|+1$ in the degrees of the $a$'s. Each $\sigma_s$ is a rational equivalence. The minimal model of $B$ is $\Lambda(U'\oplus W')$ with $\partial'u'_a=0$ and $\partial'w'_k=\tilde P_k(u')$, which is isomorphic to $\Lambda V^{<D}$; so the telescope of $\sigma_2,\sigma_3,\dots$ is $B_\mathbb Q\simeq(P_{D-1}Y)_\mathbb Q$. Since $Y$ is finite, the rational Postnikov section $Y\to B_\mathbb Q$ factors through a finite stage of the telescope. This gives $q:Y\to B$ that is a rational isomorphism on $\pi_j$ for $j\le D-1$; as all groups are finitely generated, kernels and cokernels are finite.

*The fibre.* $\pi_j(B)=0$ for $j\ge D$, so $\pi_{D-1}(F_0)$ is an extension of a finite kernel by $\mathrm{coker}(\pi_DY\to0)=0$. For $j<D-1$ the long exact sequence gives finiteness, and $\pi_0(F_0)=\mathrm{coker}(\pi_1Y\to\pi_1B)=0$. $\square$

*Checks.* For $Y=S^2$, $D=4$: $U=\langle x\rangle$, $W=\langle y\rangle$, $\partial y=x^2$, $N_2=1$, and $q=(z_S,0)$ with $z_S$ the fundamental cocycle ($z_S\cup z_S=0$ on a $2$-complex). Lifts of $S^2\to K(\mathbb Z,2)$ to $B$ form an $H^3(S^2)=0$-torsor, so $q$ is the Postnikov section $S^2\to P_3S^2$, and $m=1$, $E=*$ in Theorem T6. For $Y=S^2\vee S^2$: $U=\langle x_1,x_2\rangle$, $W=\langle y_{11},y_{12},y_{22}\rangle$, $\partial y_{ab}=x_ax_b$, and $q$ is a rational isomorphism on $\pi_2,\pi_3$.

## 4. The twisted congruence model

**Theorem T6.** Let $V^{<D}$ be two-stage. There are $m\ge1$, a simply connected $\pi$-finite Kan complex $E$, finite in each degree and $(D+1)$-coskeletal, a map $p:E\to B_m$, and $e=(e_B,e_E):Y\to P':=B\times_{B_m}E$ inducing isomorphisms on $\pi_j$, $j<D$ (so $P'\simeq P_{D-1}Y$), such that for every finite pair with $\mathrm{cd}(X,A)\le D$: $f$ extends iff there are simplicial $a:X\to E$ and $\beta:X\to B$ with $a|_A=e_Ef$, $\beta|_A=e_Bf$ and $r_m\beta=pa$.

*Proof (by substitution; not rewritten line by line).* Run the four steps of the finite congruence model in [ManinExtensionProgram/FiniteCongruenceModel.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionProgram/FiniteCongruenceModel.md) (comparison map; $\pi$-finiteness of $B\mathrm{Aut}(F)$ and descent of the classifying map of the fibre; homotopy pullback; relative extension comparison), with $(B,B_m,r_m)$ replaced by the twisted spaces, trivial deck group, and these changes:
- the comparison map is T5;
- the $\pi$-finiteness of $B\mathrm{Aut}(F)$ is unchanged (it concerns only the fibre), and descent of the classifying map $B\to B\mathrm{Aut}(F)$ uses T4 in the absolute case ($E=B_1=*$, $m_0=1$), giving $c:B_m\to B\mathrm{Aut}(F)$ classifying a fibration $E_0$;
- the homotopy pullback step is unchanged, using T1(b);
- $E$ is simply connected by the Mayer–Vietoris sequence of $P\simeq B\times^h_{B_m}E_0$, since $\pi_1P=\pi_1B=\pi_1B_m=0$;
- the extension comparison is unchanged: the fibre of $e$ is $(D-1)$-connected with $\pi_j=\pi_jY$ for $j\ge D$, and the obstructions lie in $H^{j+1}(X,A;\pi_jY)=0$. $\square$

This substitution is the remaining dependency of Theorems 1 and 2.

## 5. Theorem 1: local decidable, global undecidable at the cutoff

**Theorem 1.** Let $Y$ be simply connected and finite, and $D$ finite with $V^{<D}$ two-stage; $D=d_0+1$ is always allowed. For $\mathrm{cd}(X,A)\le D$:
- for each of the finitely many $a$ of T6 there is an explicit integer polynomial system $\Sigma_a$ such that $f$ extends iff some $\Sigma_a(\mathbb Z)\neq\emptyset$, and $f\in\mathrm{PEXT}(Y)$ iff some $\Sigma_a(\hat{\mathbb Z})\neq\emptyset$;
- $\mathrm{PEXT}(Y)$ restricted to $\dim X\le D$ is decidable. At $\dim X=\mathrm{cd}(X,A)=d_0+1$, $\mathrm{EXT}(Y)$ is $\Sigma^0_1$-complete when $d_0<\infty$.

**Status.** Proved given T6 and the Ax citation. The algorithm is for each fixed $Y$; it is non-uniform, since the data $m,E,p,e$ are not shown to be computable from $Y$.

*The systems.* For an admissible $a$ (finitely many: $X$ is finite, $E$ is finite in each degree and coskeletal), $pa$ is a tuple of cochains mod $m$ satisfying the equations mod $m$. Choose integral lifts $u_a$ and $u_k$ that equal the integral values of $e_Bf$ on $A$; this is possible since $r_me_B=pe_E$. Write $z_a=u_a+mw_a$ and $b_k=u_k+mw_k$, with unknowns the values of $w$ on simplices of $X$ not in $A$. Then $\Sigma_a$ is
$$\delta w_a=-m^{-1}\delta u_a,\qquad \delta w_k=m^{-1}\bigl(\tilde P_k(u+mw)-\delta u_k\bigr).$$
The coefficients are integers because $\delta u_a\equiv0$ and $\tilde P_k(u)\equiv\delta u_k\pmod m$, and $\tilde P_k(u+mw)-\tilde P_k(u)\in m\mathbb Z[w]$. Integral solutions correspond to the $\beta$ of T6, which proves the first equivalence. Solutions modulo $N$ correspond to simplicial maps $X\to T'_N:=B_{mN}\times_{B_m}E$ extending $e_Nf$, where $e_N:Y\to P'\to T'_N$ is reduction. $T'_N$ is $\pi$-finite: it fibres over $E$ with $\pi$-finite fibre $\mathrm{fib}(r_{mN,m})$.

*($\Rightarrow$)* If $f\in\mathrm{PEXT}$, then for every $N$ some $\Sigma_a$ is solvable mod $N$. There are finitely many $a$, so one $a$ works for $N=k!$ for infinitely many $k$, hence for all $N$. The solution sets mod $k!$ are finite, nonempty and form an inverse system, so by Kőnig's lemma the limit is nonempty: $\Sigma_a(\hat{\mathbb Z})\neq\emptyset$.

*($\Leftarrow$)* Let $T$ be $\pi$-finite and $g:Y\to T$. Replace $T$ by the universal cover of the component hit; it is $\pi$-finite, $g$ lifts, and non-extension persists upward. Obstructions to lifting $P_{D-1}T\to T$ rel $A$ lie in $H^{j+1}(X,A;\pi_jT)$, $j\ge D$, which vanish, so we may assume $T=P_{D-1}T$. Then $g\simeq g'e$ with $g':P'\simeq P_{D-1}Y\to T$. By T4 (relative, $m_0=m$, $P_{mN}=T'_N$), $g'\simeq\psi\circ\pi_{mN}$. Reduce a $\hat{\mathbb Z}$-solution mod $N$ to get an extension of $e_Nf$ into $T'_N$, compose with $\psi$, and use the homotopy extension property. $\square$

*Decidability.* $\Sigma(\hat{\mathbb Z})\neq\emptyset$ iff the existential sentence $\exists\bar x\bigwedge_iF_i(\bar x)=0$ holds in every ring $\mathbb Z/m\mathbb Z$, $m>1$: the forward direction is reduction, the converse is Kőnig's lemma as above. The existential theory of the class of all $\mathbb Z/m\mathbb Z$ is decidable: J. Derakhshan and A. Macintyre, *Decidability of the class of all the rings $\mathbb Z/m\mathbb Z$: a problem of Ax*, Forum Math. Sigma (2023), Corollary 3.1, prove that the full theory of this class is decidable, and attribute the existential case to J. Ax, *The elementary theory of finite fields*, Ann. of Math. 88 (1968). Only the statement in Derakhshan–Macintyre was read; Ax's paper was not reread. For fixed $Y$, enumerate the $a$, write down $\Sigma_a$ and decide each sentence. $\Sigma^0_1$-completeness of $\mathrm{EXT}(Y)$ at $d_0+1$ is Theorem 2 of [TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md). $\square$

*Checks.* For $m=1$, $E=*$ (for example $S^2$), $\Sigma$ is the single cochain system $\delta b=z\cup z$ with boundary values. Signs and orderings of cup products do not matter, since any ordering represents the commutative class and $q$ was built with the same ordering.

So at the cutoff the defect between local and global extension is exactly the difference between $\hat{\mathbb Z}$-points and $\mathbb Z$-points of explicit polynomial systems, the topological counterpart of local solvability versus Hilbert's tenth problem.

## 6. Theorem 2: all dimensions for two-stage targets

**Theorem 2.** Let $Y$ be simply connected and finite with a two-stage minimal model, for example $S^{2k}$, $\mathbb CP^n$, $\mathbb HP^n$, or a finite product of these and odd spheres. For every $n$, $\mathrm{PEXT}(Y)$ restricted to $\dim X\le n$ is decidable, and $f\in\mathrm{PEXT}$ iff some $\Sigma^{(n)}_a(\hat{\mathbb Z})\neq\emptyset$, while $\mathrm{EXT}(Y)$ is $\Sigma^0_1$-complete for every $n\ge d_0+1$ when $Y$ is not a rational H-space. For general $Y$ the same holds for $\dim X\le D_2(Y)$.

**Status.** Proved in the dimension-wise sense, with the same inputs as Theorem 1: one algorithm for each $n$, with data obtained non-uniformly. One algorithm uniform in $n$ is not claimed, because the data $(m,E,p,e)$ are not shown to be computable from $n$. Note that $\mathrm{PEXT}$ is always co-c.e., uniformly, by enumerating $\pi$-finite witnesses.

*Proof.* Apply Theorem 1 with $D=n$; $V^{<n}$ is two-stage because the whole model is. The point is that $\pi_*(Y)\otimes\mathbb Q$ is carried entirely by $B$, so the fibre of $q$ is $\pi$-finite in all degrees at most $n-1$. All torsion of $\pi_{<n}(Y)$, including classes with Steenrod-type $k$-invariants such as $\pi_4(S^2)=\mathbb Z/2$ with $Sq^2$, goes into the finite space $E$ through descent (T4). There it is handled by enumerating the finitely many $a$, not by polynomial equations. For example, for $S^2$ and $\dim X=5$, $m$ and $E$ encode $\pi_4(S^2)=\mathbb Z/2$, and each $\Sigma_a$ is the same quadratic system $\delta b=z\cup z$ with congruence lifts, one for each of the finitely many $a$. The non-uniformity and the restriction to two-stage targets are where the argument stops: for rational towers that are not two-stage, cup-$i$ corrections enter the polynomial systems, and this case is open. $\square$

## 7. Example 3: a $4$-dimensional pair for $S^2$ in PEXT but not in EXT

By the check after T5, for $Y=S^2$ one has $m=1$, $E=*$ and $B=\{(z,b):\delta b=z\cup z\}$. For any commutative ring $R$, $\Sigma(R)\neq\emptyset$ iff there is $w\in Z^2(X,A;R)$ with
$$\mathrm{Ob}(w):=\bigl[(z_0+w)^{\cup2}-\delta b_0\bigr]=0\in H^4(X,A;R).$$
This class depends only on $[w]$: $(z+\delta c)^2-z^2=\delta(z\cup c+c\cup z+c\cup\delta c)$, and the cochain vanishes on $A$ when $c$ does.

*The pair.* Use Manin's construction for $S^2$ ([Manin, §8](https://arxiv.org/html/2007.10632#S8)), where the pairing is $B_Y(\beta,\gamma)=\pm2\beta\gamma$. $A=T$ is one $3$-sphere carrying the Hopf map. Put
$$X=T\vee\bigvee_{w\in\{0,x,y,p\}}\bigl(S^2_{u_w}\vee S^2_{v_w}\bigr)\cup\bigcup_qe^4_q,$$
where $e_q$ is attached along $c_q[T]-\sum a^{(q)}_{ij}[\iota_i,\iota_j]$. The relative cellular cochains are $C^2=R^8$, $C^3=0$, $C^4=R^{\#q}$. Then $\mathrm{Ob}(u,v)_q=\pm\bigl(2\sum a^{(q)}_{ij}u_iv_j-c_q\bigr)$: on $S^2\times S^2$, $(ux_1+vx_2)^2=2uv\,x_1x_2$, and $\delta b_0(e_q)=c_q$ since $b_A$ is the Hopf cocycle. So $\Sigma(R)\neq\emptyset$ iff the following bilinear system is solvable over $R$.

*The system* (unknowns $u_w,v_w$, $w\in\{0,x,y,p\}$; the Hopf class is the generator $1$ of $\pi_3$):
$$2u_0v_0=2;\qquad 2(u_wv_0-u_0v_w)=0\ \ (w=x,y,p);\qquad 2(u_xv_x-u_yv_0)=0;$$
$$2(u_yv_y-19u_yv_0-u_pv_0)=-68;\qquad 2(u_pv_y-34u_pv_0)=0.$$
Over any ring in which $2$ is a nonzerodivisor ($\mathbb Z$, $\hat{\mathbb Z}$), the first equation makes $u_0$ a unit. Put $\lambda=v_0=u_0^{-1}$ and $X_w=\lambda u_w$. The frame equations give $v_w=\lambda^2u_w$, hence $u_av_b=X_aX_b$ and $u_av_0=X_a$. The system becomes $X_y=X_x^2$, $X_p=(X_y-2)(X_y-17)$, $X_p(X_y-34)=0$, that is
$$f(X_x)=(X_x^2-2)(X_x^2-17)(X_x^2-34)=0 .$$
Conversely a root $r$ gives the solution $u_0=v_0=1$, $u_w=v_w=X_w$.
- $f$ has no root in $\mathbb Z$.
- $f$ has a root in every $\mathbb Z_p$, hence in $\hat{\mathbb Z}=\prod_p\mathbb Z_p$. For odd $p\neq17$: $(2/p)(17/p)=(34/p)$, so one of $2,17,34$ is a nonzero square mod $p$, and Hensel's lemma lifts it (the derivative $2r$ is a unit). For $p=17$: $6^2\equiv2$. For $p=2$: $17\equiv1\pmod8$ is a square in $\mathbb Z_2$.

Hence the boundary map $A\to S^2$ on this $4$-dimensional $X$ extends into every $\pi$-finite target but not into $S^2$. $\square$

---

## 8. Remarks: the Hasse principle and witnesses

These are short corollaries of known results, recorded for completeness. Write $Y_{(p)}$ for localisation at $p$ and $Y[1/q]$ for localisation away from $q$.

**Input (finite-witness theorem).** If $\dim X\le d_0$ and $f$ does not extend, there are a $\pi$-finite $T$ and $g:Y\to T$ with $g\circ f$ not extendable ([UniformTargetCompilerCP2/PositiveCompletion.md](https://github.com/Dugongue/MathProofs/blob/main/UniformTargetCompilerCP2/PositiveCompletion.md)). The unpublished companion manuscript states this with $\mathrm{cd}(X,A)\le d_0$ in place of $\dim X\le d_0$; the remarks below hold in whichever form the input is used.

**Remark 4.1 (Hasse principle below the cutoff; single-prime witnesses).** If $\dim X\le d_0$, then $f$ extends iff $A\to Y\to Y_{(p)}$ extends for every prime $p$. Moreover, if $f$ does not extend, there is a witness $T$ whose homotopy groups are finite $\ell$-groups for a single prime $\ell$.

*Proof.* Suppose $f$ does not extend, and take $T,g$ from the finite-witness theorem.
1. $Y$ is simply connected, so $g$ lifts to the universal cover $\tilde T$ of the component it hits, and non-extension into $T$ implies non-extension into $\tilde T$.
2. $\tilde T$ is simply connected and $\pi$-finite, so $\tilde T\simeq\prod_\ell\tilde T_{(\ell)}$, a finite product. A map into a product extends iff each coordinate extends, so some $\ell$-primary $\tilde T_{(\ell)}$ is already a witness.
3. $\tilde T_{(\ell)}$ is $\ell$-local, so $Y\to\tilde T_{(\ell)}$ factors through $Y\to Y_{(\ell)}$. If $f$ extended into $Y_{(\ell)}$, it would extend into $\tilde T_{(\ell)}$. So $f$ does not extend into $Y_{(\ell)}$. $\square$

**Remark 4.2 (failure from $d_0+1$ on).** If $d_0<\infty$, then for every $n\ge d_0+1$ there are pairs with $\dim X=\mathrm{cd}(X,A)=n$ and maps $f$ that extend into $Y_{(p)}$ for every $p$ and into $Y_\mathbb Q$ but not into $Y$, and on one fixed pair the set of such $f$ is $\Pi^0_1$-complete.

*Proof.* [ManinTop20/ManinNewProofs.md](https://github.com/Dugongue/MathProofs/blob/main/ManinTop20/ManinNewProofs.md), §2, gives a fixed pair and an effective family $f_t$ such that every $f_t$ extends into $Y[1/2]$ and into $Y[1/3]$, while integral extension is halting-complete. The pair has $\dim X=\mathrm{cd}=d_0+1$ (it is built on Manin's construction; the dimension count is taken from the companion manuscript). Every $Y_{(p)}$ receives a map from $Y[1/2]$ or from $Y[1/3]$ under $Y$, and $Y_\mathbb Q$ from both. So the locally extendable, non-extendable members form the complement of a halting set. For $n>d_0+1$ wedge an $n$-sphere onto $X$ at the base point. $\square$

**Remark 4.3 (Sha).** $\mathrm{Sha}(Y)$ is empty for $\dim X\le d_0$ and $\Pi^0_1$-complete at $\dim X=\mathrm{cd}(X,A)=d_0+1$. This does not use the Ax citation.

*Proof.* Emptiness below is the finite-witness theorem. At $d_0+1$, $\mathrm{PEXT}$ is $\Pi^0_1$ (enumerate $\pi$-finite witnesses) and the complement of $\mathrm{EXT}$ is $\Pi^0_1$, so $\mathrm{Sha}$ is $\Pi^0_1$. On the family of Remark 4.2 every input lies in $\mathrm{PEXT}$: given $\pi$-finite $T$ and $g$, steps 1–3 of Remark 4.1 run backwards show that $g\circ f_t$ extends, since $f_t$ extends into every $Y_{(\ell)}$. (The companion manuscript records this blindness of $\pi$-finite targets as a corollary.) So $\mathrm{Sha}$ restricted to the family is the complement of a halting set. $\square$

**Remark 4.4 (no finite set of primes suffices).** For $Y=S^3$ in dimension $4$, any prime $\ell$ can carry the obstruction: the construction of Proposition 4.5 with $\ell$ in place of $2$ gives $H^4(X,A)=\mathbb Z/\ell^K$ and an obstruction seen only by $\ell$-primary witnesses.

**Proposition 4.5 (witnesses can be exponentially large).** For $Y=S^3$ ($d_0=\infty$) there are $4$-dimensional pairs $(X_K,S^3)$ with $O(K)$ simplices and $f=\mathrm{id}$, not extendable, such that every $\pi$-finite witness $T$ has $|\pi_3(T)|\ge2^K$.

*Proof.* $X_K=S^3_a\vee\bigvee_{i=1}^KS^3_{b_i}\cup e_1\cup\dots\cup e_K$ with $\partial e_1=2b_1-b_2+a$, $\partial e_i=2b_i-b_{i+1}$ ($1<i<K$), $\partial e_K=2b_K$, each a fixed template. Then $H_3(X,A)=\mathbb Z/2^K$, generated by $b_1$, and $H_4(X,A)=0$. The primary obstruction of $\mathrm{id}_a$ is $e_1^*=2^{K-1}\cdot\mathrm{gen}$ in $H^4(X,A;\mathbb Z)=\mathbb Z/2^K$, and in dimension $4$ it is the complete obstruction for $2$-connected targets. For a witness $T$, pass to the $2$-connected cover of the universal cover (non-extension persists, $\pi_3$ is unchanged). The pushed obstruction is the image of $2^{K-1}$ under $\mathrm{Ext}(\mathbb Z/2^K,\mathbb Z)\to\mathrm{Ext}(\mathbb Z/2^K,\pi_3T)=\pi_3T/2^K$, namely $2^{K-1}g$. This is nonzero only if the $2$-primary exponent of $\pi_3T$ is at least $2^K$. $\square$

Conversely, for fixed $Y$ and a fixed dimension bound, the witness of the finite-witness theorem should have homotopy of order $2^{\mathrm{poly}(\text{size})}$, by the Hadamard bound on the torsion of the relevant cokernel. This converse is a sketch only.

**Remark on the Hasse principle and tractability.** For $Y=S^2\cup_{m\eta}e^4$ in dimension at most $4$, the condition is a quadratic congruence modulo $m$ on integral cocycles, and by the Chinese remainder theorem it splits over the primes of $m$. The problem is NP-complete there, so the Hasse principle does not imply tractability.
