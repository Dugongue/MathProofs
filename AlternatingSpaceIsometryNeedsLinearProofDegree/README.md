# Algebraic proof complexity in characteristic p and beyond modules: alternating matrix space isometry needs linear degree, and diagonal-idempotent conjugacy has degree exactly of order p

## Headline

**Theorem 3.** Over every field, the He–Qiao reduction from graph isomorphism to alternating matrix space isometry is a low-degree polynomial calculus (PC) reduction: a $(1,2)$-reduction to the subspace form and a $(2,4)$-reduction to the bilinear-map (pseudo-isometry) form. Hence, over every field, there are pairs of $n\times n$ alternating matrix spaces of dimension $O(n)$ whose non-isometry needs PC degree $\Omega(n)$. Over $\mathbb F_p$ with $p$ odd, this is a linear PC degree lower bound for isomorphism of class-2, exponent-$p$ groups given by their Baer bilinear maps.

Combined with the constant-degree refutations for every quiver representation isomorphism problem and for matrix congruence in characteristic 0 (the repository note ConstantDegreeRefutationsForMatrixConjugacyAndCongruence), this separates alternating space isometry from all module problems in PC degree. A single alternating form needs degree $O(1)$; a space of $\Theta(n)$ alternating forms needs $\Omega(n)$.

**Theorem 1.** In characteristic $p$ we pin down the Nullstellensatz (NS) degree of the onto functional pigeonhole principle when $v_p(m-n)=1$: it is exactly $\min(p,\min(m,n)+1)$. **Corollary 2.** Conjugacy of the diagonal idempotents $I_m\oplus0_n$ and $0_m\oplus I_n$ therefore has NS degree $\Theta(p)$, uniformly in the matrix size. The exact form of the earlier conjecture, degree $\min(p^{v_p(m-n)},\min(m,n))$, fails at small sizes (enumeration).

Status: informal write-up for review, not independently audited. Theorem 3 is a careful verification on top of He–Qiao, Berkholz–Grohe and the BGIP reduction lemma rather than a new technique. Theorem 1 is sharp when $v_p(m-n)=1$; the regime $v_p(m-n)\ge2$ stays open.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | NS degree $R$ of $\mathrm{ontoFPHP}^m_n$ over a field of characteristic $p$, with $p\mid m-n\neq0$, $a=v_p(m-n)$, $s=\min(m,n)$: $\min(s+1,p)\le R\le\min(s+1,p^a)$, and $R\le s$ when $s\ge p$. Hence $R=s+1$ if $s<p$; $R=\min(s+1,p)$ if $a=1$; $R=p$ if $s=p$. (If $p\nmid m-n$ then $R=1$.) | PROVED |
| 2 | Conjugacy, equivalence with inverses and symmetric congruence of $I_m\oplus0_n$ versus $0_m\oplus I_n$ in characteristic $p$, $p\mid m-n$: NS degree $\ge R-1\ge\min(s,p-1)$. For conjugacy and equivalence it is also $\le\min(4p^a,2s+2)$. So it is $\Theta(p)$ when $v_p(m-n)=1$ and $s\ge p-1$. | PROVED |
| 3 | Over every field, $\mathrm{GI}(G,H)$ is $(1,2)$-reducible to $\mathrm{AMSI}_{\rm sub}(A_G,A_H)$ and $(2,4)$-reducible to $\mathrm{AMSI}_{\rm bil}(A_G,A_H)$. Hence both need PC degree $\Omega(n)$ on $n\times n$ spaces of dimension $O(n)$ ($O(n^2)$ variables). | PROVED (given the cited Berkholz–Grohe lower bound) |
| 4 | Separation: in characteristic 0, no $(d_1,d_2)$ PC reduction with $\max(d_2,6d_1)=o(n)$ maps the hard instances of item 3 to quiver-representation isomorphism or to matrix congruence. | PROVED (from 3 and the repository note) |
| 5 | The exact-threshold conjecture "$R=\min(p^a,s)$ for $s\ge p$" is false: in characteristic 3, $R(\mathrm{ontoFPHP}^{13}_4)=3<4$; in characteristic 2, $R(\mathrm{ontoFPHP}^{14}_6)=4<6$ and $R(\mathrm{ontoFPHP}^{15}_7)=5$. | Enumeration-only (exact linear algebra); see below |
| 6 | Asymptotic form: is $R=\Omega(\min(p^{a},s))$ when $a\ge2$? | OPEN (data: $R$ reaches $5>p^{a-1}$ for $p=2$, $a=3$) |

