# Companions to Manin's extension threshold: finiteness, local-to-global, fixed points, groups, homogeneous systems

Manin's dichotomy says that extension of maps into a simply connected finite complex $Y$ is decidable below the degree $d_0(Y)+1$ of the first rational relation and, by the proof of his Conjecture 7.2, $\Sigma^0_1$-complete at that degree. This package studies neighbouring problems at the same threshold. Finiteness of $[X,S^{2k}]$ changes behaviour at the same dimension $4k$ as extension, but with the arithmetic of Hilbert's tenth problem over $\mathbb Q$ rather than over $\mathbb Z$, using the known fact (Poonen 2009; reproved here in a few lines) that rational points on projective varieties are as hard as Hilbert's tenth problem over $\mathbb Q$. Odd rational homotopy makes finiteness decidable in every dimension. With one top cell, extension into $\mathbb CP^n$ is decidable for $n=1$, equivalent to the cubic case of Hilbert's tenth problem for $n=2$, and $\Sigma^0_1$-complete for $n\ge3$. At the threshold, extension into every $\pi$-finite target is equivalent to $\hat{\mathbb Z}$-solvability of explicit polynomial systems, hence decidable, while integral extension is equivalent to $\mathbb Z$-solvability of the same systems. For $\mathbb Z/p$-actions with fixed points, equivariant extension is $\Sigma^0_1$-complete unless the fixed-set inclusion is rationally an H-map, and an explicit involution shows this condition is not automatic. Constant-free equations with central right sides are already undecidable in every finitely generated virtually nilpotent, non-virtually-abelian group. Finally, the homogeneous version of Manin's bilinear problem is trivial for isotropic maps and has the arithmetic of Hilbert's tenth problem over the field for multiplication maps. Two further files treat integer bilinear systems by the number of unknowns on one side (decidable up to two, undecidable from twelve) and multiplication in non-commutative rings.

**Status:** written proofs, informal, not independently audited.

## Results

