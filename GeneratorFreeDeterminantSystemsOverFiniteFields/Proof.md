# Generator-free determinant systems over finite fields: proofs

Conventions. A finite field is *explicitly presented* when it is given as F_p[x]/(f) or as a tower of such, or by structure constants over a presented subfield. N denotes the input bit length. FACT_p denotes univariate polynomial factorization over the prime field F_p of the input; by Berlekamp's large-field reduction (Berlekamp 1970), factorization over any explicitly presented F_{p^k} reduces in deterministic polynomial time to root finding over F_p for polynomials that split into linear factors, so FACT_p also covers factorization over every presented extension of F_p.

Inputs used and their status:

- **Lenstra (1991)**, *Finding isomorphisms between finite fields*: given two explicitly presented finite fields of the same order, an isomorphism can be found in deterministic polynomial time. Unconditional.
- **Kannan–Bachem (1979)**: Smith normal form with unimodular multipliers of an integer matrix in polynomial time. Unconditional.
- **Berlekamp (1970)**: deterministic factoring over F_{p^k} in time polynomial in degree, k and p. Unconditional.
- **Evdokimov (1994)**: deterministic factoring of degree-r polynomials over F_q in time (r^{log r} log q)^{O(1)} under GRH. Its analytic input is supplied by the announced statement `ExtendedRiemannHypothesis.Statement` (L. Alpöge and coauthor, announced December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public). That Lean statement asserts: for every number field F there is an entire Z with Z(s) = (s − 1)ζ_F(s) for Re s > 1 and every zero of Z with Re s > 0 lies on Re s = 1/2. Riemann hypothesis for all Dedekind zeta functions implies GRH for all finite-order Hecke L-functions, since each such ζ_F factors through Hecke L-functions of the abelian subextensions without cancellation of zeros in Re s > 0; this transfer was written out earlier in the package ArtinAndHeckeGRHFromAnnouncedERH. Results that use it are labelled CONDITIONAL on that statement.
- **Bach (1990)**, explicit bounds under GRH: every nontrivial Dirichlet character modulo a prime p takes a value ≠ 1 at some positive integer at most 2 log² p. **Adleman–Manders–Miller (1977)**: given an ℓ-th power nonresidue of F_q, ℓ-th roots in F_q take deterministic time polynomial in ℓ and log q. **Buchmann–Shoup (1996)**: under ERH, ℓ-th power nonresidues in F_{p^m} are constructible in deterministic time (m log p)^{O(m)}.

---

## 1. Multiplicative systems over several finite fields: deterministic decision

**Setting (from the earlier conditional lemma).** Fix an explicitly presented F_q. Variables x_j range over E_j^×, where each E_j is an explicitly presented extension of F_q of degree e_j ≤ D. Each equation lives in some F_i^×, with F_i an explicitly presented extension of degree ≤ D, and has the form

  ∏_j φ_{ij}(x_j) = b_i,

where each φ_{ij} is a composite of explicitly supplied F_q-embeddings, field norms and integer powers (exponents in binary). All data are dense.

**Theorem 1 (PROVED, unconditional).** Solvability of such a system is decidable in deterministic time polynomial in N, D and log q. No complexity hypothesis is used.

*Proof.* Every map in the system is a group homomorphism between cyclic groups. For a cyclic group G and a prime ℓ, write G_ℓ for its ℓ-Sylow subgroup and G_{(M)} for the subgroup of elements of order dividing M. Projections onto a CRT component commute with every homomorphism, so the system is solvable if and only if each projected system is solvable. We cover all primes dividing any q^e − 1 (e ≤ D) by the following pairwise coprime parts, exactly as in the earlier lemma:

- for each prime ℓ ≤ D, the ℓ-part;
- for each d ≤ D, the part M_d of Φ_d(q) coprime to all primes ≤ D. Every prime ℓ > D dividing some q^e − 1 with e ≤ D lies in exactly one M_d, namely d = ord_ℓ(q), and for every e ≤ D with d | e one has v_ℓ(q^e − 1) = v_ℓ(q^d − 1).

All moduli are computed by integer arithmetic: trial division by primes ≤ D, and q^e − 1 = ∏_{d | e} Φ_d(q). No factorization of q − 1 or q^e − 1 is needed. CRT projection of a field element onto a part is exponentiation by an explicit integer.

