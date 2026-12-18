# Strong inflexibility under finite covers, and an assessment of fourteen claimed inflexibility results

Status: informal, for review. Assessment of fourteen claimed results on strongly inflexible manifolds (items numbered as in the source list), with corrections, plus new theorems obtained by crossing them with earlier repository results (StrongInflexibilityIsRationalInflexibility, StronglyInflexibleManifoldsFromDimensionEighteen, RigidClassesDegreeGrowthAndDecidability).

## Headline

New theorem: strong inflexibility of closed oriented manifolds is invariant under finite covers; consequently a closed manifold with finite fundamental group is strongly inflexible if and only if its universal cover is rationally inflexible, if and only if it is not dominated by a flexible manifold (and this is decidable). Most important assessment findings: item 20's subadditivity under connected sum is false (counterexample $T=A\#A$, sources $A,A$); item 5's first sentence is inverted; item 1's condition "no *positive* weight detects $[\nu]$" is not equivalent to the others ($T_{36}\times S^2$ and the 729-dimensional model are counterexamples); item 4 is superseded by the existence of examples in every even $n\ge18$ and every odd $n\ge21$.

## Assessment

Sources. "The paper" is *Simply connected strongly inflexible manifolds* (our paper). Later repository notes: StrongInflexibilityIsRationalInflexibility (converse: for simply connected closed $T$, rationally inflexible ⇔ strongly inflexible ⇔ not dominated by a flexible manifold, via the circle transfer on the free loop space), StronglyInflexibleManifoldsFromDimensionEighteen (examples in every even $n\ge18$ and odd $n\ge21$), RigidClassesDegreeGrowthAndDecidability (decidability, $\Sigma^0_1$-completeness of domination, rigid codegree growth $\mathrm{Deg}_L=O(L^{\kappa})$, gap theorem, no universal finite functorial semi-norm). CMV = Costoya–Muñoz–Viruel (2023), CL = Crowley–Löh.

