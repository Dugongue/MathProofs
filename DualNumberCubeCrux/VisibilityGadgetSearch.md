# The dual-number cube: constructive attempts on the visibility crux

**Verdict.** No gadget was found for any of the seven forms of the crux (VIS, EQN, denominator divisibility, modular inverse of slopes, the swap J, the lower unipotent map, coprime multiplication). Undecidability remains open. New exact results: (i) an eighth sufficient condition, VIS_b, copying a hidden scalar part to an *integer slope* instead of to an n-register (PROVED sufficient); (ii) an elimination theorem for gadgets in which every nonzero hyperedge contains at most one hidden vertex, reducing VIS in that class to a cubic quotient relation on registers; (iii) a span lemma killing every constant-coefficient linear combination of one Farey fan; (iv) exact kills for two-register edges, shared partner pairs, and comparison of the fans of θ and 2θ.

Notation as in the slope note (`SlopeCoordinates.md`): v = (n, b), θ = b/n, T(x,y,z) = n_x n_y n_z(θ_x+θ_y+θ_z), H(x,y) = n_x b_y + b_x n_y, so T(x,y,z) = H(x, yz) with yz the Z[ε]-product. An n-register is (s, μ) with μ fixed; a b-register is (1, t). Labels are fixed integers of the instance.

---

## 0. Checks of the statements used

Lemma 1, Lemma 2, identity (S), Proposition 3 and the congruences of §4 of the slope note (`SlopeCoordinates.md`) were re-derived; all correct. One imprecision: for a vertex of content g = gcd(n, b) > 1 the denominator of θ is |n|/g, not |n|. On a nonzero hyperedge g divides the label (Lemma 1), so this changes only bounded factors. Proposition 3 fixes the scalar parts of registers as well and assumes all scalar parts nonzero; with that reading it is correct.

---

## 1. A new sufficient condition: VIS_b

**Definition.** VIS_b = {(t, v) : v primitive, t = n_v}, between a b-register (1, t) and a free vertex v, with no condition on b_v.

**Lemma 1.1 (b-registers are Presburger). PROVED.** For b-registers x_i = (1, t_i), T(x_1, x_2, x_3) = t_1 + t_2 + t_3. So every relation t_1 + t_2 + t_3 = c is one hyperedge; with pins (1, 0) one gets all binary and unary affine relations. ∎

**Theorem 1.2. PROVED (given the product gadget and copies, Theorem 1 and Corollary 1.1 of the product-gadget note (`DualNumberCubeHiddenLayer/ProductGadgetAndVisibility.md`)).** If VIS_b is definable, PAIR(T) is c.e.-complete.

*Proof.* Take a frame (unimodular block, Λ = I) and slot-3 vertices z_1, z_2 with scalar parts (p, q): every primitive (p, q) occurs, with no sign ambiguity on the slot-3 side. Copy z_2 to slot 2 and form w = z_2 z_1 by the product gadget with c = 1. This is legitimate: z_i is primitive, so gcd(p, p b_2 + q b_1) = gcd(p, q b_1) = 1 and likewise for q, hence c(w) = 1. Then n_w = pq. Attach VIS_b to z_1, z_2, w. Since VIS_b imposes nothing on b, the b-registers take exactly the values CM = {(p, q, pq) : gcd(p, q) = 1}. With Lemma 1.1: x² = P − x where CM(x, x+1, P) (the pair (x, x+1) is always coprime, and (0, ±1) is a frame column); then 2z = (x+y)² − x² − y² defines z = xy. All of Z is reached, so DPRM over Z gives c.e.-hardness. PAIR(T) is c.e. ∎

*Remarks.* (1) VIS_b differs from VIS: VIS puts n into a scalar part (where only affine, reciprocal-linear and squaring relations act), VIS_b puts it into an ε-part (where full addition acts but no multiplication). Neither is known to imply the other; J on registers would link them. (2) A b-register in any hyperedge acts only as an integer twist: T(x, (1,t), z) = n_x n_z(θ_x + θ_z + t). So a VIS_b gadget must make the integer t equal to a Q-linear combination of slopes that is forced to be n_v. Section 3 shows one Farey fan cannot do this with constant coefficients.

---

## 2. Gadgets with one hidden vertex per nonzero hyperedge

Class C1: every hyperedge with nonzero label contains at most one free vertex that is neither a pin nor a register. Label-0 hyperedges are unrestricted.

**Proposition 2.1 (normal form). PROVED.** In C1, a hidden vertex u in a nonzero hyperedge e satisfies H(u, W_e) = c_e, where W_e = (P_e, Q_e) is the Z[ε]-product of the other two vertices of e: P_e is a product of at most two register values, Q_e = μ s′ + μ′ s for two registers (s, μ), (s′, μ′), Q_e = μ for one register and a pin, W_e = (1, 0) for two pins. So

