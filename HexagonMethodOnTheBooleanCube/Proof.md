# Does the Hexagon VP ≠ VNP method survive on the Boolean cube? A step-by-step survival table

Status: written proof, not independently audited. Informal mathematics only.

## 0. Setting and conventions

**The asset.** Hexagon preprint 2611.00954v1, "VP ≠ VNP over every field", together with its Lean release. Its main theorem (MT) says the following. There is an absolute c₀ > 0, and for every characteristic p an ineffective m₀(p), such that over every field of characteristic p and for every m ≥ m₀(p), every arithmetic circuit computing HC_m *as a polynomial* has more than m^{c₀(log m)^{1/3}} gates. The same holds for PERM_m when p ≠ 2. Everything below that is labelled CONDITIONAL names the statement of the preprint it uses. We do not re-verify the preprint.

**Functional computation** (Forbes–Kumar–Saptharishi 2016, Def. 1.2). Let D ⊆ F be a finite set. A circuit C *functionally computes* f on Dⁿ if C(a) = f(a) for every a ∈ Dⁿ. We study three weakenings of "C computes f":

- (a) agreement on the cube {0,1}ⁿ, equivalently C ≡ f modulo (x_i² − x_i);
- (b) agreement on a grid Dⁿ with |D| = q small;
- (c) agreement on {0,1}ⁿ, with C of formal degree ≤ poly(n).

**Known baseline** (FKS 2016, Observation 1.5; KNOWN). If two polynomials have individual degrees < |D| and agree on Dⁿ, they are equal. In particular, functional computation of a multilinear polynomial on the cube by a circuit whose *output* is multilinear is formal computation.

**Notation from the preprint.**

- *Network polynomial.* f_{k,ℓ} = Σ_σ ∏_{a=1}^k x_{a,σ_a}. Here σ puts an ℓ-bit string on every edge of K_k, and σ_a is the tuple of the k−1 strings at node a. It is set-multilinear in k blocks X_a = {x_{a,τ} : τ ∈ {0,1}^{ℓ(k−1)}}, each of size N = 2^{ℓ(k−1)}, so n = kN.
- *Tensor.* Its coefficient tensor is T_{k,ℓ}(σ_1,…,σ_k) = ∏_{a<b} [σ_a(ab) = σ_b(ab)], a product of wires of dimension 2^ℓ.
- *SM part.* SM(P) is the part of P of degree exactly 1 in every block.
- *Balanced decomposition.* A balanced decomposition of a k-party tensor U with r terms per set is a sum U = Σ_{S balanced} Σ_{δ<r} A_{S,δ} ⊗ B_{S,δ}. Here S ranges over the block sets with k/3 ≤ |S| ≤ 2k/3, A lives on the parties in S, and B lives on the complement.

## 1. The architecture: which steps look at what

The preprint's own Figure 1 caption says the following. The proof touches the circuit in exactly four places:

- two **P arrows**, which substitute into the circuit;
- two **C arrows**, which read the polynomial at every gate.

Everything else is free of both circuits and polynomials. Grepping the text and the Lean statements gives the following inventory.

| # | Step (preprint name) | What it uses | Uses grading / degree / formal identity / field size? |
|---|---|---|---|
| S0 | Common part: spectral points (A.1), lem_exponents, lem_hubs, prop_identity/prop_crossing, thm_cn, CAT(0) embedding, thm_alt | k-tensors over the field and restrictions | No polynomial and no circuit occur. The tensors carry only a party structure, with no grading. |
| S1 | Lemma M.1 (pass to K = algebraic closure of the prime field, by the Nullstellensatz); Lemma N.2 (Laurent constants) | "C computes f" as an identity over a finitely generated algebra | It uses polynomial identities in the *constants*. It does not use homogeneity. |
| S2 | P arrows: Prop. E.1/M.2, cor_clauses / cor_clauses_hc, Lemma E.3 (lem_fkl_perm), Lemma K.3's use of the clause sum | Substitution of matrix entries that are affine in one variable | It uses the identity HC_{m'}(A) = (clause sum) in F[y]. For the circuit, it only evaluates it at A. |
| S3 | **C arrow, flat case:** Lemma E.4 (lem_balanced) | The SM part of the computed polynomial, by induction over gates | **Yes: the block multigrading** of F[X_1,…,X_k] and formal identity |
| S4 | Flat comparison: Lemma E.7, Props E.9 and E.10, prop_flat_rate | A balanced decomposition of T_{k,ℓ} | No circuit. It uses only the decomposition and T. |
| S5 | **C arrow, contracting case:** Lemma K.2 (lem_lowdeg) | Homogeneous parts of degree ≤ D at every gate, and parse trees | **Yes: the total-degree filtration** and formal identity |
| S6 | Contracting machinery: thm_poincare, thm_duality, thm_laws, thm_tree, thm_cut, lem_postpone, prop_next, thm_noacc, and the Eisenbud reduction to a finite field | Programs and tensors | No circuit, apart from the accelerator that S5 supplies. |