| # | Verdict | Ours / literature / new | Reason |
|---|---|---|---|
| 1 | VALID-WITH-CORRECTION | ours (paper, Main Theorem A, Theorem B) | "no *positive* weight detects $[\nu]$" must be "no weight (any $\mathbb Z$-grading) detects $[\nu]$"; with "positive" the equivalence and the manifold conclusion fail ($T_{36}\times S^2$ is flexible yet has no positive weight detecting $[\nu]$). The other four conditions are correct (finite-dimensional cdgas suffice). |
| 2 | VALID | ours (paper, Duality Theorem, $p=0$) | Derivations must commute with $d$; then exact. |
| 3 | VALID-WITH-CORRECTION | ours (paper, section on CMV) | The obstruction itself (CMV Theorem A / Theorem 4.7) is correct; what fails is the verification of hypothesis (3) of CMV Theorem 4.7 for the listed algebras, via the sign error in $\partial(\alpha\beta)$, $\alpha,\beta$ odd. Consequences as stated are correct. |
| 4 | SUPERSEDED | ours (paper, Theorems R36, uniform, dimensions) | True as stated (36, every even $\ge36$, every $n\ge106$; 21-term formula). Superseded by StronglyInflexibleManifoldsFromDimensionEighteen: every even $n\ge18$ and odd $n\ge21$. |
| 5 | VALID-WITH-CORRECTION | ours (paper, Theorem gromov, Theorem pullbacknorm) + CL Prop. 7.6 | First sentence is inverted: $p_T$ is a finite functorial semi-norm with $p_T([T])=1$. Correct: finite functorial semi-norms vanish on fundamental classes of *flexible* manifolds, and every simply connected strongly inflexible $T$ carries one that is nonzero on $[T]$. Conclusion superseded (all even $\ge18$, odd $\ge21$; no universal one). |
| 6 | VALID | ours (paper, Gap Theorem) | Correct. Later: $T_{729}$ is inflexible but *not* strongly inflexible (dominated by $S^1\times N$), so the strict implication is "strongly ⇒ inflexible", the other being an equivalence. |
| 17 | VALID-WITH-CORRECTION | ours (paper, Theorem B(3), Milnor bound) | The explicit bound is on the *cardinality* $\#D(N,M)$, in Betti numbers $b_k(N)$ for $k\le n$ with $\pi_k(M)\otimes\mathbb Q\ne0$. The *size* $\max|D(N,M)|$ is not bounded by Betti numbers (paper, surgery construction); it is bounded by a computable function of a triangulation (RigidClassesDegreeGrowthAndDecidability). |
| 18 | VALID | ours (paper, Introduction / Domination) | Proof as stated is correct. No conflict with $T_{729}$: it is not strongly inflexible. For simply connected targets the converse holds (StrongInflexibilityIsRationalInflexibility); extended below to finite $\pi_1$ (Theorem N2). |
| 19 | VALID | ours (paper, Proposition Domination) | In fact $N$ is strongly inflexible, not only inflexible. |
| 20 | VALID-WITH-CORRECTION (subadditivity FALSE) | partly ours (paper, Cor. $p_T$) / new error | $v_M$ finite and $v_M(N)=0$ for flexible $N$: correct. Subadditivity under $\#$ is false: $T=A\#A$, $v_T(A)=0$, $v_T(A\#A)\ge1$ (Theorem N3). True when $\pi_{n-1}(M)=0$, where $D(N_1\#N_2,M)=D(N_1,M)+D(N_2,M)$. |
| 21 | VALID (superseded) | new wording of elementary facts | Equivariant degrees form a subset of $D(N,M)$: trivially finite. Quotient statement correct; the lifting hypothesis is automatic when $M$ is simply connected, and much more is true: $M/G$ is *strongly* inflexible for every strongly inflexible $M$ (Theorem N1). |
| 22 | VALID-WITH-CORRECTION | ours (paper, Theorem B) | First sentence correct. "Surgery does not change the Sullivan minimal model" is false in general (surgery on a rationally essential sphere changes it); the correct reason is that all realizations of $R$ have minimal model $R$ by definition. |
| 23 | VALID | ours (paper, Theorem on degrees $\le7$) | For simply connected Sullivan algebras. With the converse, the least dimension of a simply connected strongly inflexible manifold lies in $[8,18]$; 8–17 and 19 open. |
| 24 | VALID-WITH-CORRECTION | ours (paper, Proposition Products) | Correct statement: $T_1\times T_2$ (simply connected) is strongly inflexible iff both factors are. A flexible factor never coexists with strong inflexibility (in any category: $\mathrm{id}\times g$ has degree $\deg g$); the "unless its Kähler obstruction vanishes" clause is vacuous, since vanishing would make the factor rationally inflexible, hence inflexible. |

### Corrections in full

**Item 1.** Let $R$ be a simply connected minimal Sullivan algebra of finite type over $\mathbb Q$ with Poincaré duality cohomology of formal dimension $n$ and fundamental cocycle $\nu$. TFAE: (a) every dga endomorphism has degree in $\{-1,0,1\}$; (b) no weight (decomposition $R=\bigoplus_{w\in\mathbb Z}R_w$ compatible with product and $d$) gives $[\nu]$ nonzero weight; (c) every degree-zero derivation commuting with $d$ kills $[\nu]$; (d) $[\partial\nu]=0$ in $H^n(\Omega_R)$; (e) for every cdga $B$ with finite-dimensional cohomology in the relevant degrees (in particular every finite-dimensional cdga) the set $\{H(f)[\nu]\}$ is finite. If they hold, every simply connected closed manifold with model $R$ is strongly inflexible; by StrongInflexibilityIsRationalInflexibility the converse holds too.
*Why "positive" fails.* A positive weight has $R_w=0$ for $w<0$ and $R_0=R^0$. For $R=R_1\otimes R_2$ with $R_1$ rationally inflexible (e.g. the model of $T_{36}$) and $R_2$ the model of $S^2$, there is a weight non-negative on generators detecting $[\nu]$ but no positive weight (otherwise restricting to $R_1$ would contradict (b) for $R_1$). Yet $T_{36}\times S^2$ is flexible. Also the 729-dimensional model $\mathcal N$ of the paper has no positive weight detecting $[\nu]$ (every map into a positively weighted cdga kills $[\nu]$) but is not rationally inflexible.
*Why finite-dimensional cdgas suffice in (e) ⇒ (a).* If (a) fails, a weight $E$ gives $[\nu]$ weight $w\ne0$; choose $\nu$ weight-homogeneous. Let $B=R/R^{>n}$, finite-dimensional. Then $H^n(B)=R^n/dR^{n-1}$ and $\nu\notin dR^{n-1}$. The automorphisms $t^E$, $t\in\mathbb Q^\times$, composed with $R\to B$ send $[\nu]$ to $t^w[\bar\nu]$, infinitely many classes.

