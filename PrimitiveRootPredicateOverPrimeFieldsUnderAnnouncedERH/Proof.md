# Prime fields with a primitive-root predicate: the closed-term theory is decidable under ERH

## 0. Setting

Language L_G = {0, 1, +, −, ·, G}, with G a unary predicate. For a prime p let M_p = (F_p, +, −, ·, G_p), where G_p is the
set of generators of the cyclic group F_p^*.

A *closed sentence* is a sentence with no variables: a Boolean combination of atoms t_1 = t_2 and G(t), where the t's are
closed terms. A closed term evaluates to an integer n, read as n mod p in M_p.

- Inf_cl = { φ closed : M_p ⊨ φ for infinitely many p }.
- Th_∞,cl = { φ closed : M_p ⊨ φ for all but finitely many p } = { φ : ¬φ ∉ Inf_cl }.

A priori Inf_cl is a Π⁰₂ set. Even its atomic part, "G(a) ∈ Inf_cl", is Artin's primitive root conjecture for a. That
conjecture is not known unconditionally for any single integer a.

Hypothesis used, and the only one: **ERH-ann**, the announced statement that for every number field F, (s−1)ζ_F(s) is
entire and its zeros with Re s > 0 lie on Re s = 1/2. It is applied only to Kummer fields Q(ζ_n, Γ^{1/n}) and their
composita with one fixed finite Galois field. By the effective Chebotarev theorem of Lagarias–Odlyzko, which needs GRH for
ζ_L of the field L in question only, it gives the Chebotarev error term O(√x log(d_L x^{[L:Q]})) that Hooley's method uses.
Artin's holomorphy conjecture is not needed.

## 1. Reduction to types

Let φ be a closed sentence, and let a_1, …, a_k be the values of the terms t with G(t) occurring in φ. There is an explicit
p_0(φ) such that for every p > p_0:

- each atom t_1 = t_2 has a fixed truth value (p divides no nonzero difference n_1 − n_2);
- G(0) and G(1) are false, and G(−1) is false (p > 3).

Remove those atoms. Then, after renumbering, every a_i ∉ {0, ±1}. For p > p_0 (also with p ∤ ∏ a_i), M_p ⊨ φ holds if and only
if T(p) ∈ 𝒯_φ, where

 T(p) := { i : a_i is not a primitive root mod p } ⊆ [k],

and 𝒯_φ is the family of subsets T of [k] for which the Boolean matrix of φ is true when G(a_i) := (i ∉ T). Hence

 φ ∈ Inf_cl ⟺ ∃ T ∈ 𝒯_φ with P_T := { p : T(p) = T } infinite.     (1)

**Local data.** For a prime ℓ with ℓ | p − 1, let S_ℓ(p) = { i : a_i ∈ F_p^{*ℓ} }; set S_ℓ(p) = ∅ if ℓ ∤ p − 1. Since F_p^* is
cyclic, a is a generator if and only if a is not an ℓ-th power for every prime ℓ | p − 1. Hence

 T(p) = ⋃_ℓ S_ℓ(p).     (2)

**Multiplicative classes.** Let Γ = ⟨−1, a_1, …, a_k⟩ ⊂ Q^*. Then Γ/{±1} is free of some rank r ≥ 1. Let v_i ∈ Z^r be the
coordinates of a_i in Γ/{±1}; every v_i is nonzero. Write i ~ j if v_i and v_j are proportional over Q, i.e. a_i^m = ±a_j^n for
some nonzero integers m, n. The ~-classes are computable.

**Level.** Choose a computable bound B ≥ k + 1 that exceeds:

- every prime dividing some a_i;
- every prime dividing some nonzero minor of the k × r matrix (v_i) (this includes the 1 × 1 minors, i.e. the entries);
- every prime dividing the index of Γ/{±1} in its saturation in Q^*/{±1}.

