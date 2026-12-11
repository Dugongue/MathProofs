# Free-state ranks of the boson sampling input |1,…,1⟩: four models, three settled, and where the row-permanent border rank sits

Status: informal, not independently audited. Short proofs are given in `Proof.md`. The deeper values are cited, with the theorem we read in each source.

## The classical problem and its status

In boson sampling (Aaronson–Arkhipov), n photons enter n modes of a passive linear-optical network U, one photon per mode, and the output amplitude for a collision-free pattern S is per(U_{S,[n]}) (Scheel; Aaronson–Arkhipov). Classical simulation algorithms work by writing the input |1^n⟩ = |1,…,1⟩ as a superposition of *free* states, states whose evolution and amplitudes are easy to compute, and paying once for each term. The number of terms is the simulation rank, the analogue of stabilizer rank. Known values:

- **Coherent states** (Marshall–Anand, arXiv 2305.17099; cost linear in the number of terms). Glynn's formula comes from an approximate coherent decomposition with 2^n terms (Chabaud–Deshpande–Mehraban, as cited by Cottier–Chabaud). Cottier–Chabaud (arXiv 2604.00766, Thm 4 / Thm 10): the approximate coherent rank is n^{Ω(log n)}, and they conjectured 2^n. **Settled:** Reardon-Smith (arXiv 2610.03699, Thm 4) proves that the coherent border rank of a Fock state |m₁,…,m_k⟩ is exactly ∏(1 + m_j). For |1^n⟩ this is 2^n.
- **Gaussian states:** Wei–Wu–Liu–Liu (arXiv 2610.02172, Cor 5): the approximate Gaussian rank of |1⟩^{⊗n} grows at least like (11/10)^n. They record the upper bound 2^n.
- For comparison, the best lower bounds on the stabilizer rank of magic states are about quadratic (as surveyed in Cottier–Chabaud, §1).

## The fit tested

The row-Segre permanent tensor P_n = Σ_σ e_{σ(1)} ⊗ ⋯ ⊗ e_{σ(n)} is, up to the factor √(n!), the first-quantised wavefunction of |1^n⟩. Its geometric Segre border rank b_n satisfies b_n ≤ 2^{n−1} (Glynn). We have b_6 = 32 (SixRowPermanentExact), and exact 2^{n−1} in the pole-order and contact-order classes, with general lower bounds (PermanentSegreSliceDefect, PermanentContactOrderClass, PermanentFlatteningBarriers). Question: which simulation cost is b_n, and what do our bounds say there?

## Results

**Theorem 1 (dictionary).** Four free-state ranks of |1^n⟩, in decreasing order of the free class:
1. *Product rank* (first quantisation, n distinguishable particles each in its own state): the least r with P_n = Σ_{s≤r} v_{s,1} ⊗ ⋯ ⊗ v_{s,n}. This equals the least number of terms in a formula per(A) = Σ_s ∏_i ℓ_{s,i}(row i of A) (a row-set-multilinear depth-three formula). It is also the cost, in terms, of computing every output amplitude by propagating product states. Exact value 2^{n−1} in characteristic ≠ 2 (Liu, Hexagon 2611.01113, abstract). Border value b_n.
2. *One-mode rank* (n-photon states with all photons in one mode, (Σ_j v_j a_j†)^n|0⟩, i.e. v^{⊗n}): the Waring rank of x₁⋯x_n. Exact value 2^{n−1} (Ranestad–Schreyer lower bound, Glynn upper bound; as stated in Han, arXiv 2609.09141, §1). **Border value also 2^{n−1}** (Han, Theorem A, characteristic 0).
3. *Coherent rank* (approximate): **2^n** (Reardon-Smith, Thm 4). We give an independent four-line proof by the multivariate Hankel flattening; it is the same idea.
4. *Gaussian border rank*: **at most 2^{⌈n/2⌉}** (new here, Proposition 5, via two-mode squeezing), and at least about (11/10)^n (Wei et al.).

The order is b_n ≤ (one-mode border) = 2^{n−1} ≤ (coherent) = 2^n, and Gaussian ≤ coherent.

**Theorem 2 (photon-number conservation halves the coherent cost).** Passive optics preserves photon number, so a simulation only needs a decomposition of |1^n⟩ inside the n-photon sector. There the free states are the one-mode states, and the rank is 2^{n−1}, optimal even approximately (Han). A coherent decomposition needs 2^n terms. The extra factor 2 is exactly the price of cancelling the photon-number sectors below n, which passive optics never mixes into sector n. Glynn's formula is the optimal n-sector decomposition. Ryser's is a product decomposition with 2^n − 1 terms.

**Theorem 3 (what our row-permanent bounds say, in the product model).**
- b₆ = 32: no family of 31-term product decompositions converges to |1^6⟩ (first quantised). Equivalently, no sequence of 31-term row-set-multilinear depth-three formulas converges to per₆. So Glynn's formula is border-optimal at n = 6 even among decompositions into states of distinguishable particles. b₅ = 16 is due to Liu (Hexagon 2611.01116).
- For every n: a product decomposition whose terms satisfy the pole-order bound of PermanentAllRows (Thm 1) needs ≥ 2^{n−1} terms. With e terms violating the contact condition, r ≥ 2^{n−1} − (n − 2)e (PermanentContactOrderClass, Thm C).
- Unconditionally, b_n ≥ C(n, ⌊n/2⌋) (flattening). Our earlier packages improve this to order 2^n n^{−1/4} and b_n ≥ C(n, k) + b_k + b_{n−k} − 2, with b_n^{1/n} → 2.

