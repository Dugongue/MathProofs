# Orbit closures of the determinant in characteristic p: non-normality over F̄₂ and the exceptional primes (fifth pass)

Continues ResolutionFallout/ComplexityCharP.md. Status labels as in ResolutionFallout/README.md. Notation from ResolutionFallout/ComplexityCharP.md §2.3: E = M_m, N = m², Q = S^m E^*, X = \overline{GL(E)·det_m} ⊂ Q
(reduced), Φ(φ) = det∘φ for φ ∈ End E, W_D(k) = Φ^*(k[Q]_D) = span{φ ↦ ∏_{j=1}^D det(φ(e_j)) : e_j ∈ E},
a = a(p, m) ∈ {1, 2} minimal with det_E^a = 1 on the stabiliser G_det, D = am.
Literature in a cited source: 2609.32955 (Huang–Meng–Pande–Tarasova,
F-signature of determinantal rings, 247040 B, "HMPT"); 2311.07549 (orthogonal/symplectic determinantal orbit closures,
347131 B); 1710.01277 (Carvajal-Rojas–Schwede–Tucker, Bertini for F-signature/HK, 330759 B). Plus lit/ResolutionFallout/ComplexityCharP.md.

## Correction to the fourth pass (say first)

ResolutionFallout/ComplexityCharP.md results table, row 2′, says "the exceptional primes are exactly the primes where this rank condition can fail".
That is an overstatement. Prop 2.3 proves only: X normal ⇒ det^a ∈ W_D(k). The rank condition is a sufficient test
for non-normality. It does not characterise E(m): a prime with det^a ∈ W_D(F̄_p) could still give a non-normal X.
The body of §2.3 is correct, and so is the public ComplexityCharP.md text if it copies the body rather than the
table row. The row should read "E(m) ⊆ {p : det^a ∈ W_D(F̄_p)} ∪ {bad-stabiliser primes}". Lemma ResolutionFallout/OrbitClosuresFifthPass.md.1 below shows
there are no bad-stabiliser primes. Nothing else in ResolutionFallout/ComplexityCharP.md §1–§5 was found wrong; Lemma 3.1, Prop 3.3, Thm 4 and
Prop 5 were re-checked line by line.

## Results

| # | Result | Status | Section |
|---|---|---|---|
| 1 | The scheme stabiliser of det_m in GL_{m²} is smooth, equal to the classical group, over every field, for every m ≥ 2. So Prop 2.3's hypothesis holds in every characteristic, with a = 1 if p = 2 or m ≡ 0,1 mod 4, and a = 2 otherwise. | PROVED (Lie algebra by monomial bookkeeping; reduced group by Frobenius–Dieudonné) | §1 |
| 2 | **\overline{GL_9·det_3} is NOT normal over F̄_2** (over any field of char 2). Hence \overline{GL_9·per_3} is not normal over F̄_2 either (per_3 = det_3 there). 2 ∉ E(3). | PROVED | §2 |
| 3 | E(m) is bounded: \overline{GL·det_m} (m ≥ 3) is non-normal over F̄_p for every p > a(m)·m². So E(m) ⊆ {p ≤ 2m²}, and ⊆ {p ≤ m²} when m ≡ 0,1 mod 4. E(3) ⊆ {3, 5, 7, 11, 13, 17}. | PROVED (cites semisimplicity of Schur algebras, Doty–Erdmann–Martin–Nakano) | §3 |
| 4 | Char 3, m = 3: an exact reduction to a finite linear system over F_3 (unknowns indexed by 2-regular triple systems on [9]). Every certificate built from permutation-type monomials provably fails, and so does every Chevalley–Warning point-sum certificate. Normality over F̄_3 is undecided. | OPEN (reduction + two KILLs of methods) | §4 |
| 5 | e_HK(det_m) ≤ m²/(2m−1) in every characteristic, with equality for m = 2. | PROVED | §5.1 |
| 6 | F-signature and Hilbert–Kunz multiplicity cannot separate the padded permanent from det_m: s(ℓ^{m−n}per_n) = 0, and e_HK(ℓ^{m−n}per_n) ≥ m−n+1 > e_HK(det_m) once m ≥ 2n−1. Any degeneration-monotone inequality for these invariants holds automatically. Orbit closures in the non-normal range have s = 0. | KILL (no-go, like ResolutionFallout/ComplexityCharP.md §3) | §5.2 |

