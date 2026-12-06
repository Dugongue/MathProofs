# The dual-number cube: an elliptic-curve barrier to decidability, and the decidable single-piece fragments

Notation. Vectors of Z² are x = (n_x, b_x), read as n_x + b_x ε with ε² = 0. The cube is

T(x, y, z) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x,   ⟨y, z⟩ := n_y b_z + b_y n_z,   T = n_x⟨y,z⟩ + b_x n_y n_z.

PAIR(T): given a tripartite 3-uniform hypergraph with an integer label on each hyperedge, are there vectors with T = label on every hyperedge? Pins (a vertex forced to a constant vector) and registers (a vertex restricted to a line {(s, μ) : s ∈ Z}, μ ≠ 0 fixed, "type μ", value s) are available by the frame lemma. A *det-edge* with label λ is a hyperedge whose slot-1 vertex is the pin (1,0); it imposes ⟨y,z⟩ = λ (similarly for other slot choices).

**Headline.** A decision procedure for PAIR(T) would compute the Mordell–Weil rank of every elliptic curve over Q with full rational 2-torsion, and in particular would decide the congruent number problem. Both are open unconditionally (they are solved conditionally on the Birch–Swinnerton-Dyer conjecture or on finiteness of Tate–Shafarevich groups). The instances used have one rigid determinant piece, six product readers, and one squaring gadget per reader, with no cycles. So a proof that PAIR(T) is decidable would need new results about elliptic curves. On the positive side, the single-piece fragment is decidable without squarings, and also for every forward-only instance whose curve components satisfy Runge's condition. The class of these Runge-type instances is stated exactly, and an explicit instance falls outside it.

---

## 0. Checks of the hidden-layer statements used here

(a) *Rigid 2×2 lemma.* Rechecked: eliminating b_{y_i} from row i gives α_i δ = λ_{i2}β_1 − λ_{i1}β_2 with δ = β_1 b_{z_2} − β_2 b_{z_1}, and the integrality argument forces δ = ±1. Both signs occur for every coprime (p, q) = (β_1, β_2), because p b_2 − q b_1 = −1 is also solvable.

(b) *Split-form readers, with the sign made explicit.* Fix a unimodular block. The vectors z_1, z_2 form a basis of Z² (det = δ = ±1). A free slot-3 vertex joined by det-edges to y_1, y_2 equals a z_1 + b z_2, with scalar part m = ap + bq and **no sign**. A free slot-2 (or slot-1) vertex joined to z_1, z_2 has scalar part **δ·ℓ(p,q)**. For a y-side vertex with form ℓ = (L_p, L_q) and a z-side vertex with form m = (a, b), the pairing is L_p b − L_q a = det(ℓ, m). This is the label λ of their det-edge, nonzero iff ℓ, m are not proportional. Take a register x_r = (r, λ) on the hyperedge (x_r, y', z') with label 0. Then rλ + λ·δℓm = 0, so r = −δ ℓ(p,q) m(p,q). **Conclusion used below:** for any list of non-proportional pairs (ℓ_i, m_i) there is a constant-size instance whose registers r_i satisfy exactly r_i = ε ℓ_i(p,q) m_i(p,q) with **one common sign ε = ±1**. All (p, q, ε) with gcd(p, q) = 1 occur.

(c) *Correction to the visibility remark.* The statement "a scalar part is visible only if the vertex has a partner with scalar part ±1" is false as stated. A register z_1 = (a, μ) can itself be a vertex of a rigid piece. It is visible, and its partners need not have scalar part ±1. The correct invariant is the one also given there: a vertex whose b-coordinate is constant modulo its scalar part. With z_1 = (a, 1) the piece forces q ≡ −ε (mod a), and the reader of the pair (form p, form q) gives a·q ≡ a (mod a²) up to sign. That is the known divisibility relation, so no consequence changes.

---

## 1. Gadgets on registers (all PROVED by expansion)