Steps one might expect but **that do not occur in the main theorem**:

- Strassen's degree bound and homogenisation. Homogenisation appears only in later corollaries, such as division elimination.
- Homogeneous components of HC_m or PERM_m. The C arrows act on the circuit for f_{k,ℓ} or for Φ, never on the HC circuit itself.
- Infinite fields. These enter only through S1, which passes to the algebraic closure.

Grading enters at exactly two places, S3 and S5.

## 2. The survival table

| Step | (a) cube | (b) grid, |D| = q | (c) cube + poly degree |
|---|---|---|---|
| S0 | survives (vacuously) | survives | survives |
| S1 | survives (Prop. 2.1) | survives | survives |
| S2 (HC, char 2) | survives (Prop. 2.2) | survives if D ⊇ {0,1} | survives (degree does not increase) |
| S2 (HC, odd char) | **as formalised, needs correctness on {−1,0,1}**. The variant through a shift survives on the cube (Prop. 2.2). | survives if D ⊇ {−1,0,1} | survives |
| S2 (PERM, char ≠ 2) | needs correctness on a grid containing 0, ±1, ±½ (Prop. E.1 entries) | survives if D contains these | survives |
| **S3** | **FAILS** (Thm 3.1) | **FAILS for every finite D** (Thm 3.1) | **FAILS** (degree grows only by a factor ≤ 4) |
| S4 | survives *given* a balanced decomposition of T, and is robust to low-rank perturbations (Rem. 4.3); nothing feeds it | same | same |
| **S5** | **FAILS** (Thm 3.2) | **FAILS for every finite D** | **FAILS** (degree grows by a factor O(D), which stays poly) |
| S6 | survives (vacuously); nothing feeds it | same | same |

**Seed verdict** (the seed was "the asymptotic spectrum is built from the graded tensor; the quotient has no grading; homogenisation fails; so the method breaks at the very first step"):

- PARTLY WRONG on *where*: steps S0, S1 and S2 survive. The first step that breaks is the first step that reads inside the circuit.
- PARTLY WRONG on *which* grading: the main theorem uses no homogenisation of HC. Step S3 uses the block multigrading of the network polynomial, and step S5 uses the degree filtration of the run polynomial.
- RIGHT in substance: both C arrows read a graded piece that the function on the cube does not determine. Section 3 proves this in a strong, pipeline-level form, and Section 4 explains why: products of polynomials across disjoint blocks become *Kronecker* products of coefficient tensors, whereas products of functions become *Hadamard* products.

**Prop. 2.1 (S1 survives; PROVED).** Correctness on Dⁿ, for D inside the prime field, is the finite system of identities C(a) = f(a), a ∈ Dⁿ. Each is a polynomial identity with integer coefficients in the constants of the circuit. The Nullstellensatz argument of Lemma M.1 sends a solution over any field of characteristic p to a solution over K. For D ⊄ prime field, adjoin D to the finitely generated algebra first; the argument is unchanged. ∎

**Prop. 2.2 (S2: what the P arrow needs; PROVED).** By the Lean statement `clauses_of_complete` (Paper/Grids.lean, the weight `wt n.1 - 1` on the first literal of a clause), the matrix produced by cor_clauses_hc has entries in {0, 1} ∪ {y − 1 : y a variable of the clause sum}. Here 0 and 1 are constants.

