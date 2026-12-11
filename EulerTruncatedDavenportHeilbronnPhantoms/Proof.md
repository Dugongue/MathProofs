# Proofs: Euler-truncated Davenport–Heilbronn phantoms

Notation. $s=\sigma+it$. $P(y)=\prod_{p\le y}p$. For a Dirichlet character $\chi$ mod $q$, $L(s,\chi)=\sum\chi(n)n^{-s}$. "Standard" facts about primitive characters (completed $L$-functions, functional equation, Gauss sums) are taken from the textbook theory (Davenport, *Multiplicative Number Theory*, Ch. 9); they were not re-opened for this package and are the only inputs besides Dirichlet's theorem, quadratic reciprocity and Kronecker's theorem.

**Definition (exact Euler factor).** A Dirichlet series $f=\sum a(n)n^{-s}$ with $a(1)=1$ has an *exact Euler factor at $p$* if $a(p^jk)=a(p^j)a(k)$ for all $j\ge0$ and all $k$ coprime to $p$. Equivalently $f(s)=E_p(s)\,f^{(p)}(s)$ with $E_p=\sum_j a(p^j)p^{-js}$ and $f^{(p)}=\sum_{p\nmid k}a(k)k^{-s}$. It is *of degree one* if moreover $E_p(s)=(1-\alpha_pp^{-s})^{-1}$.

## 1. Construction (Theorem 1)

**Step 1: the modulus.** Fix $y\ge2$. Let $M=8\prod_{2<p\le y}p$. By Dirichlet's theorem there are infinitely many primes $q\equiv1\pmod M$. For such $q$: $q\equiv1\pmod 8$ gives $(2/q)=1$; for odd $p\le y$, quadratic reciprocity with $q\equiv1\pmod4$ gives $(p/q)=(q/p)=(1/p)=1$. So every prime $p\le y$ is a quadratic residue mod $q$, i.e. $n_2(q)>y$. Also $q>y$.

**Step 2: the character.** Let $g$ generate $(\mathbb Z/q)^\times$ and define $\chi(g)=i$. Then $\chi$ is a primitive character of order 4 ($q$ prime), $\chi^2=\left(\frac{\cdot}{q}\right)$, and $\chi(-1)=\chi(g^{(q-1)/2})=i^{(q-1)/2}=1$ because $8\mid q-1$. For $p\le y$, $\chi(p)^2=(p/q)=1$, so $\chi(p)\in\{\pm1\}$. Hence $\chi(m)=\bar\chi(m)\in\{\pm1\}$ for every $y$-smooth $m$, while $\chi\ne\bar\chi$.

**Step 3: the functional equation.** (Standard.) For primitive even $\chi$ mod $q$, $\Lambda(s,\chi)=(q/\pi)^{s/2}\Gamma(s/2)L(s,\chi)$ is entire and $\Lambda(s,\chi)=\varepsilon(\chi)\Lambda(1-s,\bar\chi)$ with $\varepsilon(\chi)=\tau(\chi)/\sqrt q$, $|\varepsilon(\chi)|=1$, and $\varepsilon(\bar\chi)=\overline{\varepsilon(\chi)}$ (because $\tau(\bar\chi)=\chi(-1)\overline{\tau(\chi)}$). Write $\varepsilon(\chi)=e^{i\varphi}$. The two numbers $\psi\in\{-\varphi/2,\ -\varphi/2+\pi/2\}$ satisfy $2\psi+\varphi\in\pi\mathbb Z$, and since they differ by $\pi/2$ at least one has $\cos\psi\ne0$. Fix it and put $c=e^{i\psi}$, $\eta=e^{i(2\psi+\varphi)}\in\{\pm1\}$, and
$$F(s)=c\,L(s,\chi)+\bar c\,L(s,\bar\chi),\qquad f(s)=\frac{F(s)}{2\cos\psi},\qquad \Lambda_f(s)=(q/\pi)^{s/2}\Gamma(s/2)f(s).$$
Then
$$2\cos\psi\,\Lambda_f(s)=c\varepsilon\Lambda(1-s,\bar\chi)+\bar c\bar\varepsilon\Lambda(1-s,\chi).$$
Now $c\varepsilon=e^{i(\psi+\varphi)}=\eta\,e^{-i\psi}=\eta\bar c$ and $\bar c\bar\varepsilon=e^{-i(\psi+\varphi)}=\bar\eta e^{i\psi}=\eta c$ ($\eta$ real). So the right side is $\eta(\bar c\Lambda(1-s,\bar\chi)+c\Lambda(1-s,\chi))=2\cos\psi\,\eta\Lambda_f(1-s)$. Hence $\Lambda_f(s)=\eta\Lambda_f(1-s)$, which is (i). $f$ is entire since $\chi$ is non-principal.

