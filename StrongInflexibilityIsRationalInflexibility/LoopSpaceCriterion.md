# Infinitesimal rigidity seen from the free loop space, and the converse to strong inflexibility

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For a simply connected space $Y$ with $H^*(Y;\mathbb Q)$ of finite type and $u\in H^m(Y;\mathbb Q)$: $u$ is infinitesimally rigid if and only if its circle transfer $\mathcal T(u)=\int_{S^1}\mathrm{ev}^*u\in H^{m-1}(LY;\mathbb Q)$ vanishes. | PROVED |
| 2 | Rigid = infinitesimally rigid. For $Y$ as in 1, six conditions are equivalent: $u$ infinitesimally rigid; $\mathcal T(u)=0$; $u$ rigid (finitely many pullbacks to every finite CW complex); every map $S^1\times K\to Y$ from a finite complex pulls $u$ back without a circle component; every map $S^1\times N^{m-1}\to Y$ from a closed oriented manifold has $\langle u,F_*[S^1\times N]\rangle=0$; finitely many pullbacks to every space with the paper's Betti hypothesis. | PROVED |
| 3 | $\mathcal T(u)$ has eigenvalue $k$ under every power map $\psi^k:LY\to LY$, $\gamma\mapsto\gamma(k\,\cdot)$, for any space $Y$. | PROVED |
| 4 | **Answer to Question 12.6.** For a simply connected closed $n$-manifold $T$ the following are equivalent: rationally inflexible; strongly inflexible; $D(S^1\times N,T)=\{0\}$ for every closed oriented $(n-1)$-manifold $N$; $T$ is not dominated by any flexible manifold. If they fail, there is a connected $N$ with $D(S^1\times N,T)\supseteq d_0\mathbb Z$ for some $d_0\ge1$. | PROVED |
| 5 | The 729-dimensional manifolds of Theorem 12.3 are inflexible but not strongly inflexible. They are dominated by the flexible manifolds $S^1\times N$, which answers Neofytidis's question for these targets. In the chain (rationally inflexible ⇒ strongly inflexible ⇒ inflexible), the first implication is an equivalence and the second is strict. | PROVED |
| 6 | Strong inflexibility of simply connected closed manifolds is a rational homotopy invariant, decided by linear algebra on the minimal model. The set of dimensions in which such manifolds exist is the set $\mathcal D$ of Corollary 6.7, and it is closed under addition. The smallest such dimension lies in $[8,36]$ (the paper had $[7,36]$). Any weight detecting $[\nu]$, even a non-negative one, rules out strong inflexibility. | PROVED |
| 7 | A formal simply connected space has no nonzero rigid class in positive degree. Examples: positively elliptic spaces, compact Kähler manifolds, simply connected manifolds of dimension $\le6$. Consequently every positive-degree rational class $u$ of a simply connected formal space is detected by a circle family: some map $S^1\times N\to Y$ has $\langle u,F_*[S^1\times N]\rangle\neq0$. In particular every simply connected closed formal manifold is dominated by some $S^1\times N$. | PROVED |
| 8 | Halperin's conjecture, in Meier's form, is equivalent to the vanishing of the Kähler differentials $\Omega_H$ of the cohomology algebra above the formal dimension. | PROVED (given Meier's theorem) |
| 9 | Rigid classes vanish on the rational Hurewicz image. In particular the lowest nonzero positive-degree cohomology group contains no nonzero rigid class. The subalgebra of rigid classes is an ideal only if it is everything. | PROVED |
| 10 | Without simple connectivity, the circle criterion does not imply rigidity. For the Heisenberg nilmanifold $Y^3$ the top class is neither rigid nor infinitesimally rigid, yet $\mathcal T(\omega_Y)=0$ in $H^2(LY;\mathbb Q)$, and every map $S^1\times N^2\to Y$ has degree $0$. The implications "infinitesimally rigid ⇒ rigid ⇒ $\mathcal T(u)=0$" hold for nilpotent spaces. | PROVED |
| 11 | Coefficients: infinitesimal rigidity does not depend on the field of characteristic zero. An integral class is rigid if and only if its rational image is. Over $\mathbb F_p$ every class is rigid. | PROVED (elementary) |

Throughout, "the paper" means *Simply connected strongly inflexible manifolds* (D. Ganz, December 2026; a short version is the repository note SimplyConnectedStronglyInflexibleManifolds). Its numbered results are quoted by number: Proposition 3.7 (the subalgebra of rigid classes), Proposition 3.8 (tangent family), Theorem 4.1 (finiteness), Remark 4.5, Definition 4.6 (rigid class), Theorem 4.7 (finitely many pullbacks), Theorem 5.1 (duality), Theorem 5.7 (Theorem A), Theorem 5.10 (derivation annihilation), Theorem 6.1, Lemma 6.2, Corollary 6.7, Theorem 11.10 (no rigid classes in degree $\le7$), Theorem 12.3 (the 729-manifold), and Questions 12.6 (converse), 12.7 (non-negative weights), 12.8 (dimension) and 12.11 (nilpotent).

---

## 0. Conventions and definitions

The paper's sign conventions are kept. $R=(\Lambda V,d)$ is a Sullivan algebra over $\mathbb Q$. $\Omega_R$ is the free left $R$-module on symbols $\dot v$, $v\in V$, with $|\dot v|=|v|$. The map $\partial:R\to\Omega_R$ is the degree-0 derivation with $\partial v=\dot v$. The differential is $d\dot v=\partial(dv)$ and $d(r\dot v)=(dr)\dot v+(-1)^{|r|}r\,d\dot v$ (the paper's Definition 3.1). A class $u=[z]\in H^m(R)$ is *infinitesimally rigid* if $[\partial z]=0$ in $H^m(\Omega_R)$ (Definition 3.6). For a space $T$, a class $u\in H^m(T;\mathbb Q)$ is *rigid* if, for every finite CW complex $X$, the set $\{f^*u\mid f:X\to T\}$ is finite (Definition 4.6). For closed oriented $n$-manifolds, $D(M,T)$ is the set of degrees of maps $M\to T$. $T$ is *inflexible* if $D(T,T)$ is finite, *flexible* otherwise, and *strongly inflexible* if $D(M,T)$ is finite for every $M$. $T$ is *dominated* by $M$ if some map $M\to T$ has nonzero degree.

