# Proofs

A **binomial system** over a commutative ring R in unknowns x = (x_1, …, x_n) is a finite set of equations a·x^α = b·x^β with a, b ∈ R and α, β ∈ N^n. Equations a·x^α = 0 (b = 0) and monomial = constant (β = 0) are included. These are exactly the R-points of affine monoid schemes base-changed to R, cut out by binomial ideals. Equivalently, they are the existential equations of the multiplicative monoid (R, ·) with constants, that is, H10 of the F_1-algebra underlying R.

## 1. The support semilattice

Let R be a field or Z, both domains. For a candidate solution, let Z ⊆ [n] be its zero set and write z_i for "i ∈ Z". In a domain, x^α = 0 iff some i ∈ supp α has z_i. The equation a·x^α = b·x^β imposes the following support conditions:
- a, b ≠ 0: (∨_{i∈α} z_i) ↔ (∨_{i∈β} z_i);
- a ≠ 0 = b: ∨_{i∈α} z_i, and symmetrically for b ≠ 0 = a;
- a = b = 0: nothing.

Call Z **admissible** if it satisfies all of these.

**Lemma 1.1.** The admissible sets are closed under union, so if any exists there is a largest one, Z_max. It is computable in polynomial time.

*Proof.* "Some variable of α is zero" is monotone and commutes with union: if Z₁ and Z₂ satisfy the biconditional, then for Z₁ ∪ Z₂ both sides are the disjunction of the two old sides. Positive clauses are preserved under union. In clausal form every condition is a clause with at most one negative literal, ¬z_j ∨ ∨_{i∈β} z_i, which is dual-Horn. Satisfiable dual-Horn formulas have a greatest model, found by unit propagation on the complements. ∎

The admissible sets form a join-subsemilattice of the Boolean lattice 2^{[n]}. These are exactly the points of the system over the Boolean F_1-algebra {0, 1}, the two-element semilattice with zero. So the support semilattice is the set of F_1-points.

For admissible Z, every equation is either *dead* (both sides vanish) or *live*: a, b ≠ 0 and α, β avoid Z. In the live case it is a torus equation in the variables outside Z, which take values in R \ {0}.

**Lemma 1.2.** The system is solvable iff Z_max exists and the live system T(Z_max) has a solution with all variables outside Z_max nonzero.

*Proof.* If x solves the system, its zero set Z is admissible and x restricted to [n] \ Z solves T(Z). Since Z ⊆ Z_max, every equation live at Z_max is live at Z, and it involves only variables outside Z_max. So the restriction of x solves T(Z_max). Conversely, a solution of T(Z_max), extended by zeros on Z_max, solves every live equation, and dead equations hold. ∎

One Boolean point, the top of the support semilattice, controls solvability. This is a monoid-scheme local–global principle: K-solvability is equivalent to the torus-liftability of the maximal F_1-point.

## 2. Fields

R = K is a field, so R \ {0} = K^× is a group. Each live equation reads x^{α−β} = b/a with α − β ∈ Z^n. Collect them as x^{M} = c, with M ∈ Z^{s×n} and c ∈ (K^×)^s. Take the Smith normal form M = P D Q with P, Q unimodular and D = diag(d_1, …, d_ρ, 0, …). The substitution y = x^{Q}, meaning y_j = Π_i x_i^{Q_{ji}}, is an automorphism of the torus (K^×)^n. Left multiplication by P⁻¹ is an invertible recombination of the equations. The system becomes

y_j^{d_j} = c′_j (j ≤ ρ),  1 = c′_j (j > ρ),  with c′ = c^{P^{-1}} (power products of the given constants).

It is solvable iff each c′_j with j ≤ ρ is a d_j-th power and each c′_j with j > ρ equals 1. Smith normal form takes polynomial time (Kannan–Bachem). There are at most n + s queries.

*Q in NP ∩ coNP.* Take as certificate the prime factorisations of all constants. They are checkable in polynomial time by primality testing. With them, Q^× ≅ {±1} × Z^{(primes)}. Exponent vectors for primes not dividing any constant can be set to 0, since the system is homogeneous in them. What remains is a linear system over Z ⊕ (Z/2): one copy of x^{M} = c for each relevant prime, plus the sign equation mod 2. Smith/Hermite normal form solves it in polynomial time. The same certificate decides both yes and no instances.

## 3. Integers

R \ {0} = {±1} × N^{(primes)} is a free commutative monoid times signs, not a group. A live equation a·x^α = b·x^β becomes, for each prime p, v_p(a) + α·e_p = v_p(b) + β·e_p, where e_p ∈ N^n is the vector of p-adic valuations of the unknowns. It also gives one sign equation mod 2. For primes p ∤ ab the equation (α − β)·e_p = 0 is satisfied by e_p = 0.

*Membership in NP.* Guess the factorisations of the constants and Z_max is computable. The remainder is integer linear feasibility (exponents in N, signs as a mod-2 system written as an integer program). Integer programming is in NP (Papadimitriou 1981).

*Hardness.* Reduce from exact cover: a universe E and sets S_1, …, S_m. Take unknowns x_1, …, x_m and, for each e ∈ E, the equation Π_{i : e ∈ S_i} x_i = 2. An integer solution has every |x_i| a power of 2 with exponent e_i ∈ N, and Σ_{i ∋ e} e_i = 1 for every e. So the sets with e_i = 1 form an exact cover. Conversely, an exact cover gives x_i = 2 on chosen sets and 1 elsewhere. ∎