---

## §1. The stabiliser is smooth in every characteristic

**Lemma ResolutionFallout/OrbitClosuresFifthPass.md.1.** Let k be any field, m ≥ 2, G_det ⊂ GL(M_m) the scheme stabiliser of det_m, and
H = {X ↦ AXB, X ↦ AX^TB : det A det B = 1}. Then Lie(G_det) = Lie(H) has dimension 2m² − 2. If k is algebraically
closed, G_det(k) = H(k), so G_det = H is smooth.

*Proof.* Lie(G_det) = {ξ ∈ End(M_m) : tr(adj(X)·ξ(X)) = 0 identically}. This is the ε-coefficient of
det(X + εξX) = det X. Write ξ(X)_{ij} = Σ c_{ij,kl}X_{kl}. With C_{ij} the (i,j) cofactor, the condition is
Σ c_{ij,kl} C_{ij}X_{kl} = 0. Every C_{ij} term is ±(a partial permutation monomial on rows ≠ i, columns ≠ j). We read off
monomial coefficients.

(i) *Generic pairs* (k ≠ i, l ≠ j). Choose a term of C_{ij} that contains X_{kl}. The product gives a monomial μ that
contains X_{kl}². μ arises from C_{i′j′}X_{k′l′} only with X_{k′l′} = X_{kl}, because cofactor terms are squarefree.
The quotient μ/X_{kl} is a partial permutation, and it determines (i′, j′) as its missing row and column. So the
coefficient of μ is ±c_{ij,kl}, and c_{ij,kl} = 0.

(ii) *Same row* (k = i, l ≠ j). Take the term of C_{ij} given by a bijection π from rows ≠ i to columns ≠ j with
π(r) = l. Here r ≠ i is arbitrary. In μ = X_{il}·∏_{s≠i}X_{sπ(s)}, column l occurs twice, in rows i and r, and column j
is absent. Removing a factor leaves a partial permutation only for X_{il}, which gives (i, j), or X_{rl}, which gives
(r, j). Generic products contribute nothing to μ: their monomials repeat a row, and μ does not. Diagonal and
same-column products contribute nothing either. So c_{ij,il} = ±c_{rj,rl}, and the same-row unknowns span at most
m(m−1) dimensions, one per pair (j, l). The same argument with rows and columns exchanged gives at most m(m−1)
same-column dimensions.

(iii) *Diagonal* d_{ij} := c_{ij,ij}. Permutation monomials ∏X_{sσ(s)} arise only from the C_{iσ(i)}X_{iσ(i)}, each
with coefficient sgn σ. So Σ_i d_{iσ(i)} = 0 for all σ. The Z-span of the permutation matrices is the saturated
lattice of integer matrices with equal row and column sums (integral Birkhoff), of rank (m−1)²+1. So over every
field the permutation matrices span a space of that dimension, and the solution space has dimension
m² − (m−1)² − 1 = 2m − 2.

Total: dim Lie(G_det) ≤ 2m(m−1) + 2m − 2 = 2m² − 2. Now H⁰ = {(A, B) : det A det B = 1}/G_m. The subgroup of
GL_m × GL_m is the kernel of a smooth character, the quotient by G_m is smooth, and H⁰ → GL(M_m) is a closed immersion
(AXB = X for all X forces A = c, B = c^{-1}, scheme-theoretically). So H is smooth of dimension 2m² − 2 and
Lie H ⊆ Lie G_det. Equality of dimensions gives Lie G_det = Lie H. Over algebraically closed k, the linear preservers
of det are exactly H(k): Frobenius in char 0, Dieudonné for singular-matrix preservers over any field; see also
Waterhouse, Adv. Math. 65 (1987), for the group scheme. So G_det,red = H, and dim Lie = dim gives G_det = H smooth. ∎

