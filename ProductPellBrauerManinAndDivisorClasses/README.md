# Product × Pell: Brauer–Manin explanation and a complete decision for a family

Status: **written proof, not independently audited.** Informal mathematics; no computation used in proofs.

Context: three-product systems H_3 (a linear system over Z plus three constraints l·l' = l''). Earlier folders
(ThreeProductSystemsStrata, ThreeProductGenusOneCurves, ProductPellReciprocityObstruction) reduced the open part of H_3
to exact-rank-2 strata and showed that the product × Pell instance

 I(a, m): pq = r, r² − 2t² = 1, 4 | t, p ≡ a (mod m)   (8 | m, gcd(a, m) = 1, a ≡ ±3 mod 8)

is locally solvable everywhere but has no integer solution.

## Results

| # | Statement | Status |
|---|-----------|--------|
| A | The failure for I(a, m) is an integral Brauer–Manin obstruction: the quaternion algebras (r+1, p), (−1, r+1), (−2, p) are unramified on p²q² − 2t² = 1 and no adelic integral point is orthogonal to the group they generate. | PROVED-informal |
| B1–B2 | If ℓ is an odd prime dividing the Pell term r_k (r_k + t_k√2 = (3+2√2)^k) and v_2(k) = j, then the order of 1+√2 mod ℓ has 2-adic valuation j+3; for j ≥ 1, ℓ ≡ 1 (mod 2^{j+3}). Primes ≡ 5, 7 mod 8 never divide; every prime ≡ 3 mod 8 does. | PROVED-informal |
| B3 | Chebotarev/Kummer: for ν ≥ 3 primes in any admissible class mod m with prescribed 2-adic order valuation ν of 1+√2 exist. | PROVED-informal |
| B | Complete decision: pq = r, r² − 2t² = 1, p ≡ a (mod m), 2^e \| t (gcd(a,m)=1) is solvable iff e ≤ 1 or a ≡ ±1 (mod gcd(m, 2^{e+2})). Always locally solvable. | PROVED-informal |
| B4 | Sharpening: with 4 \| t every divisor of r is ≡ ±1 mod 16 (not just mod 8); I(7,16), I(9,16) also fail the integral Hasse principle. On this family, local solvability plus 2-adic reciprocity on Pell prime divisors is complete. | PROVED-informal |

## Open questions

- Is the mod-16 (and mod 2^{e+2}) part of the obstruction Brauer–Manin? The quaternion subgroup above does not
  obstruct I(7, 16); an explanation would need classes of order 4.
- Completeness of reciprocity + size + congruences on the whole product × Pell stratum (general d, w, L, u, v).
- Decidability of H_3; the rank-3/4 indefinite strata; thresholds m*(H) ∈ [3, 107], m*(Q) ∈ [2, 54] unchanged.

## Credits

Integral Brauer–Manin set: Colliot-Thélène and Xu (arXiv:0712.1957); background Kresch–Tschinkel (arXiv:0709.1154).
Lemma B2 is of classical Lucas-sequence type (Lagarias 1985; Moree) and may be known; no priority claimed for it.
Standard tools: Chebotarev, Kummer theory, Capelli, Hilbert symbols.

Files: Proof.md (full proofs).