| Result | Status | File |
|---|---|---|
| $\mathrm{PROJ}(\mathbb Q)\equiv_m\mathrm{QPROJ}(\mathbb Q)\equiv_m\mathrm{HTP}(\mathbb Q)$ | Proved (Lagrange only). **Not new:** known from Poonen (2009) and already in this repository for all global fields of characteristic $\neq2$; see the correction below | [ProjectivePointsAndFiniteness.md](ProjectivePointsAndFiniteness.md), Theorem 1 |
| $[X,S^{2k}]$ infinite iff $H^{4k-1}(X;\mathbb Q)\neq0$ or some $\xi\neq0$ has $\xi^2=0$; decidable for $\dim X\le4k-1$; infiniteness $\equiv_m\mathrm{HTP}(\mathbb Q)$ at $\dim X=4k$; same lower bound for a wider class of targets | Proved; undecidability conditional on (H$_\mathbb Q$) | [ProjectivePointsAndFiniteness.md](ProjectivePointsAndFiniteness.md), Theorems 2, 2′ |
| Odd rational homotopy: $[X,Y]$ infinite iff $H^n(X;\mathbb Q)\neq0$ for some $n$ with $\pi_n(Y)\otimes\mathbb Q\neq0$; decidable in every dimension | Proved, with one input from the companion manuscript (scaling lemma) | [ProjectivePointsAndFiniteness.md](ProjectivePointsAndFiniteness.md), Theorem 3 |
| $\mathbb CP^n$ with one top cell $\equiv_m$ one integer equation of degree $\le n+1$ | Proved; $n=1$ uses Siegel / Grunewald–Segal (not reread) | [OneTopCell.md](OneTopCell.md) |
| At the cutoff: integral extension $\Leftrightarrow$ $\mathbb Z$-points, profinite extension $\Leftrightarrow$ $\hat{\mathbb Z}$-points of the same explicit systems; profinite problem decidable | Proved given the twisted finite congruence model (substitution described, not rewritten) and Ax's theorem (statement read in Derakhshan–Macintyre); non-uniform in $Y$ | [LocalExtension.md](LocalExtension.md), Theorem 1 |
| Profinite extension decidable in every dimension for two-stage targets ($S^{2k}$, $\mathbb CP^n$, $\mathbb HP^n$, products with odd spheres) | Proved in the per-dimension, non-uniform sense; same inputs | [LocalExtension.md](LocalExtension.md), Theorem 2 |
| A $4$-dimensional pair for $S^2$ in the profinite problem but not extendable, from $(x^2-2)(x^2-17)(x^2-34)$ | Proved | [LocalExtension.md](LocalExtension.md), Example 3 |
| Hasse principle exactly up to $d_0$; single-prime witnesses; Sha empty below and $\Pi^0_1$-complete at $d_0+1$; any prime can carry the obstruction; exponentially large witnesses | Short corollaries of known results | [LocalExtension.md](LocalExtension.md), §8 |
| Fixed points: $\mathbb Z/p$-equivariant extension with simply connected fixed set is $\Sigma^0_1$-complete unless $Y,F$ are rational H-spaces and $F\to Y$ is rationally an H-map; explicit involution on $S^3\times S^3\times S^{11}$ | Hardness proved given the Brown–Szczarba/Haefliger model (recalled); decidable side conditional on algorithmic infrastructure | [FixedPoints.md](FixedPoints.md) |
| Constant-free equations in virtually nilpotent groups: decidable iff virtually abelian; central right sides from a fixed finite set suffice; one fixed word map with non-recursive image | Fixed-right-side version proved given the bilinear theorem (Koymans–Pagano); one-parameter version checked by its author only | [GroupEquations.md](GroupEquations.md) |
| Homogeneous bilinear systems: isotropic maps trivial; designated version for orders in division algebras $\equiv_m\mathrm{HTP}_\mathbb Z(D)$ (three terms, $\pm1$); biprojective version for $\mathcal O_K$ $\equiv_m\mathrm{PROJ}_\mathbb Z(K)$, $\equiv_m\mathrm{HTP}_\mathbb Z(K)$ (elementary proof with a real place; in general by a cited theorem); two terms decidable | Proved; undecidability conditional on HTP over the field | [HomogeneousBilinear.md](HomogeneousBilinear.md), §§1–6 |
| Finiteness of solution sets of Manin's systems: $\Pi^0_1$-complete when $B$ is degenerate or its isometry group is infinite; $\equiv_m$ integer-polynomial finiteness when the isometry group is finite and $C(B)\to\mathbb Z$ exists | Proved; $\Sigma^0_2$-completeness conditional on (H$_{\mathrm{ff}}$) | [HomogeneousBilinear.md](HomogeneousBilinear.md), §7 |
| Integer bilinear systems with $r$ unknowns on one side: decidable for $r\le2$ (Thue equations and Pell orbits; the Hasse principle fails); $r=3$ contains integer points on plane curves; undecidable for $r\ge12$; a fixed map on $\mathbb Z^{13}\times\mathbb Z^N$ with non-recursive image | $r\le2$ proved given Baker's theorem and reduction theory of binary quadratic forms (quoted); $r\ge12$ rests on Sun's 11-unknown theorem (quoted). Completes a sketch already in this repository | [FewLeftUnknowns.md](FewLeftUnknowns.md) |
| Multiplication in non-commutative rings: the bilinear problem equals the Diophantine problem with constants iff frames are rigid iff the ring is directly finite; undecidable for $k[G]$ with $k$ infinite of finite type and any $G$; for polycyclic-by-finite $G$ decidable iff finite; undecidable when some infinite-order element has a finitely generated virtually abelian virtual centraliser; the finite-image criterion fails without finite generation | Proved with standard tools; moderate. The existence of a finitely generated infinite ring with decidable problem is open | [NoncommutativeRings.md](NoncommutativeRings.md) |

## Correction (added after first publication)

The first version of this package said that Lemma 1.1 of the projective-points file closes a question recorded as open in this repository, and listed $\mathrm{HTP}_\mathbb Z(K)\le_m\mathrm{PROJ}_\mathbb Z(K)$ for totally imaginary $K$ as open. Both statements were wrong about prior work.

