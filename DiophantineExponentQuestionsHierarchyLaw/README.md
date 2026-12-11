# Diophantine exponent questions: a hierarchy law

**Status: written proof, not independently audited.**

The newest Hexagon irrationality papers prove statements of three shapes: "this number has infinitely many very good approximations" (irrationality, lower bounds for $\mu$), "this number keeps a fixed distance $c/q^2$ from all rationals" (bad approximability, the inhomogeneous Littlewood counterexamples, Hankel-gap certificates), and "this number has irrationality exponent exactly two" (the Mahler, Lambert and quadratic-orbit results). We prove that, as questions about computable reals, these three shapes are exactly $\Pi^0_2$, $\Sigma^0_2$ and $\Pi^0_3$, and each level is attained: irrationality and "$\mu\ge r$" are $\Pi^0_2$-complete, bad approximability and inhomogeneous bad approximability are $\Sigma^0_2$-complete, and "$\mu\le r$" and "$\mu=2$" are $\Pi^0_3$-complete. The consequence that none of the instances gives alone: every $\Sigma^0_2$ or $\Pi^0_2$ sufficient criterion for exponent two, including the bounded-gap Hankel criterion behind the $\mu=2$ theorems for Mahler values, necessarily misses computable reals of exponent two.

## The law

> **Hierarchy law for approximation questions.** On computable reals, a Diophantine property is $\Pi^0_2$ if it asserts infinitely many good approximations, $\Sigma^0_2$ if it asserts a uniform lower bound with a fixed constant, and $\Pi^0_3$ if it bounds an exponent. Each of these three levels is attained by a classical property: irrationality ($\Pi^0_2$-complete), bad approximability ($\Sigma^0_2$-complete) and irrationality exponent two ($\Pi^0_3$-complete). In particular, exponent two has no $\Sigma^0_2$ or $\Pi^0_2$ characterisation.

## Instance table (recovered or placed)

| # | Result | Source | Placement given by the law |
|---|---|---|---|
| 1 | Irrationality exponents of computable reals are exactly the upper limits of computable sequences of rationals ($\ge2$) | Becher, Bugeaud, Slaman, Proc. AMS 144 (2016) | consistent with "$\mu\le r$" being $\Pi^0_3$; the law adds index-set completeness |
| 2 | Littlewood's conjecture is equivalent to a $\Pi^0_2$ sentence | our ArithmeticalFormsOfSixAnalyticConjectures (compactness) | the pair-level property is $\Pi^0_2$ (Prop. 2.1(4)) |
| 3 | $\mu=2$ for Mahler products $f_{t,s}(1/b)$, for reciprocal sums along quadratic orbits, Thue–Morse, Stern | Hexagon 2612.01215, 2612.01211; Bugeaud; Bugeaud–Han–Wen–Yao | each is a true $\Pi^0_3$ sentence; the bounded-gap Hankel certificate used is $\Sigma^0_2$ (Prop. 2.1(5)) |
| 4 | $v'_b(\xi_A)=0$ iff $A$ has no periodic window proportional to position and period | Hexagon 2612.01206 | the property is $\Pi^0_3$ (Prop. 2.1(3)); the criterion is a $\Pi^0_3$ condition on $A$ |
| 5 | Counterexamples to the inhomogeneous Littlewood conjecture with algebraically independent data | Hexagon 2612.01238 (Moshchevitin–Shulga) | a $\Sigma^0_2$ property, and $\Sigma^0_2$-complete (Thm 3.5, degenerate form) |
| 6 | Absolutely normal numbers form a $\Pi^0_3$-complete set (Borel hierarchy) | Becher, Heiber, Slaman, Fund. Math. (2014) | the same level as "$\mu=2$" |

## New cases proved

