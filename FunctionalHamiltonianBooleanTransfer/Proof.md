# Functional Hamiltonian-cycle lower bounds and Boolean circuits: the exact transfer

Status: written proof, not independently audited.

## 0. Setting and notation

For a field F and a polynomial f in F[x_1, ..., x_n]:

- L_F(f) is the formal circuit size: the least number of fan-in-2 gates (+, ×) of an arithmetic circuit with inputs x_1, ..., x_n and constants from F whose output polynomial equals f in F[x].
- L^fn_F(f) is the functional (cube) circuit size: the least size of an arithmetic circuit over F, constants from F, whose output polynomial C satisfies C(a) = f(a) for every a in {0,1}^n. Equivalently C ≡ f modulo the ideal I_0 = (x_i^2 − x_i : i ≤ n).

Clearly L^fn_F(f) ≤ L_F(f).

For a Boolean function g and a basis Ω, B_Ω(g) is the least number of gates of a fan-in-2 Boolean circuit over Ω computing g (constants 0, 1 are free leaves). B(g) denotes the De Morgan basis {∧, ∨, ¬}.

The two polynomials. For m ≥ 3, with variables x_{uv} (u, v in [m]):

- perm_m = Σ_{σ ∈ S_m} Π_u x_{u σ(u)};
- HC_m = Σ_{σ an m-cycle} Π_u x_{u σ(u)}, the directed Hamiltonian cycle polynomial. Diagonal variables never occur; HC_m is multilinear in the m(m−1) off-diagonal variables, with coefficients 0 and 1.

For a 0/1 matrix a (a digraph on [m]), HC_m(a) is the number of directed Hamiltonian cycles of a, read in F. Write ⊕DHC_m(a) = HC_m(a) mod 2 and #_p perm_m(a) = perm_m(a) mod p.

The hypothesis used. "Hexagon-HC(K)" denotes the statement, taken from the preprint hexagon:2611.00954v1 (Appendix M, Theorem M.3 and the main theorem): there is an absolute c_0 > 0 and, for each characteristic, an m_0 such that every arithmetic circuit over a field K of that characteristic computing HC_m formally has more than m^{c_0 (log_2 m)^{1/3}} gates for m ≥ m_0. "Hexagon-perm(K)" is the same for perm_m, char K ≠ 2. This preprint has not been checked by a human; every use below is marked CONDITIONAL.

Reading of the preprint: its Lean-style definition of hc is "the sum over the permutations with a single cycle through all points" of Π_i X(i, σ i) on the generic m × m matrix, that is, exactly the directed HC_m above. The constant c is absolute, but m_0 depends on the characteristic. The bound is formal: the abstract itself says it does not apply to Boolean circuits.

## 1. What Forbes–Kumar–Saptharishi prove (KNOWN, restated)

Forbes, Kumar, Saptharishi, "Functional lower bounds for arithmetic circuits and connections to boolean circuit complexity", CCC 2016, arXiv 1605.04207:

1. Definition 1.2: functional computation over D^n; they fix D = {0,1}. Observation 1.5: functionally equivalent polynomials of individual degree ≤ d over a domain of size ≥ d + 1 are formally equal; in particular two multilinear polynomials that agree on {0,1}^n are equal.
2. Theorem 1.6: over any field there is a VNP family P_d (degree d, n = poly(d) variables) such that every ΣΠΣ circuit of formal degree d functionally equivalent to P_d on {0,1}^n has size exp(Ω(d log n)).
3. Theorem 1.7: same for ΣΠΣΠ circuits of formal degree d and individual degree O(1), bound exp(Ω(√d log n)).
4. The Boolean link (Lemma 3.2, Lemma 3.3, Lemma 1.3): over a field of characteristic 0 or ≥ exp(ω(poly log n)), every f in ACC^0 agrees on {0,1}^n with a quasipolynomial Σ∧ΣΠ circuit of bottom fan-in poly(log n) (from Yao and Beigel–Tarui). Hence a functional lower bound exp(ω(poly log n)) against such circuits for the permanent on {0,1}^{n^2} would give #P ⊄ ACC^0.
5. Tool: shifted evaluation dimension, which is invariant under functional equivalence (Lemma 4.3), and which tracks shifted partial derivatives only when individual degree is low.

What they do NOT contain: any functional lower bound for general circuits, and no statement over F_2 about ⊕P. The fact "a Boolean circuit of size s gives an F_p circuit of size O(s) agreeing on the cube", attributed to them in the planning notes, is folklore arithmetisation; it is proved in Section 2 below. Their Boolean target is ACC^0, reached through the large-characteristic Σ∧ΣΠ normal form, not through general circuits.

