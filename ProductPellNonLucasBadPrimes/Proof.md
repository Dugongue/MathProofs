# Product × Pell, non-Lucas branches without the saturation assumption: proofs

**Status: written proof, not independently audited.**

## 0. Setting

We continue `ProductPellNonLucasBranches` (abbreviated NLB) and keep its notation:

    I_L(d; m; a, b, r_0, t_0):   pq = αr + βt,   r² − dt² = 1,   (p, q, r, t) ≡ (a, b, r_0, t_0) (mod m),   gcd(ab, m) = 1,

with:
- K = Q(√d), ε > 1 the fundamental unit of the Pell order, r_k + t_k√d = ε^k;
- g = β + α√d, ω = g′/g, and n_k = αr_k + βt_k, so that 2√d·n_k = gε^{−k}(ε^{2k} − ω) (NLB (0.1));
- (NL): (g) ≠ (g′). Then n_k ≠ 0 for all k;
- 𝒦, P, C(k), e_0 and hypothesis (H) are as in NLB.

NLB assumed

    (Sat)   every prime dividing 2d·N(g) divides m.

Here (Sat) is dropped. Call a prime ℓ *bad* if ℓ | 2d·N(g) and ℓ ∤ m. Call it *good* if ℓ ∤ 2d·N(g)·m.

Primes dividing m never divide p or q: these are units modulo m. For (j, σ) ∈ 𝒦 and k ≡ j (mod P), n_k ≡ σab is also a unit modulo m. So every prime factor of p and q is good or bad.

## 1. Valuations at bad primes are periodic

**Lemma 1.** Let ℓ be any prime and s ≥ 0. The set Z_{ℓ,s} := {k ∈ Z : v_ℓ(n_k) ≥ s} is a union of residue classes modulo a computable period Π_{ℓ,s}. It is either empty, all of Z, or a single class modulo the order of ε² in (O_λ/λ^{s′})^* for a suitable s′.

*Proof.* Fix a prime λ | ℓ of the ring of integers of K, with ramification index e_λ. Since n_k ∈ Z, v_ℓ(n_k) = v_λ(n_k)/e_λ. Since ε is a unit,

    v_λ(n_k) = v_λ(gε^{2k} − g′) − v_λ(2√d).

There are two cases.

- If v_λ(g) ≠ v_λ(g′), then v_λ(gε^{2k} − g′) = min(v_λ(g), v_λ(g′)) for every k. So Z_{ℓ,s} is ∅ or Z.
- If v_λ(g) = v_λ(g′) = v, then ω is a λ-unit and v_λ(gε^{2k} − g′) = v + v_λ(ε^{2k} − ω). Then v_λ(n_k) ≥ e_λ s iff ε^{2k} ≡ ω (mod λ^{s′}), with s′ = e_λ s − v + v_λ(2√d). If s′ ≤ 0 this holds for all k. Otherwise the solution set in k of ε^{2k} ≡ ω in the finite group (O_λ/λ^{s′})^* is empty or one class modulo the order of ε² there.

All of these quantities are computed by finite residue arithmetic. ∎

For a bad prime ℓ, let o_ℓ be the order of ℓ in (Z/m)^*. Put

    Bad(k) := { ∏_{ℓ bad} ℓ^{x_ℓ} mod m : 0 ≤ x_ℓ ≤ min(v_ℓ(n_k), o_ℓ − 1) } ⊂ (Z/m)^*.

By Lemma 1, Bad(k) depends only on k modulo Π := lcm{ Π_{ℓ,s} : ℓ bad, s ≤ o_ℓ }, which is computable. Raising x_ℓ beyond o_ℓ − 1 does not create new residues, so Bad(k) is exactly the set of residues of divisors of n_k supported on bad primes.

## 2. Necessity (unconditional)

**Theorem A′.** Assume (NL), but not (Sat). If I_L has a solution, then there are (j, σ) ∈ 𝒦 and k ≡ j (mod P) with

    a ∈ ±⟨C(k)⟩ · Bad(k).                                                   (★)

Condition (★) depends only on k modulo lcm(P, 2^{e_0}, Π), so it is a finite computation. If it fails for every admissible k, I_L is unsolvable.

*Proof.* Take a solution (p, q, σr_k, σt_k) with k ≡ j (mod P). Then p | σn_k ≠ 0, and every prime factor of p is good or bad.

- For a good prime ℓ | p, Lemma 1 of NLB gives ε^{2k} = ω in G_ℓ. So the class of ℓ mod m is in C(k).
- The bad part of p is a divisor of n_k supported on bad primes, so its residue is in Bad(k).

