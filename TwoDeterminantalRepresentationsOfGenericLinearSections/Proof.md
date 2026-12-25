# Generic linear determinantal hypersurfaces in $\mathbb P^r$, $r\ge 4$, have exactly two determinantal representations

## 0. Notation and statement

Throughout, $k$ is a field with algebraic closure $\bar k$, and $n\ge 2$, $r\ge 1$ are integers. For a tuple $A=(A_0,\dots,A_r)\in \mathrm{Mat}_n(k)^{r+1}$ put
$$M_A(x)=x_0A_0+\dots+x_rA_r ,\qquad F_A(x)=\det M_A(x),\qquad X_A=\{F_A=0\}\subset \mathbb P^r ,$$
so $M_A$ is an $n\times n$ matrix of linear forms on $\mathbb P^r$. The affine space of all tuples is $\mathbb A:=\mathbb A^{(r+1)n^2}$.

**Representations.** Let $X=\{F=0\}\subset\mathbb P^r_k$ be a hypersurface of degree $n$. A *(linear determinantal) representation* of $X$ over $k$ is an $n\times n$ matrix $M$ of linear forms with coefficients in $k$ such that $\det M=cF$ for some $c\in k^\times$. Two representations are *equivalent* if $M'=PMQ$ with $P,Q\in GL_n(k)$. We write $R_k(X)$ for the set of equivalence classes. Transposition $M\mapsto M^{\mathsf T}$ acts on $R_k(X)$.

**Tensors.** For $T\in k^{n\times n\times n}$ write $T_{\cdot\cdot m}$ for its slices in the third index and $M_T(x)=\sum_m x_mT_{\cdot\cdot m}$; this is the case $r=n-1$, $A_m=T_{\cdot\cdot m}$. The group $GL_n(k)^3$ acts by $(gT)_{ijm}=\sum_{a,b,c}(g_1)_{ia}(g_2)_{jb}(g_3)_{mc}T_{abc}$, and a direct expansion gives
$$M_{gT}(x)=g_1\,M_T(g_3^{\mathsf T}x)\,g_2^{\mathsf T}.\tag{0.1}$$
Let $T^\tau$ be $T$ with the first two indices swapped; then $M_{T^\tau}=M_T^{\mathsf T}$.

**Admissible tuples.** For $c\ge 1$ let $\Sigma_c(A)=\{x\in\mathbb P^r(\bar k):\operatorname{rk}M_A(x)\le n-c\}$; we use $\dim\emptyset=-\infty$. For $l=1,\dots,n$ put
$$f_l(x,y)=\sum_{m=0}^{r}\sum_{j=1}^{n}(A_m)_{lj}\,x_m y_j ,$$
a form of bidegree $(1,1)$ on $\mathbb P^r\times\mathbb P^{n-1}$, and let $Y_i\subset \mathbb P^r_{\bar k}\times\mathbb P^{n-1}_{\bar k}$ be the closed subscheme defined by $f_1,\dots,f_i$ ($Y_0=\mathbb P^r\times\mathbb P^{n-1}$). Thus $Y_n=\{(x,y):M_A(x)y=0\}$; we write $\widetilde X_A:=Y_n$. We call $A$ **admissible** if

* (C0) $F_A\neq 0$;
* (C1) $\dim\Sigma_c(A)\le r-c^2$ for every $c\ge 2$;
* (C2) there is no $x\in X_A(\bar k)$ with $\operatorname{rk}M_A(x)=n-1$ at which all partial derivatives of $F_A$ vanish;
* (C3) for $i=1,\dots,n$ the scheme $Y_i$ is smooth of pure dimension $r+n-1-i$.

All four conditions are geometric (they only involve $\bar k$).

> **Theorem 1.** Let $r\ge 4$ and $n\ge 2$.
>
> (i) The admissible tuples are the $k$-points of a nonempty Zariski-open subset $U\subset\mathbb A_k$, defined over the prime field. If $k$ is infinite, $U(k)$ is Zariski-dense; if $k=\mathbb F_q$ with $q$ a power of $p$, then $|U(\mathbb F_q)|\ge q^{\dim\mathbb A}-d_p\,q^{\dim\mathbb A-1}$ with $d_p$ independent of $q$.
>
> Let $A$ be admissible and write $X=X_A$, $\widetilde X=\widetilde X_A$, $\pi:\widetilde X\to X$ for the first projection. Then:
>
> (ii) $X$ is a geometrically normal and integral hypersurface, and $\operatorname{Sing}X_{\bar k}=\Sigma_2(A)$, which has codimension $\ge 3$ in $X$;
>
> (iii) $\widetilde X$ is a smooth connected projective variety of dimension $r-1$ and $\pi$ is a small resolution: it is an isomorphism over $X\smallsetminus\Sigma_2$, and its exceptional set has codimension $\ge2$ in $\widetilde X$;
>
> (iv) $\mathrm{Cl}(X_{\bar k})\cong\mathrm{Pic}(\widetilde X)=\mathbb Z h\oplus\mathbb Z\eta$, where $h,\eta$ are the pull-backs of the hyperplane classes of $\mathbb P^r$ and $\mathbb P^{n-1}$;
>
> (v) $R_k(X)=\{[M_A],[M_A^{\mathsf T}]\}$ and $[M_A]\ne[M_A^{\mathsf T}]$. That is: every $n\times n$ matrix $M$ of linear forms over $k$ with $\det M\in k^\times F_A$ equals $PM_AQ$ or $PM_A^{\mathsf T}Q$ for some $P,Q\in GL_n(k)$, and not both.

