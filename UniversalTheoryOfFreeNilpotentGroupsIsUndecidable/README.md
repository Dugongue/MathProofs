# The universal theory of a free nilpotent group is undecidable (Kourovka 1.28)

**Summary.** Kourovka Notebook Problem 1.28 (M. I. Kargapolov, 1965), still in the unsolved list, reads: "Describe the universal theory of a free nilpotent group." We prove the following for every class `c ≥ 2` and rank `q ≥ 2`. The existential theory of the free nilpotent group `N(c,q)`, in the language of groups without constants, is many-one equivalent to Hilbert's Tenth Problem over ℚ. Equivalently, its universal theory is many-one equivalent to the complement of `H10(ℚ)`. The proof is unconditional. Hardness already holds for systems of equations with a single inequation, which is the least possible.

Bhargava–Burungale (arXiv 2611.16130) proved that ℤ is Diophantine in ℚ, so `H10(ℚ)` is undecidable. With that result, the universal theory of every noncyclic free nilpotent group is Π⁰₁-complete and has no decidable (indeed no c.e.) axiomatisation. In particular, `EIPnc` (equations and inequations without constants) is undecidable in the Heisenberg group `H(ℤ)`. Duchin, Liang and Shapiro had left this open.

## Main theorems

**Theorem 1 (equivalence, unconditional).** For all `c ≥ 2` and `q ≥ 2`, `Th_∃(N(c,q)) ≡_m H10(ℚ)`. The reduction from `H10(ℚ)` outputs constant-free systems of equations together with exactly one inequation, `[A,B,…,B] ≠ 1`.

**Theorem 2 (with Bhargava–Burungale).** `Th_∀(N(c,q))` is Π⁰₁-complete for every `c ≥ 2` and `q ≥ 2`. Hence it is undecidable and not c.e. axiomatisable. `EIPnc` is undecidable in `H(ℤ)` and in every free 2-step nilpotent group.

**Corollary 3 (with Chapuis's theorem as input).** The universal theory of every noncyclic free solvable group of derived length `≥ 3` is undecidable. The free metabelian case is decidable (Chapuis 1993/1997), so the line between decidable and undecidable falls exactly at derived length 3.

## Ideas of the proof

- **Lower bound.** Encode a rational `s` by a pair `(X, Y)` with `X̄ = s ā` and `Ȳ = s b̄` in the abelianisation. Parallelism to `ā` is expressed by `[X,A] ∈ γ_3`. In free nilpotent groups, `γ_2` and `γ_3` are positively existentially definable without constants, as bounded products of commutators. Products are read off from the central probe `κ(U,V) = [U,V,B,…,B]`. It is biadditive on the abelianisation, and it is nonzero on independent directions, because `ad(b)^{c−1}(a)` is nonzero in a free Lie algebra.
- **Upper bound.** The Malcev completion of `N(c,q)` is graded, so it has dilation automorphisms `δ_D`. Every finite subset of the completion is moved into `N(c,q)` by some `δ_D`. Hence `N(c,q)` and its completion `G_ℚ` have the same constant-free existential theory. That theory is a Diophantine problem over ℚ via BCH coordinates.

## Relation to the literature

- **Kourovka 1.28** (Kargapolov; main list of unsolved problems in the current arXiv edition 1401.0300): "Describe the universal theory of a free nilpotent group." Theorem 2 shows that no effective description exists.
- **Roman'kov**, *Universal theory of nilpotent groups*, Mat. Zametki 25 (1979). He reduced `H10(ℚ)` to the universal theory of free 2-step nilpotent groups. Duchin–Liang–Shapiro (arXiv 1401.2471, footnote 1) note that "we only see EIPnc ⇒ H10/ℚ in the proof". Theorem 1 supplies both directions, for every class.
- **Chapuis** (J. Symbolic Logic 62 (1997), §1) recalls that a positive answer to Kargapolov's problem would make the universal theory of ℚ decidable. That is the direction that Theorem 2 now turns into a negative answer.
- **Bhargava–Burungale** (arXiv 2611.16130): ℤ is Diophantine in ℚ. This is the only number-theoretic input, and Theorem 1 does not use it.

## Results

| Statement | Status |
|---|---|
| `Th_∃(N(c,q)) ≡_m H10(ℚ)` for all `c, q ≥ 2` (Thm 1) | PROVED (unconditional) |
| One inequation suffices; zero inequations is trivial | PROVED |
| `Th_∀(N(c,q))` Π⁰₁-complete, not c.e. axiomatisable (Thm 2) | PROVED, using Bhargava–Burungale (2611.16130) |
| `EIPnc` undecidable in `H(ℤ)` | PROVED, using Bhargava–Burungale |
| Free solvable, derived length `≥ 3`: universal theory undecidable (Cor 3) | PROVED, using Bhargava–Burungale and Chapuis 1998 (input, not re-proved) |

Status: written proof, not independently audited.

## Open questions

1. **Bounded number of variables.** Using an explicit bound on the number of unknowns for `H10(ℚ)`, what is the least number of group variables for which the constant-free existential theory of `H(ℤ)` is undecidable?
2. **Other nilpotent groups.** For which f.g. torsion-free nilpotent groups `G` is `Th_∃(G)` (constant-free) equivalent to `H10(K)` for a number field `K`? For example, `UT_3(O_K)` gives `H10(K)` from below. The upper bound needs a substitute for dilations when `G` is not Carnot-gradable.
3. **Kourovka 1.27.** The universal theory of free groups is decidable (Makanin). An explicit description is still open, and nothing here bears on it.
4. **Kourovka 20.104(b).** By a Feferman–Vaught-type splitting of inequations, constant-free existential theories of `G_1` and `G_2` decide that of `G_1 × G_2`. Is the converse false for some f.g. `G_1, G_2`?

## Credits

M. I. Kargapolov (Kourovka 1.28); V. A. Roman'kov; M. Duchin, H. Liang, M. Shapiro; O. Chapuis; M. Bhargava, A. Burungale (arXiv 2611.16130); A. I. Malcev; W. Magnus, E. Witt; M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich.