n_u Q_e + b_u P_e = c_e.

If u lies in two such hyperedges with Δ = Q_1 P_2 − P_1 Q_2 ≠ 0, then

n_u = (c_1 P_2 − c_2 P_1)/Δ,  b_u = (c_2 Q_1 − c_1 Q_2)/Δ,

and such u exists iff Δ divides both numerators. With one such hyperedge, (n_u, b_u) lies on a line and exists iff gcd(P, Q) | c.

*Proof.* T(u, y, z) = H(u, yz) by associativity and commutativity of Z[ε]. The product of two registers is (s s′, μ s′ + μ′ s). Cramer's rule. ∎

*Check.* W_1 = (3, 1), W_2 = (5, 2), c_1 = c_2 = 1: Δ = 1·5 − 3·2 = −1, n_u = (5 − 3)/(−1) = −2, b_u = (1 − 2)/(−1) = 1. H(u, W_1) = −2·1 + 1·3 = 1, H(u, W_2) = −2·2 + 1·5 = 1.

**Corollary 2.2. PROVED.** In C1 the scalar part of a hidden vertex in two independent nonzero hyperedges is the rational function (c_1P_2 − c_2P_1)/Δ of register values, and its residue is fixed by the same registers. A C1 gadget for VIS with v in two independent nonzero hyperedges therefore requires the register theory (with the divisibility conditions of 2.1) to define s·Δ = c_1P_2 − c_2P_1, a cubic relation among at least five registers. If v is in a single nonzero hyperedge, n is only constrained by the congruence n Q ≡ c (mod P), and a register equal to n must reach v through label-0 slope relations, where scalar parts are invisible.

*Special case (KILLED).* Two hyperedges H(v, r_i) = c_i with single registers r_i = (s_i, μ_i): b(μ_2 s_1 − μ_1 s_2) = μ_2 c_1 − μ_1 c_2. Either |b| ≤ |μ_2 c_1 − μ_1 c_2| (residue in a bounded set) or μ_2 s_1 = μ_1 s_2 and μ_2 c_1 = μ_1 c_2 (one constraint repeated). Numerically, n = 7, b = 3, μ_i = 1: 3(s_1 − s_2) = c_1 − c_2 forces |c_1 − c_2| ≥ 3 for distinct registers, so the instance fixes b up to finitely many values.

*Shared partner pair (KILLED for s = n).* Hyperedges (v, x, y) with label c and (r, x, y) with label c′, r = (s, μ), P = n_x n_y: subtracting the slope equations gives (bs − μn)P = cs − c′n. At s = n this is (b − μ)P = c − c′, so b − μ divides c − c′: bounded residue. For s ≠ n it is the det-edge of v with the product of r and xy, already covered.

---

## 3. One Farey fan has no linear readout

For θ = b/n in lowest terms let q_k = q_0 + kn be the fan denominators (q_0 ≡ ±b̄ mod n). The visible readers are A_k = n q_k, and the slopes generated from θ, its fan neighbours a_k/q_k = θ ∓ 1/(n q_k) and the readers lie in span_Q{1, θ, 1/(n q_k)}.

**Lemma 3.1 (span lemma). PROVED.** Let K be finite and α, β_k, γ, μ constants. If

α θ + Σ_{k∈K} β_k/(n q_k) + γ = μ/n  (resp. = n)

holds for some fixed (n, b) and infinitely many admissible q_0, then Σ β_k/(n q_k) ≡ 0 and αb + γn = μ (resp. αb + γn = n²). So b ≡ μα⁻¹ (mod n) (resp. b ≡ 0, impossible for n > 1 unless α = 0, and then γ = n for all n, impossible). No constant-coefficient combination of one fan copies n to a register slope μ/n or to an integer slope with b free.

*Proof.* For fixed (n, b), the left side minus the constant terms is a rational function of q_0 vanishing at infinity that takes a constant value on infinitely many q_0; it is identically that constant, which is its limit 0. ∎

*Example of what survives.* 1/A_0 − 2/A_1 + 1/A_2 = 2n/(q_0 q_1 q_2): a hidden slope whose *numerator* is 2n and whose denominator is coprime to n. Turning this numerator into a denominator is J. Multiplying it by its denominator through a hyperedge (u, r, π), which gives s θ_u + μ = c/n_u, is impossible because gcd(s, n_u) divides c (Lemma 1).

**Fan difference (route KILLED).** A_{k+1} − A_k = n² for every b. If the difference of two consecutive readers were a register Z, then G2 (w + 1 = (s+1)²) would give a register ±n. But defining Z needs ternary subtraction of registers, which is stronger than everything in question: ternary addition with squaring already gives multiplication. So this is not a reduction to anything weaker.

---

