# RealAnalyticVersusSmoothOneComplexVariable

**Status: written proof, not independently audited.** Elementary; cited inputs are the real-analytic identity theorem, the Denjoy–Carleman theorem and effective primary decomposition. No priority claimed.

## Question

Hilbert's tenth problem with the constant z (plain language {0, 1, +, ·, z}, or coefficients in Q̄[z]) over rings of functions of one complex variable. The earlier package `SmoothEntireFunctionsOneComplexVariable` proved Sol(C[z]) ⊊ Sol(O(C)) ⊊ Sol(C^ω) ⊆ Sol(C^∞) ⊊ Sol(C(C, C)) and asked whether some system separates real-analytic from smooth functions.

## Results

| Claim | Status |
|---|---|
| **Theorem 1.** The bump system ab = 0, a = 1 + zq, b = 1 + (z − 1)r is solvable in C^∞(C) and in no integral domain between C[z] and C(C, C) (so not in C^ω, O(C), C[z, z̄]). Hence Sol(C^ω) ⊊ Sol(C^∞), and the chain Sol(C[z]) ⊊ Sol(O(C)) ⊊ Sol(C^ω) ⊊ Sol(C^∞) ⊊ Sol(C(C, C)) is strict throughout | PROVED |
| **Proposition 2.** In any integral domain between C[z] and C(C, C), a system is solvable iff one of the (computable) irreducible components of its generic fibre over Q̄(z) is. So H10 over O(C) or C^ω reduces effectively to systems with irreducible generic fibre; this reduction fails in C^∞ and C(C, C) | PROVED |
| **Proposition 3.** The bump system is solvable in every non-quasianalytic Gevrey class G^s (s > 1) and in no quasianalytic Denjoy–Carleman class | PROVED |
| H10 over C^∞(C), C^ω(C), O(C) | OPEN |
| Sol(C^∞) ⊊ Sol(C^k) for finite k? | OPEN |

## Method

Disjointly supported bump functions give a smooth solution that lies on one component of the generic fibre near z = 0 and on the other near z = 1. In an integral domain the kernel of the evaluation map is prime, so every solution lies on a single horizontal component, and evaluation at 0 and 1 rules out both.

## Open questions

1. Decidability of H10 over C^∞(C), C^ω(C), O(C) with the constant z. For the domains, Proposition 2 allows one to assume the generic fibre irreducible.
2. Is there a system solvable in C^k but not in C^∞ (the known Hölder obstructions stop at exponent 1/5)?

## Credits

- Real-analytic identity theorem; Denjoy–Carleman theorem (Carleman 1926; Hörmander, ALPDO I, §1.3); Gianni–Trager–Zacharias (1988) for effective primary decomposition.
- Earlier packages of this repository: `SmoothEntireFunctionsOneComplexVariable`, `ContinuousComplexFunctionsOneVariable`.
- A light web search (2026-12-07) found no treatment of H10 for smooth or real-analytic functions of one complex variable; the separation is a direct consequence of the classical domain/non-domain contrast.

See [Proof.md](Proof.md).
