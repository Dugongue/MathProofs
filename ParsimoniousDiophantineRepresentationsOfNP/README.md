# Parsimonious polynomial-height Diophantine representations of NP

Status: **written proof, not independently audited.** Informal mathematics only; nothing here is formalised.

A Diophantine representation F(x, w) of a set S has polynomial height if the witnesses w ∈ N^m can be taken below 2^{p(ℓ(x))}. Invariants of S defined as minima over all such representations (fold number, parity of the witness count, …) are representation-invariant by construction. This package shows that they are exactly the classical counting classes, by making the polynomial-witness proof of NP = D *parsimonious*.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For every nondeterministic polynomial-time machine there is a polynomial-height representation over N whose witness count (inside the height box) equals the number of accepting computations for every input. The witness ↔ computation bijection is polynomial-time both ways. | PROVED (written) |
| Cor 2a | D₁ = UP, D_{≤k} = UP_{≤k}, D_few = FewP (single-fold, k-fold, few-fold polynomial-height representations) | PROVED (written) |
| Cor 2b–d | Witness-count functions = #P; ⊕P, C₌P, PP, GapP and SPP characterised by counts and signed counts | PROVED (written) |
| Prop 3 | P ⊆ D₁^glob (at most one zero in all of N^m) implies the single-fold MRDP theorem over N | PROVED (via Matiyasevich 1974) |
| — | UP ⊆ D₁^glob; parsimonious NP = D with integer unknowns | OPEN |
| Prop 4 | Attaching the genus-3 curve z₁⁴ + 2z₂⁴ = 1 (one natural point) preserves every count and makes rational fibres non-special: counting classes do not see fibre geometry | PROVED |
| Remark | Over C, {F² + G² = 0} is (F + iG)(F − iG) = 0, not V_x × C; product statements of this kind are about rational points / the scheme {F = 0, G = 0} | PROVED |

## What was needed

The polynomial-witness proof of NP = D (Yu; short proof in ShortProofNPEqualsD) has unique data but non-unique auxiliary unknowns, in six places. Each is made canonical:

- **Power gadget.** The first Pell index is pinned by taking the first modulus above the height budget.
- **Padé gadget.** The multiplier L is pinned by gcd(L, q, q') = 1.
- **Binomial gadget.** The approximant a is pinned as the unique crossing point. This uses the fact (known) that these Padé approximants of log are Gauss–Legendre quadratures, hence strictly monotone.
- **Modulus B.** Taken least.
- **CRT rows.** Exactly the primes in (U, 2U), pinned by M·R = C(2U, U), gcd(M, U!) = 1, R | (U!)^{ℓ(2U)}.
- **Labels.** The row-to-position bijection (N! choices) is pinned as the order-preserving one, by a successor wire whose correctness is checked with CRT sums only (no bitwise inclusion, which avoids a regress).

## Known versus new

- KNOWN: NP = D (Yu, hexagon 2612.00279); the gadgets of the short proof; Padé–Gauss quadrature; the counting classes and their basic relations (Valiant; Allender; Fenner–Fortnow–Kurtz); Matiyasevich's 1974 reduction of single-fold MRDP to the exponential relation.
- Not found in the literature: a parsimonious (single-fold, count-preserving) version of NP = D with polynomial-height witnesses, the characterisations D₁ = UP and counts = #P, and the canonicalisation lemmas above. A web search found nothing on parsimonious Diophantine representations of NP sets.

## Weakest steps

1. The canonical approximant in the binomial gadget (step estimate against B^{−U−1}).
2. The order-preserving labelling gadget, which reuses the CRT sum lemma with a larger width w.
3. The proof inherits every step of the short NP = D proof inside the height box.

## Open questions

1. Is UP ⊆ D₁^glob (single-fold over all of N, with polynomial height)? By Prop 3 this is at least as strong as the single-fold MRDP theorem.
2. Parsimonious NP = D with integer unknowns. This needs a single-fold bounded definition of N inside Z.
3. Can the witness exponent be kept at the short proof's order while staying parsimonious?

## Credits

J. Yu (NP = D); Yu. Matiyasevich (single-fold reduction); R. Miller and A. Shlapentokh; D. Cantone and E. G. Omodeo; L. Valiant, E. Allender, S. Fenner, L. Fortnow, S. Kurtz (counting classes); G. A. Baker and P. Graves-Morris (Padé approximants); J. B. Rosser and L. Schoenfeld (prime bounds).

See [Proof.md](Proof.md).
