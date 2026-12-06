# The dual-number cube: multiplier systems, a prime-scaling criterion, and impossibility of the visibility relation for pendant-chain and path-tree gadgets

**Verdict.** No proof that VIS is undefinable in general. PROVED: (i) an exact description of which vertexwise multiplications by elements of Z[ε] take solutions to solutions (Lemma M); (ii) an exact criterion for when a solution survives multiplying the scalar parts of a set S of vertices by a new prime, which is linear algebra over Q (Theorem B); (iii) VIS is not definable by any gadget in which v reaches a nonzero hyperedge through a pendant chain that avoids r (Theorem D); (iv) VIS is not definable by any tree gadget in which the inner vertices of the v–r path have no branches (Theorem F). Every argument breaks at the same place: the vertex v (or the chain from it) lies in two nonzero hyperedges whose slope sums σ_e = c_e/N_e differ. A cycle of nonzero hyperedges through v, as in a frame, is the minimal configuration of this kind, so a VIS gadget must contain one (Section 6).

---

## 0. Setting and the target relation

A vector is w = (n_w, b_w) = n_w + b_w ε, ε² = 0, and T(x, y, z) = ℓ(xyz) with ℓ(n + bε) = b. Instances are tripartite: each vertex has a fixed slot. Vertices are *free*, *registers* (on a line {(s, μ_r) : s ∈ Z}, μ_r ≠ 0 fixed; θ_r = μ_r/s) or *pins* (constant vectors). For a hyperedge e, put W_e = ∏_{w∈e} w = (N_e, c_e), so N_e is the product of the scalar parts and c_e the label. When N_e ≠ 0, σ_e := c_e/N_e = Σ_{w∈e} θ_w (slope identity (S)). For a vector w with n_w ≠ 0, θ_w = b_w/n_w and D(θ) is the reduced denominator. Write σ(n, b) = (n, −b) (conjugation) and c(w) for the content.

**Target.** A *VIS gadget* is an instance with a distinguished free vertex v and a register r (type μ) such that
- (soundness) every solution in which v is primitive has s_r = ±n_v;
- (completeness) for every primitive v with n_v ≠ 0 there is a solution extending v.

This is exactly what the c.e.-completeness criterion (VIS ⇒ c.e.-complete) uses, since it is applied only to primitive frame vertices. All impossibility results below produce, from one solution, a second solution in which v is primitive, r is unchanged and D(θ_v) has changed.

---

## 1. Multiplier systems (exact)

**Lemma M. PROVED.** Let {w} be an integer solution and let u_w ∈ Z[ε] be given for every vertex, with u_w = 1 on pins of nonzero scalar part and, on registers r = (s, μ), u_r = (m_r, μ(1 − m_r)/s) (integral, i.e. s | μ(m_r − 1)). Then {w u_w} is a solution iff for every hyperedge e

∏_{w∈e} u_w ∈ 1 + Z · σ(W_e)/c(W_e)   (no condition if W_e = 0).

The register and pin conditions are the same statement, with the constraint vector W = r (a line through r in the ε-direction) or W = the pin: u_r ∈ 1 + Zσ(r)/c(r), u_pin = 1.

*Proof.* T(e') = ℓ(∏ w u_w) = ℓ(W_e U_e) with U_e = ∏ u_w = (M, A). ℓ(W_e U_e) = N_e A + c_e M, which equals c_e iff N_e A + c_e(M − 1) = 0, i.e. (M − 1, A) ∈ Q(N_e, −c_e) ∩ Z² = Z(N_e, −c_e)/gcd(N_e, c_e). Registers: (s, μ)(m, a) = (sm, sa + μm) has ε-part μ iff a = μ(1 − m)/s, and then u_r − 1 = ((m − 1)/s)(s, −μ). Pins: (n₀, b₀)(m, a) = (n₀, b₀) with n₀ ≠ 0 forces m = 1, a = 0. ∎

In slopes, u_w = (m_w, a_w) sends θ_w to θ_w + a_w/m_w and n_w to m_w n_w. A label-0 hyperedge asks Σ a_w/m_w = 0, and a nonzero one asks M_e ≡ 1 (mod N_e/c(W_e)) and Σ a_w/m_w = σ_e(1/M_e − 1).

---

## 2. The prime-scaling criterion

**Definition.** Fix a solution. A pair (S, ζ) with S a set of free vertices and registers and ζ : S → Q is *admissible* if
1. every hyperedge e meeting S has N_e ≠ 0;
2. every label-0 hyperedge has Σ_{w∈e∩S} ζ_w = 0;
3. every nonzero hyperedge meets S in at most one vertex w, and then ζ_w = σ_e;
4. every register r ∈ S has ζ_r = θ_r = μ_r/s_r.

**Theorem B. PROVED.** (a) If (S, ζ) is admissible, let K be the lcm of the denominators of the n_w ζ_w (w ∈ S). For every integer m ≡ 1 (mod K) the vectors

w' = w · (m, (1 − m)ζ_w) = (m n_w, m b_w + (1 − m) n_w ζ_w)  (w ∈ S),  w' = w  (w ∉ S)

form a solution: θ'_w = θ_w − (1 − 1/m)ζ_w and n'_w = m n_w on S. If moreover m is a prime with m ≡ 1 (mod K n_v) not dividing the numerator of n_v ζ_v, and v ∈ S, ζ_v ≠ 0, then v' is primitive and D(θ'_v) = m D(θ_v).

