# Generic Schanuel property and countable fibres — proofs

**Status: PARTIAL.** Schanuel's Conjecture remains open. Every theorem below concerns *very general* or *cocountably many* points; none of them says anything about a specific named number (Theorem D makes this precise). The statements are known in substance (Ax 1971 and the standard measure/category argument); the contribution here is complete proofs, the exact fibre form (Theorem C), the sharp bound on analytic families (Theorem B with the rational-relation rank r), and the barrier (Theorem D).

## 0. Notation

For z = (z_1, ..., z_n) ∈ C^n write e^z = (e^{z_1}, ..., e^{z_n}) and, for a subfield K ⊂ C,

  td_K(z) := trdeg_K K(z, e^z),   δ_K(z) := n − td_K(z)  (the *Schanuel defect*; δ = δ_Q).

**SC at z**: if z_1, ..., z_n are Q-linearly independent then δ(z) ≤ 0.

L_n := {z ∈ C^n : z_1, ..., z_n Q-linearly independent} (complement of the countable union of the hyperplanes q·z = 0, q ∈ Q^n \ {0}).

E_n := {z ∈ L_n : δ(z) > 0} (the SC-exceptional set; SC ⇔ E_n = ∅ for all n).

N_n(K) := {z ∈ C^n : td_K(z) < 2n} (points where the 2n numbers z, e^z are algebraically dependent over K).

A property holds at **very general** points of an irreducible complex analytic space A if it holds outside a countable union of proper closed analytic subsets of A.

Throughout, K denotes a **countable** subfield of C (e.g. Q, Q̄, or Q(z', e^{z'}) for a fixed tuple z').

## 1. Exponential polynomials

**Lemma 1.** Let M ⊂ Z^n be finite and c_m ∈ C[z_1, ..., z_n] (m ∈ M), not all zero. Then F(z) = Σ_{m∈M} c_m(z) e^{m·z} does not vanish identically on R^n (hence not on C^n).

*Proof.* For each m with c_m ≠ 0 let h_m be the top-degree homogeneous part of c_m, of degree k_m. Choose u ∈ R^n outside the finitely many hyperplanes (m − m')·u = 0 (m ≠ m' in M) and outside the finitely many proper real algebraic hypersurfaces h_m(u) = 0; this is possible because R^n is not a finite union of proper algebraic subsets. Put λ_m = m·u (pairwise distinct reals) and g(t) = F(tu) = Σ c_m(tu) e^{λ_m t}, where c_m(tu) = h_m(u) t^{k_m} + (lower powers of t) is a nonzero polynomial in t. Let m* maximise λ_m among the m with c_m ≠ 0. For real t → +∞,

  g(t) e^{−λ_{m*} t} t^{−k_{m*}} → h_{m*}(u) ≠ 0,

since every other term is O(t^k e^{(λ_m − λ_{m*}) t}) with λ_m < λ_{m*}. So g ≢ 0 on the ray R_{>0} u ⊂ R^n. ∎

**Corollary 1.** If P ∈ C[X_1..X_n, Y_1..Y_n] is nonzero, then z ↦ P(z, e^z) is a nonzero entire function on C^n whose restriction to R^n is nonzero. (Write P = Σ_m c_m(X) Y^m with m ∈ N^n; then P(z, e^z) = Σ c_m(z) e^{m·z}.) Equivalently: the 2n functions z_1, ..., z_n, e^{z_1}, ..., e^{z_n} are algebraically independent over C.

## 2. Theorem A — Schanuel with full transcendence degree off a thin set

**Theorem A.** Let K ⊂ C be countable.
1. N_n(K) = ⋃_{0 ≠ P ∈ K[X,Y]} Z(P), Z(P) := {z : P(z, e^z) = 0}, a countable union of complex analytic hypersurfaces of C^n.
2. N_n(K) is Lebesgue-null and meagre in C^n; N_n(K) ∩ R^n is Lebesgue-null and meagre in R^n.
3. dim_H N_n(Q) = 2n − 2 (real Hausdorff dimension), and N_n(Q) is dense in C^n and contains Q̄^n.
4. For every z ∉ N_n(K): z ∈ L_n and td_K(z) = 2n; in particular SC holds at z with defect δ(z) = −n. The same holds for real z ∉ N_n(K) ∩ R^n (real SC with defect −n).

