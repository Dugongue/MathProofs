# Product × Pell, non-Lucas branches: proofs

Informal written proofs, not independently audited. No computation is used in any proof.
Labels: PROVED-informal / CONDITIONAL / OPEN / QUOTED.

## 0. Setting

The companion package ProductPellLucasBranches decided the sub-strata pq = t and pq = r of the product × Pell
stratum of three-product systems. Here we treat a general linear form:

 I_L(d; m; a, b, r_0, t_0):  pq = αr + βt,  r² − dt² = 1,  (p, q, r, t) ≡ (a, b, r_0, t_0) (mod m),

with α, β ∈ Z not both 0, d > 1 not a square, gcd(ab, m) = 1.

**Notation.** K = Q(√d), ε = r_1 + t_1√d > 1 the fundamental solution, r_k + t_k√d = ε^k; the solutions are σ(r_k, t_k),
σ = ±1, k ∈ Z (QUOTED, standard). Put

 g := β + α√d ∈ Z[√d],  ω := g'/g ∈ K^*,  n_k := αr_k + βt_k.

Since 2√d·t_k = ε^k − ε^{−k} and 2r_k = ε^k + ε^{−k},

 2√d · n_k = g ε^k − g' ε^{−k} = g ε^{−k} (ε^{2k} − ω).    (0.1)

N(ω) = 1. For a prime ℓ ∤ 2d, G_ℓ is the cyclic group of order ℓ − χ_D(ℓ) of norm-one residues (F_ℓ^* if ℓ splits,
the norm-one subgroup of F_{ℓ²}^* if ℓ is inert), A(ℓ) := v_2(ℓ − χ_D(ℓ)), as in the companion package; the residues of
ε and ω (for ℓ ∤ N(g)) lie in G_ℓ.

