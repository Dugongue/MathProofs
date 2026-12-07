# Root degree versus Hilbert's tenth problem: which pairs occur

**Status: written proof, not independently audited.**

For a field K, H10(K) is the set of integer polynomial systems solvable in K. Root(K) is the set of one-variable integer polynomials with a root in K. For algebraic K it was known (earlier package AlgebraicFieldsHilbertTenthSpectrum) that Root(K) ≤_1 H10(K) ≤_e Root(K). So deg H10(K) is always c.e. in and above deg Root(K) (CEA), and only the two ends of this interval had been realised. This package determines the full set of pairs (deg Root(K), deg H10(K)), for algebraic fields and beyond. Proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 2.1 | For every c.e. set A there is a **computable algebraic** PRC field K_A ⊇ Q^tr with **decidable root set** and H10(K_A) ≡_T A. Moreover n ∈ A ⟺ K_A ⊨ ∃y,x_1,x_2 (y² = p_n ∧ y = x_1² + x_2²), so A ≤_1 H10_{3,2}(K_A). | PROVED |
| 2.2 | With A the halting set: a computable algebraic field with decidable Root and **1-complete** H10, with a 1-complete fragment of 3 unknowns and degree 2. No hypothesis needed. Previously the only algebraic example was Q, assuming Bhargava–Burungale (arXiv 2611.16130). | PROVED |
| 2.3 | **Full interval.** For every Turing degree d and every degree e CEA(d) there is an algebraic PRC field with deg Root = d and deg H10 = e. So the pairs realised by algebraic fields are exactly {(d, e) : e CEA(d)}. | PROVED (relativisation of 2.1; routine checks listed) |
| 1.1 | The interval law Root ≤_1 H10 ≤_e Root holds for every field finitely generated over its algebraic part, in any transcendence degree. | PROVED |
| 1.2 | It fails already in transcendence degree 1. Take K_X = Q(t)(√(r t² + p_n) : n ∈ X) with suitably chosen primes. Its root set is computable, n ∈ X ⟺ K_X ⊨ ∃x,y y² = r x² + p_n, and H10(K_X) ≡_e X. So every enumeration degree occurs, and H10 need not be c.e. in Root. | PROVED |
| 1.4 | Non-algebraic fields: every Turing pair d ≤ e occurs (PRC fields with two orderings, extending the earlier package TameFieldsHilbertTenthTransfer, Theorem 5). | PROVED (sketch) |
| 3.1 | "A field with decidable H10 whose every proper finite extension has undecidable H10" does not exist. Going down along an algebraic generator, or the Nullstellensatz when the algebraic part is algebraically closed, always gives a decidable proper finite extension. | KILLED (proved impossible) |
| 3.2 | Adjoining an integral algebraic element with integral minimal polynomial never creates undecidability. Adjoining 1/t can: R = P + tK[t] has decidable H10, while R[1/t] has a 1-complete one-unknown fragment. | PROVED |

**Mechanism.** In Theorem 2.1 the root set is computable, and Z is not used. The information sits in *which orderings survive*. Polynomials of ever larger degree, with full symmetric Galois group, kill the orderings in which √p_n < 0 exactly for n ∈ A. Their degrees hide this from the root set, while the existential sentence "√p_n is a sum of two squares" sees it. The key lemma (2.6) shows that the splitting field of such a polynomial is never absorbed by Q^tr·G. It uses a pair of complex conjugations that agree on G and differ on the roots.

## Known versus new

Known and used: Pop (Q^tr is PRC); Prestel (algebraic extensions of PRC fields are PRC); Hilbert irreducibility and density of Hilbert sets (Fried–Jarden; Geyer); Artin–Schreier; Brauer group purity. Also the project packages AlgebraicFieldsHilbertTenthSpectrum (envelope Root ≤ H10 ≤_e Root), HilbertTenthResidueCores (removal of algebraic parameters), TameFieldsHilbertTenthTransfer (H10 ≡_tt LData for PRC fields; not independently audited).

Not found in the literature: Theorems 2.1–2.3, 1.1, 1.2 and 3.1 in these forms. Searches covered computable algebraic fields with intermediate H10 degree, PRC fields and orderings, and decidability of algebraic extensions of Q. Jarden–Shlapentokh (Decidable algebraic fields, arXiv 1502.03885) proves the converse direction (decidable existential theory ⇒ conjugate to a recursive subfield) and is consistent with these results. Theorem 1.2 compresses the Amitsur-type coding of the earlier package (infinitely many conics, infinite transcendence degree) into transcendence degree 1.

## Weakest step

Theorem 2.1, Lemma 2.5: the claim that the trinomial family x^{2q} + s x − √p has monodromy S_{2q} is standard but not re-derived. Any family with full monodromy and the same sign behaviour would serve. The upper bound also rests on the PRC transfer theorem of TameFieldsHilbertTenthTransfer, which is itself not independently audited.

## Open questions

1. Exact Turing pairs (d, e) with e not CEA(d) in finite transcendence degree (Theorem 1.2 controls only the enumeration degree).
2. The same realisation with PAC fields instead of PRC fields: over algebraic PAC fields H10 ≡_tt Root, so the interval collapses to its bottom. Which other "local" data (p-adic places, PpC fields) give the same freedom, and with which bounded shapes?
3. A field with undecidable H10 all of whose proper finite extensions have decidable H10.

## Credits

F. Pop; A. Prestel; M. Fried, D. Haran and H. Völklein; M. Fried and M. Jarden; W.-D. Geyer; E. Artin and O. Schreier; S. A. Amitsur; M. Jarden and A. Shlapentokh; M. Bhargava and A. Burungale (arXiv 2611.16130), only for the comparison in 2.2.