Let K = Q(ζ_ℓ, a_i^{1/ℓ} : ℓ ≤ B prime, 1 ≤ i ≤ k), a finite Galois extension. For p unramified in K, the Frobenius class
Frob_p ⊂ Gal(K/Q) determines S_ℓ(p) for every ℓ ≤ B: ℓ | p − 1 if and only if Frob_p fixes ζ_ℓ, and then a_i is an ℓ-th
power if and only if Frob_p fixes a_i^{1/ℓ}. Write T_K(σ) = ⋃_{ℓ ≤ B} S_ℓ for σ ∈ Gal(K/Q).

## 2. The unconditional half

**Lemma 2.1 (large ℓ).** Let ℓ > B be prime and p ∤ ℓ ∏ a_i. Then S_ℓ(p) is a union of ~-classes. For every union U of
~-classes there is a homomorphism χ : Γ → μ_ℓ that is trivial on −1 and satisfies {i : χ(a_i) = 1} ⊇ U. If U is a single
class C, χ can be chosen with {i : χ(a_i) = 1} = C exactly.

*Proof.* If ℓ | p − 1, the map Γ → F_p^*/F_p^{*ℓ} ≅ Z/ℓ is a homomorphism. It kills −1 (ℓ odd) and ℓΓ, so it factors
through a linear form λ on F_ℓ^r, and S_ℓ(p) = { i : λ(v_i mod ℓ) = 0 }.

Suppose i ~ j. All 2 × 2 minors of (v_i, v_j) vanish, and v_i, v_j are nonzero mod ℓ because ℓ > B. So v_j ≡ c v_i mod ℓ with
c ∈ F_ℓ^*, and λ(v_i) = 0 ⟺ λ(v_j) = 0. Hence S_ℓ(p) is a union of classes.

For the exact statement, let C be a class and D = span(v_i : i ∈ C) mod ℓ, a line. Because ℓ divides no nonzero minor, a
vector v_j with j ∉ C does not lie in D mod ℓ. The number of hyperplanes containing D is (ℓ^{r−1} − 1)/(ℓ − 1), and at most
k(ℓ^{r−2} − 1)/(ℓ − 1) of them also contain some v_j with j ∉ C. Since ℓ > k, a hyperplane containing D and no other v_j exists
(for r = 1, take λ = 0, which works because then all a_i lie in one class). ∎

**Theorem 2.2 (unconditional).** There is an effective p_1 such that for every p > p_1,

 T(p) ∈ 𝒜 := { T_K(σ) ∪ U : σ ∈ Gal(K/Q), U a union of ~-classes }.

Moreover every σ is a Frobenius for infinitely many p (Chebotarev, unconditional), so T_K(Frob_p) ranges over the whole set
{T_K(σ)}. The family 𝒜 is computable: Gal(K/Q) and the sets T_K(σ) can be read off from Frobenius elements of primes up to
an unconditional effective Chebotarev bound.

*Proof.* Combine (2), the Frobenius description for ℓ ≤ B, and Lemma 2.1 for ℓ > B. ∎

**Corollary 2.3 (unconditional).** If T ∉ 𝒜, then P_T is finite, with an effective bound. Equivalently, every
"finitely many p" answer of the algorithm in §4 is correct without any hypothesis.

**Membership test.** T ∈ 𝒜 if and only if there is σ with T_K(σ) ⊆ T such that every i ∈ T \ T_K(σ) has its whole ~-class
inside T. Take U = the union of the classes contained in T.

## 3. The ERH half: every type in 𝒜 has positive density

**Theorem 3.1 (conditional on ERH-ann).** For every T ∈ 𝒜, P_T has positive natural density.

*Proof.* Write T = T_K(σ) ∪ C_1 ∪ … ∪ C_m with C_j distinct ~-classes, m ≤ k. Pick distinct primes ℓ_1, …, ℓ_m > B. For each
j, Lemma 2.1 gives a linear form λ_j on F_{ℓ_j}^r whose kernel meets {v_i} exactly in C_j.