(b) Conversely, let S be a set of free vertices and registers such that, for infinitely many primes m, there is a solution with n'_w = m n_w on S and n'_w = n_w off S, and with all N_e ≠ 0 on hyperedges meeting S. Then some ζ makes (S, ζ) admissible.

*Proof.* (a) Integrality is the choice of m. With u_w = (m, (1 − m)ζ_w), the product over the k = |e ∩ S| factors is U_e = (m^k, m^{k−1}(1 − m)Z_e), Z_e = Σ_{e∩S} ζ. Then ℓ(W_e U_e) = c_e iff N_e m^{k−1}(1 − m)Z_e = c_e(1 − m^k). For k = 0 this holds. For c_e = 0 it says Z_e = 0. For c_e ≠ 0 and k = 1 it says ζ_w = σ_e. Registers: u_r is of the form in Lemma M iff ζ_r = μ/s. For v: θ'_v = (θ_v − ζ_v) + ζ_v/m, where the first term is m-integral and the second has m-adic valuation −1, so m | D(θ'_v) and m ∤ D(θ_v). Primitivity: modulo m, b'_v ≡ n_v ζ_v ≢ 0. Modulo a prime p | n_v, b'_v ≡ m b_v, because (m − 1) n_v ζ_v ≡ 0 (mod p) when n_v K | m − 1. Neither is 0 mod p.