**Item 3.** CMV's general criterion (their Theorem 4.7, and Theorem A: a dga map to a positively weighted cdga nonzero on $[\nu]$ rules out strong inflexibility) is *correct*. Their Theorems 5.2, 5.4, 6.4 (and Theorem B, Conjecture 1.1) are false. The error is in verifying hypothesis (3) of Theorem 4.7 for the Arkowitz–Lupton and Crowley–Löh algebras: a sign error in the Leibniz rule $\partial(\alpha\beta)=\partial\alpha\,\beta+(-1)^{|\alpha|}\alpha\,\partial\beta$ for two odd elements.

**Item 5.** For $n\ge4$, a finite functorial semi-norm in degree $n$ that is nonzero on a class of a simply connected space exists iff a simply connected closed strongly inflexible $n$-manifold exists (CL Proposition 7.6). For rationally inflexible $T$, $p_T(\xi)=\sup_f|\langle f^*\omega_T,\xi\rangle|$ is such a semi-norm with $p_T([T])=1$. Finite functorial semi-norms do vanish on $[N]$ for flexible $N$: if $g$ has degree $k$, $|k|>1$, then $|k|^j\|[N]\|\le\|[N]\|<\infty$ for all $j$. Gromov's question (CL Question 1.1(2)) has a negative answer in every even degree $\ge18$ and odd degree $\ge21$.

**Item 17.** For $M$ simply connected closed and rationally inflexible and any closed oriented $N$ with $\dim N=\dim M=n$: $\#D(N,M)\le\Phi(b_k(N):k\le n,\ \pi_k(M)\otimes\mathbb Q\ne0)$, an explicit Milnor-type function. There is no bound on $\max|D(N,M)|$ in terms of Betti numbers alone.

**Item 20.** See Theorem N3.

**Item 22.** If $R$ satisfies the criterion of item 1, every simply connected closed manifold with minimal model $R$ is strongly inflexible. The certificate $P$ with $dP=\partial\nu$ is a property of $R$, hence of the rational homotopy type.

**Item 24.** For simply connected closed $T_1,T_2$: $T_1\times T_2$ is strongly inflexible ⇔ rationally inflexible ⇔ both $T_i$ rationally inflexible ⇔ both strongly inflexible. If either factor of any product of closed oriented manifolds is flexible, the product is flexible.

## Summaries of valid items

**1 (corrected), 2.** *Kähler criterion.* $\Omega_R=R\otimes\dot V$ with the differential making $\partial:v\mapsto\dot v$ a chain map. A class $[z]$ is infinitesimally rigid if $[\partial z]=0$. The duality $H^p(\mathrm{Der}\,R)\cong H^{n-p}(\Omega_R)^\vee$ at $p=0$ gives (c)⇔(d). Derivations yield weights through the semisimple part of the Jordan decomposition and a Galois-averaged trace, giving (b)⇔(c). Finiteness (d)⇒(e): dga maps $R\to B$ in normal form form a real algebraic set; $f\mapsto H(f)[\nu]$ is polynomial with derivative zero along curves (by the certificate), so it is constant on each of finitely many components (Milnor). Source: the paper, Main Theorem A.

