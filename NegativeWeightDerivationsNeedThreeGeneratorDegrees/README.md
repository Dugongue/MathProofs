# Negative-weight derivations of graded Artinian algebras: two generator degrees, characteristic p, equality cases and three variables

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $A = P/I$ be a graded Artinian quotient of a weighted polynomial ring $P = k[x_1,\dots,x_n]$. A derivation of $A$ of negative weight lowers degrees. The generalized Halperin problem asks when no such derivation exists. In characteristic $0$ the sharp bound is $\alpha(I) \le (\tau(I) - 1)(W - s)$ whenever a derivation of weight $-s$ exists. Here $\alpha$ is the least generator degree, $\tau$ the number of distinct generator degrees and $W$ the largest weight. This bound and the descent argument behind it come from the source preprint [S], which also lists several open questions. We settle most of them.

1. **Two generator degrees never suffice.** In any number of variables, if the minimal generators of $I$ have only two distinct degrees, then $A$ has no negative-weight derivation. So a negative derivation needs $\tau(I) \ge 3$, which is sharp. We also show that the top generator degree must be at least $d_2 + s$.
2. **Two variables.** If $k[x,y]/I$ has a negative derivation, then $I$ is a monomial ideal in the given coordinates. This gives a complete classification and the equality cases.
3. **Characteristic $p$.** All the characteristic-$0$ conclusions hold as soon as $p > \beta(I)$, the largest generator degree. More precisely, for each weight it is enough that $\beta(I) < ps$, and this is sharp. No prime bound in terms of $(\alpha, \tau, W)$ alone exists once $\tau \ge 2$.
4. **Equality cases.** The source asks whether an equality case must contain the power $u^{\tau - 1}$ of a $D$-invariant form $u$ of weight $W - s$. This holds when the derivation moves the heavy variables in one direction, so always for $n \le 3$. It fails for every $n \ge 4$, by an explicit example.
5. **Three variables.** For $n = 3$ a negative derivation of weight $-s$ forces $\alpha(I) \le (\mu(I) - 2)(W - s)$, which is sharp. This answers the source's refined question in three variables, in characteristic $0$ and in characteristic $p > \beta(I)$.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Descent theorem | Under $\operatorname{char} k = 0$ or $\beta(I) < ps$, a derivation of weight $-s$ gives $g \mid s$ and $\alpha \le L_s(W_s - s) \le (\tau - 1)(W - s)$ | [Descent](DescentAndPositiveCharacteristic.md), Theorem 1.6 |
| Characteristic $p$ (new) | $\beta(I) < ps$ and $\alpha > L_s(W_s - s)$ give $\operatorname{Der}_{-s} = 0$; for $p > \beta(I)$ all characteristic-$0$ conclusions hold | [Descent](DescentAndPositiveCharacteristic.md), Theorem 1.7, Corollary 1.8 |
| Sharpness in characteristic $p$ (new) | $\beta(I) = ps$ is not enough, even under the degree hypothesis | [Descent](DescentAndPositiveCharacteristic.md), Proposition 1.9 |
| No prime bound (new) | For $\tau \ge 2$, every admissible $(\alpha,\tau,W)$ and every prime $p > \alpha$, an explicit monomial counterexample exists | [Descent](DescentAndPositiveCharacteristic.md), Theorem 1.10 |
| $\tau = 1$, standard weights (new) | The optimal prime bound is the largest prime factor of $\alpha$ | [Descent](DescentAndPositiveCharacteristic.md), Proposition 1.11 |
| Two variables (new) | A $y^e\partial_x$-stable homogeneous ideal with $e\,\operatorname{wt}y < \operatorname{wt}x$ is monomial; negative derivations force monomial ideals | [Two variables](TwoVariablesAndTwoGeneratorDegrees.md), Theorem 1.2 |
| Classification in two variables | Exact criterion, dimension formula, $\mu = \tau$, and the equality cases $(x^{a_0}, x^{a_1}y^e, \dots, y^{re})$ | [Two variables](TwoVariablesAndTwoGeneratorDegrees.md), Corollaries 1.3, 1.4 |
| Vanishing criterion (new) | If $I = (G) + (F)$ with $G$ in unmoved variables and $D(F) \subseteq (G)$, then $D(P) \subseteq (G)$ | [Two variables](TwoVariablesAndTwoGeneratorDegrees.md), Theorem 2.2 |
| Two generator degrees (new) | $\tau(I) \le 2$ implies $\operatorname{Der}_k(P/I)_{<0} = 0$ for every $n$ (characteristic $0$) | [Two variables](TwoVariablesAndTwoGeneratorDegrees.md), Theorem 2.4, Corollary 2.6 |
| Top degree (new) | $\operatorname{Der}_{-s} \ne 0$ implies $\beta \ge d_2 + s$, sharp | [Two variables](TwoVariablesAndTwoGeneratorDegrees.md), Corollary 2.7 |
| Structure of equality cases (new) | $\lambda = 1/W$; only heavy variables move, by forms in the light variables; every descent chain is tight | [Equality cases](EqualityCases.md), Theorem 1.1 |
| One direction (new) | If the $D(x_j)$ span a line, then $u^{\tau - 1} \in I_\alpha$; always true for $n \le 3$ | [Equality cases](EqualityCases.md), Theorem 2.1 |
| Two directions (new) | For every $n \ge 4$ there is an equality case with no $u$ of weight $W - s$ such that $u^{\tau - 1} \in I$ | [Equality cases](EqualityCases.md), Theorem 3.1 |
| Three variables (new) | $n = 3$ and $\operatorname{Der}_{-s} \ne 0$ imply $\alpha \le (\mu - 2)(W - s)$, sharp, in characteristic $0$ and under $\beta(I) < ps$ | [Three variables](RefinedBoundInThreeVariables.md), Theorem 1, Corollary 2, Proposition 3 |
| One moved direction (new) | For any $n \ge 3$, the same bound holds when $D = u\,\partial_{x_1}$ | [Three variables](RefinedBoundInThreeVariables.md), Theorem 4 |

