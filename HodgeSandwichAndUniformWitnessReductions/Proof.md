# Hodge sandwich and uniform-witness reductions: definitions, statements, proofs

Status line: written proof, not independently audited; the Hodge conjecture remains open. Nothing below proves the Hodge conjecture in any new case. The new content is a set of reductions (with full proofs), two corrections to earlier reports of the repository's hodge/ programme, and consequences of Markman's theorem for uniform witness degrees.

Labels: PROVED, CONDITIONAL on X, OPEN, KILLED. Obstacles: GENUINE, RELATIVIZED (to instrument I, escaped by J), ARTEFACT, REDUCED (to Y).

---

## 0. Conventions

**0.1 Classes and witnesses.** For a smooth projective complex variety $X \subset \mathbb{P}^N$ of dimension $d_X$ and $0 \le p \le d_X$:
- $\mathrm{Hdg}^p(X) = H^{2p}(X,\mathbb{Q}) \cap H^{p,p}(X)$, $\mathrm{Alg}^p(X) \subseteq \mathrm{Hdg}^p(X)$ the $\mathbb{Q}$-span of classes of codimension-$p$ subvarieties. $\mathrm{HC}(X,p)$ means $\mathrm{Alg}^p(X) = \mathrm{Hdg}^p(X)$.
- A **witness** for $\alpha \in H^{2p}(X,\mathbb{Q})$ is a triple $(Z^+, Z^-, m)$ with $Z^\pm$ effective codimension-$p$ cycles, $m \in \mathbb{Z}_{\ge 1}$ and $\mathrm{cl}(Z^+) - \mathrm{cl}(Z^-) = m\alpha$. Its **complexity** is $\max(m, \deg Z^+, \deg Z^-)$, degrees with respect to $\mathcal{O}(1)$.
- $D_X(\alpha) \in \mathbb{N} \cup \{\infty\}$ is the least complexity of a witness for $\alpha$ ($\infty$ if $\alpha \notin \mathrm{Alg}^p$).
- $C_B(X) = \{\alpha : D_X(\alpha) \le B\}$. It is a **finite** set (Lemma 2.2 below).
- $\beta^p(X) = \min\{B : \operatorname{span}_{\mathbb{Q}} C_B(X) = \mathrm{Hdg}^p(X)\} \in \mathbb{N}\cup\{\infty\}$, and $\beta^p_{\mathrm{alg}}(X) = \min\{B : \operatorname{span} C_B(X) = \mathrm{Alg}^p(X)\} < \infty$. So $\beta^p(X) < \infty \iff \mathrm{HC}(X,p)$.
- $r^p(X) = \dim \mathrm{Hdg}^p(X)$, $a^p(X) = \dim \mathrm{Alg}^p(X)$.

