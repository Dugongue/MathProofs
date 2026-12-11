# Explicit four-unknown Diophantine equations independent of PA, ZF and NF

**Status: written proof, not independently audited.** It uses the Sun–Xie four/five-unknown theorem (Hexagon 2612.00568) as a named input. Full proofs are in [Proof.md](Proof.md).

## Summary

For every consistent theory T with a computably enumerable axiom set that interprets Robinson's Q (PA, ZF, ZFC, NBG, NF, Mac, EFA, PRA, …), there are explicit polynomials

- P_T(w, x, y, z), with a zero in ℕ⁴ iff T is inconsistent, and
- Q_T(w, x, y, z, t), with a zero in ℤ⁵ iff T is inconsistent,

such that T does not prove that they have no zero. If T is Σ⁰₁-sound, T also does not prove that they have one. So their solvability is independent of T and truth-equivalent to ¬Con(T).

The diagonal construction (Davis 1973, in uniform form) needs only that the Sun–Xie representation theorem is *true*. T does not have to prove it. This matters because the Sun–Xie proof uses arithmetic purity of strong approximation (Cao–Huang), and no formalisation of that in PA or in NF exists. Over ℚ we get an explicit sequence in 27 unknowns that is independent from an ineffective index on, and a fully explicit equation in 87 unknowns.

## Main theorems

| # | Statement | Status |
|---|---|---|
| Lemma 2.1 | Uniform Davis diagonal: any explicit representation D(a, x) of the universal c.e. set over R gives an explicit T-independent P_T with the same unknowns, Solv(P_T) ⇔ ¬Con(T). T need not prove that D is correct | proved |
| Thm 3.1 | ν = 4 over ℕ, ν = 5 over ℤ, and ℤ³ × ℕ, explicit, for PA, ZF and NF | proved from [SX] |
| Prop 4.1 | T-provable equivalence Con(T) ↔ ¬Solv holds when T proves the representation at one instance. It holds for ZF/ZFC/NBG at 4/5 unknowns. For PA and NF it is open, because the Cao–Huang step is not formalised | proved / open |
| Thm 5.1 | Over ℚ, 27 unknowns: an explicit sequence G_N. G_N is provably solvable for N < N*, and T-independent and equivalent to ¬Con(T) for N ≥ N*, where N* is finite but ineffective. No G_N is provably unsolvable | proved from Sun's 27 |
| Thm 5.3 | Over ℚ, fully explicit with 4k + 7 unknowns from an explicit k-unknown ℤ-definition; 87 with the specified 20-unknown definition | proved |
| Props 6.1–6.2 | No independence with one unknown (EFA decides), or with degree ≤ 2 over ℤ or ℚ for any T that proves Siegel/Grunewald–Segal or Hasse–Minkowski (e.g. ZF) | proved |
| Prop 7.1 | Diophantine Busy Beaver Σ₄(H): no consistent T proves a bound on Σ₄(height P_T) | proved |
| Prop 7.2 | The NF132 / ZF159 / PA141 machines compile to four-unknown equations. Provable equivalence then needs [SX] inside T | proved |

## Comparison with existing records

There is no independence row in the ℤℚ Diophantine Project tables. The closest recorded objects are the Carl–Moroz equation cited on the bbchallenge "Logical independence" page and the classical universal polynomials.

| Regime (explicit equation, solvability ⇔ ¬Con(T), unprovable in T) | Best before | Ours | Status |
|---|---|---|---|
| Integer unknowns, T = NBG/ZF | 4,384,552 (Carl–Moroz 2006/2012); 11 via Sun's 1992 universal over ℤ | **5** | proved from [SX] |
| Natural-number unknowns, T = PA, ZF, NF | 9 (Matiyasevich–Jones universal + diagonal) | **4** | proved from [SX] |
| Rational unknowns, fully explicit | none recorded | **87** (49 if the specified Brox transfer is uniform) | proved / conditional |
| Rational unknowns, explicit sequence, ineffective tail index | none | **27** | proved from Sun 2610.20691 |
| Lowest degree, ZF | 4 (Jones (58, 4) universal + diagonal, over ℕ) | lower bound 3 over ℤ and ℚ; degree 3 open | proved |

Counts are existential unknowns only, with the instance in the coefficients, as in the undecidability table of the ℤℚ project. Explicitness here means that a fixed algorithm prints the polynomial. The Sun–Xie constants are all chosen effectively ([SX] §9.5). The 27-unknown query map is computable, but its soundness cutoff contains an ineffective constant. That is why Theorem 5.1 has a tail index N* rather than one equation.

## Open questions

1. Two or three unknowns: is there, for ZF, an independent equation over ℤ or ℚ in fewer than 5 (resp. 27) unknowns? Two unknowns means plane curves.
2. Degree 3: is there a ZF-independent cubic over ℤ or ℚ? Decidability of cubics over ℤ is open.
3. Does PA (or NF, through Frege arithmetic) prove the Sun–Xie theorem? If so, the 4-unknown equation is PA-provably equivalent to ¬Con(PA).
4. An effective cutoff in Sun's 27 would make a single 27-unknown equation explicit.
5. Evaluate the height of the Sun–Xie universal polynomial, so that Σ₄ can be compared numerically with BB(132), BB(141) and BB(159).

## Credits

Z.-W. Sun and J. Xie (Hexagon 2612.00568); Z.-W. Sun (arXiv:2610.20691) and Z.-W. Sun and Y. Li (Hexagon 2612.00115); M. Bhargava and A. Burungale (arXiv:2611.16130); M. Carl and B. Z. Moroz; M. Davis; Yu. Matiyasevich; J. P. Jones; C. L. Siegel; F. Grunewald and D. Segal; Y. Cao and Z. Huang. The ℤℚ Diophantine Project contributors, E. Glazer, J. Brox (specified definitions and the undecidability table), the bbchallenge wiki "Logical independence" page and its contributors (NF132, ZF159, PA141 machines). M. R. Holmes and S. Wilshaw (Con(NF)). Earlier packages in this repository: HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns (2ad3df2) and ManyOneHilbertTenthOverQWithEightyThreeUnknowns (8236f45).
