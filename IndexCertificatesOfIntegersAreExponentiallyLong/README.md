# Index certificates of integers are exponentially long

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Every published Diophantine definition of Z in a ring of integers O_K, and the elliptic-curve definitions of Z in Q that depend on abc, certify an integer x as an **index**: the exponent m in a unit u^m of a norm-one torus, or the multiplier m in a point mQ of an elliptic curve, with abs(m) ≥ abs(x). NP = D (J. Yu, hexagon 2612.00279; second proof in [ShortProofNPEqualsD](../ShortProofNPEqualsD/)) asks for certificates of polynomially many bits in the length of x. This package proves that index certificates can never be that short, uniformly in the group, and identifies what the announced Lang–Silverman height bounds add: they make the exponent sharp.

## Results

Let F be a number field of degree ≤ δ, and let the certificate of x contain the defining data of a group G over F (the constant c of the torus X² − cY² = 1, or the Weierstrass coefficients of an elliptic curve) and a point P = mQ ∈ G(F) with Q of infinite order and abs(m) ≥ abs(x). Λ denotes the total bit length of this data.

| # | Statement | Status |
|---|---|---|
| 1 | **Tori.** Λ ≥ c(δ)·abs(m) − O(1), with c(δ) = 1/(3δ (log 6δ)³), uniformly in c and Q | PROVED, unconditional (Voutier's form of Dobrowolski's bound) |
| 2a | **Elliptic curves, unconditional.** Λ ≥ c(δ)·abs(m)^{1/2}/log abs(m) for abs(m) large, uniformly in the curve | PROVED, unconditional (Masser's lower bound for canonical heights) |
| 2b | **Elliptic curves, sharp.** Λ ≥ m²/(10B) − O(1), B = (2δ)^{ack(32,1)}, uniformly in the curve | CONDITIONAL on the announced LangSilvermanConjecture.lean, clause `HeightGap` (Alpöge and coauthor) |
| 3 | **Counting form, any rank.** If distinct integers 1 ≤ x ≤ X receive distinct certificate points in one subgroup Γ of rank ≤ r of A(F), A an abelian variety of dimension g over F, then some x ≤ X needs canonical height ≥ (X/B)^{2/r}/(2B), B = (2δ)^{ack(32,g)} | CONDITIONAL on `HeightGap` (counting clause); for fixed A it is KNOWN (Néron) |
| 4 | Hence Denef's Pell definition of Z in totally real O_K, the Poonen-type elliptic models n ↦ nP, and the Kozachinskiy–Pasten–Vidaux definition of Z in Q (where the elliptic witness is forced to be tP) give witnesses of at least 2^{c·ℓ(x)} bits for integers x of ℓ(x) bits. None of them, as written, can give NP = D over O_K or over Q | PROVED from 1–2 (for the KPV definition: CONDITIONAL as in its source, which uses abc; the index rigidity is from the earlier package FiniteFoldDefinitionsOfIntegersUnderAnnouncedAbc) |
| 5 | **Barrier.** An honest definition may use index certificates only with abs(m) ≤ poly(ℓ(x)): indices can serve as exponents (as in the Pell power gadget of the proof of NP = D), never to encode the value of the input | PROVED (restatement of 1–3) |

## Known versus new

KNOWN: the height lower bounds (Dobrowolski, Voutier; Masser, David; Lang's conjecture; Hindry–Silverman under Szpiro), Néron's counting, and the index structure of the cited definitions. The observation that index-based proofs give no short witnesses is already noted informally in [ShortSolutionsPolynomialRings](../ShortSolutionsPolynomialRings/). New: the uniform theorem with explicit exponents, the role of the announced `HeightGap` (it upgrades the unconditional exponent 1/2 to the sharp 2, uniformly over all elliptic curves over fields of bounded degree), and the counting barrier for all ranks.

## Weakest step

Theorem 2a quotes Masser's lower bound ĥ(Q) ≥ c(δ)·w^{−3}(log w)^{−2}, w = max(1, h(j_E), h(Δ_E)), from memory of its shape; any bound polynomial in 1/w gives the same conclusion with a different exponent. Theorem 4 relies on the published descriptions of the cited definitions (index forced to equal the integer, or to be at least its absolute value).

## Open questions

- A lower bound for *all* definitions of Z in O_K or Q, not only index-based ones. Nothing in the announced statements gives one; see [WhereHonestDefinitionsOfIntegersInTheRationalsCanLive](../WhereHonestDefinitionsOfIntegersInTheRationalsCanLive/) for what they do constrain.
- Positional (digit or CRT-row) certificates of rationality inside O_K: the missing ingredient for NP = D over O_K, see [HonestDefinitionsOfIntegersInNumberRings](../HonestDefinitionsOfIntegersInNumberRings/).

## Credits

J. Yu (NP = D). J. Denef (Pell equations over totally real fields), B. Poonen (elliptic curves of rank one), A. Kozachinskiy, H. Pasten, X. Vidaux (definition of Z in Q under abc), Bhargava–Burungale (arXiv 2611.16130, Z Diophantine in Q). E. Dobrowolski, P. Voutier, D. Masser, S. David, J. H. Silverman (height difference bounds), A. Néron. L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (LangSilvermanConjecture.lean, clause HeightGap).

Full text: [Proof.md](Proof.md).