**Step 4: coefficients and Euler factors.** $a(n)=(c\chi(n)+\bar c\bar\chi(n))/(2\cos\psi)=\mathrm{Re}(c\chi(n))/\cos\psi$. It is real, periodic mod $q$, $a(1)=1$, $|a(n)|\le1/|\cos\psi|$. If $m$ is $y$-smooth then $\chi(m)\in\{\pm1\}$ is real, so for every $k$
$$a(mk)=\frac{\mathrm{Re}(c\chi(m)\chi(k))}{\cos\psi}=\chi(m)\,a(k).$$
Taking $m=p^j$ ($p\le y$) and $k$ coprime to $p$ gives $a(p^jk)=\chi(p)^ja(k)=a(p^j)a(k)$: an exact degree-one Euler factor $(1-\chi(p)p^{-s})^{-1}$ at every $p\le y$. Applying this for all $p\le y$ in turn, $f(s)=\prod_{p\le y}(1-\chi(p)p^{-s})^{-1}g(s)$ with $g=\sum_{(k,P(y))=1}a(k)k^{-s}$. This is (ii)–(iii).

**Step 5: zeros in $\sigma>1$.** Apply the Lemma below with $\chi_1=\chi$, $\chi_2=\bar\chi$, $c_1=c/(2\cos\psi)$, $c_2=\bar c/(2\cos\psi)$; then $c_1c_2\ne0$ and $c_1+c_2=1$. This is (iv). ∎

**Lemma (Davenport–Heilbronn mechanism).** Let $\chi_1\ne\chi_2$ be characters mod $q$, $c_1,c_2\in\mathbb C$ with $c_1c_2\ne0$ and $c_1+c_2\ne0$, and $F=c_1L(s,\chi_1)+c_2L(s,\chi_2)$. Then for every $\delta>0$, $F$ has infinitely many zeros in $1<\sigma<1+\delta$.

*Proof.* Let $w=-c_2/c_1\ne0$ and fix a logarithm $\ell$ of $w$. For $z=(z_p)\in\mathbb T^{\{\text{primes}\}}$ and $\mathrm{Re}\,s>1$ put $L_j(s,z)=\prod_p(1-\chi_j(p)z_pp^{-s})^{-1}$ (absolutely and locally uniformly convergent, holomorphic in $s$, never zero), and $M_z(s)=c_1L_1(s,z)+c_2L_2(s,z)$.