(b) By Lemma 1 of the slope note (`SlopeCoordinates.md`), a nonzero hyperedge cannot contain two vertices whose scalar parts are divisible by m once m ∤ c_e. So k_e ≤ 1 on nonzero hyperedges. Proposition 3 (lattice criterion) says the new scalar parts n' are realisable iff γ(n') ∈ L(n'). Since gcd(m, n_w) = 1, (1/(m n_w))Z = (1/n_w)Z + (1/m)Z, so L(n') = L(n) + (1/m)M_S Z^S with M_S the incidence columns of the free vertices of S. A direct computation gives γ(n') = γ(n) + (1/m − 1)ξ, where ξ_e = σ_e·[c_e ≠ 0, k_e = 1] − Σ_{registers r ∈ e∩S} θ_r (the first term from c_e/(N_e m) − c_e/N_e, the second from μ_r/(m s_r) − μ_r/s_r). Since γ(n) ∈ L(n), solvability is equivalent to: ∃ z ∈ Z^S with (1/m − 1)ξ − (1/m)M_S z ∈ L(n). L(n) is m-integral, so ξ ≡ M_S z (mod m) is necessary. If ξ ∉ span_Q(M_S), some maximal minor of [M_S | ξ] exceeding rank M_S is a nonzero integer, and it survives modulo all but finitely many m. Hence ξ = M_S ζ for a rational ζ, and conditions 2–4 are this equation written out per hyperedge. Condition 3 for a nonzero e with its one S-vertex w is (M_S ζ)_e = σ_e. ∎

**Corollary B′ (necessary condition for VIS). PROVED.** In every solution of a VIS gadget (with v primitive and N_e ≠ 0 where needed), no admissible (S, ζ) has v ∈ S, ζ_v ≠ 0, r ∉ S. Also no admissible (S, ζ) has r ∈ S and ζ_v = 0, since then r changes and v does not. *Proof.* Theorem B(a) gives a solution with v' primitive, D(θ'_v) = m D(θ_v) and s unchanged (respectively s' = ms with v unchanged). ∎

So a VIS gadget must make v *rigid*: every admissible pair either has ζ_v = 0 and avoids r, or puts ζ_v ≠ 0 and r ∈ S with ζ_r = θ_r.

---

## 3. Two reductions

**Lemma C (pruning at v). PROVED.** Suppose the hyperedges at v split as E_up ∪ E_down, where removing v disconnects the hyperedges of E_down (and everything reachable from them without passing through v) from r. Let G_up be the gadget without the E_down part. Then G is a VIS gadget iff G_up is.
*Proof.* G_up has more solutions, so completeness passes from G to G_up. For soundness, take a solution of G_up with v primitive. By completeness of G, there is a solution of G with the same v. Its E_down part involves no vertex of G_up except v, so it can be combined with the given G_up solution. The resulting G-solution has the same s, so s = ±n_v. ∎

**Lemma Z (vacuous label-0 hyperedges). PROVED.** A label-0 hyperedge containing a vertex of scalar part 0 is either *vacuous* (it contains the zero vector, or at least two vertices of scalar part 0, and then T = 0 identically) or forces n_y n_z = 0 for the other two vertices, which makes it vacuous again. A label-c hyperedge, c ≠ 0, with n_x = 0 reads b_x n_y n_z = c, so |n_y| ≤ |c|.
*Proof.* With n_x = 0, T = n_y n_z b_x. ∎

---

## 4. Pendant chains

**Theorem D. PROVED.** Let G be an instance with distinguished free vertex v and register r. Suppose there are free vertices v = w₀, w₁, …, w_{j−1} (all ≠ r) and hyperedges e₁, …, e_j such that
- e_i has label 0 and contains w_{i−1} and w_i, with no other w's (1 ≤ i ≤ j − 1);
- e_j has label c ≠ 0 and contains w_{j−1};
- each w_i with 1 ≤ i ≤ j − 1 lies in no hyperedge other than e_i and e_{i+1}, and v lies in no hyperedge other than e₁ (or e_j if j = 1), after pruning by Lemma C;
- for some primitive v the instance has a solution with nonzero scalar parts on e₁, …, e_j.
Then G is not a VIS gadget.

*Proof.* Take S = {w₀, …, w_{j−1}}, ζ_{w_{j−1}} = σ_{e_j} and ζ_{w_{i−1}} = −ζ_{w_i}, i.e. ζ_{w_i} = (−1)^{j−1−i}σ_{e_j}. The only hyperedges meeting S are e₁, …, e_j. Each label-0 e_i meets S in {w_{i−1}, w_i}, with sum 0. The hyperedge e_j meets S only in w_{j−1}, with value σ_{e_j}. S contains no register. So (S, ζ) is admissible, ζ_v = ±σ_{e_j} ≠ 0 and r ∉ S. Corollary B′ applies. If pruning was used, Lemma C transfers the conclusion to G. ∎

**Worked example (j = 1).** Pin π = (1, 0) in slot 1, v in slot 2, register r = (s, 1) in slot 3, one hyperedge with label 1: T(π, v, r) = n_v + b_v s = 1. The solution v = (3, −1), s = 2 has σ = 1/6 and n_v ζ_v = 1/2, so K = 2 and m ≡ 1 (mod 6). Take m = 7: v' = (21, −7 + (−6)(1/2)) = (21, −10). Then 21 + (−10)(2) = 1. So v' = (21, −10) is primitive, with D = 21, and s is still 2. (m = 5 also works for the hyperedge alone: v' = (15, −7), 15 − 14 = 1.)

**Worked example (j = 2).** e₁ = (v, w₁, π) with label 0, so θ_{w₁} = −θ_v. e₂ = (π, w₁, r) with label 5 and r = (s, 1). Solution: v = (3, −1), w₁ = (3, 1), s = 2 (3 + 1·2 = 5). Then σ_{e₂} = 5/6, ζ_{w₁} = 5/6, ζ_v = −5/6, K = 2, and m = 7 (≡ 1 mod 6) gives v' = (21, −7 + 15) = (21, 8) and w₁' = (21, 7 − 15) = (21, −8). Check: H(v', w₁') = 21·(−8) + 8·21 = 0, and 21·1 + (−8)·2 = 5. Here v' is primitive with D(θ'_v) = 21 while s = 2.

---

## 5. Path trees

Call G a *tree gadget* if, after deleting pins, the vertex–hyperedge incidence graph is a forest. Let v = w₀, e₁, w₁, …, e_k, w_k = r be the path from v to r.

**Lemma E (branch slopes are constant mod 1). PROVED.** In a VIS tree gadget, let e = e_i be a path hyperedge of label 0 with third vertex y (a pin or the root of a branch B_y not containing the path), and let Y be the set of slopes θ_y over all solutions of B_y. If the path vertices before e_i lie only on path hyperedges (after pruning v), then Y − Y ⊆ Z.
*Proof.* Branches of a tree are independent: any y ∈ B_y-solution combines with any choice on the rest that agrees at e_i, because the path vertices w_{i'} with i' < i lie in no other hyperedges and their scalar parts are free (take them primitive). v accepts every primitive value (Lemma C). Fix a solution with s = ±ℓ, ℓ a prime (completeness). Replacing θ_y by θ_y + d (d ∈ Y − Y) and re-solving the chain changes θ_v by ±d. Soundness gives D(θ_v ± d) = ℓ = D(θ_v), so d ∈ (1/ℓ)Z. Doing this for two primes gives d ∈ Z. ∎

**Theorem F. PROVED.** No tree gadget in which every inner path vertex w₁, …, w_{k−1} is free and lies only in its two path hyperedges is a VIS gadget. Branches may hang from the third vertices of path hyperedges, from r, and from v.

*Proof.* Prune v (Lemma C). *Degenerate solutions.* If some label-0 path hyperedge is vacuous (Lemma Z), take the first one, e_i. Then v, w₁, …, w_{i−1} are coupled to r through nothing, so v can be replaced by any primitive vector (adjusting the chain), keeping s. That contradicts soundness. If the first nonzero path hyperedge e_j has a vertex of scalar part 0, then (Lemma Z) w_{j−1} is coupled to the rest only through n_{w_{j−1}} ∈ Div(c). Each such divisor d is compatible with at most one value |s|: if θ is attained with d and s₁, s₂ are attained with d, soundness gives |s₁| = D(θ) = |s₂|. So degenerate solutions occur for finitely many |s|. Taking s = ℓ, a large prime, gives a nondegenerate solution.
*Case 1: some path hyperedge has nonzero label.* Let e_j be the first. Theorem D applies with the chain w₀, …, w_{j−1}, and r = w_k ∉ chain since k ≥ j.
*Case 2: all path hyperedges have label 0.* Then θ_v = ε₀ μ/s + Σ_i ε_i θ_{y_i} with fixed signs ε_i = ±1. By Lemma E, θ_{y_i} ∈ a_i + Z, so θ_v ∈ ε₀μ/s + A + Z with A = Σ ε_i a_i fixed. For s = ±ℓ the attained classes of θ_v mod Z with D(θ_v) = ℓ form at most the two classes ±μ/ℓ + A. Completeness needs all ℓ − 1 classes b/ℓ. For ℓ ≥ 5 this is a contradiction. ∎

*Example of Case 2.* v in slot 1, r = (s, 1) in slot 2, pin (1, 1) in slot 3, label 0: n_v s + n_v + s b_v = 0, i.e. θ_v = −1 − 1/s. For s = 7 only b ≡ −1 (mod 7) occurs. v = (7, 3) has no solution.

Remark. Case 2 is the ℓ-primary network argument in its simplest form: with no terminal (nonzero hyperedge) reachable from v through label-0 hyperedges, the ℓ-part of θ_v is a fixed linear combination of fixed ℓ-parts.

---

## 6. Where every argument breaks

1. **Two nonzero hyperedges at one S-vertex.** Condition 3 forces ζ_w = σ_e for every nonzero e ∋ w ∈ S. If v (or a chain vertex) lies in nonzero e, f with σ_e ≠ σ_f in the solution, no admissible S contains it. With v in a frame as z₁, σ = λ_{i1}/(n_v n_{y_i}) for i = 1, 2, and these are equal only if λ₁₁ n_{y₂} = λ₂₁ n_{y₁}, which unimodularity prevents generically. The theorems above cover exactly the configurations in which every path from v to a terminal can be made to end in a single terminal.
2. **Two different new primes on a cycle.** Allowing a second multiplier m₁ on a partner (Lemma M) removes obstruction 1 locally, but only if m₁ ≡ σ_e/σ_f (mod m). Closing a 4-cycle (frame) adds m ≡ σ_e/σ_g (mod m₁). Writing these as a′m − a = j m₁ and b′m₁ − b = k m, for large m, m₁ they force jk = a′b′ and the *linear* relation a′b·m + ab′·m₁ = ab between the two multipliers (SKETCH). This system has infinitely many integer solutions with the needed congruences when the signs allow. So cycles do not plainly block multipliers. They turn the search into a linear system among multipliers, which is again of the type of Proposition 3. I did not carry this to a theorem.
3. **Hanging branches at inner path vertices.** Lemma E needs the path vertices before e_i to be free of other hyperedges. A branch at w_i restricts w_i's slope, and the "every combination is a solution" step fails.

**Candidate configuration.** A VIS gadget, if one exists, must place v on a cycle of nonzero-label hyperedges in which the slope sums σ_e at v differ in every solution. In the frame language, v must be a frame vertex z₁, *and* every pendant label-0 chain from v must reach two terminals with incompatible σ. Theorems D and F show that nothing simpler works.

---

## 7. Other routes (KILLED or reduced)

- **CRT gluing of two solutions.** θ = θ⁽¹⁾ + θ⁽²⁾ + k (k ∈ Z^V) has the right local parts. Label-0 hyperedges need Σk = 0, and a nonzero hyperedge needs N₁N₂ | c(1 − N₁ − N₂), which fails generically. The vertexwise ring product satisfies label-0 hyperedges and multiplies the nonzero labels to c(N₁ + N₂). Gluing with fractional corrections is exactly the lattice problem of Proposition 3, so it gives nothing beyond Theorem B. KILLED as an independent tool.
- **Grading.** T is invariant under the slot-dependent torus (n, b) ↦ (α_i n, b/(α_jα_k)) in slot i, which is larger than Q[ε]^* and is a symmetry over Q. A pin (1, 0) in slot i forces α_i = 1, a pin (0, 1) forces α_jα_k = 1, and a register in slot i forces α_jα_k = 1. With a register in each slot only α₁ = α₂ = α₃ = ±1 survives. It does not act on integer solutions, so it gives no non-definability statement. KILLED.
- **Model-theoretic transfer.** Solutions transfer upward to Z_p or Ẑ, but coming back to Z needs a local–global principle, and that fails for the genus-1 barrier instances of the elliptic-curve reduction. Any such route has to use special structure. Not pursued.
- **ℓ-network counting.** For n_v = ℓ, some support pattern (which vertices have ℓ | n_w) occurs for at least (ℓ − 1)/2^{|V|} residues b. Within it, b ≡ Σ λ_t τ_t + Σ_r λ_r μ_r t_r^{−1} (mod ℓ), with terminal values τ_t = c_t/(n_x n_y) and register cofactors t_r. Both are unconstrained hidden or visible data, so no contradiction follows in general. Theorem F Case 2 is the case with no terminals.

---

## ESTABLISHED
1. Lemma M: exact condition for multiplier systems, ∏_{w∈e}u_w ∈ 1 + Zσ(W_e)/c(W_e), with the same form for registers and pins.
2. Theorem B: prime scaling of a vertex set S is possible (for all m ≡ 1 mod K) iff an admissible ζ exists. Necessity holds for infinitely many primes.
3. Corollary B′: rigidity condition that any VIS gadget must satisfy in every solution.
4. Lemma C (pruning at v), Lemma Z (degenerate hyperedges).
5. Theorem D: no VIS gadget has a pendant label-0 chain from v ending in a nonzero hyperedge and avoiding r. Two worked numeric checks.
6. Lemma E and Theorem F: no tree gadget whose inner path vertices carry no branches defines VIS.

## KILLED
- Single-prime scaling as a general impossibility proof: it is blocked by two nonzero hyperedges with different σ at v (frames).
- CRT and ring-product gluing as independent tools.
- The ε-grading and torus symmetry, which do not act on integer solutions once registers and pins are present.

## SURVIVES
- VIS for gadgets with v on a cycle of nonzero hyperedges (frames), or with branches at inner path vertices.
- Multi-prime multiplier systems on cycles: they reduce to linear relations between multipliers (Section 6.2). Either they give a general impossibility proof or they describe the gadget.

## NEXT
1. Extend Theorem F to trees with branches at inner path vertices. Use the split freedom of label-0 hyperedges with two S-vertices in the branch to route ζ to a single terminal, and prove a routing lemma.
2. Do the two-multiplier analysis for v = z₁ of a frame with readers attached. Decide whether the linear relation of Section 6.2, together with Lemma M, always yields a solution with m_v ≠ m_r.
3. Test the candidate configuration: a frame vertex v whose pendant chains all end in two terminals with distinct σ, combined with a reader tie to r.

## Weakest steps
1. Theorem B(b): the identification ξ_e (register terms when the single S-vertex of a nonzero hyperedge is a register) is written compactly. The sufficiency direction (a), which is all the impossibility results use, is fully checked.
2. Theorem F: the degenerate-solution analysis for the first nonzero path hyperedge uses the finite-bottleneck argument. It is short and should be re-read.
3. Lemma E uses independence of tree branches together with freedom of the scalar parts of inner path vertices. The latter requires those vertices to be free, not registers, which is assumed.
4. Section 6.2 is a sketch.