### Conventions

$F$ is a field. A Nullstellensatz (NS) refutation of a system $\mathcal S$ is an identity $1=\sum_k g_kf_k$ with $f_k\in\mathcal S$. Its degree is $\max_k\deg(g_kf_k)$. PC degree is defined as in Galesi, Grochow, Pitassi and She, *On the algebraic proof complexity of Tensor Isomorphism* (arXiv 2305.19320, hereafter GGPS). $(d_1,d_2)$-reductions are those of GGPS Definition 2.1. Their Lemma 2.2, taken from Buss–Grigoriev–Impagliazzo–Pitassi, says the following: if $P$ is $(d_1,d_2)$-reducible to $Q$ and $Q$ has a degree-$d$ PC refutation, then $P$ has a PC refutation of degree $\max(d_2,d_1d)$.

$\mathrm{ontoFPHP}^m_n$ has pigeons $i\in[m]$, holes $j\in[n]$, variables $x_{ij}$, and axioms:

* $x_{ij}^2-x_{ij}$;
* $\sum_jx_{ij}-1$ (pigeon axioms) and $\sum_ix_{ij}-1$ (hole axioms);
* $x_{ij}x_{ij'}$ for $j\ne j'$, and $x_{ij}x_{i'j}$ for $i\ne i'$.

A *matching* $\rho$ is a set of pairs $(i,j)$ with distinct pigeons and distinct holes. Write $x_\rho=\prod_{(i,j)\in\rho}x_{ij}$. Swapping pigeons and holes maps the system to $\mathrm{ontoFPHP}^n_m$, so we may assume $m>n$ and write $s=n$, $\delta=m-n$.

### Item 1. Onto-FPHP in characteristic p (PROVED)

**Lemma 1.1 (designs).** $\mathrm{ontoFPHP}^m_n$ has no NS refutation of degree $\le d$ if and only if there is a function $E$ from matchings of size $\le d$ to $F$ with $E(\emptyset)=1$ such that the following holds for every matching $\rho$ with $|\rho|\le d-1$:

* (P) for each pigeon $i\notin\operatorname{dom}\rho$: $\sum_{j\notin\operatorname{im}\rho}E(\rho+(i,j))=E(\rho)$;
* (H) for each hole $j\notin\operatorname{im}\rho$: $\sum_{i\notin\operatorname{dom}\rho}E(\rho+(i,j))=E(\rho)$.

We call such an $E$ a *degree-$d$ design*.

*Proof.* Let $W_d$ be the span of all $uf$ with $u$ a monomial, $f$ an axiom and $\deg(uf)\le d$. A refutation of degree $\le d$ exists iff $1\in W_d$. Equivalently, it fails to exist iff some linear functional $\Lambda$ on polynomials of degree $\le d$ vanishes on $W_d$ and has $\Lambda(1)=1$.

Given such a $\Lambda$, the Boolean axioms force $\Lambda(u)=\Lambda(\bar u)$, where $\bar u$ is the multilinearization. A multilinear monomial of degree $\le d$ that is not a matching contains a pair $x_{ij}x_{ij'}$ or $x_{ij}x_{i'j}$, so it is a monomial multiple of an axiom of degree $\le d$, and $\Lambda$ vanishes on it. Now take $\rho$ a matching with $|\rho|\le d-1$ and $i\notin\operatorname{dom}\rho$. Then $x_\rho(\sum_jx_{ij}-1)\in W_d$. The terms with $j\in\operatorname{im}\rho$ are non-matchings, so (P) holds for $E(\rho):=\Lambda(x_\rho)$. (H) holds in the same way.

Conversely, given $E$, put $\Lambda(u)=E(\bar u)$ if $\bar u$ is a matching and $0$ otherwise. We check $\Lambda(uf)=0$ for every monomial $u$ and axiom $f$ with $\deg uf\le d$:

* Boolean axioms: $u(x^2-x)$ has two terms with the same multilinearization.
* Functionality and injectivity axioms: $\overline{u\,x_{ij}x_{ij'}}$ is never a matching.
* Pigeon axiom $u(\sum_jx_{ij}-1)$ with $\rho=\bar u$, $|\rho|\le d-1$. If $\rho$ is not a matching, every term vanishes. If $i\in\operatorname{dom}\rho$, only $j=\rho(i)$ survives and gives $E(\rho)-E(\rho)$. If $i\notin\operatorname{dom}\rho$, the condition is exactly (P).
* Hole axioms: the same, with (H). ∎

**Lemma 1.2 (padding).** A degree-$d$ design for $(m,n)$ yields a degree-$d$ design for $(m+c,n+c)$, for every $c\ge0$.

*Proof.* Add pigeons $C_A$ and holes $C_B$ with a fixed bijection $\beta:C_A\to C_B$. Put $E'(\rho)=E(\rho\cap([m]\times[n]))$ if every other pair of $\rho$ lies in $\beta$, and $E'(\rho)=0$ otherwise.

* (P) at a new pigeon $a$: the only admissible hole is $\beta(a)$. It is free, because only $a$ can occupy it, so the sum is $E'(\rho)$.
* (P) at an old pigeon: only old holes are admissible, and the sum is $E$'s condition (P) at $\rho\cap([m]\times[n])$, a matching of size $\le|\rho|\le d-1$.
* (H) is symmetric. ∎

**Lemma 1.3 (symmetric design).** If $n\le p-1$ and $p\mid\delta$, then $c_k=1/(n)_k$, where $(n)_k=n(n-1)\cdots(n-k+1)$, defines a degree-$n$ design $E(\rho)=c_{|\rho|}$.

*Proof.* Each $(n)_k$ with $k\le n$ is a product of integers in $[1,p-1]$, so it is invertible in $F$. For $|\rho|=k\le n-1$:

* (P) reads $(n-k)c_{k+1}=c_k$, which is true.
* (H) reads $(m-k)c_{k+1}=c_k$, and $m-k=n-k+\delta\equiv n-k$. ∎

**Lemma 1.4 (three refutations).** Let $p\mid\delta$, $\delta>0$, $a=v_p(\delta)$.

* (a) There is a refutation of degree $n+1$.
* (b) There is a refutation of degree $p^a$.
* (c) If $n\ge p$, there is a refutation of degree $n$.

*Proof.*

(a) Fix any set $S$ of $n+1$ pigeons. By telescoping, $\prod_{i\in S}(\sum_jx_{ij})-1$ is a combination of pigeon axioms in degree $n+1$. Every monomial of $\prod_{i\in S}(\sum_jx_{ij})$ maps $n+1$ pigeons into $n$ holes, so it contains some $x_{ij}x_{i'j}$. Hence $1$ is in the degree-$(n+1)$ span.

(b) Let $k=p^a$ and $e_k=\sum_{|\rho|=k}x_\rho$, summed over matchings.

* *Pigeon side.* $\sum_{|S|=k}\prod_{i\in S}(\sum_jx_{ij})\equiv\binom mk$ in degree $k$, by the pigeon axioms. Expanding the left side, the non-injective terms are multiples of $x_{ij}x_{i'j}$, and the injective terms are exactly the $k$-matchings, each once. So $e_k\equiv\binom mk$.
* *Hole side.* Symmetrically, $e_k\equiv\binom nk$. When $k>n$, both $e_k$ and the hole-side sum are empty, so this still holds with $\binom nk=0$.

Hence $\binom mk-\binom nk\equiv0$ in degree $k$. In base $p$, $m$ and $n$ agree below digit $a$ and differ at digit $a$, because $m-n=p^au$ with $p\nmid u$ and there is no carry into position $a$. Lucas' theorem gives $\binom m{p^a}-\binom n{p^a}\equiv m_a-n_a\not\equiv0\pmod p$.

(c) Let $\sigma$ be any $(n-1)$-matching, $j^*$ its free hole, and $i$ a free pigeon. In $x_\sigma(\sum_jx_{ij}-1)$, every term with $j\in\operatorname{im}\sigma$ is a multiple of an injectivity axiom. So
$$x_{\sigma+(i,j^*)}\equiv x_\sigma\quad\text{in degree }n.$$
Consequently, two $n$-matchings that differ by moving one hole to a currently free pigeon are congruent, since both are $\equiv x_\sigma$ for the common $(n-1)$-matching.

These moves connect all $n$-matchings when $m>n$. To go from $f$ to $f'$, regarded as injections from holes to pigeons, pick a hole $j$ with $f(j)\neq f'(j)$.

* If $f'(j)$ is free in $f$, move $j$ there.
* Otherwise $f'(j)=f(j_2)$ for a hole $j_2$ with $f(j_2)\neq f'(j_2)$. Move $j_2$ to some free pigeon, which exists because $m>n$. Then move $j$.

The number of holes where $f$ and $f'$ disagree drops by at least one. So every $n$-matching is $\equiv x_{\sigma_0}$ for one fixed $\sigma_0$, in degree $n$.

On the hole side, $\prod_j(\sum_ix_{ij})\equiv1$ in degree $n$. Its non-injective terms vanish by the functionality axioms, and the injective terms are the $(m)_n$ $n$-matchings. Hence $1\equiv(m)_n\,x_{\sigma_0}$. Since $(m)_n$ is a product of $n\ge p$ consecutive integers, $p\mid(m)_n$, and $1\equiv0$ in degree $n$. ∎

**Theorem 1.** Let $\operatorname{char}F=p$, $p\mid m-n\neq0$, $a=v_p(m-n)$, $s=\min(m,n)$. The NS degree $R$ of $\mathrm{ontoFPHP}^m_n$ satisfies
$$\min(s+1,p)\ \le\ R\ \le\ \min(s+1,p^a),\qquad\text{and } R\le s \text{ if } s\ge p .$$
In particular:

* $R=s+1$ if $s\le p-1$;
* $R=\min(s+1,p)$ if $a=1$;
* $R=p$ if $s=p$.

If $p\nmid m-n$ (or $\operatorname{char}F=0$), then $R=1$: summing all pigeon axioms minus all hole axioms gives $n-m$.

*Proof.* Assume $m>n$, so $s=n$.

*Lower bound.* Put $n'=\min(n,p-1)$. Lemma 1.3 gives a degree-$n'$ design for $(n'+\delta,n')$, and Lemma 1.2 with $c=n-n'$ lifts it to $(m,n)$. By Lemma 1.1 there is no refutation of degree $\le n'$, so $R\ge n'+1=\min(s+1,p)$.

*Upper bounds.* These are Lemma 1.4.

*Special cases.*

* If $s<p$: $R=s+1$.
* If $a=1$ and $s\ge p$: $p\le R\le p$.
* If $s=p$: $R\ge p$ and $R\le s=p$. ∎

### Item 2. Conjugacy of diagonal idempotents in characteristic p (PROVED)

**Corollary 2.** Let $\operatorname{char}F=p$, $p\mid m-n\neq0$, $a=v_p(m-n)$, $s=\min(m,n)$, $N=I_m\oplus0_n$ and $N'=0_m\oplus I_n$. Consider the GGPS systems for conjugacy ($XN=N'X$, $XX'=X'X=I$), for equivalence with inverses, and for congruence $XNX^{\mathsf T}=N'$. Each has NS degree $\ge R-1\ge\min(s,p-1)$. Conjugacy and equivalence also have NS degree $\le\min(4p^a,2s+2)$. In particular, when $v_p(m-n)=1$ and $s\ge p-1$, the NS degree of conjugacy lies in $[p-1,4p]$, whatever the size $m+n$.

*Proof.*

*Lower bound.* The repository note ConstantDegreeRefutationsForMatrixConjugacyAndCongruence, Theorem D, gives a $(1,2)$-reduction from $\mathrm{ontoFPHP}^m_n$ to each system. The substituted variables are $x_{ij}$ or $0$, and every substituted axiom $q(\phi)$ is derived from the onto-FPHP axioms as $\sum h_\ell f_\ell$ with $\deg(h_\ell f_\ell)\le2$.

Take a degree-$D$ NS refutation $1=\sum g_kq_k$ and substitute. When $\deg q_k\ge1$ we have $\deg g_k\le D-1$, so each term has degree $\le D+1$. When $\deg q_k=2$ we have $\deg g_k\le D-2$, so each term has degree $\le D$. Hence $R\le D+1$, and Theorem 1 gives the bound.

*Upper bound.* Use Theorem C of the same note, with $e=1$ and the distinguishing module $F[x]/(x)$. Its rank difference is $\pm(m-n)$, so the degree is $\le\min(4p^{a}+e-1,\,2s+e+1)=\min(4p^a,2s+2)$. ∎

This answers Open Question 1 of that note when $v_p(m-n)=1$: the NS degree is $\Theta(\min(p,s))$. In characteristic 0 the same instances have degree $\le4$ (Theorem A there).

### Item 3. Alternating matrix space isometry needs linear PC degree (PROVED)

**Setting.**

* *Graph isomorphism system.* $\mathrm{GI}(G,H)$ is the system of GGPS Definition 5.1, which is the one Berkholz and Grohe use. For graphs $G,H$ on $[n]$ it has variables $z_{ik}$ (vertex $i$ of $G$ goes to vertex $k$ of $H$), Boolean axioms $z_{ik}^2-z_{ik}$, row and column sums $\sum_kz_{ik}-1$ and $\sum_iz_{ik}-1$, and $z_{ik}z_{jl}$ whenever $(i,j)\mapsto(k,l)$ is not a local isomorphism. That is: $i=j$ but $k\neq l$; or $i\neq j$ but $k=l$; or exactly one of $\{i,j\}\in E(G)$, $\{k,l\}\in E(H)$ holds.
* *Alternating spaces of graphs.* For $e=\{i<j\}$ put $A_e=E_{ij}-E_{ji}$. Then $A_G=\operatorname{span}\{A_e:e\in E(G)\}$ is the alternating space of Tutte, Lovász and Baer.
* *Subspace form.* $\mathrm{AMSI}_{\rm sub}(G,H)$ has $n\times n$ variable matrices $T,T'$ with $TT'-I$, $T'T-I$, and, for every $\{i,j\}\in E(G)$ and every non-edge $\{k<l\}$ of $H$,
$$t_{ik}t_{jl}-t_{jk}t_{il}.$$
These say $T^{\mathsf T}A_GT\subseteq A_H$, because $(T^{\mathsf T}A_{\{ij\}}T)_{kl}=t_{ik}t_{jl}-t_{jk}t_{il}$.
* *Bilinear-map (pseudo-isometry) form.* $\mathrm{AMSI}_{\rm bil}(G,H)$ assumes $|E(G)|=|E(H)|=:m$. It adds $m\times m$ variable matrices $D,D'$ with $DD'-I$, $D'D-I$, and the entries of
$$T^{\mathsf T}A_eT-\sum_{f\in E(H)}D_{ef}A_f\qquad(e\in E(G)).$$
Over $\mathbb F_p$ with $p$ odd, this system is solvable iff the Baer groups $P_G$ and $P_H$ (class 2, exponent $p$) are isomorphic, since group isomorphism is pseudo-isometry of the bilinear maps (Baer; see Wilson).

**Correctness of the instances (He–Qiao).** For any field $F$, and graphs $G,H$ on $[n]$, the following hold. If some invertible $T$ over $F$ satisfies the $\mathrm{AMSI}_{\rm sub}$ equations, then $G\cong H$. And the bilinear maps of $G$ and $H$ are isomorphic iff $G\cong H$. (X. He and Y. Qiao, *On the Baer–Lovász–Tutte construction of groups from graphs*, arXiv 2003.07200, Observation 2.1, Proposition 2.2 and Proposition 1.2. Step 1 there and Proposition 2.2 are stated for an arbitrary field.) Apply this over $\overline F$. If $G\not\cong H$, both systems are unsatisfiable over $\overline F$.

**Theorem 3.** Over every field $F$:

* (i) $\mathrm{GI}(G,H)$ is $(1,2)$-reducible to $\mathrm{AMSI}_{\rm sub}(G,H)$;
* (ii) if $|E(G)|=|E(H)|$, $\mathrm{GI}(G,H)$ is $(2,4)$-reducible to $\mathrm{AMSI}_{\rm bil}(G,H)$;
* (iii) there are non-isomorphic bounded-degree graph pairs on $n$ vertices (the Berkholz–Grohe instances used in the proof of GGPS Theorem 5.2) for which $\mathrm{AMSI}_{\rm sub}$ needs PC degree $\Omega(n)$, and so does $\mathrm{AMSI}_{\rm bil}$ (at least $\Omega(n)/2$). These are $n\times n$ alternating spaces of dimension $O(n)$ with $O(n^2)$ variables.

*Proof.*

*The substitution.*

* $t_{ik}\mapsto z_{ik}$ and $t'_{ki}\mapsto z_{ik}$, i.e. $T\mapsto Z$ and $T'\mapsto Z^{\mathsf T}$; degree 1.
* For (ii), for $e=\{i<j\}\in E(G)$ and $f=\{k<l\}\in E(H)$: $D_{ef}\mapsto\delta_{ef}:=z_{ik}z_{jl}-z_{jk}z_{il}$ and $D'_{fe}\mapsto\delta_{ef}$; degree 2.

Write $\delta_e(k,l)=z_{ik}z_{jl}-z_{jk}z_{il}$ for all ordered $(k,l)$, so that $\delta_e(l,k)=-\delta_e(k,l)$ and $\delta_e(k,k)=0$. "$\equiv$" means derivable from $\mathrm{GI}$ with every term of the stated degree.

*(a) $ZZ^{\mathsf T}-I$ and $Z^{\mathsf T}Z-I$, degree 2.*

* The entry $(i,i)$ is $\sum_kz_{ik}^2-1=\sum_k(z_{ik}^2-z_{ik})+(\sum_kz_{ik}-1)$.
* For $i\neq i'$ the entry $\sum_kz_{ik}z_{i'k}$ is a sum of axioms, since $i\ne i'$ is sent to $k=k$.
* The other product is symmetric.

*(b) Subspace equations, degree 2.* For $\{i,j\}\in E(G)$ and a non-edge $\{k,l\}$ of $H$, both monomials of $z_{ik}z_{jl}-z_{jk}z_{il}$ are axioms: an edge is sent to a non-edge. This proves (i).

*(c) Bilinear equations, degree 2.* The $(k,l)$ entry of $T^{\mathsf T}A_eT-\sum_fD_{ef}A_f$ becomes $\delta_e(k,l)-\sum_f\delta_{ef}(A_f)_{kl}$.

* If $k=l$, both parts are $0$.
* If $\{k,l\}\in E(H)$, the two parts cancel identically, with the signs matching because of antisymmetry.
* If $\{k,l\}$ is a non-edge, the sum is empty and $\delta_e(k,l)$ is a sum of axioms, as in (b).

*(d) $DD'-I$, degree 4.* The $(e,e')$ entry becomes $\sum_{f\in E(H)}\delta_{ef}\delta_{e'f}-[e=e']$.

* *Extend the sum to all pairs.* For a non-edge $f$ of $H$, $\delta_{ef}$ is a sum of axioms, so $\delta_{ef}\delta_{e'f}\equiv0$ in degree 4. Hence the entry is $\equiv\sum_{k<l}\delta_e(k,l)\delta_{e'}(k,l)-[e=e']$.
* *Expand.* With $e=\{i<j\}$ and $e'=\{i'<j'\}$, the product $\delta_e(k,l)\delta_{e'}(k,l)$ has four monomials:
$$z_{ik}z_{jl}z_{i'k}z_{j'l},\quad -z_{ik}z_{jl}z_{j'k}z_{i'l},\quad -z_{jk}z_{il}z_{i'k}z_{j'l},\quad z_{jk}z_{il}z_{j'k}z_{i'l}.$$
A monomial containing $z_{ak}z_{bk}$ or $z_{al}z_{bl}$ with $a\neq b$ is a multiple of an axiom.
* *Case $e\ne e'$.* The first and fourth monomials survive only if $(i,j)=(i',j')$. The second and third survive only if $(i,j)=(j',i')$, which contradicts $i<j$ and $i'<j'$. So all four are $\equiv0$.
* *Case $e=e'$.* The middle two contain $z_{ik}z_{jk}$ and vanish. By the Boolean axioms the outer two are $\equiv z_{ik}z_{jl}$ and $z_{jk}z_{il}$, in degree 4. So the sum is $\equiv\sum_{k\neq l}z_{ik}z_{jl}=\sum_{k,l}z_{ik}z_{jl}-\sum_kz_{ik}z_{jk}$. The second sum consists of axioms. The first satisfies $(\sum_kz_{ik})(\sum_lz_{jl})-1=(\sum_kz_{ik})(\sum_lz_{jl}-1)+(\sum_kz_{ik}-1)$, in degree 2.

*(e) $D'D-I$, degree 4.* The $(f,f')$ entry becomes $\sum_{e\in E(G)}\delta_{ef}\delta_{ef'}-[f=f']$. The sum extends to all pairs $e=\{i<j\}$, because for a non-edge $e$ of $G$ and an edge $f$ of $H$ the monomials of $\delta_{ef}$ are again axioms. The rest is (d) with the roles of rows and columns exchanged, using the column sums $\sum_iz_{ik}-1$ and the axioms $z_{ik}z_{il}$ ($k\ne l$).

This proves (ii), with $d_1=2$ and $d_2=4$.

*(iii).* Berkholz and Grohe (Limitations of algebraic approaches to graph isomorphism testing, ICALP 2015; and Linear Diophantine equations, group CSPs, and graph isomorphism, SODA 2017) give, over any field, non-isomorphic bounded-degree $n$-vertex graphs whose $\mathrm{GI}$ system needs PC degree $\ge cn$. This is the input of GGPS Theorem 5.2. These are Cai–Fürer–Immerman pairs, so they have equal numbers of edges.

By He–Qiao, $\mathrm{AMSI}_{\rm sub}(G,H)$ and $\mathrm{AMSI}_{\rm bil}(G,H)$ are unsatisfiable. Suppose they had PC refutations of degree $D_{\rm sub}$ and $D_{\rm bil}$. GGPS Lemma 2.2 would give $\mathrm{GI}$ refutations of degree $\max(2,D_{\rm sub})$ and $\max(4,2D_{\rm bil})$. Hence $D_{\rm sub}\ge cn$ and $D_{\rm bil}\ge cn/2$ for $n$ large. The dimension of the space is $|E(G)|=O(n)$ by bounded degree. ∎

**Remark (group isomorphism).** Over $\mathbb F_p$ with $p$ odd, $\mathrm{AMSI}_{\rm bil}(G,H)$ is the standard linear-algebraic system for isomorphism of the class-2, exponent-$p$ groups $P_G$ and $P_H$, of order $p^{n+O(n)}$, given by their Baer bilinear maps. Theorem 3 is therefore a linear PC degree lower bound for this group isomorphism encoding, with no gadget. GGPS Section 5 instead passes through Petrank–Roth codes and a tensor gadget.

### Item 4. Separation from module problems (PROVED)

**Corollary 4.** Let $\operatorname{char}F=0$. Let $(G_n,H_n)$ be the instances of Theorem 3(iii), and suppose $\mathrm{AMSI}_{\rm sub}(G_n,H_n)$ is $(d_1,d_2)$-reducible to unsatisfiable instances of quiver-representation isomorphism or of matrix congruence. Then $\max(d_2,6d_1)=\Omega(n)$.

*Proof.* Those targets have NS, hence PC, refutations of degree $\le6$ (repository note ConstantDegreeRefutationsForMatrixConjugacyAndCongruence, Theorems A and B). Apply GGPS Lemma 2.2 and Theorem 3. ∎

The contrast inside alternating forms is sharp. Isometry of one alternating form, $X A X^{\mathsf T}=A'$, is decided by rank and has constant-degree refutations in every characteristic (Lemma 1 of that note applied with $L=A$, $L'=A'$). Isometry of a $\Theta(n)$-dimensional space of alternating forms needs degree $\Omega(n)$.

## What is new relative to the sources

* 1: The exact NS degree $\min(p,s+1)$ of $\mathrm{ontoFPHP}^m_n$ when $v_p(m-n)=1$; the degree-$n$ refutation via $(m)_n$ (Lemma 1.4(c)), which beats the binomial refutation whenever $n<p^a$; and the general bracket $[\min(s+1,p),\min(s+1,p^a,s)]$. Mikša–Nordström (arXiv 1505.01358) list only $m=n+1$ as easy, and we found no characteristic-$p$ degree result for onto-FPHP.
* 2: Conjugacy of diagonal idempotents has NS degree $\Theta(p)$ when $v_p(m-n)=1$. This answers that case of Open Question 1 in the repository note.
* 3: The He–Qiao graph-to-alternating-space reduction is a $(1,2)$ / $(2,4)$ PC reduction over every field, which gives the first linear PC degree lower bound for alternating matrix space isometry and for gadget-free class-2 group isomorphism. GGPS state only the belief that all TI-complete problems are polynomially related in PC, and list this route in their Open Question 7.5 without proof.
* 4: An unconditional PC separation between alternating space isometry and every module isomorphism problem in characteristic 0.

## Enumeration-only data

`design.cpp` and `design2.cpp` (C++, `g++ -O2 -std=c++17`) decide by exact Gaussian elimination over $\mathbb F_p$ whether a degree-$d$ design (Lemma 1.1) exists. `design2` restricts to designs invariant under a group $H$ of order prime to $p$: a 3-group for $p=2$ and a 2-group for $p=3$, both built from wreath products of small cycles. This loses nothing, because averaging over $H$ is allowed when $|H|$ is invertible. Every run took under two minutes.

Minimal refutation degree $R(\mathrm{ontoFPHP}^{n+\delta}_n)$:

| $p$ | $\delta$ | $n=1$ | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| 2 | 2 | | | 2 | 2 | | | |
| 2 | 6 | | | 2 | 2 | | | |
| 2 | 4 | 2 | 2 | 3 | 4 | 4 | 4 | |
| 2 | 12 | | | 3 | 4 | 4 | | |
| 2 | 8 | | 2 | 3 | 4 | 4 | 4 | 5 |
| 2 | 16 | | | 3 | 4 | 4 | $>3$ | |
| 3 | 9 | | | 3 | 3 | 4 | 5 | $>5$ |
| 3 | 18 | | | | 3 | 4 | | |
| 3 | 27 | | | 3 | 3 | $>3$ | | |
| 3 | 3 | | 3 | 3 | 3 | | | |
| 3 | 6 | | | | 3 | | | |

All entries agree with Theorem 1. In characteristic 2, $R$ depends on $\delta$ only through $v_2(\delta)$ in every case tested. The entries $(p,\delta,n)=(3,9,4)$, $(2,8,5)$ and $(2,8,6)$ show that $R<\min(p^a,n)$ is possible: the upper bound of Theorem 1 is not always attained. The entry $(2,8,7)$ shows $R=5>p^{a-1}=4$, so the degree does keep growing with $a$.

A further check, run in `design.cpp` (no symmetry), found no design invariant under a single transposition for $(p,m,n,d)=(2,8,4,3)$, although unrestricted designs exist. In characteristic 2 the designs are genuinely asymmetric.

`altcheck.cpp` checks, for 300 random graphs $G$ and permutations $\pi$ with $H=\pi(G)$, that the substitution of Theorem 3 satisfies $T^{\mathsf T}A_eT=\sum_f\delta_{ef}A_f$ and $DD^{\mathsf T}=D^{\mathsf T}D=I$ exactly. Result: 300/300 OK.

## Open questions

1. ($v_p(m-n)\ge2$.) Is the NS degree of $\mathrm{ontoFPHP}^{n+\delta}_n$ in characteristic $p$, with $a=v_p(\delta)\ge2$, at least $c\cdot\min(p^a,n)$? The data rule out $c=1$ but show growth past $p^{a-1}$. What is the exact value as $n\to\infty$ (is it $p^a$)? Does $R$ depend on $\delta$ only through $v_p(\delta)$?
2. (PC.) Theorem 1 bounds the NS degree. Is the PC degree of $\mathrm{ontoFPHP}^m_n$ with $p\mid m-n$, and of conjugacy of $I_m\oplus0_n$ versus $0_m\oplus I_n$, also $\Omega(\min(p,s))$? An R-operator in the style of Razborov's would be needed.
3. (Dimension threshold.) Isometry of one alternating form has degree $O(1)$; a $\Theta(n)$-dimensional space has degree $\Omega(n)$. What is the PC degree of isometry for 2-dimensional alternating spaces (pairs of alternating forms up to $GL_2$, a tame problem), and for dimension $k$ as a function of $k$?
4. (Open Question 7.5 of GGPS, remaining routes.) Are the Petrank–Roth and He–Qiao routes from graph isomorphism equivalent under low-degree PC reductions? Equivalently, is there a low-degree PC reduction from $\mathrm{AMSI}_{\rm bil}$ to tensor isomorphism?
5. (NS degree $\mathrm{poly}(r)$ for GGPS.) Unchanged by this report.