**3.** CMV's Theorem A is correct but never applicable to a rationally inflexible algebra: every map to a positively weighted cdga kills an infinitesimally rigid class. Their application rests on a Leibniz sign error. So all Arkowitz–Lupton, Crowley–Löh, Amann, Costoya–Viruel and Costoya–Méndez–Viruel inflexible simply connected examples are strongly inflexible, and CMV Conjecture 1.1 is false. Source: the paper.

**4.** A uniform 21-term certificate covers an infinite family whose smallest member has dimension 36. Products and the Costoya–Viruel doubling $e\mapsto2e-1$ give all even $n\ge36$, $n\equiv3\ (4)$ with $n\ge71$, and $n\equiv1\ (4)$ with $n\ge109$, hence all $n\ge106$. Now superseded: every even $n\ge18$ and odd $n\ge21$ (StronglyInflexibleManifoldsFromDimensionEighteen).

**5 (corrected).** Rigid classes give finite functorial semi-norms $p_u$ that are nonzero on simply connected spaces. This answers Gromov's question (CL Question 1.1(2)) negatively in every degree with a rationally inflexible manifold. Source: the paper; CL Proposition 7.6.

**6.** The paper's $T_{729}$ is inflexible ($D(T,T)\subseteq\{-1,0,1\}$, by integrality of self-map actions on homotopy lattices), while its model $\mathcal N$ has a weight $E$ with $E[\nu]=-[\nu]$, so $u^E$ realises every degree in $\mathbb Q^\times$. Later: it is dominated by $S^1\times N$, hence not strongly inflexible.

**17 (corrected).** The number of degrees is bounded through the Milnor bound on the components of the normal-form variety; its inputs are Betti numbers of the source in degrees where the target has rational homotopy.

**18.** If $f:N\to M$ has $\deg f\ne0$ and $g:N\to N$ has degree $k$, $|k|\ge2$, then $\deg(f\circ g^j)=k^j\deg f$ is unbounded. So a strongly inflexible $M$ is not dominated by a flexible $N$. Source: the paper.

**19.** If $g:T'\to T$ has nonzero degree and $T$ is strongly inflexible, then $\deg f=\deg(gf)/\deg g$ ranges over a finite set for $f:M\to T'$. So $T'$ is strongly inflexible, in particular inflexible. Source: the paper, Proposition Domination.

**20 (parts kept).** For strongly inflexible $M$, $v_M(N)=\max|D(N,M)|<\infty$, $v_M(N)=0$ when $N$ is flexible, and $v_M(N)=p_M([N])$ when $M$ is rationally inflexible (paper, Corollary on $p_T$).

**21.** See Theorem N1.

**22 (corrected), 23.** The certificate depends only on the minimal model. No simply connected Sullivan algebra has a nonzero infinitesimally rigid class in degrees $1$–$7$: one reduces to $u\in\Lambda^{\ge3}V$ and checks the generators of degrees 2, 3 and 4 by hand (paper, Theorem on degrees $\le7$).

**24 (corrected).** $R_1\otimes R_2$ is rationally inflexible iff both factors are. Rigidity of $\nu_1\otimes\nu_2$ follows from that of the factors; conversely, a detecting weight on one factor extends by the trivial weight on the other. Source: the paper, Proposition Products.

## New results from crossing

