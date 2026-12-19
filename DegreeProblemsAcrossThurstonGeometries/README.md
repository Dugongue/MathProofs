# Mapping-degree problems for fixed three-manifold targets across the Thurston geometries

Status line: **Informal, for review.**

Crossover with X. Peng, *Mapping degrees to the Heisenberg manifold and undecidability of three-manifold domination*, Hexagon 2612.03117v1 (CC BY 4.0).

## Summary

Fix a closed oriented 3-manifold $N$. The **degree problem** for $N$ is $\mathrm{DEG}_N=\{(M,d): d\in D(M,N)\}$, where $M$ ranges over closed oriented triangulated 3-manifolds. It is always c.e. Peng proved that it is c.e.-complete for every circle bundle $Y_e$ ($e\ne0$) over $T^2$, i.e. for the principal Nil manifolds. Here we go through the other geometries. The main results are as follows.

1. **A finite degree set does not make the problem decidable.** Let $N=Y_e\#R$ where $R$ does not map to $Y_e$ with degree $\pm1$ (for example $b_1(R)\le1$). Then domination of $N$ is c.e.-complete, and so is the question "is $D(M,N)\ne\{0\}$". With $R$ a closed hyperbolic manifold with $b_1\le1$, every $D(M,N)$ is finite by Gromov–Thurston, but the problem is still undecidable. So the Derbez–Sun–Wang finiteness dichotomy is **not** the decidability dichotomy.
2. **Euclidean $T^3$:** $D(M,T^3)=g\mathbb Z$, where $g$ is the gcd of all triple cup products on $M$. The problem is decidable in polynomial time, and the realization spectrum is exactly $\{g\mathbb Z:g\ge0\}$. Together with Peng this gives an **Euler-class dichotomy** for circle bundles over $T^2$: $e=0$ is decidable, $e\ne0$ is c.e.-complete.
3. **Spherical targets $S^3/G$:** $D(M,N)$ is a finite union of residue classes mod $|G|$ that contains $|G|\mathbb Z$, and it is computable. For **$S^2\times S^1$**, $D(M,N)$ is $\mathbb Z$ or $\{0\}$ according as $b_1(M)\ge1$ or $b_1(M)=0$.
4. **Torus-bundle targets $T_A$, any $A\in SL_2(\mathbb Z)$** (Euclidean, Nil and Sol together): we prove a degree formula. For a fixed base class the degree is an integral quadratic form in a twisted 1-cocycle. Consequently the problem is decidable for sources with $b_1(M)=1$, using Grunewald–Segal.
5. **Non-principal Nil manifolds:** the degree set reduces exactly to the principal cover's, $D(M,N)=|Q|\,D(M,Y_{e'})$, whenever the source has no twisted first Betti number for the characters of the holonomy group $Q$.

Conjecture (torus-bundle dichotomy): $\mathrm{DEG}_N$ is undecidable iff some prime summand of $N$ is finitely covered by a torus bundle whose monodromy has infinite order, that is, has Nil or Sol geometry. For prime hyperbolic targets we give a conditional decidability sketch based on Makanin–Razborov diagrams.

## Results table

