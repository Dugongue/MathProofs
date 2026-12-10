# No generic decidability law

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

**Revision (prior art settled).** The 2016 paper of Rybalov (open access) was read: its instances are existential sentences ordered by size, not one-parameter families. The 2025 paper (Algebra and Logic) is accessible to us only through its abstract, which already states that some parametric Diophantine problems over Z are generically undecidable and others generically decidable. The existence of generically undecidable one-parameter families over Z is therefore credited to Rybalov; the claims of this package are narrowed to the strong form (lower halting density 0), the coarse form, and the transfer to other rings and to Q-BLIN. The "New" row below is unchanged in substance but now says exactly this.

## The question

Arithmetic statistics proves statements of the form "almost all equations in a family are locally insoluble" or "satisfy the Hasse principle", and average-case results on bilinear systems show that natural coefficient distributions are generically decidable. One might hope for a law: *for every structure whose existential theory is undecidable, generic existential instances are nevertheless decidable (on a density-one set), with a geometrically described exceptional set.* This package shows that no such law holds at the level of structures. Generic decidability is a property of the instance distribution.

## Notions

A family of instances indexed by a ∈ ℕ (density: the proportion of a ≤ X as X → ∞). A set S ⊆ ℕ is
- **generically decidable** if a partial algorithm, never wrong when it halts, halts on a set of lower density 1;
- **coarsely decidable** if a total algorithm is correct on a set of density 1.

## Results

| # | Statement | Status |
|---|---|---|
| G1 | **Absolutely undecidable c.e. sets.** There is a c.e. set S ⊆ ℕ such that every partial algorithm that is never wrong halts on a set of lower density 0, and every total algorithm errs on a set of upper density ≥ 1/2 | PROVED (block construction; the generic part is in the spirit of Rybalov's generic amplification) |
| G2 | **Transfer.** Let M be a structure with a positive-existential interpretation of (ℕ; +, ×) with parameters, together with a computable naming a ↦ ι(a) of the interpreted numbers. Then there is one existential formula φ(y) such that the one-parameter family of instances "M ⊨ φ(ι(a))" has solution set S: neither generically nor coarsely decidable in the strong sense of G1 | PROVED |
| G3 | **Instances.** G2 applies to Z (DPRM), Q (Bhargava–Burungale: Z Diophantine in Q, 2611.16130), every ring of integers O_K (Koymans–Pagano, 2412.01768), and to Q-BLIN through the Manin 7.2 reduction: each has a one-parameter Diophantine (resp. bilinear-system) family whose solvability is generically undecidable with lower halting density 0 | PROVED (given the cited theorems) |
| G4 | **Distribution dependence.** The same structures carry natural distributions that are generically decidable: Q-BLIN with wide fixed shapes and random coefficients satisfies an integral Hasse principle generically (99cdf2c, 6c7b0db, 041e79e), and Pell equations, conics and definite quadrics are decidable almost always (6477d84, 5dac7cd). So "generically decidable" is not an invariant of the structure, and any generic law must name the distribution | PROVED modulo those earlier packages (informal, unaudited) |

## Why this matters outside logic

For arithmetic statisticians the message is that "almost all" theorems are distribution-specific in an essential way: there are explicit one-parameter Diophantine families over Z, Q or any O_K for which no algorithm decides solvability even on a set of positive density of parameters. For cryptography (where Romankov and Rybalov studied parametric Diophantine problems because encryption maps are Diophantine) it gives families that are hard on almost all parameters for every algorithm, not just in the worst case, though without any complexity bound.

## Corollary table

| Prior result | Relation |
|---|---|
| A. N. Rybalov, Generic undecidability of the existential theory of the ring of integers, Sib. Electron. Math. Rep. 13 (2016) 882–887 | Different instance space: existential sentences of (Z; +, −, ×, 0, 1) in a normal form, density by sentence size; no generic algorithm decides them on any recursive generic set. Not a special case of G1–G2 and not implied by them |
| A. N. Rybalov, On generic complexity of Diophantine problem in parametric form, Algebra and Logic 64 (2025) 47–54 (answering a question of V. A. Romankov) | **Prior art for the existence statement**: by its abstract, some polynomials p(a, x) give parametric problems that are generically undecidable, others classically undecidable but generically decidable. So the existence of generically undecidable one-parameter families over Z is Rybalov's; the second half is the distribution dependence of G4. What G1–G3 add: lower halting density 0 (not just "no density-one halting set"), the coarse version (every total algorithm errs on upper density ≥ 1/2), and the transfer to Q, every O_K and Q-BLIN. We could read only the abstract of this paper, so we do not know whether its proof already gives the lower-density-0 form |
| A. N. Rybalov, Prikl. Diskr. Mat. 37 (2017) 100–106 (Skolem form) and 44 (2019) 107–112 (polynomial trees) | Strongly generic undecidability for other codings of Diophantine instances (abstracts only consulted); same phenomenon, different distributions |
| Hamkins–Miasnikov (halting problem decidable on a set of asymptotic probability one, model dependent) | G1 shows the opposite behaviour is available for suitably coded c.e. sets; together they show genericity depends on coding |
| DPRM; Bhargava–Burungale 2611.16130; Koymans–Pagano 2412.01768; Manin 7.2 (Q-BLIN) | G3 instances |
| **New** | one-parameter families over Q, every O_K and inside Q-BLIN on which every never-wrong partial algorithm halts with lower density 0 and every total algorithm errs with upper density ≥ 1/2 (over Z, generic undecidability of some parametric family is due to Rybalov 2025) |

## Open questions

1. **Natural families.** Is there a generically undecidable family of the arithmetic-statistics kind, i.e. indexed by all coefficients of a fixed shape ordered by height (for instance cubic surfaces, or genus-one curves ax³ + by³ + cz³ = 0), rather than by an artificially coded parameter? Under standard conjectures (finiteness of Sha, Colliot-Thélène's conjecture) such families are expected to be decidable.
2. **Geometric exceptional sets.** For which distributions on polynomials of degree d in n variables is the generic decision procedure "local solvability" correct on density one? (Expected when n is large compared to d by the circle method.)

## Credits

A. Rybalov (generic amplification; generic undecidability of Diophantine problems); V. Romankov (parametric Diophantine problems in cryptography); J. D. Hamkins and A. Miasnikov (generic decidability of the halting problem); M. Bhargava and A. Burungale; P. Koymans and C. Pagano; Y. Matiyasevich, J. Robinson, M. Davis and H. Putnam.
