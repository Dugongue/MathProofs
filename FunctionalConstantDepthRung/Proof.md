# The ladder of functional lower bounds on the Boolean cube, and the first open rung

Status: written proof, not independently audited. Informal mathematics only.

Notation as in the companion package FunctionalVPVNPBooleanConsequences. HC_m is the directed Hamiltonian-cycle polynomial in n = m(m−1) variables; #DHC(G) = HC_m(a) for the adjacency vector a of G. A circuit *functionally computes* f if it agrees with f on {0,1}ⁿ (Forbes–Kumar–Saptharishi 2016). Constant-depth arithmetic circuits have unbounded fan-in + and × gates and arbitrary constants from the field. AC⁰[MOD_{q₁}, …, MOD_{q_r}] is the class of polynomial-size constant-depth Boolean circuits with unbounded fan-in AND, OR, NOT and MOD_{q_i} gates, where MOD_q outputs 1 iff the number of 1-inputs is ≡ 0 (mod q).

## 1. Constant depth over a fixed prime field is exactly an AC⁰-with-moduli class

**Theorem 1.1 (PROVED; the key identity is due to Agrawal–Allender–Datta).** Fix a prime p. For Boolean functions (and for F_p-valued functions, coded in binary), the following have the same power up to polynomial size and a constant-factor change of depth:
(A) constant-depth arithmetic circuits over F_p that functionally compute f;
(B) AC⁰[MOD_p, MOD_{p−1}] circuits.
In particular: for p = 2, (A) is AC⁰[2]; for p = 3, (A) is AC⁰[2, 3] = AC⁰[6]; for every odd p, (A) is an AC⁰[m] class with m divisible by two distinct primes.

*Proof.* (B ⇒ A.) Simulate gate by gate on 0/1 values. NOT b ↦ 1 − b. AND ↦ product. OR by De Morgan. MOD_p(b₁,…,b_t) ↦ 1 − (Σ b_i)^{p−1}, by Fermat; the power is a product gate of fan-in p − 1 over copies of one sum gate. MOD_q for q | p−1: F_p^* is cyclic of order p − 1, so it contains ζ of order q. On 0/1 inputs,

  w := ∏_{i=1}^{t} (1 + (ζ − 1) b_i) = ζ^{Σ b_i},

and since Σ_{j=0}^{q−1} ζ^{jk} = q·[k ≡ 0 mod q] with q invertible in F_p (q < p),

  MOD_q(b) = q^{−1} Σ_{j=0}^{q−1} w^j.

Each w^j is a product gate. MOD_{p−1} is the case q = p − 1. Each Boolean gate becomes O(1) arithmetic layers of size O(p·fan-in). For p = 3 and q = 2 this is the identity MOD_2(x) = (2 + ∏(1 + x_i))² over F_3 noted by Agrawal, Allender and Datta (JCSS 2000).

(A ⇒ B.) Carry each wire value v ∈ F_p as its one-hot code ([v = 0], …, [v = p−1]). An input or constant has a trivial code. A sum gate g = Σ_i c_i h_i, with constants c_i: for each residue r, let N_r be the number of i with c_i h_i = r; the bits [c_i h_i = r] are ORs of code bits. The bit [N_r ≡ e mod p] is a MOD_p gate applied to these bits together with p − e constant 1s. Then g = Σ_r r·N_r mod p is a fixed function of the p(p−1) bits [N_r ≡ e], computed by a constant-size DNF. A product gate g = ∏_i h_i: [g = 0] = OR_i [h_i = 0]. Otherwise fix a generator γ of F_p^* and write h_i = γ^{e_i} with e_i ∈ Z/(p−1). The counts M_e = #{i : e_i = e} mod (p−1) are read off with MOD_{p−1} gates with constant padding, and g = γ^{Σ_e e·M_e} is a constant-size function of these bits. Each arithmetic layer becomes O(1) Boolean layers of polynomial size, since p is fixed. ∎

**Corollary 1.2 (PROVED).** For p odd, the statement "#DHC mod p needs superpolynomial-size constant-depth functional circuits over F_p" is equivalent to #DHC mod p ∉ AC⁰[MOD_p, MOD_{p−1}] (non-uniform). For p = 3 it is #DHC mod 3 ∉ AC⁰[6].

## 2. Characteristic zero: constant depth sits at TC⁰

**Theorem 2.1 (PROVED; standard ingredients).**
(a) Every TC⁰ circuit of size S and depth d can be simulated on 0/1 inputs by a constant-depth arithmetic circuit over Q of depth 3d and size O(S³).
(b) Conversely, a depth-d, size-S arithmetic circuit over Q whose constants have bit-length ≤ b computes, on 0/1 inputs, values that a TC⁰ circuit of size poly(S^d, b) computes exactly.