*(a) A model zero.* For real $\sigma\in(1,2]$ and $x_p=p^{-\sigma}\le1/2$ let
$$u_p(\zeta)=\log(1-\chi_2(p)\zeta x_p)-\log(1-\chi_1(p)\zeta x_p),\qquad |\zeta|=1,$$
so that $\log(L_1/L_2)(\sigma,z)=\sum_pu_p(z_p)$. Since $|\log(1-v)+v|\le|v|^2$ for $|v|\le1/2$, we have $u_p(\zeta)=a_p\zeta+r_p(\zeta)$ with $a_p=(\chi_1(p)-\chi_2(p))x_p$, $|a_p|\le1$, $|r_p|\le2x_p^2$, and $u_p\equiv0$ when $\chi_1(p)=\chi_2(p)$. Fix $p_0$ with $\sum_{p\ge p_0}2p^{-2}\le1/10$. Put $z_p=1$ for $p<p_0$; the contribution $B(\sigma)=\sum_{p<p_0}u_p(1)$ satisfies $|B(\sigma)|\le B_0$ for all $\sigma\in(1,2]$. Let $\mathcal P'=\{p\ge p_0:\chi_1(p)\ne\chi_2(p)\}$. Since $\chi_1\bar\chi_2$ is non-principal, $\mathcal P'$ contains all large primes of some residue class $b$ mod $q$ with $\chi_1(b)\ne\chi_2(b)$, and $|\chi_1(p)-\chi_2(p)|\ge\delta_q>0$ on $\mathcal P'$. By Dirichlet's theorem $\sum_{p\equiv b}p^{-\sigma}\to\infty$ as $\sigma\to1^+$. Choose $\sigma\in(1,\min(2,1+\delta))$ with $S(\sigma)=\sum_{p\in\mathcal P'}|a_p|>4(|\ell|+B_0+2\pi+10)$, then $P$ so large that $S_P=\sum_{p\in\mathcal P',p\le P}|a_p|\ge S(\sigma)/2$ and the tail $\tau=\sum_{p>P}u_p(1)$ has $|\tau|\le1$. Put $z_p=1$ for $p>P$. It remains to choose $z_p$ for $p\in F:=\mathcal P'\cap[p_0,P]$ so that $\sum_{p\in F}u_p(z_p)=V_k:=\ell-B-\tau+2\pi ik$ for some $k\in\{0,1\}$; then $L_1/L_2=w$, i.e. $M_z(\sigma)=0$. One of $V_0,V_1$ has modulus $\ge\pi>2$; call it $V$. Also $|V|\le|\ell|+B_0+1+2\pi\le S_P-1$.

*Winding argument.* Split $F=F_A\sqcup F_B$ with $S_A=\sum_{F_A}|a_p|$, $S_B=\sum_{F_B}|a_p|$, $|S_A-S_B|\le\max|a_p|\le1$ (greedy). For $(\theta,\phi)\in[0,2\pi]\times[0,\pi/2]$ set $z_p=e^{i(\theta+\phi)}|a_p|/a_p$ on $F_A$ and $z_p=e^{i(\theta-\phi)}|a_p|/a_p$ on $F_B$. Then $\Psi(\theta,\phi)=\sum_{p\in F}u_p(z_p)=e^{i\theta}(S_Ae^{i\phi}+S_Be^{-i\phi})+r(\theta,\phi)$, $|r|\le1/10$, $\Psi$ continuous and $2\pi$-periodic in $\theta$. At $\phi=0$: $\Psi=S_Pe^{i\theta}+r$ with $|r-V|<S_P$, so $\theta\mapsto\Psi-V$ winds once around $0$. At $\phi=\pi/2$: $|\Psi|\le|S_A-S_B|+1/10<2<|V|$, so $\Psi-V$ winds zero times. If $\Psi\ne V$ on the cylinder, the two loops would be homotopic in $\mathbb C\setminus\{V\}$; contradiction. So some $z$ gives $M_z(\sigma)=0$.

*(b) $M_z\not\equiv0$.* As $\mathrm{Re}\,s\to+\infty$, $L_j(s,z)\to1$, so $M_z\to c_1+c_2\ne0$. Hence $\sigma$ is an isolated zero; pick $r_0>0$ with $\overline D=\{|s-\sigma|\le r_0\}\subset\{\mathrm{Re}\,s>1\}$, $\overline D\subset\{1<\mathrm{Re}\,s<1+\delta\}$, and $m=\min_{\partial D}|M_z|>0$.

*(c) Transfer to $F$.* $L(s+it,\chi_j)=\prod_p(1-\chi_j(p)p^{-it}p^{-s})^{-1}$. On $\overline D$ (where $\mathrm{Re}\,s\ge\sigma_1>1$) the factors with $p>P'$ contribute $\exp(O(\sum_{p>P'}p^{-\sigma_1}))$ uniformly in $t$ and in the unimodular data, both for $L(s+it,\chi_j)$ and for $L_j(s,z)$. The finitely many factors with $p\le P'$ depend continuously on $(p^{-it})_{p\le P'}$ uniformly on $\overline D$. The numbers $\log p$ are linearly independent over $\mathbb Q$ (unique factorisation), so by Kronecker's theorem there are $t_k\to\infty$ with $p^{-it_k}\to z_p$ for all $p\le P'$. Choosing $P'$ and then $k$ large gives $\sup_{\overline D}|F(s+it_k)-M_z(s)|<m$, so by Rouché $F(\cdot+it_k)$ has a zero in $D$. Passing to a subsequence with $t_{k+1}-t_k>2r_0$ gives infinitely many distinct zeros of $F$ in $1<\sigma<1+\delta$. ∎