**Consequence.** det_E(X ↦ AXB) = (det A det B)^m = 1. The transpose fixes m entries and swaps m(m−1)/2 pairs, so
det_E(transpose) = (−1)^{m(m−1)/2}. Hence a(p, m) = 1 if p = 2 or m ≡ 0, 1 mod 4, and a(p, m) = 2 otherwise. ResolutionFallout/ComplexityCharP.md
Prop 2.3 applies at every prime with no excluded "stabiliser" primes. In particular, for every algebraically closed k:
X normal ⇒ det_E^a ∈ W_{am}(k).

---

## §2. \overline{GL_9·det_3} is not normal in characteristic 2

**Theorem ResolutionFallout/OrbitClosuresFifthPass.md.2.** Let k be a field of characteristic 2. Then X = \overline{GL_9·det_3} ⊂ S³(k⁹)^* is not normal,
and X_{k̄} is not normal either.

*Proof.* We may take k = k̄ (normality of X_k is equivalent to that of X_{k̄}, and both orbit closures are defined
over F_2). By §1, a = 1 and D = 3. By ResolutionFallout/ComplexityCharP.md Prop 2.3 (f_o(det∘g) = det_E(g) is integral over k[X] and lies in k(X)),
it suffices to show det_E ∉ W_3(k).

*Step 1: reduction to a multilinear problem.* Write φ ∈ End E as nine matrices A_t = φ(ε_t), t ∈ [9]. det_E(φ) =
det[vec A_1 | … | vec A_9] is multilinear in (A_1, …, A_9). W_3 is stable under φ ↦ φ∘g, because its spanning set
∏_j det(φ(e_j)) is. In particular W_3 is stable under the diagonal torus A_t ↦ s_tA_t. Since k is infinite, W_3 is the
sum of its multihomogeneous parts, so det_E ∈ W_3 iff det_E lies in the (1,…,1)-part W_3^{(1⁹)}. Now
det(Σ_t e_tA_t) = Σ e_{t1}e_{t2}e_{t3}·det[A_{t1}^{(col 1)} | A_{t2}^{(col 2)} | A_{t3}^{(col 3)}]. Let T(A, B, C) be its
full polarisation: the coefficient of e_1e_2e_3 in det(e_1A + e_2B + e_3C). Then the (1⁹)-part of
∏_{j=1}^3 det(Σ_t e_{jt}A_t) is Σ_π c_π(e)·G_π, where:
- π runs over the 280 partitions of [9] into three 3-blocks;
- G_π := ∏_{B∈π} T(A_B);
- c_π(e) = Σ over the 3! orderings (B_1, B_2, B_3) of π of ∏_j ∏_{t∈B_j} e_{jt}.

Distinct π give polynomials c_π with disjoint monomial supports, so the c_π are linearly independent functions on
k^{27}. Hence the span of these parts over all e is exactly span_k{G_π}. So det_E ∈ W_3 ⟺ det_E ∈ span_k{G_π}.

*Step 2: coefficients.* For f: [9] → [3]×[3], let μ_f = ∏_t A_t[f(t)]. In T(A, B, C), the monomial
A[c_1]B[c_2]C[c_3] has coefficient ± 1 if the cells c_1, c_2, c_3 have distinct rows and distinct columns (a
"transversal": one column assignment σ and one row permutation ρ produce it), and 0 otherwise. In char 2 the sign is 1.
Blocks of π use disjoint variables, so
coeff_{μ_f}(G_π) = 1 if f maps every block of π onto a transversal, and 0 otherwise;
coeff_{μ_f}(det_E) = 1 if f is a bijection, and 0 otherwise.

