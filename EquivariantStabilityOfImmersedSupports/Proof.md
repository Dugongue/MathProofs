# Equivariant stability of immersed supports: proofs

Notation. $X=V(F)\subset\mathbb P^5$ is a smooth sextic fourfold with $F$ even under $\tau:(X_i,Y_j)\mapsto(X_i,-Y_j)$. $S$ is the space of smooth even sextics (open in $\mathbb P^{235}$). $\Omega$ generates $H^{4,0}(X)$; $\tau^*\Omega=-\Omega$. $H=H^4(X,\mathbb Q)^{\tau}=\mathbb Q h^2\oplus H_{\rm prim}$, with Hodge numbers $(0,208,866{+}1,208,0)$; $H_-$ is the anti-invariant part, with Hodge numbers $(1,218,\ast,218,1)$. $R=\mathbb C[X,Y]/(\partial F)$ is the Jacobian ring, $R^\pm$ its parts of even/odd $Y$-degree. Griffiths: $H^{4-p,p}_{\rm prim}\cong R_{6p}$, and since $\tau$ negates the generator of $H^0(\mathbb P^5,K(6))$, the class of $A$ is $\tau$-invariant iff $A$ is odd. So $H^{3,1}_-\cong R_6^+\cong T_S/\mathfrak{gl}$ (dimension 218) and $H^{3,1}_+\cong R_6^-$ (dimension 208).

A *support datum* at $F_0\in S$ is an unramified morphism $\varphi:\tilde E\to X_0$ from a smooth projective threefold (not necessarily connected). Unramified and proper imply finite, so $\varphi^*\mathcal O(1)$ is ample. Its Gysin image is $N=\varphi_*H^2(\tilde E,\mathbb Q)\subset H^4(X_0,\mathbb Q)$, a sub-Hodge structure of Hodge coniveau $\ge1$ containing $h^2$ (indeed $\varphi_*\varphi^*h=h\cdot[E]$). Every class of $N$ vanishes on $X_0\setminus\varphi(\tilde E)$.

## 1. Normal bundle and the first-order obstruction

**Lemma 1.** $N_\varphi:=\varphi^*T_X/T_{\tilde E}\cong K_{\tilde E}$, the isomorphism induced by $v\mapsto\varphi^*(\iota_v\Omega)$.

*Proof.* $v\mapsto\iota_v\Omega$ is an isomorphism $T_X\to\Omega^3_X$. The composite $\varphi^*T_X\to\varphi^*\Omega^3_X\to\Omega^3_{\tilde E}$ is surjective because $d\varphi$ is injective, and it kills $T_{\tilde E}$: for $v$ tangent to $\tilde E$, $\Omega(v,a,b,c)$ with $a,b,c$ tangent is a 4-form evaluated on a 3-dimensional space. A surjection of line bundles $N_\varphi\to K_{\tilde E}$ is an isomorphism. $\square$

The same holds for a family over an Artinian base $A$: $N_{\varphi_A}\cong K_{\tilde E_A/A}$ via a generator $\Omega_A$ of $H^0(K_{X_A/A})$.

**Lemma 2 (deformations of the triple).** Let $(X_A,\tilde E_A,\varphi_A)$ be a deformation over an Artinian local $\mathbb C$-algebra $A$, with $X_A$ a family of even sextics. Relative first-order deformations over $A[\epsilon]$ fit in
$$0\to H^0(N_{\varphi_A})\to T^1\to \ker\big(T_S\otimes A\xrightarrow{\ \mathrm{ob}\ } H^1(N_{\varphi_A})\big)\to0,$$
where $\mathrm{ob}(G)=\varphi_A^*(\xi_G\lrcorner\Omega_A)\in H^1(\tilde E_A,\Omega^3_{\tilde E_A/A})$ and $\xi_G\in H^1(T_{X_A/A})$ is the Kodaira–Spencer class of $F_A+\epsilon G$.