## 2. The exact size transfer

### Theorem A (F_2, exact; PROVED, folklore)

For every Boolean g: {0,1}^n → {0,1}, let ĝ in F_2[x] be its algebraic normal form (the unique multilinear polynomial over F_2 agreeing with g on the cube). Then

    L^fn_{F_2}(ĝ) = B_{∧,⊕}(g)     and     B(g)/5 ≤ L^fn_{F_2}(ĝ) ≤ 3 B(g).

Proof. An arithmetic circuit over F_2 with constants in F_2 is literally a Boolean circuit over {∧, ⊕} with constants 0, 1: on inputs in {0,1} = F_2, × is ∧ and + is ⊕. It agrees with g on the cube iff the Boolean circuit computes g. This gives the equality. For the basis change: ¬a = a ⊕ 1 (one gate), a ∨ b = a ⊕ b ⊕ ab (three gates), so B_{∧,⊕} ≤ 3B. Conversely a ⊕ b = (a ∧ ¬b) ∨ (¬a ∧ b) costs five De Morgan gates, so B ≤ 5 B_{∧,⊕}. ∎

Since HC_m is multilinear with 0/1 coefficients, its reduction mod 2 is the normal form of ⊕DHC_m. So:

    L^fn_{F_2}(HC_m) = B_{∧,⊕}(⊕DHC_m),   B(⊕DHC_m) ≥ L^fn_{F_2}(HC_m)/3.

### Theorem B (F_p, p prime; PROVED, folklore)

Let g: {0,1}^n → {0, ..., p−1} be given as a multi-output Boolean function with ℓ = ⌈log_2 p⌉ output bits, and let ĝ in F_p[x] be the multilinear polynomial with ĝ(a) = g(a) mod p on the cube. Then

    L^fn_{F_p}(ĝ) ≤ 3 B(g) + 2ℓ,     B(g) ≤ O(ℓ^2) · L^fn_{F_p}(ĝ).

For fixed p the two are within constant factors of each other (up to an additive constant).

Proof. (≤) Replace ∧ by ab, ¬a by 1 − a, ∨ by a + b − ab (at most three arithmetic gates per Boolean gate, plus the shared constant −1). On 0/1 inputs every wire carries 0 or 1 and agrees with the Boolean circuit. The output is Σ_j 2^j b_j, ℓ multiplications by constants and ℓ additions. (≥) Encode each element of F_p in ℓ bits; addition and multiplication mod p have Boolean circuits of size O(ℓ^2); inputs 0/1 map to their encodings at no cost; constants are hardwired. ∎

Remark B1 (constants). These statements concern circuits with constants in F_p. A functional circuit with constants in an extension F_{p^k} is simulated at cost O(k^2) per gate, so for the Boolean consequence only F_p-circuits matter. A functional lower bound over F_p is therefore all that is needed, and it is a weaker requirement than one over every field.

## 3. Choice of target polynomial and prime

### Proposition C1 (KNOWN)

(a) ⊕DHC (parity of the number of directed Hamiltonian cycles of a digraph) is ⊕P-complete under polynomial-time many-one reductions. Valiant, "Completeness for parity problems", COCOON 2005; restated by Björklund–Husfeldt, "The parity of directed Hamiltonian cycles", FOCS 2013 (arXiv 1301.7250), Section 1.2.

(b) In characteristic 2, perm_m = det_m, so ⊕perm is in P (Gaussian elimination). The permanent is useless over F_2. Among the two polynomials covered by the preprint, only HC_m is available in characteristic 2.

(c) The undirected Hamiltonian-cycle count is useless mod 2: substituting x_{uv} = x_{vu} = y_{{u,v}} into HC_m gives 2·UHC_m (each undirected cycle is counted in both orientations, m ≥ 3), which is 0 in characteristic 2. Only the directed polynomial carries ⊕P-hardness. The preprint's hc is the directed one.

### Proposition C2 (perm mod an odd prime; KNOWN in substance from Valiant 1979, proof written out here)

For each odd prime p, the function a ↦ perm_m(a) mod p on 0/1 matrices is Mod_pP-hard under polynomial-time reductions, and Mod_pP ⊆ P/poly iff this function has polynomial-size Boolean circuits.