*Step 1: each part lives in one subfield.* Let ℓ be prime with ℓ ∤ q, r = ord_ℓ(q), and let e be a multiple of r. Put f = r·ℓ^{v_ℓ(e)}, a divisor of e with ℓ ∤ e/f. Since q^f ≡ 1 mod ℓ,

  (q^e − 1)/(q^f − 1) = Σ_{0 ≤ i < e/f} q^{f i} ≡ e/f ≢ 0 (mod ℓ).

Hence v_ℓ(q^e − 1) = v_ℓ(q^f − 1): the ℓ-part of F_{q^e}^× equals the ℓ-part of its unique subfield of degree f. This holds also for ℓ = 2. (If r ∤ e, the ℓ-part of F_{q^e}^× is trivial.) For the M_d part the same statement holds with f = d, by the valuation identity recalled above.

So for each part (ℓ or M_d), all relevant subgroups of all the fields E_j, F_i lie in subfields of degrees f in the chain r·ℓ^s (respectively the single degree d). Let f* be the largest such degree occurring and choose one occurring subfield R of degree f* as reference (it is the kernel of x ↦ x^{q^{f*}} − x in its ambient field, computed by linear algebra over F_q). Every other occurring subfield of degree f | f* is F_q-isomorphic to the degree-f subfield of R; compute an isomorphism by Lenstra's deterministic algorithm. This replaces the step of the earlier lemma that factored a minimal polynomial in another subfield, which was the only use of factoring there for the M_d parts.

*Step 2: all maps become power maps on one cyclic group.* Let Γ be the relevant part of R^× (its ℓ-Sylow, or its subgroup of order M_d). It is cyclic of known order: |Γ| = ℓ^A with A = v_ℓ(q^{f*} − 1), or |Γ| = M_d. In the reference coordinates:

- a norm N_{F/F'} between finite fields is the power map x ↦ x^{(|F|−1)/(|F'|−1)} followed by the given inclusion of F';
- an F_q-embedding between occurring subfields, transported to R, is an F_q-automorphism of a subfield of R, i.e. x ↦ x^{q^t} for some t < f*. Determine t by evaluating on a field generator, found by testing the elements of a basis (Lenstra 1991, Lemma 6.2: some basis element generates), at most f* ≤ D tests;
- integer powers are power maps.

The part of E_j^× is the subgroup Γ^{|Γ|/n_j} with n_j = gcd(|Γ|, q^{e_j} − 1), so substituting x_j = y_j^{|Γ|/n_j} with y_j ∈ Γ free parametrizes it surjectively. Every equation becomes a monomial equation

  ∏_j y_j^{w_{ij}} = c_i  in Γ,

with integers w_{ij} of polynomial bit size (reduce them modulo |Γ|) and explicit c_i ∈ Γ (the transported projection of b_i).

*Step 3: decision in a cyclic group of known order without a generator.* Let W = (w_{ij}) and compute U W V = S = diag(s_1, …, s_k, 0, …) with U, V unimodular (Kannan–Bachem). Substituting y = z^{V^{-1}} and replacing the right-hand sides by c' = c^U (monomial operations, all computable) gives the equivalent system z_i^{s_i} = c'_i for i ≤ k and 1 = c'_i for the remaining rows. In a cyclic group of order M, z^s = c has a solution if and only if c^{M / gcd(s, M)} = 1. Indeed the image of z ↦ z^s is the unique subgroup of order M / gcd(s, M). Each test is one exponentiation. All parts are decided, and the system is solvable exactly when all parts are. ∎

*Remark (what remains randomized for search).* Producing an actual solution requires taking s_i-th roots in Γ, i.e. ℓ-th roots in finite fields. Decision does not.

*Remark (single field).* For one field F_q and a monomial system with explicit integer exponents (determinant cosets generated by norm-type parametric families), Step 3 alone decides membership deterministically for every q.

---

## 2. Consequences for the classes that were conditional on P = BPP

The earlier note on constructive special-linear pencils proved two theorems under P = BPP: (A) constructive prescribed-determinant transport for all a × b × 2 tensors over explicitly presented finite fields; (B) oracle-free prescribed-determinant decision on the intrinsic invertible-line, nondegenerate-pairing, squarefree-trace class. Inspection of those proofs shows randomness enters only through (i) univariate factorization over finite fields (primary decomposition, splitting étale algebras, root selection, and binomial roots for norm lifting) and (ii) the multiplicative-system lemma.

**Theorem 2 (PROVED, unconditional).** Decision in class (B) is in deterministic polynomial time with a FACT_p oracle. Construction in class (A) is in deterministic polynomial time with a FACT_p oracle.