## 2. The ceiling (Theorem 2)

Let $q$ be prime, $S$ a set of non-principal characters mod $q$, $c_\chi\ne0$ for $\chi\in S$, and $f=\sum_{\chi\in S}c_\chi L(s,\chi)$ normalised so that $a(1)=\sum c_\chi=1$. So $a(n)=\sum_{\chi\in S}c_\chi\chi(n)$.

**Claim.** If $f$ has an exact Euler factor at a prime $p\ne q$, then $\chi(p)=\chi'(p)$ for all $\chi,\chi'\in S$.

*Proof.* Exactness with $j=1$ gives $a(pk)=a(p)a(k)$ for every $k$ coprime to $p$. Restrict to $k$ coprime to $pq$: by the Chinese remainder theorem these $k$ meet every class of $(\mathbb Z/q)^\times$. So, as functions on $(\mathbb Z/q)^\times$,
$$\sum_{\chi\in S}c_\chi\chi(p)\,\chi=a(p)\sum_{\chi\in S}c_\chi\,\chi .$$
Characters are linearly independent, so $c_\chi\chi(p)=a(p)c_\chi$, i.e. $\chi(p)=a(p)$ for every $\chi\in S$. ∎

Hence if $|S|\ge2$ and $f$ has exact Euler factors at all $p\le y$, then for $\chi\ne\chi'$ in $S$ the non-principal character $\chi\bar\chi'$ equals $1$ at every prime $\le y$, and therefore at every $y$-smooth integer. If $y\ge n(q)$, then by definition of $n(q)$ the character $\chi\bar\chi'$ is $\ne1$ at some prime $\le n(q)\le y$; contradiction. So $y<n(q)$. If $|S|=1$ then $f=L(s,\chi)$. This proves (a) and (b). For (c): by Burgess's character-sum bound (classical; not opened here) a non-principal character mod a prime $q$ satisfies $\psi(m)\ne1$ for some $m\ll_\varepsilon q^{1/(4\sqrt e)+\varepsilon}$; since $\psi$ is multiplicative, some prime factor $p\le m$ of $m$ has $\psi(p)\ne1$, so $n(q)\ll_\varepsilon q^{1/(4\sqrt e)+\varepsilon}$. ∎

**Remark (two-term phantoms are exactly governed by $n_2$-type quantities).** For $S=\{\chi,\bar\chi\}$ (the shape forced by a single functional equation when $\chi$ is not real) the Claim says $\chi(p)=\bar\chi(p)$, i.e. $\chi^2(p)=1$, for $p\le y$. So two-term phantoms at Euler level $y$ exist for the modulus $q$ iff some non-real $\chi$ mod $q$ has $\chi^2$ trivial on primes $\le y$. For $\chi$ of order 4 this is exactly $n_2(q)>y$, which is what Step 1 arranged.

## 3. Frame statement (Theorem 3)

**The cousin class.** For $y\le\infty$ let $\mathcal W_y$ be the set of Dirichlet series $f=\sum a(n)n^{-s}$ with $a(1)=1$, bounded coefficients, entire continuation of finite order, a functional equation $\Lambda_f(s)=\eta\Lambda_f(1-s)$ with $\Lambda_f=(q/\pi)^{(s+\kappa)/2}\Gamma((s+\kappa)/2)f$ for some $q\ge1$, $\kappa\in\{0,1\}$, $\eta\in\{\pm1\}$ (real coefficients) and exact degree-one Euler factors at all $p\le y$. Every $L(s,\chi)$ with $\chi$ primitive and real lies in every $\mathcal W_y$ (and, after allowing $\eta$ complex and $\bar f$ on the dual side, every primitive $L(s,\chi)$; we keep the real version for brevity).