Let L_ℓ = Q(ζ_ℓ, Γ^{1/ℓ}). For ℓ > B its Galois group is F_ℓ^r ⋊ F_ℓ^* with scalar action, of order ℓ^r(ℓ − 1). This uses
Kummer theory over Q(ζ_ℓ) for odd ℓ, since Q(ζ_ℓ)^{*ℓ} ∩ Q^* = Q^{*ℓ}, together with the saturation condition in B.

**Disjointness.** Let E be the compositum of K with finitely many L_{ℓ'} for primes ℓ' ≠ ℓ, ℓ' > B. Then L_ℓ ∩ E = Q. Indeed,
the intersection D is Galois over Q. D ∩ Q(ζ_ℓ) is unramified everywhere: Q(ζ_ℓ) ramifies only at ℓ, and E is unramified at ℓ
because ℓ > B. So D ∩ Q(ζ_ℓ) = Q. The normal subgroup N = Gal(L_ℓ/D) therefore surjects onto F_ℓ^*. Take (w, c) ∈ N with c ≠ 1.
Its commutators with (u, 1) are ((c − 1)u, 1), so N contains F_ℓ^r and N is the whole group. Hence D = Q.

The Galois group of E·L_{ℓ_1}⋯L_{ℓ_m} is therefore the direct product. Consider the set Σ of primes p that satisfy:

- (i) Frob_p in K equals the class of σ;
- (ii) for each j, Frob_p in L_{ℓ_j} fixes ζ_{ℓ_j} and acts on Γ^{1/ℓ_j} through a character with kernel λ_j;
- (iii) for every prime ℓ > B outside {ℓ_j}, S_ℓ(p) = ∅.

Every p ∈ Σ with p > p_1 has T(p) = T, so Σ ⊂ P_T up to finitely many primes.

Conditions (i) and (ii) form one Chebotarev condition in a fixed finite Galois field, of relative measure c_0 > 0. Condition
(iii) is Hooley's infinite condition. Its failure at ℓ is the Chebotarev condition "Frob_p fixes ζ_ℓ and the character kills
some v_i" in L_ℓ, of relative measure

 e_ℓ ≤ (1/(ℓ − 1)) · min(1, (k + 1)/ℓ) < 1, with Σ_ℓ e_ℓ < ∞.

Hooley's argument, in Matthews' version for several simultaneous primitive roots with Lenstra's added Frobenius condition,
uses GRH for ζ of the fields K·L_{ℓ_1}⋯L_{ℓ_m}·L_n (n squarefree with prime factors > B). It has three ranges:

- n ≤ √x/log²x: effective Chebotarev;
- primes ℓ in the middle range: Brun–Titchmarsh;
- ℓ > √x log x: the trivial count of p with ℓ | p − 1 and a_i^{(p−1)/ℓ} ≡ 1, bounded by the size of ∏ (a_i^t − 1) over t ≤ √x/log x.

It gives density c_0 ∏_{ℓ > B, ℓ ∉ {ℓ_j}} (1 − e_ℓ). Because of disjointness, the measures multiply. Every factor is positive
and the product converges, so the density is positive. ∎

Weakest step: the Hooley–Matthews–Lenstra theorem in exactly this form, with finitely many simultaneous a_i, a Frobenius
condition in K, and finitely many prescribed large-ℓ conditions. Matthews (1976) treats simultaneous primitive roots, and
Lenstra (1977) treats one element with a Frobenius condition. The combined version follows from the same three-range
argument, with the extra conditions entering only as one fixed finite Galois condition through disjointness. We have not
seen it written in exactly this generality. The density formalism of Lenstra–Moree–Stevenhagen (2014) covers it in
spirit.

## 4. Consequences

**Theorem 4.1 (conditional on ERH-ann).** Inf_cl and Th_∞,cl are decidable. The algorithm: compute p_0, a_i, ~, B, K,
𝒜, and 𝒯_φ, then answer "φ ∈ Inf_cl" if and only if 𝒯_φ ∩ 𝒜 ≠ ∅.

**Theorem 4.2 (zero–one law, conditional on ERH-ann).** For each closed sentence φ, the set of p with M_p ⊨ φ is either
finite (with an effective bound) or has positive natural density. The density is a computable real.

Unconditionally, by Corollary 2.3, Inf_cl ⊆ { φ : 𝒯_φ ∩ 𝒜 ≠ ∅ }, a computable set. Equality is exactly the statement that
every type in 𝒜 is realised infinitely often, a multi-element generalised Artin conjecture. So ERH moves the closed-term
"infinitely often" problem from an a priori Π⁰₂ set, which is known to be computable only up to Artin's conjecture, to a
decidable set with a zero–one density law.

**Unconditional fragments.**

- Atoms "a is an ℓ-th power", for a fixed prime ℓ, give Chebotarev sets in finite extensions. The closed theory in that
  language is decidable unconditionally (Chebotarev). The infinite conjunction over ℓ in G is the only source of the
  hypothesis.
- By Heath-Brown (1986), Artin's conjecture holds unconditionally for all but at most two primes q. So G(q) ∈ Inf_cl
  unconditionally for all but at most two primes q, without knowing which two. Heath-Brown's three-element theorem makes
  suitable disjunctions G(a) ∨ G(b) ∨ G(c) unconditional members of Inf_cl.

**Dirichlet GRH (Lean) does not suffice.** For r ≥ 1 and ℓ ≥ 3, L_ℓ has non-abelian group F_ℓ^r ⋊ F_ℓ^*. Hooley's
method needs the zeros of ζ_{L_n} itself, whose non-abelian Artin factors are not Dirichlet L-functions. The Lean-verified
statement covers ζ of abelian fields only. The positive-density half (Theorem 3.1) therefore rests on the announced ERH.
The finite-answer half (Corollary 2.3) uses no hypothesis.

## 5. Examples

- k = 1, a ∉ {0, ±1}: 𝒜 ∋ ∅ unless a is a square. This recovers Hooley: under ERH, a is a primitive root for a positive
  density of p if and only if a ≠ −1 and a is not a square.
- a_1 = 2, a_2 = −2 (one class): all four types are realised.
  - Type ∅ (both primitive) is realised via p ≡ 5 mod 8. If p − 1 = 4m with m odd and 2 is a generator, then
    −2 = 2^{1+2m} is a generator because gcd(1 + 2m, 4m) = 1.
  - Type {2} (2 primitive, −2 not) is realised via p ≡ 3 mod 8, which is T_K(σ) = {2} at ℓ = 2.
  - Type {1} is realised via p ≡ 7 mod 8.
  - Type {1, 2} is realised by any large-ℓ class.
- a_1 = 2, a_2 = 3: type ∅ needs p ≡ 5 mod 24 at level 2 (both non-squares), so 2 and 3 are simultaneously primitive
  roots for a positive density of p (Matthews).

## 6. Beyond closed sentences (open)

Sentences with quantifiers mix the Artin phenomenon at constants with character-sum (Weil) phenomena at generic points.

Example: ∃x (G(x) ∧ G(2x)) holds in M_p (p > 2) if and only if p ≡ ±1 mod 8. Write x = g^u and 2 = g^α for a generator g.
Then G(2x) means gcd(α + u, p − 1) = 1, with u a unit mod p − 1. Such u exist if and only if, for every prime ℓ | p − 1, some
residue u ≢ 0 has α + u ≢ 0 mod ℓ. This is automatic for ℓ ≥ 3, and for ℓ = 2 it means α is even, i.e. 2 is a square. So the
quantifier removes all large-ℓ conditions, and the answer is a Chebotarev condition.

Open:

- Is the existential L_G-theory of {M_p : p prime}, in its "infinitely many p" form, decidable under ERH-ann? The expected
  shape is a type theorem for definable points (Weil for positive-dimensional parts, Lenstra's number-field Artin theory
  for zero-dimensional parts).
- Is the full first-order L_G-theory of almost all M_p decidable? Does (F_p, G) uniformly interpret enough of the discrete
  logarithm to define exponent multiplication?