**Free loop space and the circle transfer.** $LY=\mathrm{Map}(S^1,Y)$ has the compact-open topology, and $S^1=\mathbb R/\mathbb Z$. The evaluation map is $\mathrm{ev}:S^1\times LY\to Y$, $\mathrm{ev}(\theta,\gamma)=\gamma(\theta)$. Let $\varepsilon\in H^1(S^1;\mathbb Z)$ be the generator with $\langle\varepsilon,[S^1]\rangle=1$. With field coefficients the cross product gives an isomorphism $H^*(S^1)\otimes H^*(Z)\cong H^*(S^1\times Z)$ for every space $Z$, because $S^1$ is a finite complex (Künneth). For every space $Y$ and every $u\in H^m(Y;\mathbb Q)$ there are therefore unique classes $a\in H^m(LY;\mathbb Q)$ and $b\in H^{m-1}(LY;\mathbb Q)$ with
$$\mathrm{ev}^*u=1\times a+\varepsilon\times b .$$
Here $a=\mathrm{ev}_0^*u$, where $\mathrm{ev}_0(\gamma)=\gamma(0)$. We call
$$\mathcal T(u):=b\in H^{m-1}(LY;\mathbb Q)$$
the **circle transfer** of $u$. Up to a universal sign it is the slant product $\mathrm{ev}^*u/[S^1]$, the integral over the circle. It is natural: for $g:Y'\to Y$ one has $\mathcal T(g^*u)=(Lg)^*\mathcal T(u)$, because $\mathrm{ev}\circ(\mathrm{id}\times Lg)=g\circ\mathrm{ev}'$.

**Two elementary facts used repeatedly.**

(F1) *Adjunction.* $S^1$ is compact Hausdorff, so the maps $F:S^1\times K\to Y$ correspond bijectively to maps $h:K\to LY$, via $F=\mathrm{ev}\circ(\mathrm{id}\times h)$ and $h(x)=F(\cdot,x)$. Then
$$F^*u=1\times h^*a+\varepsilon\times h^*\mathcal T(u). \tag{0.1}$$

(F2) *Thom realisation.* For every space $Z$ and every $c\in H_j(Z;\mathbb Q)$ there are a closed oriented smooth $j$-manifold $N$, a map $h:N\to Z$ and a rational $\lambda\neq0$ with $h_*[N]=\lambda c$. This is Thom, *Quelques propriétés globales des variétés différentiables*, Théorème II.29, applied to a finite complex carrying an integral multiple of $c$; it is the form used in the paper's Lemma 6.2 (via Crowley–Löh, Theorem 3.1(1)). If $Z$ is path connected, $N$ may be taken connected. To see this, homotope $h$ so that it sends one base point of each component to a common point, and compose with the pinch map $N_1\#\cdots\#N_r\to N_1\vee\cdots\vee N_r$, which carries the fundamental class to $\sum[N_i]$.

---

## 1. The loop-space form of infinitesimal rigidity

**Input from the literature (model of the evaluation map).** Let $Y$ be a simply connected CW complex with $H^*(Y;\mathbb Q)$ of finite type, and let $(\Lambda V,d)$ be its minimal model. Let $B=\Lambda e$ with $|e|=1$ and $de=0$. Sending $e$ to a cocycle representing $\varepsilon$ gives a quasi-isomorphism $B\to A_{PL}(S^1)$ (note $e^2=0$). By Brown–Szczarba and Haefliger, in the form of Buijs–Murillo, *Basic constructions in rational homotopy theory of function spaces*, Ann. Inst. Fourier 56 (2006), Theorem 1.1 = Theorem 3.1, the following holds.

- The cdga $\mathcal L=(\Lambda(V\otimes B^\vee),D)$ is a model of $LY$. Its generators are $v\otimes 1^\vee$ (degree $|v|$) and $v\otimes e^\vee$ (degree $|v|-1\ge1$).
- The map $v\mapsto\sum_i\pm(v\otimes\beta_i)\otimes b_i$ is a model of the evaluation map, where $\{b_i\}=\{1,e\}$ and $\{\beta_i\}$ is the dual basis.

The equivalence used for the product is the product of the equivalences for the factors (Buijs–Murillo, proof of Theorem 3.1, diagram (4): $\langle C\otimes B\rangle=\langle C\rangle\times\langle B\rangle$). Their statement concerns $\mathrm{Map}(S^1_{\mathbb Q},Y_{\mathbb Q})\times S^1_{\mathbb Q}$. The maps $LY\to L(Y_{\mathbb Q})\simeq\mathrm{Map}(S^1_{\mathbb Q},Y_{\mathbb Q})$ induce isomorphisms in rational cohomology (Hilton–Mislin–Roitberg, *Localization of nilpotent groups and spaces*, Theorem II.3.11), compatibly with evaluation.

After the swap $\mathcal L\otimes B\cong B\otimes\mathcal L$, which corresponds to $S^1\times LY$, we obtain:

> (BM) There are an isomorphism $H(\mathcal L)\cong H^*(LY;\mathbb Q)$ and a cdga map $\varepsilon':\Lambda V\to\Lambda e\otimes\mathcal L$ such that, under Künneth, $H(\varepsilon')$ corresponds to $\mathrm{ev}^*$. Moreover $\mathcal L$ is free on $\iota(V)\oplus\mathbf s(V)$. Here $\iota$ and $\mathbf s$ are defined by $\varepsilon'(v)=\iota(v)+e\,\mathbf s(v)$ for $v\in V$, $\iota:V\to\mathcal L$ is injective, and $\mathbf s:V\to\mathcal L$ is injective with $|\mathbf s v|=|v|-1$. The two images are complementary: they are $\pm$ the generators $v\otimes1^\vee$ and $v\otimes e^\vee$.

No explicit formula for $D$ is used. Everything needed is derived from (BM) as follows.