- Irrationality: $\Pi^0_2$-complete on computable reals (Thm 3.1).
- "$\mu\ge r$" for rational $r>2$, and Liouville: $\Pi^0_2$-complete (Thm 3.2).
- Bad approximability: $\Sigma^0_2$-complete (Thm 3.3).
- "$\mu\le r$" for every rational $r\ge2$, and "$\mu=2$": $\Pi^0_3$-complete, already among computable continued fractions (Thm 3.4).
- Inhomogeneous bad approximability with $\eta=1/2$: $\Sigma^0_2$-complete; hence the inhomogeneous Littlewood property of 2612.01238 is $\Sigma^0_2$-complete in its degenerate form (Thm 3.5).
- Certificate gap: no $\Sigma^0_2$ or $\Pi^0_2$ sufficient criterion captures exponent two (Cor. 4.1).

## Results

| Statement | Status |
|---|---|
| Upper bounds $\Pi^0_2/\Sigma^0_2/\Pi^0_3$ for the properties listed (Prop. 2.1) | PROVED |
| Irrationality, $\mu\ge r$ ($r>2$), Liouville: $\Pi^0_2$-complete | PROVED |
| BA: $\Sigma^0_2$-complete; IBA at $\eta=1/2$: $\Sigma^0_2$-complete | PROVED |
| $\mu\le r$ ($r\ge2$ rational), $\mu=2$: $\Pi^0_3$-complete | PROVED |
| Certificate gap (Cor. 4.1), not $\Delta^0_3$ (Cor. 4.2) | PROVED |
| $v'_b=0$ is $\Pi^0_3$-complete; $\mu=2$ is $\Pi^0_3$-complete inside $\{\sum_{n\in A}b^{-n}\}$ | OPEN |
| Inhomogeneous Littlewood property $\Sigma^0_2$-complete with algebraically independent data | OPEN |
| Homogeneous Littlewood conjecture | OPEN (only its logical form is known) |

**Not-a-renaming test.** No instance contains a completeness statement. The new content is the lower bounds (Section 3) and the certificate gap (Cor. 4.1), which says something about every possible certificate rather than about one number.

**Prior art.** The index-set reductions are standard adaptations of the $\mathrm{Inf}$/$\mathrm{Fin}$/$\Pi^0_3$ reductions of classical computability theory, combined with the continued-fraction formula $\mu=2+\limsup\log a_{n+1}/\log q_n$ (Sondow and others). The boldface (Borel-class) complexity of sets such as $\{x: \mu(x)=2\}$ belongs to descriptive set theory and may already be recorded there; we did not locate the lightface index-set statements or the certificate gap. Expect the completeness results to be regarded as folklore-level by specialists.

**Score: 4/10.** Breadth: places a whole genre of irrationality results (Mahler, Lambert, Littlewood) in the arithmetical hierarchy with sharp levels, which logicians and Diophantine approximators could both cite, but no named open question is settled.

## Open questions

1. Is there a $2$-Mahler power series $f\in\mathbb Z[[z]]$ and $b\ge2$ with $\mu(f(1/b))=2$ whose Hankel determinants vanish along arbitrarily long runs? Corollary 4.1 shows the analogue for general computable reals.
2. Is $v'_b=0$ $\Pi^0_3$-complete on the class $\{\sum_{n\in A}b^{-n}:A\text{ computable}\}$?
3. Is the inhomogeneous Littlewood property $\Sigma^0_2$-complete on quadruples with algebraically independent coordinates?
4. For automatic numbers, is "$\mu=2$" decidable from the automaton?

## Credits

Hexagon works: 2612.01206 (S. Krisman, rational approximations with periodic denominators to the prime constant), 2612.01211 (S. Krisman, irrationality exponent two along quadratic orbits), 2612.01215 (S. Krisman, Mahler products), 2612.01238 (N. Moshchevitin, N. Shulga, counterexamples to the inhomogeneous Littlewood conjecture). Cited: V. Becher, Y. Bugeaud, T. Slaman; V. Becher, P. Heiber, T. Slaman; Y. Bugeaud, G.-N. Han, Z.-Y. Wen, J.-Y. Yao; M. Amou, Y. Bugeaud; J. Sondow; R. I. Soare. Project context: D. Ganz, Hexagon 2612.00734 (analytic hierarchy) and the package ArithmeticalFormsOfSixAnalyticConjectures.

Files: [Proof.md](Proof.md).