**G1 (affine).** Registers u = (s, α), v = (s', β) in two slots and the pin (1,0) in the third slot: T = βs + αs'. So any relation βs + αs' = c is one hyperedge.

**G2 (all squares).** x = (s, μ) in slot 1, y = (t, −μ) in slot 2, z = (w, −2μ) in slot 3, with hyperedges
(x, y, pin (1,0)) with label 2μ: T = −μs + μt, so t = s + 2;
(x, y, z) with label 0: T = −2μst − μsw + μtw = −2μst + 2μw, so w = st = s(s+2).
Hence w + 1 = (s+1)², and w + 1 runs through **all** perfect squares, 0 included. (The older gadget with s + t = 1 gives only odd squares.)

**G3 (coprimality).** x = (s,1) in slot 1, y = (w,1) in slot 2, a free vertex v = (n, b) in slot 3, label 1: T = swb + (s+w)n = 1. This is solvable iff gcd(sw, s+w) = 1 iff gcd(s, w) = 1.

**G4 (non-zero).** For a register u: u ≠ 0 ⟺ ∃ registers w, v with w = v² + 2 (G2 + G1) and gcd(u, w) = 1 (G3).
*Proof.* If u = 0 then gcd(0, w) = |w| ≥ 2. If u ≠ 0, let v be the product of the odd primes dividing u, with v = 1 if there are none. Then v is odd, and v² + 2 ≡ 2 (mod ℓ) for each odd prime ℓ | u, so gcd(u, v² + 2) = 1. ∎

**G5 (square classes).** Let r be a reader register of type λ with value r = −εℓm (§0(b)). Build G2 with μ = −2eλ, so w has type 4eλ. The G1 hyperedge between r (slot 1) and w (slot 3) with the pin in slot 2 and label −λ gives 4eλ r + λ w = −λ, i.e. (s+1)² = w + 1 = 4e·εℓm. Hence, for squarefree e,

εℓ(p,q)m(p,q) ∈ e·Z²   (0 allowed)

is definable, since 4e·N is a square iff eN is a square iff N ∈ eZ² (e squarefree).

---

## 2. Barrier theorem (PROVED)

Let E: y² = (x − e_1)(x − e_2)(x − e_3) with distinct integers e_i. Every elliptic curve over Q with full rational 2-torsion has such a model. Let δ_2: E(Q) → (Q*/Q*²)³ be the 2-descent map: P = (x, y) ↦ (x − e_1, x − e_2, x − e_3), with the usual convention at the points T_i = (e_i, 0) (the i-th entry is (e_i − e_j)(e_i − e_k)), and O ↦ (1,1,1). It is a homomorphism with kernel 2E(Q). Its image lies in a finite, explicitly computable set S_E of triples (s_1, s_2, s_3) of squarefree integers dividing 2∏(e_i − e_j), with s_1s_2s_3 a square. (Standard: Silverman, *The Arithmetic of Elliptic Curves*, Ch. X, Prop. 1.4. Recalled from memory, not re-read here.)

**Instance J_{E,s}.** For s = (s_1,s_2,s_3) ∈ S_E: one rigid piece with parameters (X, Z) = (p, q), and six readers

A_i = ε(X − e_iZ)·Z (i = 1, 2, 3),   B_ij = ε(X − e_iZ)(X − e_jZ) (i < j),

all non-proportional pairs (labels det = 1 and e_i − e_j ≠ 0). Each reader carries the G5 condition A_i ∈ s_i Z² and B_ij ∈ s_is_j Z² (replace s_is_j by its squarefree part). The instance has constant size and size O(log max|e_i|) in bits. The register graph is a tree. There are no coprimality gadgets.

**Theorem.** J_{E,s} is solvable ⟺ s ∈ δ_2(E(Q)).

*Proof.* (⟸) Let P ∈ E(Q) with δ_2(P) = s. If P ∉ E[2], write x = X/Z in lowest terms with Z ≠ 0 and take ε = 1. Then A_i = (x − e_i)Z² ∈ s_i Q*² is an integer, hence lies in s_i Z² (s_i squarefree). Likewise B_ij = (x − e_i)(x − e_j)Z² ∈ s_is_jZ². If P = O take (X, Z) = (1, 0), ε = 1: all A_i = 0, all B_ij = 1, and s = (1,1,1). If P = T_1 take (X, Z) = (e_1, 1): A_1 = B_12 = B_13 = 0, A_2 = e_1 − e_2 ≡ s_2, A_3 = e_1 − e_3 ≡ s_3, B_23 = (e_1−e_2)(e_1−e_3) ≡ s_2s_3. The cases T_2, T_3 are symmetric.

(⟹) Take a solution (X, Z, ε) with gcd(X, Z) = 1.
- *No reader vanishes.* Then A_iA_j = B_ij Z², while A_iA_j ∈ s_is_j Q*² and B_ijZ² ∈ ε s_is_j Q*². So ε ∈ Q*², hence ε = 1. With x = X/Z we get x − e_i ∈ s_iQ*², and ∏(x − e_i) ∈ s_1s_2s_3Q*² = Q*². So P = (x, ±√∏) ∈ E(Q) with δ_2(P) = s.
- *Z = 0.* Then X = ±1, A_i = 0 and B_ij = ε. So s_is_j ≡ ε for all pairs, and with s_1s_2s_3 ≡ 1 this gives s_i ≡ ε for all i, then ε ≡ ε² = 1. So ε = 1 and s = (1,1,1) = δ_2(O).
- *X = e_1Z, Z = ±1.* The non-vanishing readers give ε(e_1−e_2) ≡ s_2, ε(e_1−e_3) ≡ s_3 and ε(e_1−e_2)(e_1−e_3) ≡ s_2s_3. Multiplying the first two and comparing with the third gives ε = 1, so s = δ_2(T_1).
These are all cases, since gcd(X, Z) = 1 and the readers vanish only on Z = 0 or X = e_iZ. ∎

**Corollary 1 (ranks).** If PAIR(T) is decidable, then r = rank E(Q) is computable for every E/Q with full rational 2-torsion: |δ_2(E(Q))| = |E(Q)/2E(Q)| = 2^{r+2}, and this count is obtained by deciding J_{E,s} for every s ∈ S_E.

**Corollary 2 (congruent numbers).** If PAIR(T) is decidable, the set of congruent numbers is decidable. Take e = (0, n, −n). Then n is congruent ⟺ rank E_n(Q) > 0 ⟺ more than four s ∈ S_{E_n} have J_{E_n,s} solvable.

**Status of the targets.** For the congruent number problem: Tunnell's criterion (Invent. Math. 72, 1983) is a finite computation. Combined with Coates–Wiles, it proves non-congruence unconditionally when the criterion fails. It proves congruence only under the (weak) BSD conjecture for E_n. No unconditional algorithm is known. I checked this against a current survey-level web search (the Wikipedia article on Tunnell's theorem and lecture notes found by that search), not against Tunnell's paper. For ranks of general E/Q, descent plus a search for points terminates if the 2-primary part of Ш is finite. No unconditional algorithm is known (standard; Silverman Ch. X, from memory).

