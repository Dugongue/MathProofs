# Arithmetical forms of six analytic conjectures

**Status: informal, not independently audited.**

Six well-known open problems quantify, at face value, over uncountable objects: all sets of integers, all pairs of reals, all groups, all polynomial vector fields together with their orbits, all initial data, a compact continuum. For each we prove a ZFC-provable equivalence with an explicit arithmetical sentence. The collapse uses compactness, $\sigma$-compactness plus analyticity, gluing, or a published quantitative theorem.

## Results

| # | Conjecture | Face value | Proved form | Method | Status |
|---|---|---|---|---|---|
| Thm 1.1 | Erdős: $\sum_{a\in A}1/a=\infty\Rightarrow A$ has $k$-term progressions | $\Pi^1_1$ | for each $k$: $\Leftrightarrow\sum_j r_k(2^j)/2^j<\infty$, a $\Sigma^0_2$ sentence; all $k$: $\Pi^0_3$ | gluing over short lacunary blocks | PROVED |
| Thm 2.1 | Littlewood: $\liminf n\|n\alpha\|\|n\beta\|=0$ | $\Pi^1_1$ | $\forall\varepsilon,N\ \exists N'\ \forall(\alpha,\beta)\ \exists n\in[N,N']$; $\Pi^0_2$ | compactness | PROVED |
| Thm 3.1 | Kaplansky zero-divisor, unit, idempotent; direct finiteness (any field or all fields) | quantifies over all groups | $\Pi^0_2$ | compactness of the space of marked groups, clopen coincidence patterns | PROVED |
| Thm 4.2 | Hilbert 16 (finiteness of $H(n)$) | real coefficients and orbits | "$H(n)\ge m$" is $\Sigma^0_2$; finiteness $\Pi^0_4$; computable bounds $\Pi^0_2$ | $\sigma$-compactness plus analyticity of the return map | PROVED |
| Thm 5.1 | Periodic Navier–Stokes global regularity | $\Pi^1_1$ | $\forall A\exists B\forall q\in\mathcal D$ (bound to time 1); $\Pi^0_3$ | Tao's Theorem 1.4 (arXiv 0710.1604, opened), closedness and density | PROVED modulo Tao Thm 1.4 (opened) and standard effective local well-posedness (sketched) |
| Thm 6.2 | MLC; density of hyperbolicity (quadratic family) | statements about a continuum | MLC $\Pi^0_3$; density $\Pi^0_2$ | Carathéodory–Torhorst, computability of $\psi=\Phi^{-1}$ | PROVED (classical inputs named) |

Also noted: the $k=3$ case of Erdős's conjecture is a theorem (Bloom–Sisask; Kelley–Meka). Gardam's refutation of the unit conjecture is a witness of exactly the $\Sigma^0_2$ shape.

## Relation to the thesis

This package supplies the explicit collapses behind the census, so it tests **claim 2**. Each of these problems is "about infinite objects", the kind the thesis expects to carry $\Sigma^1_1$ structure. None does: the face-value projective quantifier disappears once the problem's own compactness or rigidity is used. This **refutes** claim 2 for these six problems. The Navier–Stokes contrast is instructive. On the torus a published compactness theorem collapses the problem to $\Pi^0_3$. On $\mathbb R^3$ no collapse is known, and the obstruction named by Tao (loss of compactness by translation) is exactly what keeps the face-value form in a complete cell.

## Prior art

Erdős's progression conjecture and the role of $r_k(N)$ are classical. That a bound like $r_k(N)\ll N/(\log N(\log\log N)^{1+\varepsilon})$ suffices is well known. The converse construction (gluing short lacunary blocks) is probably folklore; we did not find it written down. Littlewood's conjecture: the compactness equivalence is elementary and may be folklore. Kaplansky: the space of marked groups (Grigorchuk, Champetier) is standard; the $\Pi^0_2$ placement is ours as far as we know. Hilbert 16: the finiteness of each individual field (Ilyashenko, Écalle) is not used. Navier–Stokes: T. Tao, "A quantitative formulation of the global regularity problem for the periodic Navier–Stokes equation", Theorem 1.4 (opened); our contribution is only the closed-set reduction to a countable dense set and the level count. MLC: Douady–Hubbard; Carathéodory–Torhorst. The Schanuel analogue ($\Pi^0_3$) is our LogicalFormOfSchanuelsConjecture.

## Open questions

1. Erdős $k\ge4$: can the $\Sigma^0_2$ form be lowered to $\Pi^0_1$? That would need an explicit summable majorant of $r_k(2^j)/2^j$ whose existence is equivalent to the conjecture.
2. Is Hilbert 16 finiteness ZFC-equivalent to a $\Pi^0_3$ sentence (removing one quantifier, e.g. by a computable a priori bound on the periods involved)?
3. A Tao-type quantitative equivalence on $\mathbb R^3$ (Schwartz data) would move the Clay problem from the face-value $\Pi^1_1$ cell to $\Pi^0_3$.
4. Can MLC be lowered to $\Pi^0_2$ (e.g. via Yoccoz-type puzzle criteria made uniform)?

## Credits

P. Erdős; T. Bloom and O. Sisask; Z. Kelley and R. Meka; J. E. Littlewood; I. Kaplansky; G. Gardam; R. Grigorchuk; C. Champetier; D. Hilbert; Yu. Ilyashenko; J. Écalle; T. Tao; S. Chernyshenko, P. Constantin, J. Robinson, E. Titi; A. Douady and J. H. Hubbard; C. Carathéodory; M. Torhorst. Effective descriptive set theory: S. C. Kleene. Project context: D. Ganz, Hexagon 2612.00734.

Files: [Proof.md](Proof.md).
