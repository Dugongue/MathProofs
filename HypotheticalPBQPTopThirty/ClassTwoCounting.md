# Counting homomorphisms from closed 3-manifold groups into class-2 groups

**Status.** Theorems A and A*: independently audited: correct; headline known (Galindo, [arXiv:2605.06984](https://arxiv.org/abs/2605.06984)); the elementary proof and the #BIS-hardness (A'') are new. All other items: written proofs, not independently audited. Statements marked "(cited from memory, not re-checked)" rely on literature that was not re-read for this manuscript.

**Hypothesis tags.** (U) unconditional; (L) $\mathsf P=\mathsf{BQP}$ for languages; (Pr) $\mathsf{PromiseP}=\mathsf{PromiseBQP}$; (S) classical sampling of quantum output distributions. Verdict tags: SOUND, GAP, OPEN.

**Portfolio entries.** Theorems A, A* and A' use the cup-form realisation and the all-ring retract of result #8 in the MathProofs top-thirty list ([Undecidable extension between two fixed closed three-manifolds](../HeadlineResearchProofs/TopologyFixedThreeManifolds.md)). Theorem C is a contrast with result #21 ([six-manifolds with identical local cohomology rings](../ComplexityLensIntegralLocalGlobal/LatticeManifolds.md#5-gi-hard-equivalent-tests-on-six-manifolds-with-identical-local-cohomology-rings)). The withdrawn note concerns result #5 ([Hopf factorisation in a fixed six-manifold](../ManinResearchFourDirections/HopfSixManifold.md)).

## 0. Summary

The quantum hypothesis touches these topology entries in only two places.

1. **Number-theoretic layers, under (L).** Shor's and Hallgren's algorithms put factoring-type data in $\mathsf P$. In honest topological input models this survives only where the data are not distorted. Lens spaces and linking forms survive (Theorem C), because $\lvert H_1\rvert$ can be exponential in the triangulation size. Fixed-target homotopy parameters do not (see the withdrawn note).
2. **Additive approximation of TQFT invariants, under (Pr).** For the finite-group (Dijkgraaf–Witten) theories that the Heisenberg constructions produce, this is already in $\mathsf{BPP}$ with no hypothesis (Proposition P1). So (Pr) adds only derandomisation.

Every undecidability statement and every GI-hardness statement in these entries is unaffected, because GI is not known to be in $\mathsf{BQP}$.

The main mathematics is unconditional. **Prior work.** Galindo's dichotomy for quantum invariants of 3-manifolds ([arXiv:2605.06984](https://arxiv.org/abs/2605.06984), Theorem 1.2), applied to $\mathrm{Vec}(G)$ with $\lvert M\rvert=\#\mathrm{Hom}(\pi_1M,G)/\lvert G\rvert$, gives $\#\mathsf P$-hardness of $\#\mathrm{Hom}(\pi_1M,G)$ for every nonabelian finite $G$, beyond class 2. Galindo does not state this corollary and does not cite Samperton–Weiß, but through it his theorem answers the Samperton–Weiß questions ([arXiv:2602.02885](https://arxiv.org/abs/2602.02885), §1.1 on class 2 and §1.6 on $D_8$). It also refutes the expectation of Delaney–Maria–Samperton ([arXiv:2311.08514](https://arxiv.org/abs/2311.08514), p. 4) that counts into 2-step nilpotent groups are in $\mathsf{FP}$; the proof below refutes it independently.

Theorems A and A* give an independent, elementary and explicit reduction, using the cup-form and Heisenberg machinery of result #8. What is new here: hardness already on 3-manifolds with torsion-free $H_1$, and the exact identity $\#\mathrm{Hom}(\pi_1M_\Gamma,D_8)=2^{4\lvert E\rvert-3}\cdot Z_{\mathrm{Potts}}(8\text{ states},y=4)$. That identity is approximation-preserving, so it also gives #BIS-hardness of multiplicative approximation (A''), which Galindo's route does not obviously give. Exact counting is $\#\mathsf P$-hard, while additive approximation at the Aharonov–Jones–Landau / Alagic–Jordan–König–Reichardt scale is in $\mathsf{BPP}$. For these invariants the hypothesis changes nothing beyond derandomisation.

| Item | Statement | Status |
| --- | --- | --- |
| A | For groups of order $p^3$ and class 2 ($D_8$ when $p=2$), $\#\mathrm{Hom}(\pi_1M,H_3(\mathbb F_p))$ on closed 3-manifolds is the exponential sum of the triple cup form, equal to $p^{4n-3}$ times a $p^3$-state Potts partition function. Exact computation is $\#\mathsf P$-hard. | Audited: correct; headline known (Galindo); explicit identity new |
| A* | Every nonabelian class-2 target is $\#\mathsf P$-hard on torsion-free 3-manifolds. On torsion-free inputs the count is in $\mathsf{FP}$ iff $G$ is abelian; on any class of bounded $b_1$ it is in $\mathsf{FP}$ by Samperton–Weiß Theorem 2. | Audited: correct; known (Galindo); elementary proof new |
| A' | Relative extension into $BD_8$ along a marked circle is NP-complete; absolute nontrivial existence is in $\mathsf P$. | SOUND (U) |
| A'' | Multiplicative approximation of $\#\mathrm{Hom}(\pi_1M,D_8)$ is #BIS-hard. | SOUND (U), modulo a cited theorem |
| P1 | The normalised (twisted) Dijkgraaf–Witten invariant at the AJKR scale is in PromiseBPP for every finite $G$ and 3-cocycle $\omega$; deterministic under (Pr). | SOUND (U); (Pr) for derandomisation; priority unchecked, likely folklore |
| C | Oriented homotopy equivalence of triangulated lens spaces is QR-hard under randomised reductions and in $\mathsf P$ under (L). Constructing the equivalence is randomised-equivalent to factoring. | SOUND (L); classical inputs cited from memory |

## 1. Theorem A: the Heisenberg ($D_8$) count is #P-hard on closed 3-manifolds

**Setting.** For a ring $R$, let $H(R)=R^3$ with
$$(p,q,z)(p',q',z')=(p+p',\ q+q',\ z+z'+pq').$$
This is the target group of result #8. $H(\mathbb F_2)\cong D_8$: the elements $(1,0,0)$ and $(0,1,0)$ have order 2, and $(1,1,0)^2=(0,0,1)$ is central of order 2. For odd $p$, $H(\mathbb F_p)=p^{1+2}_+$.

**Theorem A.**

(i) Let $M$ be a closed oriented 3-manifold with $H_1(M;\mathbb Z)\cong\mathbb Z^b$ torsion-free, and let $\mu(x,y,z)=\langle x\cup y\cup z,[M]\rangle$ be its triple cup form on $H^1=\mathbb Z^b$. Then for every prime $p$, with $\omega=e^{2\pi i/p}$,
$$\#\mathrm{Hom}(\pi_1M,H(\mathbb F_p))=\sum_{x,y,z\in\mathbb F_p^b}\omega^{\mu(x,y,z)}=:S_p(\mu).$$

(ii) The same count holds for every finite group $G$ of class 2 with centre $A\cong\mathbb F_p$, $G/A\cong\mathbb F_p^2$ and nondegenerate commutator pairing. So $Q_8$ and $p^{1+2}_-$ give the same number as $D_8$ and $p^{1+2}_+$.

(iii) For each fixed $p$, $M\mapsto\#\mathrm{Hom}(\pi_1M,H(\mathbb F_p))$ is $\#\mathsf P$-hard under polynomial-time Turing reductions, already on such $M$. Here $M$ is given by a triangulation or a surgery presentation (see the effectivity note G1). Precisely, for each finite connected graph $\Gamma=(V,E)$ with $n=\lvert E\rvert$ there is an $M_\Gamma$, computable in polynomial time, with
$$\#\mathrm{Hom}(\pi_1M_\Gamma,H(\mathbb F_p))=p^{4n-3}\cdot Z_{\mathrm{Potts}}(\Gamma;\,Q=p^3,\,y=p^2),\qquad Z_{\mathrm{Potts}}=\sum_{\sigma:V\to[p^3]}y^{\#\text{monochromatic edges}}.$$
For $p=2$ this reads $\#\mathrm{Hom}(\pi_1M_\Gamma,D_8)=2^{4n-3}\sum_{\sigma:V\to[8]}4^{\mathrm{mono}(\sigma)}$.

**Proof of (i).**
- A homomorphism $\varphi:\pi_1M\to H(\mathbb F_p)$ projects to $\beta=(u,v)\in\mathrm{Hom}(\pi_1M,\mathbb F_p^2)=H^1(M;\mathbb F_p)^2$.
- $H(\mathbb F_p)$ is the central extension of $\mathbb F_p^2$ by $\mathbb F_p$ with cocycle $((p,q),(p',q'))\mapsto pq'$. So $\beta$ lifts if and only if the pulled-back class $u\cup v\in H^2(\pi_1M;\mathbb F_p)$ vanishes.
- By Hopf, $H^2(\pi_1M)\to H^2(M)$ is injective and compatible with cup products. So the condition is $u\cup v=0$ in $H^2(M;\mathbb F_p)$. No asphericity is needed.
- The lifts of a liftable $\beta$ form a torsor for $\mathrm{Hom}(\pi_1M,\mathbb F_p)=\mathbb F_p^b$. This is the obstruction-theory count of Samperton–Weiß §1.3.
- Poincaré duality over $\mathbb F_p$ gives $u\cup v=0$ if and only if $\mu(u,v,w)\equiv0\pmod p$ for every $w$. Here torsion-freeness gives $H^1(M;\mathbb F_p)=H^1(M;\mathbb Z)\otimes\mathbb F_p$, and the mod-$p$ cup form is $\mu\bmod p$.
- Hence $\#\mathrm{Hom}=p^b\cdot\#\lbrace(u,v):\mu(u,v,\cdot)=0\rbrace=\sum_{u,v,w}\omega^{\mu(u,v,w)}$. ∎

**Proof of (ii).**
- Write $\beta=\sum_i x_i\otimes b_i$ with $x_i$ integral. This is possible since $H^1(M;B)=H^1(M;\mathbb Z)\otimes B$ for torsion-free $H_1$.
- For any normalised cocycle $c:B\times B\to A$, the obstruction is $c_*(\beta\cup\beta)=\sum_{i<j}(x_i\cup x_j)\otimes\big(c(b_i,b_j)-c(b_j,b_i)\big)$. This uses $x_i\cup x_i=0$ for integral degree-one classes and graded commutativity.
- So only the commutator pairing matters, and all four groups carry the standard symplectic pairing on $\mathbb F_p^2$. ∎

*Check.* $M=T^3$ gives $S_2=176$. The number of commuting triples is 176 in $D_8$ and also 176 in $Q_8$ (by the class count $2\cdot40+6\cdot16$).

**Proof of (iii).**
0. *Connectivity.* The Tutte polynomial (equivalently the Potts partition function) is multiplicative over connected components, so an oracle for connected graphs evaluates it on all graphs; restricting to connected $\Gamma$ loses no hardness. Connectivity is used in steps 1 and 6.
1. *The form.* Delete one vertex row from the vertex–edge incidence matrix of the connected graph $\Gamma$. This gives a $k\times n$ matrix $G$ with $k=\lvert V\rvert-1$, of rank $k$ over every field (this needs $\Gamma$ connected), with entries $0,\pm1$. Its row space $C\subseteq\mathbb F_p^n$ is the cut code of $\Gamma$, and its matroid is the cycle matroid $M(\Gamma)$. Put
   - $U=\mathbb Z^k$ with linear forms $\ell_i(u)=(uG)_i$;
   - $V=U\oplus\mathbb Z^{2n}$ with basis $e_i,f_i$;
   - $\mu=\sum_{i=1}^n\ell_i\wedge e_i^{*}\wedge f_i^{*}$.

   $\mu$ is an alternating integral trilinear form with $2n$ nonzero coefficients $\pm1$ on distinct basis triples. Its rank is $b=k+2n$.
2. *Topology.* Realise $\mu$ by the Sullivan surgery construction written out in result #8, section [Three-manifolds with prescribed triple products](../HeadlineResearchProofs/TopologyFixedThreeManifolds.md#three-manifolds-with-prescribed-triple-products). Take one $S^1\times S^2$ per label and one $\pm T^3$ per signed unit coefficient, then do integral surgery on the relation curves. That section proves that the result has $H_1=\mathbb Z^b$, torsion-free homology, and cup form exactly $\mu$.
3. *Factorisation.* $\mu(x,y,z)=\sum_i\det\begin{pmatrix}\ell_i(x)&x_{e_i}&x_{f_i}\\ \ell_i(y)&y_{e_i}&y_{f_i}\\ \ell_i(z)&z_{e_i}&z_{f_i}\end{pmatrix}$. The $e/f$ coordinates of different $i$ are disjoint. So
   $$S_p(\mu)=\sum_{x_U,y_U,z_U\in U}\ \prod_i\psi(c_i,c'_i,c''_i),\qquad c=\ell(x_U),\ c'=\ell(y_U),\ c''=\ell(z_U)\in C,$$
   where $\psi(v)=\sum_{A\in\mathbb F_p^{3\times2}}\omega^{\det[v\mid A]}$.
4. *The local factor.* $\psi(0)=p^6$. For $v\neq0$, row operations by $g\in\mathrm{GL}_3$ with $gv=e_1$ biject $A\mapsto gA$ and rescale the determinant. The sum becomes $p^2$ (free first row) times a sum of $\omega^{c(ad-bc')}$ over four variables, which is $p^2$. So $\psi(v)=p^4$.
5. *Code form.* Since $G$ has full row rank, $(c,c',c'')$ ranges over $C^3\cong C\otimes\mathbb F_{p^3}$ bijectively. Hence
   $$S_p(\mu)=p^{6n}\sum_{T\in C\otimes\mathbb F_{p^3}}p^{-2\,\mathrm{wt}(T)},$$
   where $\mathrm{wt}$ is the Hamming weight over $\mathbb F_{p^3}$.
6. *Potts form.* Codewords of the cut code over $\mathbb F_{p^3}$ are $uG$ for potentials $u:V\to\mathbb F_{p^3}$ modulo constants, and $\mathrm{wt}(uG)$ is the number of bichromatic edges. So $\sum_Tt^{\mathrm{wt}T}=p^{-3}\sum_\sigma t^{\,n-\mathrm{mono}(\sigma)}$. At $t=p^{-2}$ this gives the displayed formula. Equivalently, by Greene's theorem it is the Tutte value $T_{M(\Gamma)}(x_0,y_0)$ with $y_0=p^2$, $x_0=(p^3+p^2-1)/(p^2-1)$ and $(x_0-1)(y_0-1)=p^3$, times an explicit nonzero factor.
7. *Hardness.* $(x_0,y_0)$ is neither on the hyperbola $H_1$ nor one of the eight special points. For $p=2$ it is $(11/3,4)$. So evaluating the Tutte polynomial of graphs there is $\#\mathsf P$-hard (Jaeger–Vertigan–Welsh 1990, cited from memory, not re-checked). Equivalently, the $Q=p^3$ ferromagnetic Potts model at $y=p^2$ is $\#\mathsf P$-hard. One oracle call plus division by $p^{4n-3}$ recovers $Z_{\mathrm{Potts}}$. ∎

**Machine checks.** An independent C++ check confirmed the formula of (i)–(ii) on $\Sigma_2\times S^1$ (5888 for both $D_8$ and $Q_8$; 702027 for both $H(\mathbb F_3)$ and $3^{1+2}_-$) and on $T^3$, and the graph identity in 26/26 graph cases, including a disconnected graph. An earlier C++ program computed the brute-force exponential sum over all $(x,y)$, the code sum, and the Tutte formula (exact up to double rounding) for seven graphs: at $p=2$ the triangle, the 2-path, the 4-cycle, and a double edge plus an edge; at $p=3$ the triangle, the path, and the double edge. All three quantities agree in 7/7 cases. By hand, the triangle at $p=2$ gives $Z=512+672+336=1520$ and $2^9\cdot1520=778240$, equal to the brute-force value. At $p=3$ it gives $3^9\cdot56187\approx1.10593\times10^9$, equal to the brute-force value.

**G1: effectivity (closed, modulo two citations).** The reduction needs polynomial-time output of a triangulation, or of a surgery diagram or Heegaard splitting, of the Sullivan realisation. Kirby–Melvin ([arXiv:math/0410358](https://arxiv.org/abs/math/0410358)) give a polynomial-time 0-framed surgery diagram realising a prescribed triple cup form, with one Borromean clasp per monomial, and Delaney–Maria–Samperton ([arXiv:2311.08514](https://arxiv.org/abs/2311.08514), Appendix C) convert a surgery diagram to a triangulation in polynomial time. G1 is closed modulo these two citations. The direct route sketched originally is as follows.
- The pieces are constant-size, and there are $b+2n$ summands.
- The relation curves are routed disjointly through a central punctured 3-ball. In dimension 3, arcs in general position are disjoint, and a grid embedding of polynomial size suffices.
- Integral Dehn surgery along a curve in a triangulation is polynomial: drill the neighbourhood and glue a layered solid torus.

Alternative: realise each monomial by a Borromean ($Y$-) surgery on $\#^bS^1\times S^2$. Matveev and Cochran–Gerges–Orr (cited from memory, not re-checked) show that this changes $\mu$ by exactly that elementary tensor and keeps $H_1$.

**Hyperbolic version: GAP.** The count depends only on $(H_1,\mu)$, which homology cobordism preserves (Ruberman), so a hyperbolic version follows once Ruberman's cobordism is shown to be polynomial-time effective. That effectivity is unchecked.

**Consistency with known results.**
- Samperton–Weiß Theorem 2 requires $\lvert H^2(M;Z(G))\rvert$ bounded. Here $H^2=\mathbb F_p^b$ with $b=\lvert V\rvert-1+2n$ unbounded, so the bound is necessary.
- The twisted quantum double $D^\omega(\mathbb Z_2^3)$ with the type-III cocycle $x_1x_2x_3$ is gauge equivalent to $D(D_8)$ (Goff–Mason–Ng, cited from memory, not re-checked). Its Dijkgraaf–Witten sum $\tfrac18\sum_{x,y,z}(-1)^{\langle x\cup y\cup z\rangle}$ is exactly $S_2(\mu)/8$. So (i) agrees with a known Morita equivalence and gives an independent check.
- Eisermann (cited in Samperton–Weiß): for nilpotent $G$, knot complements give constant counts. That case has $b=1$ and $\mu=0$, and the count is a constant.

**Relation to the open questions.**
- Samperton–Weiß §1.6 asks whether counting maps $\pi_1(M^3)\to D_8$ is hard; their Theorem 2 gives polynomial time for class-2 $G$ when $H^2$ is bounded. Their questions are answered by Galindo's theorem via the corollary above. Theorem A gives an independent elementary proof: $\#\mathsf P$-hard for $D_8$, $Q_8$ and every $p^{1+2}_\pm$, already on torsion-free $H_1$, exactly where $H^2$ is unbounded.
- Combined with their footnote, *existence* of a homomorphism with non-central image is in $\mathsf P$: it holds iff $b_1(M;\mathbb F_2)>0$, since $(u,0)$ always lifts. So $D_8$ gives a 3-manifold invariant with an existence/counting split: existence in $\mathsf P$, counting $\#\mathsf P$-complete.

**Hypothesis tags.**
- Exact: $\#\mathsf P$-hard (U). Under (L) or (Pr) it stays $\#\mathsf P$-hard: neither hypothesis gives $\mathsf P^{\#\mathsf P}=\mathsf P$.
- AJKR-scale additive approximation: $\mathsf{BPP}$ (U), by P1 below, and $\mathsf P$ under (Pr).
- Multiplicative approximation: #BIS-hard (A''), and in $\mathsf{BPP}^{\mathsf{NP}}$ by Stockmeyer since the count is a $\#\mathsf P$ function. The hypothesis touches neither side.

So for the TQFT $D(D_8)$, which Samperton–Weiß ask about in connection with BQP-universality, the collapse is vacuous: the AJKR scale is already classical, and every finer scale we can name is #BIS-hard or $\#\mathsf P$-hard independently of $\mathsf{BQP}$.

**A''.** The reduction multiplies by the explicit positive constant $p^{4n-3}$, so it is approximation-preserving. The ferromagnetic Potts model with $Q>2$ and $y>1$ is #BIS-hard to approximate (Goldberg–Jerrum, JACM 2012, cited from memory, not re-checked). $Q=8$ and $y=4$ qualify. SOUND (U), modulo that citation.

## 2. Theorem A*: dichotomy for every class-2 target

**Theorem A*.** Let $G$ be a finite group of nilpotency class exactly 2, with $A=Z(G)$, $B=G/A$, and alternating commutator pairing $c':B\times B\to A$. On closed oriented 3-manifolds with torsion-free $H_1$:
- $M\mapsto\#\mathrm{Hom}(\pi_1M,G)$ is $\#\mathsf P$-hard (polynomial-time Turing reductions, using G1).
- So for class $\le2$, on torsion-free inputs the count is in $\mathsf{FP}$ iff $G$ is abelian; on any class of inputs with bounded $b_1$ it is in $\mathsf{FP}$ by Samperton–Weiß Theorem 2 ($\mathsf{FP}$ when $\lvert H^2(M;A)\rvert$ is bounded). Hardness for every nonabelian finite $G$, beyond class 2, follows from Galindo's Theorem 1.2; the proof below is an independent elementary one for class 2.

**Proof.**
1. *General count.* By the proof of A(ii), for torsion-free $H_1=\mathbb Z^b$ with cup form $\mu$,
   $$\#\mathrm{Hom}(\pi_1M,G)=\lvert A\rvert^b\cdot\#\Big\lbrace\beta\in B^b:\ \sum_{i<j}\mu_{ijk}\,c'(\beta_i,\beta_j)=0\ \ \forall k\Big\rbrace.$$
   Expanding the indicator over characters $\chi\in\hat A^b$, the factor $\lvert A\rvert^b$ cancels:
   $$\#\mathrm{Hom}=\sum_{\chi\in\hat A^b}\sum_{\beta\in B^b}e\Big(\sum_k\chi_k\Big(\sum_{i<j}\mu_{ijk}\,c'(\beta_i,\beta_j)\Big)\Big).$$
2. *Graph form.* For a connected graph $\Gamma$, take $\mu=\sum_i\sum_jG_{ji}\,u_j^{*}\wedge e_i^{*}\wedge f_i^{*}$ as in A(iii). A monomial $(u_j,e_i,f_i)$ with coefficient $g$ contributes three terms:
   - $g\cdot\chi_{f_i}(c'(\beta_{u_j},\beta_{e_i}))$;
   - $-g\cdot\chi_{e_i}(c'(\beta_{u_j},\beta_{f_i}))$;
   - $g\cdot\chi_{u_j}(c'(\beta_{e_i},\beta_{f_i}))$.
3. *Potentials.* Put $\sigma=(\beta,\chi)\vert_U:V\to K:=B\times\hat A$, with the deleted vertex sent to 0, and let $(b_i,a_i)=\sigma(\mathrm{tail})-\sigma(\mathrm{head})$ for edge $i$.
4. *Local sums.* Sum over $\chi_{e_i},\chi_{f_i}\in\hat A$ and $\beta_{e_i},\beta_{f_i}\in B$. The $\chi$-sums force $\beta_{e_i},\beta_{f_i}\in C(b_i):=\lbrace\beta:c'(b_i,\beta)=0\rbrace$. Hence
   $$\#\mathrm{Hom}(\pi_1M_\Gamma,G)=\lvert K\rvert^{-1}\sum_{\sigma:V\to K}\ \prod_{\text{edges}}\psi(\sigma_u-\sigma_v),$$
   $$\psi(b,a)=\lvert A\rvert^2\sum_{x,y\in C(b)}a(c'(x,y))=\lvert A\rvert^2\cdot\lvert C(b)\rvert\cdot\#\lbrace x\in C(b):a\circ c'(x,\cdot)\vert_{C(b)}\equiv0\rbrace.$$
5. *Properties of $\psi$.*
   - $\psi$ is integral and strictly positive, since $x=0$ contributes.
   - $\psi$ is even: $\psi(-b,-a)=\psi(b,a)$, by swapping $x$ and $y$.
   - $\psi(0,0)=\lvert A\rvert^2\lvert B\rvert^2$.
   - For $b\neq0$, $C(b)\neq B$, because the radical of $c'$ is $Z(G)/A=0$. So $\psi(b,a)\le\lvert A\rvert^2\lvert C(b)\rvert^2<\psi(0,0)$.
6. *Bulatov–Grohe.* $W(\sigma,\tau)=\psi(\sigma-\tau)$ is therefore a symmetric, entrywise positive, non-constant matrix with constant diagonal. It is connected, has positive diagonal and is not of rank 1, since a positive rank-1 matrix with constant diagonal is constant. By the Bulatov–Grohe dichotomy (TCS 348, 2005; cited from memory, not re-checked) the partition function $Z_W(\Gamma)$ is $\#\mathsf P$-hard; it is multiplicative over components, so it stays hard on connected graphs. One oracle call times $\lvert K\rvert$ recovers it. ∎

**Check.** For the Heisenberg groups, $\psi=p^6$ at 0 and $p^4$ elsewhere, which recovers the Potts form of A(iii). A C++ brute-force count agreed with $Z_W/\lvert K\rvert$ in 9/9 cases, covering $H(\mathbb Z/4)$ (with $A=\mathbb Z/4$), the extraspecial group $2^{1+4}$, the cross-product group on $\mathbb F_2^3$ (with $A=\mathbb F_2^3$ of rank 3) and $H(\mathbb F_3)$, on the 1-edge ($T^3$), 2-path and triangle graphs.

## 3. Theorem A': relative version from the all-ring retract

**Statement.** Given a Boolean CNF $\varphi$, one can compute in polynomial time (subject to G1) a closed orientable 3-manifold $M_\varphi$, with torsion-free homology and hyperbolic up to the Ruberman gap, and an embedded based circle $A\subset M_\varphi$, with the following property. The map $A\to BD_8$ sending $A$ to the central element extends over $M_\varphi$ if and only if $\varphi$ is satisfiable. So relative $D_8$-extension is NP-complete, while absolute existence of a homomorphism with non-central image is in $\mathsf P$ (Section 1).

**Proof.**
- Write $\varphi$ as an integer arithmetic circuit $X$ whose $\mathbb F_2$-points are the satisfying assignments: Boolean wires, with clause products set to 0.
- The all-ring theorem of result #8, at $R=\mathbb F_2$, gives natural maps $X(\mathbb F_2)\to\mathrm{Hom}(\pi_1M_X,H(\mathbb F_2))_{[g_a,g_b]\mapsto(0,0,1)}\to X(\mathbb F_2)$ whose composite is the identity. So the marked set is nonempty iff $X(\mathbb F_2)\neq\varnothing$.
- Relative homotopy classes into the aspherical $K(D_8,1)$ equal marked homomorphisms, as in the proof of result #8.
- NP membership: guess the images of generators of a presentation and check the relators. ∎

The marked count is $\sum_{x\in X(\mathbb F_2)}\lvert\mathrm{SL}_2(\mathbb F_2)\rvert\cdot2^{\#\mathrm{central}}\cdot2^{\dim K(x)}$, where $K(x)$ is the kernel of the test-coordinate system. It is weighted, not parsimonious; the unmarked Theorem A supersedes it for counting.

## 4. Proposition P1: AJKR-scale Dijkgraaf–Witten approximation is classical

**Statement.** Fix a finite group $G$ and $\omega\in Z^3(G;U(1))$. Given a Heegaard splitting $(g,x)$, with $x$ a word of length $m$ in the Lickorish twists as in Theorem 1 of Alagic–Jordan–König–Reichardt (AJKR, [arXiv:1003.0923](https://arxiv.org/abs/1003.0923)), and $\varepsilon>0$, one can output $Z^\omega(M(g,x))/\lvert G\rvert^{g-1}\pm\varepsilon$ with probability $1-\delta$ in classical time $\mathrm{poly}(g,m,1/\varepsilon,\log1/\delta)$.

For $\omega=1$ the quantity is $\#\mathrm{Hom}(\pi_1M,G)/\lvert G\rvert^g$. It is exactly the AJKR normalisation, since $D=\lvert G\rvert$ for $D(G)$ and $\mathrm{WRT}=D^{g-1}\langle v\vert\rho(x)\vert v\rangle$.

**Proof ($\omega=1$).**
- Homomorphisms $\pi_1M\to G$ are the surface-group homomorphisms that kill the meridians of both handlebodies.
- Sample $\psi$ uniformly from the $G^g$ homomorphisms that kill the meridians of $H$. Push $\psi$ through the $m$ twists, each of which acts on the $2g$ generator images by a fixed substitution of bounded length. Test whether the result kills the meridians of $H'$. The success probability is $\#\mathrm{Hom}/\lvert G\rvert^g$, and a Chernoff bound gives the estimate.

For general $\omega$, triangulate $M(g,x)$ in $\mathrm{poly}(g,m)$ and evaluate $\langle\varphi^{*}\omega,[M]\rangle$ on the sampled $\varphi$. This is a bounded phase, so the same Hoeffding argument applies.

Under (Pr), $\mathsf{PromiseBPP}=\mathsf{PromiseP}$ gives a deterministic estimator. Under (L) alone, derandomising the estimate needs $\mathsf{prBPP}=\mathsf{prP}$, which is not known to follow; this is the circuit acceptance probability problem. **SOUND (U)/(Pr).** Priority unchecked; likely folklore.

**Contrast.** The converse in AJKR Theorem 1: for $\mathrm{SO}(3)_k$ with $k+2$ prime, the same normalisation is BQP-hard. P1 also covers $D(S_3)$, whose anyons are universal with measurement (as cited in Samperton–Weiß).

**Corollary.** Under (Pr), the AJKR problem is in $\mathsf P$ for every spherical fusion category Morita-equivalent to some $\mathrm{Vec}_G^\omega$, that is, every group-theoretical category. Unconditionally these are exactly in $\mathsf{BPP}$.

**OPEN (conjecture, no proof).** AJKR-scale estimation is in $\mathsf{BPP}$ exactly for weakly integral categories, in analogy with the property-F conjecture. Ising is weakly integral and not group-theoretical, and it is Clifford-simulable.

## 5. Theorem C: lens-space mapping complexity under (L)

**Classical facts (cited from memory, not re-checked).**
- Whitehead: $L(N,q)\simeq L(N,q')$ iff $qq'\equiv\pm n^2\pmod N$ for some $n$. The orientation-preserving case has one fixed sign.
- Equivalently, the linking forms $\lambda(g,g)=q/N$ are isometric up to that sign.
- Olum: a degree-$d$ map $L(N,q)\to L(N,q')$ with $\pi_1$-multiplier $a$ exists iff $d\equiv a^2\cdot(q'/q)^{\pm1}\pmod N$, in a fixed convention.
- Homeomorphism: $q'\equiv\pm q^{\pm1}$ (Reidemeister–Brody). This is trivial on parameter input.

**Theorem C.**

(i) **(L) ⇒ P.** Decide whether two triangulated closed oriented 3-manifolds with cyclic $H_1$ of order $N$ have isometric linking forms. This is oriented homotopy equivalence when both are promised to be lens spaces.
- $\lambda$ is computed from the triangulation by Smith normal form, in polynomial time.
- Isometry $\iff r'/r\in(\mathbb Z/N)^{\times2}$. Decide this from the factorisation of $N$: Legendre symbols at odd $p$, residues mod 8 at 2.

(ii) **QR-hard classically (randomised many-one).** Given a Blum integer $N$ and $x$ with Jacobi symbol $(x/N)=1$:
- Pick random $s_1,s_2$, and put $q=s_1^2$, $q'=x\cdot s_2^2\bmod N$.
- The sum of partial quotients of $N/q$ is $O(\log^2N)$ with probability $\ge1/2$, by Markov and the Yao–Knuth mean $(6/\pi^2)\ln^2N$ (cited from memory, not re-checked).
- Then $L(N,q)$ has a layered triangulation with that many tetrahedra (Jaco–Rubinstein, cited from memory, not re-checked), and likewise $L(N,q')$.
- The oriented equivalence holds iff $x$, or $-x$ under the other sign convention, is a square. For Blum $N$ these are complementary, so either convention gives a reduction.

(iii) **Search ≡ factoring.** Outputting the $\pi_1$-multiplier $a$ of an oriented homotopy equivalence:
- It is randomised-equivalent to factoring $N$, by Rabin: $a$ satisfies $a^2\equiv x\cdot(\text{known square})$, and a random root reveals a factor with probability $\ge1/2$.
- Under (L), **and assuming GRH for Dirichlet $L$-functions**, it is in $\mathsf{FP}$: factor $N$, use deterministic Tonelli–Shanks via Bach's bound on the least quadratic non-residue, then CRT and Hensel lifting. This does not need non-unique search (Principle U in [RationalTensorIsomorphism.md](RationalTensorIsomorphism.md#1-principle-u-which-hypothesis-gives-which-output)), because the factorisation is unique and the rest is deterministic.

**Crossover reading with result #21.**
- In result #21 every local datum agrees: the cohomology rings over every $\mathbb Z_{(p)}$ are isomorphic. The hardness is global (GI), and (L) does not touch it.
- For lens spaces and linking forms the global question is trivial: the homotopy type is determined by local data. The hardness lies entirely in *computing* the local data, which needs the factorisation of $\lvert H_1\rvert$. (L) erases it.

So the quantum hypothesis separates two layers: local computation collapses, local–global comparison does not. **SOUND (L)**, with classical inputs cited from memory.

**GAP.** The same QR-hardness should hold for 2-connected 7-manifolds with $H^4=\mathbb Z/N$, whose homotopy type is governed by the linking form (Crowley's classification, cited from memory, not re-checked). That would give a simply connected instance next to result #21. Unverified.

## 6. Entries the hypothesis does not move

- **Result #9 (Morse and CW complexity).** Pure existence and growth statements with no decision procedure. Turaev–Viro volume-growth lower bounds would need precision far below the AJKR window, which grows with $D^{2(g-1)}$.
- **Result #10 (immersion cutoff), under (L).** The arithmetic core of the solver at $m=2c$ is one inhomogeneous quadratic equation (Grunewald–Segal). With a hyperbolic summand and congruence conditions this includes "divisor in a residue class", which is factoring-type. But Pontryagin numbers of a triangulated manifold are bounded linearly by the number of simplices (local combinatorial formulas, cited from memory, not re-checked). So the integers are of unary size, and trial division already solves the arithmetic. The solver's coset enumeration is exponential in $b_c$ for topological reasons independent of $\mathsf{BQP}$.
- **Result #11 (Kapovich–Millson universality).**
  - For fixed $q\ge4$, $\mathbb F_q$-point counts of $\mathrm{PSL}_2$ character varieties of homology spheres are $\#\mathsf P$-complete (Kuperberg–Samperton, [arXiv:1707.03811](https://arxiv.org/abs/1707.03811), Theorem 1.1, since $\mathrm{PSL}_2(\mathbb F_q)$ is simple). (L) does not touch this.
  - The AJKR-scale estimate is in $\mathsf{BPP}$ by P1.
  - **OPEN:** fixed $M$ with varying $q$ in binary. No quantum point-counting algorithm is known for fixed higher-dimensional varieties. Kedlaya's quantum zeta algorithm covers curves (cited from memory, not re-checked), and for fixed curves Schoof–Pila is already classical polynomial.
- **Result #1 (uniform dichotomy).** The class-group backend affects only the running time of *constructing* the reduction. Under (L) that construction is faster (Biasse–Song), but the topological part (effective Postnikov stages, unbounded dimension) dominates, and the decision side is unchanged.
- **Arithmetic of six-manifolds in result #21.** With $b_2=2$, Wall's data is a binary cubic form. $\mathrm{GL}_2(\mathbb Z)$-equivalence of binary cubics is classically polynomial (Julia/Cremona reduction, cited from memory, not re-checked) for both signs of the discriminant, so Hallgren's algorithm is not needed. The GI-hard side is unaffected because GI is not known to be in $\mathsf{BQP}$.
- **Finite-quotient blindness in result #8.** Every finite and every TQFT-type test answers yes on the hard family, so classical Turaev–Viro estimates under (Pr) are blind. This has no content beyond undecidability.
- **Exact counts under an ETH-type assumption.** $S_2(\mu)=2^b\cdot\#\lbrace(x,y):\mu(x,y,\cdot)=0\rbrace$ is a #CSP with one auxiliary variable per monomial. *If one assumes* a #$k$-SAT algorithm running in time $2^{n/(\log n)^{1/2+o(1)}}$ (an assumption, not established here; it would refute ETH), exact $D_8$ counts follow in time $2^{O(s)/(\log s)^{1/2+o(1)}}$ on manifolds of size $s$. This is consistent with Theorem A.

## Withdrawn: Theorem B (Hopf factorisation levels in dimension six)

An earlier draft claimed a complexity spectrum for Hopf factorisation into **fixed** closed simply connected six-manifolds (result #5): NP-complete, factoring-equivalent (in $\mathsf P$ under (L)), and halting-complete families on affine parameter lattices. Those statements hold only when the boundary class is given by its coordinates in a fixed presentation of $\pi_3$. In the honest topological input model (a simplicial map $S^3\to M_F$ with $N$ simplices), the Hurewicz part is at most $N$ and the Hopf-type part is a linking number of two polygonal 1-cycles, hence $O(N^2)$. So every parameter has unary size, the NP-complete and factoring levels fall to $\mathsf P$ by brute force or trial division, and by Mahaney's theorem a sparse language cannot be NP-complete unless $\mathsf P=\mathsf{NP}$. Only "$\mathsf P$ or undecidable" survives, and there (L) moves nothing. The same distortion (the central element $z^e$ of the Nil target has word length $\Theta(\sqrt e)$) kills the analogous number-theoretic levels for result #8. Theorem B is withdrawn as a topological statement.

## References

- C. Galindo, *A complexity dichotomy for quantum invariants of 3-manifolds*, [arXiv:2605.06984](https://arxiv.org/abs/2605.06984), Theorem 1.2.
- C. Delaney, C. Maria, E. Samperton, [arXiv:2311.08514](https://arxiv.org/abs/2311.08514) (p. 4 and Appendix C).
- R. Kirby, P. Melvin, [arXiv:math/0410358](https://arxiv.org/abs/math/0410358).
- G. Alagic, S. Jordan, R. König, B. Reichardt, *Estimating Turaev–Viro three-manifold invariants is universal for quantum computation*, [arXiv:1003.0923](https://arxiv.org/abs/1003.0923).
- D. Aharonov, V. Jones, Z. Landau, *A polynomial quantum algorithm for approximating the Jones polynomial*, [arXiv:quant-ph/0511096](https://arxiv.org/abs/quant-ph/0511096).
- A. Bulatov, M. Grohe, *The complexity of partition functions*, Theoret. Comput. Sci. 348 (2005) (cited from memory, not re-checked).
- F. Jaeger, D. Vertigan, D. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Philos. Soc. 108 (1990) (cited from memory, not re-checked).
- L. A. Goldberg, M. Jerrum, *Approximating the partition function of the ferromagnetic Potts model*, J. ACM (2012) (cited from memory, not re-checked).
- G. Kuperberg, E. Samperton, *Computational complexity and 3-manifolds and zombies*, [arXiv:1707.03811](https://arxiv.org/abs/1707.03811).
- E. Samperton, M. Weiß, [arXiv:2602.02885](https://arxiv.org/abs/2602.02885) (v2).
- G. Kuperberg, [arXiv:0908.0512](https://arxiv.org/abs/0908.0512).
