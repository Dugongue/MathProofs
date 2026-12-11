# Proofs: the window law for Robin-type criteria

Written proof, not independently audited.

## 0. Notation and inputs

σ(n) is the sum of divisors and γ is Euler's constant. Define

g(n) = e^γ log log n − σ(n)/n (n ≥ 3),
c_R = e^γ(2√2 − 4 − γ + log 4π).

Numerically, 2√2 − 4 − γ + log 4π = 2.828427 − 4 − 0.577216 + 2.531024 = 0.782235, and e^γ = 1.781072, so c_R = 1.39322… > 0.

θ = sup{Re ρ : ζ(ρ) = 0, 0 < Re ρ < 1}, and RH means θ = 1/2. A positive integer N is *colossally abundant* (CA) if, for some ε > 0, σ(N)/N^{1+ε} ≥ σ(n)/n^{1+ε} for all n ≥ 1.

The following results are used as proved in the cited sources.

- **(R) Ramanujan's conditional bound.** If RH holds, then limsup_{n→∞} (σ(n)/n − e^γ log log n)·√log n ≤ −c_R. Ramanujan, "Highly composite numbers", annotated edition by J.-L. Nicolas and G. Robin, Ramanujan J. 1 (1997). The constant is stated as above in Caveney–Nicolas–Sondow, arXiv 1211.6944.
- **(Ω) Robin's oscillation theorem.** If RH fails, then for every b with 1 − θ < b < 1/2, σ(n)/n − e^γ log log n = Ω₊((log n)^{−b}). Equivalently, there are c_b > 0 and infinitely many n with g(n) ≤ −c_b (log n)^{−b}. G. Robin, J. Math. Pures Appl. 63 (1984). Robin's statement carries an extra factor log log n, which only strengthens this form.
- **(Ω_CA)** The same holds with the infinitely many n taken to be colossally abundant. Robin's proof evaluates σ(N)/N at colossally abundant N, and Hexagon 2612.01228 uses (Ω_CA) explicitly in its converse direction. We use it only for the restriction to CA numbers, and name it as an input.
- **(U) Robin's unconditional bound.** σ(n)/n < e^γ log log n + 0.6483/log log n for all n ≥ 3. Robin (1984).

## 1. The window law

**Theorem 1.** Let S ⊆ ℕ be an infinite set. Suppose either that S contains all integers ≥ n₁ for some n₁ (case A), or that S contains all but finitely many CA numbers (case B). Let E: S → ℝ satisfy

(a) there is K with |E(n)| ≤ K (log n)^{−1/2} for all n ∈ S, n ≥ 3;
(b) liminf_{n∈S} E(n)√log n > −c_R.

In case A, RH holds if and only if g(n) + E(n) > 0 for all sufficiently large n ∈ S. In case B the same equivalence holds, given (Ω_CA).

*Proof.* (⇒) Assume RH. By (b), choose δ > 0 and n₂ such that E(n)√log n ≥ −c_R + 2δ for n ∈ S, n ≥ n₂. By (R), there is n₃ with σ(n)/n − e^γ log log n ≤ (−c_R + δ)/√log n for all n ≥ n₃, that is, g(n) ≥ (c_R − δ)/√log n. For n ∈ S with n ≥ max(n₂, n₃),

g(n) + E(n) ≥ (c_R − δ − c_R + 2δ)/√log n = δ/√log n > 0.

(⇐) Assume RH fails, so θ > 1/2. Fix b with 1 − θ < b < 1/2. By (Ω) in case A, or (Ω_CA) in case B, there are c_b > 0 and infinitely many n ∈ S with g(n) ≤ −c_b (log n)^{−b}. In case A, all but finitely many of the n given by (Ω) lie in S. For such n, (a) gives

g(n) + E(n) ≤ −c_b (log n)^{−b} + K (log n)^{−1/2} = (log n)^{−b}(−c_b + K (log n)^{b−1/2}),

which is negative once log n > (K/c_b)^{1/(1/2−b)}. So g + E fails to be positive infinitely often on S. ∎

## 2. Sharpness of the bottom edge

Define c*_S = liminf_{n∈S} g(n)√log n ∈ [−∞, +∞]. Under RH, (R) gives c*_S ≥ c_R > 0.

**Theorem 2.** Assume RH. Let E(n) = −C/√log n.
(i) If C < c*_S, then g(n) + E(n) > 0 for all sufficiently large n ∈ S.
(ii) If c*_S < ∞ and C > c*_S, then g(n) + E(n) < 0 for infinitely many n ∈ S, so the criterion is false.

