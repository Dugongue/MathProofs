# Sections disjoint from the zero section: multiplicative Weierstrass surfaces

Status: written proof, not independently audited.

Question (left open in *SectionsThroughCuspidalFibres* [C], after *SecondSectionsOfNodalEllipticSurfaces* [NS]): does a Weierstrass elliptic surface $\pi:W\to\mathbb P^1$ all of whose singular fibres are multiplicative (Kodaira $I_n$), with some $n\ge2$, have a continuous section disjoint from its zero section $O$?

Answer here: **yes for every rational surface** ($N=1$), in fact with a holomorphic section (Theorem A); a holomorphic criterion for every $N$ (Proposition B); and for $N\ge2$ the question is constant on each configuration stratum (Proposition C), which settles every configuration reached by base change from a rational surface (Corollary D). Arbitrary configurations for $N\ge2$ remain open.

## 0. Notation

Weierstrass data of degree $N$: $a\in H^0(\mathcal O(4N))$, $b\in H^0(\mathcal O(6N))$, $\Delta=4a^3+27b^2\not\equiv0$; $W=\{y^2z=x^3+axz^2+bz^3\}$, $O=\{(0:1:0)\}$. $W$ has only rational double points (at nodes of $I_n$, $n\ge2$, and at cusps of additive fibres). $\tilde W\to W$ the minimal resolution: a relatively minimal elliptic surface with section $\tilde O$, $\chi(\mathcal O_{\tilde W})=N$, $K_{\tilde W}=(N-2)F$ (Kodaira's canonical bundle formula for elliptic surfaces with section over $\mathbb P^1$; Miranda, *The Basic Theory of Elliptic Surfaces*, used as cited).

$T\subset NS(\tilde W)$: the lattice spanned by the fibre components not meeting $\tilde O$ (a negative-definite root lattice, $\bigoplus A_{n_i-1}$ in the multiplicative case). $\mathrm{Triv}=\langle\tilde O,F\rangle\oplus T$. Shioda–Tate: $MW\cong NS/\mathrm{Triv}$ (used as cited; T. Shioda, On the Mordell–Weil lattices, Comment. Math. Univ. St. Paul. 39 (1990)).

**Lemma 0.1 (resolution).** A section $\tilde P$ of $\tilde W$ with $\tilde P\cap\tilde O=\emptyset$ maps to a section of $W$ disjoint from $O$.

*Proof.* The contraction $\tilde W\to W$ is an isomorphism near $\tilde O$ (it contracts only components not meeting $\tilde O$, and $O$ passes through smooth points of $W$). If $\tilde P$ meets a contracted component its image passes through a singular point of $W$, which is not on $O$. $\square$

## 1. Rational surfaces

**Theorem A.** Let $N=1$ (rational elliptic surface). If the root lattice $T$ is not $E_8$ (that is, unless $W$ has a fibre of type $II^*$), then $W$ has a holomorphic section disjoint from $O$. Combined with [C, Theorem 3] for the $II^*$ case, every rational Weierstrass elliptic surface has a continuous section disjoint from $O$. In particular every rational multiplicative-only Weierstrass surface (any $I_n$, $n\ge2$) has a holomorphic one.

*Proof.* For $N=1$, $\tilde W$ is rational, $H^2=NS$ is unimodular of signature $(1,9)$, $\langle\tilde O,F\rangle$ is unimodular ($\tilde O^2=-1$, $F^2=0$, $\tilde O F=1$), so $L:=\langle\tilde O,F\rangle^\perp$ is unimodular, negative definite of rank 8, and even ($K=-F$ and Wu's formula $v^2\equiv v\cdot K=0$). Hence $L\cong E_8(-1)$, and $T\subseteq L$.

*A root outside $T$.* If all 240 roots of $L$ lay in $T$, then $T\supseteq$ the $E_8$ root lattice $=L$, so $T=L$ is unimodular. A direct sum of ADE lattices is unimodular only if each summand is, and $E_8$ is the only unimodular ADE lattice. So for $T\ne E_8$ there is $v\in L$ with $v^2=-2$, $v\notin T$.

*Riemann–Roch.* Put $D=\tilde O+F+v$. Then $D^2=-1+2-2=-1$, $K\cdot D=-F\cdot D=-1$, so $\chi(D)=1+\tfrac12(D^2-K\cdot D)=1$. Also $h^2(D)=h^0(K-D)=0$ because $(K-D)\cdot F=-1<0$ and $F$ is nef. So $D$ is effective.

*Decomposition.* $D\cdot F=1$, so $D=P+\Phi$ with $P$ a section and $\Phi$ effective vertical. If $P=\tilde O$, then $F+v=\Phi$ is vertical; vertical classes are $\mathbb ZF\oplus T$ (a component meeting $\tilde O$ is $F$ minus the others), and $(\mathbb ZF\oplus T)\cap\langle\tilde O,F\rangle^\perp=T$, so $v\in T$, excluded. So $P\ne\tilde O$, and $0=D\cdot\tilde O=P\cdot\tilde O+\Phi\cdot\tilde O$ with both terms $\ge0$ (distinct irreducible curves; $\Phi$ effective vertical, $\tilde O$ not a component of it). Hence $P\cdot\tilde O=0$: $P$ is disjoint from $\tilde O$. Lemma 0.1 finishes. $\square$

(For $T=0$ this recovers the 240 sections with $P\cdot O=0$ of a generic rational elliptic surface, quoted in [NS]. The count of such sections for each $T$ is in the Oguiso–Shioda classification; Theorem A only needs one, and is likely known in this form.)

## 2. A holomorphic criterion for every N

**Proposition B.** $\tilde W$ (any $N\ge1$) has a holomorphic section disjoint from $\tilde O$ iff there is $v\in NS(\tilde W)\cap\langle\tilde O,F\rangle^\perp$ with $v^2=-2N$ and $v\notin T$.

*Proof.* ($\Leftarrow$) $D=\tilde O+NF+v$: $D^2=-N+2N-2N=-N$, $K\cdot D=(N-2)F\cdot D=N-2$, $\chi(D)=N+\tfrac12(-N-(N-2))=1$, $h^2(D)=h^0(K-D)=0$ since $(K-D)\cdot F=-1$. So $D$ is effective, $D\cdot F=1$, and the argument of Theorem A applies verbatim ($D\cdot\tilde O=-N+N=0$; $P=\tilde O$ would force $NF+v$ vertical, so $v\in T$).
($\Rightarrow$) For a section $P$ with $P\cdot\tilde O=0$, $P^2=-N$ (normal bundle, [NS, Prop. 2]) and $v=P-\tilde O-NF$ has $v\cdot F=v\cdot\tilde O=0$, $v^2=-N-N-0-2N+2N=-2N$. If $v\in T$ then $P\equiv\tilde O$ modulo Triv, so $P=O$ in $MW\cong NS/\mathrm{Triv}$, i.e. $P=\tilde O$, a contradiction. $\square$

So for $N\ge2$ holomorphic sections exist exactly when the Mordell–Weil group contains a section of the right height; for very general data ($MW=0$, [NS, Cor. 3]) they do not, and continuous sections must come from topology.

## 3. Configuration strata are connected

A *configuration* $\kappa=(n_1,\dots,n_k)$, $n_i\ge2$, $\sum n_i\le 6N+1$. Let $V_\kappa$ be the set of degree-$N$ Weierstrass data whose discriminant has $k$ distinct zeros of orders exactly $n_1,\dots,n_k$, with $a\ne0$ there (multiplicative), and all other zeros simple.

**Proposition C.** (i) If nonempty, $V_\kappa$ is the image of an irreducible quasi-projective variety, hence connected. (ii) For $u_0,u_1\in V_\kappa$ there are diffeomorphisms $\Psi:W_{u_0}\to W_{u_1}$, $\psi$ of $\mathbb P^1$ with $\pi\Psi=\psi\pi$ and $\Psi(O_{u_0})=O_{u_1}$. (iii) Hence either every surface in $V_\kappa$ has a continuous section disjoint from $O$ or none does.

*Proof.* (i) Let $U=\{(t_1,\dots,t_k,a):t_i\text{ distinct affine},\ a(t_i)\ne0\}$, the complement of hypersurfaces in an affine space, irreducible. Near $t_i$ with $a(t_i)\ne0$, $\Delta=27(b-\beta_i)(b+\beta_i)$ with $\beta_i$ a local branch of $\sqrt{-4a^3/27}$, $\beta_i(t_i)\ne0$. So $\mathrm{ord}_{t_i}\Delta\ge n_i$ iff the $(n_i-1)$-jet of $b$ at $t_i$ equals that of $\varepsilon_i\beta_i$ for a sign $\varepsilon_i$ (not both, as $\beta_i(t_i)\ne0$). By Hermite interpolation ($\sum n_i\le\dim H^0(\mathcal O(6N))=6N+1$) the jet map is surjective, so over each point of $U$ the admissible $b$ form $2^k$ affine subspaces of the same dimension, varying algebraically over $U$ with local branches. A loop in $U$ along which $a(t_i)$ winds once around $0$, the other $a(t_j)$ staying away from $0$, changes $\beta_i$ to $-\beta_i$ and fixes the others ($a^{3/2}$); these loops exist since the loci $\{a(t_i)=0\}$ are distinct hyperplanes in $a$-space for fixed $t$. So monodromy acts transitively on the $2^k$ sign choices and the incidence variety $I_\kappa$ is irreducible. "Orders exactly $n_i$, other zeros simple" is Zariski-open in $I_\kappa$; nonempty open subsets of irreducible varieties are irreducible; $V_\kappa$ is its image under forgetting the $t_i$.

(ii) As [NS, Lemma 3], with the $I_n$ local model in place of the Morse model. Near the node of an $I_n$ fibre, write $g_t(x)=x^3+a(t)x+b(t)$; it has a nondegenerate critical point $m(t)$ near the double root, depending holomorphically on $t$, with critical value $\delta(t)$, and $\mathrm{ord}_{t_i}\delta=\mathrm{ord}_{t_i}\Delta=n_i$ (the other critical value is nonzero at $t_i$). The parametric Morse lemma gives coordinates with $W:\ \xi\eta=\delta(t)$, and $\tau=(t-t_i)w(t)^{1/n_i}$ with $\delta=(t-t_i)^{n_i}w$ turns it into $\xi\eta=\tau^{n_i}$; all of this depends smoothly on a parameter $s$ moving in $V_\kappa$. Choose base diffeomorphisms $\psi_s$ (isotopy extension) carrying the singular values to fixed positions and agreeing near them with the local coordinates $\tau_s$; then lift $\partial_s$ to a vector field equal to $\partial_s$ in the local models, horizontal-lifted elsewhere through the submersion region, and tangent to $\mathcal O$. Its time-one flow is $\Psi$. (Sketch, at the same level as [NS, Lemma 3].)

(iii) Transport a section by $\Psi$, as in [NS, Theorem 1]. $\square$

## 4. Configurations reached by base change

**Corollary D.** Let $W_1$ be a rational multiplicative-only Weierstrass surface, $f:\mathbb P^1\to\mathbb P^1$ of degree $N$, and $W=f^*W_1$ (data $f^*a,f^*b$ of degrees $4N,6N$). If $W$ is multiplicative-only with configuration $\kappa$, $\sum n_i\le6N+1$ (over an $I_m$ fibre of $W_1$, a point of ramification index $e$ gives $I_{me}$; over a smooth fibre, a smooth fibre), then every Weierstrass surface of degree $N$ with configuration $\kappa$ has a continuous section disjoint from $O$.

*Proof.* Theorem A gives a holomorphic section $(x_0,y_0)$ of $W_1$ in the affine chart (disjoint from $O$); $(x_0\circ f,y_0\circ f)$ is a holomorphic section of $W$ disjoint from $O$. Proposition C(iii). $\square$

*Examples.* Rational multiplicative configurations include $I_n+(12-n)I_1$ for $2\le n\le9$ (Persson's list, used as cited). Pulling back by $t\mapsto t^N$ centred at the $I_n$ fibre, with no singular fibre over $\infty$, gives $I_{Nn}+N(12-n)I_1$ in degree $N$, covered when $n\le6$ (so that $Nn\le6N+1$). For larger total multiplicity the irreducibility argument of Proposition C(i) does not apply as written (the jet conditions on $b$ can be dependent). More generally, degree-$N$ covers with prescribed ramification over the singular values of $W_1$ give configurations $\{I_{m e}\}$ with $\sum e=N$ over each $I_m$.

## 5. What remains open

1. Degree $N\ge2$, configurations not reached by base change and with trivial Mordell–Weil group: the lift of the monodromy factorisation with the local sets of [C, Prop. 5] is not decided.
2. A comparison of local sets that would settle all cases at once: if the boundary loops of sections over a disc containing $n$ nodal fibres with the same vanishing cycle (the smoothing of $I_n$) were always in the $I_n$ local set, [NS] would give everything. In the punctured-torus mapping-torus group this asks whether a product of $n$ conjugates of the twist lift, each homotopic into the invariant torus, is again homotopic into it. Small cases ($n=2$, one conjugator $\delta$) do land in it; no proof in general.
3. Smooth (rather than continuous) sections through $I_n$ nodes.

## References

* [NS] SecondSectionsOfNodalEllipticSurfaces; [C] SectionsThroughCuspidalFibres (same repository).
* R. Miranda, *The Basic Theory of Elliptic Surfaces*, ETS Pisa 1989 (Weierstrass models, canonical bundle formula, base change of fibre types).
* T. Shioda, On the Mordell–Weil lattices, Comment. Math. Univ. St. Paul. 39 (1990) (Shioda–Tate, used as cited).
* K. Oguiso, T. Shioda, The Mordell–Weil lattice of a rational elliptic surface, Comment. Math. Univ. St. Paul. 40 (1991) (classification; used for orientation only).
* U. Persson, Configurations of Kodaira fibers on rational elliptic surfaces, Math. Z. 205 (1990) (used as cited for the examples).
* R. Gompf, A. Stipsicz, *4-Manifolds and Kirby Calculus* (deformation invariance arguments).
