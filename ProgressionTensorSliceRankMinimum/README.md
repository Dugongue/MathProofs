# Three-term progression tensors: minimum slice rank |2G| in characteristic 2 and for cyclic odd part

**Status:** written proofs, informal, for review. Not independently audited.

Extends Mack Grenfell, "Five orders for progression tensors" (Hexagon 2612.03422), which determines the smallest slice rank of a three-term progression tensor with nonzero diagonal only for cyclic G (Corollary 12) and for |G| invertible in the field (remark after Corollary 16). First open cases such as (ℤ/4)² in characteristic 2 are settled.

| # | Result | Status |
|---|---|---|
| 1 | Every finite abelian 2-group carries separating lexicographic orders for the relabelled three-term support (three-term analogue of Grenfell's Theorem 6); no nontrivial odd-order group does | PROVED |
| 2 | If the odd part of G is cyclic, the three-term minimum is \|2G\| over every field | PROVED |
| 3 | In characteristic 2 the minimum is \|2G\| for every finite abelian G (more generally G = H × Q, Q a 2-group, \|H\| odd and invertible) | PROVED |
| 4 | Minimum is \|2G\| whenever char is 0 or 2, or coprime to \|G\|, or the odd part is cyclic; the only remaining case is odd char l dividing \|G\| with noncyclic odd part, where \|2G\| fails for (ℤ/l)^n, n large (cap-set slice rank) | PROVED (from 1–3 and known results) |
| 5 | Grenfell's length-four certificate question for ℤ/p, p ≥ 13 | OPEN (partial: suffix-set rigidity via Vosper) |

Files: [ProgressionTensorSliceRank.md](ProgressionTensorSliceRank.md) (full proofs); `lexcert.cpp`, `lexcert_neg.cpp` (exact check of item 1 on seven small 2-groups, plus a negative control), `cert4.cpp` (length-four certificate search; none on ℤ/3, ℤ/5, ℤ/7). Sanity checks only.

Credits: framework, window costs and length-four certificates are Mack Grenfell's (Hexagon 2612.03422).