Consequently, for C ∈ (c*_S, ∞) the criterion "g(n) − C/√log n > 0 eventually on S" is not equivalent to RH, because it is false under RH. It is also false if RH fails, by Theorem 1's (⇐) argument, since (a) holds. For C < c_R ≤ c*_S it is equivalent to RH.

*Proof.* (i) Pick C < C′ < c*_S. Eventually g(n)√log n > C′, so g(n) + E(n) > (C′ − C)/√log n > 0. (ii) Pick c*_S < C′ < C. Infinitely often g(n)√log n < C′, so g(n) + E(n) < (C′ − C)/√log n < 0. ∎

Where exactly c*_S lies in [c_R, ∞] is left open. Ramanujan's explicit formula for superior highly composite numbers expresses the oscillating part through a sum over zeros, which suggests c* < ∞, but we do not use this.

## 3. The top edge

**Proposition 3.** Condition (a) cannot be weakened to E(n) = O(1/log log n). With E(n) = 0.6483/log log n, the statement "g(n) + E(n) > 0 for all n ≥ 3" is true unconditionally by (U). It is therefore not equivalent to RH unless RH is a theorem, which is exactly what is unknown. More precisely, its truth does not depend on RH.

*Proof.* (U) is the inequality g(n) + 0.6483/log log n > 0. Moreover, E(n)·(log n)^{b} = 0.6483 (log n)^{b}/log log n → ∞ for every b > 0. The (⇐) argument of Theorem 1 therefore cannot run for any b, and condition (a) fails. ∎

So the window is bounded above by perturbations of size (log n)^{−1/2}, up to the factor K. Between (log n)^{−1/2} and (log n)^{−b} for b < 1/2, the (⇐) argument still runs for zeros with 1 − θ < b. This motivates the open question about an intermediate scale in the README.

## 4. Instances and new criteria

**Lagarias.** Let L(n) = H_n + e^{H_n} log H_n − σ(n), with H_n the n-th harmonic number. Use H_n = log n + γ + 1/(2n) + O(n^{−2}), e^{H_n} = e^γ n (1 + O(1/n)), and log H_n = log log n + γ/log n + O(1/log² n). These give

L(n)/n = g(n) + E_L(n), E_L(n) = e^γ γ/log n + O(1/log² n),

where the O also absorbs H_n/n and e^γ log log n · O(1/n). E_L satisfies (a). Its product with √log n tends to 0 > −c_R, so (b) holds. Theorem 1 gives the eventual form of Lagarias's criterion: RH ⇔ L(n) > 0 for all large n. Lagarias's criterion for all n follows by adding a finite check, which he carried out via Robin's n > 5040.

**Robin.** E = 0 gives the eventual form of Robin's criterion.

**Ramanujan.** E = −(c_R − δ)/√log n with 0 < δ < c_R satisfies (a) and (b). The criterion σ(n)/n < e^γ(log log n) − (c_R − δ)/√log n for all large n is therefore RH-equivalent.

**Hexagon 2612.01228.** Under RH, along CA numbers N, L(N) = N(g(N) + E_L(N)) ≥ N·(c_R − δ)/√log N → +∞. This is the growth that underlies the integer-part monotonicity. Under ¬RH, (Ω_CA) together with Theorem 1's (⇐) argument gives L(N)/N ≤ −(c_b/2)(log N)^{−b} infinitely often, so L(N) is unbounded below on CA numbers, as stated there. The monotonicity statement itself needs the paper's control of consecutive CA numbers and is not reproduced here.

**Corollary 4 (new criteria).**
1. RH ⇔ σ(n) < e^γ n log log n − C n/√log n for all large n, for any fixed 0 ≤ C < c_R. Take E = −C/√log n.
2. RH ⇔ L(n) > C n/√log n for all large n, for any fixed 0 ≤ C < c_R. Take E = E_L − C/√log n, so that liminf E√log n = −C > −c_R.
3. Under (Ω_CA), both hold with n restricted to CA numbers.

**Corollary 5 (hierarchy collapse).** Let E be uniformly computable, as all the E above are. Strict inequality between computable reals is Σ⁰₁, so each window criterion ∃n₀ ∀n ≥ n₀ (g(n) + E(n) > 0) is syntactically Σ⁰₃. It is Σ⁰₂ when the inner comparison is decidable, for example for rational perturbations once e^γ is handled by interval arithmetic away from equality. Theorem 1 shows it is equivalent to RH, which is Π⁰₁ (Davis–Matiyasevich–Robinson; also via Lagarias's criterion with explicit error terms). The proof of Theorem 1 does not produce n₀ effectively, because (R) is ineffective as stated.
