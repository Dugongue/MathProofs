# Satisfiability-preserving compression: polynomial systems, bilinear systems, colouring

This report applies the collision-to-certificate method of two papers by Max Kanat-Alexander, written by GPT-6 under his direction:

- [KA-SAT] *One Bit per Triple for 3-SAT*, 16 Dec 2026, https://mkanat.github.io/axioms/complexity/ (sat_bits)
- [KA-CL] *How Many Bits Can CLIQUE Forget?*, 17 Dec 2026, same site (clique_savings)

The new settings are polynomial systems over F_2 of degree d ≥ 2 (MQ when d = 2), bilinear systems (3-tensors), and k-colouring. All lower bounds assume NP ≠ coNP and concern deterministic polynomial-time compressors in the sense of [KA-SAT] §1.1. A compressor is a polynomial-time map f with f(I) = f(J) ⇒ (I ∈ Π ⇔ J ∈ Π). The decoder may be arbitrary.

**Headline.** For k-CNF the cost is C(n,k) bits, the same as the count of k-SAT functions. For degree-d systems over F_2 it is of order n^{d+1}, not n^d:

- Every deterministic compressor needs at least (c_d − o(1))·n^{d+1} bits, with c_d = d^d / ((d+1)^{d+1} d!). For MQ this is 2n³/27.
- A one-sided randomized compressor achieves (1/d! + o(1))·n^{d+1} bits.
- c_d·n^{d+1} is exactly the number of bits needed to name a graph of a degree-d map. The method that proves the lower bound can never exceed log₂ of the number of degree-d varieties, which is at most (n+1)·N_d.

For bilinear systems, a poly-time compressor cannot save a single bit of the tensor. For k-colouring the leading constant lies between 1 − 1/(k−4) and 1 − 1/k.

---

## 0. The tool, checked against the source

**Missing-Label Lemma ([KA-SAT] Lemma 4, the same as Lemma 3 of the edge paper used in [KA-CL] §3).** The lemma considers a circuit V of size s with an acceptance bit, Y = {outputs of V on accepting inputs}, and an affine map H from output strings to r = r(s) bits, where 2^r is polynomial in s. Suppose a polynomial-time verifier, given (V, H, certificate), either fails or returns an r-bit label, and for all large s:

- (sound) if Y = {y}, no returned label equals H(y);
- (complete) if Y = ∅, some certificate succeeds for every H.

Then NP = coNP.

I re-derived the proof in [KA-SAT] §2:

- the K² pairwise-independence count in §2.1: mean K, variance K − 1, union bound K(K−1)/K² < 1;
- the restriction argument in §2.2: hit probability ≤ 1/B², second moment ≤ 2 − 1/B.

I found no error. I also re-checked these steps and found no errors:

- the identity 128D(w) + D(129βx − w) = 16512β²D(x) + 129D(z) and the bound R ≥ L − 129 − (129L/64)‖w−x‖²/‖x‖² in [KA-CL] Lemma 4;
- the bounds Σz_ij² ≤ R²/2 and the linear sum = R²/2 in [KA-CL] Lemma 5;
- the arithmetic giving t²/300 and 1/(300 ln 2) > 1/256 in [KA-CL] §2;
- the finite inequality 3u + 5p ≤ s(s−1)²/2 in [KA-SAT] §8 (the link-graph weights are 3 per undirected and 4 + 1 per pointed triple; the graph lemma's step removes at most 2(s−1));
- the exponent c_k in [KA-SAT] Theorem 2.

**Profile Lemma (an abstraction of [KA-SAT] §4 and [KA-CL] §7, used throughout).** Let Π be a decision problem with a size parameter. Suppose that for every s there are:

- a finite set 𝒮_s, with polynomial-length members whose membership can be decided in polynomial time;
- a size n(s) depending only on s;
- for every V of size s and every affine H, a polynomial-time-computable instance I_S = I_S^{V,H} of size n(s), for each S ∈ 𝒮_s;
- a polynomial-time profile Prof(S, z) ∈ {0,1} on r-bit labels z;

such that:

- (E) if Y = ∅, then I_S ∉ Π for every S;
- (U) if Y = {y}, then I_S ∈ Π ⇔ Prof(S, H(y)) = 1;
- (Sep) for S ≠ S' a label z with Prof(S,z) ≠ Prof(S',z) can be computed in polynomial time.

