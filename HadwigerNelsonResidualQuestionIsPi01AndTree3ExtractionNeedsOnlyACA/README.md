# The Hadwiger–Nelson residue is one Π⁰₁ question, and the TREE(3) extraction needs only ACA

**Status: written proof, not independently audited.**

## Summary

E. Glazer's repository `hadwiger-nelson-tree3` builds on OpenAI's 2026 proof that the plane is not 5-colourable. It extracts a finite 6-chromatic unit-distance graph $G'\subset\mathbb R_{\rm alg}^2$ whose vertex count, coordinate degrees and minimal-polynomial heights are all below $\mathrm{TREE}(3)$. The pipeline formalizes the non-5-colourability proof in $\mathsf{ACA}_0$ plus bar induction along $(\mathbb N,<)$ for $\Pi^1_2$ formulas, with an estimated derivation length $\le e_{1000}$. Buchholz-style cut elimination then gives a descending ordinal sequence below $\varphi_2(0)$, whose length is bounded through Kruskal's theorem and Friedman's $n(3)$.

What exactly is bounded: the number of vertices of one 6-chromatic finite UDG, plus the degree and height of its algebraic coordinates. These are all below the witness $u$ of the $\Sigma^0_1$ sentence $\exists u\,I(u)$. Why the bound is $\mathrm{TREE}(3)$: the controlled ordinal descent is encoded as a bad sequence of 3-labelled trees (his Theorem 3.11).

This package does four things:
1. It classifies the problem and its variants arithmetically.
2. It derives the provability consequences.
3. It bounds the field of definition by the vertex count alone.
4. It recalibrates the proof-theoretic strength of the extraction.

## Main theorems

* **Classification (Thm 1.3, 1.4).** Uniformly in $d,k$ and in a computable subfield $F\subseteq\mathbb R$: "$\chi(F^d)\ge k$" is $\Sigma^0_1$ and "$\chi(F^d)\le k$" is $\Pi^0_1$, for $F=\mathbb R$ and also for $\mathbb Q$, number fields and $\mathbb R_{\rm alg}$. The map $d\mapsto\chi(\mathbb R^d)$ is left-c.e., hence $0'$-computable. "$\forall d\ \chi(\mathbb R^d)\le f(d)$" is $\Pi^0_1$ and "$\ge f(d)$" is $\Pi^0_2$. Every "$N_k\le b$" is decidable. Finally, $\chi(\mathbb R^d)=\max_K\chi(K^d)$ over real number fields, and the maximum is attained.
* **Choice (Prop 2.1).** $\mathsf{ZF}\vdash 6\le\chi(\mathbb R^2)\le7$, given OpenAI's theorem. Only the step from "$\le6$" to its $\Pi^0_1$ form uses choice.
* **Provability (Thm 3.1).** Given OpenAI's theorem, Hadwiger–Nelson is the single $\Pi^0_1$ question $\pi_6$ ("all finite UDGs are 6-colourable"). If $\chi(\mathbb R^2)=7$, Robinson's $\mathsf Q$ proves it. If the question is independent of any $\Sigma^0_1$-sound theory, then $\chi(\mathbb R^2)=6$. The sentence $\sigma_6$, and every true bound "$N_6\le b$", is provable in $\mathsf Q$, so "$\mathsf{ATR}_0\vdash\sigma_6$" carries no strength information. Only proof length and uniform families do.
* **Field degree (Thm 4.1, Cor 4.2).** A $k$-chromatic UDG on $n$ vertices can be realized over a real number field of degree $\le C^n$. With Glazer's graph this gives $\chi(K^2)\ge6$ for some $K$ with $[K : \mathbb Q]\le C^{N_6}$. Read directly from his coordinates, the bound is only $<\mathrm{TREE}(3)^{2N_6}$.
* **Calibration (Thm 5.1–5.3, Prop 5.4).**
  * Glazer's base theory is a subsystem of $\mathsf{ACA}$, with ordinal $\le\varepsilon_{\varepsilon_0}$. Kruskal-level strength ($\vartheta(\Omega^\omega)$) is never used.
  * Length-only witness extraction from any theory containing $\mathsf{PA}$ dominates every $F_\alpha$, $\alpha<\varepsilon_0$, at logarithmic proof lengths. So no primitive-recursive or tower bound can come from proof length.
  * For the full system $\mathsf{ACA}_0+\Pi^1_2\text{-}\mathsf{BI}$, length-only extraction is forced up to $\mathrm{TREE}(3)$, through the finite Kruskal theorem.
  * Sketch: with Glazer's reduction and the Buchholz–Cichoń–Weiermann controlled-descent bound, $N_6<H_{\varphi_2(0)}(g(e_{1006}))$ for a primitive-recursive $g$, with no Kruskal or $n(3)$ input.
