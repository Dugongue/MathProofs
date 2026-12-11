# The Clifford decomposition is exactly the BLP / AIP split

Our Clifford law (CliffordLawForLinearMonoidEquations, e9857e1) says that linear equations over a finitely generated commutative monoid are in P when the monoid is a union of groups, that is a semilattice of abelian groups, and NP-complete when it has a weight-one element. This package translates the law into the algebraic theory of CSP relaxations and proves that the structure theorem is the algorithm. For a finite monoid M, the semilattice part corresponds exactly to the basic LP relaxation (BLP), the group part exactly to the affine integer relaxation (AIP), and their gluing exactly to BLP+AIP. The proofs use one observation: every polymorphism of Eqn(M) is a sum Σ φ_i(x_i) of endomorphisms with Σ φ_i = id, so every minion identity becomes an equation in the endomorphism semiring of M. Two new statements follow. The arity spectrum of symmetric polymorphisms is {n : gcd(n, |G_α|) = 1 for every subgroup G_α}. And the Brakensiek–Guruswami–Wrochna–Živný block hierarchy collapses at level L = 2 (one 5-ary polymorphism).

**Prior art, credited.** The headline equivalence "M commutative Clifford ⇔ BLP+AIP solves Eqn(M) ⇔ Taylor" is due to Larrauri and Živný (ICALP 2024, arXiv 2402.08434, Thm 11 and Cor 2). It extends the Klíma–Tesson–Thérien dichotomy (2007). It is **not** claimed here. What is new is the split into BLP and AIP, the bounded-width and few-subpowers clauses, the arity spectrum, the level-2 collapse and the explicit witnesses.

## The equivalence and the translation F

F: M ↦ Eqn(M), the structure on M with the graph of the operation and all constants. CSP(Eqn(M)) is LIN(M) of the Clifford law up to polynomial reductions in both directions.

| Monoid side (P) | ⇔ | CSP side (Q) |
|---|---|---|
| M a semilattice (Clifford, all G_α trivial) | Thm B | BLP solves ⇔ bounded width ⇔ width 1 |
| M an abelian group (Clifford, Y trivial) | Thm C | AIP solves ⇔ Maltsev ⇔ few subpowers |
| M commutative Clifford (semilattice of groups) | Thm D (LŽ) | BLP+AIP solves ⇔ one (3,2)-block-symmetric polymorphism |
| x ↦ n·x bijective on commutative M | Thm A | symmetric ⇔ cyclic ⇔ WNU polymorphism of arity n |
| M commutative Clifford, all |G_α| odd | Cor A2 | a binary commutative idempotent polymorphism |

The translation does real work. The CSP side is a set of identities on a minion, and the monoid side is a structure theorem. They meet only through Lemma 1, which says that polymorphisms are sums of endomorphisms, and through the regularity argument of Theorem D, which substitutes the identity (L+1)φ + Lψ = id into itself.

## Instance table (both sides known independently)

| # | M | Known monoid / complexity fact | Known algorithmic fact | Agree |
|---|---|---|---|---|
| 1 | (Z_p, +) | abelian group; linear equations mod p in P | AIP (Gaussian elimination) solves; no bounded width (Feder–Vardi) | yes: Thm C, not Thm B |
| 2 | ({0,1}, ∨) | semilattice; Horn-SAT in P | width 1 (unit propagation); not affine | yes: Thm B, not Thm C |
| 3 | T = {0,1,∞} | weight-one element; Eqn(T) = 1-in-3-SAT, NP-complete (Schaefer) | no relaxation solves 1-in-3-SAT | yes: fails Thm D at L = 2, while L = 1 holds |
| 4 | G ∪ {e}, G abelian, e a fresh identity | Clifford, not a group | BLP+AIP solves, AIP does not (Larrauri–Živný, Lemma 3) | yes: Thm D and Thm C |
| 5 | finite commutative monoids (Klíma–Tesson–Thérien 2007) | P iff union of groups | Taylor iff union of groups | yes: Cor A1 |
| 6 | Z_3 ∪ {∞} (group with an absorbing zero) | Clifford | P via arc consistency then linear algebra (Clifford law, Thm 1) | yes: BLP+AIP; spectrum {n : 3 ∤ n} |

## New predicted case (proved, Proposition E)