Contrast Q and Z. On fields the multiplicative monoid is the Clifford monoid {0} ⊔ K^×, a semilattice {0 < 1} of groups. After the support choice of §1 everything is group equations, which are linear algebra. Z \ {0} is not a group, and the missing inverses turn linear algebra into integer programming. The Clifford (semilattice-of-groups) structure is exactly what makes the field case easy.

## 4. Three monomials

Every Diophantine system over a ring R is equivalent, with auxiliary unknowns, to a system of equations x + y = z, xy = z and x = c. Each has at most three monomials. So H10 restricted to ≤3 monomials per equation is H10(R). Over Z this is undecidable (Matiyasevich). Over Q it is undecidable by Bhargava–Burungale (arXiv 2611.16130), while ≤2 monomials is in NP ∩ coNP by §2.

## 5. Manin systems for monomial B

Let B be monomial: in Z-bases, B(u, v)_k = β_k u_{a(k)} v_{b(k)}. A one-pairing system consists of equations a·B(u_i, v_j) = c with c ∈ Z^p. Coordinatewise, each is a family of equations a β_k · X · Y = c_k, where X is a coordinate of u_i and Y a coordinate of v_j. Call a coordinate unknown *bounded* if it occurs in an equation with c_k ≠ 0. Then |X| ≤ |c_k|, and X ≠ 0. Set every unbounded unknown to 0: each equation it occurs in has c_k = 0, so it is satisfied. A solution exists iff some assignment of the bounded unknowns within their bounds, which has polynomial bit size, satisfies all equations. So the problem is in NP.

Two-pairing systems for every fixed nonzero B, in particular every monomial one, are undecidable by ManinExtensions §3 in `PortfolioTop30` (`2c33be3`). Hence τ(B) = 2.

## 6. The dot product on Z⁵: one pairing suffices

Let B(u, v) = u·v on Z⁵. All equations below have the form u·v = c with a single pairing.

**Frame.** Introduce left unknowns e_1, …, e_5 and right unknowns f_1, …, f_5 with e_i·f_j = δ_{ij}. Then EᵀF = I, so E ∈ GL_5(Z) and F = E^{−T}. Applying u ↦ E⁻¹u to left unknowns and v ↦ Eᵀv to right unknowns preserves every pairing and makes the frames standard. Hence we may assume the frames are standard. Then u·f_k = c fixes coordinate k of a left unknown, and e_k·v = c fixes coordinate k of a right unknown.

Coordinates 1–3 carry data, coordinate 4 is the left affine coordinate (fixed to 1 on left unknowns that need it), and coordinate 5 is the right affine coordinate (fixed to 1 on right unknowns that need it). "Fixed" below always means fixed by frame pairings. "Free" means no frame pairing is imposed on that coordinate.

Gadgets:
- **Internal linear relations.** Pairing a left unknown with a fixed right vector, itself a right unknown with all coordinates fixed, imposes any integral linear relation Σ λ_k P_k = c on its coordinates. The same holds for right unknowns against fixed left vectors. This moves a value between coordinates of one unknown (P_k − P_l = 0) and gives addition: a left unknown (x, y, z, 1, 0) with (1, 1, −1, 0, 0) gives x + y = z.
- **Left–left link on coordinate k.** Take a right unknown T with T_k = 1, T_4 = t free and all other coordinates 0. For left P, Q with P_4 = Q_4 = 1, impose P·T = 0 and Q·T = 0. These read P_k + t = 0 and Q_k + t = 0, so P_k = Q_k.
- **Right–right link on coordinate k.** Symmetrically, take a left unknown S with S_k = 1, S_5 = s free and all else 0. For right W, W′ with W_5 = W′_5 = 1, impose S·W = S·W′ = 0.
- **Left → right transport.** Take a left unknown A = (a, 0, 0, 1, A_5) with A_1 + A_5 = 0, imposed by a fixed right vector (1, 0, 0, 0, 1). Take a right unknown W = (0, 0, 0, w, 1). Then A·W = w − a, and imposing A·W = 0 gives w = a. Together with links and internal moves, any left value can be copied, or negated, into any right coordinate.
- **Multiplication.** Take a left unknown P = (x, 0, 0, 1, 0) and a right unknown Q = (y, 0, 0, q, 1). Then P·Q = xy + q, and imposing P·Q = 0 gives q = −xy. Link x to the carrier of X, y to a right copy of Y, and q to a right copy of −Z, using negation by an internal relation U_1 + U_4 = 0.
- **Constants.** P·f_1 = c fixes a carrier value.

Each integer unknown X of a Diophantine system gets a carrier, a left unknown (X, 0, 0, 1, 0). Gates are imposed as above. A solution of the Diophantine system yields a solution of the pairing system: take standard frames and fill the free coordinates (t, s and so on) with the forced values. Conversely, normalise the frames of a pairing solution, read the carrier values, and the gates hold. Hence H10(Z) ≤_m one-pairing systems for B_5, and the latter are undecidable. For n > 5, fix the extra coordinates to 0. ∎

Each multiplication gadget uses only one coordinate product. The single output coordinate of B_5 supplies the additive relation of length 3, namely xy + q·1 = 0. In the monomial case that relation could only come from a second pairing term. This is the content of τ(B_5) = 1 against τ(monomial) = 2.

## Remarks

- Semilattice content. §1 uses the join-semilattice of supports, the F_1-points over {0, 1}. §2–3 use the Clifford decomposition of the multiplicative monoid over its idempotent semilattice. Undecidability in §4–6 begins exactly where a length-3 additive relation appears.
- Relation to the left-unknown threshold r (r ≤ 2 decidable, r ≥ 12 undecidable; `ManinThresholdCompanions`, `62bb01f`): τ counts terms per equation, a different resource. We did not compute r for monomial B.