*Proof.* Item (ii) is now Theorem 1. For (B), all remaining steps are linear algebra over F_q (characteristic polynomials of the trace-dual operators J_X, a similarity transform P_0, the spaces C and H, dimension tests, the unit test for b_*), together with splitting the reduced commutative algebras E, C, B into fields. Splitting an explicitly given commutative semisimple F_q-algebra reduces to factoring the minimal polynomial of elements of a basis, iterated at most dim times. For (A), the strict Kronecker data, constructive module isomorphism and the determinant columns are deterministic. Primary decomposition is factoring, and norm lifting uses binomial roots, which are factoring. ∎

**Corollary 3.**
1. (PROVED, unconditional.) If the characteristic p is bounded by a polynomial in N (in particular for every fixed characteristic, with q = p^k growing), class (B) decision and class (A) construction run in deterministic polynomial time. *Reason:* Berlekamp's algorithm is deterministic and polynomial in p.
2. (CONDITIONAL on `ExtendedRiemannHypothesis.Statement`.) For all finite fields, they run in deterministic time N^{O(log N)}. *Reason:* Evdokimov's algorithm, whose GRH input is covered by the announced statement.
3. (PROVED, unconditional.) The multiplicative-system decision used inside every determinant-coset computation of these notes needs neither randomness nor GRH.

**Theorem 4 (geometric rank frames over growing fields; PROVED, unconditional, relative to the earlier fixed-field proof).** The geometric-rank-frame reduction from special-linear to ordinary tensor isomorphism was proved over a fixed finite field when the algebra 𝓛_A fixing the rank lines pointwise satisfies q^{dim 𝓛_A} ≤ N^C. The same deterministic TI-oracle reduction holds over growing explicitly presented F_q under the same inequality, in deterministic polynomial time with a FACT_p oracle. Hence it holds in deterministic polynomial time for p ≤ poly(N), and in deterministic time N^{O(log N)} for all q, CONDITIONAL on `ExtendedRiemannHypothesis.Statement`.

*Proof.* The fixed-field proof used the fixed size of F_q in four places. Each one is replaced as follows.
(a) It needed an auxiliary extension F_0 with |F_0| larger than a polynomial threshold. If q already exceeds the threshold, take F_0 = F_q. Otherwise q ≤ poly(N), and the required irreducible polynomial of polynomial degree is found by enumeration.
(b) It factored polynomials and formed composita of two residue fields. Factoring is the oracle. A compositum is split off from F_1 ⊗ F_2 by factoring, and embeddings are placed by Lenstra's algorithm, as before.
(c) Membership of the target determinant in the determinant coset was trivial because (F_q^×)^3 had constant size. Here the coset is the union, over the polynomially many elements g of the enumerated pointwise-fixing group (at most q^{dim 𝓛_A} ≤ N^C of them), of det(g) times the image of the parametric norm-type families (c^{α_C}, c^{β_C}, …), c ∈ F_q^×, together with the scalar-label family. Each membership test is a monomial system over F_q^× with explicit exponents, decided by the single-field remark after Theorem 1. No element order in F_q^× is ever computed. This matters: membership in a subgroup generated by arbitrary explicit elements of F_q^× is not known to be decidable without factoring q − 1.
(d) Structure of the stabilizer algebra (radical, centre splitting) uses Rónyai-type algorithms, which are deterministic given FACT_p. ∎

---

## 3. What the announced ERH statement buys for roots, exactly

Norm lifting and binomial roots need ℓ-th power nonresidues. The following reduction is elementary.