- Hence a 0/1 point y is sent to an HC_{m'} input in {0,1}^{m'²} when 2 = 0, and in {−1,0,1}^{m'²} otherwise.
- So in characteristic 2, an HC circuit that is correct on the cube yields, by substitution, a circuit correct on the cube for f_{k,ℓ} (and for Φ). In odd characteristic it needs correctness on {−1,0,1}.
- Alternatively, put y' = y − 1 as the new variables. A circuit correct on the cube for HC then yields a circuit correct on the cube for f_{k,ℓ}(1 + y'). This suffices, because SM(f_{k,ℓ}(1 + y')) = f_{k,ℓ}(y'): in ∏_a (1 + y'_{a,σ_a}), the part of degree 1 in every block is ∏_a y'_{a,σ_a}.
- For PERM, Prop. E.1 uses entries 0, ±1 and ±½ (together with y − 1), so a grid containing these is needed.

∎

Remark. The preprint's sentence that the P arrows "send inputs 0 and 1 to inputs 0 and 1 (cor_clauses_hc)" is correct over F₂, which is the case discussed there. In odd characteristic the formalised construction uses −1.

## 3. The C arrows carry no functional information: pipeline-level erasure

The preprint (Section 2.5) gives one polynomial that vanishes on the cube but has a nonzero SM part. A planting lemma at the level of f_{k,ℓ} appears in the companion package FunctionalHexagonSanityTests. The statements below are stronger in three respects:

- they act on the *HC circuit*, through the formalised P arrow, so they refute the actual pipeline (HC circuit → substitute → read the SM part or low-degree part);
- they hold on every finite grid;
- they stay inside every circuit class closed under substituting a fixed univariate polynomial at the inputs.

**Lemma 3.0 (Hermite interpolation in any characteristic; PROVED).** Let a_1,…,a_r ∈ F be distinct, with multiplicities μ_i ≥ 1 and prescribed values c_{i,j} (0 ≤ j < μ_i). Then there is a unique polynomial v of degree < Σμ_i with v^{(j)}-conditions at a_i, in the following sense: v ≡ Σ_{j<μ_i} c_{i,j}(x − a_i)^j modulo (x − a_i)^{μ_i}.

*Proof.* The map F[x]_{<Σμ} → ∏_i F[x]/(x − a_i)^{μ_i} is linear between spaces of equal dimension. It is injective, because a polynomial in the kernel is divisible by ∏(x − a_i)^{μ_i}, the factors being pairwise coprime. ∎ (Using Taylor coefficients instead of derivatives makes the statement valid in characteristic p.)

**Subalgebra fact.** For μ ≥ 1, the polynomials p(y) whose Taylor expansion at 0 has no terms of degree 1,…,μ form a subalgebra R_μ ⊆ F[y]. Indeed, if p = p₀ + O(y^{μ+1}) and q = q₀ + O(y^{μ+1}), then pq = p₀q₀ + O(y^{μ+1}). A polynomial in several variables y built by ring operations from elements of the various R_μ (each in one variable) has, in every monomial, each variable to exponent 0 or > μ.

**Theorem 3.1 (erasure for the flat pipeline; PROVED).** Let F be any field and let D_P be the grid needed by the P arrow: {0,1} in characteristic 2, {−1,0,1} otherwise. There is a fixed polynomial v with:

- v = x² in characteristic 2;
- deg v ≤ 4 otherwise.

It has the following property. Let G be any circuit of size s and formal degree d with G = HC_{m'} on D_Pⁿ. Then G' := G(v(x_{11}),…,v(x_{m'm'})):

1. agrees with HC_{m'} on D_Pⁿ;
2. has size ≤ s + O(m'²) and formal degree ≤ 4d;
3. under the substitution A of cor_clauses_hc for f_{k,ℓ}, satisfies SM(G'(A)) = 0.

So Lemma E.4 applied to G'(A) returns the empty decomposition, a decomposition of the zero tensor, and step S4 receives nothing.

*Proof.*

- *Choice of v.* In characteristic 2, put v = x². Then v(c) = c for c ∈ {0,1}, and v(y + c) = y² + c² has no linear term. In odd characteristic, choose v by Lemma 3.0 with v(−1) = −1, v(0) = 0, v(1) = 1 and zero first Taylor coefficient at −1 and at 0. That is five conditions, so deg v ≤ 4.
- *Item 1.* v is the identity on D_P, so G' = G on D_Pⁿ.
- *Item 2.* Each v(x_q) costs O(1) gates, and composition multiplies the degree by deg v ≤ 4.
- *Item 3.* Each entry A_q is a constant c ∈ {0,1}, or y − 1 for a clause variable y (Prop. 2.2). Then v(A_q) is either the constant v(c) = c, or v(y − 1) = v(−1) + 0·y + O(y²), which lies in R_1 in the variable y. In characteristic 2, −1 = 1 and the same holds.
- G'(A) is a polynomial expression in the v(A_q), so by the subalgebra fact every monomial of G'(A) has each y-variable to exponent 0 or ≥ 2. An SM monomial has some variable to exponent exactly 1. Hence SM(G'(A)) = 0.
- *Shifted variant on the cube in odd characteristic.* Use v = x² and A' with entries y'. ∎

**Planting form (PROVED).** For any set-multilinear h in the blocks with a circuit of size t, the circuit G'(A) + h(y) − h(y^{∘2}_{block 1}) agrees with G(A) on the cube and has SM part h. Here h(y^{∘2}_{block 1}) means h with every variable of block 1 squared. On the cube y² = y; and h(y^{∘2}_{block 1}) has degree 2 in block 1 in every monomial, so it has no SM part. For an arbitrary finite grid D, replace y² by a polynomial w with w|_D = id and zero linear Taylor coefficient. Such a w exists by Lemma 3.0, of degree ≤ |D| + 1: impose w = id on D, and zero linear coefficient at 0, with 0 added as a node if 0 ∉ D.

**Theorem 3.2 (erasure for the contracting pipeline; PROVED).** Let D ≥ 1 be the degree threshold of Lemma K.2, and let A be the substitution of Lemma K.3 for Φ. There is a polynomial v_D with:

- v_D = x^{2^j} in characteristic 2, where 2^j > D;
- deg v_D ≤ 2D + 2 otherwise, by Lemma 3.0: v_D = id on {−1,0,1}, with Taylor coefficients 1,…,D equal to zero at −1 and at 0.

It has the following property. For every circuit G that agrees with HC_{m'} on D_Pⁿ, the circuit G' := G(v_D(x)):

- agrees with HC_{m'} on D_Pⁿ;
- has size ≤ s + O(m'² log D) in characteristic 2 (by repeated squaring), or s + O(m'² D) otherwise;
- has degree ≤ (2D + 2)d;
- satisfies (G'(A))_{≤D} = G'(A)(0), a constant.

So the program of Lemma K.2 evaluates a constant at every indicator point. The identity "value = sum(I) on every short plain instance" required of an accelerator (Def. K.1) fails, and steps S6 receive nothing.

*Proof.* Same as Theorem 3.1, with R_D in place of R_1. In characteristic 2, (y + c)^{2^j} = y^{2^j} + c (Frobenius), and c^{2^j} = c for c ∈ {0,1}. Every nonconstant monomial of G'(A) has degree > D. ∎

**Corollary 3.3 (class dichotomy; PROVED).** Call a circuit class 𝒞 *substitution-closed* if, for every fixed univariate polynomial v of degree ≤ r, replacing each input x by v(x) maps 𝒞-circuits of size s to 𝒞-circuits of size ≤ c_r·s + c_r·n. Examples are all circuits, circuits of degree ≤ poly(n), circuits of degree ≤ n^{1+ε} (with the factor-4 slack), formulas, algebraic branching programs, and constant-depth circuits (product depth goes up by O(1)).

For every substitution-closed 𝒞, the two Hexagon pipelines can prove no functional lower bound against 𝒞, on the cube or on any fixed finite grid. Every functional 𝒞-circuit is shadowed by a functional 𝒞-circuit of comparable size for which the C arrow returns zero (flat case) or a constant (contracting case).

At the other extreme, classes whose output is forced to have individual degree < |D| (for example multilinear output on the cube) satisfy functional = formal by FKS Observation 1.5. For them (MT) applies verbatim. This is KNOWN and trivial.

*Proof.* Theorems 3.1 and 3.2 use only input substitution by v or v_D. ∎

The only natural class that is neither substitution-closed nor output-multilinear is "formal degree ≤ deg f". It is treated in Section 5.

## 4. Why: Kronecker versus Hadamard, and a refutation of every vertex-based repair

**Prop. 4.1 (the algebraic reason; PROVED).** For a block set B let P^{[B]} be the part of P of degree 1 in each block of B and degree 0 in the others, and let t(P^{[B]}) be its coefficient tensor. Then:

- (formal) t((P₁P₂)^{[B]}) = Σ_{B₁ ⊔ B₂ = B} t(P₁^{[B₁]}) ⊗ t(P₂^{[B₂]}). The parts are *disjoint*, so every term has rank ≤ 1 across (B₁ | B₂). Lemma E.4 iterates exactly this.
- (functional) For the truth table Tab(g) ∈ ⊗_a F^{{0,1}^N} (one party per block, indexed by the block's 0/1 assignments), Tab(g₁g₂) = Tab(g₁) ⊙ Tab(g₂), the Hadamard product on *all* parties.

Ranks multiply under the Hadamard product across every cut, so no disjoint-support splitting exists. In the quotient ring, each block algebra Fun({0,1}^{X_a}) = F·1 ⊕ 𝔪_a has an idempotent augmentation ideal: 𝔪_a² = 𝔪_a. In the polynomial ring, the degree-1 part satisfies (degree 1)·(degree 1) ⊆ degree 2. The splitting is the second fact.

*Proof.* Direct from the definitions. A product of monomials has block degree equal to the sum of the block degrees, and functions on a product set multiply pointwise. ∎

**Prop. 4.2 (the spectral side does survive; PROVED).** Let 𝟙_τ ∈ F^{{0,1}^N} be the vector A ↦ [A_τ = 1]. Then Tab(f_{k,ℓ}) = (L ⊗ ⋯ ⊗ L)·T_{k,ℓ}, where L: e_τ ↦ 𝟙_τ. Conversely, restricting each party to the N one-hot assignments recovers T_{k,ℓ}. So Tab(f_{k,ℓ}) and T_{k,ℓ} are restrictions of each other, and every spectral point takes the same value on both.

The functional object therefore has exactly the spectral value the method needs. Only the circuit side (Prop. 4.1) fails. Spectral points are sub-multiplicative on Hadamard products (T ⊙ T' is a restriction of the party-wise product T ⊠ T' by the diagonal maps) and sub-additive on sums. But starting from rank-one variable tables, this bounds the spectral value of the table of a size-s circuit only by about 2^{2^s}, which is useless.

**Remark 4.3 (S4 is robust; PROVED by concatenating decompositions of T + E and −E).** Let 𝒰 be a balanced decomposition of T + E, with ≤ r terms per balanced set, where E has a balanced decomposition with ≤ e terms per set. Then T has one with ≤ r + e terms per set. So the flat comparison tolerates low-rank errors. The erasure of Theorem 3.1 is not a low-rank error: it removes all of T.

**Theorem 4.4 (vertex-based repairs are refuted in the flat case; CONDITIONAL on the flat hypothesis of Def. 2.1 and on the flat-case statement prop_flat_rate of the preprint).**

Let W ⊆ {0,1}ⁿ be the set of points with exactly one 1 in each block, and V(g)(τ_1,…,τ_k) := g(e_{τ_1},…,e_{τ_k}) the *vertex table*. Suppose some replacement of Lemma E.4 had the following form:

> (R) every circuit of size s computing g yields a balanced decomposition, with ≤ φ(s) terms per set, of some tensor that restricts party-wise to V(g). This covers V(g) itself, Tab(g), or any tensor determined by g on a superset of W through party-wise linear maps.

Then, in the flat case and for nondecreasing φ, φ(⌈(n/2)log₂n⌉ + 3k²ℓ) ≥ 2^{ℓk^{3/2}/16} for all k ≥ 2 and ℓ ≥ 100√k. In particular (R) is false for every φ(s) = 2^{O((log s)^α)} with α < 4/3, and so for every polynomial φ.

*Proof.*

- *The circuit G_T.* For a < b and i ≤ ℓ, let β_{a,b,i} := Σ_{τ: bit i of τ(ab) = 1} x_{a,τ}. At a point of W this is bit i of σ_a(ab). Put G_T := ∏_{a<b} ∏_{i≤ℓ} (1 − (β_{a,b,i} − β_{b,a,i})²).
- *Correctness on W.* At e_σ ∈ W each factor is 1 if the two bits agree and 0 otherwise, so V(G_T) = T_{k,ℓ}. This holds over every field.
- *Size.* The linear forms cost ≤ k(k−1)ℓN/2 = (n/2)·log₂N additions, and the product costs ≤ 3k²ℓ gates.
- *Contradiction.* By (R), some tensor U restricting party-wise to T_{k,ℓ} has a balanced decomposition with ≤ φ(|G_T|) terms per set. Applying the restriction maps to each term preserves the product structure across S and the term count, so T_{k,ℓ} has such a decomposition. In the flat case, the proof of Prop. E.10 uses the circuit only through the decomposition (Figure 1 caption: Lemma E.4 is the only C step of the flat case). So it shows that any balanced decomposition of T_{k,ℓ} needs ≥ 2^{ℓk^{3/2}/16} terms per set.
- *Rate comparison.* For the stated φ, note that log₂ n ≈ ℓ(k−1). The preprint's parameter choice (k = r², ℓ = 100r) gives 2^{ℓk^{3/2}/16} = 2^{Θ((log n)^{4/3})}, while φ(n log n) = 2^{O((log n)^α)}. ∎

**Consequence.** A functional flat argument must use the circuit's values *off* the one-hot set W in an essential way, because G_T agrees with f_{k,ℓ} on W and not elsewhere. On the whole cube, f_{k,ℓ} mod p counts consistent assignments inside given 0/1 tables, a #CSP mod p on K_k. The companion package shows that a functional flat rate for it at fixed k would already give P ⊄ SIZE(n^c) for every c. That statement is open. So the repair has to be a genuinely Boolean argument.

The contracting analogue of Theorem 4.4 is OPEN. Φ at indicator points is a weighted sum over the letter sequences of a tape automaton (Prop. I.1), and we know no small circuit for it on those points.

## 5. What the method does give functionally, and the one open case

**Prop. 5.1 (functional = formal, so the method applies; PROVED from FKS Obs. 1.5 and (MT)).** Let C have output individual degree < |D| and agree with HC_m on Dⁿ. Then C computes HC_m, so (MT) applies and size(C) > m^{c₀(log m)^{1/3}} for m ≥ m₀(p). This includes multilinear-output circuits on the cube. It is KNOWN and trivial.

**Prop. 5.2 (network-polynomial side, degree exactly k; PROVED, rate CONDITIONAL on Flat and prop_flat_rate).** If deg g ≤ k and g = f_{k,ℓ} on the cube, then SM(g) = f_{k,ℓ}. So Lemma E.4 applies to g's circuit, and in the flat case size ≥ 2^{ℓk^{3/2}/16}.

The identity breaks at degree k + 1: the polynomial f + h − h(y^{∘2}_{block 1}) with h = −f has degree k + 1 and SM part 0. This is also in the companion package.

*Proof.* u = g − f vanishes on the cube and has degree ≤ k. Its multilinearisation is 0. The coefficient there of a squarefree degree-k monomial M is the sum of u_α over the α with support supp M. Since |α| ≤ k, only α = 1_M occurs, so u_M = 0. SM monomials are squarefree of degree k. ∎

This result cannot be transported to HC through the P arrow. The degree of a cube-correct circuit for HC_{m'} is ≥ m' (multilinearisation does not raise degree, and ML = HC_{m'} has degree m'). The functional circuit for f_{k,ℓ} produced by substitution can then have degree up to m', far above k.

**Contracting-case degree budget (PROVED).** Lemma K.2 returns g(point) exactly only if D ≥ deg g, where g is the substituted circuit for Φ. Lemma K.3's clause sum has, for every one of the T steps, a one-hot code of the state and the letter. Every bit occurs in a literal, so the number of literals is ≥ T, and m' ≥ 40·(number of literals) ≥ 40T. A cube-correct HC circuit has degree ≥ m' ≥ 40T, so nothing in (c) forces deg g ≤ D, where D is of the order of the input length of the short instances (D ≪ T). Theorem 3.2 shows that deg g can be pushed above D at polynomial cost. This settles the unchecked "S ≥ T" point of the companion package: the literal count alone gives m' ≥ 40T.

**Open question 5.3 (OPEN).** Let 𝒞_m be the class of circuits of formal degree ≤ m that agree with HC_m on the cube. Erasure leaves 𝒞_m, since it multiplies the degree by ≥ 2, and single planted error terms are low rank (Rem. 4.3). So the flat pipeline is not refuted on 𝒞_m by Section 3.

What we can say:

- For G ∈ 𝒞_m, the ideal {x_q² − x_q} has a degree-compatible Gröbner basis, so G = HC_m + Σ_q (x_q² − x_q)w_q with deg w_q ≤ m − 2. Hence the homogeneous part G_m equals HC_m + Σ_q x_q²·(w_q)_{m−2}, which is ≡ HC_m modulo the monomial ideal (x_q²).
- So a superpolynomial lower bound for 𝒞_m would follow from a negative answer to: "is HC_m the squarefree part of a degree-m polynomial with a poly(m)-size circuit?"
- A positive answer would make 𝒞_m functionally easy. The flat pipeline would then receive the decomposition of f_{k,ℓ} + Σ_q SM((y_q² − y_q)·w_q(A)), and we cannot show that this error term is low rank.

We neither prove nor refute either direction. (Generic squarefree-part extraction is VNP-hard, as ∏_i(Σ_j x_{ij}z_j) shows, so no generic reduction exists.) FKS 2016 prove their functional depth-3 bounds exactly in this regime of formal degree equal to the target degree (their Thm 1.6 and footnote 2). This is the natural first rung for any functional extension of the Hexagon method.

## 6. Summary of statuses

| # | Statement | Status |
|---|---|---|
| 2.1 | Field reduction survives functional correctness | PROVED |
| 2.2 | The P arrow survives on the cube in char 2; in odd char it needs {−1,0,1} as formalised, or works on the cube after a shift | PROVED (from the Lean statement of clauses_of_complete) |
| 3.1 | Flat pipeline erasure through the HC P arrow; every finite grid; degree ×4 | PROVED |
| 3.2 | Contracting pipeline erasure; degree ×O(D) | PROVED |
| 3.3 | No functional lower bound from either pipeline against any substitution-closed class | PROVED |
| 4.1 | Kronecker (formal) versus Hadamard (functional) products | PROVED |
| 4.2 | Tab(f_{k,ℓ}) and T_{k,ℓ} are restriction-equivalent, so the spectral values agree | PROVED |
| 4.4 | Every vertex- or truth-table-based replacement of Lemma E.4 fails by a factor n^{Ω(√k)} | CONDITIONAL (flat hypothesis plus prop_flat_rate) |
| 5.1 | Output individual degree < |D| gives functional = formal | KNOWN (FKS Obs. 1.5) |
| 5.2 | f_{k,ℓ} with degree ≤ k gives SM(g) = f | PROVED (rate conditional on flat) |
| 5.3 | The HC class 𝒞_m (degree ≤ m) | OPEN |
| — | Seed "breaks at the very first step, via homogenisation" | KILLED as stated; corrected to "breaks at the two C arrows, via the block multigrading and the degree filtration" |

**Weakest step.** Theorem 4.4 relies on reading prop_flat_rate as a lower bound on balanced decompositions alone, not on circuits. This follows from the preprint's own description (Figure 1 caption; the proof of Prop. E.5 cites only Lemmas E.4 and A.3), but we did not re-verify Lemma E.7 line by line. Theorems 3.1 and 3.2 depend only on the formalised shape of the P-arrow entries, which we read from the Lean source.