- B. Poonen, *Existence of rational points on smooth projective varieties*, J. Eur. Math. Soc. 11 (2009), arXiv:0712.1782, proves for every number field that an algorithm for rational points on smooth projective geometrically integral varieties gives one for arbitrary varieties.
- [HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md](https://github.com/Dugongue/MathProofs/blob/main/HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md), §1, in this repository already gives a many-one reduction from affine systems to projective ones over every global field of characteristic $\neq2$, by an anisotropic quaternary slack form; this covers totally imaginary fields.

So $\mathrm{PROJ}(\mathbb Q)\equiv_m\mathrm{HTP}(\mathbb Q)$ is not a new result. Lemma 1.1 is an elementary alternative proof over fields with a real place (Lagrange or Siegel only). The applications to finiteness of $[X,S^{2k}]$ are unaffected, and the homogeneous bilinear theorem now holds for every number field by citation.

## What was already known in this repository

- [LensLiteratureClosures/ComputationalTopology.md](https://github.com/Dugongue/MathProofs/blob/main/LensLiteratureClosures/ComputationalTopology.md), Theorem 1, already has the finiteness criterion for $[X,S^{2n}]$ and its hardness for rational points on projective varieties at dimension $4n$, with the same encoding by Whitehead products. New here: the exact many-one equivalence of infiniteness with $\mathrm{HTP}(\mathbb Q)$ (via Theorem 1 of the projective-points file), a proof of the criterion by a telescope argument, the wider class of targets of Theorem 2′, and the odd-rational-homotopy theorem.
- [Top30InformalProofs/18/rational-separability.md](https://github.com/Dugongue/MathProofs/blob/main/Top30InformalProofs/18/rational-separability.md), Theorem A, has the compactness step (compact Hilbert's tenth problem over $\mathbb Q$ is $\mathrm{HTP}(\mathbb Q)$, by the same $\sqrt2$ device) and records as open whether the projective closure separates the projective problem from $\mathrm{HTP}(\mathbb Q)$. That question was already answered by Poonen (2009) and by [HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md](https://github.com/Dugongue/MathProofs/blob/main/HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md); Lemma 1.1 of the projective-points file is a short alternative proof (see the correction above).
- [ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md), Theorem T2, states as a sketch that bilinear maps with $\min(m,n)\le2$ have recursive image. [FewLeftUnknowns.md](FewLeftUnknowns.md) proves the uniform version in full and improves the bound for a non-recursive image from $2002$ to $13$.
- [Top10CrossoverProofs/BilinearComplexityTrichotomy.md](https://github.com/Dugongue/MathProofs/blob/main/Top10CrossoverProofs/BilinearComplexityTrichotomy.md) has the trichotomy zero / finite nonzero / infinite value module $\Rightarrow$ trivial / NP-complete / c.e.-complete. Only the pathwidth remark in [HomogeneousBilinear.md](HomogeneousBilinear.md), §8, is added.
- The dichotomy for group equations with constants in virtually nilpotent groups is in [VirtuallyNilpotentExtension/README.md](https://github.com/Dugongue/MathProofs/blob/main/VirtuallyNilpotentExtension/README.md), §2, and [VirtuallyNilpotentExtension/Effectivity.md](https://github.com/Dugongue/MathProofs/blob/main/VirtuallyNilpotentExtension/Effectivity.md). Roman'kov's class-two group with undecidable commutator equation is recorded in [ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md), §3. New here is the constant-free statement for every such group.
- Equivariant extension for free actions and for a single orbit type is in [ComplexityLensTierCollapse/README.md](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensTierCollapse/README.md) (see also [ManinLensFallout/EquivariantExtensionTrichotomy.md](https://github.com/Dugongue/MathProofs/blob/main/ManinLensFallout/EquivariantExtensionTrichotomy.md) for free sources). The first file states that interacting stabilizer types "require a separate argument"; [FixedPoints.md](FixedPoints.md) supplies the hardness side of that argument for $\mathbb Z/p$.
- Local-to-global: the failure of the Hasse principle at $d_0+1$ (a family extending after inverting $2$ and after inverting $3$, with integral extension halting-complete) is §2 of [ManinTop20/ManinNewProofs.md](https://github.com/Dugongue/MathProofs/blob/main/ManinTop20/ManinNewProofs.md), and finite $\pi$-finite witnesses below the cutoff are in [UniformTargetCompilerCP2/PositiveCompletion.md](https://github.com/Dugongue/MathProofs/blob/main/UniformTargetCompilerCP2/PositiveCompletion.md). The remarks in [LocalExtension.md](LocalExtension.md), §8, are short corollaries of these. The decidability of the profinite problem at and beyond the cutoff is not in the repository; its proof adapts [ManinExtensionProgram/FiniteCongruenceModel.md](https://github.com/Dugongue/MathProofs/blob/main/ManinExtensionProgram/FiniteCongruenceModel.md) to twisted spaces.
- Manin's Conjecture 7.2 and the sharp extension threshold, used throughout, are in [BilinearDiophantineUndecidability/PROOF.md](https://github.com/Dugongue/MathProofs/blob/main/BilinearDiophantineUndecidability/PROOF.md) and [TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md); the uniform dichotomy is in [UniformTargetPureProof/README.md](https://github.com/Dugongue/MathProofs/blob/main/UniformTargetPureProof/README.md); the finite-image dichotomy over finite-type rings and the fixed-array and two-term forms of the bilinear theorem are in [PortfolioTop30/ManinExtensions.md](https://github.com/Dugongue/MathProofs/blob/main/PortfolioTop30/ManinExtensions.md).

## Conditional inputs

**Named hypotheses.**
- (H$_\mathbb Q$) Hilbert's tenth problem over $\mathbb Q$ is undecidable. Open; never used as a fact. (BB) The claim of Bhargava and Burungale (preprint) that $\mathbb Z$ is Diophantine in $\mathbb Q$; it would give $\Sigma^0_1$-completeness of $\mathrm{HTP}(\mathbb Q)$. Used only as a hypothesis.
- (H$_K$) $\mathbb Z$ is Diophantine in a number field $K$ (for the homogeneous bilinear problem over $\mathcal O_K$).
- (H$_{\mathrm{ff}}$) Every c.e. set has a finite-fold Diophantine representation (for $\Sigma^0_2$-completeness of finiteness of solution sets).
- Effective homology, Moore–Postnikov towers and computable Bredon cohomology for finite $O_{\mathbb Z/p}$-diagrams of simplicial sets (Filakovský–Vokřínek, arXiv:2104.10152; only the abstract was read), for the decidable side of the prime-order dichotomy.

**Inputs from the unpublished companion manuscript** (stated in words where they are used):
- a scaling lemma: a multiple of an infinite-order class in $H^n(X;\mathbb Z)$, $n$ odd, is induced by a map $X\to S^n$ (odd-rational-homotopy theorem);
- the extension of Manin's reduction to simply connected targets of finite type (fixed-point hardness);
- the four steps of the finite congruence model with the twisted spaces substituted, described but not rewritten line by line (profinite theorems);
- the dimension count $\dim X=\mathrm{cd}=d_0+1$ for the localisation family, and the finite-witness theorem in cohomological-dimension form (local-to-global remarks);
- the blindness of $\pi$-finite targets on the localisation family (also derived in [LocalExtension.md](LocalExtension.md), Remark 4.3);
- the decision procedure for free actions with group-ring coefficients, transcribed to orbit-category coefficients but not checked against the manuscript (prime-order dichotomy);
- for the bilinear compiler: the gate lemma with unique auxiliary variables, the determination of non-frame unknowns by the centre values, and decidability of the existence of a ring homomorphism $C(B)\to\mathbb Z$ (finiteness of solution sets);
- decidability of one-term inhomogeneous systems for $I_1$ (contrast table).

**Theorems quoted without rereading the source.**
- Hilton–Mislin–Roitberg, *Localization of Nilpotent Groups and Spaces*, Ch. II: $[X,Y]\to[X,Y_\mathbb Q]$ is finite-to-one for finite $X$; finite generation of homotopy groups of mapping spaces.
- Whitehead, *Elements of Homotopy Theory*: bilinearity of Whitehead products (Ch. X §7); obstruction theory and Postnikov towers with local coefficients (Ch. V–VI, IX).
- Siegel (1972) and Grunewald–Segal (J. reine angew. Math. 569, 2004): single quadratic equations over $\mathbb Z$ are decidable.
- Siegel (1921): totally positive elements of a number field are sums of four squares.
- Ax, *The elementary theory of finite fields*, Ann. of Math. 88 (1968): decidability of the existential theory of all $\mathbb Z/m\mathbb Z$. The statement and attribution were read in Derakhshan–Macintyre, Forum Math. Sigma (2023), Corollary 3.1; their proof was not checked.
- Brown–Szczarba (Trans. AMS 349, 1997) and Haefliger (Trans. AMS 273, 1982): models of mapping spaces and of their components.
- Félix–Halperin–Thomas, *Rational Homotopy Theory*: Whitehead products and quadratic differentials (§13), minimal-times-contractible decomposition (Thm 14.9), relative Sullivan models (§15), pure models of homogeneous spaces (§32).
- Milnor–Moore (primitives of Hopf algebras); Illman (equivariant triangulation); Goerss–Jardine, Lemma I.3.4; May, *Simplicial Objects*, §23; Wall's finiteness lemma; Bodlaender's linear-time path decompositions; Dirichlet's unit theorem; Elmendorf's theorem.
- Ciobanu–Holt–Rees, J. Algebra 545 (2020), Prop. 2.2(ii): equations in virtually abelian groups are decidable (read in the arXiv HTML rendering only).
- Koymans–Pagano, arXiv:2412.01768, Theorem 1.1, as used in the cited proof of Conjecture 7.2.
- Standard facts on finitely generated nilpotent groups (Hall; Segal, *Polycyclic Groups*).

## Open questions

- Integer bilinear systems with $3\le r\le11$ unknowns on one side; two rows; two-term rows with bounded $r$.
- Is there a finitely generated infinite ring whose multiplication has a decidable bilinear problem? Candidates: group algebras of infinite finitely generated torsion groups over finite fields.
- Is finiteness of $[X,Y]$ decidable iff $\pi_*(Y)\otimes\mathbb Q$ is concentrated in odd degrees? The hard side is proved only for targets with a rank-one even homotopy group whose Whitehead square has infinite order.
- Extension into $S^2$ with two top cells, that is, pairs of integral quadratic equations.
- The profinite extension problem beyond two-stage rational towers, and uniformity in the dimension.
- The finite-image dichotomy of [PortfolioTop30/ManinExtensions.md](https://github.com/Dugongue/MathProofs/blob/main/PortfolioTop30/ManinExtensions.md), §1, beyond the group rings settled in [NoncommutativeRings.md](NoncommutativeRings.md); Turing degrees of images of integer bilinear maps; general anisotropic $B$ in the homogeneous problem.
- The decidable side of the prime-order fixed-point dichotomy without the algorithmic infrastructure assumption.

## Credits

- F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. (2023), arXiv:2007.10632: the extension dichotomy, the Whitehead-product reduction and Conjecture 7.2.
- P. Koymans and C. Pagano: Hilbert's tenth problem for finitely generated rings, the arithmetic input of the bilinear theorem.
- M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner: computable Postnikov stages and simplicial constructions.
- M. Filakovský and L. Vokřínek: algorithms for equivariant and diagrammatic homotopy.
- P. Hilton, G. Mislin and J. Roitberg: localisation of nilpotent spaces.
- D. Sullivan: rational homotopy theory, localisation and completion.
- J. Ax; J. Derakhshan and A. Macintyre: decidability of the rings $\mathbb Z/m\mathbb Z$.
- C. L. Siegel; F. Grunewald and D. Segal: quadratic equations and sums of squares.
- E. H. Brown and R. H. Szczarba; A. Haefliger: models of mapping spaces.
- L. Ciobanu, D. Holt and S. Rees: equations in virtually abelian groups.
- A. Garreta, A. Miasnikov and D. Ovchinnikov: interpreting rings in bilinear structures and equations with constants in nilpotent groups.
- V. Roman'kov: coefficient-free undecidability in nilpotent groups.
- Y. Shitov: integer matrix completion.
- B. Poonen: rational points on smooth projective varieties versus arbitrary varieties.
- A. Baker; Z.-W. Sun, Yu. Matiyasevich, J. Robinson and J. P. Jones: effective Thue equations; Hilbert's tenth problem with few unknowns.
- O. Kharlampovich and A. Myasnikov: equations in group algebras.
- Bhargava and Burungale: the claim that $\mathbb Z$ is Diophantine in $\mathbb Q$, used only as the hypothesis (BB).