**0.2 Presentations over $\overline{\mathbb{Q}}$.** "Over $\overline{\mathbb{Q}}$" means: $X$ is given by explicit homogeneous equations with coefficients in an explicitly given number field. Classes are rational vectors in a computed basis of $H^{2p}(X(\mathbb{C}),\mathbb{Q})$. We use the following standard effectivity facts and do not re-prove them:
- (E1) A $\mathbb{Q}$-basis of $H^*(X(\mathbb{C}),\mathbb{Q})$ with its cup product and Poincaré pairing is computable (effective semi-algebraic triangulation; Basu–Pollack–Roy; see also the repository's hodge/ programme, `agent4_logic_obstructions.md`, Thm 2.1).
- (E2) The class of an explicitly given subvariety defined over $\overline{\mathbb{Q}}$ is computable exactly (triangulate the pair).
- (E3) $\mathrm{Hdg}^p(X)$ is $\Pi^0_1$: a rational class is Hodge iff finitely many computable period pairings vanish (periods computable: Yoshinaga 0805.0349).
- (E4) For each $B$, the finitely many irreducible components of the bounded-degree cycle spaces of $X$ used in Lemma 2.2, together with a $\overline{\mathbb{Q}}$-point on each, are computable (Gröbner bases, Gotzmann regularity bounds for Hilbert schemes).

From (E1)–(E4): $\mathrm{Alg}^p$ is $\Sigma^0_1$, and $C_B(X)$ is computable from $(X,B)$.

---

## 1. The sandwich and when the Hodge rank is computable

**Theorem A1 (sandwich per instance). PROVED.**
(i) $\mathrm{HC}(X,p) \iff a^p(X) = r^p(X)$.
(ii) Uniformly in $X$ over $\overline{\mathbb{Q}}$, $a^p$ is lower semicomputable. That is, $\{(X,k) : a^p(X) \ge k\}$ is c.e.
(iii) Relative to the oracle $X \mapsto r^p(X)$, the predicate $\mathrm{HC}(X,p)$ is $\Sigma^0_1$, and on instances where it holds, $\beta^p(X)$ and a basis of witnesses are computable.

*Proof.* (i) Both are subspaces of a finite-dimensional space and $\mathrm{Alg} \subseteq \mathrm{Hdg}$. (ii) $a^p(X) \ge k$ iff some $C_B(X)$ spans dimension $\ge k$, and each $C_B(X)$ is computable (E4). (iii) Given $d = r^p(X)$, search $B = 1,2,\dots$ until $\dim \operatorname{span} C_B(X) = d$. This halts iff $a^p = d$, i.e. iff HC by (i). The first such $B$ is $\beta^p(X)$. $\square$

The oracle in (iii) cannot be replaced by decidability of membership.

**Proposition A2 (membership does not give dimension). PROVED.** There is a uniformly computable sequence of subspaces $V_e \subseteq \mathbb{Q}^2$ such that membership $x \in V_e$ is decidable uniformly in $(e,x)$, but $e \mapsto \dim V_e$ is not computable.

*Proof.* Put $V_e = \mathbb{Q}(1,s)$ if $e$ halts at exactly stage $s$, and $V_e = 0$ otherwise. For $x=(x_1,x_2)$: if $x = 0$, answer yes. If $x_1 = 0 \ne x_2$, answer no. Otherwise $x \in V_e$ iff $x_2/x_1 =: s \in \mathbb{N}$ and $e$ halts at exactly stage $s$, which can be decided by running $e$ for $s$ steps. But $\dim V_e = 1$ iff $e$ halts. $\square$

So decidability of $\mathrm{Hdg}^p$ (which holds under HC, and unconditionally where Hodge = motivated) does **not** by itself make $r^p$ computable. An upper semicomputation of $r^p$ is a separate input.

### 1.1 Correction to an earlier report

**Theorem A3 (repository error). PROVED.** The repository's hodge/ programme, report `hodge-literature-crossover__w_l1_motivated_cycles_delta01_census_zywina.md`, §2.2, Theorem part 2, claims that $\dim \mathrm{Hdg}^p(X)$ is computable whenever $\mathrm{Hdg}^p = \mathrm{Mot}^p$ (so for all abelian varieties, by André). The argument goes through an "upper-bound thread" that certifies a nonzero $(b-k)\times(b-k)$ minor of the complex period map $\Phi|_W$ on a rational subspace $W$ of dimension $b-k$. That thread terminates only if $r^p(X) \ge \dim_{\mathbb{C}} F^pH^{2p}(X)$. This essentially never happens; for example it never happens for an abelian surface with $p=1$. The claim is therefore unproved as stated. Part 1 of that theorem (decidable membership) is unaffected.

*Proof.* $\Phi : H^{2p}(X,\mathbb{Q}) \to \mathbb{C}^m$ is the map $\alpha \mapsto$ (image of $\alpha$ in $H^{2p}/F^p$), so $m = \dim H^{2p}/F^p$ and $\ker_{\mathbb{C}} \Phi = F^p$. A nonzero $(b-k)$-minor of $\Phi|_W$ means $\Phi|_{W\otimes\mathbb{C}}$ is injective, i.e. $W_{\mathbb{C}} \cap F^p = 0$. This forces $b - k \le m$, i.e. $k \ge b - m = \dim F^p$. The thread is run with $k = r^p(X)$ (the lower thread's value at the meeting point), so it can only succeed when $r^p \ge \dim F^p$. Since $r^p \le h^{p,p} \le \dim F^p$, with equality throughout only if $F^p = H^{p,p}$, i.e. $h^{j,2p-j} = 0$ for $j > p$: for $p = 1$ on an abelian surface, $\dim F^1 = h^{2,0}+h^{1,1} = 5 > 4 \ge \rho$. $\square$

*Repair and its limit.* Using real and imaginary parts, $\ker_{\mathbb{R}}(\Phi_{\mathbb{R}}) = H^{p,p}_{\mathbb{R}}$, so finite-precision certificates prove exactly the bound $r^p \le h^{p,p}$ and nothing smaller. The repaired thread terminates iff $r^p = h^{p,p}$. Certifying $r^p < h^{p,p}$ needs non-archimedean or arithmetic information (Theorem A4). This is the same gap that makes the Picard number hard to compute; see Poonen–Testa–van Luijk 1210.3720, §2.

### 1.2 Where the Hodge rank is computable

Fix an abelian variety $A$ over a number field $k$, a prime $\ell \ge 3$, $V_\ell = H^1_{\mathrm{et}}(A_{\bar k},\mathbb{Q}_\ell)$, and let $G_\ell$ be the Zariski closure of the Galois image in $\mathrm{GL}(V_\ell)$. Let $\mathrm{Tate}^p(A) = (\wedge^{2p}V_\ell^\vee(p))^{G_\ell^\circ}$, the classes that are Tate over $\bar k$.

**Lemma A4.0. PROVED (from cited results).**
(a) $\dim_{\mathbb{Q}} \mathrm{Hdg}^p(A_{\mathbb{C}}) \le \dim_{\mathbb{Q}_\ell} \mathrm{Tate}^p(A)$.
(b) $\{(A,k) : \dim \mathrm{Tate}^p(A) \le k\}$ is c.e.

*Proof.* (a) Hodge classes on abelian varieties are absolutely Hodge (Deligne 1982), so their $\ell$-adic realizations are fixed by an open subgroup of the Galois group. This gives an injection $\mathrm{Hdg}^p \otimes \mathbb{Q}_\ell \hookrightarrow \mathrm{Tate}^p$.

(b) Let $L = k(A[\ell])$, which is computable. The image of $\mathrm{Gal}(\bar k/L)$ lies in $1 + \ell M_{2g}(\mathbb{Z}_\ell)$. That group is torsion-free for $\ell \ge 3$, and a subgroup of it has connected Zariski closure. Hence the closure of the image of $\mathrm{Gal}(\bar k/L)$ is $G_\ell^\circ$. This is the standard connectedness lemma (Serre; Larsen–Pink). Sketch: a character of the closure that takes a root-of-unity value on an element $\equiv 1 \bmod \ell$ takes the value 1, because for $\ell\ge3$ no nontrivial root of unity is $\equiv 1 \bmod \ell$. If the order of $\zeta$ is not a power of $\ell$, then $\zeta-1$ is an $\ell$-adic unit. If $\zeta$ has order $\ell^k$, then $v_\ell(\zeta-1)=1/\varphi(\ell^k)<1$. By Chebotarev, the Frobenius elements $\mathrm{Frob}_v$ at good primes $v \nmid \ell$ of $L$ are Zariski-dense in $G_\ell^\circ$. Therefore
$$\mathrm{Tate}^p(A) = \textstyle\bigcap_v \ker(\wedge^{2p}\mathrm{Frob}_v - q_v^p),$$
and by noetherianity finitely many $v$ suffice. For a finite set $F$ of primes, the action of $\mathrm{Frob}_v$ on $T_\ell A/\ell^n$ is computable from $A[\ell^n]$. The stacked matrix $M_F = (\wedge^{2p}\mathrm{Frob}_v - q_v^p)_{v\in F}$ has $\mathbb{Q}_\ell$-rank $\ge R$ iff some $R$-minor is a nonzero $\ell$-adic integer. That is certified by its nonvanishing modulo some $\ell^n$, which is a finite check. So "$\dim \mathrm{Tate}^p \le k$" holds iff there exist $F$ and $n$ with an $(\binom{2g}{2p} - k)$-minor of $M_F$ nonzero mod $\ell^n$. This is c.e. $\square$

**Theorem A4 (computability census). Statuses as marked.**
1. *Divisors on abelian varieties.* PROVED: $r^1(A) = \rho(A_{\bar k})$ is computable, and since HC holds for divisors (Lefschetz (1,1)), $\beta^1(A)$ is computable. Two independent proofs. (a) Faltings' theorem (Tate's conjecture for divisors on abelian varieties over number fields) gives equality in A4.0(a) for $p=1$; the lower bound comes from divisor search (E4). (b) Masser–Wüstholz's endomorphism estimates, made explicit by Gaudron–Rémond 1105.1230, bound the degrees of generators of $\mathrm{End}(A_{\bar k})$. Then $\mathrm{NS}(A)_{\mathbb{Q}} \cong \mathrm{End}^0(A)^{\text{Rosati-sym}}$ gives an explicit computable bound on $\beta^1$.
2. *Divisors on K3 surfaces* (and hyperkähler varieties with $b_2>3$). PROVED from cited results: the Poonen–Testa–van Luijk algorithm (1210.3720, Thm "unconditional NS for K3") terminates because Tate for divisors is known for K3 surfaces (Nygaard–Ogus, Maulik, Charles, Madapusi Pera) and for hyperkähler varieties with $b_2 > 3$ (André). Hence $\beta^1$ is computable.
3. *Any $p$, abelian varieties, under degree-$p$ Mumford–Tate equality* $\mathrm{Hdg}^p\otimes\mathbb{Q}_\ell = \mathrm{Tate}^p$ (implied by the Mumford–Tate conjecture for $A$). CONDITIONAL on that equality; PROVED given it: $r^p(A)$ is computable, and $\mathrm{HC}(A,p)$ is a $\Sigma^0_1$ statement per instance. *Proof:* lower semicomputation of $r^p$ by enumerating André motivated classes, which are $\Sigma^0_1$ ($\mathrm{pr}_*(\alpha\cup *_L\beta)$ with $*_L$ rational linear algebra) and span $\mathrm{Hdg}^p$ (André 1996, Thm 0.6.2). Upper semicomputation by Lemma A4.0(b) together with the equality. Then apply A1(iii).
4. *Abelian varieties with divisor-generated Hodge ring by a decidable criterion* (products of elliptic curves: Murasaki, Imai; powers of a CM elliptic curve). PROVED: $r^p$ equals the dimension of the degree-$p$ part of the subring generated by $\mathrm{NS}$, which is computable by item 1, HC holds, and $\beta^p$ is computable.
5. *Divisors on general $X$ over $\overline{\mathbb{Q}}$.* OPEN. By Theorem D3 below, computability of $\rho$ on any class $\mathcal{C}$ is **equivalent** to computability of $\beta^1$ on $\mathcal{C}$, because Lefschetz (1,1) gives HC for $p=1$. PTvL compute $\rho$ assuming Tate for divisors; Charles 1111.4117 needs HC for $X\times X$ in one subcase.

---

## 2. Bounded-witness loci in families are closed and defined over $\overline{\mathbb{Q}}$

**Setting F.** $S$ is an irreducible quasi-projective variety over a field $k_0 \subset \mathbb{C}$. $f : X \to S$ is smooth projective with an $S$-embedding $X \subset \mathbb{P}^N_S$. $\mathbb{V} = R^{2p}f_*\mathbb{Q}$ on $S(\mathbb{C})$. A **flat section** means $w \in H^0(S(\mathbb{C}), \mathbb{V})$. Write $D(t) := D_{X_t}(w_t)$ and
$$S_B := \{t \in S(\mathbb{C}) : D(t) \le B\}, \qquad S_\infty := \textstyle\bigcup_B S_B = \{t : w_t \in \mathrm{Alg}^p(X_t)\}.$$

**Lemma 2.1 (boundedness). Standard.** For fixed $(N, e, \delta)$, the Hilbert polynomials of integral closed subvarieties of $\mathbb{P}^N$ (over any algebraically closed field) of dimension $e$ and degree $\le \delta$ form a finite set. (Chow forms; Kleiman, SGA 6 Exp. XIII; Kollár, *Rational curves on algebraic varieties*, I.3.)

**Lemma 2.2 (the parameter space $W_B$). PROVED.** Let $e = \dim X_t - p$. For tuples $\mathbf{P} = (P_1,\dots,P_r)$ of Hilbert polynomials of degree $e$ from the finite set of Lemma 2.1 and multiplicities $n_i \ge 1$ with $\sum n_i \deg P_i \le B$, let $H_{\mathbf P} = \mathrm{Hilb}^{P_1}(X/S)\times_S\cdots\times_S \mathrm{Hilb}^{P_r}(X/S)$. This is projective over $S$ (Grothendieck). Let
$$W_B = \bigsqcup_{m \le B}\ \bigsqcup_{(\mathbf{n},\mathbf{P}),(\mathbf{n}',\mathbf{P}')} H_{\mathbf P}\times_S H_{\mathbf P'}, \qquad \pi : W_B \to S,$$
a finite disjoint union, so $\pi$ is projective. A point $c$ over $t$ defines the effective $e$-cycles $Z^+_c = \sum n_i[\xi_i]_e$ and $Z^-_c = \sum n'_j[\xi'_j]_e$, where $[\xi]_e$ is the $e$-dimensional fundamental cycle of the subscheme $\xi$, together with an integer $m$. Then:
(a) every witness of complexity $\le B$ on $X_t$ arises from some $c \in \pi^{-1}(t)$, and every $c$ gives a witness candidate of complexity $\le B$;
(b) on each irreducible component $\Gamma$ of $W_B$, the map $c \mapsto \mathrm{cl}(Z^+_c) - \mathrm{cl}(Z^-_c) \in \mathbb{V}_{\pi(c)}$ is a flat section of $\pi^*\mathbb{V}|_\Gamma$, in the sense that it is flat along every curve in $\Gamma$.

*Proof.* (a) Write a witness's $Z^\pm$ as sums of integral subvarieties and use Lemma 2.1. Conversely, $\deg [\xi]_e = \deg P$ because lower-dimensional components do not affect the leading coefficient.

(b) Let $\gamma : \tilde\Gamma_1 \to \Gamma$ be the normalization of an irreducible curve in $\Gamma$. Pull back the universal subschemes to get $\mathcal{Z} \subset X_{\tilde\Gamma_1} := X\times_S\tilde\Gamma_1$, flat over the smooth curve $\tilde\Gamma_1$. Then every component of $\mathcal{Z}$ dominates $\tilde\Gamma_1$, and $X_{\tilde\Gamma_1}$ is smooth. For each $u$, the refined Gysin pullback of $[\mathcal{Z}]$ to the fibre is $[\mathcal{Z}_u]_e$ (Fulton, *Intersection theory*, 10.1), and the cycle class map commutes with this restriction (Fulton 19.2). So $u \mapsto \mathrm{cl}([\mathcal{Z}_u]_e)$ is the restriction of the global class $\mathrm{cl}[\mathcal{Z}] \in H^{2p}(X_{\tilde\Gamma_1},\mathbb{Q})$, and restrictions of global classes are flat for Gauss–Manin. Any two points of the irreducible $\Gamma$ lie on an irreducible curve in $\Gamma$ (Mumford, *Abelian varieties*, §6 lemma). $\square$

Finiteness of $C_B(X)$ (§0) is the case $S = \mathrm{pt}$: classes are constant on each of the finitely many components.

**Theorem B (closedness and field of definition). PROVED.** In Setting F, each $S_B$ is Zariski closed in $S_{\mathbb{C}}$. If $S$, $f$, the embedding are defined over $\overline{\mathbb{Q}}$ ($k_0 = \overline{\mathbb{Q}}$), then each $S_B$ is defined over $\overline{\mathbb{Q}}$.

*Proof.* On each irreducible component $\Gamma$ of $(W_B)_{\mathbb{C}}$, $F(c) := \mathrm{cl}(Z^+_c) - \mathrm{cl}(Z^-_c) - m\, w_{\pi(c)}$ is a flat section of $\pi^*\mathbb{V}$ along every curve (Lemma 2.2(b), and $\pi^*w$ is flat). So if $F$ vanishes at one point of $\Gamma$, it vanishes on all of $\Gamma$ (join points by irreducible curves; a flat section on a connected normal curve vanishing at a point vanishes identically). Hence $S_B = \bigcup\{\pi(\Gamma) : F|_\Gamma \equiv 0\}$, a finite union of images of closed sets under the proper map $\pi$. So it is closed. If everything is defined over $\overline{\mathbb{Q}}$, the irreducible components of $(W_B)_{\mathbb{C}}$ are base changes of the geometric components over $\overline{\mathbb{Q}}$, so their images are defined over $\overline{\mathbb{Q}}$. $\square$

**Corollary B1 (one generic point suffices). PROVED.** Over $\overline{\mathbb{Q}}$: call $t_0\in S(\mathbb{C})$ *$\overline{\mathbb{Q}}$-generic* if $\operatorname{trdeg}_{\overline{\mathbb{Q}}}\overline{\mathbb{Q}}(t_0) = \dim S$, equivalently if $t_0$ lies in no proper closed subset defined over $\overline{\mathbb{Q}}$. If $w_{t_0}$ is algebraic, then $S_B = S$ for $B = D(t_0)$. So **$D \le B$ on every fibre**, special fibres included.

*Proof.* $t_0 \in S_B$, and $S_B$ is closed and defined over $\overline{\mathbb{Q}}$, so it is not proper. $\square$

For a general $k_0$, the same holds with "$k_0$-generic". In particular it holds for very general $t_0$ in the usual sense, which is the classical statement (countability of algebraicity loci; see Voisin, *Hodge theory and complex algebraic geometry II*, and Voisin, Open problems 2016, §4.2; used by Markman as the globalisation step). B1 sharpens it: genericity is needed only over the field of definition, not over $\mathbb{C}$.

**Corollary B2 (bounded-degree density principle). PROVED.** Let $T \subseteq S(\mathbb{C})$ be any of the following: (i) a Zariski-dense set with $\sup_T D < \infty$; (ii) an analytically dense set with $\sup_T D < \infty$; (iii) a set of positive Lebesgue measure, or a non-meagre set, with $D < \infty$ on $T$ (no bound assumed). Then $S_B = S$ for some $B$, so $w$ is algebraic on every fibre with complexity $\le B$.

*Proof.* (i) $S_B \supseteq T$ and $S_B$ is closed. (ii) Analytic density implies Zariski density. (iii) $T \subseteq \bigcup_B S_B$ is a countable union, so some $S_B$ has positive measure (or is non-meagre). Proper subvarieties are null and nowhere dense. $\square$

**Corollary B3 (sub-local-system version). PROVED.** Let $\mathbb{U}\subseteq\mathbb{V}$ be a sub-local system and $T$ Zariski dense such that each $t\in T$ carries a witness of complexity $\le B$ for some nonzero class in $\mathbb{U}_t$. Then at a $k_0$-generic point $\mathbb{U}_{t_0}$ contains a nonzero algebraic class. *Proof.* The same argument with $F$ replaced by the condition "$\mathrm{cl}(Z^+)-\mathrm{cl}(Z^-) \in \pi^*\mathbb{U}$ and $\ne 0$". Both properties are constant on irreducible components by flatness. $\square$

**Corollary B4 (Hodge-locus escape). PROVED.** If $w$ is not Hodge on all of $S$, then for every $B$ the set $S_B$ is a proper closed subvariety contained in the Hodge locus of $w$. So $D$ is unbounded on every Zariski-dense subset of $S_\infty$. Likewise, in B3, if the generic fibre has no nonzero Hodge class in $\mathbb{U}$, witness complexity is unbounded on every Zariski-dense set of points carrying algebraic classes in $\mathbb{U}$.

**Proposition B5 (what pointwise data cannot give: a formal barrier). PROVED.** Let $\mathcal{T}\subset S(\mathbb{C})$ be countable, for instance the CM points. There is an increasing sequence $Y_1\subseteq Y_2\subseteq\cdots$ of proper closed subsets defined over $\overline{\mathbb{Q}}$ with $\mathcal{T}\cap S(\overline{\mathbb{Q}}) \subseteq \bigcup Y_B$; take $Y_B$ to be the first $B$ points of an enumeration. So the formal properties that Theorem B supplies (closedness, definability over $\overline{\mathbb{Q}}$, monotonicity) together with pointwise algebraicity on a countable dense set of $\overline{\mathbb{Q}}$-points do not imply $S_\infty = S$.

Consequence: a method that proves generic algebraicity from algebraicity at countably many special points must add one of two things. It can add uniform degree control, which is necessary and sufficient by B2 and C. Or it can add a deformation mechanism (semiregularity, Buchweitz–Flenner), which gives algebraicity on a Euclidean open set and hence B2(iii). This sharpens the remark in `agent4_logic_obstructions.md` (§2.1, "Important subtlety", item 2), which is correct.

**Remark B6 (variational Hodge conjecture).** For $w$ Hodge on all of $S$, the variational Hodge conjecture for $(f,w)$ says $S_\infty \neq \emptyset \Rightarrow S_\infty = S$. Theorem B shows that what is unconditionally true is the bounded version: $S_B$ Zariski dense $\Rightarrow S_B = S$.

**Corollary B7 (generic HC in a $\overline{\mathbb{Q}}$-family is $\Sigma^0_1$). PROVED.** Let $(S, f, w)$ be explicitly given over a number field, with $w_s$ computable as a rational vector at $\overline{\mathbb{Q}}$-points $s$ (for example because $w$ is cut out by explicit algebraic correspondences, as for Weil classes). Then "$w$ is algebraic at a $\overline{\mathbb{Q}}$-generic point", equivalently "$\exists B\ S_B = S$", is equivalent to a $\Sigma^0_1$ sentence $\sigma$. Consequently, if it is true then $\sigma$ is provable in $\mathrm{PA}$ (indeed in $\mathrm{I}\Sigma_1$), so the generic statement is not independent of $\mathrm{ZFC}$ unless it is false.

*Proof.* Search over finite extensions $L$ of the function field $k(S)$, cycles $Z^\pm$ on $X_L$ with explicit equations, integers $m$, and a $\overline{\mathbb{Q}}$-point $u$ of a model $U'$ of $L$ lying over a point $s$ of the open set where the closures of $Z^\pm$ are flat (generic flatness). The check is: $\mathrm{cl}(Z^+_u)-\mathrm{cl}(Z^-_u) = m\,w_s$ exactly, which is decidable by (E2). If the search succeeds, Lemma 2.2(b) applied over $U'$ transports the identity to a $\overline{\mathbb{Q}}$-generic point. Conversely, if $w_{t_0}$ is algebraic at a $\overline{\mathbb{Q}}$-generic point, then $X_{t_0}\cong X_{\bar\eta}\otimes\mathbb{C}$. The finitely many components of the bounded cycle space of $X_{\bar\eta}$ are defined over $\overline{k(S)}$ and have points there (Lemma 2.2 with $S = \mathrm{pt}$ over $\overline{k(S)}$). Classes are constant on components, so a witness exists over a finite extension $L$, and the search finds it. $\Sigma^0_1$-completeness of $\mathrm{I}\Sigma_1$ gives the last claim. $\square$

---

## 3. Weil classes: generic HC is a uniform-degree statement on CM points

**Setting W.** $K = \mathbb{Q}(\sqrt{-d})$ is imaginary quadratic, $n\ge2$, and $\delta \in \mathbb{Q}^\times/N(K^\times)$. Let $(V,H)$ be a $2n$-dimensional $K$-Hermitian space of signature $(n,n)$ and discriminant $\delta$, $G = U(V,H)$, and $\mathfrak{D}$ the Hermitian symmetric domain of $G(\mathbb{R})\cong U(n,n)$. Let $S^0 = \Gamma\backslash\mathfrak{D}$ be a connected component of the Shimura variety of polarized abelian $2n$-folds of Weil type $(K,\delta)$, with $\Gamma$ torsion-free (level $\ge 3$), and $f : \mathcal{A}\to S^0$ the universal family. This is smooth projective over a smooth quasi-projective base, and everything is defined over a number field (canonical models). The **Weil classes** $\mathbb{W}_t = \wedge^{2n}_K H^1(A_t,\mathbb{Q}) \subset H^{2n}(A_t,\mathbb{Q})$ form a rank-2 sub-local system, Hodge on every fibre (Weil 1977). The $K$-action is by the correspondences $\iota(\sqrt{-d})^*$, so $\mathbb{W}_t$ is computable at $\overline{\mathbb{Q}}$-points by (E2).

**Lemma C0. PROVED.**
(a) After a finite étale base change $S'\to S^0$, $\mathbb{W}$ is trivial, so a $\mathbb{Q}$-basis $w_1, w_2$ consists of flat sections.
(b) For each $t$, $\mathrm{Alg}^n(A_t) \cap \mathbb{W}_t$ is a $K$-subspace, so it is $0$ or $\mathbb{W}_t$.
(c) $S^0$ contains a point $x_0$ with $A_{x_0}$ isogenous to $E^{2n}$, where $E$ has CM by $O_K$. The set $T_E$ of points isogenous to $A_{x_0}$ compatibly with the $K$-action is dense in the analytic topology. On every $t\in T_E$ the Hodge ring of $A_t$ is generated by divisors, so $\mathbb{W}_t\subseteq\mathrm{Alg}^n(A_t)$ and $D(t)<\infty$.

*Proof.* (a) $\gamma\in\Gamma$ acts $K$-linearly and unitarily on $H^1$, preserving a lattice, so it acts on the $K$-line $\mathbb{W}$ by $\det_K\gamma$. This is a unit of an order in $O_K$ with $\det\gamma\,\overline{\det\gamma}=1$, hence a root of unity of order dividing 4 or 6. So the monodromy on $\mathbb{W}$ is finite; pass to the kernel.

(b) $\iota(K)$ acts by algebraic correspondences, which preserve $\mathrm{Alg}$, and $\mathbb{W}_t$ is a 1-dimensional $K$-space.

(c) Let $K$ act on $E^{2n}$ through the CM action on factors $1..n$ and through its conjugate on factors $n+1..2n$. Then the signature is $(n,n)$. The product of positive multiples $a_jE_0$ of the standard Riemann form on the factors corresponds to the Hermitian form $\mathrm{diag}(a_1..a_n,-a_{n+1}..-a_{2n})$, $a_j\in\mathbb{Q}_{>0}$. By Landherr's theorem every signature-$(n,n)$ Hermitian form with the given discriminant is isometric to such a diagonal form, so the point lies in the family for every admissible $\delta$. For density: $G$ is connected, so $G(\mathbb{Q})\cap G(\mathbb{R})^+$ is dense in $G(\mathbb{R})^+$ (real approximation for connected groups; Platonov–Rapinchuk, Ch. 7). For $g$ in it, the Hodge structure $g\cdot x_0$ on the same rational space is isomorphic to that of $x_0$ via the $K$-linear rational map $g$, i.e. $A_{g x_0}$ is $K$-isogenous to $A_{x_0}$. So $T_E \supseteq$ image of $G(\mathbb{Q})^+x_0$, which is dense in $\Gamma\backslash\mathfrak{D}$. The Hodge ring of $E^{m}$ with $E$ CM is generated by divisor classes (Murasaki; Imai). Isogenies identify rational Hodge rings and preserve algebraic classes ($\phi_*\phi^* = \deg\phi$). Divisor classes are algebraic. $\square$

Let $D(t)$ be the least complexity of a witness for a nonzero element of $\mathbb{W}_t$. By C0(b), $D(t) < \infty$ iff all of $\mathbb{W}_t$ is algebraic. (A witness for one nonzero $v\in\mathbb{W}_t$ does not by itself bound the complexity of a fixed flat basis vector $w_{i,t}$. The coordinates of $w_{i,t}$ in the basis $v, \iota(\sqrt{-d})^*v$ can have unbounded denominators. The proof below goes through B3 for this reason.)

**Theorem C (Weil reduction). PROVED.** In Setting W the following are equivalent:
1. HC holds for the Weil classes of $A_{t_0}$ for one $\overline{\mathbb{Q}}$-generic (equivalently one very general) $t_0\in S^0$;
2. HC holds for the Weil classes on every member of the family, with **one** bound: $\exists B\ \forall t\in S^0\ D(t)\le B$;
3. $\sup_{t\in T}D(t)<\infty$ for some Zariski-dense $T\subseteq S^0$;
4. $\sup_{t\in T_E}D(t)<\infty$, where $T_E$ is the dense $E^{2n}$-isogeny class of C0(c), on which $D$ is finite;
5. there exist $B$ and a set $\mathcal{T}$ of CM points with $D\le B$ on $\mathcal{T}$, where $\mathcal{T}$ is not contained in any finite union of proper special subvarieties of $S^0$;
6. the $\Sigma^0_1$ sentence of B7 for $(S', f, \mathbb{W})$ holds.

*Proof.* (1⇒2) Apply B1 to the flat sections $w_1, w_2$ on $S'$. This gives one $B$ bounding $D_{A_t}(w_{i,t})$ for $i=1,2$ and all $t$, hence also $D(t)\le B$. The images of the closed sets $S_B$ under the finite map $S'\to S^0$ are closed. (2⇒4⇒3) $T_E$ is analytically dense, hence Zariski dense. (3⇒1) Apply B3 with $\mathbb{U} = \mathbb{W}$ on $S'$: some nonzero Weil class is algebraic at a generic point, and then all are by C0(b). (2⇒5) Take all CM points. (5⇒3) By André–Oort for $\mathcal{A}_g$ (Tsimerman; Pila–Shankar–Tsimerman), the Zariski closure of $\mathcal{T}$ in the Shimura subvariety $S^0$ is a finite union of special subvarieties. By hypothesis one of them is $S^0$, so $\mathcal{T}$ is Zariski dense. (1⇔6) This is B7. $\square$

**Corollary C1 (failure would be rigidly confined). PROVED.** If generic HC fails for Weil classes of type $(n,K,\delta)$, then for every $B$ the CM points carrying a Weil witness of complexity $\le B$ lie in a finite union of proper special subvarieties (André–Oort). In particular along every sequence in $T_E$ that eventually leaves every proper special subvariety, the minimal witness complexity tends to infinity.

**Corollary C2 (uniform bounds where HC is known). PROVED, given Markman's theorems.**
(a) For every $(K,\delta)$ there is a constant $B_{2,K,\delta}$ such that every Weil class on every polarized abelian fourfold of Weil type $(K,\delta)$ satisfies $m\,w = [Z^+]-[Z^-]$ with $m,\deg Z^\pm\le B_{2,K,\delta}$. This covers every CM point and the whole Hecke orbit $T_E$.
(b) The same holds for sixfolds of Weil type with discriminant $-1$, constant $B_{3,K,-1}$.

*Proof.* Markman (2502.03415, Thm on algebraicity and its corollary) proves HC for these families. Then apply C (1⇒2). $\square$

The constants are not effective: the proof passes through countability.

**Remark C3 (what C2 says about the "CM witness escape").** The repository's hodge/ programme (`hodge_reports__r11_a4_ordinary_cm_lift_escape.md`, Thm 3.1) shows that cycles built from exotic endomorphisms at CM or ordinary-reduction points have degrees tending to infinity. C2 shows that this is a property of that construction class, not of minimal witnesses: in the fourfold case the minimal witnesses are uniformly bounded on all CM points. Status: **RELATIVIZED** (instrument: witnesses built from endomorphisms; escaped by minimal witnesses, which are uniformly bounded whenever generic HC holds). r11's "uniformity gap" equivalence is the mod-$p$ counterpart of C (2⇔5). The characteristic-0 version above needs neither canonical lifts nor any CM-point Hodge conjecture input, because C0(c) supplies the special-point algebraicity unconditionally.

**Remark C4 (what is known at special points, and what the uniform question reduces to).**
- Deligne (1982): Weil classes are absolutely Hodge; André (1996): motivated.
- Algebraic at: $T_E$ (C0(c), divisor-generated); Fermat- and CM-type cases (Shioda; Aoki); the fourfold families (Schoen for $K=\mathbb{Q}(\sqrt{-3}),\mathbb{Q}(i)$ with special discriminants; van Geemen; Markman in general); discriminant $-1$ sixfolds (Markman).
- What is left, per C(4): a bound on witnesses for $\mathbb{W}$ on $A_{gx_0}$, $g\in G(\mathbb{Q})^+$, that is uniform in $g$. Transporting the divisor-product witness from $E^{2n}$ along the isogeny $\phi_g$ gives degree $\deg_{\Theta}(\phi_{g*}Z_0) = Z_0\cdot(\phi_g^*\Theta)^{n}$. This grows with the isogeny degree, so the naive witness is never uniform. A uniform witness must come from a construction that does not depend on the isogeny. The secant-sheaf construction is one such: it gives a cycle family over the whole base, which is exactly condition 2. **REDUCED**: generic Weil HC for $(n,K,\delta)$ is equivalent to "Weil witnesses on the $K$-isogeny class of $E^{2n}$ (with signature $(n,n)$ structure) have bounded complexity".
- Combined with the degeneration mechanism (Schoen 1998, Prop. 10; used by Markman), the non-split sixfold cases are implied by condition 4 for split eightfolds. CONDITIONAL on that mechanism as written in the cited sources; not re-proved here.

---

## 4. The Turing ladder: HC versus computable Hodge ranks versus computable witness bounds

Let $\mathcal{C}$ be a computable class of instances $(X,p)$ over $\overline{\mathbb{Q}}$ (§0.2). Write $\mathrm{HC}_{\mathcal{C}}$ for HC on all of $\mathcal{C}$.

**Theorem D1. PROVED.** Unconditionally: $a^p \equiv_T \beta^p_{\mathrm{alg}}$ on $\mathcal{C}$; $\mathrm{Alg}_{\mathcal{C}}\le_T a^p$; and $a^p$ is lower semicomputable.
*Proof.* Given $a(X)$, find the least $B$ with $\dim\operatorname{span}C_B(X) = a(X)$; this is $\beta_{\mathrm{alg}}$, and then decide $\alpha\in\mathrm{Alg}$ by linear algebra against $C_B$. Given $\beta_{\mathrm{alg}}$, compute $a = \dim\operatorname{span}C_{\beta_{\mathrm{alg}}}$. Lower semicomputability is A1(ii). $\square$

**Theorem D2. PROVED.** $\mathrm{HC}_{\mathcal{C}}\iff a^p = r^p$ on $\mathcal{C}$ $\iff \beta^p<\infty$ on $\mathcal{C}$. Under $\mathrm{HC}_{\mathcal{C}}$, $\mathrm{Hdg}_{\mathcal{C}}$ is decidable ($\Sigma^0_1\cap\Pi^0_1$) and $\beta^p\equiv_T r^p\equiv_T a^p$.

**Theorem D3 (the exact equivalence). PROVED.** The following are equivalent:
(i) $\beta^p$ is total and computable on $\mathcal{C}$;
(ii) $\beta^p$ is bounded by a computable function on $\mathcal{C}$;
(iii) $\mathrm{HC}_{\mathcal{C}}$ holds and $r^p$ is computable on $\mathcal{C}$;
(iv) $\mathrm{HC}_{\mathcal{C}}$ holds and $r^p$ is upper semicomputable on $\mathcal{C}$.
*Proof.* (i⇒ii) is trivial. (ii⇒iii): $\beta<\infty$ gives HC, and $r = \dim\operatorname{span}C_{f(X)}$. (iii⇒iv) is trivial. (iv⇒i): under HC, $r = a$ is lower semicomputable (D1), so with (iv) it is computable; then $\beta$ is the least $B$ with $\dim\operatorname{span}C_B = r$. $\square$

So, answering the question posed: "HC on $\mathcal{C}$" is **not** shown equivalent to "Hodge rank computable on $\mathcal{C}$" in either direction. HC alone gives only lower semicomputability of $r$ (Proposition A2 shows decidability of membership is not enough). Computability of $r$ alone gives only that each instance of HC is $\Sigma^0_1$. "Witness degree computably bounded on $\mathcal{C}$" **is** equivalent to HC on $\mathcal{C}$ plus an upper semicomputation of the Hodge rank. The precise obstruction separating HC from effective HC is a $\Sigma^0_1$ certificate for "$\dim\mathrm{Hdg}^p\le k$". The only unconditional sources known are $\ell$-adic (Lemma A4.0, sharp under Mumford–Tate equality) and real-analytic (sharp only when $r=h^{p,p}$).

**Corollary D4. PROVED.** $\beta^1$ is computable on abelian varieties and on K3 surfaces over $\overline{\mathbb{Q}}$ (A4.1, A4.2). For $p\ge 1$, $\beta^p$ is computable on any class of abelian varieties on which both HC and degree-$p$ Mumford–Tate equality hold. Example: abelian varieties of dimension $\le 5$ satisfying degree-$p$ Mumford–Tate equality, using HC in dimension $\le 5$ from Markman 2509.23403 together with Tankeev and Moonen–Zarhin. For general $X$: $\beta^1$ computable $\iff\rho$ computable, which is OPEN.

**Corollary D5 (families: the strongest form). PROVED.** For a $\overline{\mathbb{Q}}$-family with a flat Hodge section, or a local system of Hodge classes such as the Weil classes, HC on the family is equivalent to $\beta$ being bounded by a **constant** on the family (B1). It is a $\Sigma^0_1$ sentence (B7), and needs no Hodge-rank information.

### 4.1 Squaring with the repository's uncomputable-witness-degree theorem

`agent4_logic_obstructions.md`, Thm 3.1 takes $A'_e = E_i\times E'_e$, $E'_e = \mathbb{C}/(\mathbb{Z}+i\tau_e\mathbb{Z})$, $\tau_e\in\{1, 1+2^{-s}\}$, and shows that the minimal isogeny degree $N_e$ is not computably bounded. The computation in the report is correct. By the conductor argument, $E'_e$ has CM by the order of conductor $2^s(2^s+1)$ when $e$ halts at $s$, so $N_e\ge 2^s(2^s+1)$. It reconciles with B and D as follows.

**Proposition D6. PROVED.**
(a) *Not a family.* The $A'_e$ lie in the Noether–Lefschetz locus of the algebraic family $E_i\times E_\tau$ over the modular curve, whose generic Picard number is 2. "Constant rank 4" holds only on the chosen countable set. The cross part $\mathbb{U} = H^1(E_i)\otimes H^1(E_\tau)$ has no nonzero generic Hodge class. By B4/B3, the complexity of isogeny witnesses is unbounded on every infinite set of such points, because an infinite subset of a curve is Zariski dense. Unboundedness is therefore forced by geometry; uncomputability is an additional, presentation-level phenomenon.
(b) *Artefact of the presentation.* $e\mapsto j(E'_e)$ is not computable as an algebraic number. Otherwise $N_e = \min\{N : \Phi_N(1728, j(E'_e)) = 0\}$ would be computable: the minimal isogeny is cyclic (its kernel contains no $E[k]$, $k>1$), $\Phi_N$ is the modular polynomial, and existence is guaranteed since $\tau_e\in\mathbb{Q}$. Over $\overline{\mathbb{Q}}$-codes, D4 makes $\beta^1$ computable on all abelian surfaces.
(c) *Why D3 fails over period codes.* Over computable-period codes, $C_B(X)$ is not computable (witness verification is $\Pi^0_1$, so $\mathrm{Alg}$ is not $\Sigma^0_1$). The example has HC true and $r\equiv 4$ computable, yet $\beta$ uncomputable. This is exactly (iii)⇏(i) once the $\Sigma^0_1$-ness of $\mathrm{Alg}$ is lost.