**Multiplicative equations modulo 15.** (Z/15, ·) is Clifford, with subgroups of orders 8, 2, 4 and 1. The equivalence predicts the following, and Proposition E proves each item.
- Eqn(Z/15, ·) has a symmetric polymorphism of arity n iff n is odd. An explicit ternary one is f(x, y, z) = (xyz)³ mod 15.
- It has no binary commutative idempotent polymorphism. So BLP fails and the problem is not of bounded width.
- It has no Maltsev polymorphism. So AIP fails and the polymorphism algebra does not have few subpowers.
- BLP+AIP solves it. An explicit 5-ary witness is x_1x_2x_3(x_4x_5)³ mod 15.

More generally, for squarefree n = p_1⋯p_r the symmetric arity spectrum of (Z/n, ·) is {m : gcd(m, p_i − 1) = 1 for all i}.

## Results

| Statement | Status |
|---|---|
| Lemma 1: polymorphisms of Eqn(M), M commutative, are Σ φ_i(x_i) with φ_i ∈ End(M), Σ φ_i = id | PROVED (equivalent to Larrauri–Živný Lemma 4) |
| Thm A: arity spectrum, symmetric ⇔ cyclic ⇔ WNU of arity n ⇔ n· bijective ⇔ Clifford with gcd(n, \|G_α\|) = 1 | PROVED |
| Cor A1: Taylor ⇔ commutative Clifford | KILLED as new (Larrauri–Živný Thm 11; KTT); reproved in two lines |
| Cor A2: binary commutative idempotent polymorphism ⇔ Clifford with odd subgroups | PROVED |
| Thm B: BLP ⇔ bounded width ⇔ width 1 ⇔ semilattice | PROVED |
| Thm C: AIP ⇔ Maltsev ⇔ few subpowers ⇔ abelian group | PROVED (Maltsev ⇔ group overlaps TermConditionsVersusPolymorphismConditions, 8e4dd73) |
| Thm D: BLP+AIP ⇔ commutative Clifford | KILLED as new (Larrauri–Živný Cor 2) |
| Thm D: level-2 collapse, one (3,2)-block-symmetric polymorphism suffices; level 1 always holds | PROVED (commutative M) |
| Prop E: (Z/15, ·), with explicit witnesses | PROVED |
| "Clifford law ⇔ bounded width" (the question asked) | KILLED: false; bounded width is exactly the semilattice case |

Status: written proof, not independently audited.

**Score: 4/10.** The exact partition of the Clifford class among the three standard relaxations is new, but the headline equivalence is prior art. **Bizarreness: 2/5.** Semigroup structure theory and LP/IP relaxation hierarchies are neighbours through CSP.

## Open questions

1. Does the level-2 collapse (one (3,2)-block-symmetric polymorphism ⇒ BLP+AIP) hold for non-commutative finite monoids without invoking the Larrauri–Živný classification?
2. Is there an analogue for finitely generated infinite monoids? The Clifford law's P algorithm (arc consistency on Y, then integer linear algebra on the G_α) is BLP+AIP-shaped, but the minion characterisations need finite templates.
3. Promise version: for PEqn(M_1, M_2, φ), does the arity spectrum of symmetric polymorphisms equal {n : n· is bijective on the image of some Abelian ψ}? This would refine Larrauri–Živný Thm 3 from BLP+AIP to BLP.
4. The weight-one dichotomy conjecture of the Clifford law, restricted to finite commutative monoids: does every non-Clifford finite commutative monoid have a homomorphism onto T = {0,1,∞} with a value 1? Theorem D gives a minion witness of hardness (failure at L = 2) but not a T-weight.

## Credits

Larrauri and Živný (promise equations over monoids and groups; BLP+AIP ⇔ commutative union of groups). Klíma, Tesson and Thérien (finite monoid dichotomy). Kun, O'Donnell, Tamaki, Yoshida and Zhou; Barto, Bulín, Krokhin and Opršal (BLP and AIP characterisations). Brakensiek, Guruswami, Wrochna and Živný (BLP+AIP). Maróti and McKenzie; Barto and Kozik (bounded width, cyclic terms). Berman, Idziak, Marković, McKenzie, Valeriote and Willard (few subpowers). The Clifford law: CliffordLawForLinearMonoidEquations (e9857e1).