* **Fallout (Thm 6.1).** Combined with our earlier edge bound (every UDG with at most 245,590 edges is 6-colourable): if $\chi(\mathbb R^2)=7$, every 7-chromatic UDG has more than 245,590 edges and at least 702 vertices, and one is defined over a number field of degree $\le C^{N_7}$.

## Comparison

| Regime | Glazer / literature | Here | Status |
|---|---|---|---|
| Size of a 6-chromatic UDG | $N_6<\mathrm{TREE}(3)$ (Glazer Thm 8.5) | $N_6<H_{\varphi_2(0)}(g(e_{1006}))$ with no Kruskal or $n(3)$ | sketch, cited majorization; no numeric comparison with TREE(3) claimed |
| Field degree for $\chi(K^2)\ge6$ | $<\mathrm{TREE}(3)^{2N_6}$ (from coordinates) | $\le C^{N_6}$ | proved, given Basu–Pollack–Roy sampling |
| Strength of the extraction | $\vartheta(\Omega^\omega)$ ambient; descent $<\varphi_2(0)$ | base theory $\subseteq\mathsf{ACA}$, ordinal $\le\varepsilon_{\varepsilon_0}$; length-only floor $F_{<\varepsilon_0}$ | proved |
| "$\chi(\mathbb R^2)\le k$" | $\Pi^0_1$ (our census, row 13) | uniform in $d$, $F$; left-c.e. $\chi(\mathbb R^d)$; attained by one number field | proved |
| $\mathbb Q$, $\mathbb Q(\sqrt3)$ points | $\chi(\mathbb Q^2)=2$ (Woodall), $\chi(\mathbb Q(\sqrt3)^2)=3$ (Madore) | settled in the literature; nothing new | — |
| 7-chromatic UDG, if any | — | $>245{,}590$ edges, $\ge702$ vertices | proved given our edge bound |

## Open questions

1. A primitive-recursive or tower bound on $N_6$. This needs a feasible-length proof in $\mathsf{WKL}_0$ or $\mathsf{I}\Sigma_1$, or a direct quantitative argument. Proof length in $\mathsf{PA}$-strength systems cannot give one (Thm 5.2).
2. Explicit constants in Proposition 5.4, and a rigorous comparison of $H_{\varphi_2(0)}(g(e_{1006}))$ with $\mathrm{TREE}(3)$.
3. Is $d\mapsto\chi(\mathbb R^d)$ computable?
4. Is "$\chi_m(\mathbb R^2)\ge k$" (measurable chromatic number) arithmetical?
5. Does $\pi_6$ imply $\chi(\mathbb R^2)=6$ in $\mathsf{ZF}+\mathsf{DC}$?

## Credits

E. Glazer and the `hadwiger-nelson-tree3` repository (manuscript Theorems 1.3, 3.11, 8.1, 8.5, 8.7); OpenAI (2026) for the non-5-colourability of the plane, as cited there; C. O'Neill and coauthors, whose estimates underlie our 245,590-edge bound (package OneillCrossovers); D. A. Madore (arXiv:1509.07023); D. R. Woodall; M. Benda and M. Perles; N. G. de Bruijn and P. Erdős; A. Tarski; S. Basu, R. Pollack and M.-F. Roy; D. G. Larman and C. A. Rogers; P. Frankl and R. M. Wilson; G. Gentzen and S. Wainer; M. Rathjen and A. Weiermann; H. Friedman; E. A. Cichoń, W. Buchholz and A. Weiermann.