**Lemma 1.1 (the derivation $\mathbf s$).** For $a\in\Lambda V$ write $\varepsilon'(a)=\iota(a)+e\,\mathbf s(a)$ with $\iota(a),\mathbf s(a)\in\mathcal L$, which is possible uniquely since $\Lambda e\otimes\mathcal L=\mathcal L\oplus e\mathcal L$. Then:

1. $\iota:\Lambda V\to\mathcal L$ is a cdga map.
2. $\mathbf s(ab)=\mathbf s(a)\iota(b)+(-1)^{|a|}\iota(a)\mathbf s(b)$.
3. $D\mathbf s=-\mathbf s d$.
4. $D(\iota v)=\iota(dv)$ and $D(\mathbf s v)=-\mathbf s(dv)$. Hence $D$ preserves the word length in the generators $\mathbf s(V)$. So $\mathcal L=\bigoplus_{p\ge0}\mathcal L_p$ as complexes, with $\mathcal L_p=\Lambda\iota V\otimes\Lambda^p\mathbf sV$, and $\mathbf s(\Lambda V)\subseteq\mathcal L_1$.

*Proof.* (1) $\iota$ is $\varepsilon'$ followed by the cdga map $e\mapsto0$.

(2) Since $e^2=0$ and $x\,e=(-1)^{|x|}e\,x$,
$$(\iota a+e\,\mathbf sa)(\iota b+e\,\mathbf sb)=\iota a\,\iota b+e\bigl(\mathbf sa\,\iota b+(-1)^{|a|}\iota a\,\mathbf sb\bigr),$$
and $\varepsilon'$ is multiplicative.

(3) The differential of $\Lambda e\otimes\mathcal L$ satisfies $D(e\,x)=-e\,Dx$. Hence
$$D\varepsilon'(a)=\iota(da)-e\,D\mathbf s(a),$$
while $\varepsilon'(da)=\iota(da)+e\,\mathbf s(da)$.

(4) This follows from (1) and (3). $D(\iota v)\in\Lambda\iota V$ has length $0$. $D(\mathbf sv)=-\mathbf s(dv)$ has length $1$ by (2), since $dv\in\Lambda V$ and $\mathbf s$ lowers the length in $\iota V$ by one while creating one factor from $\mathbf s V$. ∎

**Proposition 1.2 (Kähler differentials are the weight-one part).** Define $\sigma:\Omega_R\to\mathcal L_1$ by
$$\sigma(r\,\dot v)=(-1)^{|r|}\,\iota(r)\,\mathbf s(v),\qquad r\in\Lambda V,\ v\in V .$$
Then:

1. $\sigma$ is a linear bijection of degree $-1$.
2. $\sigma\circ\partial=\mathbf s$ on $\Lambda V$.
3. $\sigma\circ d=-D\circ\sigma$.

Consequently $\sigma$ induces isomorphisms $H^m(\Omega_R)\cong H^{m-1}(\mathcal L_1)$, and $[\mathbf s z]=\pm\sigma_*[\partial z]$ for every cocycle $z$.

*Proof.* (1) $\Omega_R$ is free over $\Lambda V$ on the $\dot v$, $\mathcal L_1$ is free over $\Lambda\iota V$ on the $\mathbf s v$, and $\iota:\Lambda V\to\Lambda\iota V$ is an isomorphism.

Two sign rules are used below. First, $\sigma(r\omega)=(-1)^{|r|}\iota(r)\sigma(\omega)$, directly from the definition. Second, using the right action $\omega b=(-1)^{|\omega||b|}b\omega$,
$$\sigma(\omega b)=(-1)^{|\omega||b|+|b|}\iota(b)\sigma(\omega)=\sigma(\omega)\iota(b),$$
because $|\sigma\omega|=|\omega|-1$.

(2) By the rules above,
$$\sigma\partial(ab)=\sigma\bigl((\partial a)b+a\,\partial b\bigr)=\sigma(\partial a)\iota(b)+(-1)^{|a|}\iota(a)\sigma(\partial b).$$
This is the same Leibniz rule as Lemma 1.1(2). Two maps $\Lambda V\to\mathcal L_1$ with this Leibniz rule that agree on $V$ agree everywhere, by induction on word length. Both vanish on $1$, and $\sigma\partial v=\sigma(\dot v)=\mathbf s v$.

(3) On one side,
$$\sigma d(r\dot v)=\sigma\bigl((dr)\dot v+(-1)^{|r|}r\,\partial(dv)\bigr)=(-1)^{|r|+1}\iota(dr)\mathbf sv+\iota(r)\,\sigma\partial(dv)=-(-1)^{|r|}\iota(dr)\mathbf sv+\iota(r)\mathbf s(dv).$$
On the other, by Lemma 1.1(4),
$$D\sigma(r\dot v)=(-1)^{|r|}\bigl(\iota(dr)\mathbf sv+(-1)^{|r|}\iota(r)D\mathbf sv\bigr)=(-1)^{|r|}\iota(dr)\mathbf sv-\iota(r)\mathbf s(dv).$$
So $\sigma d=-D\sigma$. ∎

**Theorem 1 (loop-space criterion).** Let $Y$ be a simply connected space with $H^*(Y;\mathbb Q)$ of finite type, $R$ its minimal model, and $u\in H^m(Y;\mathbb Q)$. Then $u$ is infinitesimally rigid in $R$ if and only if $\mathcal T(u)=0$ in $H^{m-1}(LY;\mathbb Q)$. More precisely, under $H(\mathcal L)\cong H^*(LY;\mathbb Q)$,
$$\mathcal T(u)=[\mathbf s z]=\pm\,\sigma_*[\partial z],$$
for any cocycle $z$ representing $u$.

