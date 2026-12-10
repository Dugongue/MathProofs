# Decidability of the real exponential field is zero recognition at Khovanskii points

**Status: PARTIAL. These are unconditional reductions and an unconditional degree bound, Th(R_exp) ≤_T 0′. Schanuel's Conjecture remains open, and the decidability of Th(R, exp) (Tarski's problem) remains open. The package proves no transcendence statement.** Written proof, not independently audited.

## The question

Macintyre and Wilkie (1996) proved that real Schanuel's Conjecture implies that Th(R, exp) is decidable. They also showed that decidability is equivalent to their Weak Schanuel Conjecture (WSC), which asks for a computable separation from zero of exponential-polynomial values at non-singular solutions. We ask for the exact hypothesis, and for what can be said without any hypothesis.

## Results

KCP ("Khovanskii constant problem") is the set of pairs (c, g) with c a rational interval certificate (Krawczyk test) isolating a non-singular solution P_c of a square system of restricted exponential polynomials over Q, and g a restricted exponential polynomial over Q with g(P_c) = 0. KCP_0 is the case where g is a coordinate.

| # | Statement | Status |
|---|---|---|
| Thm 7 | Th(R, exp) ≡_T Th(R, exp\|(−1,1)) ≡_T KCP ≡_T KCP_0 | **proved, unconditional** (uses Berarducci–Gallinaro's unconditional model completeness, arXiv:2603.08365) |
| Lem 1 | KCP is Π⁰₁ (non-vanishing is certified by interval arithmetic) | proved |
| Cor 8 | Th(R, exp) ≤_T 0′; its degree is a c.e. degree; an explicit limit algorithm with finitely many mind changes converges to the truth value of every sentence | **proved, unconditional**; we did not find this stated in the literature, but it may be folklore |
| Cor 9 | Decidable ⇔ KCP_0 decidable ⇔ KCP c.e. (every true identity g(P) = 0 uniformly certifiable) ⇔ WSC | proved; the equivalence with WSC is Macintyre–Wilkie's, and the proof here is a new route through model completeness |
| Cor 10 | O-minimal exponential structures (R_exp, R_an,exp, R with exp and restricted sine) contain no additive trap and interpret no arithmetic, so the ignition laws give "no ignition", and the whole decidability content lies in the Π⁰₁ set KCP | proved |
| Prop 11 | C_exp and (R, exp, sin) define Z without parameters (kernel / zero-set trap), so their theories are undecidable and not arithmetical; with the parameter 2πi the existential theory of C_exp is Σ⁰₁-hard | proved (classical ingredients) |
| Rem 12 | Restricted sine and p-adic exp: the expected analogues of Thm 7 | not proved; gaps named |

**Minimal hypothesis.** The exact hypothesis for decidability is "KCP_0 is decidable". It is necessary, because KCP_0 ≤_m Th(R_exp), and sufficient by Theorem 7. Since KCP_0 is co-c.e., the hypothesis is equivalent to: *every true vanishing of a coordinate of a certified non-singular exponential-polynomial solution has a uniformly computable certificate.* Real SC supplies such certificates (Macintyre–Wilkie). Dimension 0 suffices: this sharpens, for the restricted exponential, the "precision oracle" in D. J. Miller's characterisation (arXiv:1008.2789), which tests positive-dimensional manifolds.

## Honesty checks

- Theorem 7 decides no individual identity. Questions such as exp(exp(1)) ∈ Q̄ become finitely many KCP queries, which remain unanswered.
- Corollary 8 is consistent with everything known. O-minimality rules out interpreting arithmetic, and no lower bound above 0 is known. The open problem is exactly the gap between 0 and 0′.
- "KCP is c.e." asks that true identities be certifiable. SC asserts that unexplained identities do not exist. No implication from the former to SC is claimed.

## Relation to project packages (github.com/Dugongue/MathProofs)

- DiscreteTrapLaw (86ecd8f): Exception F ("R_exp has no trap, decidable only under SC") is sharpened to "the residue after non-ignition is the Π⁰₁ set KCP, so the degree is ≤ 0′". Theorem A gives Prop 11.
- ExistentialTransmissionTheorem (1b04a44), §5.4: NIP structures never interpret arithmetic, used in Cor 10.
- ComparisonLawForIndependentScales (d1a51e5): R_exp has no definable scale pair, consistent with Cor 10.
- PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink (e28eb63): on the complex side Th(B_exp) is far above 0′. That result is conditional on announced statements, while Prop 11(a) is unconditional and parameter-free for C_exp.

## Open questions

1. Is KCP decidable? This is equivalent to Tarski's problem for R_exp.
2. Is Th(R_exp) of degree 0 or 0′, or strictly in between? Any non-zero lower bound would refute WSC and hence real SC.
3. Can the parameter-free existential theory of C_exp be shown undecidable?
4. Do the analogues of Theorem 7 hold for (R, exp, sin|[0,π]) and for (Q_p, exp|pZ_p)? Each needs a recursive model-complete axiomatisation.

## Credits

Macintyre–Wilkie (1996, decidability under real SC; WSC); Wilkie (1996, model completeness; Khovanskii points); Berarducci–Gallinaro (arXiv:2603.08365: unconditional model completeness of definably complete restricted exponential fields, Prop. 7.5, Prop. 4.10); Ressayre (1993) and van den Dries–Macintyre–Marker (1994) (axiomatisation of the total exponential over the restricted one); Khovanskii (finiteness); D. J. Miller (arXiv:1008.2789, approximation and precision oracles); Krawczyk (1969), Moore (1977), Rump (1983) (interval certificates); Matiyasevich–Robinson–Davis–Putnam; Tarski. The reduction T_res ≤_T KCP via model completeness, the degree bound and the 0-dimensional form are the contributions of this package.