Proof files:

- [The descent inequality, and negative derivations in characteristic p](DescentAndPositiveCharacteristic.md)
- [Two variables, and two generator degrees](TwoVariablesAndTwoGeneratorDegrees.md)
- [Equality cases of the descent bound](EqualityCases.md)
- [A refined bound in three variables](RefinedBoundInThreeVariables.md)

## What is new and what is known

**Known, from [S], characteristic $0$.** The following are due to [S]; we reprove them so that the package is self-contained:
- the lifting lemma and the exponential and slope arguments;
- the descent theorem with its consequence $\alpha \le (\tau - 1)(W - s)$, the optimal generalized Halperin bound;
- vanishing for $\tau = 1$;
- the monomial and two-variable cases of the two-degree question, and the reduction of that question to a statement about nilpotents of $(I_{d_1})$;
- the padding examples showing $\tau \ge 3$ is sharp;
- the bound $\beta \ge \alpha + s$.

In characteristic $p$, [S] proves the characteristic-$0$ conclusions under $p > \sigma(A) + W$. The classical background is Halperin's conjecture [H] and its reformulation through negative derivations [Me].

**New here, relative to [S].** Everything marked "new" in the table. That includes:
- the solution of the two-degree question in all dimensions (Theorem 2.4);
- the two-variable normal form (Theorem 1.2);
- the characteristic-$p$ theory under $\beta(I) < ps$ and its sharpness;
- the answers to the equality question (yes for $n \le 3$, no for $n \ge 4$);
- the refined bound for $n = 3$.

The characteristic-$p$ version of the three-variable theorem, and the observation that Theorem 1.2 needs no $\mathfrak m$-primary hypothesis, were added in writing this package. Corollaries 1.3 and 1.4 of the two-variable file are derived here directly from Theorem 1.2. To our knowledge none of the new statements appears elsewhere in the literature.

## Open questions

1. The refined question of [S] for $n \ge 4$: does $\alpha(I) > (\mu(I) - n + 1)(W - g)$ force $\operatorname{Der}_k(A)_{<0} = 0$? Theorem 4 of the three-variable file covers only derivations with a single moved direction.
2. Describe all equality cases $\alpha = (\tau - 1)(W - s)$ for $n \ge 4$. Must $I_\alpha$ contain a nonzero form of degree $\tau - 1$ in the polynomials $D(x_j)$? It does in all the cases treated here.
3. Does Theorem 2.4 (two generator degrees) hold in characteristic $p > \beta(I)$?
4. Does Theorem 2.2 hold without the hypothesis that $G$ involves only unmoved variables?
5. Find the optimal prime bound for one generator degree ($\tau = 1$) when $W \ge 2$.

## References

- [S] *Sharp degree bounds for negative-weight derivations of graded Artinian algebras: a proof of the optimal generalized Halperin conjecture* (Hexagon 2612.04004). Unrefereed preprint. Its open-problems section poses the questions treated here.
- [H] S. Halperin, Finiteness in the minimal models of Sullivan, *Trans. Amer. Math. Soc.* 230 (1977), 173–199.
- [Me] W. Meier, Rational universal fibrations and flag manifolds, *Math. Ann.* 258 (1982), 329–340.
- [Mat] H. Matsumura, *Commutative Ring Theory*, Cambridge Studies in Advanced Mathematics 8, Cambridge University Press, 1986.
