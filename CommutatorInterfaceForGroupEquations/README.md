# The commutator interface for equations in groups

Status: informal, not independently audited. Theorems 1.2, 2.1, 3.1 (case 1, and case 2 for Heisenberg-type groups) are proved in full in `Proof.md`; Theorem 1.3 is proved modulo the general bilinear compiler (Manin 7.2 proof plus Koymans–Pagano); Conjecture 4.1 and Question 4.2 are open.

## Idea

In a group of nilpotency class two the commutator map β(x̄, ȳ) = [x, y] is a ℤ-bilinear map G/Z(G) × G/Z(G) → [G, G], and a system of commutator equations ∏[x_i, y_j]^{a_ij} = c with central right sides is *exactly* a system of linear equations in values of β (Lemma 1.1). So the Diophantine problem of G has a pinned bilinear interface in the sense of FixedObjectUniversalityForDecisionProblems (sha 4d86d3f), and the general theorems of that package transfer to groups: fixed-system universality on the bilinear side, semilinear answer sets on the affine (virtually abelian) side.

## Main results

**Theorem 1.2 (Heisenberg group).** In H_3(ℤ) = ⟨a, b, z | [a, b] = z central⟩ there is one fixed finite system of coefficient-free commutator equations, all right sides fixed powers of z except two right sides z^e and z^n, which is solvable iff n ∈ W_e. For this one system, "the set of n with a solution is finite" is Σ⁰₂-complete in e, "cofinite" Σ⁰₃-complete, "decidable" Σ⁰₃-complete.

**Theorem 1.3.** The same holds in every finitely generated class-two group with infinite commutator subgroup (modulo the general compiler).

**Theorem 2.1 (affine ceiling in groups).** In a finitely generated virtually abelian group, for every fixed system with constants g_1^e, g_2^n the set of parameters (e, n) with a solution is semilinear and computable.

**Theorem 3.1 (dichotomy, class ≤ 2).** A finitely generated group of class ≤ 2 either has finite commutator subgroup, is virtually abelian, and all fixed-system answer sets are semilinear; or has infinite commutator subgroup and one fixed system has the c.e. sets as its answer sets.

**Single equations versus systems (4.2).** By Duchin–Liang–Shapiro, single equations in H_3(ℤ) are decidable. So in H_3(ℤ) one fixed *system* is universal while no fixed *equation* is.

## Corollary table

| Prior result | Relation |
|---|---|
| Duchin–Liang–Shapiro, arXiv 1401.2471 (systems undecidable in non-abelian free nilpotent groups, e.g. H_3(ℤ); single equations decidable for rank-one commutator) | Theorem 1.2 sharpens the systems result for H_3(ℤ) to one fixed system with two exponent parameters, with a self-contained proof from the unimodular core; 4.2 shows the single-equation result is the exact boundary |
| Garreta–Miasnikov–Ovchinnikov, *Diophantine problems in solvable groups*, Bull. Math. Sci. 10 (2020) (e-interpretation of rings of integers in non-virtually-abelian nilpotent groups; conditional on ℤ Diophantine in O) | Unconditional by Koymans–Pagano; fixed-system form proved in class two (1.3), conjectured in general (4.1) |
| Classical: DP decidable in virtually abelian groups | Theorem 2.1 gives the shape (semilinear answer sets) |
| Manin 7.2 (every nonzero integral bilinear map has undecidable systems; repository BilinearDiophantineUndecidability, sha 6ef5a65) | Lemma 1.1: commutator systems in class two *are* Manin systems for β |
| Romankov (free metabelian, single equations undecidable); arXiv 2502.09442 (iterated wreath products); BS(1, k) open | Section 4.3: metabelian commutators give a sesquilinear interface over ℤ[G^{ab}]; Question 4.2 |

**New corollaries.** (i) One fixed system over H_3(ℤ) whose exponent-parameter answer sets are all c.e. sets, with index-set complexities. (ii) In class ≤ 2 the alternative "semilinear vs all c.e. sets" for fixed-system answer sets. (iii) The criterion: for class two, universality ⇔ the commutator pairing is nonzero over ℚ.

## Open questions

1. Conjecture 4.1: fixed-system universality for every finitely generated non-virtually-abelian nilpotent group.
2. Question 4.2: is DP undecidable for every finitely generated non-virtually-abelian metabelian group? Equivalently for our purposes: are sesquilinear interfaces over a Laurent polynomial ring with infinite image universal?
3. Polycyclic groups that are not virtually nilpotent (e.g. lattices in Sol): which interface do they carry?

## Credits

Duchin, Liang, Shapiro; Garreta, Miasnikov, Ovchinnikov; Romankov; Koymans–Pagano (arXiv 2412.01768); Manin (arXiv 2007.10632); DPRM.