**Theorem 4 (border Comon form).** b_n = 2^{n−1} holds iff the border Segre rank of P_n equals its border Waring (symmetric) rank. The symmetric side is Han's theorem. So the open part of the row-permanent conjecture is precisely a border Comon question for one symmetric tensor, the input state of boson sampling. It holds for n ≤ 6.

**Proposition 5 (Gaussian upper bound).** |1,1⟩ = lim (cosh r · TMSV_r − |0,0⟩)/tanh r is a limit of two pure Gaussian states (two-mode squeezed vacuum and vacuum). Hence the Gaussian border rank of |1^n⟩ is ≤ 2^{⌈n/2⌉}, improving the recorded 2^n.

**Proposition 6 (coherent lower bound, independent proof).** If superpositions of r coherent states converge to a Fock state |m⟩, then r ≥ ∏(1 + m_j). The weighted Hankel matrix (coefficient of z^b in ∂^a f, for a, b ≤ m) has rank 1 on coherent states and full rank ∏(1 + m_j) on z^m.

## Results table

| Statement | Status |
|---|---|
| Thm 1, item 1: product rank = row-set-multilinear formula size = product-propagation cost | proved (Proof §1) |
| Product rank R(P_n) = 2^{n−1}, char ≠ 2 | cited (Liu, Hexagon 2611.01113) |
| One-mode rank and border rank = 2^{n−1} | cited (Ranestad–Schreyer, Glynn; Han Thm A) |
| Coherent border rank = 2^n | cited (Reardon-Smith Thm 4); independent proof (Prop 6) |
| Gaussian border rank ≤ 2^{⌈n/2⌉} | proved (Prop 5) |
| Gaussian border rank ≳ (11/10)^n | cited (Wei–Wu–Liu–Liu Cor 5) |
| Thm 2: n-sector suffices for boson sampling; 2^{n−1} optimal | proved from the cited values |
| Thm 3: b₆ = 32 ⇒ Glynn border-optimal in the product model at n = 6; pole/contact classes | from our earlier packages (informal, unaudited) |
| Thm 4: b_n = 2^{n−1} ⟺ border Comon for P_n | proved (Han gives the symmetric side) |
| b_n for n ≥ 7 | open (60 ≤ b₇ ≤ 64) |

## Verdict on the fit: partial

The dictionary is real and precise. b_n is the border product rank of the first-quantised input. It measures the cost of simulations that propagate states of distinguishable particles, equivalently of row-set-multilinear depth-three formulas for per_n. But the simulation ranks that the boson sampling literature uses (coherent, one-mode, Gaussian) are coarser. Two of them are now exactly known: the one-mode rank by Han and the coherent rank by Reardon-Smith, in Oct 2026, by a flattening argument much simpler than ours. Neither needs our results. What remains for b_n is the strongest of the four models, where it is a border Comon question (Theorem 4). Our b₆ = 32 is the only known exact value there beyond Liu's n = 5.

Comparison with stabilizer rank: our bounds are not "stronger in the bosonic setting" in any transferable sense. All four bosonic free classes are algebraic families whose members have rank-one flattenings (Hankel for coherent states, catalecticant for one-mode states, matrix flattenings for products). That is why exponential lower bounds come easily there. Stabilizer states form a finite set containing states of maximal flattening rank, so no flattening argument applies to them.

## Prior art

Aaronson–Arkhipov; Scheel; Glynn (2010); Ryser; Marshall–Anand; Chabaud–Deshpande–Mehraban; Cottier–Chabaud; Reardon-Smith; Wei–Wu–Liu–Liu; Ranestad–Schreyer; Han; Liu; Han–Ju–Kim. Proposition 6 is Reardon-Smith's argument, which we found independently. Proposition 5 is elementary, and we did not find it stated.

## Open questions

1. b_n for n ≥ 7 (border Comon for P_n).
2. Exact Gaussian border rank of |1^n⟩: between ~(1.1)^n and 2^{n/2}. In the n-photon sector the Gaussian terms reduce to powers of quadrics, giving ≤ 2^{⌈n/2⌉−1} there. Is √2 the right base?
3. A free class for linear optics that is a finite set, as stabilizer states are, would make the bosonic problem look like the stabilizer problem. Is there a natural one?

## Credits

Aaronson, Arkhipov; Scheel; Glynn; Ryser; Marshall, Anand; Chabaud, Deshpande, Mehraban; Cottier; Reardon-Smith; Wei, Wu, Liu, Liu; Ranestad, Schreyer; Han (border Waring rank); Liu (Hexagon preprints on the tensor rank and the five-row border rank of the permanent); Han, Ju, Kim.
