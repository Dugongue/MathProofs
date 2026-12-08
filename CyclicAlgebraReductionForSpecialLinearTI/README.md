# Cyclic algebras and special-linear isomorphism of field multiplication tensors

Status: informal, for review. Written proof, not independently audited. Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9 (whether special-linear tensor isomorphism TI_SL reduces to ordinary tensor isomorphism TI, arXiv 2306.03135) remains open.

Over a number field K, the determinant condition for multiplication tensors of a field L ⊋ K is a norm-equation condition. Earlier same-field reductions over number fields covered central simple and split-centre semisimple algebras. This package treats commutative field multiplication tensors, where the centre is a nontrivial extension. It routes the norm condition through cyclic algebras.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Let L/K be Galois with every Sylow subgroup cyclic (all cyclic extensions, all squarefree-degree Galois extensions, dihedral of degree 2·odd, …). On tensors isotopic to the multiplication of L, special-linear isomorphism with any prescribed determinant triple reduces to ordinary tensor isomorphism over K by a deterministic polynomial-time many-one reduction with one query. The query compares a direct sum of cyclic algebras over the Sylow fixed fields with the corresponding matrix algebras. Membership in the class is decidable in deterministic polynomial time. | PROVED, unconditional |
| 2 | Deciding whether a rational number is a sum of two squares many-one reduces to TI_SL over Q on the single ordinary class of the multiplication tensor of Q(i). So no direct decision of this class avoiding integer factoring is known, yet by 1 it reduces to TI. | PROVED, unconditional |
| 3 | Ingredients: unital recovery from raw isotopes; Sylow localization of norm groups via restriction–corestriction; Albert's isotopy theorem for unital associative algebras (short proof included); forgetting the centre of a central simple algebra | PROVED (classical ingredients, proofs included) |
| 4 | For biquadratic L (Tate's example 25 ∈ Q^×, L = Q(√13, √17)), splitting of cyclic algebras attached to subextensions cannot detect the norm condition. Bounded-order non-cyclic Sylow subgroups, biquadratic included, are still handled by the standard bounded-arity volume marker on the Sylow fixed field, giving a conjunctive TI-Turing reduction. The open case is non-cyclic Sylow subgroups of unbounded order, e.g. multiquadratic fields of growing degree. | Reduction for bounded Sylow order: PROVED modulo the compiler's arity scope. Splitting tests stay blind in the unbounded case, but the case itself is now SETTLED by a different query (see update below) |
| 5 | None of the announced statements of L. Alpöge and coauthor (ERH, effective subspace, four-term S-unit equation, Skolem, Zilber–Pink, abc, class-group torsion counts) is needed or helps here. The condition is a multiplicative norm-group condition. ERH only shortens certificates and does not remove factoring from a direct decision. | Negative result, reasons given |

## Known versus new

Cyclic algebra splitting ⇔ norm (Hasse), restriction–corestriction, Albert's isotopy theorem and Wedderburn uniqueness are classical. That quaternion splitting over Q encodes sums of two squares is classical. New: the reduction TI_SL ≤ TI on this commutative number-field class, which handles the nontrivial-centre case left open by the earlier central simple and split-centre reductions; the observation that this class is factoring-hard for direct decision while TI absorbs it; and the exact boundary at non-cyclic Sylow subgroups. The reduction depends on the computed ordinary transporter, so it is not GL-natural in the second tensor and is not blocked by the naturality barrier.

## Weakest step

The use of Wedderburn uniqueness and the forgetting-the-centre lemma to turn one TI query on a direct sum into the conjunction of all splitting conditions. The summands for different primes have different K-dimensions m_p·n, which makes the matching forced. This is checked in the proof but not independently audited.

## Update (second check and follow-up)

- The weakest step was re-checked independently and holds. Each summand for a prime p is a simple K-algebra (central simple over F_p) of K-dimension m_p·n. Here m_p ≥ 2 is a power of p, so summands for distinct primes have distinct dimensions and cannot be matched. Within one prime, Wedderburn's multiset matching makes each cyclic algebra K-isomorphic to M_{m_p}(F_p). By the forgetting-the-centre lemma it is then split over F_p, because every Galois twist of a split algebra is split. Albert's lemma applies because both query algebras are unital and associative.
- The open case of row 4 is settled in NormChainReductionForSpecialLinearTI. For every Galois L/K, with any group (multiquadratic of growing degree included), and for étale algebras whose factors have Galois closures of polynomial degree, TI_SL ≤ TI holds by one many-one query. That query is a chain of bilinear maps (z, v) ↦ z·g_j(v). It forces the norm of an existentially quantified unit to equal c. Row 4's negative statement still stands: splitting tests of algebras over subextensions remain blind there.

## Open questions

- (Settled in the follow-up package NormChainReductionForSpecialLinearTI: every Galois group, and étale algebras whose factors have Galois closures of polynomial degree, by one many-one query. A norm chain of bilinear maps evaluates the norm of an existentially quantified element; no cyclic algebras are needed.)
- The unrestricted Open Question 1.9.

## Credits

Chen, Grochow, Qiao, Tang, Zhang (Open Question 1.9). A. A. Albert (isotopy, 1942). H. Hasse and the theory of cyclic algebras (R. S. Pierce, *Associative Algebras*). J. Tate (biquadratic norm example, in Cassels–Fröhlich). A. K. Lenstra (1983) and S. Landau (1985), factoring over number fields. Announced statements referred to in row 5: L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz; full proofs not yet public.

[Proofs](Proof.md)
