# Kronecker squares and the ranks of the 4×4 permanent

The 4×4 permanent and determinant coefficient tensors are factorwise Kronecker squares of the four-row permanent and determinant tensors: T_4^± = R_4^± ⊠ R_4^±. Border rank is submultiplicative under ⊠, so the lower bound BR(T_4^±) ≥ 52 of Hexagon 2612.00984 forces BR(R_4^±) ≥ 8. Glynn's formula, in tensor form, gives the matching upper bound for the permanent. So the ordinary border rank of the symmetric tensor of x_1x_2x_3x_4 is exactly 8 in characteristics 0 and 3. The symmetric version over C was already known (Mańdziuk–Ventura). Each product of four linear forms has ordinary rank at most 8, and the symmetrizer carries perm_4 and det_4 to T_4^±. This gives border product rank at least 7 for perm_4 and det_4: the homogeneous depth-3 top fan-in of perm_4 is 7 or 8. It also places the Waring rank and border Waring rank of perm_4 in [52, 64], above the earlier lower bound of 35. A recursion with row tensors improves the n×n bounds of 2612.00984 at n = 5, 6, 9, 10. It also shows that 2612.00984's Corollary 6.2 is weaker than the classical flattening for n = 5, 6 and n ≥ 10. Crossing with the read-k identity tests of 2612.01020 gave no new theorem for our tensor and bilinear decision problems, and the reasons are recorded.

Status: written proof, not independently audited. Every lower bound of 52 (or 44) uses Theorem 1.1 of 2612.00984 as an input. That theorem rests on computer-certified ranks, which were not recomputed here.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | T_n^± = R_n^± ⊠ R_n^± and BR(S⊠S') ≤ BR(S)BR(S'), any char; hence BR(R_n^±) ≥ ⌈√BR(T_n^±)⌉ | PROVED |
| 2 | Glynn identity as tensors: 2^{n−1}R_n^+ = Σ_δ (Πδ) ℓ_δ^{⊗n}, char ≠ 2; R(T_n^+) ≤ 4^{n−1} | PROVED |
| 3 | Ordinary border rank of the x_1x_2x_3x_4 tensor R_4^+ is 8 (= symmetric border rank) in char 0 and 3; in [7,8] in char ≥ 5; in [8,12] in char 2 | PROVED (input: 2612.00984) |
| 3′ | Symmetric border rank of x_0x_1x_2x_3 over C is 8 | KILLED: prior art, Mańdziuk–Ventura arXiv:2310.19625, Thm 8.21 |
| 4 | BR(R_4^−) ≥ 8 in char 0, 2, 3; ≥ 7 in every char (new only in positive char; over C it is 12 by Han–Ju–Kim) | PROVED (input: 2612.00984) |
| 5 | Waring rank and border Waring rank of perm_4 lie in [52, 64] (char 0); earlier lower bound 35 | PROVED (input: 2612.00984) |
| 6 | Waring rank and border Waring rank of det_4 are ≥ 52 (char 0); earlier lower bound 50 | PROVED (input: 2612.00984) |
| 7 | Border product rank of perm_4 and det_4 is ≥ 7 in char 0 and 3, ≥ 6 in char ≥ 5; pr(perm_4) ∈ {7, 8} | PROVED (input: 2612.00984) |
| 8 | BR(T_n^±) ≥ 12, 111, 411, 15986, 63614 for n = 3, 5, 6, 9, 10 in every char, beating 2612.00984 Cor. 6.2 at n = 5, 6, 9, 10 | PROVED |
| 9 | 2612.00984 Cor. 6.2 is weaker than the C(n,⌊n/2⌋)² flattening for n = 5, 6 and all n ≥ 10 | PROVED (correction) |
| 10 | 12 ≤ BR(T_3^+) ≤ 16; BR(T_4^−) ≤ 144 over C; C(n,⌊n/2⌋)² ≤ BR(T_n^+) ≤ 4^{n−1} (so the gap is a factor of order n) | PROVED |
| 11 | Ordinary border rank of R_n^+ (char 0, 2, 3): ≥ 13, 23, 42, 77, 138, 264 for n = 5..10; the n = 7, 8 values use item 3 | PROVED |
| 12 | Read-k PIT (2612.01020) applied to decomposition equality or border-decomposition verification | KILLED: prior art (Raz–Shpilka; Forbes–Shpilka ROABP) |
| 13 | Read-k hitting sets turned into new lower bounds for perm/det, or a link from border rank to dc(perm) | OPEN (no route found); see Proof.md §7 |

## Open questions

1. BR(T_4^+) lies in [52, 64]. Is it 64, which would make border rank multiplicative on this Kronecker square?
2. Is pr(perm_4) (or bpr(perm_4)) equal to 7 or to 8? Is Glynn's formula optimal at n = 4?
3. BR(R_4) over the algebraic closure of F_2 lies in [8, 12]. Which value is it?
4. Is the ordinary border rank of R_n^+ equal to 2^{n−1} for n ≥ 5? The known interval at n = 5 is [13, 16].
5. Does a projected Koszul map on the 16-dimensional factors give BR(T_4^±) ≥ 53? 2612.00984 shows that the (8,8) format cannot.
6. Is there an upper bound below 64 for the Waring rank of perm_4, or a usable upper bound for det_4?

## Credits

- Hexagon 2612.00984, *Border rank at least fifty-two for the 4×4 determinant and permanent coefficient tensors via Hauenstein–Oeding–Ottaviani–Sommese flattenings* (main input: Theorem 1.1, Proposition 6.1).
- Hexagon 2612.01020, S. Kintali, *Deterministic Polynomial Identity Testing for Bounded-Read Arithmetic Formulas*.
- D. G. Glynn (permanent formula); H. Derksen and Z. Teitler; N. Shafiei; N. Ilten and Z. Teitler; N. Ilten and H. Süß; R. Houston, A. P. Goucher and N. Johnston; J. I. Han, J.-H. Ju and Y. Kim; J. M. Landsberg and M. Michałek; T. Mańdziuk and E. Ventura; L. Oeding; J. Hauenstein, L. Oeding, G. Ottaviani and A. Sommese; R. Raz and A. Shpilka; M. Forbes and A. Shpilka; K. Kalorkoti; N. Nisan and A. Wigderson.