*Proof.* Replace $Y$ by a CW approximation; $LY$ changes by a weak equivalence. By (BM), $\mathrm{ev}^*u$ corresponds to $[\varepsilon'(z)]=[\iota z]+e[\mathbf sz]$ in $H(\Lambda e\otimes\mathcal L)=H(\mathcal L)\oplus e\,H(\mathcal L)$. Here $\iota z$ and $\mathbf s z$ are cocycles by Lemma 1.1(1),(3). Comparing with the definition of $\mathcal T$ gives $\mathcal T(u)=[\mathbf sz]$.

Since $\mathcal L_1$ is a direct summand subcomplex of $\mathcal L$, $[\mathbf sz]=0$ in $H(\mathcal L)$ if and only if it is $0$ in $H(\mathcal L_1)$. By Proposition 1.2 this holds if and only if $[\partial z]=0$ in $H(\Omega_R)$. ∎

*Remark (what is classical).* The model of $LY$, the derivation $\mathbf s$ and the splitting by word length go back to Vigué-Poirrier–Sullivan (J. Differential Geom. 11, 1976). That $\mathbf s$ models the circle action is Vigué-Poirrier–Burghelea (J. Differential Geom. 22, 1985). The paper itself notes the identification of $\Omega_R$ with the linear part (Remark 3.3 there). What is new here is the use of this identification: it converts the algebraic condition into a statement about maps of spaces, which then yields Theorems 2 and 4.

**Examples.**

- $S^n$, $n$ odd. $R=\Lambda x$ and $\partial x=\dot x$, which is not exact. Indeed $\mathcal T(\omega)=[\mathbf sx]\neq0$.
- $S^n$, $n$ even. $R=\Lambda(x,y)$ with $dy=x^2$, and $\omega=x$. In $\mathcal L_1$ the element $\mathbf sx$ has degree $n-1$, and $\mathcal L_1^{n-2}=0$, so it is not exact.
- $\mathbb{CP}^k$. $R=\Lambda(x,y)$, $|x|=2$, $dy=x^{k+1}$, $\omega=x^k$, and $\partial\omega=kx^{k-1}\dot x$. The space $\Omega_R^{2k-1}$ is spanned by elements $r\dot x$ with $|r|=2k-3$ odd and $r\dot y$ with $|\dot y|=2k+1$, so it is zero. Hence $\partial\omega$ is not exact and $\mathcal T(\omega)\neq0$.

In all three cases the condition fails, as it must, since these manifolds are flexible.

- **$R_{36}$ and the Arkowitz–Lupton and Crowley–Löh algebras.** Their fundamental classes are infinitesimally rigid (the paper, Theorem 7.10 and Section 7). So $\mathcal T(\omega_T)=0$ in $H^{n-1}(LT;\mathbb Q)$ for every manifold with these models. By Theorem 2 below, every map $S^1\times N\to T$ has degree $0$.

---

## 2. Rigid equals infinitesimally rigid

**Theorem 2.** Let $Y$ be a simply connected space with $H^*(Y;\mathbb Q)$ of finite type and minimal model $R=(\Lambda V,d)$. Let $u\in H^m(Y;\mathbb Q)$ with $m\ge1$. The following are equivalent.

- (i) $u$ is infinitesimally rigid.
- (ii) $\mathcal T(u)=0$ in $H^{m-1}(LY;\mathbb Q)$.
- (iii) For every space $X$ with $\dim H^k(X;\mathbb Q)<\infty$ for all $k\le m$ with $V^k\neq0$, the set $\{f^*u\mid f:X\to Y\}$ is finite.
- (iv) $u$ is rigid.
- (v) For every finite CW complex $K$ and every map $F:S^1\times K\to Y$, $F^*u\in 1\times H^m(K;\mathbb Q)$.
- (vi) For every closed oriented $(m-1)$-manifold $N$ and every map $F:S^1\times N\to Y$, $\langle u,F_*[S^1\times N]\rangle=0$.

If these fail, there are a connected closed oriented $(m-1)$-manifold $N$ and a map $F:S^1\times N\to Y$ such that $\langle u,F_*[S^1\times N]\rangle\neq0$. The maps $F_t=F\circ(\mu_t\times\mathrm{id})$, where $\mu_t(\theta)=t\theta$ for $t\in\mathbb Z$, then satisfy
$$\langle u,(F_t)_*[S^1\times N]\rangle=t\,\langle u,F_*[S^1\times N]\rangle .$$

*Proof.*

(i)⇔(ii) is Theorem 1.

(i)⇒(iii) is the paper's Theorem 4.7.

(iii)⇒(iv): finite CW complexes satisfy the hypothesis.

(iv)⇒(ii). Suppose $b=\mathcal T(u)\neq0$. By (F2) there are a connected closed oriented $N^{m-1}$ and $h:N\to LY$ with $h^*b\neq0$: pair $b$ with a class $c$ such that $\langle b,c\rangle\ne0$, and realise $\lambda c$. Put $F_t=\mathrm{ev}\circ(\mu_t\times h)$. Then $(\mu_t\times\mathrm{id})^*(\varepsilon\times\beta)=t\,\varepsilon\times\beta$, so by (0.1)
$$F_t^*u=1\times h^*a+t\,\varepsilon\times h^*b .$$
These classes are pairwise distinct for $t\in\mathbb Z$, and $S^1\times N$ is a finite CW complex. So $u$ is not rigid.

(ii)⇒(v) is (F1) and (0.1).

(v)⇒(vi). A closed manifold is a finite CW complex up to homotopy, and $\langle 1\times\alpha,[S^1]\times[N]\rangle=0$ because $\langle1,[S^1]\rangle=0$ for degree reasons.

(vi)⇒(ii). Suppose $b\neq0$, and take $N,h$ as in (iv)⇒(ii). For $F=\mathrm{ev}\circ(\mathrm{id}\times h)$,
$$\langle u,F_*[S^1\times N]\rangle=\langle 1\times h^*a+\varepsilon\times h^*b,[S^1]\times[N]\rangle=\pm\langle h^*b,[N]\rangle=\pm\lambda\langle b,c\rangle\neq0 .$$
The last assertion of the theorem is the same computation with $F_t$. ∎

So Remark 4.5(3) of the paper, which is an algebraic converse using the cdga $R\ltimes\Omega_R$ (not a space), becomes a converse for spaces. The family $\theta\mapsto\gamma(t\theta)$ realises the paper's tangent family (Proposition 3.8) topologically: modulo the ideal $\bigoplus_{p\ge2}\mathcal L_p$, the model $v\mapsto\iota v+t\,e\,\mathbf sv$ of $F_t$ is the map $\tau_t$ of Proposition 3.8, transported by $\sigma$.

**Proposition 3 (power maps).** Let $Y$ be any space, $u\in H^m(Y;\mathbb Q)$, and $k\in\mathbb Z$. Let $\psi^k:LY\to LY$, $\psi^k(\gamma)(\theta)=\gamma(k\theta)$. Then
$$(\psi^k)^*\mathcal T(u)=k\,\mathcal T(u)\qquad\text{and}\qquad(\psi^k)^*\mathrm{ev}_0^*u=\mathrm{ev}_0^*u .$$

*Proof.* $\mathrm{ev}\circ(\mathrm{id}\times\psi^k)=\mathrm{ev}\circ(\mu_k\times\mathrm{id})$. Apply both sides to $u$:
$$1\times\psi^{k*}a+\varepsilon\times\psi^{k*}b=1\times a+k\,\varepsilon\times b .$$
Compare components using Künneth. ∎

Thus $\mathcal T(u)$ always lies in the eigenvalue-$k$ part of every power operation. This is the topological counterpart of the word-length-one ("Hodge weight one") summand $\mathcal L_1$, and it holds with no hypothesis on $Y$.

---

## 3. The converse question for manifolds

**Theorem 4 (answer to Question 12.6).** Let $T$ be a simply connected closed oriented $n$-manifold, $n\ge2$, with minimal model $R$ and fundamental class $\omega_T$. The following are equivalent.

- (a) $R$ is rationally inflexible.
- (b) $T$ is strongly inflexible.
- (c) $D(S^1\times N,T)=\{0\}$ for every closed oriented $(n-1)$-manifold $N$.
- (d) $D(S^1\times N,T)$ is finite for every closed oriented $(n-1)$-manifold $N$.
- (e) $T$ is not dominated by any flexible closed oriented $n$-manifold.

If they fail, there are a connected $N^{n-1}$ and an integer $d_0\ge1$ with $D(S^1\times N,T)\supseteq d_0\mathbb Z$.

*Proof.*

(a)⇒(b) is the paper's Theorem 6.1.

(b)⇒(d) is trivial.

(d)⇒(c): $D(S^1\times N,T)$ is stable under multiplication by every $t\in\mathbb Z$, by precomposition with $\mu_t\times\mathrm{id}$, which has degree $t$. A finite subset of $\mathbb Z$ stable under multiplication by $2$ is $\{0\}$.

(c)⇒(a). Suppose $R$ is not rationally inflexible. By Theorem 5.7 of the paper, (a)⇔(d) there, $\omega_T$ is not infinitesimally rigid. Theorem 2 then gives a connected $N$ and maps $F_t$ with $\deg F_t=t\deg F_1$, where $d_0=|\deg F_1|\neq0$. This also proves the final assertion.

(b)⇒(e). If $g:M\to T$ has degree $e\neq0$ and $\varphi:M\to M$ has degree $k\notin\{0,\pm1\}$, then the maps $g\circ\varphi^j$ have the infinitely many degrees $ek^j$. (This is the remark at the end of the paper's Section 12.)

(e)⇒(c). If $F:S^1\times N\to T$ has nonzero degree, then $T$ is dominated by $S^1\times N$, which is flexible because $\mu_2\times\mathrm{id}$ has degree $2$. ∎

**Corollary 5 (the 729-manifolds).** Let $T_{729}$ be any simply connected closed manifold with the minimal model $\mathcal N$ of Theorem 12.3. Then:

- $T_{729}$ is inflexible (Theorem 12.3(4)) but not strongly inflexible.
- There are a connected closed oriented $728$-manifold $N$ and $d_0\ge1$ with $D(S^1\times N,T_{729})\supseteq d_0\mathbb Z$.
- $T_{729}$ is an inflexible manifold dominated by a flexible manifold. This answers Neofytidis's question, as recorded at the end of Section 12 of the paper, for these targets.
- In the chain "rationally inflexible ⇒ strongly inflexible ⇒ inflexible" for simply connected closed manifolds, the first implication is an equivalence (Theorem 4) and the second is strict (this corollary).

*Proof.* By Theorem 12.3(2), $\mathcal N$ is not rationally inflexible. Apply Theorem 4. ∎

**Corollary 6.**

1. Strong inflexibility of a simply connected closed manifold depends only on its rational homotopy type. It is decided by finite linear algebra over $\mathbb Q$ in the truncated model $R(n)$, namely whether $\partial\nu\in d\,\Omega^{n-1}$ (the paper, Lemma 3.9).
2. The set of dimensions of simply connected closed strongly inflexible manifolds equals the set $\mathcal D$ of Corollary 6.7. It is closed under addition.
3. No simply connected closed manifold of dimension $\le7$ is strongly inflexible. In Question 12.8 the bound "between 7 and 36" improves to "between 8 and 36". The remaining part of Question 12.8 (which $n\in[37,105]$ occur) is now purely a question about rationally inflexible models and their realisation.
4. If the minimal model of $T$ has a weight in which $[\nu]$ has nonzero weight (non-negative or not), then $T$ is not strongly inflexible. In the setting of Question 12.7, this gives a partial answer: such $T$ are dominated by flexible manifolds $S^1\times N$. Whether $T$ itself is flexible remains open.

*Proof.* (1) is Theorem 4 together with Theorem 5.7 of the paper, which shows that (a) depends only on $R$. (2) follows from (1) and Corollary 6.7. (3) is Theorem 11.10 (no rigid class in degree $\le7$), Theorem 5.7 and Theorem 4. (4) holds because such a weight makes $R$ not rationally inflexible, by Theorem 5.7 (a)⇔(b). ∎

*Relation to domination by products.* Kotschick–Löh (*Fundamental classes not representable by products*, arXiv 0806.4540, Section 7) suggest that all manifolds with finite fundamental group might be dominated by products. Theorem 4 shows the following:

- Every simply connected closed manifold whose model is not rationally inflexible is dominated by a product $S^1\times N$.
- A rationally inflexible one is dominated by no product $P\times Q$ with a flexible factor. For instance $P$ a sphere, a torus, or any manifold with a self-map of degree $\ne0,\pm1$ makes $P\times Q$ flexible.
- Whether rationally inflexible manifolds are dominated by products of two inflexible manifolds is left open (Open question 3).

---

## 4. Structure of the rigid classes

Write $\mathrm{Rig}(Y)\subseteq H^*(Y;\mathbb Q)$ for the rigid classes. For $Y$ simply connected of finite type, by Theorem 2 these are the infinitesimally rigid classes, a graded subalgebra containing $H^0$ (Proposition 3.7 of the paper).

**Proposition 7 (formal spaces).** Let $Y$ be simply connected and formal, with $H^*(Y;\mathbb Q)$ of finite type. Then $\mathrm{Rig}(Y)=H^0(Y;\mathbb Q)$. Consequently:

- for every $u\neq0$ of degree $m\ge1$ there is a map $F:S^1\times N^{m-1}\to Y$ with $\langle u,F_*[S^1\times N]\rangle\neq0$;
- every simply connected closed formal manifold is dominated by some $S^1\times N$.

This applies in particular to positively elliptic spaces (formal by Halperin, *Finiteness in the minimal models of Sullivan*, Trans. AMS 230, 1977), to compact Kähler manifolds (Deligne–Griffiths–Morgan–Sullivan), and to simply connected closed manifolds of dimension $\le6$ (Miller).

*Proof.* Formality and Theorem 2.6(3) of the paper (lifting) give a quasi-isomorphism $\psi:R\to(H,0)$, $H=H^*(Y;\mathbb Q)$. On $H$ the map $\theta(h)=|h|\,h$ is a degree-0 derivation commuting with $d=0$. Let $u=[z]$ be infinitesimally rigid, with certificate $P$. Theorem 5.10 (derivation annihilation) with $f=\psi$ and $B=H$ gives
$$m\,\psi(z)=\theta(\psi(z))=d\,L(P)=0 .$$
Since $H(\psi)$ is an isomorphism and $\psi(z)=H(\psi)(u)$, we get $u=0$ when $m\ge1$. The remaining statements follow from Theorem 2(vi) and the definition of domination, applied with $m=n$. ∎

In particular, positively elliptic spaces have no rigid classes in positive degree. For dimension 4, the domination statement is consistent with Neofytidis's explicit dominations of simply connected 4- and 5-manifolds by $S^1\times\#(S^2\times S^1)$ (arXiv 1210.1555).

**Proposition 8 (Halperin's conjecture in terms of Kähler differentials).** Let $H$ be a graded-commutative Poincaré duality algebra over $\mathbb Q$ of formal dimension $n$. Let $\Omega_H$ be its graded module of Kähler differentials (zero differential) and $\mathrm{Der}^p(H)$ its derivations of degree $p$. Then
$$\mathrm{Der}^p(H)\cong\mathrm{Hom}_{\mathbb Q}(\Omega_H^{\,n-p},\mathbb Q)\quad\text{for all }p .$$
Hence $H$ has no nonzero derivation of negative degree if and only if $\Omega_H^{\,j}=0$ for all $j>n$.

By Meier's theorem (W. Meier, *Rational universal fibrations and flag manifolds*, Math. Ann. 258, 1982), Halperin's conjecture for a positively elliptic space $F$ is the statement that $\mathrm{Der}^{<0}(H^*(F;\mathbb Q))=0$. It therefore says: **the Kähler differentials of $H^*(F;\mathbb Q)$ vanish above the formal dimension.**

For $H=\mathbb Q[x_1,\dots,x_r]/(f_1,\dots,f_r)$ (regular sequence), $\Omega_H=\bigoplus_iH\,dx_i\big/\sum_jH\,df_j$. So Halperin's conjecture says that the Jacobian map
$$\bigoplus_jH^{\,k-|f_j|}\to\bigoplus_iH^{\,k-|x_i|},\qquad (h_j)\mapsto\Bigl(\sum_j h_j\,\partial f_j/\partial x_i\Bigr)_i,$$
is onto for every $k>n$.

*Proof.* By the universal property, $\mathrm{Der}^p(H)=\mathrm{Hom}_H^p(\Omega_H,H)$. Poincaré duality gives an isomorphism of $H$-modules $H\cong H^\sharp$, where $(H^\sharp)^k=\mathrm{Hom}_{\mathbb Q}(H^{n-k},\mathbb Q)$ and $h\mapsto(a\mapsto\epsilon(ha))$; this is the module $R^\sharp$ in the proof of Theorem 5.1, with zero differential. Evaluation at $1$ gives $\mathrm{Hom}_H^p(M,H^\sharp)\cong\mathrm{Hom}_{\mathbb Q}(M^{n-p},\mathbb Q)$, with inverse $\lambda\mapsto(\omega\mapsto(a\mapsto\pm\lambda(a\omega)))$, as in that proof. For $H$ a quotient of a polynomial ring, $\Omega_H$ is the quotient of the free module on the $dx_i$ by the $df_j$ and by $H$-multiples of the relations, which are already zero in $H$. ∎

This is the cohomology-algebra counterpart of the paper's Theorem 5.1, which is the same statement for the minimal model with its differential. I have found no explicit statement of Proposition 8 in the literature, but it is a short consequence of Gorenstein duality and may be folklore. I claim no progress on Halperin's conjecture itself. The repository note WeightedDegreesAndDecision/OptimalGeneralizedHalperin proves vanishing of negative-weight derivations for weighted Artinian complete intersections under a degree threshold. In the present language, that is a vanishing theorem for $\Omega_H$ above the socle degree, in the weight grading.

**Proposition 9 (spherical classes; ideals).** Let $Y$ be simply connected of finite type and $u\in H^m(Y;\mathbb Q)$, $m\ge1$.

1. If $\langle u,h(\alpha)\rangle\neq0$ for some $\alpha\in\pi_m(Y)$, where $h$ is the Hurewicz map, then $u$ is not rigid.
2. Algebraically: if a cocycle $z$ representing $u$ in the minimal model has nonzero linear part, then $u$ is not infinitesimally rigid.
3. If $m$ is the least positive degree with $H^m(Y;\mathbb Q)\neq0$, then $\mathrm{Rig}(Y)\cap H^m=0$.
4. $\mathrm{Rig}(Y)$ is an ideal of $H^*(Y;\mathbb Q)$ only if it equals $H^*(Y;\mathbb Q)$. When $H^+(Y;\mathbb Q)\ne0$, this never happens, by 3.

*Proof.* (1) The maps $\alpha\circ g_t$, with $g_t:S^m\to S^m$ of degree $t$, give the distinct pullbacks $t\,\alpha^*u$.

(2) The projection $q:\Omega_R\to\Omega_R/R^+\Omega_R\cong\dot V$ kills $d\Omega_R$. Indeed $d(r\dot v)=(dr)\dot v\pm r\,\partial(dv)$, where $dr\in R^+$ and $\partial(dv)\in R^+\Omega_R$ since $dv$ is decomposable. Moreover $q(\partial z)$ is the linear part of $z$, read in $\dot V$.

(3) The least positive degree of $V$ equals $m$, and $H^m=Z^m=V^m$, where every class has nonzero linear part. Apply (2).

(4) $1\in\mathrm{Rig}(Y)$. ∎

---

## 5. Without simple connectivity, and other coefficients

**Theorem 10.** Let $G$ be the real Heisenberg group of upper unitriangular $3\times3$ matrices, $\Gamma$ its integer lattice, and $Y=\Gamma\backslash G$. Then:

1. $\omega_Y$ is neither rigid nor infinitesimally rigid in the minimal model $\Lambda(x,y,z)$, $dz=xy$, all generators of degree $1$.
2. Every map $F:S^1\times N\to Y$ from a closed oriented surface has degree $0$.
3. $\mathcal T(\omega_Y)=0$ in $H^2(LY;\mathbb Q)$.

So for nilpotent spaces "$\mathcal T(u)=0$ ⇒ $u$ rigid" fails, and with it the equivalence (ii)⇔(iv) of Theorem 2. What survives for nilpotent spaces of finite type is:

- rigid ⇒ $\mathcal T(u)=0$, for every space: the proof of (iv)⇒(ii) uses no hypothesis on $Y$;
- infinitesimally rigid ⇒ rigid. This is the paper's Theorem 4.7, whose proof applies verbatim. Theorem 4.1 is stated for arbitrary finitely generated Sullivan algebras, and the truncation $\Lambda(V^{\le m})$ is a finitely generated sub-cdga with Lemma 3.9 still valid, because every generator has degree $\ge1$. The paper notes the same in Question 12.11.

*Proof.*

(1) Write elements of $\Gamma$ as $(a,b,c)$ with product $(a,b,c)(a',b',c')=(a+a',b+b',c+c'+ab')$. For $t\in\mathbb Z$ the map $(a,b,c)\mapsto(ta,tb,t^2c)$ is an automorphism of $G$ preserving $\Gamma$, and it induces a self-map of $Y$ of degree $t^4$. So $\omega_Y$ is not rigid. Algebraically, the derivation $\theta=(x,y,z)\mapsto(x,y,2z)$ commutes with $d$ and $\theta(xyz)=4xyz$. If $[xyz]$ had a certificate, Theorem 5.10 (valid for arbitrary Sullivan algebras) with $f=\mathrm{id}$ would give $4[xyz]=0$.

(2) It suffices to treat connected $N$. $Y$ is aspherical, so maps from a CW complex into $Y$ are classified up to homotopy by homomorphisms of fundamental groups up to conjugacy. If the image $F_*\pi_1(S^1\times N)$ has infinite index, $F$ lifts to a non-compact cover, whose $H_3$ vanishes, so $\deg F=0$. This covers $N=S^2$, since $\Gamma$ is not virtually cyclic.

Otherwise $N$ has genus $\ge1$ and $\pi_1(S^1\times N)=\mathbb Z\times\pi_1N$. The element $g=F_*(1,1)$ commutes with the finite-index subgroup $\Gamma'=F_*\pi_1(S^1\times N)$. In a torsion-free nilpotent group roots are unique (Malcev), so for every $\gamma\in\Gamma$ with $\gamma^k\in\Gamma'$, $(g\gamma g^{-1})^k=\gamma^k$ forces $g\gamma g^{-1}=\gamma$. Hence $g$ is central: $g=c^j$, where $c=(0,0,1)$ generates $Z(\Gamma)$.

If $j=0$, then $F_*$ factors through $\pi_1N$, so $F\simeq F'\circ\mathrm{pr}_N$ and $\deg F=0$.

If $j\neq0$, let $Z_0$ be the central Lie algebra element with $\exp Z_0=c$, and define $\mu_j:S^1\times Y\to Y$ by $\mu_j(\theta,\Gamma p)=\Gamma\,p\exp(\theta jZ_0)$. This is well defined because $\exp(jZ_0)=c^j$ is central in $G$. Let $h:N\to Y$ realise $F_*|_{\pi_1N}$. Then $\mu_j\circ(\mathrm{id}\times h)$ and $F$ induce the same homomorphism $(t,\alpha)\mapsto c^{jt}F_*(\alpha)$, so they are homotopic.

Now compute in left-invariant forms $\xi,\eta,\zeta$ dual to the standard basis. One has $d\zeta=\pm\xi\wedge\eta$. Because $Z_0$ is central, right translation by $\exp(\theta jZ_0)$ preserves left-invariant forms, and $\mu_j^*\alpha=\alpha+j\,\alpha(Z_0)\,d\theta$ for left-invariant 1-forms $\alpha$. Hence
$$\mu_j^*(\xi\wedge\eta\wedge\zeta)=\xi\wedge\eta\wedge\zeta+j\,\zeta(Z_0)\,\xi\wedge\eta\wedge d\theta,$$
and $\xi\wedge\eta\wedge d\theta=\pm d(\zeta\wedge d\theta)$ is exact. The invariant volume form represents a nonzero multiple of $\omega_Y$ (Nomizu). So $\mu_j^*\omega_Y=1\times\omega_Y$, and
$$F^*\omega_Y=1\times h^*\omega_Y=0,$$
since $H^3(N)=0$. So $\deg F=0$.

(3) Every class in $H_2(LY;\mathbb Z)$ is the image of the fundamental class of a closed oriented surface, because $\Omega^{SO}_q=0$ for $q=1,2,3$. If $\mathcal T(\omega_Y)\neq0$, the computation in the proof of Theorem 2, (vi)⇒(ii), produces a map $S^1\times N\to Y$ of nonzero degree, contradicting (2). ∎

*Remark.* (2) is contained in the classification of 3-manifolds dominated by products (Kotschick–Neofytidis, *On three-manifolds dominated by circle bundles*, arXiv 1202.6302). The proof above is self-contained. The reason the criterion fails: for nilpotent $Y$, the generators $\mathbf s(V^1)$ have degree $0$, and the component of constant loops sees only $\mathbf s(V^{\ge2})$. The rest of $\Omega_R$ (here $\dot x,\dot y,\dot z$) is invisible to circle families. The rational inflexibility of the Heisenberg model fails through self-maps, not through circle families.

**Proposition 11 (coefficients).**

1. For any field $k\supseteq\mathbb Q$, $H(\Omega_R\otimes k)=H(\Omega_R)\otimes k$. So $u$ is infinitesimally rigid over $\mathbb Q$ if and only if $u\otimes1$ is over $k$. Theorems 1 and 2 hold with $H^*(-;k)$ for $k=\mathbb R$, using the real form of Theorem 4.1.
2. For $u\in H^m(Y;\mathbb Z)$, $Y$ as in Theorem 2: the set $\{f^*u\}$ is finite for every finite $K$ if and only if the rational image $u_{\mathbb Q}$ is rigid. The kernel of $H^m(K;\mathbb Z)\to H^m(K;\mathbb Q)$ is the finite torsion subgroup. For the converse, use $F_t$ from Theorem 2; its integral pullbacks have distinct rational images.
3. With $\mathbb F_p$ coefficients every class is rigid, since $H^m(K;\mathbb F_p)$ is finite.

---

## Enumeration-only data

None. All examples above are verified by hand; no computer search was used.

## Open questions

1. **Nilpotent converse.** For a nilpotent space $Y$ of finite type, does rigidity of $u$ imply infinitesimal rigidity? Theorem 10 shows that circle families do not suffice to detect non-rigidity. A proof would need other test families, such as tori $T^k\times N$ or nilmanifold-shaped families. For nilpotent Poincaré duality models, this is close to the paper's Question 12.11.
2. **Simply connected sources.** In Theorem 4 the dominating manifolds $S^1\times N$ have infinite fundamental group. Is every simply connected $T$ whose model is not rationally inflexible dominated by a *simply connected* flexible manifold? (A natural candidate is surgery on $S^1\times N$ along the circle, which is not compatible with the map in general.)
3. **Products.** Is a simply connected rationally inflexible manifold ever dominated by a product $P\times Q$ of positive-dimensional manifolds? By Theorem 4 and the remark after it, both $P$ and $Q$ would have to be inflexible. This is the remaining case of the Kotschick–Löh question for simply connected targets.
4. **Massey products.** Is $\mathrm{Rig}(Y)$ closed under (matric) Massey products, in the sense that every element of $\langle a,b,c\rangle$ is rigid when $a,b,c$ are? The naive certificate computation leaves an obstruction class in $H(\Omega_R)$, namely that of $\partial x-P_ab\mp aP_b$ for $dx=ab$. I have neither a proof nor a counterexample.
5. **Gottlieb and weight-one string topology.** For Poincaré duality $Y$, Theorem 5.1 of the paper and Theorem 1 identify $\pi_k(\mathrm{aut}_1Y)\otimes\mathbb Q\cong H^{-k}(\mathrm{Der}\,R)$ (Sullivan) with the dual of the eigenvalue-$k$-for-$\psi^k$ part of $H^{n+k-1}(LY;\mathbb Q)$. Does this agree with the weight-one part of the known Poincaré duality between Hochschild cohomology and loop homology (Félix–Thomas–Vigué-Poirrier)? Does it give anything new on Gottlieb groups?

## Relation to earlier work

- **Classical:**
  - the Sullivan model of the free loop space and its word-length splitting (Vigué-Poirrier–Sullivan 1976);
  - the derivation $\mathbf s$ as the model of the circle action, and the Hodge decomposition by power maps (Vigué-Poirrier–Burghelea 1985);
  - the model of the evaluation map of a mapping space (Haefliger; Brown–Szczarba; Buijs–Murillo 2006, Theorem 1.1, used here as the only topological input).
- **In the paper:** the identification of $\Omega_R$ with the word-length-one part is remarked there (its Remark 3.3).
- **New, as far as I can determine:**
  - Theorem 1, which translates infinitesimal rigidity into the vanishing of the circle transfer;
  - Theorem 2, rigidity equals infinitesimal rigidity for simply connected spaces of finite rational type, a topological converse of the paper's Theorem 4.7;
  - Theorem 4, which answers the paper's Question 12.6 positively: for simply connected closed manifolds, strong inflexibility is the same as rational inflexibility, and failure is always witnessed by sources $S^1\times N$;
  - Corollary 5: the 729-dimensional manifolds of Theorem 12.3 are inflexible but not strongly inflexible, so strong inflexibility is strictly stronger than inflexibility in the simply connected world, and an inflexible manifold can be dominated by a flexible one;
  - Corollary 6 and Proposition 7, which extends Neofytidis's dimension-4 and dimension-5 domination results, in the weaker form "dominated by $S^1\times N$ for some $N$", to all simply connected formal manifolds;
  - the Heisenberg counterexample, Theorem 10, for the non-simply-connected case.
- **Proposition 8** is a direct consequence of Gorenstein duality and Meier's theorem and may be folklore.

Sources checked: Buijs–Murillo, Ann. Inst. Fourier 56 (2006) 815–838 (statement and proof of Theorem 3.1); Kotschick–Löh, arXiv 0806.4540, Section 7.