**The frame.** The observables at level $y$ are the bounded real functions of the *level-$y$ datum*
$$D_y(f)=\big(\kappa,\eta,(a(p^j))_{p\le y,\,j\ge1},\ (\text{exactness at }p)_{p\le y},\ Z(f)\big),$$
where $Z(f)\in\{0,1\}$ records whether $f$ has a zero with $\mathrm{Re}\,s\ne1/2$ (conductor deliberately not included; including it changes nothing in Theorem 3(a) but the ultraproduct in (b) then has a non-standard conductor, see below). The method cone $M_y$ is the full cone of observables that are $\ge0$ on all of $\mathcal W_y$; the instance constraints are $Z-1\ge0$ and "exact at $p$" $-1\ge0$. A *sound* level-$y$ frame for the degree-one RH is any frame whose cone at level $y$ is contained in $M_y+\mathrm{cone}(\text{constraints})$: soundness on the genuine $L$-functions holds because they lie in $\mathcal W_y$.

*Proof of (a).* Theorem 1 gives $f_y\in\mathcal W_y$ with $Z(f_y)=1$ and all exactness flags $=1$. Evaluation $E(a)=a(D_y(f_y))$ is unital, $\ge0$ on $M_y$ by definition of $M_y$, and $\ge0$ on the constraints. So $E$ is a level-$y$ ghost of the instance "a genuine degree-one $L$-function with an off-line zero", in the strongest sound frame, hence in every sound frame. ∎

*Proof of (b).* Bounded observables make $\mathbf 1$ an order unit, so each ghost set $G_y$ is non-empty and weak-* compact and restriction maps are continuous; the inverse limit over finite $y$ is non-empty (the corrected phantom theorem of GhostFramesFoundations, Theorem 2(a)). Concretely, take a non-principal ultrafilter $\mathcal U$ on $\mathbb N$ and set $E_\infty(a)=\lim_{\mathcal U}a(D_{y_0}(f_y))$ for $a$ depending on $D_{y_0}$ only: for $y\ge y_0$ these values are evaluations of ghosts, so the limit is compatible and is a ghost at every finite level. It assigns $Z=1$, exact Euler factors at every prime and a functional equation. In non-standard language it is the internal function $\prod_{\mathcal U}f_y$: a Dirichlet series of non-standard conductor $q_{\mathcal U}$ with an internal functional equation, standard-exact Euler product at every standard prime, and an off-line zero. ∎

*Proof of (c).* By Theorem 2 every phantom of the form $\sum_{\chi\in S}c_\chi L(s,\chi)$ ($q$ prime, $|S|\ge2$) has Euler level $<n(q)\ll q^{1/(4\sqrt e)+\varepsilon}$. If $|S|=1$ the candidate is $L(s,\chi)$ itself and $Z=1$ would refute GRH for $\chi$. ∎

## 4. Remarks on sharpness and scope

1. *Lower end.* Step 1 needs $q\equiv1\pmod{4P(y)}$, and $\log P(y)\sim y$, so with Linnik's theorem on the least prime in a progression (classical; not opened) one gets $q\le e^{O(y)}$, i.e. phantoms at Euler level $y\gg\log q$. Any lower bound for $\limsup n_2(q)/\log q$ along $q\equiv1\pmod8$ raises this.
2. *Upper end.* Vinogradov's conjecture $n(q)\ll q^\varepsilon$ would push the ceiling of Theorem 3(c) to $q^{o(1)}$. So the window in which periodic phantoms live is exactly the window of the least non-residue problem.
3. *What the phantom does not mimic.* It violates the Ramanujan-type bound $|a(p)|\le1$ at primes $p>y$ with $\chi(p)=\pm i$ unless $|\tan\psi|\le1$; it is not multiplicative at those primes; it has zeros in $\sigma>1$, which no Euler product of degree one can have. So the phantom is killed by any observable that sees one Euler factor at a prime $p\ge n(q)$, and Theorem 2 says every periodic phantom is.
4. *Higher degree.* The same mechanism (two automorphic $L$-functions of the same degree, conductor and gamma factor whose Satake parameters agree at all $p\le y$, combined as in Step 3) gives phantoms in degree $d$ whenever such pairs exist; we did not pursue this.