*Proof.* Cover $\tilde E_A$ by affines $U_i$. Each $U_i$ deforms trivially and $\varphi_A|_{U_i}$ lifts to $X_{A[\epsilon]}$ (smoothness), the lifts forming a torsor under $\Gamma(U_i,\varphi^*T_X)$. Differences on overlaps give a cocycle representing $\varphi^*\xi_G\in H^1(\varphi^*T_X)$. Gluing data for the source are cocycles in $T_{\tilde E}$. A global lift exists iff $\varphi^*\xi_G$ lies in the image of $H^1(T_{\tilde E})$, i.e. iff its image in $H^1(N_\varphi)$ vanishes. Lifts over a fixed $G$ form a torsor under $H^0(N_\varphi)$ (the kernel of $T_{\tilde E}\to\varphi^*T_X$ is zero, so there are no infinitesimal automorphisms; $H^0(T_X)=0$). The formula for $\mathrm{ob}$ is Lemma 1. $\square$

**Lemma 3 (Hodge-theoretic form of the obstruction).** In the situation of Lemma 2, $\mathrm{ob}(G)=0$ iff $\langle c,\ \nu\rangle=0$ for all $\nu\in N\otimes A$, where $c\in F^3H^4_{dR}(X_A/A)$ is any lift of $\xi_G\lrcorner\Omega_A\in \mathrm{gr}^3_F$.

*Proof.* By Deligne, for a smooth proper family over an Artinian $\mathbb C$-algebra the modules $H^q(\Omega^p)$ are free, commute with base change, and Hodge–de Rham degenerates. $\varphi_A^*:H^4_{dR}(X_A/A)\to H^4_{dR}(\tilde E_A/A)$ is filtered; since $F^4H^4(\tilde E_A)=0$ it maps $F^3$ to $F^3H^4(\tilde E_A)=H^1(\Omega^3_{\tilde E_A/A})$ through $\mathrm{gr}^3$, where it is the sheaf-level pullback. So $\mathrm{ob}(G)=\varphi_A^*c$. Poincaré duality on $\tilde E_A/A$ is perfect over $A$, so $\varphi_A^*c=0$ iff $\langle\varphi_A^*c,b\rangle=\langle c,\varphi_{A*}b\rangle=0$ for all $b\in H^2_{dR}(\tilde E_A/A)$. Finally $H^*_{dR}(X_A/A)=H^*(X_0,\mathbb C)\otimes A$ canonically (relative Poincaré lemma: $\Omega^\bullet_{X_A/A}$ resolves the constant sheaf $A$), compatibly with $\varphi^*$, $\varphi_*$, cup product and $\tau$. Hence $\varphi_{A*}H^2_{dR}(\tilde E_A/A)=N\otimes A$. $\square$

At $A=\mathbb C$: $\varphi$ lifts along $G$ to first order iff $\xi_G\Omega\perp N^{1,3}$. As $\xi_G\Omega$ sweeps all of $H^{3,1}_-$, all even first-order directions lift iff $\mathrm{pr}_-(N)$ has no $(1,3)$ part, i.e. iff $\mathrm{pr}_-(N)$ consists of Hodge classes.

## 2. Theorem A: stability to all orders

**Theorem A.** Let $\varphi:\tilde E\to X_0$ be a support datum at $F_0\in S$ with $N\subset H^4(X_0,\mathbb Q)^\tau$. Then the functor $D$ of deformations of $(F,\tilde E,\varphi)$ is smooth, and $D\to(S,F_0)$ is smooth of relative dimension $h^{3,0}(\tilde E)$. Consequently there is an étale neighbourhood $U\to S$ of $F_0$ and a family of unramified $\varphi_t:\tilde E_t\to X_t$, $t\in U$, with $\varphi_{t*}H^2(\tilde E_t,\mathbb Q)$ the parallel transport of $N$.

