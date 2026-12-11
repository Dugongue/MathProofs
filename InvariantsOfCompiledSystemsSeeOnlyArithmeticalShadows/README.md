# Invariants of compiled systems see only arithmetical shadows

**Status: informal, not independently audited.**

The thesis says: compile a problem about infinite witnesses into a polynomial system over Witt vectors (with Frobenius/Verschiebung) or over entire functions on $\mathbb C^2$ (with exponentials), and algebraic geometry, Nevanlinna theory, local–global arithmetic and Witt theory can then attack it. This package runs that transfer test on the compiled systems. For each natural invariant it states exactly what the invariant says about the original problem, as a two-sided dictionary.

## Theorems

* **Local data are constant (Thm 1.1, 1.3).** A robust core, obtained by multiplying by $(2u-1)(3v-1)$, makes every compiled Witt system solvable over $W(A)$ for $A=\mathbb Z[1/6]$, every $\mathbb Z_{(p)}$, $\mathbb Z_p$, $\mathbb Q_p$, and $\mathbb Q,\mathbb R,\mathbb C$, without changing solvability over $W(\mathbb Z)$. It also makes every compiled analytic system solvable in every ring of germs $\mathcal O_{\mathbb C^2,x}$, its completion, and $\mathcal O(\Omega)$ for suitable bounded $\Omega$. Solvability over $W(\mathbb Z[\frac12])$ and over $W(\mathbb Z[\frac13])$ always holds, while solvability over their intersection $W(\mathbb Z)$ is $\Sigma^1_1$-complete (Cor 1.2).
* **Witt truncation = finite witnesses (Thm 2.3).** Solvability at all ghost indices $\le L$ ($2^j\le L<2^{j+1}$) holds iff the source problem has a finite witness chain with $j+1$ steps. The truncation shadow is the König shadow. Per family: trees of height $\omega$; for ill-founded orders it is **true for every infinite order** and says nothing; arbitrarily large finite cliques; finite partial isomorphisms of every size; finite-time orbits. The gap is the failure of an inverse limit of nonempty sets to be nonempty. The classical Mittag-Leffler condition closes it, and it is arithmetical ($\Pi^0_4$), hence never necessary (Prop 2.5).
* **Growth dictionary (Thm 3.1, 3.2, Cor 3.3).** For compiled analytic systems, the growth of solutions and the growth of the source witnesses determine each other: $|c_n|\le M_F(n)$, and every witness chain yields a solution with $\log M\le K(r+1)\log(r+2)(1+\log B(2r+4))$. The Nevanlinna characteristic of $F(0,\cdot)$ is squeezed the same way (Cor 3.4).
* **No hyperarithmetical growth bound (Cor 3.5).** Some solvable instance has every solution growing faster, infinitely often, than every hyperarithmetical function, in maximum modulus and in Nevanlinna characteristic. The growth function of any solution computes a path after one jump.
* **Exception theorem (Thm 3.6).** A uniform computable growth bound on solutions exists for a family iff the source problem has computably bounded witnesses there. Then the family is $\Pi^0_1$. Growth methods decide exactly the compact (arithmetical) part.
* **Value distribution is free (Prop 4.1, Cor 4.2).** Solutions are stable under $F\mapsto F+s_2H$, $G\mapsto G+s_1H'$. For any value $a$ outside the forced lattice values, some solution's diagonal restriction omits $a$ (deficiency $1$). Deficiencies and defect relations of solutions are not instance invariants.
* **Constructible algebraic invariants (§5).** Through the universal one-parameter form, every invariant constructible in families is eventually constant along the parameter. Remark-level, modulo EGA IV.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Robust compiled Witt systems are solvable over $W(A)$ for all listed $A$, while staying $\Sigma^1_1$-complete over $W(\mathbb Z)$ | PROVED |
| 1.2 | Failure of gluing for the cover $\mathbb Z[\frac12],\mathbb Z[\frac13]$ | PROVED |
| 1.3 | Robust compiled analytic systems are solvable in all germ rings, completions, and $\mathcal O(\Omega)$ for bounded $\Omega$ omitting $\frac12$ or $\frac13$ in the first projection | PROVED |
| 2.3 | Truncation level $L$ ⇔ finite chain with $\lfloor\log_2L\rfloor+1$ steps | PROVED |
| 2.4 | Shadow table for the four compiled families; height-$\omega$ well-founded trees are $\Pi^1_1$-complete | PROVED |
| 2.5 | Mittag-Leffler: arithmetical sufficient condition, never necessary | PROVED |
| 3.1–3.3 | Two-sided growth dictionary with explicit distortion | PROVED (the estimates after the interpolation step are routine and only sketched) |
| 3.4 | Nevanlinna characteristic squeezed by chain growth | PROVED |
| 3.5 | Solvable instance with no hyperarithmetically bounded solution growth | PROVED |
| 3.6 | Growth decides ⇔ computably bounded witnesses ⇒ $\Pi^0_1$ | PROVED |
| 4.1–4.2 | Stability of solution sets; Picard-exceptional values can be prescribed | PROVED |
| §5 | Constructible invariants eventually constant on universal lines | PROVED modulo classical constructibility (EGA IV) |

