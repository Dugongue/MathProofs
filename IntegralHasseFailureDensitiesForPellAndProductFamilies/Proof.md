# How often does the integral Hasse principle fail? Pell, product × Pell and quadric families

Written proof, not independently audited.

## 0. Question and summary

For a family of integral models X_θ, the parameter θ ranges over a box. Among the θ with X_θ(A_Z) ≠ ∅ (everywhere locally solvable), what proportion has X_θ(Z) = ∅? And does the integral Brauer–Manin obstruction account for the failures? This is asked here for the families that carry the worst-case hardness of the bilinear (Manin) problems: Pell-type conics x² − by² = a, the product × Pell stratum of three-product systems, and quadric families.

| Family, distribution | relative failure density | failures Brauer–Manin? | status |
|---|---|---|---|
| x² − by² = a, b fixed, \|a\| ≤ A | → 0 | yes (all) | KNOWN (Bernays; Clark–Pollack–Rouse–Thompson) + Harari |
| x² − by² = −1, b squarefree ≤ B | → α = ∏_{j odd}(1 − 2^{−j}) ≈ 0.419 | yes (all) | PROVED from KNOWN (Koymans–Pagano, Harari) |
| x² − by² = a, (a, b) in a box | conjecturally → 0 | yes (all) | CONJECTURE; PROVED for each fixed bound on b |
| product × Pell I_e(a, m), m ≤ X, a a uniform unit mod m | → (1 − 4^{−e})/12 for e ≥ 2 (5/64 for e = 2) | yes for the mod-8 and mod-16 parts (quaternion, resp. descent–Brauer–Manin) | PROVED from earlier packages |
| ternary ax² + by² + cz² = n, n fixed | → 0 | yes (all) | KNOWN (Mitankin; Santens) |
| definite rank 5, x² + b·(4 squares) = A, b ≥ A^{1/2+δ} | → 1 | no (Br = Br₀) | PROVED (companion package DefiniteQuadricFamiliesOnAverage) |

So positive-density integral Brauer–Manin obstructions do occur in the Manin families: on the negative-Pell slice, and in the product × Pell stratum. In full two-parameter families they are expected to have density zero. The only family with failure density 1 is the definite one, whose failures are not Brauer–Manin.

## 1. Every failure in the Pell family is Brauer–Manin (KNOWN)

Let b > 0 be a non-square and a ≠ 0, and let 𝒳_{a,b} = Spec Z[x, y]/(x² − by² − a). The generic fibre is a torsor under the norm-one torus T = R¹_{Q(√b)/Q} G_m. If 𝒳_{a,b}(A_Z) ≠ ∅, the generic fibre has points everywhere locally, hence a rational point (Hasse–Minkowski for conics), so it is a trivial torsor. By Harari's theorem on strong approximation with Brauer–Manin obstruction for tori (Harari 2008), made explicit with a finite subgroup by Wei–Xu (2012, 2016), 𝒳_{a,b}(Z) ≠ ∅ iff 𝒳_{a,b}(A_Z)^{Br₁} ≠ ∅. Hence every integral Hasse failure of x² − by² = a is an integral Brauer–Manin obstruction from Br₁. ∎

## 2. Fixed b: density zero (KNOWN)

**Theorem 2.1 (KNOWN).** Fix a non-square b > 0. Among the integers 1 ≤ |a| ≤ A for which x² − by² = a is everywhere locally solvable, all but o(A/√(log A)) are globally solvable. Their total number is ≍ A/√(log A).

*Source.* Locally solvable is the same as represented by some form in the genus of the principal form x² − by². Bernays (1912) proved that almost all integers represented by a genus are represented by every form in the genus; see also the Near Hasse Principle of Clark–Pollack–Rouse–Thompson.

*Sketch of a direct argument, with a rate.* Restrict to a coprime to 2b. Let G = Pic⁺(Z[√b]) (narrow) and H = 2G. Local solvability gives an invertible ideal 𝔞₀ of norm |a| whose class lies in t_a + H, where t_a is the sign class (genus theory). Swapping a prime 𝔭 ‖ 𝔞₀ for its conjugate changes the class by ∓2[𝔭] ∈ H. If, for every u ∈ H, a has at least |H| distinct primes p ‖ a whose prime ideals have 2[𝔭] = ±u, then subset sums reach every element of H, and some ideal of norm |a| is narrowly principal with the right sign. By Chebotarev in the ring class field, the primes with 2[𝔭] = ±u have Dirichlet density ≥ 1/(2|H|). An upper-bound sieve for integers whose prime factors avoid a set of positive density (Halberstam–Richert or Shiu type) then bounds the exceptions by O_b(A (log A)^{−1/2−1/(2|H|)}(log log A)^{|H|}). ∎

## 3. The negative-Pell slice: density α

**Lemma 3.1.** For squarefree b > 1, x² − by² = −1 is solvable over R and over every Z_p iff b ∈ 𝒟, i.e. every odd prime factor of b is ≡ 1 (mod 4).