*Proof.* $D$ has no infinitesimal automorphisms, so it is pro-representable. We verify the $T^1$-lifting property (Ran, Kawamata, Fantechi–Manetti): for $A_n=\mathbb C[t]/t^{n+1}$ and every triple over $A_n$, the map $T^1(\cdot/A_n)\to T^1(\cdot/A_{n-1})$ is surjective.

*The obstruction map vanishes identically over $A_n$.* $\tau$ acts on $X_{A_n}$ over $A_n$. It acts on the free rank-one module $H^0(K_{X_{A_n}/A_n})$ by a unit $u$ with $u^2=1$, $u\equiv-1$, so $u=-1$. For $G\in T_S\otimes A_n$ the class $\xi_G$ is $\tau$-invariant, so $\xi_G\lrcorner\Omega_{A_n}$ is anti-invariant and has an anti-invariant lift $c\in F^3$ (apply $(1-\tau)/2$). $\tau$ acts on $H^*(X_0)\otimes A_n$ as $\tau_0\otimes1$ and preserves the cup product. $N\otimes A_n$ is invariant by hypothesis. So $\langle c,N\otimes A_n\rangle=0$ and $\mathrm{ob}(G)=0$ by Lemma 3.

*Lifting.* By Lemma 2, $T^1(\cdot/A_n)$ is an extension of $T_S\otimes A_n$ by $H^0(K_{\tilde E_{A_n}/A_n})$, compatibly with restriction to $A_{n-1}$. Both outer terms surject onto their $A_{n-1}$ versions (the second by Deligne's base change). Given an element over $A_{n-1}$ with image $G'$, lift $G'$ to $G$, pick any element over $G$ (it exists because $\mathrm{ob}=0$), and correct by a lifted section of $K$. So $T^1$-lifting holds and $D$ is smooth. For $n=0$ the same computation shows $T_D\to T_{S}$ is surjective with kernel $H^0(K_{\tilde E})$; a map of smooth germs surjective on tangent spaces is smooth.

*Algebraization.* Embed $\tilde E$ by the complete linear system of $\varphi^*\mathcal O(m)$, $m\gg0$ (ample, and it deforms with $\varphi$; higher cohomology vanishes). The relative Hilbert scheme of graphs in $\mathbb P^M\times X_F$ over $S$ has a locally closed subscheme $\mathcal M$ of finite type mapping formally smoothly to $D$ (choice of basis). So $\mathcal M\to S$ is smooth at our point, has open image and étale-local sections. The Gysin image is a locally constant family of subspaces. $\square$

**Theorem A′ (general form).** Let $X_0$ be a compact Calabi–Yau $n$-fold with $H^0(T_{X_0})=0$, $G$ a finite group acting on it, $\chi$ the character of $G$ on $H^{n,0}$. Let $\varphi:\tilde E\to X_0$ be unramified from a smooth projective $(n-1)$-fold whose Gysin image $N\subset H^n(X_0,\mathbb Q)$ has zero $\chi^{-1}$-isotypic component after $\otimes\mathbb C$. Then $(\tilde E,\varphi)$ deforms over the whole $G$-equivariant deformation space of $X_0$.

*Proof.* Identical. $\mathrm{Def}^G(X_0)$ is smooth (fixed locus of a finite group on the smooth germ $\mathrm{Def}(X_0)$); $\xi\lrcorner\Omega$ is $\chi$-isotypic for $\xi$ invariant; it pairs to zero with every isotypic component of $N\otimes A$ except $\chi^{-1}$. $\square$

*Checks.* (i) $G$ trivial: the hypothesis forces $N=0$, the theorem is empty, as it must be (curve classes on K3 surfaces obstruct). (ii) K3 surface with an anti-symplectic involution, $\varphi$ an immersed curve with $\tau$-invariant class: the curve deforms over all $\tau$-equivariant deformations. This is the classical statement, since the invariant lattice stays in the Néron–Severi group. (iii) A smooth hypersurface section of an even sextic: $N=\mathbb Qh^2$, it deforms everywhere, trivially true.

## 3. Theorem B: the converse

**Lemma 4.** At the Fermat sextic, $R_6^+\cdot R_6^+=R_{12}^+$. Hence this holds on a dense open subset of $S$.

*Proof.* $R$ has the monomials with all exponents $\le4$ as a basis, and products are monomial products. Let $m$ have degree 12, exponents $\le4$, $Y$-degree $2k$. Choose an even $j$ with $\max(0,2k-6)\le j\le\min(6,2k)$ (take $j=k$ for $k$ even, $j=k+1$ for $k$ odd, $k\le5$). Any divisor $m_1$ of $m$ with $Y$-degree $j$ and $X$-degree $6-j$ gives $m=m_1m_2$ with both factors in $R_6^+$. Surjectivity of a multiplication map is an open condition. $\square$

**Lemma 5.** Let $U\to S$ be étale with dense image and $M\subset H_-|_U$ a rational sub-variation of Hodge structure with $M^{4,0}=0$. Then $M=0$.

*Proof.* $M^\perp\subset H_-$ is a sub-variation and contains $\Omega_t$ for all $t$. It is flat, so it contains $\nabla_\xi\Omega$ and $\nabla_\xi\nabla_\eta\Omega$. Modulo $F^4$ the first derivatives span $R_6^+\Omega=H^{3,1}_-$; modulo $F^3$ the second derivatives span $R_6^+R_6^+\Omega=\mathrm{gr}^2_FH_-$ at a general point (Lemma 4). So $M^\perp_{\mathbb C}\supset F^2H_-$ there, whence $M_{\mathbb C}\subset(F^2)^\perp=F^3$. A rational Hodge structure inside $F^3$ of weight 4 with no $(4,0)$ part is zero. Ranks are constant, so $M=0$. $\square$

**Theorem B.** For a support datum $\varphi$ at $F_0\in S$ the following are equivalent:
1. $(\tilde E,\varphi)$ deforms over an étale neighbourhood of $F_0$ in $S$;
2. $N\subset H^4(X_0,\mathbb Q)^\tau$.

Moreover $(\tilde E,\varphi)$ lifts to first order in every even direction iff $\mathrm{pr}_-(N)$ consists of Hodge classes.

*Proof.* $2\Rightarrow1$ is Theorem A. $1\Rightarrow2$: over $U$ the Gysin images form a rational sub-local system of sub-Hodge structures of coniveau $\ge1$; so does $M=\mathrm{pr}_-(N)$ (image under the projector $(1-\tau)/2$). Lemma 5 gives $M=0$. The last statement is the remark after Lemma 3. $\square$

So at a special sextic (for instance Fermat, where $H_-$ has many Hodge classes) an immersed threefold can pass the first-order test in all 218 directions and still be obstructed; the obstruction is exactly that the anti-invariant Hodge classes it carries do not stay Hodge.

## 4. Theorem C: one point suffices

**Input (big monodromy).** The monodromy of $\pi_1(S)$ on $H_{\rm prim}$ is Zariski-dense in $O(H_{\rm prim})$. Sketch: the discriminant has three components. A node on a fixed plane has local form $q_2(x)+q_3(y)$, and $\tau$ acts on the vanishing sphere with degree $\det(1,1,-1,-1,-1)=-1$, so its vanishing cycle is anti-invariant and its Picard–Lefschetz reflection is trivial on $H$. A free pair of nodes $\delta,\tau\delta$ acts on $H$ by the reflection in $e=\delta+\tau\delta$, $e^2=4$. The classes $e$ form one orbit (irreducibility of the free component), and a class orthogonal to all of them is monodromy invariant, hence in $\mathbb Qh^2$ (global invariant cycles; the universal hypersurface is a projective bundle over $\mathbb P^5$). The group is infinite because the period map is not constant. Deligne's lemma on reflection groups gives density. (See the package SexticConiveauVersusWeilFrontier.)

**Theorem C.** Suppose some smooth even sextic $X_0$ admits an unramified $\varphi:\tilde E\to X_0$ from a smooth projective threefold with
$$N\subset H^4(X_0,\mathbb Q)^\tau\qquad\text{and}\qquad \dim N\ge2 .$$
Then $H^4(X,\mathbb Q)^\tau$ is supported on a divisor for **every** smooth even sextic $X$: the generalized Hodge conjecture holds for this family.

*Proof.* By Theorem A, $\varphi$ deforms over an étale $U\to S$ with dense image, and $N$ becomes a sub-local system of $H|_U=\mathbb Qh^2\oplus H_{\rm prim}$. The image of $\pi_1(U)$ has finite index in a Zariski-dense subgroup of $O(H_{\rm prim})$, so its closure contains $SO$, which acts irreducibly on $H_{\rm prim}$ and trivially on $h^2$. The stable subspaces are $0$, $\mathbb Qh^2$, $H_{\rm prim}$, $H$. Since $h^2\in N$ and $\dim N\ge2$, $N=H$. So $H^4(X_t)^\tau$ vanishes on $X_t\setminus\varphi_t(\tilde E_t)$ for $t$ in a dense open set. Supports specialize (limits of divisors in the relative Hilbert scheme; the image of $H_4(E_t)$ specializes into the image of $H_4(E_0)$), which is the specialization theorem of the hodge.computer book. $\square$

**Corollary C1 (forced numerics).** Under the hypotheses of Theorem C: $N=H$, so $h^{2,0}(\tilde E)\ge208$ and $h^{1,1}(\tilde E)\ge867$; $K_{\tilde E}=\varphi^*\mathcal O(d)(-\Delta)$ where $\varphi(\tilde E)\in|\mathcal O_X(d)|$ and $\Delta$ is the double-point divisor; and on every nearby $X$ the supports through $\varphi$ form a smooth family of dimension $h^{3,0}(\tilde E)=h^0(\varphi^*\mathcal O(d)(-\Delta))$.

**Corollary C2 (dichotomy for immersed threefolds).** If an immersed threefold deforms with the general even sextic, its Gysin image is either $\mathbb Qh^2$ or all of $H$. There is no intermediate case.

**Corollary C3 (why the known supports do not propagate).** A support on one of the proved families that is the unramified image of a smooth threefold must carry a nonzero anti-invariant Gysin component; otherwise Theorem C would give the general case. Supports that are cones (as in the Fermat certificate, whose components are cones over Fermat sextic surfaces) are not unramified images at the vertex, so Theorem A does not apply to them.

## 5. What is not proved

- Existence of a support datum with $N\subset H^\tau$, $\dim N\ge2$, at any point. That is now the whole problem, in a form checkable at one explicit (e.g. rational) sextic.
- The ramified case. For $\varphi$ only generically finite, $N_\varphi\to K_{\tilde E}$ is no longer an isomorphism and the kernel of $H^1(N_\varphi)\to H^1(K_{\tilde E})$ is an extra obstruction not controlled by Hodge theory. A support on the general sextic need not be immersed, so Theorem C is a sufficient criterion, not an equivalence.
- A non-equivariant version over the locus where $N$ stays of coniveau one needs flatness of $N\otimes A\cap F^\bullet$ over Artinian bases, which we did not establish.

## References

P. Deligne, Théorème de Lefschetz et critères de dégénérescence de suites spectrales (1968); La conjecture de Weil II (reflection lemma). Z. Ran, Deformations of manifolds with torsion or negative canonical bundle; Deformations of maps. Y. Kawamata, Unobstructed deformations: a remark on a paper of Z. Ran (1992). B. Fantechi, M. Manetti, On the $T^1$-lifting theorem (1999). E. Horikawa, On deformations of holomorphic maps. S. Bloch, Semi-regularity and de Rham cohomology (1972). B. Diamond, arXiv 2603.29157. The hodge.computer sextics project (specialization theorem, Hodge numbers, the problem itself). C. Voisin (coniveau of the invariant part).