Hence a ≡ p ∈ ±⟨C(k)⟩·Bad(k). For the periodicity: C(k) depends on k mod 2^{e_0} by Theorem B of NLB, and Bad(k) on k mod Π by Lemma 1. ∎

Under (Sat) there are no bad primes, Bad(k) = {1}, and Theorem A′ is Theorem A of NLB.

## 3. Sufficiency

**Theorem D′ (conditional on (H)).** Assume (NL) and (H). If (★) holds for some (j, σ) ∈ 𝒦 and some k* ≡ j (mod P), then I_L is solvable.

*Proof.* Write a = ±c·β_0 with c ∈ ⟨C(k*)⟩ and β_0 = ∏ ℓ^{x_ℓ} ∈ Bad(k*), where 0 ≤ x_ℓ ≤ v_ℓ(n_{k*}).

Run the proof of Theorem D of NLB for the class c with three changes.

1. Add to the set Q_1 every odd prime dividing Π. Lemma 4 of NLB then forces ε and ω to have trivial q-component in G_{ℓ_i} for these q, so the good primes ℓ_i impose no condition on k modulo the odd part of Π.
2. Add every bad prime ℓ to Q′ in (H) and choose ℓ_i ∤ 2dN(g)m. This is possible because (H) and Lemma 4 of NLB provide infinitely many primes in each class.
3. In the final Chinese remainder step, also require k ≡ k* (mod Π).

All odd moduli R_i are prime to P, Π and to each other (their prime factors avoid Q^{(i)} ⊇ Q_1). The 2-power conditions are all congruences to the single class of k*, modulo 2^{max(A_i, v_2 P, v_2 Π)}. So such a k exists.

For this k:
- each ℓ_i divides n_k (NLB, proof of Theorem D);
- v_ℓ(n_k) ≥ x_ℓ for each bad ℓ, because Z_{ℓ,x_ℓ} is a union of classes modulo Π containing k*;
- k ≡ j (mod P).

Put p := ±ℓ_1⋯ℓ_h·∏ ℓ^{x_ℓ} ≡ a (mod m), (r, t) := σ(r_k, t_k), q := σn_k/p. Then q ≡ σ·σab·a^{−1} = b (mod m). ∎

**Corollary E′ (decision without (Sat)).** Under (NL), I_L is solvable iff (★) holds for some admissible k. This is conditional on (H) in the direction "(★) implies solvable". The procedure is:

1. test (★) over k mod lcm(P, 2^{e_0}, Π);
2. if it holds, search for a solution.

It is correct on every instance and halts on every unsolvable instance unconditionally. It halts everywhere under (H).

**Theorem F (unconditional sufficiency when good primes are not needed).** Assume (NL). If for some (j, σ) ∈ 𝒦 and k* ≡ j (mod P) we have a ∈ ±Bad(k*), then I_L is solvable, with no hypothesis.

*Proof.* Take k = k* and p = ±∏ ℓ^{x_ℓ}, which divides n_{k*}. Then q := σn_{k*}/p ≡ b as above. ∎

In particular a = ±1 is always realised when 𝒦 ≠ ∅. More usefully, when the bad primes generate (Z/m)^* modulo ±1 and their valuations along a class are unbounded, every a is reached unconditionally. Lemma 1 shows that unbounded valuations occur exactly when v_λ(g) = v_λ(g′) and ω ∈ the closure of ⟨ε²⟩ in O_λ^*.

## 4. Example

Take d = 2 and pq = r + 3t, so g = 3 + √2, N(g) = 7, and 2d·N(g) = 28.

Take m = 3. The bad primes are 2 and 7. Since 7 = λλ′ splits with (g) = λ, Lemma 1 gives v_7(n_k) = min(1, 0) = 0 for all k: 7 never divides n_k.

At 2, with ε = 3 + 2√2, every r_k is odd and every t_k is even. So every n_k = r_k + 3t_k is odd (n_0, n_1, n_2, n_3 = 1, 9, 53, 309), and Bad(k) = {1}.

So for m = 3 the criterion is exactly Theorem A of NLB, now without needing 2·7 | m. Note that 3 | n_1, so k ≡ 1 is excluded by 𝒦 whenever gcd(ab, 3) = 1.

## 5. Status

- Proved: Lemma 1, Theorem A′, Theorem F.
- Conditional on (H): Theorem D′ and Corollary E′, exactly as in NLB.
- Used from NLB: Lemmas 1–4 and Theorems A, B, D.
- Still open:
  - (H) unconditionally;
  - fixed multipliers (ω a unit other than ±1);
  - c ≠ 0 and u, v ≠ 0.
