# Hilbert's tenth problem over number fields: what "ℤ is Diophantine in ℚ" gives on its own

**Status: written proof, not independently audited.** Informal mathematics. Full text: [Proof.md](Proof.md).

BB denotes Theorem A of Bhargava–Burungale, *A Diophantine definition of ℤ in ℚ*, arXiv 2611.16130 (v2; v1 has Burungale as sole author): ℤ is a parameter-free Diophantine subset of ℚ. The question here: for a number field K ≠ ℚ, which undecidability statements about H10(K) and H10(O_K) follow from BB, with nothing else assumed beyond published or unconditional theorems?

## Answer in one paragraph

H10(O_K) is Σ1-complete for every number field K unconditionally (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman), and BB adds nothing there. For the field K, BB alone gives **no** undecidability of H10(K) for any K ≠ ℚ by any method we know or found in the literature. Both published routes to particular fields need more. Pasten–Vidaux need the abc conjecture over K and an elliptic curve E/ℚ with 0 < rank E(ℚ) = rank E(K). Sun's theorem for ℚ(√2), ℚ(√3), ℚ(√6) uses OpenAI's announced pointwise 2-converse, and Sun calls that use essential. What BB does give is a reduction of the whole question to one sharply defined object: a Diophantine subset of K that sits between ℤ and ℚ, up to finite error.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Source check: what BB, Pasten–Vidaux and Sun state, which inputs each proof uses, and a version mismatch in Pasten–Vidaux's citation of BB | Read at source |
| 2 | Unconditionally: H10(O_K) is Σ1-complete for every K (as cited). H10(K) is c.e. and ≤_m H10(ℚ) | Known |
| 3 | Unconditionally, for every number field K: ℤ Diophantine in K ⇔ O_K Diophantine in K ⇔ every Aut(K)-invariant c.e. subset of K^r is Diophantine over K (parameter-free DPRM for K). The middle step uses Koymans–Pagano | Proved |
| 4 | Assuming BB, the conditions in 3 are also equivalent to: (d) ℚ Diophantine in K; (e) some Diophantine subset S of K has ℤ ⊆ S ⊆ ℚ; (f) some Diophantine X ⊆ K has ℤ \ X finite and X \ ℚ finite. Each makes H10(K) Σ1-complete | Proved (conditional on BB) |
| 5 | The class of number fields in which ℤ is Diophantine is closed under subfields | Proved (standard) |
| 6 | The "only if" half of BB's square-denominator criterion holds verbatim over every number field and at every prime. Its converse is available only for rational inputs in BB's restricted class. Rescaling by squares does not turn it into a full Pheidas predicate over K, because a square factor can cancel an odd pole | Proved (positive part); route killed (rescaling) |
| 7 | Assuming BB and an E/ℚ with 0 < rank E(ℚ) = rank E(K): ℤ is Diophantine in K as soon as, for one squarefree G ∈ ℤ[T] of degree ≥ 7, the odd-support counting function satisfies N_odd(G(b)) ≥ (2 + δ)h(b) − O(1) for **irrational** b ∈ K. This is Pasten–Vidaux's argument with the abc input isolated. It uses their Pheidas predicate, which cites BB v1 | Conditional, as stated |
| 8 | Main question: undecidability of H10(K) for some K ≠ ℚ from BB alone | **OPEN** |

## Notes on the sources

- **BB (v2).** Theorem A is about ℚ only. The proof uses an elliptic curve over F = ℚ(√13), real intervals with rational endpoints, the Tian–Yuan–Zhang genus-point criterion, von Känel–Kret's height bound and Green–Tao. Corollary 1.2 lists consequences for ℚ only.
- **Pasten–Vidaux (arXiv 2611.24748, v1).** Theorem 1.1 assumes abc over K and an E/ℚ with 0 < rank E(ℚ) = rank E(K). Corollary 1.2 covers quadratic K using Zywina's preprint arXiv 2505.16960. The route goes through "ℚ Diophantine in K" and then BB. Their Theorem 3.1 cites "Definition 3.1 and Proposition 3.14" of BB, which is v1 numbering. In v2 that section was replaced by Lemma 2.2, whose converse covers only 0 < c < 1, v₂(c) ≥ 3, sqf(c) ≡ 7 (mod 8). The v1 argument for (Ph2) does carry over to K, and we checked it. The (Ph1) half depends on v1's Proposition 3.14, which v2 no longer contains.
- **Sun (arXiv 2611.25002, v4).** Theorems 1.1 and 1.2 cover K = ℚ(√d) with d ∈ {2, 3, 6}. In §15, finiteness of Ш(E_d/ℚ) is obtained from OpenAI's pointwise 2-converse ([23, Thm 1.1] there), which Bhargava–Burungale state they avoid. Sun writes that "this use of the pointwise input is essential". The paper is 70 pages and unrefereed.

## Open questions

1. A Diophantine subset of K between ℤ and ℚ, up to finite error, for one K ≠ ℚ, unconditionally or from BB alone.
2. The lower bound in item 7 for irrational b only. Is it provable for a single quadratic K without abc, for example using the fact that b ≠ σ(b)?
3. A full Pheidas predicate over K from BB v2, i.e. a parameter-free existential formula that holds on all square-denominator rationals and excludes odd poles outside a finite set.
4. Does BB's own argument transfer to a totally real K? The Liouville step does transfer: if b − n has all conjugates small and bounded denominator ideal, then b = n. What does not obviously transfer is the requirement that the auxiliary varieties acquire no new K-points.

## Credits

M. Bhargava and A. Burungale (ℤ Diophantine in ℚ). H. Pasten and X. Vidaux (abc route for number fields, Pheidas predicates). Z.-W. Sun (quadratic fields). P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman (rings of integers). D. Zywina (rank stability for quadratic extensions). T. Pheidas (even-pole predicates). J. Park (universal definition of O_K). M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich (DPRM).