*Proof.* (1) td_K(z) < 2n iff the 2n numbers z, e^z are algebraically dependent over K iff P(z, e^z) = 0 for some nonzero P ∈ K[X,Y]. K[X,Y] is countable. By Corollary 1, each P(z, e^z) is a nonzero entire function, so Z(P) is a hypersurface (or empty).

(2) The zero set of a not-identically-zero holomorphic (or real-analytic) function on a connected open set is closed, nowhere dense and Lebesgue-null (standard: by induction on dimension and Fubini, or since it is locally contained in a finite union of graphs after a Weierstrass preparation). By Corollary 1 the restriction of P(z, e^z) to R^n is a nonzero real-analytic function on R^n, so the same holds in R^n. Countable unions of null sets are null; countable unions of nowhere dense closed sets are meagre.

(3) Each Z(P) is a complex analytic set of pure complex dimension n − 1, hence a countable union of real submanifolds of real dimension ≤ 2n − 2, so dim_H Z(P) ≤ 2n − 2; Hausdorff dimension is countably stable, so dim_H N_n(Q) ≤ 2n − 2. Conversely N_n(Q) ⊇ Z(X_1) = {z_1 = 0}, which has real dimension 2n − 2. For density: N_n(Q) ⊇ Q̄^n, because for α ∈ Q̄^n the n numbers α_i are algebraic, so td_Q(α) ≤ n < 2n; and Q̄^n is dense.

(4) If td_K(z) = 2n, the 2n numbers z, e^z are algebraically independent over K, hence over Q ⊂ K. So td_Q(z) = 2n, δ(z) = −n, and the z_i are in particular Q-linearly independent. The real case is identical. ∎

*Remark.* N_n(K) is described by **full** algebraic independence of 2n numbers, which is strictly stronger than SC at the same point. Showing that a specific z lies outside N_n(Q) is therefore harder than proving SC at z (see Theorem D).

## 3. Theorem B — very general points of analytic families (Ax)

**Ax's theorem** (Ax 1971, Theorem 3). Let y_1, ..., y_n ∈ C[[t_1, ..., t_d]] be Q-linearly independent modulo C. Then

  trdeg_C C(y_1, ..., y_n, e^{y_1}, ..., e^{y_n}) ≥ n + rank (∂y_i/∂t_j).

(Here e^{y} := e^{y(0)} exp(y − y(0)); for convergent series this is the analytic exponential.)

**Theorem B.** Let U ⊂ C^n be a connected open set, A ⊂ U an irreducible complex analytic subset of dimension d ≥ 0, and

  R(A) := {q ∈ Q^n : q·z is constant on A},  r := dim_Q R(A).

Then for every countable K ⊂ C, very general points a ∈ A satisfy

  td_K(a) ≥ n − r + d.

In particular, if d ≥ r, SC holds at very general points of A with defect ≤ r − d. The exceptional set is also null for the 2d-dimensional Lebesgue measure on the regular locus of A.

*Proof.* **Step 1 (rational change of coordinates).** Choose integer row vectors q_1, ..., q_n forming a Q-basis of Q^n with q_1, ..., q_r spanning R(A) (clear denominators of any adapted basis). Let M be the integer matrix with rows q_i, D = det M ≠ 0, and y = Mz. For any point (or any tuple of functions) z:
- e^{y_i} = ∏_j (e^{z_j})^{M_ij}, with integer exponents, lies in K(e^z);
- z = M^{−1} y has coordinates in Q-span of the y_i;
- (e^{z_j})^D = ∏_i (e^{y_i})^{adj(M)_{ji}} because D M^{−1} = adj(M) is integral; so e^{z_j} is algebraic over K(e^y).
Hence K(z, e^z) and K(y, e^y) are algebraic over each other and have the same transcendence degree over K; the same holds over C for the restrictions to A.

**Step 2 (independence modulo constants).** On A the functions y_1, ..., y_r are constant. The functions y_{r+1}, ..., y_n are Q-linearly independent modulo C on A: if Σ_{i>r} c_i y_i is constant on A with c ∈ Q, then Σ_{i>r} c_i q_i ∈ R(A) = span(q_1..q_r), and linear independence of the q_i forces c = 0.

