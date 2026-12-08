# GenericHyperbolicEquationsUnderAnnouncedHeights

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

L. Alpöge and coauthor (December 2026) announced, among their Lean statements without proofs, an effective form of
Lang's conjecture "hyperbolic implies Mordellic" (BombieriLangHeights.lean, `ProjectiveHeights.Hyperbolic` and
`LogarithmicHeights.Hyperbolic`). If X is Brody hyperbolic, it bounds the height of every point of X over every number
field F by ack(21, g + [F:Q] + 6)·(1 + log|disc F|). For integral points on a hyperbolic complement it gives the
analogous bound plus a radical term.

Combined with the theorems of Brotbek, Deng and Demailly (general hypersurfaces of high degree are hyperbolic, on a
Zariski-open set) and of Brotbek–Deng (complements and cyclic covers), this gives decision procedures for Diophantine
equations in every number of unknowns. They are correct on a dense Zariski-open set of coefficients, with no rank
oracle and no exceptional set. Unlike the very-general classes of the companion package
IntegralPointsInManyUnknownsUnderAnnouncedLangVojta, this is a genuine generic-case statement.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | If the projective closure V̄ ⊂ P^N of {P = 0} (P ∈ Z[x_1..x_N]) is Kobayashi hyperbolic, then every point of V̄ over every number field F has log height ≤ ack(21, g + [F:Q] + 6)(1 + log\|disc F\|), with g = max(N, deg P, ⌈log₂ ‖P‖₁⌉). So V(F), V(O_{F,S}), V(Z), V(N), V(Q) are finite and computable | CONDITIONAL on BombieriLangHeights.lean / `ProjectiveHeights.Hyperbolic` |
| **2** | **Generic decidability in every number of unknowns.** For N ≥ 3 and d ≥ D_N = ⌊(e(N−1))^{2N}/3⌋ there is a dense Zariski-open set U_{N,d} of polynomials of degree d in N unknowns, and one algorithm (enumerate points of bounded height), that decides solvability over Z, N, Q and every O_{F,S} and number field F for every P ∈ U_{N,d}. Exceptions among coefficients in [−H, H]: O(1/H). D_3 ≈ 8.6·10³, D_4 ≈ 6.5·10⁶ | CONDITIONAL on `ProjectiveHeights.Hyperbolic` (hyperbolicity input: Demailly's effective form of Brotbek's theorem, unconditional) |
| **3** | **Form equations in many variables.** For n ≥ 2 and a general form F ∈ Z[x_0..x_n] of degree d ≥ (n+2)^{n+3}(n+1)^{n+3}: every primitive x ∈ Z^{n+1} satisfies log max\|x_i\| ≤ ack(21, g+5)·Σ_{p \| F(x)} log p + ack(21, g+6). Hence F(x) = m and F(x) ∈ ±S-units have finitely many, computable solutions for every m and S, and the value set F(Z^{n+1}) is decidable | CONDITIONAL on `LogarithmicHeights.Hyperbolic` (input: Brotbek–Deng, unconditional) |
| **4** | **Superelliptic equations in many variables.** Same d, general f ∈ Z[x_1..x_n] of degree d: all rational solutions of y^d = f(x_1, …, x_n) (projectively, w^d = F(x_0..x_n)) over every number field are computable | CONDITIONAL on `ProjectiveHeights.Hyperbolic` (input: Brotbek–Deng (iv)) |
| 5 | Systems: c general equations of large degrees in N unknowns with 2c ≥ N (solution set of dimension ≤ number of equations) have finitely many, computable solutions over every number field | CONDITIONAL on `ProjectiveHeights.Hyperbolic` (input: Debarre's conjecture, proved by Brotbek–Darondeau and Xie) |
| 6 | Undecidability locus at shape (N, d): UL(N, d) is a proper closed subset for d ≥ D_N. With Birch's range (N > (d−1)2^d, unconditional) and three unknowns (d ≥ 4, conditional), the remaining shapes with no generic decision procedure are 4 ≤ N ≤ (d−1)2^d with d < D_N | CONDITIONAL |
| 7 | Consistency: universal Diophantine equations (Sun, 11 unknowns; Jones, 58 unknowns of degree 4) have their undecidability carried by fibres in the non-hyperbolic locus; nothing announced contradicts them | CONDITIONAL, as 2 |

## Known versus new

KNOWN: Brotbek's theorem (general hypersurfaces of high degree are Kobayashi hyperbolic; Publ. IHÉS 2017) with the
explicit bounds of Deng and Demailly; Brotbek–Deng (hyperbolicity of complements and cyclic covers of general
hypersurfaces, GAFA 2019); Debarre's conjecture (Brotbek–Darondeau, Xie, Invent. Math. 2018); Lang's conjecture that
hyperbolic varieties are Mordellic; Thue's theorem with Baker's effective version (n = 1 in Result 3); Schmidt and
Evertse–Győry on decomposable forms; van Ittersum's inhomogeneous Birch bound used in the repository package
GenericDecidabilityOfStandardEncodings.

Unconditionally, nothing like Results 1–5 is known: finiteness of rational points on a hyperbolic hypersurface of
dimension ≥ 2, or of integral points on the complement of one general hypersurface in P^n (n ≥ 2), is open.

New here, as far as we found: reading the announced `Hyperbolic` statements as decision procedures; combining them with
the Zariski-open hyperbolicity theorems to get generic decidability of H10 at shape (N, d) for d ≥ D_N in every number of
unknowns; the many-variable Thue and superelliptic statements; and the updated map of shapes. These are short
consequences of the announced statement and may be folklore among specialists once such a statement is assumed.

## Weakest step

(a) "General" in the cited hyperbolicity theorems: Demailly states that the condition is Zariski open (ampleness of a
twisted jet bundle). For Brotbek–Deng and for Debarre's conjecture we rely on the same reading, which we did not trace
line by line. (b) Matching the Lean definitions (`NoEntireCurve` on the affine cone; the `Chain`-based `HyperbolicModulo`)
with Brody and Kobayashi hyperbolicity. Only the easy direction is needed (hyperbolic ⇒ Lean predicate), and it is
proved in Proof.md §1. (c) The open set U_{N,d} is not explicit, so membership of a given P is not checked by the
algorithm. The algorithm is always sound when it answers "yes", and complete on U_{N,d}.

## Open questions

1. Make U_{N,d} effective: the jet-bundle ampleness condition is algebraic. Is it decidable for a given integer P?
2. Close the band d < D_N in four or more unknowns. Hyperbolicity is expected from d = 2N − 1 (Kobayashi's conjecture
   in Zaidenberg's optimal form). With it, Result 2 would hold for d ≥ 2N − 1.
3. Orbifold version (Brotbek–Deng (iii)): m-full values of general forms, via a Campana-point form of the announced
   statements.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (BombieriLangHeights).
S. Kobayashi; S. Lang; R. Brody; D. Brotbek; Y. Deng; J.-P. Demailly; L. Darondeau; S.-Y. Xie; O. Debarre; A. Thue;
A. Baker; W. M. Schmidt; J.-H. Evertse and K. Győry; B. J. Birch; J.-W. M. van Ittersum; Z.-W. Sun; J. P. Jones;
M. Zaidenberg.

Proofs: [Proof.md](Proof.md).
