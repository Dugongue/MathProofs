# Consequences of the December 12 mathematics release

[The release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md) contains twelve manuscripts in three families. This collection follows their hypotheses through earlier papers and develops applications to [Fedor Manin’s bilinear feasibility problem, §7](https://arxiv.org/pdf/2007.10632). The parametrization of rational points on surfaces is a second, separate Manin topic.

**What the counts mean.** The 23 linked notes contain 238 numbered entries. A numbered entry can be a theorem, a specialization, an earlier version of a stronger result, or an explanation of why a proposed inference fails. Some proofs and applications are unnumbered. The references include 178 distinct arXiv identifiers, counting background and corrections as well as papers that explicitly assumed a conjecture. The search is nonexhaustive. There is no claim that all entries are new or that every paper on the subject has been found.

**How to read the conclusions.** The implications are informal. Where no further hypothesis is listed, the cited input and the downstream theorem suffice subject to their precise hypotheses. We have not independently certified the proof library or checked every line of the papers. Numerical tables retain the reliability of the original computations. The two level-four notes below require an additional argument.

## Which inputs were supplied?

- [Family 382 scope](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md). The reported formal results include complex and local Schanuel, four exponentials, logarithmic independence, Leopoldt, Gross–Kuz’min, odd zeta independence, the Hoffman basis and sharp approximation for curve periods. The arithmetic tensor and adelic comparison papers provide background machinery. We found no verified earlier use of their exact new estimates as named hypotheses. The general period orbit theorem and Mumford–Tate for abelian varieties are manuscript inputs outside the stated Comparator scope. Decidability for the real exponential field additionally uses the literature.
- [Family 383 scope](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/383.md). Distinguish rational abc from fixed-field abc. Effective applications below exploit the ability to prescribe the additive constant in positive dimension in the truncated Vojta inequality. Uniformity across curves needs the subsequent geometric theorems. Effective Zilber–Pink uses a fixed presentation and the supplementary data in §6.3 of its manuscript.
- [Family 384 scope](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/384.md). Dedekind zeta functions, Dirichlet characters and finite-order Hecke characters are covered. Critical-line location of Artin poles allows poles there. Separate Artin holomorphy, general automorphic Riemann hypotheses and independence of zero ordinates cannot be silently dropped.

## Literature guide

| Note | Entries | Main use |
|---|---:|---|
| [Schanuel and integer feasibility](Algorithms.md) | 9 | Real exponential sentences, automata, bounded continuous Skolem |
| [Exponential algebra and bilinear compression](ExponentialAlgebra.md) | 13 | Logarithmic independence, towers, exponential zero sets |
| [Four exponentials and bilinear maps](FourExponentials.md) | 10 | Density, numeration, strong forms, matrix rank |
| [Effective exceptions for uniform Schanuel](Exceptions.md) | 5 | Effective codimension bounds for uniform Schanuel |
| [Zilber Pink and integer exponents](Exponents.md) | 14 | Zilber–Pink, pseudo-exponentiation and affine exponents |
| [Local lifting and recurrence zeros](LocalLifting.md) | 5 | Local exponential equations, recurrences and lifting |
| [Leopoldt and regulators](Regulators.md) | 8 | Unit powers, weight one, Selmer groups and Katz zeros |
| [Logarithmic classes and capitulation](Capitulation.md) | 9 | Logarithmic class groups and cyclotomic towers |
| [Periods and torsion fields](Torsion.md) | 6 | Division fields and reductions of abelian varieties |
| [Computing Mumford Tate groups](ComputingGroups.md) | 4 | Monodromy computation and Hodge tensors |
| [Multiple zeta values and optimal linear encoding](Zeta.md) | 4 | Numerical multiple zeta algebras and optimal encoding |
| [Approximation to pi and integral witnesses](Approximation.md) | 2 | Flint Hills, cosine powers and strict inequalities |
| [ABC and squarefree values](Squarefree.md) | 19 | Rational and number-field abc, dynamics and density |
| [Power gaps and elliptic denominators](PowerGaps.md) | 23 | Pillai, Fermat–Catalan, factorials and elliptic heights |
| [Vojta and computable square tests](SquareTests.md) | 18 | Uniformity, rational distances, effective Büchi lengths |
| [Rational pairing maps and orbit heights](Pairing.md) | 14 | Polynomial injections, configurations and orbit heights |
| [Serre uniformity and Lucas products](Uniformity.md) | 23 | Serre uniformity, modular curves and Lucas products |
| [Primes and zeta functions](Primes.md) | 18 | Short intervals, moments, zeros and Chebotarev |
| [Primitive roots and algebraic algorithms](Additional.md) | 15 | Elementary RH criteria, primitive roots and algebraic complexity |
| [Class groups and Euclidean algorithms](ClassGroups.md) | 19 | Euclideanity, certified algorithms and torsor indices |
| [Fixed diagonal equations with local sections](Sections.md) | — | Fixed diagonal family with local polynomial sections |
| [Conditional extension to level four periods](Cyclotomic.md) | — | Conditional extension to fourth roots of unity |
| [Conditional parity and alternating sums](Parity.md) | — | Conditional dimension and parity consequences |

## What changes for the Manin problem?

The main example is [one fixed diagonal system](Sections.md) over the integers of each number field. Solvability as just one right-hand side varies is computably enumerable complete. Nevertheless, there are two polynomial solution formulas after inverting 2 and 3 respectively. Together they work locally at every prime. The argument uses a [computable Büchi length](SquareTests.md) to preserve the local formulas while encoding multiplication. The [multiple zeta basis](Zeta.md) encodes all the equations at one weight, and [polynomial approximation to pi](Approximation.md) tolerates a strict error threshold with only finitely many false witnesses.

On the decidable side, [open convex exponential constraints](Algorithms.md) admit an integer witness search that terminates also on negative instances. [Local lifting](LocalLifting.md) computes the entire graph of the required precision at a fixed prime. [Integer exponents](Exponents.md) permit a Presburger description for affine exponent inputs under the fixed-dimensional assumptions. The position of the multiplication in these problems matters.

For rational witnesses, [pairing](Pairing.md) gives an algorithm for a homogeneous degree-15 injection of two rational inputs into one. The proof supplies a construction in principle. No explicit numerical coefficients are reported. In [the class group application](ClassGroups.md), the count 16,252,329 is a count of rank-six twist indices in a particular census. It counts possible indices even when the corresponding piece contains no rational point.

## Qualifications that affect reuse

- [Serre uniformity and Lucas products](Uniformity.md), item 12, uses [Croot, Mao and Yip, Theorem 2.5](https://arxiv.org/pdf/2603.14654) with integer $k\ge4$, $a\ge0$, $q\ge1$ and progression $a+q,\ldots,a+Nq$. No conclusion for squares or cubes is intended there.
- The [real exponential decision procedure](Algorithms.md) leaves the cited restricted-trigonometric extension to be checked separately. The [local recurrences](LocalLifting.md) require the indicated coprimality or nondegeneracy assumptions. The [modular application](Exponents.md) retains the modular Schanuel assumption with derivatives where stated.
- The [logarithmic class group example](Capitulation.md) with a subgroup of exponent nine inside a group of exponent three is excluded. Resolving a hypothesis cannot correct an inconsistent printed table.
- The [proposed level-four comparison](Cyclotomic.md) and [its consequences](Parity.md) depend on the change of endpoints and extension-class argument. Catalan’s constant does not enter the direct odd-zeta theorem. Keep these conclusions separate pending verification.
