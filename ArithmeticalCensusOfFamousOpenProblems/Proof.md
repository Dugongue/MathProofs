# Proofs for the census

Conventions. "Level $\le\Gamma$" means that ZFC (in all arithmetical rows, a weak subsystem) proves the problem equivalent to a sentence in $\Gamma$ (see Theorem 3 of CollapseDichotomyForAnalyticConjectures, abbreviated **CD**). "Thm 1" is the cell theorem of CD. "AF" is the companion package ArithmeticalFormsOfSixAnalyticConjectures. Tarski's decision procedure for real closed fields and the decidability of ACF$_0$/ACF$_p$ are used freely. "Face value" means the form obtained by literal transcription with the obvious codings. A face-value projective row carries an upper bound only.

Labels: **A** = arithmetical, proved here or in AF/CD (classical tools named). **B** = arithmetical modulo a named classical theorem we did not open. **C** = face-value projective, collapse plausible but not established. **D** = face-value projective, no collapse known.

## Number theory

1. **Riemann hypothesis** (A: $\Pi^0_2$; B: $\Pi^0_1$). RH iff for all rationals $\sigma>1/2$ and $T$, $\zeta$ has no zero in the compact rectangle $[\sigma,1]\times[0,T]$. $\zeta$ is computable there, and "$|\zeta|>0$ on a compact set" is $\Sigma^0_1$ (Thm 1, $\forall$-compact-open). So RH is $\Pi^0_2$. The $\Pi^0_1$ form is classical (Davis–Matiyasevich–Robinson 1976; Lagarias's $\sigma(n)\le H_n+e^{H_n}\log H_n$; not opened).
2. **Goldbach** (A, $\Pi^0_1$). Bounded search for each even $n$.
3. **Twin primes** (A, $\Pi^0_2$). $\forall N\exists p>N$.
4. **Collatz** (A, $\Pi^0_2$). $\forall n\exists k\ T^k(n)=1$. Family lower bound: the generalised Collatz problem is $\Pi^0_2$-complete (Kurtz–Simon 2007; not opened).
5. **Lehmer** (A). The Mahler measure $M(P)$ of an integer polynomial is a computable real, cyclotomicity is decidable, and "$M(P)\ge c$" is $\Pi^0_1$ for computable $c$. Lehmer's strong form ($M(P)\ge M(L)$ for the Lehmer polynomial $L$, for all non-cyclotomic irreducible $P\neq x$) is $\Pi^0_1$. The weak form ($\exists c>1$) is $\Sigma^0_2$.
6. **Schanuel** (A, $\Pi^0_3$). Repository package LogicalFormOfSchanuelsConjecture, Theorem 2.
7. **abc** (A, $\Pi^0_3$). $\forall\varepsilon=p/q\ \exists K\ \forall(a,b,c)$: $c^q<K^q\mathrm{rad}(abc)^{p+q}$, a decidable matrix.
8. **Birch–Swinnerton-Dyer, rank part** (B, $\Pi^0_2$). "$\mathrm{rank}\,E(\mathbb Q)\ge r$" is $\Sigma^0_1$: there are points with non-zero Néron–Tate regulator, a computable real. "$\mathrm{ord}_{s=1}L(E,s)\ge r$" is $\Pi^0_1$: the derivatives at $1$ are computable reals. This uses the analytic continuation from modularity (Wiles, Breuil–Conrad–Diamond–Taylor), not opened. So $\forall E\,\forall r\,[(\Sigma^0_1\to\Pi^0_1)\wedge(\Pi^0_1\to\Sigma^0_1)]$ is $\forall(\Pi^0_1\wedge\Sigma^0_1)=\Pi^0_2$.
9. **Littlewood** (A, $\Pi^0_2$; face value $\Pi^1_1$). AF Theorem 2.1.
10. **Erdős on progressions**, $k\ge4$ (A; $\Sigma^0_2$ per $k$, $\Pi^0_3$ overall; face value $\Pi^1_1$). AF Theorem 1.1.
11. **Erdős–Turán on additive bases** (A, $\Pi^0_2$; face value $\Pi^1_1$). Claim: if $B$ is an asymptotic basis of order 2 then $r_B(n)=\#\{(a,b)\in B^2:a+b=n\}$ is unbounded. Counterexample for given $(k,N)$: $B\in2^{\mathbb N}$ with every $n\ge N$ a sum of two elements of $B$ and $r_B(n)\le k$ for all $n$. Both conditions involve only elements $\le n$ for each $n$, so they are $\Pi^0_1$ (closed). By Thm 1 (compact, closed, $\exists$), non-emptiness is $\Pi^0_1$, so the negation is $\exists k,N\,\Pi^0_1=\Sigma^0_2$.

## Combinatorics

12. **$R(5,5)=43$** (A, $\Delta^0_0$). A bounded statement about 2-colourings of $K_{43}$ and $K_{42}$, decidable by finite search; currently $43\le R(5,5)\le46$.
13. **Hadwiger–Nelson** (A; each "$\chi(\mathbb R^2)\le k$" is $\Pi^0_1$, so the value is a Boolean combination; face value: a quantifier over all colourings of $\mathbb R^2$, beyond projective). de Bruijn–Erdős: a graph is $k$-colourable iff all its finite subgraphs are. Proof: compactness of $k^V$ (Tychonoff; uses choice). "$G$ is realisable as a unit-distance graph in $\mathbb R^2$" is an existential sentence of RCF, so decidable. Hence "$\chi(\mathbb R^2)>k$" iff some realisable finite $G$ is not $k$-colourable: $\Sigma^0_1$. de Grey's $\chi\ge5$ is such a finite witness. Variant: the *Borel* chromatic number "$\chi_B(\mathbb R^2)\le k$" is face-value $\Sigma^1_2$ (Borel codes, $\Pi^1_1$ conditions). It is not counted.
14. **Erdős–Szekeres** $ES(n)=2^{n-2}+1$ (A, $\Pi^0_1$). For each $n$ the statement is a sentence of RCF.
15. **Union-closed sets** (A, $\Pi^0_1$). Decidable for each finite family.
16. **Sunflower (Erdős–Rado), 3 petals** (A, $\Sigma^0_2$). $\exists C\ \forall k\ \forall$ finite families.
17. **Lonely runner** (B, $\Pi^0_1$; face value $\Pi^1_1$). For integer speeds each instance is decidable: the good times form a finite union of intervals with rational endpoints. The real-speed form "$\forall v\in\mathbb R^n$ distinct $\exists t$ closed" is in the cell ($\sigma$-compact, $\forall$, $F_\sigma$ matrix), which is complete by Thm 1. The reduction to integer speeds is a published theorem (Bohman–Holzman–Kleitman 2001; not opened).
18. **Hadwiger's graph colouring conjecture** (A, $\Pi^0_1$).

## Algebra, real and complex geometry

19. **Jacobian conjecture** (A, $\Pi^0_1$; face value over $\mathbb C$). For fixed $(n,d)$, "$\det JF\equiv1\Rightarrow F$ injective" is a first-order sentence of ACF$_0$ and so is decidable. The conjecture is $\forall n,d$ of a decidable predicate.
20. **Sendov** (A, $\Pi^0_1$). For fixed degree, "$\forall z_1..z_n\in\overline{\mathbb D}\ \forall i\ \exists w\ (p'(w)=0\wedge|w-z_i|\le1)$" with $p=\prod(z-z_j)$ is an RCF sentence. Tao proved it for all sufficiently large degree, ineffectively (not opened).
21. **Smale's 6th problem** (finiteness of relative equilibria for fixed $n$ and every positive mass vector) (A, $\Pi^0_1$). After introducing $r_{ij}>0$ with $r_{ij}^2=|q_i-q_j|^2$, the central configurations modulo similarity form a semialgebraic family over the masses. "Finite" is first-order: every point is isolated, and a semialgebraic set with only isolated points has finitely many components, hence is finite. So each $n$ gives an RCF sentence.
22. **Hilbert 16, finiteness** (A, $\Pi^0_4$). AF Theorem 4.2.
23. **MLC** (A, $\Pi^0_3$); density of hyperbolicity (A, $\Pi^0_2$). AF Theorem 6.2.
24. **Periodic Navier–Stokes** (A modulo Tao Theorem 1.4 (opened) and effective local theory, $\Pi^0_3$; face value $\Pi^1_1$). AF Theorem 5.1.

## Analysis and PDE: face-value projective rows

25. **Navier–Stokes on $\mathbb R^3$, Clay formulation** (D, face value $\Pi^1_1$). Uniqueness and local existence reduce "$\exists$ global smooth solution" to "$\forall T: T^\ast(u_0)>T$". $T^\ast(u_0)>T$ is open in the data and $\Sigma^0_1$. So the statement is $\forall u_0\in\mathcal S$ (non-$\sigma$-compact Polish) of an open matrix: the complete $\Pi^1_1$ cell. Blow-up is $\Sigma^1_1$ (closed matrix "$T^\ast\le T$"). No quantitative equivalence is known; Tao's closing remark (arXiv 0710.1604, opened) names the failure of compactness under translations.
26. **3D Euler, finite-time blow-up from smooth finite-energy data on $\mathbb R^3$** (D, face value $\Sigma^1_1$). Same analysis: $\exists u_0$, closed matrix $T^\ast(u_0)\le T$.
27. **Kakeya, Hausdorff form, $n\ge4$** (D, face value $\Pi^1_1$). CD Corollary 5.1. The upper-Minkowski form is $\Pi^0_2$ (A). For $n=3$ a proof has been announced (Wang–Zahl, arXiv 2502.17655; not opened).
28. **Square peg (Toeplitz)** (D, face value $\Pi^1_1$). For $\gamma\in C(S^1,\mathbb R^2)$, injectivity is $\Pi^0_2$: $\forall\varepsilon$, the compact set $\{|s-t|\ge\varepsilon\}$ satisfies the open condition $\gamma(s)\neq\gamma(t)$. "An inscribed square of side $\ge\varepsilon$" is closed in the compact $(S^1)^4$, hence $\Pi^0_1$. A counterexample is $\exists\gamma$ with a $\Pi^0_2\wedge\Pi^0_2$ matrix over a non-$\sigma$-compact space: a complete $\Sigma^1_1$ cell. By CD Corollary 2.1 the known smooth case (dense) cannot transfer: inscribed squares can degenerate.
29. **Furstenberg's $\times2,\times3$ conjecture** (D, face value $\Pi^1_1$). Over the compact space $\mathcal P(\mathbb T)$: invariance is closed, ergodicity is $G_\delta$ (mean ergodic averages of a dense set of $f$), and "Lebesgue or finitely supported" is closed $\vee\ \Sigma^0_2$. A counterexample lies in the cell (compact, $G_\delta$, $\exists$), which is complete by Thm 1. Using Rudolph–Johnson (positive entropy implies Lebesgue; not opened), a counterexample exists iff some invariant non-atomic $\mu$ has $h_{\times2}(\mu)=0$. Entropy is upper semicontinuous for the expansive map $\times2$, so $\{h=0\}$ is $G_\delta$, and non-atomicity is $G_\delta$: still the same cell.

## Operator algebras and functional analysis

30. **Invariant subspace problem, separable Hilbert space** (D, face value $\Pi^1_2$; counterexample $\Sigma^1_2$). "$T$ has a non-trivial closed invariant subspace" iff $\exists x,y\neq0\ \forall n\ \langle T^nx,y\rangle=0$. This is $\exists$ over $H\times H$ (non-$\sigma$-compact) of a closed $\wedge$ open matrix, i.e. $\Sigma^1_1(T)$, so the problem is $\forall T\in B(H)_1\ \Sigma^1_1(T)=\Pi^1_2$. Weak compactness of the ball does not help: $\langle T^nx,y\rangle$ is not jointly weakly continuous, and $x\neq0$ is not weakly closed. False for Banach spaces (Enflo; Read on $\ell^1$). A 2023 preprint claims a proof for Hilbert space; we treat the problem as open.
31. **Connes embedding** (B, $\Pi^0_2$; refuted; calibration). Through Kirchberg's and Ozawa's equivalences and the Tsirelson problem, CEP iff $\omega_{qa}(G)=\omega_{qc}(G)$ for all nonlocal games $G$. $\omega_{qa}$ is lower semicomputable (finite-dimensional strategies) and $\omega_{qc}$ is upper semicomputable (NPA hierarchy). Equality is $\forall G\,\forall r<s$ rational: $\neg(\omega_{qa}\le r\wedge\omega_{qc}\ge s)$, i.e. $\forall\,\neg(\Pi^0_1\wedge\Pi^0_1)=\Pi^0_2$. Ji–Natarajan–Vidick–Wright–Yuen (MIP$^\ast$ = RE) refuted it. The face-value form quantifies over all II$_1$ factors and ultrapowers.
32. **Kadison–Singer** (B, $\Sigma^0_2$; solved; calibration). By Anderson's paving equivalence (not opened): $\exists r\ \forall n\ \forall A\in M_n$ with zero diagonal and $\|A\|\le1$, there is a partition into $r$ blocks with $\|P_iAP_i\|\le1/2$. The inner condition is closed in $A$ over a compact set, hence $\Pi^0_1$ by density. So the statement is $\exists r\,\forall n\,\Pi^0_1=\Sigma^0_2$. Proved by Marcus–Spielman–Srivastava. The face value (pure states on $\ell^\infty$, i.e. ultrafilters) is beyond projective.
33. **Kaplansky's zero-divisor, unit, idempotent conjectures** (A, $\Pi^0_2$). AF Theorem 3.1. Unit: refuted (Gardam).
34. **Banach–Mazur rotation problem** (D, face value $\Pi^1_3$). Code separable Banach spaces as norms on $c_{00}(\mathbb Q)$ (a Polish space of codes). "$X$ is Hilbert" is $\Pi^0_1$ (parallelogram law on a dense set; Jordan–von Neumann). The surjective linear isometries $\mathrm{Iso}(X)$ form a $G_\delta$ set of operator codes. "Transitive" means $\forall x\in S_X\ \exists T\in\mathrm{Iso}(X)\ Tx_0=x$, which is $\Pi^1_2(X)$. So "transitive $\Rightarrow$ Hilbert" is $\forall X(\Sigma^1_2\vee\Pi^0_1)=\Pi^1_3$. This is the only census item above the Shoenfield ceiling at face value. We did not reduce it. The Effros theorem gives "transitive iff almost transitive and some orbit is open", which does not lower the count. The *almost* transitive analogue is false (Gurarij space; $L_p$, Pełczyński–Rolewicz).

## Topology

35. **Andrews–Curtis** (A, $\Pi^0_2$). $\forall$ balanced presentations ($\Sigma^0_1$: presents the trivial group $\to\Sigma^0_1$: an AC-trivialisation exists).
36. **Smooth 4-dimensional Poincaré** (A, $\Pi^0_2$). Smooth = PL in dimension 4. A finite simplicial complex is a PL 4-manifold iff its vertex links are PL 3-spheres, which is $\Sigma^0_1$ by Pachner-move search. It is a homotopy sphere iff it is simply connected ($\Sigma^0_1$) with the homology of $S^4$ (decidable), by Hurewicz and Whitehead. "PL-homeomorphic to $S^4$" is $\Sigma^0_1$. So the statement is $\forall(\Sigma^0_1\to\Sigma^0_1)=\Pi^0_2$.
37. **Whitehead asphericity** (D, face value $\Pi^1_1$; finite-complex version A, $\Pi^0_3$). For a finite 2-complex $K$ with $\pi=\pi_1K$: $\pi_2K\neq0$ iff some $x\in\mathbb Z[\pi]^r$ has $\partial_2x=0$ ($\Sigma^0_1$) and $x\neq0$ ($\Pi^0_1$), which is $\Sigma^0_2$. Homotopy groups commute with directed unions, so a non-aspherical subcomplex contains a finite non-aspherical one. A Löwenheim–Skolem closure (adding the finitely many cells of each null-homotopy, $\omega$ times) makes the ambient aspherical complex countable. Asphericity of a countable complex $L$ is $\Pi^0_2(L)$. So a counterexample is $\exists$ finite $K$ $\exists$ countable $L\supseteq K$ ($\mathbb N^{\mathbb N}$-coded) with a $\Pi^0_2$ matrix: a complete $\Sigma^1_1$ cell. Restricted to finite $L$: $\forall L,K(\Pi^0_2\to\Pi^0_2)=\Pi^0_3$.
38. **Borel conjecture** (C). At face value (compact metric coding of closed manifolds, homotopy equivalences and homeomorphisms) it is projective; we did not compute the exact level. In dimensions $\ge5$, surgery theory (Ranicki's algebraic surgery exact sequence, not opened) expresses the structure set algebraically in terms of $\pi_1$, which is finitely presented, and the dimension. This should make it arithmetical. Not established here.
39. **Hilbert–Smith** (D, face value $\Pi^1_1$). A counterexample is $\exists$ a manifold (coded by a countable complex, or a Polish space with charts) and $\exists$ a continuous action of $\mathbb Z_p$ (a real code), with closed action axioms and $\Pi^0_2$ faithfulness: a $\Sigma^1_1$ cell. Known in dimension $\le3$ (Pardon 2013).
40. **Hodge conjecture** (C, face value $\Pi^1_1$). Over a family over $\mathbb Q$ with parameter $t\in\mathbb C^N$: "$\alpha$ is Hodge at $t$" is closed. "$\alpha$ is algebraic at $t$" is $\exists$ over the $\sigma$-compact space of cycle coefficients with an $F_\sigma$ matrix, hence $\Sigma^0_2(t)$. So the statement is $\forall t$ over a $\sigma$-compact space of an $F_\sigma$ matrix: a complete cell at face value. Cattani–Deligne–Kaplan (Hodge loci are algebraic; not opened) plus Baire on irreducible components reduce it to countably many covering statements. These would be arithmetical if the components were defined over $\overline{\mathbb Q}$, which is an absolute-Hodge-type statement. Not established.

## Count

* A: rows 1–7, 9–16, 18–24, 33, 35, 36 = **25**. B: rows 8, 17, 31, 32 = **4**. So **29 of 40 are arithmetical**.
* Levels of the 29: $\Delta^0_0$: 1 (R(5,5)). $\Pi^0_1$: 10 (RH via B, Goldbach, Lehmer strong, Erdős–Szekeres, union-closed, lonely runner, Hadwiger graph, Jacobian, Sendov, Smale 6). Boolean combination of $\Sigma^0_1$/$\Pi^0_1$: 1 (Hadwiger–Nelson). $\Sigma^0_2$: 2 (sunflower, Kadison–Singer). $\Pi^0_2$: 9 (twin primes, Collatz, BSD-rank, Littlewood, Erdős–Turán, Connes, Kaplansky, Andrews–Curtis, smooth 4D Poincaré). $\Pi^0_3$: 5 (Schanuel, abc, Erdős progressions, MLC, periodic NS). $\Pi^0_4$: 1 (Hilbert 16).
* Of the 29, **16 have a projective face value** (a quantifier over reals, sets, groups or operator algebras) that collapses: RH (quantifier over $s\in\mathbb C$), Schanuel, Littlewood, Erdős progressions, Erdős–Turán, lonely runner, Hadwiger–Nelson, Jacobian (over $\mathbb C$), Sendov, Smale 6, Hilbert 16, MLC, periodic NS, Connes, Kadison–Singer, Kaplansky.
* C (projective at face value, collapse plausible): **2** (Borel, Hodge).
* D (projective at face value, no collapse known): **9**: NS on $\mathbb R^3$, Euler blow-up, Kakeya (Hausdorff), square peg, Furstenberg, Whitehead, Hilbert–Smith ($\Pi^1_1$/$\Sigma^1_1$); invariant subspace ($\Pi^1_2$); Banach–Mazur rotation ($\Pi^1_3$).
* Of the 9: seven have a counterexample of $\Sigma^1_1$ form, so each is equivalent to the unsolvability of one explicit system over a $\Sigma^1_1$-complete ring (e.g. $\mathcal O(\mathbb C^2)$ with $z_j,e^{2\pi iz_j}$). Invariant subspace ($\Sigma^1_2$ counterexample) and Banach–Mazur ($\Sigma^1_3$) lie *outside* the reach of a $\Sigma^1_1$ compiler at face value.
* Proven projective lower bounds for any of the 40 sentences: **0**. CD Theorem 3 shows such a bound would be an independence result.

## Observation: the collapse obstruction is the proof obstruction

For each D row, the reason the face-value form fails the hypotheses of the cell theorem coincides with a widely recognised technical obstacle in the field:
- NS on $\mathbb R^3$: loss of compactness under translation and scaling (Tao's remark).
- Kakeya: Hausdorff versus Minkowski, i.e. a $G_\delta$ versus a closed condition (CD Corollary 5.1).
- Square peg: degeneration of squares (CD Corollary 2.1).
- Furstenberg: zero entropy is $G_\delta$, while Rudolph's positive-entropy theorem handles the closed part.
- Invariant subspaces: weak non-compactness and the lack of joint weak continuity.
- Whitehead: the infinite ambient complex (the infinite case in Howie's reduction).
- Hilbert–Smith: non-compact spaces of actions.
- Banach–Mazur: exact transitivity of an orbit, as opposed to density.

This is an observation, not a theorem. But it is checkable, and it gives the census a predictive use. A new compactness theorem for one of these problems would collapse its logical form, and conversely.