**Lemma 5 (norm character identity; PROVED).** Let ℓ be prime, F_{Q'} ⊆ F_Q with ℓ | Q' − 1. Then x ∈ F_Q^× is an ℓ-th power if and only if N_{F_Q/F_{Q'}}(x) is an ℓ-th power in F_{Q'}.

*Proof.* N(x) = x^{(Q−1)/(Q'−1)}, so N(x)^{(Q'−1)/ℓ} = x^{(Q−1)/ℓ}. ∎

**Proposition 6 (PROVED).** Let q = p^n and ℓ | q − 1 a prime with ℓ ≤ D. Put m = ord_ℓ(p), so m | n and m ≤ ℓ − 1. Given an ℓ-th power nonresidue c of F_{p^m}, an ℓ-th power nonresidue of F_q can be computed in deterministic time polynomial in N and ℓ.

*Proof.* Write n/m = ℓ^k n' with ℓ ∤ n'. Odd ℓ: put x_0 = c. While i < k, the binomial X^ℓ − x_i is irreducible over F_{p^{mℓ^i}} by Kummer theory, because ζ_ℓ lies in F_{p^m} and x_i is a nonresidue. Put x_{i+1} = class of X in the field F_{p^{mℓ^{i+1}}} = F_{p^{mℓ^i}}[X]/(X^ℓ − x_i). Since ℓ is odd, N(x_{i+1}) = x_i, so x_{i+1} is again a nonresidue by Lemma 5. After k steps, embed F_{p^{mℓ^k}} into F_q by Lenstra's algorithm applied to the degree-mℓ^k subfield of F_q. Then N_{F_q/F_{p^m}}(x_k) = c^{n'}, which is a nonresidue because ℓ ∤ n'. By Lemma 5, x_k is a nonresidue of F_q. For ℓ = 2 (m = 1), z ∈ F_q^× is a nonsquare iff N_{F_q/F_p}(z) is a nonsquare in F_p (Lemma 5 with Q' = p). If n is odd, z = c works. If n = 2^k n' with k ≥ 1, use the tower x_{i+1}² = x_i. A square root of x_i has relative norm −x_i, and N_{F_{p^{2^i}}/F_p}(−1) = 1 for i ≥ 1. Hence N_{→F_p}(x_i) = N_{→F_p}(x_1) for all i ≥ 1, so it suffices that x_1 ∈ F_{p^2} is a nonsquare. Each step is irreducible because its radicand is a nonsquare. If p ≡ 1 mod 4, take x_1² = c: then N(x_1) = −c is a nonsquare. If p ≡ 3 mod 4, a nonsquare of F_{p^2} = F_p(i) must be supplied separately; see Corollary 7. ∎

**Corollary 7 (CONDITIONAL on `ExtendedRiemannHypothesis.Statement`).**
1. If ℓ | p − 1 (that is, m = 1), ℓ-th roots in every explicitly presented F_{p^n} are computable in deterministic time poly(N, ℓ). In particular, over every prime field F_p (q = p), the norm-lifting lemma and all binomial roots of polynomial degree in the constructive pencil theorem are deterministic polynomial. *Reason:* Bach's bound gives a nonresidue c ≤ 2 log² p in F_p. Proposition 6 lifts it, and Adleman–Manders–Miller extracts roots. Only Dirichlet L-functions enter, so this item is covered by the announced statement through the abelian-field case. One exception is ℓ = 2 with p ≡ 3 mod 4 and n even. There, a nonsquare a + bi of F_{p^2} is found among |a|, |b| = O(log p) as follows. The map a + bi ↦ (a² + b² / p) is a quadratic Hecke character of Q(i) of conductor (p), trivial on units. Its L-function is ζ_M/ζ_{Q(i)} for a quadratic extension M of Q(i), and it is entire, so its zeros in Re s > 0 are zeros of ζ_M. Bach's bound for Hecke characters then gives a prime ideal of norm O(log² p) with value −1. Since Z[i] is a principal ideal domain, its generator is a small element a + bi, found by enumeration.
2. In general the cost is (m log p)^{O(m)} with m = ord_ℓ(p) (Buchmann–Shoup in F_{p^m}, then Proposition 6). This is polynomial when m = O(1).

**Where it stops (no claim).** For ℓ ∤ p − 1 with m = ord_ℓ(p) unbounded, the natural route works in K = Q(ζ_ℓ) with the prime 𝔓 | p of residue field F_{p^m}. It needs a small element β with (β/𝔓)_ℓ ≠ 1. GRH for Hecke characters of conductor 𝔓 gives small prime *ideals* with a prescribed character value. To get an *element* one needs a small principal prime in a prescribed class of the ray class group, and the effective Chebotarev cost then grows with the class number of Q(ζ_ℓ), which is exponential in ℓ. If the residue character is nontrivial on global units, a unit witnesses nonresiduosity, but only the cyclotomic units are explicit, and their index h^+ may be divisible by ℓ. We do not know a deterministic poly(ℓ, log p) algorithm in this case even under ERH. General polynomial factorization is likewise only quasi-polynomial (Evdokimov) under ERH.

---

## 4. Self-check