Status: the theorem is correct, but the label "constant-rank algebraic family" is a **misnomer**. As an obstacle to HC it is an **ARTEFACT** of period-coded input; it is erased over $\overline{\mathbb{Q}}$-codes.

---

## 5. Obstacles: status after this package

| Obstacle | Type | Erased by |
|---|---|---|
| "Need $\dim\mathrm{Hdg}$ to make HC $\Sigma^0_1$" | REDUCED for families (removed for the Weil frontier) | B7, D5: generic HC in any $\overline{\mathbb{Q}}$-family with flat Hodge sections is $\Sigma^0_1$ outright |
| CM-point gap (pointwise algebraicity at countably many special points does not propagate) | GENUINE for the instrument "pointwise special-point algebraicity" (B5); REDUCED overall | C: generic HC $\iff$ uniform witness bound on the dense $E^{2n}$-isogeny class, with no CM-point HC input |
| CM witness escape (endomorphism-built cycles have degree $\to\infty$) | RELATIVIZED to endomorphism-built witnesses | C2: minimal witnesses uniformly bounded for all fourfold and disc $-1$ sixfold families |
| Uncomputable witness degrees on "constant-rank families" | ARTEFACT (period codes; not a family) | D6 |
| "Hdg = Mot ⇒ Hodge rank computable" (repo census) | Claim unproved (algorithm wrong) | A3; corrected statement A4.3 |
| Variational Hodge conjecture | OPEN; bounded version PROVED | B2, Remark B6 |
| ZFC-independence of frontier cases | KILLED unless false | B7 |
| Effective (computable) value of the uniform bounds | OPEN | none |