*Proof.* Necessity: if p | b with p ≡ 3 (mod 4), then x² ≡ −1 (mod p) is impossible. Sufficiency: at p ∤ 2b, the reduction is a smooth conic with an affine F_p-point, which lifts by Hensel. At odd p | b, take y = 0 and x = √−1 ∈ Z_p. At p = 2: if b ≡ 1 (mod 8), take x = 0 and y = 1/√b ∈ Z_2. If b ≡ 5 (mod 8), (x, y) = (2, 1) solves the equation mod 8, and ∂/∂y = −2by has 2-adic valuation 1, so Hensel applies. If b = 2c with c ≡ 1 (mod 4), take x and y odd: x² − 2cy² ≡ 1 − 2 ≡ −1 (mod 8), and ∂/∂x = 2x has valuation 1. ∎

**Theorem 3.2 (PROVED from KNOWN).** Among squarefree b ≤ B for which x² − by² = −1 is everywhere locally solvable, the proportion without an integer solution tends to α = ∏_{j odd}(1 − 2^{−j}) ≈ 0.4194. Every such failure is an integral Brauer–Manin obstruction.

*Proof.* By Lemma 3.1, the locally solvable squarefree b are exactly 𝒟. Koymans–Pagano (arXiv:2201.13424) prove |𝒟⁻(B)|/|𝒟(B)| → 1 − α, where 𝒟⁻ is the set of b ∈ 𝒟 with a solution. The Brauer–Manin statement is §1. ∎

*Remark 3.3.* So the integral Brauer–Manin obstruction occurs with positive relative density in a one-parameter Manin family. The obstruction lives in the 2-primary part of the narrow class group: c_∞ ∈ (Cl⁺)²[2]. The density α is the probability, in Stevenhagen's model, that this class is non-trivial.

## 4. The two-parameter Pell box

**Proposition 4.1 (PROVED from KNOWN).** For every fixed B₀, as A → ∞ the relative failure density among locally solvable (a, b) with |a| ≤ A and b ≤ B₀ non-square tends to 0.

*Proof.* Apply Theorem 2.1 to each of the finitely many non-square b ≤ B₀; each locally solvable set has size ≍_b A/√(log A). (Square b, where the conic splits, are excluded. They are a different Hasse problem, a divisor problem.) ∎

**Conjecture 4.2.** Uniformly in the box, with M = min(A, B) → ∞, the relative failure density tends to 0.

*Evidence and obstruction.* In the argument of §2 the relevant group is H = 2Pic⁺(Z[√b]), not Pic⁺. Its 2-part has the 4-rank, which is bounded on average (Fouvry–Klüners), and its odd part is the odd class group, bounded on average under Cohen–Lenstra. A typical locally solvable a has about (1/2) log log A split prime factors, which tends to infinity, so the covering argument should go through for almost every b. A proof needs (i) that |H| is small for most b, which is a Cohen–Lenstra–Hooley type statement about real quadratic orders and is open, and (ii) Chebotarev in ring class fields uniformly in b. The announced ExtendedRiemannHypothesis would give (ii) for primes above (log b)^{2+ε}. Statement (i) is the real gap. The a = −1 slice shows the conjecture is false on thin slices.

## 5. Product × Pell: positive density, explained by Brauer–Manin and descent

The family (from earlier packages of this project on three-product systems) is

  I_e(a, m):  p·q = r,  r² − 2t² = 1,  2^e ‖ t,  p ≡ a (mod m),

with unknowns p, q, r, t ∈ Z and parameters m ≥ 1, gcd(a, m) = 1, e ≥ 0. The earlier package ProductPellBrauerManinAndDivisorClasses (Theorem B) shows that I_e(a, m) is everywhere locally solvable and is solvable iff e ≤ 1 or a ≡ ±1 (mod gcd(m, 2^{e+2})).

**Distribution.** m uniform in [1, X], then a uniform in (Z/mZ)^×.

**Theorem 5.1 (PROVED from the earlier complete decision).** For e ≥ 2 the proportion of instances of I_e with no integer solution tends, as X → ∞, to

  f_e = (1 − 4^{−e})/12,

so f_2 = 5/64 and f_e ↑ 1/12. For e ≤ 1 it is 0. Every instance is locally solvable, so these are integral Hasse failures of positive density.

*Proof.* Let j = v_2(m) and i = min(j, e + 2), so gcd(m, 2^{e+2}) = 2^i. The reduction (Z/m)^× → (Z/2^i)^× is onto and pushes the uniform measure forward to the uniform measure. The set {±1} is all of (Z/2^i)^× for i ≤ 2, and 2 of the 2^{i−1} units for i ≥ 3. So, given j, the failure probability is 0 for i ≤ 2 and 1 − 2^{2−i} for i ≥ 3. As X → ∞, Pr[v_2(m) = j] → 2^{−j−1}. Hence

  f_e = Σ_{j=3}^{e+1} 2^{−j−1}(1 − 2^{2−j}) + 2^{−(e+2)}(1 − 2^{−e}).