*Step 3: the bijective equations.* Let f be a bijection, so [9] is identified with the 3×3 grid. The partitions π all
of whose blocks are transversals are the decompositions of the grid into three disjoint permutation matrices
{σ_1, σ_2, σ_3} ⊂ S_3. Disjointness means σ_a^{-1}σ_b is fixed-point-free for a ≠ b, so it is a 3-cycle. Hence
{σ_a} is a coset of A_3. So exactly two such π exist: π_e(f) (the even permutations) and π_o(f) (the odd ones).
A solution Σ x_πG_π = det_E would therefore satisfy
(★) x_{π_e(f)} + x_{π_o(f)} = 1 for every bijection f.

*Step 4: which pairs occur.* An even and an odd permutation of S_3 agree in exactly one cell (their quotient is a
transposition, with one fixed point). So π_e(f) and π_o(f) are *orthogonal*: every block of one meets every block of
the other in exactly one point. Conversely, every ordered orthogonal pair (π, π′) of partitions of [9] is
(π_e(f), π_o(f)) for some bijection f. Identify [9] with [3]² by t ↦ (a, b) where t ∈ B_a ∩ C_b. Identify the grid with
[3]² by cell ↦ (index of the even permutation through it, index of the odd one), a bijection by orthogonality. Then
compose the first identification with the inverse of the second.

*Step 5: the triangle.* Identify [9] with F_3² and let π_1, π_2, π_3 be the parallel classes of lines of AG(2, 3)
with directions (1,0), (0,1), (1,1). Lines in different directions meet in exactly one point, so the three are pairwise
orthogonal. Applying (★) to the three pairs gives x_1 + x_2 = x_2 + x_3 = x_1 + x_3 = 1. Adding them:
2(x_1 + x_2 + x_3) = 3, i.e. 0 = 1 in k. So det_E ∉ span{G_π} = W_3^{(1⁹)}, hence det_E ∉ W_3(k), and X is not
normal. ∎

*Certificate in words.* Let q_{ab} = det∘φ_{ab}, where φ_{ab} is the permutation matrix in GL_9(F_2) sending the
lines of AG(2, 3) in directions a and b to the even and odd transversals. For every cubic F on Q, the (1⁹)-torus
coefficients of F(q_{ab}∘diag(s)) sum to 0 over the three pairs. For det_E they sum to 3 = 1.

*Sanity check (m = 2).* The same reduction for m = 2 has only one transversal decomposition per bijection, so the
system becomes x_π = 1 for all three pair-partitions. Every non-bijective equation has an even number of good π,
so x ≡ 1 solves it. The solution Σ_π G_π is the Pfaffian of the polar bilinear form of a quaternary quadratic form.
This matches the fact that \overline{GL_4·det_2} = S²(k⁴)^* is normal. Over m = 3 the "hyperpfaffian" Σ_π G_π equals
#(Latin squares of order 3)/3! · det_E = 2·det_E = 0. The triangle shows that no other combination works.

**Corollary ResolutionFallout/OrbitClosuresFifthPass.md.3.** In char 2, per_3 = det_3, so \overline{GL_9·per_3} is not normal over F̄_2. Nor does it have
rational, F-rational or F-regular singularities, and its F-signature is 0. Kumar's char-0 theorem (m = 3) therefore
holds in characteristic 2 with the stronger witness a = 1: the semi-invariant f_o itself, not only its square, is
missing from k[X].

Novelty: no positive-characteristic statement in Kumar 1007.1695 or BI 1511.02927 (both C only, grep in ResolutionFallout/ComplexityCharP.md); two
web searches found nothing. Labelled new, pending a better search.

---

## §3. E(m) is bounded: E(m) ⊆ {p ≤ a(m)·m²}

**Theorem ResolutionFallout/OrbitClosuresFifthPass.md.4.** Let m ≥ 3 and let k be algebraically closed of characteristic p > a·m², where a = a(m) ∈ {1, 2}
is as in §1 (for p > 2 it depends only on m mod 4). Then \overline{GL_{m²}·det_m} is not normal over k.