**Step 3 (Ax at a smooth point).** The regular locus A_reg is dense and, A being irreducible, connected. Fix p ∈ A_reg and local holomorphic coordinates t = (t_1..t_d) on A near p. The inclusion A ↪ C^n is an immersion at p, so the Jacobian (∂z_i/∂t_j) has rank d, hence so does (∂y_i/∂t_j) = M (∂z_i/∂t_j). Its first r rows vanish (y_1..y_r constant), so the rows i > r have rank d. Ax's theorem applied to the germs of y_{r+1}, ..., y_n gives

  trdeg_C C(y_{>r}|A, e^{y_{>r}}|A) ≥ (n − r) + d =: s

as germs at p. Choose f_1, ..., f_s among the functions y_{>r}|A, e^{y_{>r}}|A whose germs at p are algebraically independent over C.

**Step 4 (specialisation).** For each nonzero P ∈ K[X_1..X_s], the holomorphic function P(f_1, ..., f_s) on A is not identically zero (its germ at p is nonzero). On the irreducible space A, the zero set of such a function is a proper closed analytic subset (if it contained a nonempty open subset of A_reg, the identity theorem on the connected manifold A_reg would make the function vanish on A_reg, hence on A by density). It is nowhere dense and null on A_reg. There are countably many P. For a outside the union, f_1(a), ..., f_s(a) are algebraically independent over K; they lie in K(y(a), e^{y(a)}), whose transcendence degree over K equals td_K(a) by Step 1. So td_K(a) ≥ s = n − r + d. ∎

**Examples (sharpness).**
- A = C^n: d = n, r = 0, bound 2n — Theorem A (Theorem A's proof avoids Ax).
- A = C·v, a line through 0 with direction v ∈ C^n whose coordinates span a Q-space of dimension ℓ: here R(A) = {q : q·v = 0}, r = n − ℓ, d = 1, bound ℓ + 1. If v ∈ Q̄^n with Q-linearly independent coordinates (ℓ = n), then Q(tv, e^{tv}) is algebraic over Q(t, e^{v_1 t}, ..., e^{v_n t}), which has n + 1 generators, so for very general t the bound n + 1 is attained: **Theorem B is sharp**. For v = (1, β, ..., β^{d−1}) with β algebraic of degree d, the special value t = log α is the Gelfond–Diaz situation, where only about half of the SC bound is known; very general t gives the full bound and more.
- A = {z_1 = c} (a hyperplane with constant first coordinate): d = n − 1, r = 1, bound 2n − 2. The true very general value is td(c) + 2(n − 1), which is larger when td(c) ≥ 1: Ax over C loses the transcendence of constants. Theorem C recovers it.

## 4. Theorem C — the fibre theorem (defect drops by one)

**Theorem C.** Let z' ∈ C^{n−1} and K := Q(z', e^{z'}) (countable). For all w ∈ C outside a countable set,

  td_Q(z', w) = td_Q(z') + 2, i.e. δ(z', w) = δ(z') − 1,

and if z' ∈ L_{n−1} then also (z', w) ∈ L_n. More generally, for (w_1..w_m) ∈ C^m outside N_m(K) (null, meagre), δ(z', w) = δ(z') − m.

*Proof.* For nonzero P ∈ K[X, Y] (one variable each), P(w, e^w) is a nonzero entire function of w (Corollary 1, n = 1), so its zero set is discrete, hence countable. The union over the countably many P is countable. Off this union, w and e^w are algebraically independent over K, so by the tower law trdeg_Q Q(z', w, e^{z'}, e^w) = trdeg_Q K + trdeg_K K(w, e^w) = td_Q(z') + 2, and δ(z', w) = n − td_Q(z') − 2 = δ(z') − 1. Since w is transcendental over K ⊇ Q-span(z'), w ∉ Q-span(z'), so Q-linear independence is preserved. The m-variable statement is Theorem A over K plus the tower law. ∎

**Corollary C1.** If δ(z') ≤ 1, then SC holds at (z', w) for all but countably many w ∈ C. If z' ∈ L_{n−1} satisfies SC, then (z', w) satisfies SC with surplus at least 1 for all but countably many w.

**Corollary C2 (unconditional, n = 2).** For every z_1 ∈ C, the fibre {w ∈ C : (z_1, w) ∈ E_2} is countable; by symmetry the same holds for horizontal fibres. If z_1 ≠ 0, then td(z_1, w) ≥ 3 for all but countably many w.