Using Σ_{j=3}^{e+1} 2^{−j−1} = 1/8 − 2^{−e−2} and Σ_{j=3}^{e+1} 2^{1−2j} = (1/24)(1 − 4^{1−e}), this is 1/8 − 1/24 + (1/6)4^{−e} − (1/4)4^{−e} = (1 − 4^{−e})/12. ∎

**Corollary 5.2 (which failures are Brauer–Manin).** In the variant with 4 | t (that is, e ≥ 2 free), the instance is solvable iff a ≡ ±1 (mod gcd(m, 16)), and the failure density is 5/64. Of this:
- density 4/64 comes from 8 | m and a ≡ ±3 (mod 8). These are integral Brauer–Manin obstructions from the quaternion algebras (r + 1, p), (−1, r + 1), (−2, p), shown in ProductPellBrauerManinAndDivisorClasses (Theorem A), and the class (r + 1, p) is transcendental (ProductPellOrderFourDescentObstruction);
- density 1/64 comes from 16 | m and a ≡ ±7 (mod 16). These are descent–Brauer–Manin obstructions, from an order-4 class on the two μ₂-torsors (ProductPellOrderFourDescentObstruction, row 2).

Whether the mod-16 failures are already Brauer–Manin on the original surface is open (earlier package). For the family I_e with e ≥ 3, the failures at levels 2^{e+2} > 16 have only a sketched explanation (earlier package, row 5).

*Proof.* "Solvable iff a ≡ ±1 (mod gcd(m, 16))" is the e = 2 case of Theorem B (the least restrictive e ≥ 2). Pr[8 | m, a ≡ ±3 mod 8] = (1/8)(1/2), and Pr[16 | m, a ≡ ±7 mod 16] = (1/16)(1/4). ∎

*Remark 5.3.* Here the failure density is positive in a two-parameter family. The mechanism is a reciprocity law on the prime divisors of the Pell sequence: with 4 | t, every divisor of r is ≡ ±1 (mod 16). Such a law depends only on the 2-adic class of a, not on any class group. That is why it survives averaging, while the class-group obstructions of §4 are expected to average out.

## 6. Self-check (adversarial)

- *§1.* Harari's theorem concerns strong approximation for tori and their torsors, with the Brauer–Manin set computed with the archimedean component modulo connected components. That is exactly the integral Hasse statement for the model 𝒳_{a,b} over Z. It is cited, not re-derived.
- *§3.* Koymans–Pagano order by b (the radicand); their footnote states that both orderings work. Lemma 3.1 was checked at 2 in all three residue cases.
- *§5.* The uniform-unit distribution is a choice. With a uniform in [1, m] subject to gcd(a, m) = 1 it is the same. With (a, m) uniform in a square and then conditioned on coprimality, the 2-adic distribution of m is reweighted by φ(m)/m, which halves the weight of even m. The density changes but stays positive.
- *§2 sketch.* The direct argument is a sketch, given for the rate. The statement itself rests on Bernays and Clark–Pollack–Rouse–Thompson.
- *Weakest step.* §5 inherits the complete decision (Theorem B) of the earlier package, a written proof not independently audited. The Brauer–Manin attributions in Corollary 5.2 are inherited the same way.

## 7. Open questions

1. Conjecture 4.2: density zero in the two-parameter Pell box, and its link to Cohen–Lenstra–Hooley statistics for real quadratic orders.
2. Failure density for I_e in the general product × Pell stratum (general d in r² − dt² = 1). The reciprocity laws there involve Kummer fields of non-abelian type.
3. Is there a Manin family with integral Brauer–Manin failure density in (0, 1) that is not explained by a 2-adic reciprocity law or a 2-part of a class group?

## References

P. Bernays, dissertation, Göttingen (1912). P. L. Clark, P. Pollack, J. Rouse, K. Thompson, Densities of integer sets represented by quadratic forms. D. Harari, Le défaut d'approximation forte pour les groupes algébriques commutatifs, Algebra Number Theory 2 (2008). D. Wei, F. Xu, Integral points for multi-norm tori, Proc. LMS (2012); Integral points for groups of multiplicative type, arXiv:1004.2613. J.-L. Colliot-Thélène, F. Xu, Compositio Math. 145 (2009). P. Koymans, C. Pagano, On Stevenhagen's conjecture, arXiv:2201.13424. É. Fouvry, J. Klüners, Ann. of Math. 172 (2010). P. Stevenhagen (1993). V. Mitankin, Failures of the integral Hasse principle for affine quadric surfaces, J. LMS 95 (2017), arXiv:1604.08510. T. Santens, Integral points on affine quadric surfaces, JTNB (2022), arXiv:2010.11763. H. Cohen, H. W. Lenstra; C. Hooley (regulators of real quadratic fields). Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