**Reading.** Decidability of PAIR(T) cannot be proved without either assuming BSD-type conjectures or proving their algorithmic consequences. Undecidability is not obstructed by this.

**Why the homogeneous tree is the hard case.** A primitive pair (p, q) is a rational point of P¹. Conditions "reader ∈ e·Z²" are homogeneous, so a tree of depth-one square conditions on one piece asks for rational points on a (Z/2)^k-cover of P¹. The question is not about integral points on an affine curve, so Siegel/Baker-type effectivity (integral points) does not apply. Faltings/BSD-type questions about rational points apply instead.

---

## 3. General curve form of the barrier (PROVED reduction; target status as stated)

For split forms Q_i = ℓ_i m_i (i ≤ k) and squarefree e_i, PAIR(T) decides, by a constant-size instance (G5 on each reader, G4 on each reader), whether

∃ coprime (p, q), ε = ±1: εQ_i(p, q) ∈ e_i·(Z∖0)² for all i,

i.e. whether C_{Q,e} ∪ C_{Q,−e} has a rational point off the branch locus. Here C_{Q,e}: e_iu_i² = Q_i(x, 1). If the 2k roots are distinct, C_{Q,e} has genus (k−2)2^{k−1} + 1 (Riemann–Hurwitz: degree 2^k, 2k branch points each with 2^{k−1} ramified points): genus 1 for k = 2, genus 5 for k = 3. The ε-ambiguity is removed whenever two of the forms share a linear factor (the argument of §2). No algorithm is known that decides rational points on all curves of this shape. The k = 2 case already contains the 2-coverings of §2.