*Proof.* (a) A threshold gate [Σ_{i≤t} b_i ≥ k] equals P(Σ b_i), where P = Σ_{w=k}^{t} L_w and L_w(y) = ∏_{u≠w, 0≤u≤t} (y − u)/(w − u) is a Lagrange basis polynomial on {0, …, t}. This is a Σ Π Σ circuit with O(t²) gates: the sums Σ b_i − u, then products, then a weighted sum. The same interpolation is the core of Forbes–Kumar–Saptharishi's Lemma 3.2. AND, OR and NOT are special cases. (b) On 0/1 inputs every gate value is a rational whose numerator and denominator have poly(S^d, b) bits, because the degree is at most S^d. Iterated addition and iterated multiplication of polynomially many polynomial-bit integers lie in TC⁰ (non-uniformly classical; uniformly Hesse–Allender–Barrington 2002). ∎

**Corollary 2.2 (PROVED).** A superpolynomial lower bound for constant-depth functional circuits over Q computing HC_m implies #DHC ∉ FTC⁰ (non-uniform, binary output), and hence EXP ⊄ TC⁰. Part (b) shows that for circuits with polynomial-bit constants the two statements are equivalent.

## 3. The ladder

For each rung: the model of the functional circuit, its Boolean meaning, and the status for HC_m (or perm_m). "Formal" means the corresponding lower bound for computing the polynomial in F[x].

| Rung | Field | Boolean meaning of a functional lower bound | Functional status | Formal status |
|---|---|---|---|---|
| R0 multilinear formulas, ROABPs, set-multilinear models | any | weak read-restricted formulas | KNOWN where formal is known: for syntactically multilinear models, functional = formal on the cube (two multilinear polynomials that agree on {0,1}ⁿ are equal; FKS Obs. 1.5). Raz's multilinear-formula bounds for perm/det transfer verbatim | KNOWN (Raz 2004/2009, Raz–Yehudayoff) |
| R1 depth 3 (and homogeneous depth 4 with bounded individual degree) | any / finite | depth-3 fragments | KNOWN for a VNP family (FKS Thms 1.6, 1.7; Grigoriev–Razborov 2000 over finite fields as functions on F_qⁿ) | KNOWN |
| R2 constant depth | F_2 | AC⁰[2] | KNOWN for ⊕DHC (Prop. 3.1 below) | KNOWN |
| R2 constant depth | F_p, p odd | AC⁰[MOD_p, MOD_{p−1}] ⊇ AC⁰[6] (Thm 1.1) | **OPEN** | KNOWN: superpolynomial, Limaye–Srinivasan–Tavenas 2021 (large char), Forbes 2024 (every field), transferred to perm_m and HC_m by projection |
| R2 constant depth | Q | TC⁰ (Thm 2.1) | **OPEN** | KNOWN (LST 2021) |
| R3 depth O(log n / log log n), polynomial size | F_2 | AC⁰[2] of that depth, which contains NC¹ | KNOWN up to depth (1/2 − ε)·log n / log log n (Razborov–Smolensky); OPEN for depth C·log n / log log n with C large | formal: superpolynomial bounds known only for very slowly growing depth (LST), otherwise only via the unchecked Hexagon preprint |
| R4 formulas; circuits of formal degree poly(n) | any | ⊇ NC¹ (degree ≤ 2^{depth}); over F_2, degree-poly circuits sit between NC¹ and NC² after Valiant–Skyum–Berkowitz–Rackoff depth reduction | OPEN; implies ⊕P / Mod_pP / PP ⊄ NC¹/poly | formal: only via the unchecked Hexagon preprint (VP ≠ VNP implies VF ≠ VNP) |
| R4' formal degree ≤ n^{1+ε}, polynomial size | any | contains every depth-(1+ε)·log₂ n circuit; Boolean shadow implies only formula lower bounds of size n^{(1+ε)/c}, c the Spira balancing constant | OPEN as a functional statement; its named Boolean consequences are weak | formal: only via the Hexagon preprint |
| R5 general circuits | F_p / Q | P/poly (companion package) | OPEN | KNOWN only via the unchecked Hexagon preprint |

**Proposition 3.1 (KNOWN by composition; PROVED here).** Every depth-d AC⁰[2] circuit for ⊕DHC on n = m(m−1) bits has size 2^{m^{Ω(1/d)}}.