The proof occupies §§1–4; consequences are in §5.

## 1. Representations as sheaves

Let $X=\{F=0\}\subset\mathbb P^r_k$, $r\ge 2$, be a geometrically integral hypersurface of degree $n$, and $S=k[x_0,\dots,x_r]$. For a representation $M$ put $\mathcal F_M=\operatorname{coker}\bigl(M:\mathcal O_{\mathbb P}(-1)^n\to\mathcal O_{\mathbb P}^n\bigr)$. Since $\det M\ne0$, $M$ is injective as a map of sheaves.

**Proposition 1.1.** $M\mapsto\mathcal F_M$ induces an injection from $R_k(X)$ into the set of isomorphism classes of coherent sheaves on $\mathbb P^r_k$.

*Proof.* Equivalent matrices clearly have isomorphic cokernels. Conversely, from $0\to\mathcal O(t-1)^n\to\mathcal O(t)^n\to\mathcal F_M(t)\to0$ and $H^1(\mathbb P^r,\mathcal O(t-1))=0$ (as $r\ge2$) we get that $\Gamma_*(\mathcal F_M)=\bigoplus_tH^0(\mathcal F_M(t))$ is the cokernel of $M:S(-1)^n\to S^n$. Let $\varphi:\mathcal F_M\to\mathcal F_{M'}$ be an isomorphism; it induces a graded isomorphism $\Gamma_*(\mathcal F_M)\to\Gamma_*(\mathcal F_{M'})$, which lifts to a degree-$0$ map $S^n\to S^n$, i.e. a constant matrix $P$, and then (as $M'$ is injective) to a constant matrix $Q$ with $PM=M'Q$. Since the entries of $M$ are linear, $\operatorname{im}M\subset\mathfrak mS^n$, so $P$ modulo $\mathfrak m$ is the isomorphism $\Gamma_*(\mathcal F_M)/\mathfrak m\to\Gamma_*(\mathcal F_{M'})/\mathfrak m$ of $n$-dimensional spaces induced by $\varphi$; hence $P$ is invertible. Doing the same with $\varphi^{-1}$ gives $P',Q'$ with $P'M'=MQ'$ and $P'P=I$; then $MQ'Q=P'M'Q=P'PM=M$, so $Q'Q=I$ by injectivity of $M$. Thus $M'=PMQ^{-1}$. ∎

**Proposition 1.2.** $\mathcal F=\mathcal F_M$ is an $\mathcal O_X$-module, maximal Cohen–Macaulay on $X$, of rank one at the generic point of $X$, and its Hilbert polynomial is
$$\chi(\mathcal F(t))=n\Bigl[\tbinom{t+r}{r}-\tbinom{t+r-1}{r}\Bigr]=n\tbinom{t+r-1}{r-1}.$$
If $X$ is normal, then $\mathcal F$ is reflexive of rank one, so $\mathcal F\cong\mathcal O_X(D)$ for a Weil divisor $D$ whose class is unique.

*Proof.* $\operatorname{adj}(M)M=\det(M)I$ shows that $\det M=cF$ kills $\mathcal F$. At a point $x\in X$, $\mathcal F_x$ has projective dimension $1$ over the regular local ring $\mathcal O_{\mathbb P,x}$, so by Auslander–Buchsbaum $\operatorname{depth}\mathcal F_x=\dim\mathcal O_{\mathbb P,x}-1=\dim\mathcal O_{X,x}$. At the generic point of $X$ the local ring of $\mathbb P$ is a discrete valuation ring with uniformiser $F$ and $\det M$ is a unit times $F$; by the elementary divisor theorem $M\sim\mathrm{diag}(1,\dots,1,F)$ there, so $\mathcal F$ has rank one. The Hilbert polynomial follows from the resolution. A Cohen–Macaulay module has no embedded associated primes, so on the integral $X$ it is torsion-free; on a normal variety a torsion-free coherent sheaf satisfying Serre's condition $S_2$ is reflexive, and reflexive rank-one sheaves on a normal variety are the sheaves $\mathcal O_X(D)$. ∎

**Proposition 1.3 (transposition).** Let $X$ be normal, $X^\circ=X\smallsetminus\operatorname{Sing}X$ (over $\bar k$), and $\mathcal F_M\cong\mathcal O_X(D)$. Then $\mathcal F_{M^{\mathsf T}}\cong\mathcal O_X((n-1)h-D)$, $h$ the hyperplane class. Moreover, on $X^\circ$ there is an exact sequence of vector bundles
$$0\to\mathcal K\to\mathcal O_X(-1)^n\xrightarrow{M}\mathcal O_X^n\to\mathcal F_M|_{X^\circ}\to0$$
with $\mathcal K$ a line bundle and $\mathcal F_M|_{X^\circ}\cong\mathcal K(n)$.

*Proof.* Since $\mathcal F_M$ is an $\mathcal O_X$-module, $\mathcal F_M=\mathcal F_M\otimes\mathcal O_X=\operatorname{coker}(M|_X)$. At $x\in X^\circ$ the rank of $M(x)$ is exactly $n-1$: if it were $\le n-2$, all $(n-1)$-minors would vanish at $x$, hence so would all partial derivatives $\partial_m\det M=\operatorname{tr}(\operatorname{adj}(M)\,\partial_mM)$, contradicting smoothness. A map of vector bundles of constant rank on a reduced scheme has locally free kernel, image and cokernel, which gives the displayed sequence with $\mathcal K$ and $\mathcal C:=\mathcal F_M|_{X^\circ}$ line bundles; taking determinants, $\mathcal C\cong\mathcal K\otimes\det(\mathcal O^n)\otimes\det(\mathcal O(-1)^n)^{-1}=\mathcal K(n)$. Dualising the sequence, the kernel of $M^{\mathsf T}:\mathcal O^n\to\mathcal O(1)^n$ is $\mathcal C^{\vee}$; hence the kernel line bundle of $M^{\mathsf T}:\mathcal O(-1)^n\to\mathcal O^n$ is $\mathcal C^\vee(-1)$ and, by the first part applied to $M^{\mathsf T}$, $\mathcal F_{M^{\mathsf T}}|_{X^\circ}\cong\mathcal C^\vee(n-1)$. Since both sheaves are reflexive and $\operatorname{codim}\operatorname{Sing}X\ge2$, a reflexive sheaf is determined by its restriction to $X^\circ$, and the claim follows. ∎

**Proposition 1.4 (descent).** Let $X$ be geometrically normal and integral, and let $M,M'$ be representations over $k$ that are equivalent over $\bar k$. Then they are equivalent over $k$.

*Proof.* Put $\mathcal F=\mathcal F_M$, $\mathcal F'=\mathcal F_{M'}$. By flat base change $\operatorname{Hom}_X(\mathcal F,\mathcal F')\otimes_k\bar k=\operatorname{Hom}_{X_{\bar k}}(\mathcal F_{\bar k},\mathcal F'_{\bar k})$. By Proposition 1.1 (over $\bar k$) $\mathcal F_{\bar k}\cong\mathcal F'_{\bar k}\cong\mathcal O(D)$, and $\operatorname{End}(\mathcal O_{X_{\bar k}}(D))=H^0(\mathcal O_{X_{\bar k}})=\bar k$ because $X_{\bar k}$ is normal, integral and projective. So $\operatorname{Hom}_X(\mathcal F,\mathcal F')$ is one-dimensional over $k$, spanned by some $\varphi$; then $\varphi\otimes\bar k$ spans a line that contains an isomorphism, so $\varphi$ is an isomorphism, and Proposition 1.1 over $k$ concludes. ∎

Consequently, for geometrically normal integral $X$, the map $[M]\mapsto[D]$ is an injection $R_k(X)\hookrightarrow\mathrm{Cl}(X_{\bar k})$.

## 2. Admissibility is a nonempty open condition

We work over $\bar k$; all incidence schemes below are defined over $\mathbb Z$, so the resulting open set is defined over the prime field. Let $N_0=\dim\mathbb A=(r+1)n^2$.

**(C0)** is the non-vanishing of some coefficient of $F_A$, an open condition, satisfied e.g. by $A_0=I$.

**(C1).** Fix $c\ge2$ and let $I_c=\{(A,x):\operatorname{rk}M_A(x)\le n-c\}\subset\mathbb A\times\mathbb P^r$, a closed subscheme. For fixed $x\ne0$ the map $A\mapsto M_A(x)$ is a linear surjection $\mathbb A\to\mathrm{Mat}_n$, and $\{\operatorname{rk}\le n-c\}\subset\mathrm{Mat}_n$ is irreducible of codimension $c^2$; so each fibre of $I_c\to\mathbb P^r$ is irreducible of codimension $c^2$ in $\mathbb A$, and $\dim I_c=N_0+r-c^2$. Let $p:I_c\to\mathbb A$ be the projection, a proper morphism. By upper semicontinuity of fibre dimension for proper morphisms (EGA IV$_3$, 13.1.5) the set of $A$ with $\dim p^{-1}(A)\ge r-c^2+1$ (with "$\ge$ a non-positive number" meaning "non-empty") is closed. It is a proper subset: if $p$ is dominant, the general fibre has dimension at most $\dim I_c-N_0=r-c^2$, and if $p$ is not dominant the general fibre is empty. Only finitely many $c$ occur.

**(C2).** If $x\in X_A$ has $\operatorname{rk}M_A(x)=n-1$, then $\operatorname{adj}M_A(x)=\lambda\,yz^{\mathsf T}$ with $\lambda\ne0$, $M_A(x)y=0$, $z^{\mathsf T}M_A(x)=0$, so $\partial_mF_A(x)=\operatorname{tr}(\operatorname{adj}M_A(x)A_m)=\lambda\,z^{\mathsf T}A_my$. Hence every $A$ violating (C2) lies in the image of
$$J=\{(A,x,y,z):M_A(x)y=0,\ z^{\mathsf T}M_A(x)=0,\ z^{\mathsf T}A_my=0\ (0\le m\le r)\}\subset\mathbb A\times\mathbb P^r\times\mathbb P^{n-1}\times\mathbb P^{n-1}.$$
For fixed $(x,y,z)$ the conditions are linear in $A$. At $x=e_0$, $y=z=e_1$ they read $(A_0)_{i1}=0$ for all $i$, $(A_0)_{1j}=0$ for all $j$, $(A_m)_{11}=0$ for all $m$: these are $n+(n-1)+r$ distinct coordinates, so the fibre has codimension exactly $2n-1+r$. The group $GL_n\times GL_n\times GL_{r+1}$ acts on tuples by $A\mapsto (P\,A_\bullet\,Q)$ followed by a linear change of the variable $x$, and one checks directly that it maps the fibre over $(x,y,z)$ isomorphically onto the fibre over a transformed triple, acting transitively on triples; so all fibres have codimension $2n-1+r$ and
$$\dim J=N_0-(2n-1+r)+r+2(n-1)=N_0-1 .$$
The projection $J\to\mathbb A$ is proper, so its image is closed of dimension $\le N_0-1$.

**(C3).** Let $W_i\subset\mathbb A\times\mathbb P^r\times\mathbb P^{n-1}$ be the closed set of $(A,u)$ with $u\in Y_i(A)$ at which the differentials of $f_1,\dots,f_i$ (computed in an affine chart) are linearly dependent; its image $B_i\subset\mathbb A$ is closed. If $A\notin B_i$, then $Y_i$ is smooth of pure dimension $r+n-1-i$ at each of its points by the Jacobian criterion. Conversely we show that $\mathbb A\smallsetminus\bigcup_iB_i\ne\emptyset$ by choosing $f_1,f_2,\dots$ in turn. Note that $A\mapsto(f_1,\dots,f_n)$ identifies $\mathbb A$ with $H^0(\mathcal O(1,1))^n$, with each $f_l$ free. Suppose $f_1,\dots,f_{i-1}$ are chosen with $Y_1,\dots,Y_{i-1}$ smooth of the expected dimensions. Then $Y_{i-1}$ is connected by Lemma 3.4(b) below (which uses only that $Y_{i-1}$ is cut out by a regular sequence, true here because the codimension is right in the Cohen–Macaulay scheme $Y_0$), hence a smooth projective variety of dimension $\ge r\ge 1$. The forms $f_i\in H^0(\mathcal O(1,1))$ are exactly the hyperplanes of the Segre embedding, so by Bertini's theorem (Hartshorne, *Algebraic Geometry*, II.8.18, valid over any algebraically closed field) a general $f_i$ gives a smooth $Y_i$ of dimension one less; its Zariski tangent spaces then have the expected dimension, i.e. the differentials are independent. Hence $\bigcup_iB_i$ is a proper closed subset.

Thus the admissible tuples form a nonempty open $U$, as claimed in Theorem 1(i). If $k$ is infinite, $U(k)$ is dense. If $k=\mathbb F_q$, the complement $Z$ of $U$ is a proper closed subset of $\mathbb A_{\mathbb F_p}$; choosing a nonzero $g\in\mathbb F_p[\mathbb A]$ vanishing on $Z$, of degree $d_p$, the Schwartz–Zippel bound gives $|Z(\mathbb F_q)|\le d_pq^{N_0-1}$. ∎(Theorem 1(i))

## 3. Geometry of an admissible tuple

Fix an admissible $A$ and work over $\bar k$; $X=X_A$, $P:=\mathbb P^r\times\mathbb P^{n-1}$.

**Lemma 3.1 (Theorem 1(ii)).** $X$ is reduced, $\operatorname{Sing}X=\Sigma_2(A)$, $\dim\operatorname{Sing}X\le r-4$, and $X$ is normal and integral.

*Proof.* A point with $\operatorname{rk}M_A(x)\le n-2$ is singular, since all $(n-1)$-minors vanish there and hence so does the gradient. By (C2) no point of corank one is singular; so $\operatorname{Sing}X=\Sigma_2$, of dimension $\le r-4$ by (C1), i.e. of codimension $\ge3$ in $X$. In particular the singular locus is not all of $X$, so $F_A$ is squarefree and $X$ is reduced. A hypersurface is Cohen–Macaulay, hence $S_2$; it is regular in codimension one; so it is normal by Serre's criterion. Finally $H^0(\mathcal O_X)=\bar k$ from $0\to\mathcal O(-n)\to\mathcal O\to\mathcal O_X\to0$ and $H^1(\mathbb P^r,\mathcal O(-n))=0$, so $X$ is connected; a connected normal Noetherian scheme is integral. ∎

**Lemma 3.2 (Theorem 1(iii)).** $\widetilde X=Y_n$ is a smooth connected projective variety of dimension $r-1$; $\pi(\widetilde X)=X$; over $X^\circ=X\smallsetminus\Sigma_2$ the map $\pi$ is an isomorphism; and $E:=\pi^{-1}(\Sigma_2)$ has codimension $\ge2$ in $\widetilde X$.

*Proof.* Smoothness and dimension are (C3); connectedness is Lemma 3.4(b). The fibre of $\pi$ over $x$ is $\mathbb P(\ker M_A(x))\cong\mathbb P^{c-1}$ when $\operatorname{rk}M_A(x)=n-c$; it is nonempty exactly for $x\in X$. On $X^\circ$ the adjugate has rank one and its nonzero columns span $\ker M_A(x)$; locally $x\mapsto(x,[\operatorname{adj}M_A(x)e_j])$ is a morphism $s:X^\circ\to\pi^{-1}(X^\circ)$ with $\pi\circ s=\mathrm{id}$ and $s\circ\pi=\mathrm{id}$ on points; as both schemes are reduced, $s$ and $\pi$ are inverse isomorphisms. Finally $\dim\pi^{-1}(\Sigma_c\smallsetminus\Sigma_{c+1})\le (r-c^2)+(c-1)\le r-3$ for $c\ge2$, by (C1). ∎

**Lemma 3.3.** $\mathrm{Cl}(X)\cong\mathrm{Pic}(\widetilde X)$, the isomorphism being: restrict a divisor class to $X^\circ\cong\widetilde X\smallsetminus E$ and extend. If $\mathcal L$ is a line bundle on $\widetilde X$ with class $D$, then $\pi_*\mathcal L\cong\mathcal O_X(D)$.

*Proof.* $\mathrm{Cl}(X)=\mathrm{Cl}(X^\circ)=\mathrm{Pic}(X^\circ)=\mathrm{Pic}(\widetilde X\smallsetminus E)=\mathrm{Cl}(\widetilde X\smallsetminus E)=\mathrm{Cl}(\widetilde X)=\mathrm{Pic}(\widetilde X)$, using that removing closed subsets of codimension $\ge2$ does not change class groups and that $X^\circ$, $\widetilde X$ are smooth. For the second claim, let $j:X^\circ\to X$ and $\tilde j:\widetilde X\smallsetminus E\to\widetilde X$ be the inclusions. Since $\mathcal L$ is locally free on the normal $\widetilde X$ and $\operatorname{codim}E\ge2$, $\mathcal L=\tilde j_*\tilde j^*\mathcal L$; hence $\pi_*\mathcal L=\pi_*\tilde j_*\tilde j^*\mathcal L=j_*(\mathcal L|_{X^\circ})=j_*(\mathcal O_{X^\circ}(D))=\mathcal O_X(D)$. ∎

**Lemma 3.4 (Koszul vanishing).** Let $1\le i\le n$ and suppose $Y_i$ has codimension $i$ in $P$ (true for admissible $A$, and inductively in §2). Then:

(a) $H^j(Y_i,\mathcal O(-m,-m))=0$ for all $m\ge1$ and $j<\dim Y_i=r+n-1-i$;

(b) $H^0(Y_i,\mathcal O_{Y_i})=\bar k$; in particular $Y_i$ is connected.

*Proof.* As $P$ is Cohen–Macaulay and the codimension is $i$, $f_1,\dots,f_i$ form a regular sequence and the Koszul complex
$$0\to\mathcal O(-i,-i)^{\binom ii}\to\dots\to\mathcal O(-1,-1)^{\binom i1}\to\mathcal O_P\to\mathcal O_{Y_i}\to0$$
is exact. By Künneth and the cohomology of $\mathcal O(a)$ on projective space, $H^j(\mathbb P^a,\mathcal O(-s))=0$ unless $j=a$ (and $s\ge a+1$), so $H^j(P,\mathcal O(-s,-s))=0$ for all $s\ge1$ and all $j<\dim P=r+n-1$. We use the following elementary fact: *if $0\to E_i\to\dots\to E_0\to G\to0$ is exact and $H^j(E_s)=0$ for $1\le s\le i$ and $j<N$, then $H^j(E_0)\to H^j(G)$ is an isomorphism for $j<N-i$.* (Splitting into short exact sequences $0\to K_{s+1}\to E_s\to K_s\to0$ with $K_i=E_i$, descending induction gives $H^j(K_s)=0$ for $j<N-(i-s)$, and then $H^j(K_1)=H^{j+1}(K_1)=0$ for $j<N-i$.) Twisting the Koszul complex by $\mathcal O(-m,-m)$ and taking $N=r+n-1$ gives (a) for $m\ge1$ (here also $E_0=\mathcal O(-m,-m)$ has no cohomology below degree $N$) and, for $m=0$, $H^0(\mathcal O_{Y_i})=H^0(\mathcal O_P)=\bar k$ since $N-i\ge1$. ∎

**Proposition 3.5 (Theorem 1(iv)).** Restriction $\mathrm{Pic}(P)\to\mathrm{Pic}(\widetilde X)$ is an isomorphism; so $\mathrm{Pic}(\widetilde X)=\mathbb Zh\oplus\mathbb Z\eta$.

*Proof.* We use Grothendieck's Lefschetz theorem for Picard groups (SGA 2, Exposé XII, Corollaire 3.6; see also R. Hartshorne, *Ample Subvarieties of Algebraic Varieties*, LNM 156, Chapter IV, §3): *let $Z\subset\mathbb P^M$ be a projective variety over an algebraically closed field such that $\operatorname{depth}\mathcal O_{Z,z}\ge3$ at every closed point $z$ off a hyperplane section $Y=Z\cap H$, and suppose $H^1(Y,\mathcal O_Y(-m))=H^2(Y,\mathcal O_Y(-m))=0$ for all $m\ge1$; then $\mathrm{Pic}(Z)\to\mathrm{Pic}(Y)$ is an isomorphism.* (The depth condition gives $\mathrm{Pic}(Z)\cong\mathrm{Pic}(\widehat Z)$ for the formal completion along $Y$; the vanishing gives $\mathrm{Pic}(\widehat Z)\cong\mathrm{Pic}(Y)$, through the exact sequences $0\to\mathcal I^m/\mathcal I^{m+1}\to\mathcal O^\times_{Y_{m+1}}\to\mathcal O^\times_{Y_m}\to1$, $a\mapsto1+a$, which are valid in every characteristic.)

Apply this for $i=1,\dots,n$ to $Z=Y_{i-1}\subset\mathbb P^{(r+1)n-1}$ (Segre embedding) and $Y=Y_i=Y_{i-1}\cap\{f_i=0\}$; here $\mathcal O_Y(1)=\mathcal O(1,1)|_Y$. Since $Y_{i-1}$ is smooth of dimension $\ge r\ge4$, the depth condition holds. By Lemma 3.4(a), $H^1$ and $H^2$ of $\mathcal O_{Y_i}(-m,-m)$ vanish as soon as $\dim Y_i\ge3$; the smallest dimension is $\dim Y_n=r-1\ge3$, which is where $r\ge4$ is used. So $\mathrm{Pic}(P)=\mathrm{Pic}(Y_0)\cong\mathrm{Pic}(Y_1)\cong\dots\cong\mathrm{Pic}(Y_n)$, and $\mathrm{Pic}(\mathbb P^r\times\mathbb P^{n-1})=\mathbb Z^2$ since $n\ge2$. ∎

## 4. The intersection-number argument and the proof of Theorem 1(v)

Let $N=r-1=\dim X=\dim\widetilde X$. Every representation sheaf has Hilbert polynomial $n\binom{t+N}{N}$ (Proposition 1.2).

**Lemma 4.1 (intersection numbers).** On $\widetilde X$, $h^{N-j}\eta^{j}=\binom{n}{j+1}$ for $0\le j\le N$ (zero if $j+1>n$). In particular $h^N=n$, $h^{N-1}\eta=\binom n2$, $h^{N-2}\eta^2=\binom n3$.

*Proof.* $[\widetilde X]=(h+\eta)^n\cap[P]$ (complete intersection of $n$ divisors of class $h+\eta$), and on $P$ the only nonzero top monomial is $h^r\eta^{n-1}=1$. The coefficient of $h^{r}\eta^{n-1}$ in $h^{N-j}\eta^j(h+\eta)^n$ is the coefficient of $h^{j+1}\eta^{n-1-j}$ in $(h+\eta)^n$. ∎

**Lemma 4.2 (the two given representations).** $\mathcal F_{M_A}\cong\mathcal O_X((n-1)h-\eta)$ and $\mathcal F_{M_A^{\mathsf T}}\cong\mathcal O_X(\eta)$ under the identification of Lemma 3.3.

*Proof.* In Proposition 1.3, $\mathcal K\subset\mathcal O_X(-1)^n$ is the line bundle whose fibre at $x\in X^\circ$ is $\ker M_A(x)$, twisted by $\mathcal O(-1)$. Via the section $s$ of Lemma 3.2, the line $\ker M_A(x)\subset\bar k^n$ is the pull-back of the tautological line $\mathcal O_{\mathbb P^{n-1}}(-1)$; so $\mathcal K$ has class $-h-\eta$ and $\mathcal F_{M_A}|_{X^\circ}\cong\mathcal K(n)$ has class $(n-1)h-\eta$. Proposition 1.3 gives the transpose. ∎

**Proof of Theorem 1(v).** Let $M$ be any representation of $X$ over $k$ and $\mathcal F=\mathcal F_M$. Over $\bar k$, $\mathcal F_{\bar k}\cong\mathcal O_X(D)$ with $D=ah+b\eta$, $a,b\in\mathbb Z$ (Proposition 1.2, Lemma 3.3, Proposition 3.5); let $\mathcal L=\mathcal O_{\widetilde X}(D)$.

*Step 1 (comparison with $\widetilde X$).* By Lemma 3.3 and the projection formula, the Leray spectral sequence gives
$$\chi(\widetilde X,\mathcal L(th))=\chi(X,\mathcal O_X(D)(t))+\sum_{i\ge1}(-1)^i\chi(X,R^i\pi_*\mathcal L\otimes\mathcal O(t)).$$
Since $\pi$ is an isomorphism over $X^\circ$, the sheaves $R^i\pi_*\mathcal L$ ($i\ge1$) are supported on $\Sigma_2$, of dimension $\le N-3$; so the last sum is a polynomial in $t$ of degree $\le N-3$. Hence the coefficients of $t^N,t^{N-1},t^{N-2}$ in $\chi(\widetilde X,\mathcal L(th))$ and in $n\binom{t+N}N$ agree.

*Step 2 (Riemann–Roch).* By Hirzebruch–Riemann–Roch on the smooth projective $\widetilde X$ (valid over any algebraically closed field; Fulton, *Intersection Theory*, Cor. 15.2.1), $\chi(\widetilde X,\mathcal L(th))=\int e^{D+th}\operatorname{td}(\widetilde X)$. By adjunction $c_1(\widetilde X)=\kappa h$ with $\kappa=r+1-n$ (indeed $K_P=\mathcal O(-r-1,-n)$ and the normal bundle is $\mathcal O(1,1)^n$). Writing $\operatorname{td}=1+\tfrac{\kappa}{2}h+\operatorname{td}_2+\dots$, the coefficient of $t^{N-1}$ is
$$\frac{D\cdot h^{N-1}+\tfrac\kappa2h^N}{(N-1)!},$$
and the coefficient of $t^{N-2}$ is
$$\frac{1}{(N-2)!}\Bigl(\tfrac12D^2h^{N-2}+\tfrac\kappa2D\cdot h^{N-1}+h^{N-2}\operatorname{td}_2\Bigr).$$
Comparing with the representation $M_A^{\mathsf T}$, whose class is $\eta$ (Lemma 4.2) and whose Hilbert polynomial is the same, Step 1 gives
$$D\cdot h^{N-1}=\eta\cdot h^{N-1},\qquad D^2h^{N-2}=\eta^2h^{N-2}.$$
(Here $N-2=r-3\ge1$.)

*Step 3 (solving).* By Lemma 4.1 the first equation is $an+b\binom n2=\binom n2$, i.e. $a=(1-b)\mu$ with $\mu=\frac{n-1}2$. Then
$$D^2h^{N-2}=a^2n+2ab\tbinom n2+b^2\tbinom n3=n\mu^2(1-b)^2+2n\mu^2b(1-b)+b^2\,\tfrac{n\mu(2\mu-1)}{3}=n\mu^2(1-b^2)+b^2\,\tfrac{n\mu(2\mu-1)}3,$$
using $\binom n2=n\mu$ and $\binom n3=\frac{n\mu(2\mu-1)}3$. The second equation says this equals $\binom n3$, i.e.
$$(1-b^2)\,n\mu\Bigl(\mu-\tfrac{2\mu-1}3\Bigr)=(1-b^2)\,\frac{n\mu(\mu+1)}{3}=0 .$$
As $n\ge2$, $\mu>0$, so $b^2=1$: either $(a,b)=(0,1)$, $D=\eta$, or $(a,b)=(n-1,-1)$, $D=(n-1)h-\eta$.

*Step 4 (conclusion).* By Lemma 4.2 these are the classes of $M_A^{\mathsf T}$ and $M_A$. So $\mathcal F_{\bar k}\cong(\mathcal F_{M_A})_{\bar k}$ or $(\mathcal F_{M_A^{\mathsf T}})_{\bar k}$; by Proposition 1.1 over $\bar k$ and Proposition 1.4, $M$ is equivalent over $k$ to $M_A$ or to $M_A^{\mathsf T}$. These two are not equivalent even over $\bar k$: otherwise $\eta=(n-1)h-\eta$ in $\mathbb Zh\oplus\mathbb Z\eta$, which is absurd. ∎(Theorem 1)

## 5. Consequences

### 5.1 Tensors: hypersurface equivalence determines the orbit up to transposition

Call $T\in k^{n\times n\times n}$ admissible if its tuple of slices $(T_{\cdot\cdot 0},\dots,T_{\cdot\cdot n-1})$ is ($r=n-1$). Write $D_T=\det M_T$.

> **Corollary 5.1.** Let $n\ge5$, let $T,T'\in k^{n\times n\times n}$ with $T'$ admissible. The following are equivalent:
> 1. there are $C\in GL_n(k)$ and $c\in k^\times$ with $D_{T'}(x)=c\,D_T(C^{\mathsf T}x)$;
> 2. $T'\in GL_n(k)^3\cdot T$ or $T'\in GL_n(k)^3\cdot T^\tau$.

*Proof.* (2)⇒(1) by (0.1), which gives $D_{gT}(x)=\det g_1\det g_2\,D_T(g_3^{\mathsf T}x)$, and $D_{T^\tau}=D_T$. (1)⇒(2): $M(x):=M_T(C^{\mathsf T}x)$ is a representation of $X_{T'}$ over $k$. By Theorem 1 for $T'$, there are $P,Q\in GL_n(k)$ with $PM_T(C^{\mathsf T}x)Q=M_{T'}(x)$ or $=M_{T'}(x)^{\mathsf T}=M_{T'^\tau}(x)$. By (0.1) the first case says $T'=(P,Q^{\mathsf T},C)\cdot T$, and the second $T'^\tau=(P,Q^{\mathsf T},C)\cdot T$, i.e. $T'=(Q^{\mathsf T},P,C)\cdot T^\tau$. ∎

So for admissible tensors the projective equivalence class of the hypersurface $X_T\subset\mathbb P^{n-1}$, together with the scalar $c$, carries all the information about the $GL_n(k)^3$-orbit except possibly one binary ambiguity $T\leftrightarrow T^\tau$. This holds over every field, in particular over every finite field. Whether $T^\tau\notin GL_n(\bar k)^3\cdot T$ for generic $T$ is not decided here.

### 5.2 The degree of the determinantal map

Reichstein and Vistoli (*On the dimension of the locus of determinantal hypersurfaces*, Canad. Math. Bull. 60 (2017), arXiv:1602.08623) consider the map $\overline P$ sending an $r$-tuple $(A_1,\dots,A_r)$ of $n\times n$ matrices, up to simultaneous conjugation, to the hypersurface $\det(x_0I+x_1A_1+\dots+x_rA_r)=0$; they show (their Theorem 1.3, in characteristic $0$ or $>n$) that for $r\ge3$ it is generically finite and separable onto its image, and in Remark (4) ask whether $\deg\overline P=2$ for all $n\ge2$ and $r\ge4$.

> **Corollary 5.2.** Let $r\ge4$, $n\ge2$, $k$ algebraically closed. There is a dense constructible (hence containing a dense open) set of $r$-tuples $(A_1,\dots,A_r)$ for which the fibre of $\overline P$ through $(A_i)$ consists of exactly two points, the classes of $(A_i)$ and of $(A_i^{\mathsf T})$. Consequently $\deg\overline P=2$ whenever $\overline P$ is separable, in particular in characteristic $0$ or $>n$.

*Proof.* Let $X$ be the hypersurface of $B:=(I,A_1,\dots,A_r)$. A representation $M$ of $X$ has $\det M(e_0)\ne0$, so $M\sim x_0I+\sum x_iA_i'$; and $P(x_0I+\sum x_iA_i)Q=x_0I+\sum x_iA'_i$ forces $PQ=I$, i.e. $A'_i=PA_iP^{-1}$. Hence the fibre of $\overline P$ through $(A_i)$ is in bijection with $R_k(X)$, transposition corresponding to $(A_i)\mapsto(A_i^{\mathsf T})$. If $A\in U$ has $A_0$ invertible (a nonempty open condition, as $U$ and $\{A_0\in GL_n\}$ are dense open), then $(A_0^{-1}A_1,\dots,A_0^{-1}A_r)$ has the same hypersurface as $A$, so its fibre has exactly two points by Theorem 1. The set of $r$-tuples obtained this way is the image of a dense open set under the dominant morphism $A\mapsto(A_0^{-1}A_i)_{i\ge1}$, hence dense and constructible (Chevalley). A generically finite separable dominant morphism of varieties has degree equal to the number of points of a general fibre. ∎

**Remark 5.3 (Frobenius).** Let $n\ge3$. For $r+1=n^2$ every tuple forming a basis of $\mathrm{Mat}_n$ is admissible: the conditions are invariant under linear changes of $x$, all bases are related by such changes, and the bases form a dense open set of tuples, which meets $U$. Applied to the standard basis, Theorem 1 says that a linear map $L:\mathrm{Mat}_n\to\mathrm{Mat}_n$ with $\det L(Y)=c\det Y$ is $Y\mapsto PYQ$ or $Y\mapsto PY^{\mathsf T}Q$: this is Frobenius's classical theorem on determinant preservers, here recovered over every field for $n\ge3$.

**Remark 5.4 (where $r\ge4$ is used).** Only in Proposition 3.5, through $\dim\widetilde X=r-1\ge3$. For $r=3$ the variety $\widetilde X$ is a surface and its Picard group can be larger; e.g. for $r=n=3$ (cubic surfaces) there are $72$ classes, and for $r=3$, $n=4$ (quartic surfaces) see [SmallCases.md](SmallCases.md).