| # | Statement | Status |
|---|---|---|
| T1 | $N=Y_{e_1}\#\cdots\#Y_{e_k}\#R$ with $D(R,Y_{e_1})=\{0\}$ (e.g. $b_1(R)\le1$): "$\operatorname{lcm}(e_i)\in D(M,N)$" and "$D(M,N)\ne\{0\}$" are c.e.-complete. If $R=Y_e^{\#(k-1)}\#R'$ with all $e_i=e$, it suffices that $1\notin D(R',Y_e)$, and then domination ($d=1$) is c.e.-complete | PROVED modulo Peng Thm 1.3 and the gluing lemma of Sun–Wang–Wu–Zheng |
| C1 | $N=Y\#X$, $X$ closed hyperbolic with $b_1(X)\le1$ (e.g. the Weeks manifold): every $D(M,N)$ is finite with computable bound $\lvert d\rvert\le t(M)/\lVert X\rVert$, yet domination is c.e.-complete | PROVED (T1 + Gromov) |
| T2 | $D(M,T^3)=g(\mu_M)\mathbb Z$, $g$ = gcd of all $\langle a\cup b\cup c,[M]\rangle$; decidable in polynomial time; spectrum $\{g\mathbb Z:g\ge0\}$, hyperbolic sources suffice | PROVED |
| L-B | A sublattice $\Lambda\subseteq\mathbb Z^m$ of content $c$ contains a vector of content exactly $c$ | PROVED |
| C2 | Circle bundles over $T^2$: Euler number $0$ ⇒ decidable; $\ne0$ ⇒ c.e.-complete. Over $S^2$ both cases are decidable | PROVED (T2, T3, P4, Peng) |
| T3 | $N=S^3/G$: $D(M,N)=\bigcup_{\varphi\in\mathrm{Hom}(\pi_1M,G)}(\delta(\varphi)+\lvert G\rvert\mathbb Z)$, computable; spectrum ⊆ unions of residue classes mod $\lvert G\rvert$ containing $0$ | PROVED (exact spectrum known only for lens spaces, by Hayat-Legrand–Wang–Zieschang) |
| P4 | $D(M,S^2\times S^1)=\mathbb Z$ if $b_1(M)\ge1$, else $\{0\}$ | PROVED |
| P4' | $RP^3\#RP^3$: $2\mathbb Z\subseteq D$ if $b_1(M)\ge1$; odd degrees force some $w\in H^1(M;\mathbb F_2)$ with $w^3\ne0$; exact set | partial; exact set OPEN |
| L5 | Torus-bundle degree formula: maps $M\to T_A$ ↔ $(c,z)$ with $c\in H^1(M)$ and $z\in Z^1(\pi_1M;\mathbb Z^2_{A^c})$; $\deg=\int_M du_z^1\wedge du_z^2\wedge dt_c$, an integral quadratic form in $z$ for fixed $c$, and divisible by the divisibility of $c$ | PROVED |
| P6 | $T_A$ any torus bundle (incl. Sol), sources with $b_1(M)=1$: $\mathrm{DEG}$ decidable | PROVED modulo Grunewald–Segal (decidability of quadratic Diophantine equations) |
| P7 | $\Sigma_g\times S^1$ ($g\ge2$): $D(M,N)$ is a union of ideals $m(\varphi)\mathbb Z$ over base maps; circle bundles over $\Sigma_g$ with $e\ne0$: degree depends only on the base map and equals $e\int\alpha\wedge d\alpha$ | PROVED; decidability OPEN |
| P8 | Nil $N$ with orientable base orbifold, holonomy $Q$, principal cover $Y_{e'}$: if $b_1(M;\mathbb C_\chi)=0$ for all nontrivial characters $\chi$ of order dividing $\lvert Q\rvert$, then $D(M,N)=\lvert Q\rvert D(M,Y_{e'})$ | PROVED; transfer of undecidability OPEN |
| P9 | Finite class (DSW): if $N$ has a prime summand with a hyperbolic piece, $D(M,N)\subseteq[-t(M)/\lVert N\rVert,\,t(M)/\lVert N\rVert]$; $\mathrm{DEG}_N$ decidable iff $M\mapsto D(M,N)$ computable; reduction to $\pi_1$-surjective maps onto finitely many covers | PROVED |
| H | Prime closed hyperbolic $N$: $\mathrm{DEG}_N$ decidable. Degree is invariant under modular automorphisms at each level of a Makanin–Razborov diagram | CONJECTURE; invariance lemma PROVED, decidability conditional on effective MR diagrams |
| Conj | $\mathrm{DEG}_N$ undecidable ⟺ some prime summand of $N$ has Nil or Sol geometry | CONJECTURE |

---

## 0. Conventions

All manifolds are closed, connected and oriented 3-manifolds, given by finite triangulations, and $D(M,N)$ is the set of degrees. $\mathrm{DEG}_N$ is c.e. by simplicial approximation (Löh–Uschold). Write $Y_e$ for the circle bundle of Euler number $e$ over $T^2$ and $Y=Y_1$. As oriented manifolds $Y_{-e}=-Y_e$, so $D(M,Y_{-e})=-D(M,Y_e)$, and Peng's results hold verbatim for $e<0$.

Two standard facts are used repeatedly.