Then for every compressor f, unless NP = coNP, there are arbitrarily large s and some (V, H) with Y = ∅ for which the values f(I_S), S ∈ 𝒮_s, are pairwise distinct. Since all these instances are NO instances, some NO instance of size n(s) has |f(I_S)| ≥ ⌊log₂|𝒮_s|⌋.

*Proof.* The certificate is a pair S ≠ S'. The verifier builds I_S and I_S', checks f(I_S) = f(I_S'), and returns the label z from (Sep).

- Soundness: if Y = {y} and z = H(y), then by (U) exactly one of I_S, I_S' is in Π, yet they have the same compressed string. That is impossible.
- Completeness: if collisions existed for all (V, H) with Y = ∅ at all large s, the Missing-Label Lemma would give NP = coNP.
- Fewer than 2^p strings have length below p. ∎

**Two devices used below.**

- *Guarded copy* (polynomial version of the guard in [KA-SAT] §3.2). For an equation e(z) = 0 of degree ≤ 2, the guarded form is e(z) + ζ_e + u·ζ_e = 0, with a private slack variable ζ_e.
  - If u = 1 the equation is e(z) = 0.
  - If u = 0 it is solved by setting ζ_e := e(z).
- *Exactly-one.* Σ_v u_v + 1 = 0 together with u_v·u_{v'} = 0 for v ≠ v'. All constraints are quadratic, and no chain is needed.

---

## Result A. The cubic law for MQ, and n^{d+1} for degree-d systems

**Setting.** An instance is a finite list of polynomials over F_2 in named variables x_1, …, x_n. Each polynomial is a list of monomials of degree ≤ d, with d ≥ 2 fixed. YES means the polynomials have a common zero. Variables are charged as in [KA-SAT]: n is given in unary and unused names are allowed.

Write N_d(n) = Σ_{i≤d} C(n,i) and c_d = d^d / ((d+1)^{d+1}·d!). So c_2 = 2/27 and c_3 = 9/256.

**Theorem A.** Suppose NP ≠ coNP. Let f be any deterministic polynomial-time satisfiability-preserving compressor for degree-d systems. Then for arbitrarily large n there is a family of 2^B unsatisfiable systems on n variables, with B ≥ (c_d − o(1))·n^{d+1}, on which f is injective. In particular some unsatisfiable system has |f| ≥ (c_d − o(1))·n^{d+1}. For MQ this is (2/27 − o(1))·n³.

**Construction.** Given V and H at size s:

1. **Questions.** Let N = N(s) be a polynomial bounding, for every r ≤ s, the number of variables and equations of every "digit question" Q_{f,v}. Q_{f,v} asks: is there an accepting input of V whose field f of H(V(input)) equals v? It is written as one variable per wire and gate equations g + ab, g + a + b or g + a + 1, plus unit equations for acceptance and for the field bits.
2. **Parameters.** Choose:
   - a constant e ≥ 2;
   - D = the least power of two ≥ N³;
   - q = q(s) → ∞ slowly, with q ≤ log s;
   - M = D^e, X = qM, and T = ⌈√(X/d)⌉, t = T².
   
   Then r = O(log s) ≤ s for large s, and 2^r is polynomial in s.
3. **Label fields:**
   - a bank tuple π = (i_1 < … < i_d) ⊆ [q];
   - addresses α_{σ,h} ∈ [D] for slots σ ≤ d and positions h ≤ e;
   - λ_1, λ_2 ∈ [T];
   - one bit β.
   
   Codes outside the value set of a field are invalid.
4. **Selectors.** For every field f and value v there is a selector u_{f,v} with a guarded copy of Q_{f,v}, plus exactly-one per field.
5. **Data cells.** P_{i,a} for bank i ∈ [q] and address a ∈ [D]^e: qM variables. Define on_{σ,i} := Σ_{π: π_σ = i} u_{π-field,π}, a linear form. The selection network uses:
   - prefixes R^σ_{a_1…a_h}, with R^σ_{a_1} := u_{α_{σ,1},a_1} and equations R^σ_{a_1…a_h} + R^σ_{a_1…a_{h−1}}·u_{α_{σ,h},a_h} = 0 for 2 ≤ h ≤ e−1;
   - Z^σ_{i,a'} + on_{σ,i}·R^σ_{a'} = 0 for a' ∈ [D]^{e−1};
   - P_{i,(a',a_e)} + Σ_σ Z^σ_{i,a'}·u_{α_{σ,e},a_e} = 0.
   
   All of these are quadratic.
6. **Equation index.** Variables w_ℓ for ℓ = (ℓ_1, ℓ_2) ∈ [T]², auxiliaries g_{ℓ_1} with g_{ℓ_1} + Σ_{ℓ_2} u_{λ_2,ℓ_2}·w_{(ℓ_1,ℓ_2)} = 0, and the forcing equation Σ_{ℓ_1} u_{λ_1,ℓ_1}·g_{ℓ_1} + u_{β,1} = 0.
7. **Data.** S = φ: [t] × 𝒯 → F_2, where 𝒯 is the set of transversal cell tuples {(i_1,a_1), …, (i_d,a_d)} with i_1 < … < i_d. For each ℓ there is the degree-d equation

   E_ℓ: Σ_{τ∈𝒯} φ(ℓ, τ)·Π_{(i,a)∈τ} P_{i,a} + w_ℓ = 0.

   Everything except the E_ℓ depends only on (V, H). All variable names are reserved in advance, so n depends only on s.

**(E).** If Y = ∅, every Q_{f,v} is unsatisfiable. Exactly-one in the π-field forces some u = 1, whose guarded copy then demands a solution of an unsatisfiable question. So every instance is unsatisfiable.

**(U).** Suppose Y = {y} and z = H(y).

- If some field of z is invalid, the system is unsatisfiable as in (E); set Prof = 0.
- Otherwise, in any solution u_{f,v} = 1 forces Q_{f,v} to be satisfiable, so v = z_f. Exactly-one gives u_{f,z_f} = 1 and all other selectors 0.
- By induction on the selection network, P_{i,c} = [(i,c) ∈ τ_z]. Slots use distinct banks, so at most one σ contributes. A transversal τ has |τ| = d = |τ_z|, so Π_{(i,a)∈τ} P_{i,a} = [τ = τ_z].
- Hence w_{ℓ'} = φ(ℓ', τ_z) for every ℓ'. Also g_{ℓ_1} = w_{(ℓ_1,ℓ_2)}, and the forcing equation reads w_ℓ = β.
- So a solution exists only if φ(ℓ, τ_z) = β.
- Conversely, if φ(ℓ, τ_z) = β, build a solution:
  - set the selectors to z;
  - give each active copy a solution of its question (which exists because y is the output of an accepting input), with any slack;
  - give each inactive copy any values with ζ_e := e(z);
  - define R, Z, P, w and g by their equations.
  
  Every equation then holds.

So Prof(φ, z) = [z valid ∧ φ(ℓ_z, τ_z) = β_z].

**(Sep).** If φ ≠ φ', take (ℓ, τ) with φ(ℓ,τ) ≠ φ'(ℓ,τ) and return the label of (τ, ℓ, β = φ(ℓ,τ)).

**Count.** log₂|𝒮| = t·C(q,d)·M^d = t·(X^d/d!)·(1 − O(d²/q)).

The auxiliary variables number O((C(q,d) + edD + T)·N + d·q·D^{e−1} + d·e·D^{e−1} + T). This is o(X):

- D·N/D^e ≤ N^{−2};
- T·N/X ≤ N/√X ≤ N^{1−3e/2}.

So n = X + t + o(X) = X·(1 + 1/d)·(1 + o(1)). With t = X/d·(1 + o(1)):

B = X^{d+1}/(d·d!)·(1 − o(1)) = (d/(d+1))^{d+1}·n^{d+1}/(d·d!)·(1 − o(1)) = (c_d − o(1))·n^{d+1}.

The Profile Lemma finishes the proof. ∎

**Why it beats C(n,d).**

- In a CNF the data clause is monotone, so a test can only ask "is this k-set forbidden?", which is one bit per constraint.
- A parity equation with a private slack variable w_ℓ is vacuous unless the label pins w_ℓ. Each test then reads one coefficient bit of one of t ≈ n/(d+1) independent equations.
- The selected value w_ℓ is read through g_{ℓ_1} without spending an auxiliary variable per equation. That two-level read-out moves the constant from 1/27 to 2/27.

**Status:** proved, modulo the Missing-Label Lemma of [KA-SAT].

**Credit:** [KA-SAT] Lemma 4, its §3 selector, guard and digit-question architecture, and the §4 profile argument. The setting is our F_2 quadratic-polynomial line (quadratic F_2 polynomials and the forms classification). The new parts are the slack-parity device and the two-level read-out.

---

## Result B. Upper bounds for degree-d systems: randomized n^{d+1}, deterministic n^{2d}

**Theorem B.** Fix d ≥ 1.

**(i) Deterministic, exact.** There is a deterministic polynomial-time code of length ≤ N_d²/4 + O(N_d) whose decoder returns a system with exactly the same solution set. For d = 2 this is n⁴/16·(1 + O(1/n)).

*Proof.*
1. Multilinearise each polynomial (x_i^j → x_i). This preserves functions on F_2^n and degree ≤ d.
2. Let W be the span of the multilinearised polynomials in the N_d-dimensional space of multilinear polynomials of degree ≤ d. Then Z(W) equals the solution set.
3. Send n in unary, k = dim W, the pivot set of the reduced row echelon basis (⌈log₂C(N_d,k)⌉ bits), and its free entries (≤ k(N_d − k) ≤ N_d²/4 bits).
4. The basis is unique, and decoding is Gaussian back-substitution. ∎

**(ii) Randomized, one-sided.** For λ ≥ 0, output ρ = n + λ + 1 independent uniform elements of W, each as an N_d-bit coefficient vector.

- If the system is satisfiable, the output has zeros because Z(W') ⊇ Z(W).
- If it is unsatisfiable, then for each a the functional ev_a is nonzero on W. Each sample vanishes at a with probability exactly 1/2, independently, so Pr[Z(W') ≠ ∅] ≤ 2^n·2^{−ρ} = 2^{−λ−1}.
- The length is (n + λ + 1)·N_d + O(n). With λ = ⌈log² n⌉ this is (1/d! + o(1))·n^{d+1} with error n^{−ω(1)}. The output language is in NP. ∎

**Corollary (MQ).** Up to constants, satisfiability-preserving compression of MQ costs n³:

| Model | Bound |
|---|---|
| Deterministic lower bound (Result A) | (2/27)·n³ |
| One-sided randomized upper bound | n³/2 |
| Best deterministic upper bound | n⁴/16 |

Whether a deterministic compressor reaches O(n³) is equivalent to deterministically finding O(n) elements of W that cut out the same variety. That would follow, for example, from a polynomial-time search for a matrix C of O(n) rows whose kernel avoids the nonzero part of the image of a degree-d map. I could not do this.

**Status:** proved (both parts elementary).

**Credit:** a random-combination argument in the Valiant–Vazirani style (classical). It is framed against [KA-SAT] Theorem 2.

---

## Result C. Bilinear systems: not one bit of the tensor can be saved

**Setting (BCS).** An instance is a pair (A; R):

- A = (A_ℓ)_{ℓ ≤ t} ∈ (F_2^{M×M})^t is a 3-tensor, that is, a bilinear map F_2^M × F_2^M → F_2^t;
- R is a list of polynomial equations of degree ≤ 2 in x ∈ F_2^M, y ∈ F_2^M, w ∈ F_2^t and z ∈ F_2^L, each given as a list of monomials.

YES means R ∪ {x^T A_ℓ y + w_ℓ = 0 : ℓ ≤ t} has a solution.

**Theorem C.** Suppose NP ≠ coNP and 1 ≤ t(M) ≤ M is polynomial-time computable. For every compressor f there are arbitrarily large M and a single control system R_M such that:

- R_M has L = o(M) extra variables and O(M) monomials;
- every instance (A; R_M) is unsatisfiable;
- the map A ↦ f(A; R_M) is injective on all of (F_2^{M×M})^t.

Hence some NO instance has |f| ≥ tM². Writing the tensor out raw costs tM² + O(M log M) bits. So the optimal length is tM² + O(M log M), and no polynomial-time compressor saves even one bit of the tensor part.

*Proof.* Use Result A with d = 2 and q = 2 banks. The bank field is then trivial, bank 1 is x, bank 2 is y, and the data equations are exactly x^T A_ℓ y + w_ℓ = 0 with φ(ℓ,(1,a),(2,b)) = (A_ℓ)_{ab}. Everything else, the control, goes into R_M.

The size bounds hold with e ≥ 3 and D ≥ N³:

- auxiliary variables: O(eDN + D^{e−1} + √t·N) = o(M);
- monomials: exactly-one costs O(eD² + t), guarded copies cost O((eD + √t)·N^{O(1)}), both o(M) for D large; the cell definitions cost 3 per cell, so the total is O(M).

|𝒮| = 2^{tM²} exactly. The Profile Lemma gives injectivity at arbitrarily large M; every instance is NO by (E). ∎

**Remarks.**

1. Without control, solvability of a pure bilinear system x^T A_ℓ y = c_ℓ is invariant under GL_M × GL_M × GL_t, the tensor-isomorphism symmetry. An unbounded encoder could therefore save about 2M² + t² bits. Theorem C shows that once a small control part is present, none of the tM² tensor bits are compressible in polynomial time. The analogue of the "price of names" question of [KA-CL] (can polynomial-time compression reach the TI-orbit saving?) is open.
2. Fourier analysis gives #{(x,y) : A(x,y) = c} = 2^{2M−t}·Σ_χ (−1)^{χ·c}·2^{−rank(χ·A)}. So a pure bilinear system is surjective, and every target is solvable, whenever Σ_{χ≠0} 2^{−rank(χ·A)} < 1. In particular this holds when every nonzero slice combination has rank > t. Hard NO instances must therefore contain low-rank combinations. This is the bilinear counterpart of "graphs containing K_{k+1} are trivially non-k-colourable". Exploiting it would require a MinRank-type search.

**Status:** proved.

**Credit:** [KA-SAT] Lemma 4 and §§3–4, crossed with our bilinear-map, analytic-rank and tensor-isomorphism setting.

---

## Result D. Varieties, and a ceiling for every profile argument

Let V_d(n) be the set of common zero sets Z(W) of degree-≤d systems on F_2^n.

**Theorem D1.** max_r (n − r)·N_d(r) ≤ log₂|V_d(n)| ≤ (n + 1)·N_d(n). Asymptotically: (c_d − o(1))·n^{d+1} ≤ log₂|V_d(n)| ≤ (1/d! + o(1))·n^{d+1}.

*Proof.*
- Lower bound: the graph {(x, y) : y = g(x)} of any degree-d map g : F_2^r → F_2^{n−r} is the variety of {y_i + g_i(x)}. Distinct maps give distinct graphs, and there are 2^{(n−r)N_d(r)} maps. Maximise at r = dn/(d+1).
- Upper bound: by the argument of B(ii) with ρ = n + 1, some n + 1 elements of W cut out Z(W), because the failure probability is ≤ 1/2 < 1. So each variety is named by n + 1 polynomials. ∎

The constant c_d of Result A is therefore exactly the graph-of-maps constant. The compression lower bound equals, to first order, the number of bits needed to describe the graph of a degree-d map.

**Theorem D2 (ceiling).** Call a profile construction *separable* if I_S^{V,H} = A^{V,H} ∪ W_S, where W_S is a degree-d system on the same n variables and does not depend on (V, H). Results A and C are separable, and so is [KA-SAT] §3.

For a separable construction, Z(I_S) = Z(A) ∩ Z(W_S), so Prof(S, ·) depends only on Z(W_S). By (Sep), S ↦ Z(W_S) is injective. So the Profile Lemma yields at most log₂|V_d(n)| ≤ (n + 1)·N_d bits.

Consequently no separable profile argument can show that deterministic compression of degree-d systems needs ω(n^{d+1}) bits. The n^{d+1}-versus-n^{2d} question in Result B is beyond this method. For k-CNF the corresponding ceiling is log₂ of the number of k-SAT functions, C(n,k) + n + o(1) (Balogh–Dong–Lidický–Mani–Zhao), and [KA-SAT] attains it. For degree-d systems the method attains at least the fraction d^d/(d+1)^{d+1} of the ceiling: 4/27 for d = 2.

**Finite check.** An exhaustive C++ program counts |V_d(n)| exhaustively by closing the zero sets of single polynomials under intersection.

| n | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| d = 1 | 4 | 12 | 52 | 308 | 2452 |
| d = 2 | 4 | 16 | 248 | 43192 | (not finished in 300 s) |

For d = 1 these are the affine flats plus the empty set, which is a sanity check. For d = 2, n = 4: log₂ = 15.4, between the graph bound 8 and the ceiling 55.

**Status:** D1 and D2 proved.

**Credit:** the ceiling argument is the [KA-SAT] / [KA-CL] profile method applied to itself; the counting is classical.

---

## Result E. k-colouring: the leading constant is 1 − Θ(1/k)

Instances are graphs on v vertices; YES means k-colourable, with k fixed.

**Theorem E1 (unconditional upper bound).** For each k ≥ 2 there is a deterministic polynomial-time compressor of length ≤ (1 − 1/k + o(1))·C(v,2). Its decoder returns NO or the input graph.

*Proof.*
1. If G contains K_{k+1} (checked in O(v^{k+1}) time), output NO.
2. Otherwise G is an independent set in the hypergraph H_v. Its vertex set is E(K_v), with M = C(v,2) vertices. Its edges are the edge sets of the (k+1)-cliques of K_v, each of size r = C(k+1, 2).
   - Every vertex has degree D = C(v−2, k−1).
   - Two distinct vertices lie together in at most C(v−3, k−2) = D(k−1)/(v−2) edges.
3. Apply the algorithmic container lemma. This is [KA-SAT] Lemma 5 (the "replay" lemma) with its n := ⌊(v−2)/(k−1)⌋ and R = r; equivalently Balogh–Morris–Samotij or Saxton–Thomason containers.
   - A record of O(M/b²) edges of G, with b = n^{Ω(1)}, determines in polynomial time a graph C ⊇ G with fewer than MD/b = o(v^{k+1}) copies of K_{k+1}.
   - By Erdős–Simonovits supersaturation, e(C) ≥ (1 − 1/k + ε)·C(v,2) would force δ(ε)·v^{k+1} copies. So e(C) ≤ (1 − 1/k + o(1))·C(v,2). The compressor never needs to know ε.
4. Output the header, the record (o(v²) bits), and the indicator of G inside E(C) (e(C) bits). The decoder replays the record to get C. ∎

**Theorem E2 (lower bound, every k ≥ 3).** Unless NP = coNP, every compressor for k-colourability outputs ≥ (1/32 − o(1))·C(v,2) bits on some non-k-colourable graph, for arbitrarily large v.

**Theorem E3 (lower bound, k ≥ 6).** Unless NP = coNP, the bound is ≥ (1 − 1/(k−4) − o(1))·C(v,2).

So for large k the leading constant is 1 − Θ(1/k): between 1 − 1/(k−4) and 1 − 1/k.

**Common core.** Let Φ be a 3-CNF built exactly as in [KA-SAT] §3.2:

- selectors with falling chains (at least one) and doubled-literal guards on private copies of the digit questions (only the true digit), one group per label field;
- Tseitin AND/OR prefix trees defining indicator variables λ.

In the singleton mode, for valid z, Φ is satisfiable, and every satisfying assignment gives each λ its intended value. In the empty mode Φ is unsatisfiable.

Let Γ(Φ) be the standard 3-SAT → 3-colouring graph of Garey–Johnson–Stockmeyer:

- a palette triangle T, F, B;
- literal vertices u⁺, u⁻ adjacent to each other and to B;
- a 6-vertex OR gadget per clause.

Γ(Φ) is 3-colourable iff Φ is satisfiable, and in any colouring u := [colour(u⁺) = T] satisfies Φ. For k colours, use a palette k-clique with vertex π_c of colour c, and join every vertex of Γ(Φ) to π_c for c ∉ {T, F, B}. Joining a vertex to all π_c with c ∉ L is written "list L".

The fields are digits in [D]; rows and columns of each data region are indexed by [D]^e, so each region has M = D^{2e} cells. Φ and the blockers have o(M) vertices once D ≥ N^{O(1)}.

**E2 construction (three colours, two sides).**

- Sides 𝓛 and 𝓡 have M cells each. The label is (r_a, c_a, r_b, c_b), and the indicators are λ_row^𝓛(r), λ_col^𝓛(c), λ_row^𝓡(r), λ_col^𝓡(c).
- Cell x ∈ 𝓛 has list {B, F}. Cell y ∈ 𝓡 has list {B, T}.
- Each cell gets an OR gadget: vertices a', b', o, with a' adjacent to input α, b' adjacent to input β, a' ~ b', and o adjacent to a', b' and the cell.
  - For 𝓛 the inputs are the negated literal vertices of its row and column indicators.
  - For 𝓡 they are the positive literal vertices.
- Data edges S ⊆ 𝓛 × 𝓡.

*Gadget fact* (enumerate the 3 colours): o is forced to colour c when α = β = c, and otherwise o can take any colour. So:

- a selected 𝓛-cell has o = F and is forced to B;
- an unselected 𝓛-cell can have o = T and take F;
- a selected 𝓡-cell has o = T and is forced to B;
- an unselected 𝓡-cell can have o = F and take T.

Data edges join F-cells to T-cells, except for the two forced B's. So G_S is 3-colourable ⇔ Φ is satisfiable and the selected pair is not in S. In the empty mode Φ is unsatisfiable, so G_S is not colourable.

Profile = S, so |𝒮| = 2^{M²} with v = 8M + o(M), which gives (1/64)·v² = (1/32)·C(v,2). For k > 3, adjoin k − 3 universal vertices; this preserves colourability exactly. ∎

**E3 construction (k = P + 4 colours, P = k − 4 parts).**

- *Colours:* T is neutral and never appears in a data list; Z means "selected"; E_1, E_2 are escapes; c_1, …, c_P are part colours, which may include F and B. The colours T, Z, E_1, E_2, c_p are distinct.
- *Label:* parts p < q, with slot 1 selecting (p, r_a, c_a) and slot 2 selecting (q, r_b, c_b).
- *Cells:* x ∈ V_p has list {Z, c_p, E_1, E_2}.
- *Blockers.* Each blocker has list {colour, T}, is adjacent to the literal vertex λ⁺ of its indicator, and is adjacent to every cell of its row or column in V_p.

  | Slot | Rows of V_p (selected row) | Columns of V_p (selected column) |
  |---|---|---|
  | 1 | one blocker for c_p, one for E_2 | blocks E_1 |
  | 2 | one blocker for c_p, one for E_1 | blocks E_2 |

  If λ is true, then λ⁺ = T and the blocker is forced to its colour. If λ is false, the blocker can take T.
- *Data edges* run between different parts.

In the singleton mode:

- the selected cell x_a has c_p, E_2 and E_1 blocked, so it is forced to Z, and likewise x_b;
- the other cells of the selected row of slot 1 take E_1; those of slot 2 take E_2;
- every other cell takes c_p.

E_1-cells lie in V_p and E_2-cells in V_q, and part colours are distinct, so the only possible conflict is the edge x_a x_b.

Profile = S, so |𝒮| = 2^{C(P,2)M²} with v = PM(1 + o(1)), giving (1 − 1/P)·v²/2. ∎

**Finite check.** An exhaustive C++ program builds the data part with literal vertices pinned to T or F, as the core forces them. It tests, exhaustively over all selections and for random data graphs, that the graph is colourable iff the selected pair is not an edge:

- E2 scheme: 1,000 tests;
- E3 scheme: 1,080 tests, at P = 2, 3 and k = 6, 7.

There were 0 mismatches.

**Status:** E1 proved (citing the container lemma). E2 and E3 proved, modulo the Missing-Label Lemma and the classical Garey–Johnson–Stockmeyer gadget. The constants for 3 ≤ k ≤ 5 (1/32 against 1 − 1/k) are far apart.

**Credit:**
- [KA-SAT] §3.2 core and Lemma 5 containers; [KA-CL] for the idea of comparing against names and Turán-type structure.
- Classical: Garey–Johnson–Stockmeyer, Erdős–Simonovits, Balogh–Morris–Samotij, Saxton–Thomason.
- Kernelization lower bounds of order v^{2−ε} for colouring under coNP ⊄ NP/poly exist in the literature (Jansen–Pieterse); E2 and E3 are the uniform, constant-factor deterministic version.

---

## Result F. What ETH-false changes: time-bounded compressors

**Theorem F.** Let Π be k-CNF (k ≥ 3), degree-d systems (d ≥ 2), or k-colouring (k ≥ 3). There is a constant c = c(Π) such that the following holds.

Suppose a deterministic compressor runs in time T(n) ≥ n. Suppose it outputs ≤ (1 − ε)·L_Π(n) bits on all large NO instances, where L_Π is the lower bound of [KA-SAT] Theorem 1 (or of Results A, E2). Then circuit-UNSAT on size-s circuits has nondeterministic proofs checkable in time poly(s)·T(s^c).

*Proof.* In the Missing-Label Lemma the verifier is polynomial in s apart from the compressor calls. The proof of [KA-SAT] §2 uses one polynomial bound on the number and size of requests. Each request builds instances with n ≤ s^c variables and calls f twice. ∎

**Consequences.**

- Polynomial time: nothing changes. All lower bounds in [KA-SAT], [KA-CL] and here assume only NP ≠ coNP, which ETH-false does not touch.
- Upper end: by the cited ETH-false algorithm, #k-SAT runs in 2^{O_k(n log log n/√log n)}. A compressor with that running time outputs one bit for k-CNF. Via the CNF encoding with kv variables, the same holds for k-colouring. So the trivialisation threshold drops from 2^{Θ(n)} to 2^{n/(log n)^{1/2−o(1)}}.
- Lower end: for T(n) = 2^{n^γ} with γ < 1/c, saving a constant fraction would put coNP in nondeterministic time 2^{n^{cγ}}·poly. The lower bounds therefore persist under the hypothesis "coNP ⊄ NTIME(2^{n^δ}) for some δ < 1". ETH-false leaves that hypothesis open, since that algorithm is 2^{n/√log n}, far above 2^{n^δ}.
- For MQ no 2^{o(n)} algorithm follows from ETH-false, because the reduction to k-SAT introduces aux variables. Whether time-2^{o(n)} compressors exist for MQ is open.

**Status:** proved (a routine extension; it bounds the window 2^{n^{1/c}} ≤ T ≤ 2^{Õ(n/√log n)} where the answer is unknown).

**Credit:** [KA-SAT] Lemma 4; the cited result that ETH and SETH are false (OpenAI, 2026-10-25).

---

## Errors found in the source papers

None. The specific steps checked are listed in §0. One clarification: [KA-SAT] states its collision theorem under the uniform hypothesis NP ≠ coNP, not NP ⊄ coNP/poly, and the uniform form is what the Missing-Label Lemma delivers.

## Ranking

1. **A — cubic law for MQ.** Degree-d systems need ≥ c_d·n^{d+1} bits, with c_2 = 2/27. This is the first problem in the framework where sat-preserving compression costs asymptotically more than one bit per possible constraint.
2. **C — bilinear systems.** Not one bit of the tensor can be saved in polynomial time; the leading term is exact (tM²).
3. **E — k-colouring.** The leading constant lies in [1 − 1/(k−4), 1 − 1/k]. It is Θ(v²) with constant ≥ 1/32 for every k ≥ 3, and the upper bound is unconditional via containers.
4. **D — variety count and ceiling.** c_d equals the graph-of-maps constant, and no separable profile argument can exceed (n+1)·N_d.
5. **B — upper bounds.** One-sided randomized (1/d! + o(1))·n^{d+1}; deterministic exact N_d²/4.
6. **F — time-bounded compressors and the ETH-false window.**

## Open questions

1. Is there a deterministic O(n³)-bit sat-preserving compressor for MQ? Equivalently, a deterministic way to find O(n) elements of W cutting out Z(W). By D2, a lower bound beyond n³ needs non-separable families.
2. Exact constant in Result A: is it the variety constant lim n^{−3}·log₂|V_2(n)|? The varieties of graphs of depth-g quadratic circuits suggest |V_2(n)| ≥ 2^{(1/6 − o(1))n³}, but that needs a genericity lemma I did not prove. The upper bound is 1/2.
3. 3-colouring: close [1/32, 2/3]. Dense instances are polynomial (domination plus 2-SAT), which suggests the true constant is below 2/3.
4. A randomized lower bound for MQ in the public-coin style of [KA-CL] §8, under NP ⊄ coAM. Together with B(ii) it would give a tight n³ order in the randomized model.
5. Can a polynomial-time compressor for pure bilinear systems capture the GL³ orbit saving of about 2M² + t² bits (the tensor-isomorphism analogue of log v! in [KA-CL])?