*Proof.* By §1 and Prop 2.3 it suffices to show det_E^a ∉ W_D(k), D = am. Use the action (g·F)(φ) = F(φ∘g^T) of
GL(E) on k[End E]_{aN}. This is a polynomial representation, homogeneous of degree aN = Dm. Θ: S^D(D^m E) → k[End E]_{aN},
ev_{e_1}⋯ev_{e_D} ↦ (φ ↦ ∏det(φ e_j)), is GL(E)-equivariant with image W_D. Both modules are modules over the Schur
algebra S(N, aN). Since p > aN, S(N, aN) is semisimple (Doty–Erdmann–Martin–Nakano 1999: S(n, r) is semisimple iff
p > r, apart from p = 2, n = 2, r = 3). Every module is then a direct sum of L(λ) = Δ(λ), with multiplicities read
from characters as in char 0. The character of S^D(D^m E) is the plethysm h_D[h_m], independent of p. Its Schur
constituents s_λ have ℓ(λ) ≤ D: in char 0, S^D(S^m V) is a quotient of (S^m V)^{⊗D}, whose constituents have at most D
rows by Pieri. So W_D, a quotient, is a sum of L(λ) with ℓ(λ) ≤ D. But det_E^a spans a submodule ≅ L(a^N) with N rows,
and N = m² > am = D because m > 2 ≥ a. So det_E^a ∉ W_D. ∎

So ResolutionFallout/ComplexityCharP.md Theorem 2 becomes explicit for det: E(m) ⊆ {primes p ≤ a(m)·m²}. For m = 3 (a = 2 for odd p):
E(3) ⊆ {3, 5, 7, 11, 13, 17}, using 2 ∉ E(3) from §2. For m = 4, 5 (a = 1 for all p): E(4) ⊆ {p ≤ 16},
E(5) ⊆ {p ≤ 25}.

*What the proof uses.* Only "no L(a^N) in any quotient of S^D(D^m E)". Between p ≈ D and p ≈ aN this becomes a
decomposition-number question: L(a^N) can be a composition factor of Δ(λ) with ℓ(λ) ≤ D, because (a^N) is the
dominance-minimum. That is the gap left in §4.

---

## §4. Characteristic 3, m = 3: reduction and two method-kills (OPEN)

Here a = 2 and D = 6, since det_E(transpose) = −1 ≠ 1. The same torus argument as in §2 Step 1 (multidegree (2⁹)) gives:

**Reduction ResolutionFallout/OrbitClosuresFifthPass.md.5 (char 3).** X normal over F̄_3 ⇒ det_E² ∈ span_{F̄_3}{G_M}. Here M runs over multisets of six
3-element multisubsets α of [9], each t ∈ [9] of total multiplicity 2, and G_M = ∏_{α∈M} T_α, where T_α is the
coefficient of e^α in det(Σ e_tA_t). Equivalently, by restitution A_{t+9} := A_t, which is valid because 2 is
invertible: P(det_{[1..9]}·det_{[10..18]}) ∈ span{P·G_π}, with π partitions of [18] into six triples and P the
(Z/2)⁹ pair-symmetriser.

Equations from the square monomials ∏_tA_t[κ(t)]², κ a bijection. Multisets of six permutation matrices summing to
2J are exactly S_3, 2A_3 and 2(odd coset): the integral kernel of the cell-incidence matrix is Z·(1,1,1,−1,−1,−1).
Their sign products are −1, +1, +1. So with a_π := y_{2π} and b_{ππ′} := y_{π+π′}:
a_{π_e} + a_{π_o} − b_{π_eπ_o} = 1 for every orthogonal pair. The free b's absorb the AG(2,3) triangle, so the char-2
contradiction does not transfer.

**KILL 4a.** No certificate built only from evaluations at permutation-type points works in char 3. On these points
⟨G_M⟩ ≠ 0 only for M ∈ {2π_e, 2π_o, π_e + π_o}. The M = π+π′ conditions force c_{(π,π′)} + c_{(π′,π)} = 0, hence
λ(det_E²) = Σ c = 0.