- **(Sum.)** If $N$ is aspherical, then $D(A\#B,N)=D(A,N)+D(B,N)$ (sumset). A map from $A\#B$ restricts on the separating sphere to a null-homotopic map, so it factors through the wedge. Conversely, wedge maps exist for every pair. This argument is in Peng §5.
- **(Pinch.)** If $N=N_1\#N_2$, collapsing $N_2\setminus$ball is a degree-one map $N\to N_1$, so $D(M,N)\subseteq D(M,N_1)\cap D(M,N_2)$.
- **(Glue.)** Let $f_i:M_i\to N_i$ be $\pi_1$-surjective maps of the same degree $d\ne0$. Then there is a $\pi_1$-surjective map $M_1\#M_2\to N_1\#N_2$ of degree $d$ (Sun–Wang–Wu–Zheng, Lemma 3.8; Derbez–Sun–Wang, Lemma 2.1). The glued map is again $\pi_1$-surjective, because $\pi_1(N_1\#N_2)=\pi_1N_1*\pi_1N_2$ is generated by the images. So the lemma can be iterated.

## 1. Finite degree sets with an undecidable degree problem

**Theorem T1.** Let $e_1,\dots,e_k\ge1$, put $d_0=\operatorname{lcm}(e_i)$, and let $R$ be closed oriented with $D(R,Y_{e_1})=\{0\}$. Put $N=Y_{e_1}\#\cdots\#Y_{e_k}\#R$. Then the sets $\{M: d_0\in D(M,N)\}$ and $\{M: D(M,N)\ne\{0\}\}$ are both c.e.-complete. If all $e_i=e$, the same holds with $d_0=1$ under the weaker hypothesis $1\notin D(R,Y_e)$.

*Proof.* Let $K$ be c.e.-complete. By Peng's Theorem 1.3 with $e=1$ there are computable closed hyperbolic $M_n^{[i]}$ with free $H_1$ and
$D(M_n^{[i]},Y)=\mathcal S(A_n^{[i]})$, where $A_n^{[i]}=\{d_0/e_i\}$ if $n\in K$ and $\emptyset$ otherwise. Peng's corollary (torsion-free sources) gives $D(M_n^{[i]},Y_{e})=e\,\mathcal S(A_n^{[i]})$ for **every** $e\ge1$. Add three $S^2\times S^1$ summands to each, with circles sent to $x,y,z\in\pi_1Y_{e_i}$. Call the results $P_n^{[i]}$. This changes no degree set into any $Y_e$ (Sum, and $D(S^2\times S^1,Y_e)=\{0\}$). It also makes every nonzero degree in $D(P_n^{[i]},Y_{e_i})$ realizable $\pi_1$-surjectively. Let $W=\#_{d_0}R$, the $d_0$-fold cyclic cover of $R$ branched along an unknot in a ball. Its branched covering map $W\to R$ has degree $d_0$ and is $\pi_1$-surjective, because it restricts to the identity on each copy of $R$ minus a ball. Put
$$S_n=P_n^{[1]}\#\cdots\#P_n^{[k]}\#W .$$
- If $n\in K$, then $d_0=e_i\cdot(d_0/e_i)\in D_{\rm surj}(P_n^{[i]},Y_{e_i})$ for each $i$. Glue these maps and $W\to R$ to get $d_0\in D(S_n,N)$.
- If $n\notin K$, pinch $N\to Y_{e_1}$ and use Sum: $D(S_n,N)\subseteq \sum_iD(P_n^{[i]},Y_{e_1})+d_0$-fold sum of $D(R,Y_{e_1})=\{0\}$.

So both sets reduce $K$, and both are c.e. For the variant with all $e_i=e$ and $d_0=1$, use Peng's Theorem 1.3 for $Y_e$ directly, with $A_n=\{1\}$ or $\emptyset$, and $W=R$. If $n\notin K$, the pinch gives $D(S_n,N)\subseteq D(R,Y_e)\not\ni1$. ∎

**Lemma.** If $b_1(R)\le1$ then $D(R,Y_e)=\{0\}$.
*Proof.* A nonzero-degree map $f$ is injective on $H^1(\,\cdot\,;\mathbb Q)$, by the cup-product and Poincaré duality argument. Since $b_1(Y_e)=2$, this forces $b_1(R)\ge2$. ∎

**Corollary C1.** Let $X$ be closed hyperbolic with $b_1(X)\le1$, and $N=Y\#X$. Every map $M\to N$ composed with the pinch to $X$ has the same degree. So $\lvert\deg\rvert\,\lVert X\rVert\le\lVert M\rVert\le t(M)$, where $t(M)$ is the number of tetrahedra (Gromov). Thus every $D(M,N)$ is finite with a computable bound, and $N$ lies in the "finite" class of Derbez–Sun–Wang (Theorem 1.4 there). Nevertheless domination of $N$ is c.e.-complete by T1.

**Consequence.** Derbez–Sun–Wang (arXiv 1010.1638, Thm 1.2) show that some $D(M,N)$ is infinite iff every prime factor $R$ of $N$ has $\lvert D(R,R)\rvert=\infty$. This is not the decidability boundary. A Nil summand propagates undecidability through connected sum even into the finite class. A computable bound on $\lvert d\rvert$ only turns $\mathrm{DEG}_N$ into the computation of a finite c.e. set, and that can still be impossible.

**Spectrum remark.** If $R=L(m,1)$, the sources in T1 can be taken to have free $H_1$. Peng's Lemma 5.1 then gives $D(M,Y\#L(m,1))=D(P,Y)\cap m\mathbb Z$, so the spectrum contains every $\mathcal S(A)\cap m\mathbb Z$ with $A$ c.e.

## 2. The Euclidean torus and the Euler-class dichotomy

**Lemma A (Frobenius).** An alternating integral bilinear form $B$ on $\mathbb Z^b$ takes exactly the values $\operatorname{cont}(B)\mathbb Z$, where cont is the gcd of the matrix entries.
*Proof.* By the symplectic Smith normal form (Newman, *Integral Matrices*, Thm IV.1), $B\cong\bigoplus d_iJ\oplus0$ with $d_1\mid d_2\mid\cdots$ and $d_1=\operatorname{cont}B$. The first block gives $d_1t$ for every $t$, and every value is a multiple of $d_1$. ∎

**Lemma B (content lemma).** Let $\Lambda\subseteq\mathbb Z^m$ be a sublattice and $c_\Lambda$ the gcd of all coordinates of its vectors. Then some $v\in\Lambda$ has content exactly $c_\Lambda$. Hence the set of contents of nonzero vectors is $c_\Lambda\mathbb Z_{>0}$.

*Proof.* Divide by $c_\Lambda$ and assume $c_\Lambda=1$. Choose a basis, so the coordinates are linear forms $f_1,\dots,f_m$ on $\mathbb Z^r$, jointly injective. If $r=1$ the generator works. Let $r\ge2$. For a prime $p$ let $K_p=\bigcap\ker(\bar f_i)\subseteq\mathbb F_p^r$. It is a proper subspace because $c_\Lambda=1$. Fix a nonzero $r\times r$ minor $\Delta$ of $(f_i)$. For $p\nmid\Delta$ we have $K_p=0$. Let $P$ be the product of the primes dividing $\Delta$. By CRT choose $v_0$ with $v_0\bmod p\notin K_p$ for every $p\mid P$; in particular $v_0\not\equiv0\bmod p$. A vector $v\equiv v_0\pmod P$ with coprime entries exists. Make $h=\gcd(x_1,\dots,x_{r-1})\neq0$ by adding $P$ or $2P$ to $x_1$. Then choose $t$ by CRT so that no prime $q\mid h$ divides $x_r+tP$. For $q\mid P$ this is automatic, since such $q$ cannot divide $x_r$ (otherwise $q\mid h,x_r$ and $v_0\equiv0\bmod q$). Now take a prime $p$. If $p\mid P$, then $f(v)\not\equiv0\pmod p$ since $v\notin K_p$. If $p\nmid P$, then $\bar f$ is injective and $v\not\equiv0$. So $\operatorname{cont}f(v)=1$. ∎

**Theorem T2.** Let $\mu_M(a,b,c)=\langle a\cup b\cup c,[M]\rangle$ and $g=\gcd_{i,j,k}\mu_M(e_i,e_j,e_k)$, with $g=0$ if $\mu_M=0$. Then $D(M,T^3)=g\mathbb Z$.

*Proof.* $T^3=K(\mathbb Z^3,1)$, so maps correspond to triples $(a,b,c)\in H^1(M)^3$, and the degree is $\mu_M(a,b,c)$. For fixed $a$, Lemma A gives the values $\operatorname{cont}(\ell(a))\mathbb Z$, where $\ell(a)=(\mu(a,e_j,e_k))_{j<k}$. The lattice $\Lambda=\ell(\mathbb Z^b)$ has content $g$. By Lemma B the contents of the $\ell(a)$ are exactly $g\mathbb Z_{>0}$. The union of the corresponding ideals is $g\mathbb Z$. ∎

*Decidability and spectrum.* Cup products of simplicial cochains on an ordered triangulation, evaluated on the fundamental cycle, give $g$ by integer linear algebra in polynomial time. By Sullivan's realization theorem every form $g\,e_1\wedge e_2\wedge e_3$ occurs. A degree-one integral homology equivalence $X\to M$ with $X$ hyperbolic (Kawauchi, as in Cochran–Masters Prop. 1.3, or Auckly–Kim–Melvin–Ruberman) preserves $\mu$. So the spectrum is exactly $\{g\mathbb Z:g\ge0\}$, realized by hyperbolic sources.

**Corollary C2 (Euler-class dichotomy).**

| base | $e=0$ | $e\ne0$ |
|---|---|---|
| $S^2$ | $S^2\times S^1$: $\{0\}$ or $\mathbb Z$, decidable (P4) | $L(e,1)$: residue classes, decidable (T3) |
| $T^2$ | $T^3$: $g\mathbb Z$, decidable (T2) | $Y_e$: c.e.-complete (Peng) |
| $\Sigma_{g\ge2}$ | $\Sigma\times S^1$: union of ideals, OPEN | $\widetilde{SL_2}$: finite, OPEN |

In the torus-bundle picture (§4), the difference between the two $T^2$ entries is the presence of the Euler class in Peng's Lemma 2.1. When $e=0$ the third class $c$ is free, and Lemma B collapses the union of ideals to a single ideal. When $e\ne0$ the constraint $e\,a\cup b=0$ removes that freedom, and the degree becomes Peng's sum of squared minors.

## 3. Spherical targets and $S^2\times S^1$

**Theorem T3.** Let $N=S^3/G$ and $m=\lvert G\rvert$. For each $\varphi\in\mathrm{Hom}(\pi_1M,G)$ there is an integer $\delta(\varphi)$, defined mod $m$, such that
$$D(M,N)=\bigcup_{\varphi}\big(\delta(\varphi)+m\mathbb Z\big),$$
and $D(M,N)$ is computable from $M$.

*Proof.* (Existence.) Realize $\varphi$ on the 1-skeleton and extend over the 2-cells, since the relators die. Extend over the 3-cells since $\pi_2N=0$.
(All of the coset.) Pinch a small ball and insert $S^3\xrightarrow{k}S^3\to N$, the covering, of degree $km$.
(Only the coset.) Let $c:N\to BG$ classify the universal cover. Then $c$ is iso on $\pi_{\le2}$ and onto on $\pi_3$, so $c_*:H_3(N)\to H_3(G;\mathbb Z)$ is onto. Since $G$ acts freely on $S^3$, it has 4-periodic cohomology with $H^4(G;\mathbb Z)\cong\mathbb Z/m$. By the universal coefficient theorem, $H_3(G;\mathbb Z)\cong\mathbb Z/m$, generated by $c_*[N]$. For $f$ inducing $\varphi$ we have $c\circ f\simeq B\varphi\circ c_M$. So $\deg f\cdot c_*[N]=(B\varphi)_*(c_M)_*[M]$ depends only on $\varphi$.
(Computability.) $\mathrm{Hom}(\pi_1M,G)$ is finite and computable from a presentation. For each $\varphi$, search simplicial maps from subdivisions until one induces $\varphi$, then read off its degree. The search terminates by existence. ∎

The trivial $\varphi$ gives $m\mathbb Z$. For $N=S^3$ this recovers $D=\mathbb Z$ (Hopf). For lens spaces the exact form, a square class mod $p$, is the theorem of Hayat-Legrand–Wang–Zieschang, made explicit in the package DegreeSetsOfRandomThreeManifoldsOntoLensSpaces.

**Proposition P4.** $D(M,S^2\times S^1)=\mathbb Z$ if $b_1(M)\ge1$ and $\{0\}$ otherwise.
*Proof.* A map is a pair $(g:M\to S^2,\ h:M\to S^1)$ with degree $\langle h^*\theta\cup g^*\omega,[M]\rangle$. The inclusion $S^2\to CP^\infty$ is 3-connected, so $g^*\omega$ ranges over all of $H^2(M)$, and $\mathrm{PD}(g^*\omega)$ over all of $H_1(M)$. A primitive $h^*\theta$ is onto $\mathbb Z$ on $H_1$. ∎

**$RP^3\#RP^3$** (the other orientable $S^2\times\mathbb R$ manifold) is partial. Here $\pi_1=D_\infty$. (i) If $b_1(M)\ge1$, composing with the double cover $S^2\times S^1\to N$ gives $2\mathbb Z\subseteq D$. (ii) Pinching to $RP^3$ and applying T3 shows that odd degrees need some $w\in H^1(M;\mathbb F_2)$ with $w^3\ne0$. (iii) $D\ne\{0\}$ needs a homomorphism $\pi_1M\to D_\infty$ with infinite image, and this condition is decidable. The exact set is OPEN.

## 4. Torus-bundle targets: one formula for Euclidean, Nil and Sol

Let $T_A=T^2\times[0,1]/(x,1)\sim(Ax,0)$ with $A\in SL_2(\mathbb Z)$. Its fundamental group is $\pi_1=\mathbb Z^2\rtimes_A\mathbb Z$, acting on $\mathbb R^2\times\mathbb R$ by $(v,t)\mapsto(Av,t+1)$ and by translations. The form $dv^1\wedge dv^2\wedge dt$ is invariant, since $\det A=1$, and has total mass $1$. Here $A=I$ gives $T^3$, $A=\begin{psmallmatrix}1&e\\0&1\end{psmallmatrix}$ gives $Y_e$, and $\lvert\operatorname{tr}A\rvert>2$ gives Sol.

**Lemma L5.**
(a) $T_A$ is aspherical, so homotopy classes of maps $M\to T_A$ correspond to pairs $(c,[z])$. Here $c\in H^1(M)$ and $z$ is a crossed homomorphism $z(gh)=z(g)+A^{c(g)}z(h)$. The extension splits, so every pair occurs.
(b) Choose $t_c$ with $t_c(gp)=t_c(p)+c(g)$, and $u_z$ with $u_z(gp)=A^{c(g)}u_z(p)+z(g)$, on $\widetilde M$. Then $\deg=\int_M du_z^1\wedge du_z^2\wedge dt_c$. For fixed $c$, the condition on $u$ is linear in $(u,z)$, so $u_z$ can be chosen linear in $z$ on a basis of $Z^1$. The degree is therefore an integer-valued quadratic form $Q_c$ on the free abelian group $Z^1(\pi_1M;\mathbb Z^2_{A^c})$. If $A^n=I$, then $Z^1$ depends only on $c\bmod n$, and on each coset $r+nH^1(M)$ the degree is linear in $c$.
(c) If $c=l\,c_0$ then $l\mid\deg$.

*Proof.* (b) Any two equivariant maps for the same homomorphism are equivariantly homotopic by the straight line, because the action is affine. The pulled-back invariant form descends to $M$. (c) $[T_A]^*=c_N\cup\tau$, where $\tau\in H^2(T_A;\mathbb Z)$ evaluates to $1$ on the fiber, using the universal coefficient theorem and $H_2(T_A)/\mathrm{tors}=\mathbb Z[T^2]$. So $\deg f=\langle c\cup f^*\tau,[M]\rangle=l\langle c_0\cup f^*\tau,[M]\rangle$. ∎

**Proposition P6.** For every $A\in SL_2(\mathbb Z)$, $\mathrm{DEG}_{T_A}$ restricted to sources with $b_1(M)=1$ is decidable.
*Proof.* Let $c=lc_0$. If $l=0$ the image lies in $\mathbb Z^2$, which has infinite index, so the degree is $0$. Otherwise $\lvert l\rvert\le\lvert d\rvert$ by L5(c), which leaves finitely many $l$. For each $l$, compute $Z^1$ as the kernel of the Fox-calculus matrix. A quadratic form is determined by its values at $z_i$ and $z_i+z_j$, and these degrees are computable from explicit simplicial maps. Whether $d$ is represented by an integral quadratic polynomial is decidable by Grunewald–Segal (*How to solve a quadratic equation in integers*, 1981; Siegel's bound). ∎

This covers Sol targets. For $Y_e$ it is consistent with Peng: nonzero degree into $Y_e$ needs $b_1(M)\ge2$, so the answer is $D=\{0\}$. For $b_1(M)\ge2$ and Sol monodromy, the base class $c_0$ ranges over infinitely many primitive classes. The local systems $A^{c}$ then have entries that are Lucas sequences in the coordinates of $c$, the same exponential sequences used in the Matiyasevich step of DPRM. This is the heuristic behind including Sol in the conjecture. For finite-order $A$ (the flat torus bundles $G_2$–$G_5$) there are only finitely many local systems. By L5(b) the problem becomes: does there exist $z$ with $n\gcd_iQ_i(z)\mid d-Q_0(z)$ for quadratic $Q_i$? Its decidability is OPEN, and we expect it to be decidable.

## 5. $\mathbb H^2\times\mathbb R$, $\widetilde{SL_2}$, and non-principal Nil

**Proposition P7.**
(a) $D(M,\Sigma_g\times S^1)=\bigcup_{\beta}m(\beta)\mathbb Z$, where $\beta:M\to\Sigma_g$ ranges over base maps and $m(\beta)$ is the divisibility of $\mathrm{PD}\,\beta^*[\Sigma_g]$ in $H_1(M)/\mathrm{tors}$. The degree is $\langle\beta^*[\Sigma]\cup h^*\theta,[M]\rangle$, and $h^*\theta$ is free.
(b) Let $N\to\Sigma_g$ be a circle bundle with Euler number $e\ne0$. A map $\beta$ lifts iff $e\,\beta^*[\Sigma]=0$. All lifts have the same degree $e\int_M\alpha\wedge d\alpha$, where $\beta^*\Omega=d\alpha$ and $\Omega$ is the normalized area form; the class $\beta^*[\Sigma]$ is torsion, so $\beta^*\Omega$ is exact. The proof is Peng's proof of his Lemma 2.1 word for word: $F^*\theta=\theta'$ with $d\theta'=e\beta^*\Omega$, and $\deg=\int\beta^*\Omega\wedge\theta'=e\int\alpha\wedge d\alpha$ by Stokes. By Brooks–Goldman these values are bounded for each $M$.

Nonzero degree needs $\pi_1$-image of finite index in $\pi_1\Sigma_g$. A closed 3-manifold group surjects onto $\pi_1\Sigma_h$ only for $2h\le\operatorname{rank}\pi_1M$, so only finitely many coverings $\Sigma_h\to\Sigma_g$ occur. The obstacle to decidability is controlling the classes $\beta^*[\Sigma_h]$ over all epimorphisms. This is OPEN. Equations in Seifert groups are decidable (Gray–Levine, arXiv 2512.07690), but the degree is a homological condition and is not expressed by equations.

**Proposition P8 (non-principal Nil).** Let $N$ be a Nil manifold whose base orbifold is orientable. Let $Q\le SO(2)$ be the holonomy group (cyclic of order $2,3,4$ or $6$), and $Y_{e'}\to N$ the cover of degree $\lvert Q\rvert$ given by the translation lattice. Suppose $b_1(M;\mathbb C_\chi)=0$ for every nontrivial character $\chi$ of $\pi_1M$ of order dividing $\lvert Q\rvert$. Then $D(M,N)=\lvert Q\rvert\,D(M,Y_{e'})$.

*Proof.* Take a nonzero-degree $f$, and let $\psi:\pi_1M\to Q$ be the holonomy with image $Q'$. If $Q'\ne1$, restrict to $\ker\psi$. Its translation part gives a $Q'$-equivariant map $H_1(M_\psi;\mathbb C)\to\mathbb C^2$ that is nonzero, because the image has finite index. A rotation of order $\ge2$ has no eigenvalue $1$, so some nontrivial $\chi$-eigenspace of $H_1(M_\psi;\mathbb C)$ is nonzero. By Shapiro's lemma $b_1(M;\mathbb C_\chi)\ne0$, a contradiction. So $\psi=1$, $f$ lifts to $Y_{e'}$, and $\deg f=\lvert Q\rvert\deg\hat f$. The converse inclusion holds by composition. ∎

To transfer Peng's undecidability to $N$, one needs Peng-type sources whose twisted Betti numbers vanish. Connected sums and Kawauchi replacement do not obviously preserve this, because a degree-one map is only surjective on twisted homology. This is OPEN.

## 6. The finite class and hyperbolic targets

**Proposition P9.** Suppose a prime summand of $N$ contains a hyperbolic piece. Then $\lVert N\rVert>0$ (Gromov–Thurston–Soma), and $D(M,N)\subseteq[-B,B]$ with $B=t(M)/\lVert N\rVert$, computable since $N$ is fixed. Hence $\mathrm{DEG}_N$ is decidable iff $M\mapsto D(M,N)$ is computable. For aspherical $N$, a nonzero-degree $f$ has image of index $k\mid d$. So $f$ factors as a $\pi_1$-surjective map of degree $d/k$ onto one of finitely many computable covers $N'$. The problem therefore reduces to deciding whether there is an epimorphism $\pi_1M\twoheadrightarrow\pi_1N'$ with $\varphi_*[M]=(d/k)[N']$. T1/C1 shows that the bound alone does not suffice when $N$ is not prime.

**Invariance lemma (proved).** Let $\Gamma$ be torsion-free hyperbolic and $L$ a group with an abelian splitting (cyclic or abelian edge groups, abelian vertex groups, QH vertices). Let $\alpha$ be a modular automorphism of $L$ (Dehn twists, QH mapping classes, abelian vertex automorphisms fixing the edges). Then for every $\sigma:L\to\Gamma$ and $x\in H_3(L)$ we have $\sigma_*\alpha_*x=\sigma_*x$.
*Proof.* A Dehn twist by $z$ in the centralizer of an edge group $E$ changes $x$ by the image of $H_2(E)\otimes\langle z\rangle$, a class supported on the abelian group $\langle E,z\rangle$. QH vertex groups are free, so $H_3=0$. Abelian vertex automorphisms act inside abelian subgroups. On rigid vertices $\alpha$ acts by conjugation, which acts trivially on homology. Every abelian subgroup of $\Gamma$ is cyclic, so $\sigma_*$ kills $H_3$ of any abelian subgroup. ∎

**Conjecture H.** For closed hyperbolic $N$, $\mathrm{DEG}_N$ is decidable.
*Conditional sketch.* By Sela and Reinfeldt–Weidmann (Makanin–Razborov diagrams over torsion-free hyperbolic groups), $\mathrm{Hom}(\pi_1M,\pi_1N)$ is parametrized by a finite diagram of quotient maps and modular automorphisms. By the lemma the degree is constant along modular orbits, and terminal free groups contribute degree $0$. So $D(M,N)$ is the set of degrees of the finitely many distinguished homomorphisms of the diagram. Decidability follows **if the diagram is computable** from a presentation of $\pi_1M$. Equations over hyperbolic groups are solvable (Rips–Sela; Dahmani–Guirardel), but we do not claim the effectivity of the full diagram here. Kuperberg's algorithm decides homeomorphism, and Liu's finiteness bounds the dominated targets, but neither by itself fixes a single degree. The undecidable mechanism of T1 needs a Nil summand.

## 7. Conjecture and open questions

**Conjecture (torus-bundle dichotomy).** $\mathrm{DEG}_N$ is undecidable iff some prime summand of $N$ has Nil or Sol geometry, i.e. is finitely covered by a torus bundle with infinite-order monodromy.

The evidence is as follows. Undecidability holds for principal Nil summands (Peng, T1). Decidability is proved for $S^3/G$, $S^2\times S^1$ and $T^3$, and for every torus bundle with $b_1(M)=1$ sources. The Euler-class row over $T^2$ (C2) shows that the dividing line within torus bundles is the monodromy: identity monodromy is decidable, parabolic monodromy is undecidable.

Open questions:
1. Non-principal Nil targets: are there Peng-type sources with vanishing twisted $b_1$ (P8)? Alternatively, is there a direct encoding with holonomy?
2. Sol: is $\mathrm{DEG}_{T_A}$ undecidable for hyperbolic $A$, via a Lucas-sequence encoding in twisted cocycles over sources with $b_1\ge2$?
3. Flat $G_2$–$G_6$: decide "$\exists z:\ n\gcd Q_i(z)\mid d-Q_0(z)$", and treat Hantzsche–Wendt, which is not a torus bundle.
4. $\Sigma_g\times S^1$ and $\widetilde{SL_2}$: compute $\{m(\beta)\}$ and the Chern–Simons-type values $e\int\alpha\wedge d\alpha$.
5. Effective Makanin–Razborov diagrams over closed hyperbolic 3-manifold groups would settle Conjecture H.
6. $Y\#X$ when $X$ dominates $Y$, and $Y_e\#Y_{e'}$ with $D(R,\cdot)\ne\{0\}$ complements: is domination still undecidable?
7. $RP^3\#RP^3$: the exact degree set.
8. Connected sums of decidable prime targets (e.g. $T^3\#L(p,q)$, $T^3\#T^3$): is decidability preserved?

## Credits

- X. Peng, Hexagon 2612.03117: Theorems 1.1–1.3, Lemmas 2.1, 2.4, 5.1, the torsion-free corollary, and the circle-bundle method. T1, C1, C2 and P7(b) build directly on these.
- P. Derbez, H. Sun, S. Wang, *Finiteness of mapping degree sets for 3-manifolds*, arXiv 1010.1638 (Thm 1.2, Lemma 2.1).
- H. Sun, S. Wang, J. Wu, H. Zheng, *Self-mapping degrees of 3-manifolds*, arXiv 0810.1801 (gluing Lemma 3.8).
- M. Gromov; W. Thurston; T. Soma (simplicial volume). R. Brooks, W. Goldman (Seifert volume).
- D. Sullivan (realization of triple cup forms); A. Kawauchi, T. Cochran–J. Masters (math/0508294), D. Auckly–H. J. Kim–P. Melvin–D. Ruberman (1804.03777), hyperbolic replacement.
- M. Newman, *Integral Matrices* (alternating normal form). F. Grunewald, D. Segal (quadratic Diophantine equations); C. L. Siegel.
- C. Hayat-Legrand, S. Wang, H. Zieschang (degrees onto lens spaces). H. Cartan, S. Eilenberg (periodic cohomology).
- Z. Sela; C. Reinfeldt, R. Weidmann (Makanin–Razborov diagrams over hyperbolic groups); E. Rips, Z. Sela; F. Dahmani, V. Guirardel (equations in hyperbolic groups).
- G. Kuperberg (arXiv 1508.06720); Y. Liu (arXiv 1107.5855); R. D. Gray, A. Levine (arXiv 2512.07690); S. Wang (ICM 2002, Question 1.1).
- C. Löh, M. Uschold (c.e. of degree sets). Y. Matiyasevich, M. Davis, H. Putnam, J. Robinson (DPRM).
- Related packages in this repository: DegreeSetsOfRandomThreeManifoldsOntoLensSpaces, CupProductGatesOnThreeManifolds, MixedEulerClassCircleBundlesDegreeDichotomy, SelfDegreesOfAQuarticMappingTorusAreNorms, HeisenbergThreeManifoldSurjection.