*Proof.* MOD_3 on N bits is computed by a width-3, length-N deterministic branching program. Read as an algebraic branching program over F_2, with edge labels x_i or 1 + x_i, it has exactly one accepting path or none, so it computes MOD_3 on the cube. The polynomial it computes in fresh edge variables y_e lies in VP, and HC is VNP-complete under p-projections over every field (Valiant 1979; see Bürgisser 2000). So that polynomial equals HC_{m}(π(y)) for some m = poly(N), where π maps each HC variable to a y_e or a constant. Substituting literals for the y_e shows that MOD_3(x) = ⊕DHC(literal projection of x) on {0,1}^N. A literal projection is depth-1 AC⁰ with no size increase. Razborov–Smolensky: depth-d AC⁰[2] circuits for MOD_3 need size 2^{Ω(N^{1/(2d)})}. ∎

## 4. The first genuinely new rung

**Definition (rung R2_p, p an odd prime).** For every fixed depth Δ there is a superpolynomial s_Δ(m) such that every depth-Δ arithmetic circuit over F_p that agrees with HC_m on {0,1}^{m(m−1)} has size ≥ s_Δ(m) for all large m. (Variant: perm_m in place of HC_m.)

**Definition (rung R2_Q).** The same over Q.

**Theorem 4.1 (PROVED reductions; the rungs are OPEN).**
(a) R2_p ⇔ #DHC mod p ∉ AC⁰[MOD_p, MOD_{p−1}] (Corollary 1.2). R2_3 ⇒ Mod_3P ⊄ AC⁰[6] ⇒ EXP ⊄ AC⁰[6].
(b) R2_Q ⇒ #DHC ∉ FTC⁰ ⇒ EXP ⊄ TC⁰ (Corollary 2.2).
(c) The formal counterparts of R2_p and R2_Q are known (Limaye–Srinivasan–Tavenas 2021; Forbes 2024 for every field, transferred to perm and HC by projections, which preserve depth). So at constant depth the **entire** remaining content is the passage from formal to functional, and that passage is an AC⁰[6]-type lower bound (p = 3) or a TC⁰ lower bound (Q).
(d) Every rung below R2 is known for HC_m or perm_m (R0, R1), and R2 is known over F_2. So R2_p for odd p, and R2_Q, are the lowest rungs of this ladder whose functional status is open. Their Boolean consequences are not known: superpolynomial ACC⁰ lower bounds are known for NEXP (Williams 2011/2014), NQP (Murray–Williams 2018) and E^NP almost everywhere (Chen–Lyu–Williams 2020), but for no function in EXP. So "EXP ⊄ AC⁰[6]" is open, and a fortiori so are Mod_3P ⊄ AC⁰[6] and EXP ⊄ TC⁰.
(e) Rate: the Boolean-to-arithmetic simulation in Theorem 1.1 is polynomial, so **any** superpolynomial functional bound suffices. The quasi-polynomial Hexagon rate is not the obstacle at this rung, in contrast with the Forbes–Kumar–Saptharishi ACC⁰ route, where the simulation costs exp(poly log n).

Not found in the literature: the rung R2_p stated as the formal-versus-functional gap for HC/perm at constant depth, together with the exact identification with AC⁰[MOD_p, MOD_{p−1}]. The identification itself is folklore in substance (Agrawal–Allender–Datta remark that finite-field arithmetic at constant depth yields ACC⁰), so we do not claim novelty for Theorem 1.1.

**Remark 4.2 (barriers at this rung; partly CONJECTURAL).** Over F_2 the rung is settled by a natural proof (Razborov–Smolensky). Over F_3 the Boolean class AC⁰[6] is exactly where the "crypto dark matter" weak-PRF candidates of Boneh–Ishai–Passelègue–Sahai–Wu (TCC 2018), which mix mod-2 and mod-3 linear maps, live (reported, not checked). If those candidates are secure, no natural property useful against AC⁰[6] exists, so a functional lower bound at R2_3 would have to be non-natural in the Razborov–Rudich sense. The Hexagon method's lower-bound functionals are non-explicit (Zorn), which is consistent with this but is not evidence that the method reaches R2_3. Independent analyses of the Hexagon method in this setting show that its two circuit-reading steps use the formal multigrading or degree filtration of the circuit's polynomial, which a functional circuit does not control. So the method gives no functional statement at R2 beyond the formal one, which LST and Forbes already give.

## 5. Weakest step

Theorem 1.1 (A ⇒ B) is the step most worth rechecking: it uses that F_p^* is cyclic, to turn products of nonzero residues into sums of discrete logarithms mod p − 1, and that MOD_{p−1} gates with constant padding read off counts mod p − 1. The transfer of formal constant-depth lower bounds to HC_m uses VNP-completeness of HC under p-projections over every field (Valiant) and the fact that projections preserve depth. The exact LST/Forbes exponents were not re-derived; only "superpolynomial" is used.