---

## 4. Single rigid piece: what is decided

Setting: one rigid piece (p, q coprime, ε = ±1), readers r_i = εQ_i(p,q), and registers joined by G1 relations and squaring edges w = s² − s + c or w = s(s+2) + c. The register graph H includes the piece as one node, and the reader edges count as edges. An edge w = φ(s) with φ quadratic is *forward* if s is already determined, and *backward* otherwise (then it imposes "4w + const is a square"). Dimension count: 2 − (cycle rank of H).

**4.1 Squaring-free (PROVED decidable).** Each connected component of affinely linked readers imposes pairwise relations a r_i + b r_j = c, i.e. binary quadratic equations F(p,q) = c' with F = aQ_i + bQ_j (every binary quadratic form arises: p² − 2q² = p(p+q) − q(p+2q)). Integrality of intermediate registers adds congruences on (p,q) modulo a fixed modulus. Decision: two independent such equations give at most 4 points per branch (resultant), unless they share a component, which is detected by gcd. A single equation F(p,q) = c' with gcd(p,q) = 1 in a residue class is decided classically: definite or c' = 0 gives finitely many solutions, found effectively; square discriminant means F factors, giving finitely many solutions or lines; indefinite nonsquare discriminant gives finitely many orbits under the automorphism group of F, each a Pell family, and a residue class mod M is periodic along an orbit. Registers hanging off by affine edges only impose congruences. ∎