- Theorem 1, Step 1, needs the full ℓ-part of every occurring field inside one chain of subfields. True: degrees r·ℓ^s are totally ordered by divisibility. The chosen reference R has the maximal degree, so every other occurring subfield of degree f | f* is isomorphic to the degree-f subfield of R.
- Theorem 1, Step 2: the norm as a power map is valid on all of F^×, hence on parts. Embeddings transported into R preserve the subfield of each degree, so they are Frobenius powers.
- Step 3: the substitution parametrizing subgroups is surjective because Γ is cyclic.
- Theorem 4 inherits every other step of the fixed-field proof unchanged. **Weakest step:** the claim that items (a) to (d) are the only places where the fixed size of F_q was used. This rests on reading the earlier written proof, not on a fresh line-by-line derivation.
- Corollary 3.2 rests on Evdokimov's theorem being an instance of finite-order Hecke GRH. Earlier dependency bookkeeping classifies it as Dirichlet-only after reduction to the prime field. Either way, the announced statement covers it.

---

## 5. Update: line-by-line re-derivation of Theorem 4, one missed step, and its repair

The earlier fixed-field proof of geometric rank frames was re-read line by line, with q allowed to grow. Each use of the field size is listed below.

| Place in the fixed-field proof | Uses fixed q? | Growing-q status |
|---|---|---|
| Point marks; residue-field isomorphisms and their d Frobenius translates | no | Lenstra's isomorphism algorithm is deterministic polynomial for all q |
| Greedy determining tuple; marked target matching; recovery of f_0 | no | linear algebra over F |
| Ordered map comparison (module isomorphism) | no | deterministic polynomial over finite fields (Brooksbank–Luks); in any case covered by (d) below |
| Stabilizer chain: test every permissible image of the next point | no | polynomially many points |
| Radical of the endomorphism algebra D | no | deterministic polynomial (Rónyai) |
| Splitting the centre of D/J by joint eigenspaces, testing all q eigenvalues | **yes** | item (d): FACT_p |
| Determinant image of the ordered kernel, (1, c^{α_C}, c^{β_C}) | no | norms surjective for every q |
| **Final step: "this group has constant size for fixed F, so subgroup generation and membership take polynomial time"** | **yes** | **missed by items (a)–(d); repaired below** |
| Auxiliary field F_0 with \|F_0\| above a threshold | yes | item (a) |
| Moment-curve search over F_0 | yes (implicitly) | if F_0 = F_q is large, search only a fixed polynomial-size subset of F_0 (any set of more than the threshold many distinct t); the zero-counting argument only needs that many points |
| Factoring over intermediate fields "with p fixed"; composita "since the characteristic is fixed" | yes | item (b): FACT_p (Shoup's reduction of irreducible-polynomial construction to factoring, or splitting F_1 ⊗ F_2) |
| Frobenius subfield tests, least field of definition | no | x ↦ x^q by repeated squaring |
| Section 5 enumeration of f_* 𝓛_A | no | q^{dim 𝓛_A} ≤ N^C by hypothesis |

**The gap.** Item (c) above replaced membership only for the *kernel* part: the enumerated pointwise-fixing group, the scalar-label family and the ordered-stabilizer families. The full determinant image of Aut(A) is

  Δ = ⟨det t : t a recovered stabilizer-chain representative⟩ · Δ_ker.

The chain representatives have explicit but arbitrary determinant triples in (F^×)^3. Deciding membership in a subgroup generated by arbitrary explicit elements of (F^×)^3 is not known to be possible without discrete logarithms. Two generators of the form (g, h) and (g^b, g^c) with h = g^a already encode a decisional Diffie–Hellman instance. The written proof of Theorem 4 therefore did not cover this step.

**Repair (PROVED, unconditional).** Let P_A be the projective label group, P_0 ⊴ P_A its subgroup fixing every geometric rank line (trivial under the frame hypothesis), and Π = P_A/P_0, acting faithfully on the L geometric rank points. Let M ⊆ (F^×)^3 be the subgroup generated by the monomial families: scalar labels and (1, c^{α_C}, c^{β_C}).

1. *Orders are smooth and known.* The kernel of Aut(A) → P_A consists of scalar labels and the ordered stabilizer, so its determinant image is exactly M. Hence det induces a homomorphism P_A → (F^×)^3/M, and every det t has order modulo M dividing E = |P_A| = |Π|·|P_0|. The stabilizer chain gives |Π| as the product of the orbit lengths found at its levels, each ≤ L. Also |P_0| ≤ q^{dim 𝓛_A} ≤ N^C is counted by enumeration. Trial division by primes ≤ max(L, N^C) gives the complete factorization of E.
2. *Coordinates.* Compute the Smith form of the 3 × k integer exponent matrix of M: U·Exp·W = diag(s_1, s_2, s_3), with s_i ≥ 0. The unimodular U acts on (F^×)^3 as an invertible monomial change of coordinates, computable without generators. In the new coordinates M = ∏ (F^×)^{s_i}. For s_i > 0, F^×/(F^×)^{s_i} ≅ μ_{g_i} via x ↦ x^{(q−1)/g_i}, with g_i = gcd(s_i, q − 1) ≤ poly. For s_i = 0, keep the coordinate in F^×.
3. *Membership.* Write the images of the generators det t and of the target in these coordinates. All generator images have order dividing E·∏g_i, whose factorization is known. If some target coordinate fails x^{E∏g_i} = 1, reject. Otherwise treat each prime r of E∏g_i separately: take r-primary parts by exponentiation with explicit integers. In each coordinate, the r-parts of all generator coordinates lie in one cyclic group. Among them pick an element z of maximal order r^b, found by repeated r-th powering. Every r-part of a generator coordinate, and of the target coordinate if the target is in Δ, lies in ⟨z⟩. Test this as x^{r^b} = 1. Compute discrete logarithms to the base z by Pohlig–Hellman, which reduces to brute force in a group of order r, and r ≤ max(L, N^C, poly) is polynomially bounded. Finally decide membership of the resulting vector in the span of the generator vectors over Z/r^b by Smith form. The kernel cosets of item (c) are handled as before, as a union of polynomially many cosets. The test is the conjunction over r.

No generator of F^×, no nonresidue and no factorization of q − 1 is used. The repair is deterministic polynomial given the earlier steps. So Theorem 4 holds as stated, with five replaced places instead of four. Its bounds are unchanged: deterministic polynomial with a FACT_p oracle, polynomial for p ≤ poly(N), and N^{O(log N)} under ExtendedRiemannHypothesis.Statement.

## 6. Update: ℓ-th nonresidues with ord_ℓ(p) unbounded, sharp case list

Let ℓ be prime, m = ord_ℓ(p), e = v_ℓ(p^m − 1), and N the input size. By Proposition 6 everything reduces to an ℓ-th nonresidue in F_{p^m}. Nonresidues there must have degree exactly m over F_p. Every element of a proper subfield F_{p^d} is an ℓ-th power, because ℓ ∤ p^d − 1 and so ℓ·(p^d − 1) divides p^m − 1.

| Case | Deterministic poly(N)? | Source |
|---|---|---|
| m = 1 | yes, under ERH-ann | Bach (Dirichlet characters); Corollary 7 |
| m = O(1), any ℓ | yes, under ERH-ann; time (m log p)^{O(m)} in general | Buchmann–Shoup |
| p ≤ poly(N), any m, any ℓ | **yes, unconditional** | Shoup (1992): for p = n^{O(1)}, a deterministic polynomial-size set containing a primitive root of F_{p^n}. Test each element by x^{(p^m−1)/ℓ} ≠ 1 |
| ℓ^e ≤ poly(N) | **yes, under ERH-ann** | ζ_{ℓ^e} generates the ℓ-Sylow subgroup of F_{p^m}^×, hence is a nonresidue. It is a root of Φ_{ℓ^e} mod p, and Huang (1985; 1991, abelian case) factors cyclotomic polynomials over F_p in deterministic time polynomial in their degree under GRH for abelian fields. That GRH concerns Dirichlet L-functions, which are factors of Dedekind zeta functions of cyclotomic fields, so it is covered by the announced statement |
| p > poly(N), m → ∞, ℓ^e > poly(N) | **open** | see below |

*Sharp form of the obstruction in the open case.* (1) The cyclotomic route needs a root of Φ_{ℓ^e}, a polynomial of superpolynomial degree. Huang's and Rónyai's GRH algorithms are polynomial in the degree (or in |G|) and do not apply. (2) The small-element route needs an element of F_{p^m} of degree m with a nontrivial ℓ-th power character. Hecke-character GRH gives small prime *ideals* of Q(ζ_ℓ) in a prescribed ray class, not small *elements* (Corollary 7, "Where it stops"). (3) Shoup's small-p route uses the additive structure of F_p[x] with p small, and its set size grows with p. These three are exactly the known deterministic mechanisms, and each fails for a different parameter (degree of the cyclotomic factor, class number, characteristic). The open case is precisely where all three parameters are superpolynomial. No claim of hardness is made.