| # | Statement | Status |
|---|---|---|
| N1 | Finite-cover invariance: if $p:\widetilde M\to M$ is a finite covering of closed oriented $n$-manifolds, then $M$ is strongly inflexible iff $\widetilde M$ is. If $\widetilde M$ is simply connected and inflexible, $M$ is inflexible. | PROVED |
| N2 | For a closed oriented $n$-manifold $M$ with finite $\pi_1$ and universal cover $\widetilde M$, TFAE: $M$ strongly inflexible; $\widetilde M$ strongly inflexible; $\widetilde M$ rationally inflexible; $M$ not dominated by any flexible manifold; $D(S^1\times N,M)=\{0\}$ for all closed $N^{n-1}$. Given a triangulation of $M$ with $\pi_1$ known to be finite, this is decidable. The set of dimensions $\ge4$ carrying strongly inflexible manifolds with finite $\pi_1$ equals the set for simply connected ones. | PROVED (decidability uses the decidability theorem of RigidClassesDegreeGrowthAndDecidability) |
| N3 | Connected sums and the domination number. Always $D(N_1,T)+D(N_2,T)\subseteq D(N_1\#N_2,T)$. If $\pi_{n-1}(T)=0$, equality holds, so $v_T$ is subadditive. In general $v_T$ is not subadditive: for $A$ simply connected rationally inflexible and $T=A\#A$, $v_T(A)=0$ but $v_T(A\#A)=1$. | PROVED |

### Conventions

Manifolds are closed, oriented, of dimension $n$. A disconnected source $X=\bigsqcup X_i$ has $\deg(f)=\sum\deg(f|_{X_i})$, so $D(X,T)\subseteq\sum_iD(X_i,T)$ (sumset). If each $D(X_i,T)$ is finite, so is $D(X,T)$. $T$ is *flexible* if $D(T,T)\not\subseteq\{-1,0,1\}$, *inflexible* otherwise, *strongly inflexible* if $D(X,T)$ is finite for every connected $X$, equivalently every $X$. $v_T(X)=\sup|D(X,T)|$.

### Theorem N1 (finite-cover invariance)

*Statement.* Let $p:\widetilde M\to M$ be an $s$-sheeted covering of closed connected oriented $n$-manifolds, with $\widetilde M$ carrying the pulled-back orientation, so $\deg p=s$.
(a) If $M$ is strongly inflexible, so is $\widetilde M$.
(b) If $\widetilde M$ is strongly inflexible, so is $M$. Quantitatively, for every connected closed oriented $X$, $D(X,M)\subseteq\bigcup_{\rho}D(X_\rho,\widetilde M)$, where $\rho$ runs over the finitely many homomorphisms $\pi_1(X)\to S_s$ and $X_\rho$ is the associated $s$-sheeted cover.
(c) If $\widetilde M$ is the universal cover, is simply connected and is inflexible, then $D(M,M)\subseteq D(\widetilde M,\widetilde M)$, so $M$ is inflexible.

*Proof.* (a) $p$ has nonzero degree, so this is the domination proposition: for $f:X\to\widetilde M$, $\deg f=\deg(p f)/s\in\frac1sD(X,M)$.

(b) Let $f:X\to M$. Form the pullback $X_f=\{(x,y)\in X\times\widetilde M: f(x)=p(y)\}$, with $q:X_f\to X$ and $\tilde f:X_f\to\widetilde M$ the projections. Then $q$ is an $s$-sheeted covering, so $X_f$ is a closed $n$-manifold, possibly disconnected. Orient it by pulling back along the local homeomorphism $q$, so $\deg q=s$. Since $p\tilde f=fq$, we get $s\deg\tilde f=\deg(p\tilde f)=\deg(fq)=s\deg f$, so $\deg f=\deg\tilde f\in D(X_f,\widetilde M)$.
The covering $q$ is determined up to isomorphism by its monodromy $\rho=\mu\circ f_*:\pi_1(X)\to S_s$, where $\mu:\pi_1(M)\to S_s$ is the monodromy of $p$. Hence $X_f\cong X_\rho$, and an isomorphism of coverings preserves the pulled-back orientations. $\pi_1(X)$ is finitely generated, so there are finitely many $\rho$. Each $X_\rho$ has at most $s$ components, each closed connected oriented, so $D(X_\rho,\widetilde M)$ is finite by strong inflexibility of $\widetilde M$ and the sumset convention. A finite union of finite sets is finite.

(c) Let $h:M\to M$. Since $\widetilde M$ is simply connected, $h\circ p$ lifts through $p$: there is $\tilde h:\widetilde M\to\widetilde M$ with $p\tilde h=hp$. Taking degrees gives $s\deg\tilde h=s\deg h$. ∎

*Remark.* Part (c) applies to $T_{729}$: every free orientation-preserving quotient of $T_{729}$ is inflexible. By N2 such a quotient is not strongly inflexible.

### Theorem N2 (finite fundamental group)

*Statement.* Let $M$ be a closed connected oriented $n$-manifold with $\pi_1(M)=G$ finite and universal cover $\widetilde M$. TFAE:
(i) $M$ is strongly inflexible;
(ii) $\widetilde M$ is strongly inflexible;
(iii) the minimal model of $\widetilde M$ is rationally inflexible;
(iv) $M$ is not dominated by any flexible closed oriented $n$-manifold;
(v) $D(S^1\times N,M)=\{0\}$ for every closed oriented connected $(n-1)$-manifold $N$.
Moreover: (vi) if a triangulation of $M$ is given together with the promise that $\pi_1(M)$ is finite, (i) is decidable. (vii) For $n\ge4$, a strongly inflexible closed oriented $n$-manifold with finite fundamental group exists iff a simply connected one does.

*Inputs.*
- (I1) N1.
- (I2) StrongInflexibilityIsRationalInflexibility: for simply connected closed $T$, rationally inflexible ⇔ strongly inflexible. If not, there are a connected $N$ and $d_0\ge1$ with $D(S^1\times N,T)\supseteq d_0\mathbb Z$.
- (I3) Item 18.
- (I4) RigidClassesDegreeGrowthAndDecidability: rational inflexibility of a simply connected closed manifold is decidable from a triangulation.

*Proof.* (i)⇔(ii) is N1(a),(b) applied to $\widetilde M\to M$, with $s=|G|$. (ii)⇔(iii) is (I2), since $\widetilde M$ is closed and simply connected.

(i)⇒(iv) is (I3).

(iv)⇒(v): $S^1\times N$ is flexible, since $(z,x)\mapsto(z^2,x)$ has degree 2. If $D(S^1\times N,M)\ne\{0\}$, then $M$ is dominated by a flexible manifold.

(v)⇒(iii): suppose (iii) fails. By (I2) there are $N$ and $F:S^1\times N\to\widetilde M$ of degree $d_0\ne0$. Then $p\circ F$ has degree $d_0|G|\ne0$, contradicting (v).

(vi): $G$ is finite and finitely presented (read off the 2-skeleton). Todd–Coxeter enumeration on the trivial subgroup terminates for a finite group, so $G$ and its Cayley graph are computable. Hence a triangulation of $\widetilde M$ (the $|G|$-fold lift) is computable. Apply (I4) to $\widetilde M$ and use (iii).

(vii): ⇒ by (i)⇒(ii), since $\widetilde M$ is closed and simply connected of the same dimension. ⇐: take $T$ simply connected strongly inflexible and any closed oriented $L^n$ with nontrivial finite $\pi_1$ ($n\ge4$; e.g. $L=L^3(p)\times S^{n-3}$). Then $T\#L$ has $\pi_1=\pi_1(L)$ and is strongly inflexible by domination via the collapse $T\#L\to T$. ∎

*Consequence.* Finite fundamental groups cannot resolve the open dimensions 8–17 and 19.

### Theorem N3 (connected sums and the domination number)

*Statement.* Let $T,N_1,N_2$ be closed connected oriented $n$-manifolds, $n\ge2$.
(a) $D(N_1,T)+D(N_2,T)\subseteq D(N_1\#N_2,T)$.
(b) If $\pi_{n-1}(T)=0$, then $D(N_1\#N_2,T)=D(N_1,T)+D(N_2,T)$. Hence $v_T(N_1\#N_2)\le v_T(N_1)+v_T(N_2)$.
(c) Let $A$ be a simply connected closed rationally inflexible $n$-manifold (e.g. $n=18$ or $36$) and $T=A\#A$. Then $T$ is strongly inflexible, $v_T(A)=0$ and $v_T(A\#A)=1$. So $v_T$ is not subadditive under connected sum, and item 20 is false.

*Proof.* Write $N_1\#N_2=N_1^\circ\cup_\Sigma N_2^\circ$ with neck sphere $\Sigma\cong S^{n-1}$. Let $c:N_1\#N_2\to(N_1\#N_2)/\Sigma\cong N_1\vee N_2$ collapse the neck. Then $c_*[N_1\#N_2]=[N_1]+[N_2]$.

(a) Given $f_i:N_i\to T$, the map $(f_1\vee f_2)\circ c$ has degree $\deg f_1+\deg f_2$. Use homotopies to a common basepoint; degrees are unchanged.

(b) Let $f:N_1\#N_2\to T$. Since $\pi_{n-1}(T)=0$ (free and based homotopy classes agree up to $\pi_1$-action, and the group is zero), $f|_\Sigma$ is null-homotopic. By the homotopy extension property of $(N_1\#N_2,\Sigma)$, $f$ is homotopic to $f'$ that is constant on $\Sigma$. Then $f'=\bar f\circ c$ with $\bar f=f_1\vee f_2:N_1\vee N_2\to T$, and $\deg f=\langle f'^*\omega_T,[N_1\#N_2]\rangle=\deg f_1+\deg f_2$. With (a) this gives equality; subadditivity follows by taking absolute values.

(c) $T$ is simply connected and rationally inflexible by the paper's Corollary on connected sums, hence strongly inflexible.
$v_T(A\#A)\ge1$: the identity. $v_T(A\#A)\le1$: $T$ is inflexible, so $D(T,T)\subseteq\{-1,0,1\}$.
$v_T(A)=0$: let $f:A\to T$ have $\deg f\ne0$. By Poincaré duality, $f^*:H^*(T;\mathbb Q)\to H^*(A;\mathbb Q)$ is injective: if $f^*x=0$ with $x\ne0$, choose $y$ with $\langle xy,[T]\rangle\ne0$; then $0=\langle f^*(xy),[A]\rangle=\deg f\,\langle xy,[T]\rangle\ne0$, a contradiction. So $\beta(T)\le\beta(A)$, where $\beta$ is total rational Betti number. But $\beta(A\#A)=2\beta(A)-2$, and $\beta(A)\ge3$: a simply connected rational homology sphere is rationally equivalent to $S^n$, whose model has a positive weight detecting $[\nu]$, contradicting rational inflexibility. Hence $2\beta(A)-2>\beta(A)$, a contradiction. So $D(A,T)=\{0\}$. ∎

*Remark.* In (c) the neck sphere of $A\#A$ is essential in $\pi_{n-1}(T)$, as it must be by (b): the identity of $T$ does not factor through $A\vee A$ up to homotopy. So the hypothesis of (b) cannot be dropped. Under (b), the sumset formula gives degree sets of connected sums from those of the summands, in line with the paper's computation $D(\#_kT\#_l\overline T,T)=\{-l,\dots,k\}$.

## What is new relative to the sources

- N1: finite-cover invariance of strong inflexibility. The paper and later notes treat only domination (the cover-to-base direction) and simply connected targets. The base direction, via pullback covers and finiteness of $\mathrm{Hom}(\pi_1X,S_s)$, is new.
- N2: extends the simply connected characterisation (rational ⇔ strong ⇔ not dominated by flexible ⇔ circle-family test) and its decidability to all manifolds with finite fundamental group, and shows finite $\pi_1$ adds no new dimensions.
- N3: refutes the subadditivity of item 20, and gives the exact sumset law $D(N_1\#N_2,T)=D(N_1,T)+D(N_2,T)$ when $\pi_{n-1}(T)=0$.

## Enumeration-only data

None. No computation was used.

## Open questions

1. For which $T$ is $v_T$ subadditive under connected sum when only $\pi_{n-1}(T)\otimes\mathbb Q=0$ is assumed (torsion necks)?
2. If $M=\widetilde M/G$ is inflexible, is $\widetilde M$ inflexible? N1(c) gives only the other direction. Does it hold for $T_{729}$-type covers?
3. Infinite fundamental group with vanishing simplicial volume: is there an analogue of N2, i.e. a rational or circle-family criterion for strong inflexibility? (N1 holds in full generality; only the characterisation is missing.)
4. Is there a simply connected strongly inflexible manifold in any dimension 8–17 or 19? Equivalently, is there a nonzero infinitesimally rigid class of degree $m$ in some simply connected Sullivan algebra (paper, Corollary on rigid degrees) for such $m$?
