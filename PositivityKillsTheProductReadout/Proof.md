# Positivity kills the product readout: proofs

Status: informal, not independently audited. Elementary; the universal side uses DPRM over ℕ only.

## 0. Setting

A *nonnegative interface* is a bilinear map B : ℕ^r × ℕ^s → ℕ, B(u, v) = Σ_{a,b} g_{ab}u_av_b with all g_{ab} ∈ ℕ. A *system with nonnegative coefficients* has unknown rows u_i ∈ ℕ^r, unknown columns v_j ∈ ℕ^s and equations

  Σ_{k ≤ t} α_k B(u_{i_k}, v_{j_k}) = c,  α_k ∈ ℕ ∖ {0}, c ∈ ℤ.  (∗)

Pins (equations u_{ia} = c or v_{jb} = c) may be added freely. One-term systems over the standard pairing g = I_r are nonnegative rank-r completion (completion M = UWᵀ with U, W nonnegative integer matrices of inner dimension r). *Signed* systems allow α_k ∈ ℤ.

## 1. Every nonnegative system is decidable, at every rank and every number of terms

### Theorem 1.1
Systems (∗) with nonnegative coefficients over any nonnegative interface, with any pins, are decidable, uniformly in (r, s, g, t); the problem is in NP when numbers are written in binary.

*Proof.* A system with some c < 0 is unsolvable; assume all c ≥ 0. Guess the support S_i ⊆ [r] of each row u_i and T_j ⊆ [s] of each column v_j (finitely many guesses), consistent with the pins (a pinned coordinate is in the support iff its pin is nonzero). For a guess, an equation (∗) has the form Σ (positive monomials) = c, where the monomials are α_kg_{ab}u_{i_k a}v_{j_k b} with a ∈ S_{i_k}, b ∈ T_{j_k}, g_{ab} > 0, and every such monomial is ≥ 1 because all its factors are ≥ 1. Reject the guess if some equation with c = 0 contains a monomial, or some equation with c > 0 contains none.

Call a coordinate u_{ia} (a ∈ S_i) *relevant* if it occurs in some monomial of some equation, and similarly for columns. A relevant coordinate occurs in a monomial of an equation with right side c ≥ 1, and that monomial is at most c, so the coordinate lies in [1, c]. An irrelevant coordinate in the support occurs in no equation with a nonzero monomial and may be set to 1 (or to its pin). Hence the system has a solution iff it has one with every coordinate in [0, max c], a finite search; a certificate (the guessed supports and the bounded relevant values) has polynomial size and is checked in polynomial time. ∎

### Corollary 1.2
- Nonnegative integer completion (factors in ℕ) is decidable at **every** rank, with or without pinned identity blocks. Over ℤ the threshold is 3; over ℕ there is none.
- For every nonnegative 3-tensor, completion of nonnegative tensor rank ≤ r with integer data is decidable for every r (the same argument with trilinear monomials). Over ℤ, rank 2 is already undecidable for 3-tensors (TensorRankTwoCompletionIsUndecidable).
- Systems with any number of terms, as long as all coefficients are positive, are decidable. Over ℤ, two terms already suffice for universality.
- In particular the fixed universal patterns over ℤ, read over ℕ, become finite problems: no fixed nonnegative pattern of the form (∗) is universal.

**Where the readout goes.** The rank-3 carrier gadget reads a product off by (0, 1, s)·(y, w, 1) = w + s = c. Over ℤ this is an affine bijection between w and s. Over ℕ it forces w, s ≤ c. Every linear readout in a positive structure has finite fibres, and Theorem 1.1 is exactly this observation applied to all equations at once.

## 2. One sign restores universality, already in rank one

### Theorem 2.1
Signed two-term systems over the rank-one interface B(x, y) = xy on ℕ (with pins) have a fixed universal pattern: there is a fixed system with two pins x_E = e, x_N = n that is solvable in ℕ iff n ∈ W_e.

*Proof.* *Frame.* A row E and a column F with EF = 1; in ℕ this forces E = F = 1. Then:
- copy: x_row·F − E·y_col = 0 forces x = y (so every value is available on both sides);
- product: x_row·y_col − z_row·F = 0 forces z = xy;
- successor: y_row·F − x_row·F = 1 forces y = x + 1.

*Addition.* For x, y, z ∈ ℕ, with P(x, y, z) := "(xz + 1)(yz + 1) = z²(xy + 1) + 1" (J. Robinson's relation; a conjunction of products and successors as in ThreeMechanismsPhaseDiagram 1.1):

  P(x + 1, y, z + 1) ⟺ z = x + y.

Indeed the identity (XZ + 1)(YZ + 1) − Z²(XY + 1) − 1 = Z(X + Y − Z) gives P(X, Y, Z) ⟺ Z = 0 or Z = X + Y; with Z = z + 1 ≥ 1 and X = x + 1 this says z + 1 = x + 1 + y. So every system of equations z = x + y, z = xy, z = 1 over ℕ is expressible; apply this to a universal Diophantine system over ℕ (DPRM) in which e, n occur only in two pins. ∎

The equations used are one-term or two-term with coefficients in {1, −1}; the only negative sign is the one in "two-term".

## 3. Consequences for a unified law

**Proposition 3.1.** Over ℕ, of the three mechanisms of the phase diagram:
- (M2) the third coordinate gives nothing at any rank (Theorem 1.1);
- (M3) units are absent (ℕ^× = {1});
- (M1) a second term is universal iff it carries a sign (Theorems 1.1 and 2.1).

So a product readout must be *cancellative*. The linear conditions that transport a product must have infinite fibres, i.e. live in an abelian group and not in a monoid. Any statement of the law as "a product of two unknowns is expressible by linear conditions" is false over ℕ without this clause: (0, 1, s)·(y, w, 1) = w + s is a linear readout of w, and the problem is decidable anyway.

**Proposition 3.2 (mixed signs, open).** For one-term systems over a nonnegative-coordinate interface whose structure constants have both signs (e.g. B(u, v) = u_1v_1 − u_2v_2 on ℕ², or diag(1, 1, −1) on ℕ³), neither Theorem 1.1 nor 2.1 applies. With pins and rank ≥ 3 and a negative constant, the carrier readout (0, 1, s)·(y, w, 1) under diag(1, 1, −1) is w − s, which is cancellative. We conjecture that universality returns exactly when some pinned readout pairs a free coordinate with a negative structure constant, but we have not checked the forcing steps of the carrier construction over ℕ.

**Other semirings.** For the Boolean and tropical semirings everything is finite or piecewise linear and decidable. For ℚ_{≥0} the boundedness argument fails: the fibres are bounded but infinite. POLY with positive equations over ℚ_{≥0} is as hard as POLY(ℚ) (write x = x⁺ − x⁻), so nonnegative rational completion is a genuine open cell. There the units are infinite, and positivity may or may not still block the readout.