## Relation to the thesis

This tests the second half of **claim 1**: "then algebraic geometry, Nevanlinna theory, scheme theory and arithmetic duality can attack it". Verdict: **false as stated; the exact boundary is compactness.**

* Local–global (arithmetic duality) data: constant on compiled families (Thm 1.1, 1.3).
* Witt truncations: exactly the finite-witness (König) shadow (Thm 2.3). For ill-founded orders, the shadow is vacuous.
* Nevanlinna data: growth of solutions equals growth of witnesses (Cor 3.3). This is a recursion-theoretic invariant of the source problem translated into analytic language. Value distribution beyond growth is not an invariant (Cor 4.2).
* Scheme invariants of the equation: eventually constant along each universal parameter line (§5).
* The exception: on subfamilies with computably bounded witnesses, growth (and truncation plus Mittag-Leffler) do decide. These subfamilies are exactly where the source problem was already arithmetical ($\Pi^0_1$, by compactness). The ring invariants recover what König's lemma already gives, and nothing beyond it.

## Prior art

* Σ¹₁-completeness of the compiled rings: our packages DiophantineProblemsOverWittVectors, AnalyticCompletenessOfDiophantineProblemsInTwoVariables (also D. Ganz, Hexagon 2612.00734); growth ceilings: GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo (computable growth classes give $\Sigma^0_2$); hyperarithmetical witnesses: WitnessEffectivityLadderForAnalyticHilbertTenth. The growth dictionary here is the two-sided, instance-level refinement of these.
* Classical inputs: Dwork's lemma (Hazewinkel), Kleene's tree without hyperarithmetical paths, König's lemma, the Mittag-Leffler condition (Bourbaki), Poisson–Jensen and Nevanlinna's characteristic, Weierstrass interpolation, Picard, EGA IV constructibility.
* Local–global failure via a factor with local but no global zeros ($(2u-1)(3v-1)$, the certificate used in FrobeniusAloneOverWittVectors) is a standard device. A general barrier theorem for local and tame invariants is the subject of a parallel analysis; this package gives only the family-level statements needed for the dictionary.
* NOT FOUND IN THE LITERATURE (searches December 2026): the two-sided growth dictionary, the exception theorem, and the Witt truncation dictionary for compiled systems.

## Open questions

1. Is there any natural invariant (algebraic, analytic or arithmetic) of compiled systems that is not arithmetical and not a growth or degree invariant of the witness space in disguise? Theorem 5.1 of UniversalSigmaOneOneDiophantineEquations suggests not, but there is no theorem making "natural" precise.
2. The best constant shape in Theorem 3.2: can $(r+1)\log(r+2)$ be replaced by $r$ (exponential type) uniformly? The growth-bound package suggests linear data growth suffices for exponential type.
3. Robust local triviality over $\mathcal O(\Omega)$ for every bounded $\Omega$, without the condition on $\frac12,\frac13$ (use more constants in $\rho$).

## Credits

B. Dwork; M. Hazewinkel; S. C. Kleene; D. König; N. Bourbaki; R. Nevanlinna; W. K. Hayman; K. Weierstrass; E. Picard; A. Grothendieck.

Files: [Proof.md](Proof.md).