Proof. Hardness. Valiant's reduction ("The complexity of computing the permanent", TCS 8, 1979) maps a 3-CNF φ in polynomial time to an integer matrix A_φ with entries in {−1, 0, 1, 2, 3} and an integer t(φ) such that perm(A_φ) = 4^{t(φ)} · #φ. Reduce the entries mod p to representatives in {0, ..., p−1}. Remove the non-0/1 weights by gadgets. Think of a matrix as a weighted digraph with loops, perm as the weighted sum of cycle covers. Replace an arc u → v of weight w ≥ 2 by w new vertices a_1, ..., a_w, each with arcs u → a_i and a_i → v and a loop a_i → a_i, all of weight 1. In a cycle cover, each a_i has in-neighbours {u, a_i} and out-neighbours {v, a_i}. So either u → a_i → v is used for exactly one i (the other a_j take their loops), or all a_i take their loops. A cover of the old digraph using the arc therefore corresponds to exactly w covers of the new one, and a cover not using it to exactly one. (Two arcs leaving u are never both used, because u has out-degree 1 in a cover.) The new 0/1 matrix B_φ has polynomial size and perm(B_φ) ≡ perm(A_φ) ≡ 4^{t} #φ (mod p). Since p is odd, 4 is invertible mod p, so #φ mod p, which is Mod_pP-complete (Cook–Levin is parsimonious), reduces to perm mod p on 0/1 matrices.

Membership of the bits. For j in F_p, [perm(B) ≢ j] equals (perm(B) + p − j)^{p−1} mod p by Fermat, and (perm(B) + p − j)^{p−1} is a #P function (#P is closed under sums and products). So {B : perm(B) ≢ j mod p} is in Mod_pP. For prime p, Mod_pP is closed under complement (Beigel–Gill 1992), so each output bit of perm mod p is a Mod_pP predicate. Hence Mod_pP ⊆ P/poly makes perm mod p computable in P/poly; the converse is the hardness part. ∎

Remark C3. The weakest point of C2 is citation-level: Valiant's 1979 matrix entries and the closure of Mod_pP for prime p are recalled, not re-derived. The gadget argument above is complete.

So the targets are fixed:

| prime | polynomial | Boolean function | class | covered by the preprint? |
|---|---|---|---|---|
| 2 | HC_m (directed) | ⊕DHC_m | ⊕P-complete | yes (HC, every field) |
| 2 | perm_m | ⊕perm = ⊕det | in P | perm excluded in char 2, and useless anyway |
| odd p | perm_m | perm mod p | Mod_pP-hard, complete in the sense of C2 | yes (perm, char ≠ 2) |
| odd p | HC_m | #DHC mod p | Mod_pP-hard if a parsimonious reduction from SAT to directed HC is used (not re-checked here) | yes |

## 4. The transfer theorem

### Corollary D (PROVED from A, B, C1, C2)

(i) ⊕P ⊄ P/poly holds if and only if L^fn_{F_2}(HC_m) is not bounded by any polynomial in m.

(ii) For odd prime p, Mod_pP ⊄ P/poly holds if and only if L^fn_{F_p}(perm_m) is not bounded by any polynomial in m.

(iii) Quantitatively, if L^fn_{F_2}(HC_m) > s(m) for all m ≥ m_1, then every De Morgan circuit computing ⊕DHC_m on its m(m−1) input bits has more than s(m)/3 gates for all m ≥ m_1. This is an almost-everywhere bound for one explicit ⊕P-complete function; it is stronger than ⊕P ⊄ P/poly, which only needs infinitely many lengths.

Proof. (i) If ⊕P ⊆ P/poly then ⊕DHC, which is in ⊕P (guess an m-cycle and check it), has polynomial Boolean circuits, hence polynomial L^fn by Theorem A. Conversely, polynomial L^fn gives polynomial Boolean circuits for ⊕DHC by Theorem A. By C1(a) every ⊕P language reduces to ⊕DHC by a polynomial-time map to digraphs on poly(N) vertices, and P/poly is closed under such reductions. (ii) is the same with Theorem B and C2. (iii) is Theorem A. ∎

So a functional lower bound on the cube over F_2 for HC is not merely sufficient for ⊕P ⊄ P/poly: it is equivalent to it, up to polynomial factors.

The ladder with the classical implications (KNOWN):

    NP ⊄ P/poly  ⟹  PH ⊄ P/poly  ⟹  ⊕P ⊄ P/poly  ⟺  L^fn_{F_2}(HC_m) superpolynomial.

The middle arrow is Toda (PH ⊆ BPP^{⊕P}) plus BPP^{P/poly} ⊆ P/poly. The functional target is therefore weaker than NP ⊄ P/poly and gives no decision lower bound.

## 5. Functional-to-formal reductions for HC are exactly the open problem