**KILL 4b.** No Chevalley–Warning certificate works: Σ_{u∈F_q^n} F(det∘φ(u)) = 0 for a polynomial family φ.
Suppose the image of the u-directions of φ lies in a subspace S ⊂ E with dim S = s, and det restricted to
S-directions has degree d_S. Then a certificate needs 6d_S < n(q−1) ≤ 2s. Every admissible S has 3d_S ≥ s:
(s, d_S) = (3, 1) for rank-one rows, (6, 2) for compression spaces, (9, 3). This is Howe's bound D < N in disguise,
and it is characteristic-blind.

Open item 1 below gives a sharp target: the finite F_3-linear system of ResolutionFallout/OrbitClosuresFifthPass.md.5, together with the non-bijective
monomial equations. Its solvability decides normality "at the f_o level". If it is unsolvable, X is non-normal over
F̄_3. If it is solvable, f_o ∈ k[X] and normality stays open (Prop 2.3 is only necessary).

---

## §5. F-signature and Hilbert–Kunz multiplicity

### 5.1 An upper bound for e_HK(det_m)

**Proposition ResolutionFallout/OrbitClosuresFifthPass.md.6.** For every prime p and m ≥ 1, e_HK(F_p[X]/(det_m)) ≤ m²/(2m−1).

*Proof.* Let S = k[x_{ij}], 𝔪 the homogeneous maximal ideal, f = det_m. Give weight 1 to the cells (i, i) and
(i, i+1 mod m), and 0 to the others. A permutation σ has weight #{i : σ(i) ∈ {i, i+1}}. Weight m forces σ = id or the
m-cycle i ↦ i+1: if σ(i) = i+1 for one i, then σ(i+1) = i+2 is forced, and so on round the cycle. So
in_w(f) = x_{11}⋯x_{mm} ± x_{12}x_{23}⋯x_{m1}, a binomial B_m in 2m distinct variables. For the 𝔪-primary
homogeneous ideal I_q = 𝔪^{[q]} + fS, the Gröbner degeneration gives λ(S/I_q) = λ(S/in_w I_q) ≤
λ(S/(𝔪^{[q]} + in_w(f)S)), because in_w(I_q) ⊇ 𝔪^{[q]} + in_w(f)S. Rescaling one variable by −1 does not change
lengths, and the other m² − 2m variables split off a factor q^{m²−2m}. So e_HK(det_m) ≤ e_HK(B_m),
B_m = x_1⋯x_m − y_1⋯y_m.

Computing λ_q := λ(k[x, y]/(𝔪^{[q]}, X − Y)), with X = ∏x_i, Y = ∏y_i: the monomials x^a y^b (0 ≤ a_i, b_i < q)
split into blocks indexed by a′ = a − (min a)·1 and b′ = b − (min b)·1. Multiplication by X shifts min a, and Y shifts
min b. A block is k[u, v]/(u^A, v^B) with A = q − max a′, B = q − max b′, and X − Y acts as u − v. Its cokernel is
k[u]/(u^{min(A,B)}). So λ_q = Σ_{a′,b′} min(q − max a′, q − max b′), over a′, b′ ∈ [0, q)^m with min 0. There are
m q^{m−1} + O(q^{m−2}) such a′, and max a′/q has limiting law P(≤ t) = t^{m−1}. So
λ_q/q^{2m−1} → m²·E[min(Z_1, Z_2)], where the Z_i are independent with P(Z ≥ z) = (1−z)^{m−1}.
E[min] = ∫_0^1 (1−z)^{2m−2}dz = 1/(2m−1). Hence e_HK(B_m) = m²/(2m−1), in every characteristic. ∎

Checks: m = 1 gives 1 (regular). m = 2 gives 4/3, the known value for xy − zw (and det_2 = B_2, so equality). This is
the Hilbert–Kunz companion of HMPT's lower bound s(det_m) ≥ s(B_m) = (m!)²/(2m−1)! (their Thm B, the same binomial
specialisation). Prior art for the HK bound: not found in HMPT, whose grep shows HK only in references; probably
folklore.

### 5.2 No-go for F-signature and HK as complexity measures (KILL)

Let g_{m,n} = ℓ^{m−n}per_n, where ℓ is a variable not occurring in per_n and m > n ≥ 3. This is the GCT target
compared with det_m.

