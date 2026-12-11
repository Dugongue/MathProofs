# Bounded-degree Hecke orbits and special closures in modular products

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 33 (Serre uniformity, `LargeImageAbove`) and 23 (uniform Mordell count, `Count`), through the package UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree. Statement 1 (ERH) is used only to make the CM list effective. Corollary 4 also uses 29 (Zilber–Pink, through an earlier package). Derivations proved. The sharpness examples are unconditional.

## Question

Zilber–Pink controls the *atypical* intersections of a subvariety V ⊂ Y(1)^n with special subvarieties, in any degree. The earlier package UniformAndreOortCountsInModularProductsAndSchottkyLocus counted these with the announced bound ack(22, ·).

*Typical* intersections are a different matter. A curve meets the codimension-one special divisors (one isogeny relation, or one CM coordinate) in infinitely many points, and no Zilber–Pink statement makes them finite. What survives if the degree of the point is bounded?

## Notation

Y(1)^n = A^n with coordinates j_1, …, j_n.
- T_N^{ab} is the divisor Φ_N(j_a, j_b) = 0, where Φ_N is the modular polynomial: Y(1)-points a and b related by a cyclic N-isogeny.
- CM(d) is the finite set of CM j-invariants of degree ≤ d.
- N_0(d) and I(d) = Σ_{N∣N_0(d)} ψ(N) are as in UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree.
- ⟨x⟩ is the special closure of a point x: the smallest special subvariety containing it.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Uniform bounded-degree Hecke orbits.** Let j_0 be non-CM. If j is isogenous to j_0 and [Q(j_0, j):Q] ≤ d, then the minimal isogeny E_{j_0} → E_j is cyclic of degree dividing N_0(d). Hence #{j : j ∼ j_0, [Q(j_0, j):Q] ≤ d} ≤ I(d), uniformly in j_0. In particular, if [Q(j_0):Q] = d_0, at most I(d·d_0) points of degree ≤ d lie in the Hecke orbit of j_0 | PROVED given 33 + 23 |
| Thm 2 | **Finite list of special closures.** For every n, d there is an explicit finite set S(n, d) of special subvarieties of Y(1)^n with ⟨x⟩ ∈ S(n, d) for every x of degree ≤ d. A member is a component of a locus {j_c = γ_c (c ∈ I); Φ_{N_{ab}}(j_a, j_b) = 0 (a ∼ b)}, with γ_c ∈ CM(d) and N_{ab} ∣ N_0(d). The list is computable given statement 1 | PROVED given 33 + 23 (+1 for computability) |
| Thm 3 | **Typical intersections in bounded degree.** Let V ⊂ Y(1)^n be an irreducible curve over Q̄ contained in no proper special subvariety, and let δ_i be the degree of the coordinate j_i on V. Then the points x ∈ V of degree ≤ d lying on some proper special subvariety number at most (n − 1)(Σ_i δ_i)·I(d) + (Σ_i δ_i)·#CM(d) | PROVED given 33 + 23 |
| Prop 3′ | Sharpness: V = {j_2 = 1} ⊂ Y(1)² is not special, but contains infinitely many points (j, 1) with j isogenous to 1, necessarily of unbounded degree. So the degree bound in Thm 3 cannot be removed, and no Zilber–Pink statement can replace it | PROVED, unconditional |
| Cor 4 | **Complete picture for Hodge-generic curves in Y(1)^n (n ≥ 3).** The points of V on proper special subvarieties split as: (a) atypical points (on a special S with dim S ≤ n − 2), at most ack(22, 6(e+1) + max(3n, n!) + 1) in all degrees; (b) points of degree ≤ d on a special divisor, at most the bound of Thm 3; (c) points of degree > d on a special divisor and on no smaller special subvariety, infinite in general. Only (c) is out of reach, and it is unbounded for a reason independent of all conjectures | PROVED given 29 (part a) + 33 + 23 (part b) |

## Why the statements are needed jointly

Thms 1–3 rest on the uniform isogeny theorem. There, statement 33 bounds the prime factors of isogeny degrees and statement 23 bounds their exponents. Neither alone gives a finite list of possible N_{ab}, hence neither gives a finite S(n, d).

In Cor 4, part (a) is Zilber–Pink and does not see bounded degree. Part (b) needs 33 + 23 and does not see atypicality. Neither half implies the other: part (b) concerns typical intersections, which Zilber–Pink never makes finite (Prop 3′), and part (a) concerns points of unbounded degree.

Statement 1 enters only to make CM(d) effective. Littlewood's bound h(D) ≫ √|D|/log log |D| under GRH for quadratic characters follows from ERH for ζ_{Q(√D)} = ζ·L(·, χ_D).

## Prior art

- Edixhoven, and Pila (André–Oort for C^n): the description of special subvarieties of Y(1)^n (cited by name, not opened).
- Habegger–Pila: unlikely intersections on curves in Y(1)^n.
- Masser–Wüstholz: for a *fixed* j_0, the bounded-degree part of its Hecke orbit is finite (isogeny estimate plus Northcott). Thm 1 makes it uniform in j_0.
- Earlier packages: UniformAndreOortCountsInModularProductsAndSchottkyLocus (atypical counts) and IsogenyOrbitPredicatesOnTheComplexFieldDecidableUnderAnnouncedZilberPink.

## Open questions

1. Uniformity in degree for typical intersections of *surfaces* V ⊂ Y(1)^n: Thm 3 needs dim V = 1 for Bezout finiteness. For a surface, V ∩ T_N is a curve, and its points of degree ≤ d are a Mordell-type question on Hecke curves.
2. Is the dependence of S(n, d) on d through N_0(d) (class E^11) necessary? The unconditional lower bound is linear in d.

## Credits

L. Alpöge and coauthor, announced statements (December 2026, statement files only). B. Edixhoven; J. Pila; P. Habegger; D. Masser, G. Wüstholz; J. E. Littlewood; H. Heilbronn, C. L. Siegel (class numbers). Packages of this collection: UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree, UniformAndreOortCountsInModularProductsAndSchottkyLocus, IsogenyOrbitPredicatesOnTheComplexFieldDecidableUnderAnnouncedZilberPink.

Proofs: [Proof.md](Proof.md).