*Proof.* δ(z_1) = 1 − td(z_1) ≤ 1 always; apply C1. If z_1 ≠ 0, Hermite–Lindemann gives td(z_1) ≥ 1 (z_1 and e^{z_1} are not both algebraic), so td(z_1, w) = td(z_1) + 2 ≥ 3 off a countable set. ∎

**Corollary C3.** For every n, E_n meets {z'} × C in a countable set whenever td(z') ≥ n − 2; in particular over every z' ∈ L_{n−1} satisfying SC, e.g. every Q-linearly independent z' ∈ Q̄^{n−1} (Lindemann–Weierstrass gives td = n − 1).

**Corollary C4 (what the fibre theorem does with e and π).** Take z' = (1, iπ). Then td(z') = trdeg_Q Q(e, π) ∈ {1, 2} (it is ≥ 1 because π is transcendental; whether it is 2 is the open problem of the algebraic independence of e and π). Theorem C gives, for all but countably many w,

  td(1, iπ, w) = trdeg_Q Q(e, π) + 2 ∈ {3, 4},

so SC holds at (1, iπ, w) for cocountably many w — but the exact value is the unknown quantity plus 2. **The fibre theorem transports the defect exactly; it never decides it.** This is the e+π test for this package, passed in the strongest form: the conclusion is compatible with both answers.

**Measurability.** E_n = L_n ∩ ⋂_{S} ⋃_{P} Z_S(P), where S runs over the n-element subsets of the 2n coordinate functions (z, e^z), P over nonzero polynomials in Q[X_S], and Z_S(P) is the zero set of P evaluated at the coordinates in S (td < n iff every n of the 2n numbers are dependent). So E_n is a Borel set (an F_σ intersected with the G_δ set L_n), contained in N_n(Q); hence null, meagre, and dim_H E_n ≤ 2n − 2.

## 5. Theorem D — the genericity barrier

**Theorem D.** Let S ⊂ C^n be any countable set of points (for instance all points whose coordinates are computable, or definable in a fixed countable language). Let K_S be the field generated over Q by all coordinates of points of S and their exponentials; K_S is countable. Then:
1. every s ∈ S lies in N_n(K_S) (td_{K_S}(s) = 0 < 2n), hence in the exceptional set of Theorem A, of Theorem B for every family A through s, and of Theorem C for every prefix — relative to K_S;
2. relative to Q, s ∉ N_n(Q) is the statement that the 2n numbers s, e^s are algebraically independent, which implies SC at s and is strictly stronger whenever s ∈ L_n.

Consequently no statement of the form "SC (or more) holds at very general / cocountably many / almost all points relative to a countable field" can, by itself, establish SC at a prescribed point: one can always enlarge the countable field to contain the point, and the conclusion then excludes it.

*Proof.* (1) All coordinates of s and of e^s lie in K_S, so K_S(s, e^s) = K_S. (2) td_Q(s) = 2n implies δ(s) = −n ≤ 0. If s ∈ L_n, SC at s requires only td ≥ n, which is weaker than td = 2n. ∎

*Remark (what this does not say).* Theorem D does not say that SC fails anywhere. It says that genericity arguments — measure, category, Ax-type functional transcendence specialised at very general points — reach exactly the points about which they are given no information. Transcendence results about named numbers (Lindemann–Weierstrass, Gelfond–Schneider, Baker, Nesterenko) use arithmetic input (heights, auxiliary polynomials, zero estimates) that genericity does not supply. The density-one theorem for log n and n^β (arXiv 2612.00773) is a genuinely arithmetic analogue of Theorem C over the integers and relies on Baker–Waldschmidt–Diaz lower bounds, not on genericity.

## 6. Self-check against the transcendence test

- e + π, eπ, e^e, π^e, log 2 · log 3: none is a very general value; each is a value at a point all of whose coordinates lie in a countable field fixed in advance (Theorem D), so nothing here bears on them. Corollary C4 shows explicitly that the e, π question survives the fibre theorem unchanged.
- Consistency with known theorems: Theorem A says almost every tuple has full transcendence degree, consistent with Lindemann–Weierstrass (algebraic tuples have td exactly n, and Q̄^n ⊂ N_n(Q) as required by part 3).
- No statement here would also prove an open problem: every conclusion is about points outside a countable union of analytic sets determined by countably many polynomials, and every specific number lies inside such a union for a suitable countable field.