**Lucas versus non-Lucas.** ω is a unit iff the ideal (g) is Galois-stable. If ω is a unit then ω = ±ε_0^h and n_k is
a fixed multiple of a shifted Lucas-type sequence. This contains pq = r (g = √d, ω = −1) and pq = t (g = 1, ω = 1),
and is the "fixed multiplier" case, not treated here. We assume throughout:

 (NL) ω is not a unit, i.e. (g) ≠ (g').

Then ω is multiplicatively independent of ε (a non-unit cannot satisfy ω^a = ±ε^b with a ≠ 0, and a = 0 forces b = 0),
and n_k ≠ 0 for all k by (0.1). Example: d = 2, pq = r + 3t (g = 3 + √2, N(g) = 7, (g) ≠ (g')).

**Saturation.** Let W := ⟨ε, ω⟩ ⊂ K^* and W̃ := {x ∈ K^* : x^N ∈ ±W for some N ≥ 1}. All elements of W̃ have norm 1
(x^N = ±w with N(w) = 1 gives N(x)^N = 1, so N(x) = ±1; replace "norm one" by "norm ±1" where needed — only the
2-adic argument uses N = 1 and there we use W itself). W̃ lies in the S-units for S the primes dividing N(g) and
the infinite places, a finitely generated group, so I := [W̃ : ±W] is finite and computable.

**Good primes and the saturation assumption.** Call ℓ good if ℓ ∤ 2d·N(g). We assume

 (Sat) every prime dividing 2d·N(g) divides m.

Then p and q, being units modulo m, have only good prime factors. (Without (Sat) one needs ℓ-adic bookkeeping at the
finitely many bad primes; not done here.)

**Residue data.** Let P be a common period modulo m of k ↦ (r_k, t_k, n_k), and 𝒦 the set of pairs (j mod P, σ) with
σ(r_j, t_j) ≡ (r_0, t_0) and σ n_j ≡ ab (mod m). Clearly I_L is unsolvable if 𝒦 = ∅.

## 1. Divisibility

**Lemma 1.** For a good prime ℓ and k ∈ Z: ℓ | n_k iff ε^{2k} = ω in G_ℓ. The set of such k is empty or one class
modulo ρ(ℓ) := ord_{G_ℓ}(ε²). **PROVED-informal.**

*Proof.* By (0.1), with 2√d, g, ε units at any prime λ | ℓ of O_K, and n_k ∈ Z. □

Split G_ℓ = (2-Sylow) × (odd part), and write x = x_2·x_odd. Then ε^{2k} = ω iff (ε^{2k})_2 = ω_2 and
(ε^{2k})_odd = ω_odd. The first depends only on k mod 2^{A(ℓ)}.

## 2. The 2-adic invariant C(k) and the unconditional obstruction

For k ∈ Z put δ_k := ω ε^{−2k} (norm one), and define

 C(k) := { b ∈ (Z/m)^* : some good prime ℓ ≡ b (mod m) has (δ_k)_2 = 1 in G_ℓ },

i.e. δ_k ∈ G_ℓ^{2^{A(ℓ)}}.

**Theorem A (necessary condition).** Assume (NL) and (Sat). If I_L has a solution then there are (j, σ) ∈ 𝒦 and
k ≡ j (mod P) with a ∈ ±⟨C(k)⟩. **PROVED-informal.**

*Proof.* Let (p, q, σr_k, σt_k) be a solution, k ≡ j. Then p | n_k ≠ 0, every prime ℓ | p is good by (Sat), and by
Lemma 1 ε^{2k} = ω in G_ℓ, so δ_k = 1 in G_ℓ, in particular (δ_k)_2 = 1, and ℓ mod m ∈ C(k). So a ≡ p ∈ ±⟨C(k)⟩. □

**Kummer description.** Fix compatible systems β_n(ε), β_n(ω) of 2^n-th roots and ζ_{2^n}. For τ ∈ Gal(Q̄/Q) with
τ(√d) = χ_τ√d we have τ(ε) = ε^{χ_τ}, τ(ω) = ω^{χ_τ} (norm one), and there are κ_ε(τ), κ_ω(τ) ∈ Z_2 with
τ(β_n(x)) = ζ_{2^n}^{κ_x(τ)} β_n(x)^{χ_τ} for all n. With β_n(δ_k) := β_n(ω)β_n(ε)^{−2k} (a compatible system) one
gets κ_{δ_k} = κ_ω − 2kκ_ε. Let c(τ) ∈ Z_2^* be the cyclotomic character.

**Lemma 2.** If ℓ is good, unramified in the relevant fields, with Frobenius τ, then A(ℓ) = v_2(c(τ) − χ_τ) and
(δ_k)_2 = 1 in G_ℓ iff κ_ω(τ) ≡ 2kκ_ε(τ) (mod 2^{A(ℓ)}). **PROVED-informal.**

*Proof.* Exactly Lemma 4 of the companion package with ε replaced by the norm-one element δ_k and i = A(ℓ):
δ ∈ G_ℓ^{2^i} iff some 2^i-th root ζ^hβ_i(δ) satisfies Frob(x) = x^{χ_D(ℓ)}, iff (c − χ)h + κ_δ ≡ 0 (mod 2^i),
iff 2^i | κ_δ, since 2^{A} | c − χ. □

**Lemma 3 (bounded entanglement, rank two).** Let H := Gal(Q̄/Q^{ab}) and Λ := {(κ_ε(h), κ_ω(h)) : h ∈ H} ⊆ Z_2².
Then Λ is a subgroup containing 2^{e_0}Z_2² with e_0 := v_2(I) + 1. **PROVED-informal**, using Schinzel's theorem
(QUOTED: x^N − w has abelian splitting field over K iff w^{w_K} = v^N for some v ∈ K; here w_K = 2).

*Proof.* On H, c = χ = 1 and κ_ε, κ_ω are continuous homomorphisms, so Λ is a closed subgroup; by the elementary
divisor theorem Λ = 2^{s_1}Z_2 f_1 ⊕ 2^{s_2}Z_2 f_2 for a basis f_1, f_2 of Z_2² and s_i ∈ N ∪ {∞}. Let (a, b) be the
functional vanishing on f_1 with value 1 on f_2; it is primitive (not both coordinates even), and aκ_ε + bκ_ω ≡ 0
(mod 2^{s_2}) on H. Approximating (a, b) by integers we get integers (a, b), not both even, such that, for n ≤ s_2,
the root β_n(ε)^aβ_n(ω)^b of w := ε^aω^b is fixed by H, i.e. lies in Q^{ab}. Then all its conjugates over K differ
by roots of unity of order 2^n, which lie in Q^{ab}, so x^{2^n} − w has abelian splitting field over K. By Schinzel,
w² = v^{2^n} with v ∈ K, hence ±w = v^{2^{n−1}}. In K^*/{±1}, a free abelian group, the class of w is then a
2^{n−1}-th power of an element of the saturation of W, whose index over W is I; since (a, b) is primitive modulo 2,
this forces 2^{n−1} | I. So s_2 ≤ v_2(I) + 1, and likewise s_1. □

**Theorem B (C(k) is computable and 2-adically periodic).** C(k) depends only on k modulo 2^{e_0}, and it is
computable: b ∈ C(k) iff there are a finite Galois datum τ̄ (an automorphism of the abelian field
F_0 := Q(ζ_{M_0}), M_0 := lcm(m, |D|, F)·2^{e_0 + μ + 3}, where μ = v_2(m) and F is the conductor of the abelian
field Q^{ab} ∩ Q(ζ_{2^{e_0}}, √d, β_{e_0}(ε), β_{e_0}(ω))), restricting to b on Q(ζ_m), and an exponent A ≥ 1, with
one of:
 (i) A ≤ e_0 + μ + 2, v_2(c(τ̄) − χ(τ̄)) = A, and the coset κ(τ̄) + Λ (a coset of a subgroup containing 2^{e_0}Z_2²,
  determined by τ̄) contains (x, y) with y ≡ 2kx (mod 2^A);
 (ii) c(τ̄) ≡ χ(τ̄) (mod 2^{e_0 + μ + 3}) and the coset κ(τ̄) + Λ contains (x, y) with y ≡ 2kx (mod 2^{e_0}).
**PROVED-informal.**

*Proof.* By Chebotarev every element of a finite Galois group is the Frobenius of infinitely many good primes, so by
Lemma 2, b ∈ C(k) iff some τ ∈ Gal(Q̄/Q) with τ|Q(ζ_m) = b has κ_ω(τ) ≡ 2kκ_ε(τ) mod 2^{A(τ)}, A(τ) = v_2(c − χ)
(finite: c(τ) ≠ χ_τ is achieved within any coset of an open subgroup). Fix τ|Q^{ab} =: τ̄. As τ runs through τ̄H,
(κ_ε, κ_ω)(τ) runs through a coset κ(τ̄) + Λ (the cocycle relation κ(hτ) = κ(h) + κ(τ)·(sign) for h ∈ H, Λ = −Λ).
Since Λ ⊇ 2^{e_0}Z_2², this coset depends only on τ̄ restricted to the abelian field of conductor F. The set
U := {y − 2kx : (x, y) ∈ κ(τ̄) + Λ} is a coset u_0 + 2^{f}Z_2 with f ≤ e_0 (it contains u_0 + 2^{e_0}Z_2), and it
contains a multiple of 2^A iff u_0 ≡ 0 mod 2^{min(A, f)}. For A > e_0 this is the A-independent condition
u_0 ≡ 0 mod 2^f, which also holds iff U contains a multiple of 2^{e_0}. Large A is compatible with τ̄ on Q(ζ_m),
Q(√d) and the conductor-F field as soon as A ≥ e_0 + μ + 3 > max(μ, v_2(F), 3): change the 2-part of c(τ̄) beyond
2^{max(μ, v_2 F, 3)}. Everything depends on k only through 2k modulo 2^{e_0}. The data (cosets κ(τ̄) + Λ for τ̄ in a
finite group) are computable from the finite Galois group of Q(ζ_{M_0}, √d, β_N(ε), β_N(ω)), N = e_0 + μ + 3. □

**Corollary C (unconditional certificate of unsolvability).** The condition of Theorem A involves only the finitely
many pairs (j mod P, k mod 2^{e_0}) and is computable. If it fails, I_L is unsolvable. **PROVED-informal.**

## 3. Sufficiency, conditional on an Artin-type hypothesis

**Hypothesis (H).** Let M ⊃ K be a finite Galois extension of Q, τ ∈ Gal(M/Q), and Q' a finite set of odd primes
containing every odd prime that divides [M : Q] or ramifies in M, and every odd prime q for which ε is a q-th power
in K. Then some good prime ℓ, unramified in M with Frobenius in the class of τ, has the property: for every odd prime
q ∉ Q' dividing |G_ℓ|, ε is not a q-th power in G_ℓ.

(H) is a "near-primitive root with Frobenius condition" statement. For split τ it is of the type proved under GRH by
Lenstra (1977), and for inert τ it is the norm-one torus variant used for prime divisors of the Lagarias sequence by
Moree and Stevenhagen (2001): the local factor at q ∉ Q' is positive because K(ζ_q, ε^{1/q}) has degree divisible by q
over K(ζ_q) and is linearly disjoint from M. We do not write out the deduction from GRH; (H) is used as a hypothesis.

**Lemma 4 (finite odd conditions are compatible).** Let M be as in Theorem B (M = Q(ζ_{M_0}, √d, β_N(ε), β_N(ω))),
τ_0 ∈ Gal(M/Q), and Q_1, Q_2 disjoint finite sets of odd primes. There is a finite Galois M' ⊇ M and τ' ∈ Gal(M'/Q)
restricting to τ_0, such that every good prime ℓ with Frobenius τ' satisfies: for q ∈ Q_1, ε and ω have trivial
q-component in G_ℓ; for q ∈ Q_2 with q | |G_ℓ|, ε is not a q-th power in G_ℓ, unless ε is a q-th power in K.
**PROVED-informal.**

*Proof.* This is Lemma 2 of the companion package with the single element ε_0 replaced by generators of the
saturation W̃_q of W at q (the elements x with x^{q^s} ∈ ±W). Cyclotomic step: fix v_q(ℓ − χ_D(ℓ)) =: A_q by lifting
τ_0 to Q(ζ_{q^{v+1}}) (q-power cyclotomic degrees are prime to the 2-power degree of M over its maximal abelian
subfield, so the lift exists). Kummer step for q ∈ Q_1: the non-abelian argument of the companion Lemma 2 shows that
an element of K which is not a q-th power in K is not a q-th power in the abelian-by-2-power field E_1 reached so far;
so for a basis y_1, y_2 of W̃_q modulo ±, Gal(E_1(y_1^{1/q^{A_q}}, y_2^{1/q^{A_q}})/E_1) ≅ (Z/q^{A_q})², and the
lift can be corrected (as there, separately for each y_i, by α ↦ ξ^{−1}α or α ↦ ξα according to χ = ±1) so that
y_i^{1/q^{A_q}} reduces into G_ℓ; then y_i, hence ε and ω, are q^{A_q}-th powers in G_ℓ, i.e. have trivial
q-component. For q ∈ Q_2: either choose the cyclotomic lift with q ∤ ℓ − χ_D(ℓ) when τ_0 permits, or, if
q | ℓ − χ_D(ℓ) is forced, choose the lift on E_1(ε^{1/q}) (of degree q over E_1 when ε is not a q-th power in K) not
to fix the root in the χ-twisted sense, which makes ε a non-q-th power in G_ℓ. □

**Theorem D (sufficiency under (H)).** Assume (NL), (Sat) and (H). If there are (j, σ) ∈ 𝒦 and k* ≡ j (mod P) with
a ∈ ±⟨C(k*)⟩, then I_L(d; m; a, b, r_0, t_0) has a solution. **CONDITIONAL on (H).**

*Proof.* Write a = ±b_1 ⋯ b_h with b_i ∈ C(k*), and let τ_i be a witness Frobenius on the field M of Theorem B
(class b_i, exponent A_i, (δ_{k*})_2 = 1). Let Q_1 be the odd primes dividing P, I and the exponent f of ε = ε_0^f.
Choose primes ℓ_1, …, ℓ_h inductively. Given ℓ_1, …, ℓ_{i−1}, let R_j := odd part of ord_{G_{ℓ_j}}(ε) and
Q^{(i)} := Q_1 ∪ {primes dividing R_1 ⋯ R_{i−1}}. The field M' of Lemma 4 is obtained from M by adjoining q-power
roots of unity and q-power roots of elements of K for q ∈ Q^{(i)} ∪ Q_2 only, so the odd primes dividing
[M' : Q]·disc(M') are those dividing [M : Q]·disc(M)·d·N(g) together with Q^{(i)} ∪ Q_2. Hence we may fix in advance
Q_2 := (odd primes dividing [M : Q]·disc(M)·d·N(g)) ∖ Q^{(i)}, apply Lemma 4 with τ_0 = τ_i, Q_1 := Q^{(i)} and this
Q_2, and then apply (H) to (M', τ', Q' := Q^{(i)} ∪ Q_2), which contains all the primes (H) requires (q with ε a
q-th power in K divide f, so lie in Q_1). Take ℓ_i distinct from the earlier ones. Then in G_{ℓ_i}:
- 2-part: (δ_{k*})_2 = 1, so ℓ_i | n_k needs, at the 2-part, exactly k ≡ k* (mod 2^{A_i});
- q ∈ Q^{(i)}: ε_q = ω_q = 1, no condition on k;
- q ∉ Q^{(i)}, q | |G_{ℓ_i}|: ε generates the q-Sylow subgroup (by Lemma 4 or (H)), so ω_q ∈ ⟨ε_q²⟩ and the
 condition is a class of k modulo q^{v_q(R_i)}.
So ℓ_i | n_k iff k ≡ k* (mod 2^{A_i}) and k ≡ κ_i (mod R_i) for some κ_i, with R_i prime to P's odd part and to
R_1, …, R_{i−1}. By the Chinese remainder theorem there is k with k ≡ k* (mod 2^{max(A_i, v_2 P)}), k ≡ j (mod odd
part of P) and k ≡ κ_i (mod R_i) for all i; then k ≡ j (mod P) (since k* ≡ j mod P). Every ℓ_i divides n_k; put
p := ±ℓ_1 ⋯ ℓ_h ≡ a, (r, t) := σ(r_k, t_k), q := σn_k/p. Then (r, t) ≡ (r_0, t_0) and q ≡ ab·a^{−1} = b (mod m). □

**Corollary E (decision).** Under (NL), (Sat) and (H): I_L is solvable iff there are (j, σ) ∈ 𝒦 and k ≡ j (mod P)
with a ∈ ±⟨C(k)⟩; this is a finite computation (k matters modulo lcm(P, 2^{e_0}) by Theorem B). Without (H) the
procedure "check the condition; if it holds, search for a solution" is correct and halts on every unsolvable
instance; it halts on every instance if (H) holds. **CONDITIONAL on (H)** (only for termination on solvable instances).

So on the non-Lucas branches, as on the Lucas branches: size plays no role, odd primes never obstruct (modulo the
Artin-type input (H)), and the only obstruction is a 2-adic Kummer condition, now involving the pair (ε, ω) and the
2-adic class of the index k. The new feature compared with the Lucas branches is that odd primes can no longer be
handled by Lemma 2 of the companion package alone: a prime ℓ divides some term of (n_k) only if ω ∈ ⟨ε²⟩ in G_ℓ,
which is an Artin-type condition at all odd primes simultaneously.

## 4. Remarks

- Lucas branches as special cases. For pq = t (ω = 1) and pq = r (ω = −1) the element ω is a unit and Lemma 3
 fails (rank one); the companion package treats them unconditionally because there ℓ | n_k for
 some k is automatic for the relevant Frobenius classes.
- Why (H) and not unconditional. Unconditionally one cannot even show that a given admissible Frobenius class
 contains a prime dividing some n_k: this is the non-vanishing of a density of Moree–Stevenhagen type, known only
 under GRH.
- Example. d = 2, pq = r + 3t: g = 3 + √2, N(g) = 7, so (Sat) asks 2·7 | m. The first terms n_0, n_1, n_2, n_3 =
 1, 9, 53, 309 = 3·103 come from (r, t) = (1, 0), (3, 2), (17, 12), (99, 70).

## 5. Open

- Fixed multipliers (ω a unit not ±1): bookkeeping as in the companion Lucas branches, not written.
- Removing (Sat): ℓ-adic analysis at primes dividing 2d·N(g) that do not divide m.
- c ≠ 0, w ≠ 1, u, v ≠ 0 on the product × Pell stratum: not divisibility-type at all.
- An unconditional proof of (H) in the needed cases, or an unconditional decision procedure avoiding it.

## 6. Sources

- Companion repository packages ProductPellLucasBranches (Lemmas 2, 4, 5 adapted here), ThreeProductSystemsStrata,
 ProductPellBrauerManinAndDivisorClasses.
- A. Schinzel, Abelian binomials, power residues and exponential congruences, Acta Arith. 32 (1977) (QUOTED).
- H. W. Lenstra Jr., On Artin's conjecture and Euclid's algorithm in global fields, Invent. Math. 42 (1977).
- C. Hooley, On Artin's conjecture, J. reine angew. Math. 225 (1967).
- P. Moree, P. Stevenhagen, Prime divisors of the Lagarias sequence, J. Théor. Nombres Bordeaux 13 (2001).
- J. C. Lagarias, The set of primes dividing the Lucas numbers has density 2/3, Pacific J. Math. 118 (1985).
- A lower bound for the two-variable Artin conjecture and prime divisors of recurrence sequences, arXiv:1711.06410 (unconditional lower bounds; possibly relevant to removing (H), not used).
- Chebotarev, Dirichlet, Kummer theory, elementary divisors: QUOTED, standard.