**4.2 Forward-only with Runge components (PROVED modulo Runge's theorem).** Suppose every register is a polynomial function of (p,q). This holds when all squaring edges are forward. Then every cycle of H gives an equation F(p,q) = φ(εQ_i) − ψ(εQ_j) = 0, with φ, ψ unary polynomials of 2-power degree. If deg φ > deg ψ, the top form of F is c·(ℓ_im_i)^{deg φ}. *Claim:* every Q-irreducible factor G of F whose top form is divisible by two non-proportional linear forms has effectively bounded integral points. Its top form is not a constant times a power of one irreducible form, so Runge's condition holds. (Runge 1887; quantitative version by Walsh, Acta Arith. 62 (1992). Recalled from memory, not re-read.) Instances in which every cycle equation factors only into such components are decided: bound, enumerate, check congruences and the remaining edges.

*KILLED: "two rational points at infinity ⇒ Runge applies to the instance".* Factors whose top form is a power of a single linear form occur. Take the forward-only instance r_1 = εpq, r_2 = ε(p−q)(p+q), and G2 with s + 1 = r_1 tied by w = r_2, i.e. (pq)² = ε(p² − q²) + 1. For ε = 1: (p² + 1)(q² − 1) = 0. For ε = −1: (p² − 1)(q² + 1) = 0. Each branch is a pair of lines with infinitely many coprime solutions (q = ±1, p arbitrary). On such a component the instance becomes a one-variable problem. If no backward edge remains, it is decided by polynomial identities and congruences. Otherwise the conditions "f(p) is a square" lead to hyperelliptic integral points (Baker, effective, when f has at least three simple roots). Towers of such conditions over one variable are not covered by any effective theorem I can cite with confidence.

**4.3 One cycle, Pell family, depth-one backward square (SKETCH).** An affine tie F(p,q) = c plus one condition εQ_3(p,q) ∈ eZ² + c'' defines the affine part of an intersection of two quadrics in P³(p, q, v, w). Generically this is genus 1, so its integral points are effectively bounded (Baker–Coates 1970, from memory). In degenerate cases it is genus 0: such curves are effective (Poulakis, from memory) and give explicit Pell families again, so the analysis recurses one level down. Each further backward square on the surviving family is either genus 1 (finite, effective) or genus 0 (another explicit family). Gap: I have not shown that the recursion always stays in genus ≤ 1 once forward squarings are mixed in.

**4.4 Summary for one piece.**

| Subclass | Status |
|---|---|
| no squarings | decidable (4.1) |
| forward-only, all cycle components Runge | decidable (4.2) |
| forward-only, components with one direction at infinity | reduced to one-variable problems; decidable when no backward edge remains |
| Pell family + one backward square | effective via genus ≤ 1 (SKETCH, 4.3) |
| tree, homogeneous depth-one squares on ≥ 2 readers | **as hard as rational points on genus-1 curves; ≥ 6 readers give rank computation (§2)** |
| general | open; contains §2 |

So the dangerous case is not a Pell family fed into a squaring chain, which is largely effective. It is the homogeneous case: no cycle at all, only depth-one square conditions on several readers.

---

## 5. Several pieces, no squarings (partial)

**5.1 Structure (PROVED).** Readers within a component of G1 links are affine images of one integer t_c. A piece with readers of k ≥ 3 split forms contributes values lying on the image of the primitive Veronese cone {ε(p², pq, q²)}. Any three readers of one piece satisfy one quadratic relation (a conic in reader space whose coordinate lines meet it at rational points). Example: (r_1, r_2, r_3) = ε(p(p+q), q(p+q), pq) satisfies 1/r_1 + 1/r_2 = 1/r_3, and conversely every solution of 1/x + 1/y = 1/z is d·(p(p+q), q(p+q), pq). So the squaring-free fragment with disjoint pieces is exactly the existential theory of (Z; unary affine maps; primitive Veronese-conic relations of all arities). It contains the primitive version of the reciprocal relation 1/x + 1/y = 1/z, with affine maps acting on the integers x, y, z themselves rather than on their reciprocals. This is the question left open by the reciprocal-linear-arithmetic analysis: affine links between reciprocated integers.

**5.2 Decided (SKETCH).** A single piece: §4.1. Two pieces with one affine tie: one quaternary quadratic equation αQ_1(p_1,q_1) − Q_2(p_2,q_2) = β with both pairs primitive. Integer solvability of one quadratic equation is decidable (Siegel; Grunewald–Segal 1981, from memory). Primitivity per pair is not a congruence condition. Because Q_1 and Q_2 split, it reduces to factorisations u_1u_2 = N with congruence conditions, which I believe is decidable, but I have not written a full proof.

**5.3 Not decided.** Three or more pieces in a chain give systems of quadratic equations of this separable shape, with no cross-piece monomials. I found neither a decision method nor an encoding of multiplication. Shared vertices add congruences q' ≡ ±q (mod p). Equal-product ties give quartic conditions in four pairwise coprime parameters.

---

## 6. Invisibility as a theorem (PROVED for one fragment; general form open)

**Theorem.** Consider a forward-only single-piece instance and two registers x, y in the piece's component. Then #{(x, y) ∈ [−N, N]² attained} = O(N log N). Hence no such instance has the graph of addition or of multiplication (whose projection to (x, y) is all of Z²) as the projection onto three registers of the component.

*Proof.* x = φ(εQ_i(p,q)) and y = ψ(εQ_j(p,q)) with φ, ψ nonconstant, so |x| ≤ N forces |Q_i| ≤ CN, and likewise for y. If Q_i and Q_j are proportional, the pair (x, y) is determined by one integer t with |t| ≤ CN. If they have no common linear factor, max(|Q_i|, |Q_j|) ≥ c‖(p,q)‖², so ‖(p,q)‖ = O(√N), giving O(N) pairs. If they share a factor ℓ, then max ≥ c|ℓ(p,q)|·‖(p,q)‖. Summing over ℓ(p,q) = k gives Σ_{k ≤ CN} O(N/k) = O(N log N). ∎

*Limits.* Registers outside the piece's component are unconstrained, so the theorem is about the component only. With backward squares the counting question becomes counting integral points on surfaces such as u² = aQ_1 + b, v² = cQ_2 + d. Heuristically the result is still thin, but I have no proof. Section 0(c) yields a two-parameter ternary relation (a, a + ma², a + (m ∓ 1)a²), which looks like addition of a² to a value in a + a²Z. Its (x, y)-projection has O(N) points in boxes, so it is not thick addition. Candidate killed: "this gives addition".

---

## ESTABLISHED
- Gadgets G2 (all squares, 0 included), G3 (gcd(s, w) = 1 in one hyperedge), G4 (u ≠ 0), G5 (reader ∈ e·Z²), and the explicit common sign ε of split-form readers.
- **Barrier:** decidable PAIR(T) ⇒ computable ranks for all E/Q with full rational 2-torsion ⇒ decidable congruent number problem. Instances: one rigid piece, six readers, depth-one squarings, tree-shaped.
- Curve form: PAIR(T) decides rational points (off the branch locus, up to the ε-twist) on fibre products of split conic double covers of P¹, of genus (k−2)2^{k−1} + 1.
- Single piece: decidable without squarings, and for forward-only instances whose cycle components satisfy Runge's condition.
- The thinness theorem for forward-only single-piece components.
- Correction to the visibility remark in the hidden-layer note (`HiddenDeterminantLayer.md`) (no change to its consequences).

## KILLED
- "Single piece plus readers, affine links and squarings ⇒ Runge decides": components with one direction at infinity occur ((pq)² = ε(p²−q²) + 1 factors into lines), and backward squares make the problem one about rational points (§2).
- "The Pell family fed into a squaring chain is the dangerous case": it reduces to genus ≤ 1 integral points (effective) in the generic case; the hard case is homogeneous and has no cycle.
- "Visible only if a partner has scalar ±1" (literal form).
- "(a, a+ma², a+(m∓1)a²) gives addition" (it is thin).

## SURVIVES
- Decidability of PAIR(T) itself (now BSD-hard in the sense above).
- Whether PAIR(T) is c.e.-complete. The barrier makes undecidability the more plausible direction for a proof.
- Squaring-free several-piece fragment: existential theory of (Z; affine; primitive Veronese-conic relations).
- Thinness of binary projections once backward squares are present.

## NEXT
1. Strengthen the barrier to genus ≥ 2: remove the ε-ambiguity uniformly. It is already removed when forms share factors. Then state "decides rational points on all curves C_{Q,e}" without the twist.
2. Test whether the squaring-free several-piece fragment encodes multiplication. Start with three pieces in a chain and the relation 1/x + 1/y = 1/z with affine links on x, y, z.
3. Turn the barrier around: look for an instance family whose solvability is equivalent to a known undecidable problem by using a varying number of pieces (as in parametric Pell equations in the DPRM proof). The single-piece analysis shows that each piece contributes a P¹, and products of P¹'s with square conditions have no known decision method.

## Weakest steps
- Status of the targets: the congruent number status is cited from a web search plus memory of Tunnell and Coates–Wiles; Silverman Ch. X Prop. 1.4 and the Runge/Walsh, Baker–Coates, Poulakis and Grunewald–Segal statements are from memory, none re-read here.
- §2 relies on S_E containing δ_2(E(Q)) (standard) and on the case analysis at the 2-torsion points. Both are written out above, but by hand only.
- G5 assumes the reader register type λ = det(ℓ, m). The label and type arithmetic was checked once by hand.
- §4.3 and §5.2 are sketches.