## 4. Fans of θ and 2θ collapse to one block

**Lemma 4.1. PROVED.** Let n be odd, y_1 a neighbour of θ (θ − y_1 = ε_1/(n q_1)) and y_2 a neighbour of 2θ (2θ − y_2 = ε_2/(n q_2)). Then q_1 ≡ ε_1 b̄, q_2 ≡ ε_2 (2b)⁻¹ (mod n), so ε_2 q_1 − 2ε_1 q_2 = kn for an integer k, and

2y_1 − y_2 = (ε_2 q_1 − 2ε_1 q_2)/(n q_1 q_2) = k/(q_1 q_2).

A gadget fixing the relation between y_1 and y_2 fixes k (it is a label), and then (2θ, 2y_1, y_2) is one determinant block with denominators linear in (q_2, n). By the one-block thinness lemma (and the finitely-many-orbits structure for a fixed label matrix) the readers give no thick binary relation. The comparison "reader of 2θ's fan ≡ reader of θ's fan / 2 (mod n²)" is thus realised only inside one block. ∎

*Numerical check.* n = 7, b = 3, θ = 3/7. Neighbour 2/5 (3·5 − 2·7 = 1, q_1 = 5 ≡ 3̄ = 5 mod 7). 2θ = 6/7, neighbour 5/6 (6·6 − 5·7 = 1, q_2 = 6 ≡ 6̄ = 6). Then 2y_1 − y_2 = 4/5 − 5/6 = −1/30 = −1/(q_1 q_2), so k = −1; indeed q_1 − 2q_2 = 5 − 12 = −7 = −n. The relation n = 2q_2 − q_1 is linear: one block.

*Several nonzero hyperedges at v with hidden partners (KILLED).* Hyperedges (v, x_i, y_i), labels c_i, P_i = n_{x_i} n_{y_i}: subtracting gives θ_{x_1}+θ_{y_1}−θ_{x_2}−θ_{y_2} = (c_1P_2 − c_2P_1)/(nP_1P_2). If the partner slopes are tied so that the left side is ρ/(P_1 P_2), then nρ = c_1P_2 − c_2P_1; with ρ = ±1 and single partners this is the mediant relation of a frame. The unknown residue cancels exactly when n is a linear form in partner scalar parts, i.e. when the configuration is a block, and then n stays hidden.

---

## ESTABLISHED
1. VIS_b (hidden scalar part to an integer slope) implies c.e.-completeness (Theorem 1.2).
2. Normal form and Cramer elimination for class C1 (Proposition 2.1, Corollary 2.2).
3. Span lemma for one Farey fan (Lemma 3.1).
4. Collapse of the θ / 2θ fan comparison to one block (Lemma 4.1), with a numerical check at n = 7, b = 3.
5. Checks of the slope note (`SlopeCoordinates.md`): correct, one bounded-factor imprecision about content.

## KILLED
- Two det-edges from v to n-registers: bounded residue (Section 2).
- Shared partner pair at v and a register, with s = n: bounded residue.
- Constant-coefficient linear readout from one fan, to μ/n or to the integer n.
- Making the numerator-n slope 2n/(q_0q_1q_2) integral by multiplying by its denominator (Lemma 1 forbids).
- Fan difference: requires ternary register subtraction, not weaker than the goal.
- θ / 2θ fan comparison: one block, thin.
- Several nonzero hyperedges at v with hidden partners: the residue cancels only in block configurations, where n stays hidden.

## SURVIVES
- VIS, EQN, and now VIS_b. A VIS_b gadget needs an integer slope forced to equal n; by Lemma 3.1 it must use at least two fans with independent free denominators, or vertices outside any fan.
- C1 gadgets with v in exactly one nonzero hyperedge and the register linked through label-0 chains.
- Slopes with numerator n (Section 3): they exist; no operation yet turns a numerator into a denominator.

## NEXT
1. Extend Lemma 3.1 to linear combinations over two or three independent fans (several free denominators). This would give an impossibility theorem for "label-0 closure of finitely many fans", a natural gadget class.
2. In C1, decide whether the register theory with the divisibility conditions Δ | c_1P_2 − c_2P_1 defines any thick cubic relation.
3. Look for VIS_b through the ε-side: b-registers have full addition, so only a congruence-free way to force an integer slope equal to n is missing.

## Weakest steps
1. Theorem 1.2 relies on the product gadget and slot copies of the product-gadget note (`DualNumberCubeHiddenLayer/ProductGadgetAndVisibility.md`), used as stated there.
2. Lemma 4.1 for a general fixed k cites the finitely-many-orbits structure of fixed-label blocks rather than reproving thinness for |k| > 1.
3. Corollary 2.2 is a reduction, not an impossibility statement for C1.
4. Lemma 3.1 covers constant coefficients and one fan only.