- **F-signature.** S/(g_{m,n}) is not a domain at the origin (it has two minimal primes, or is non-reduced), so it is
  not strongly F-regular, and s = 0. By contrast s(det_m) ≥ (m!)²/(2m−1)! > 0 (HMPT; Hochster–Huneke). Any
  degeneration inequality g ∈ \overline{GL·f} ⇒ s(g) ≤ s(f), whether or not it holds in general, is satisfied
  trivially by the padded permanent. The same holds for every non-normal orbit closure: s(X) = 0, e.g. §2.
- **Hilbert–Kunz.** By the associativity formula, e_HK(S/(ℓ^{m−n}h)) = (m−n)·e_HK(S/ℓ) + e_HK(S/h) ≥ m−n+1. The
  minimal primes are (ℓ), of length m−n, and (per_n), of length 1; per_n is irreducible and coprime to ℓ. By ResolutionFallout/OrbitClosuresFifthPass.md.6,
  e_HK(det_m) ≤ m²/(2m−1) < m/2 + 1/2 ≤ m − n + 1 as soon as m ≥ 2n − 1. So the semicontinuity-direction
  inequality e_HK(g_{m,n}) ≥ e_HK(det_m) holds automatically in the whole range of interest. Known lower bounds give
  dc(per_n) ≥ n²/2 ≥ 2n−1 for n ≥ 4.
- **Unpadded projections f = g∘φ.** These localise at b = φ(0). For det_m at a matrix of rank r, the complete local
  ring is that of det_{m−r} with free variables adjoined, so s_b = s(det_{m−r}). In Valiant/Grenet-type projections b
  has corank 1, so V(det) is smooth at b and every local invariant there is trivial (s = e_HK = 1).

Conclusion: like the thresholds of ResolutionFallout/ComplexityCharP.md §3, F-signature and e_HK are blind to VP_ws versus VNP. Padding makes the
target maximally singular in these invariants (s = 0, e_HK linear in the padding), while det_m stays mildly singular
(s ≥ (m!)²/(2m−1)!, e_HK ≤ m²/(2m−1)). The inequality orbit-closure containment would need is therefore automatic.
Remark: another dead instrument for separating VP from VNP. For the K₀(Var) notes: the binomial-degeneration bound in 5.1 is a
two-line tool for e_HK of any form with a two-term weight-initial form.

---

## Open

1. **Char 3 (and 5, 7, 11, 13, 17) for m = 3.** Decide whether det_E² lies in span{G_M} over F_3 (Reduction ResolutionFallout/OrbitClosuresFifthPass.md.5).
   For p ∈ {7, 11, 13, 17}, p > D = 6 and S⁶(S³E) is a summand of a tilting module. The question becomes whether a
   quotient of a tilting module with Weyl factors of ≤ 6 rows can contain L(2⁹): decomposition numbers
   [Δ(λ) : L(2⁹)] for GL_9, ℓ(λ) ≤ 6, λ ⊢ 18, plus an extension analysis.
2. **E(m) in char 2 for m ≥ 4.** Generalise the triangle. One needs an odd-order group of permutations of [m²], not
   preserving the grid, meeting every orbit of Latin-square decompositions evenly. AG(2, m) (m an odd prime power)
   is the natural candidate.
3. Weak normality or F-purity of X over F̄_2. f_o^{2^r} ∈ k[X] for some r iff 3·2^r lies in the degree semigroup of
   SL_9-invariants of k[X] that do not vanish at det_3. If so, X is not weakly normal, hence not F-split.
4. F-signature and e_HK of per_n hypersurfaces (p odd): is S/(per_3) strongly F-regular? This is an intrinsic
   det/per difference; it is not a complexity bound, by §5.2.
5. Remaining ResolutionFallout/ComplexityCharP.md Open items 2–6 untouched this round.

## Files

- This report: our working notes
- Log: our working notes
- Literature: a cited source (2609.32955, 2311.07549, 1710.01277; pdf + txt)