The known direction. Formal ⟹ functional is trivial: L^fn ≤ L. So ⊕P ⊄ P/poly ⟹ HC ∉ VP over F_2 (for circuits with F_2 constants). For general finite fields the corresponding "Cook implies Valiant" statements, with arbitrary constants and collapses of the Boolean hierarchy, are Bürgisser's, "Cook's versus Valiant's hypothesis", TCS 235 (2000) (KNOWN). The planned route needs the converse direction, Valiant ⟹ Cook, for one family.

### Theorem E (PROVED; uses Hexagon-HC(F_2) only where marked)

For R: N → N call TP_R the transfer principle "L_{F_2}(HC_m) ≤ R(L^fn_{F_2}(HC_m)) for all m", and TP_poly the qualitative principle "if L^fn_{F_2}(HC_m) is polynomially bounded then so is L_{F_2}(HC_m)".

(a) Unconditionally, TP_poly is equivalent to "⊕P ⊆ P/poly ⟹ VP = VNP over F_2 for HC". That is the converse of the Cook ⟹ Valiant direction.

(b) CONDITIONAL on Hexagon-HC(F_2): TP_poly ⟺ ⊕P ⊄ P/poly.

(c) CONDITIONAL on Hexagon-HC(F_2): if TP_R holds with R increasing, then L^fn_{F_2}(HC_m) ≥ R^{−1}(m^{c_0 (log_2 m)^{1/3}}) for m ≥ m_0(2). With R polynomial this is a quasi-polynomial-type almost-everywhere lower bound for ⊕DHC by Corollary D(iii).

Proof. (a) is Corollary D(i) substituted into TP_poly. (b) If ⊕P ⊄ P/poly, the premise of TP_poly fails by D(i), so TP_poly holds vacuously. If ⊕P ⊆ P/poly, the premise holds by D(i) and the conclusion fails by Hexagon-HC(F_2), so TP_poly is false. (c) is immediate. ∎

Consequences, each PROVED as a statement about proofs, relative to Hexagon-HC(F_2):

1. Any proof of a functional-to-formal reduction for HC over F_2, of any kind (self-reduction, substitution, projection, grid extension, multilinearisation), even the weakest qualitative one, is a proof of ⊕P ⊄ P/poly. No such reduction can be easier than the Boolean lower bound itself. The reduction step and the Boolean goal are the same problem.
2. A reduction conditional on derandomised PIT, of the form "PIT in P ⟹ TP_poly", would yield "PIT in P ⟹ ⊕P ⊄ P/poly". Kabanets–Impagliazzo (2004) only give "PIT in P ⟹ NEXP ⊄ P/poly or perm ∉ VP", and the second disjunct is already supplied by the preprint, so their theorem adds nothing here. The stronger implication is not found in the literature. A PIT-conditional reduction would be a new hardness-from-derandomisation theorem of that strength.
3. The same holds for perm over F_p, p odd, with Mod_pP (Corollary D(ii), Hexagon-perm(F_p)).

Downward self-reduction, the Kabanets–Impagliazzo-style idea in the planning notes, specifically. HC_m(X) = Σ_{u ≠ v, u,v < m} x_{um} x_{mv} ∂_{x_{uv}} HC_{m−1}(X|_{[m−1]}), and for multilinear f, ∂_{x_i} f = f|_{x_i=1} − f|_{x_i=0}. Every operation in such an identity maps the cube into the cube (Boolean products, 0/1 substitutions). Applied to functional circuits for HC_{m−1}, it therefore produces a functional circuit for HC_m and nothing more. Reaching a formal identity needs values of the given circuit off the cube, and those values are unconstrained. This is the concrete form of point 1: self-reducibility is closed inside the functional world.

## 6. Self-check (adversarial)

- Formal versus functional: Theorems A, B and D are entirely about functional circuits and Boolean circuits. The preprint is used only in Theorem E(b), (c), as a formal statement over F_2.
- Field: the Boolean transfer needs F_2 (respectively F_p) with constants in the prime field. The preprint is claimed over every field, so in particular over F_2 and F_p.
- Which polynomial: the directed HC_m, as defined in the preprint. Undirected HC is 0 mod 2 (C1(c)).
- Inputs: 0/1 adjacency matrices, diagonal ignored.
- Degree: no degree bound is imposed anywhere. Theorem A holds for circuits of arbitrary formal degree, which is exactly why it reaches general Boolean circuits.
- Uniformity in m and ineffective m_0: Corollary D(i) is i.o.; D(iii) and E(c) inherit "for all m ≥ m_0(2)" with m_0 ineffective, so they give a.e. bounds with an unknown threshold. This does not affect the qualitative equivalences.
- Weakest step: the citations in C1(a) (Valiant 2005) and in C2 (Valiant 1979 entries; Mod_pP closure, Beigel–Gill). The transfer theorems themselves are elementary.
