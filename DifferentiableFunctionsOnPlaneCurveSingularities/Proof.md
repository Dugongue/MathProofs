# C^k functions on arbitrary plane curve singularities: a divided-difference criterion and decidability of Hilbert's tenth problem

Status: written proof, not independently audited.

Throughout, 0 ≤ k < ∞ is fixed. Q^rc is the field of real algebraic numbers. For a closed set X ⊂ R², C^k(X) is the ring of restrictions to X of C^k functions on R². For closed X this equals the ring of functions that are locally restrictions of C^k germs (partition of unity). H10(R) asks whether a polynomial system P(x, y, w) = 0 with integer coefficients has a solution w ∈ R^m; the coordinates x, y serve as constants.

## 0. Results

- **Theorem 1 (divided-difference criterion).** At any point a of a plane real algebraic curve X, in linear coordinates where the y-axis is not tangent to X at a, a function g on X that is semialgebraic on each half-branch is a C^k restriction near a iff there is a polynomial T(x, y) of degree ≤ k with T(a) = g(a) such that, on each side of a, every divided difference of g − T across j + 1 ≤ k + 1 of the half-branches over that side is o(|x|^{k−j}). Necessity holds for every g.
- **Theorem 2 (germs).** For every point a of a plane real algebraic curve X over Q^rc, H10 for the ring of C^k germs on X at a is decidable. Every solvable system has a solution that is semialgebraic on each half-branch.
- **Theorem 3 (global).** For every plane real algebraic curve X over Q^rc and every 1 ≤ k < ∞, H10(C^k(X)) is decidable.

Theorem 1 handles all singularities at once: ordinary points, A_n points, the E₆ point y³ = x⁴, y³ = x⁵, three or more mutually tangent smooth branches, and so on. It needs no normal form. At a double point it is equivalent to the even/odd trace criterion of the folder `DifferentiableFunctionsOnCuspsAndTacnodes`.

## 1. Set-up

Let a = 0 be a point of X = {f = 0}, f ∈ Q^rc[x, y] reduced, and assume the y-axis is not in the tangent cone of X at 0. (A rational linear change of coordinates achieves this; C^k(R²) and polynomials of degree ≤ k are invariant under it.)

**Half-branches.** There are ε, C₀ > 0 such that X ∩ {|x| < ε, |y| < ε} ⊂ {|y| ≤ C₀|x|}. For a side σ ∈ {+1, −1}, the points of X with 0 < σx < ε (and |y| < ε) are the graphs of r_σ ≥ 0 semialgebraic functions

  ψ_1 < ψ_2 < … < ψ_{r_σ}  on (0 < σx < ε),

each a convergent Puiseux series in t := |x| with all exponents ≥ 1 (they are the real roots of the Weierstrass polynomial of f in y, and |ψ_m| ≤ C₀t). They are pairwise distinct for small t because f is reduced. Consequently, for all c ≥ 0,

  |ψ_m^{(c)}(x)| ≤ C t^{1−c}.   (1.1)

**Contact orders.** For m ≠ l put λ_{ml} := ord_t(ψ_m − ψ_l) ∈ Q, λ_{ml} ≥ 1, and λ_{mm} := +∞. Then c t^{λ_{ml}} ≤ |ψ_m − ψ_l| ≤ C t^{λ_{ml}} for small t, and λ is an ultrametric valuation:

  λ_{ml} ≥ min(λ_{mp}, λ_{pl}), with equality when λ_{mp} ≠ λ_{pl}.   (1.2)

**Puiseux functions.** A function g on X near 0 is *Puiseux* if each g_m(x) := g(x, ψ_m(x)) is a convergent Puiseux series in t. Every function semialgebraic on the half-branches is Puiseux. If ψ is Puiseux and ψ = o(t^ρ), then the smallest exponent s of ψ exceeds ρ and |ψ^{(e)}| ≤ C t^{s−e} for every e (termwise differentiation).

**Divided differences.** For a set S of half-branches over side σ and a function g on X, [S]g(x) denotes the divided difference of the values g_m(x), m ∈ S, at the distinct nodes ψ_m(x), m ∈ S. It is symmetric in S, [{m}]g = g_m, and

  [U]g = ([U∖{a}]g − [U∖{b}]g)/(ψ_b − ψ_a)  for a ≠ b in U.   (1.3)

Divided differences of Puiseux functions are Puiseux.

**Theorem 1.** Let g be a function on X near 0.

(⇒) If g = F|_X near 0 with F ∈ C^k(R²), let T be the Taylor polynomial of F of order k at 0. Then T(0) = g(0), and for every side σ and every set S of half-branches over σ with |S| = j + 1 ≤ k + 1,

  [S](g − T)(x) = o(|x|^{k−j})  as σx → 0⁺.   (1.4)

(⇐) If g is Puiseux and there is a polynomial T of degree ≤ k with T(0) = g(0) satisfying (1.4) for all σ and all S with |S| ≤ k + 1, then g = F|_X near 0 for some F ∈ C^k(R²).

Vector-valued g are treated componentwise.

## 2. Proof of necessity

Put G := F − T. Then G ∈ C^k and all partial derivatives of G of order ≤ k vanish at 0. Fix S with |S| = j + 1 ≤ k + 1 and x on side σ. The nodes ψ_m(x), m ∈ S, are distinct reals in [−C₀t, C₀t], and y ↦ G(x, y) is C^k with k ≥ j. By the mean value theorem for divided differences,

  [S]G(x) = ∂_y^j G(x, ξ)/j!  for some ξ with |ξ| ≤ C₀t.

The function ∂_y^jG is C^{k−j} and its (k−j)-jet at 0 vanishes, so ∂_y^jG(z) = o(|z|^{k−j}). With |(x, ξ)| ≤ (1 + C₀)t this gives [S]G = o(t^{k−j}). Since [S]G = [S](g − T) on X, (1.4) follows. T(0) = F(0) = g(0). ∎

## 3. Proof of sufficiency

Put g̃ := g − T|_X. It suffices to find a C^k function O with O|_X = g̃ near 0, then F := T + O. We construct a Whitney field of order k on A := X ∩ B̄_ρ (ρ small) that vanishes at 0 and whose order-0 part is g̃, and apply Whitney's extension theorem.

Fix a side σ, write r := r_σ, q := min(r, k + 1), and let

  Γ := {0 < σx < ε′, |y| ≤ 2C₀ σx},

a convex open sector containing the half-branches. All constants below are uniform on Γ.

### 3.1 Interpolants

For a set S of q half-branches over σ, let φ_S(x, y) be the interpolation polynomial in y of degree < q through the values g̃_m(x) at the nodes ψ_m(x), m ∈ S. In Newton form, with S = {m_0, …, m_{q−1}},

  φ_S = Σ_{j<q} δ_{S,j}(x) π_{S,j}(x, y),  δ_{S,j} := [{m_0,…,m_j}]g̃,  π_{S,j} := ∏_{i<j}(y − ψ_{m_i}(x)).

**Lemma 3.1.** There is s > k such that |∂^γ φ_S| ≤ C t^{s−|γ|} on Γ for all |γ| ≤ k + 1 and all S.

*Proof.* By (1.4), δ_{S,j} is Puiseux and o(t^{k−j}), so |δ_{S,j}^{(e)}| ≤ C t^{s_j−e} with s_j > k − j. Each factor y − ψ_{m_i}(x) of π_{S,j} is O(t) on Γ; its ∂_y is 1, its mixed derivatives vanish, and its ∂_x^c is O(t^{1−c}) by (1.1). By Leibniz, ∂^γ π_{S,j} = O(t^{j−|γ|}) on Γ. Hence ∂^γ(δ_{S,j}π_{S,j}) = O(t^{s_j + j − |γ|}). Take s := min_j(s_j + j) > k. ∎

**Lemma 3.2 (swap).** Let S, S′ be sets of q = k + 1 half-branches with S′ = (S ∖ {a}) ∪ {b}. Then

  φ_{S′} − φ_S = c(x) ∏_{m∈S∩S′}(y − ψ_m(x)),  c := [S′]g̃ − [S]g̃,

and |c^{(e)}| ≤ C t^{s′−e} for some s′ > 0.

*Proof.* Let U := S ∪ {b}. The Newton form gives φ_U − φ_S = [U]g̃ ∏_{m∈S}(y − ψ_m) and φ_U − φ_{S′} = [U]g̃ ∏_{m∈S′}(y − ψ_m). Subtracting, φ_{S′} − φ_S = [U]g̃ (ψ_b − ψ_a) ∏_{S∩S′}(y − ψ_m), and [U]g̃ (ψ_b − ψ_a) = [S′]g̃ − [S]g̃ by (1.3). The divided differences [S]g̃, [S′]g̃ have order k, so they are Puiseux and o(1) by (1.4). ∎

### 3.2 Choice of node sets

For a half-branch i over σ, order the half-branches m by decreasing λ_{im}, breaking ties by the index m. Let N(i) be the first q of them. Thus i ∈ N(i), and N(i) consists of all half-branches if r ≤ k + 1.

**Lemma 3.3.** Let i ≠ l and B := {m : λ_{lm} ≥ λ_{il}}. Then B = {m : λ_{im} ≥ λ_{il}}, and:
- if |B| < q, then N(i) = N(l);
- if |B| ≥ q, then N(i) ∪ N(l) ⊂ B.

*Proof.* By (1.2), λ_{lm} ≥ λ_{il} iff λ_{im} ≥ λ_{il}, and for m ∉ B we have λ_{im} = λ_{lm} < λ_{il}. In both orderings the elements of B precede all elements outside B. If |B| ≥ q, both N(i) and N(l) lie in B. If |B| < q, both contain B, and the remaining q − |B| elements are the first ones outside B in an order that is the same for i and l, since λ_{im} = λ_{lm} there. ∎

### 3.3 The Whitney field

For P = (x, ψ_i(x)) ∈ A, x ≠ 0, let J_P be the Taylor polynomial of order k at P of φ_{N(i)} (built on the side of x). Let J_0 := 0. Then J_P(P) = g̃(P) because i ∈ N(i), and J_0(0) = 0 = g̃(0). The field Φ_α(P) := ∂^α J_P(P), |α| ≤ k, is a Whitney field of class C^k on A once we show

  R_α(P, Q) := ∂^α(J_Q − J_P)(Q) = o(|P − Q|^{k−|α|})  uniformly as |P − Q| → 0 in A.   (3.1)

Let d := |P − Q|, t := |x_P|, u := |x_Q|, M := max(t, u). Lemma 3.1 gives |∂^α J_P(P)| ≤ C t^{s−|α|}, so each Φ_α is continuous at 0.

**Case A: |x_Q − x_P| > t/2 (this includes P = 0, Q = 0, and opposite sides).** Then u ≤ t + |x_Q − x_P| < 3|x_Q − x_P| and t < 2|x_Q − x_P|, so M ≤ 3|x_Q − x_P| ≤ 3d. Also d ≤ |x_P| + |x_Q| + |y_P| + |y_Q| ≤ C M. Expanding J_P at P,

  |R_α| ≤ |Φ_α(Q)| + Σ_{|β|≤k−|α|} |Φ_{α+β}(P)| d^{|β|}/β! ≤ C M^{s−|α|} + C Σ M^{s−|α|−|β|} M^{|β|} ≤ C M^{s−|α|},

so |R_α|/d^{k−|α|} ≤ C M^{s−k} → 0, because s > k and M ≤ 3d.

**Case B: |x_Q − x_P| ≤ t/2.** Then x_P, x_Q are on the same side, t/2 ≤ u ≤ 3t/2, and the segment [P, Q] lies in Γ (Γ is convex) inside {|x| ≥ t/2}. Also d ≤ |x_Q − x_P| + |y_P| + |y_Q| ≤ C t. Let P lie on branch i and Q on branch l. Write

  R_α = ∂^α(J_Q − T_Q φ_{N(i)})(Q) + ∂^α(T_Q φ_{N(i)} − J_P)(Q),

where T_Q denotes the order-k Taylor polynomial at Q.

*Second term.* J_P = T_P φ_{N(i)}, so this is the Taylor remainder of ∂^αφ_{N(i)} between P and Q. By Lemma 3.1 on the segment,

  |∂^α(T_Q φ_{N(i)} − T_P φ_{N(i)})(Q)| ≤ C d^{k+1−|α|} t^{s−k−1} ≤ C d^{k−|α|} t^{s−k}.

*First term.* It equals ∂^α(φ_{N(l)} − φ_{N(i)})(Q). If i = l, or if N(i) = N(l), it is 0. Otherwise i ≠ l and, by Lemma 3.3, N(i), N(l) ⊂ B with |B| ≥ q = k + 1. Pass from N(i) to N(l) by at most k + 1 swaps, each replacing one element of N(i) ∖ N(l) by one of N(l) ∖ N(i). Every intermediate set lies in B. By Lemma 3.2, each step changes φ by c(x)Π(x, y), with Π a product of k factors y − ψ_m(x), m ∈ B.

We bound ∂^α(cΠ)(Q). First, d is at least comparable to the branch distance:

  c₁ t^{λ_{il}} ≤ |ψ_i(x_Q) − ψ_l(x_Q)| ≤ |ψ_i(x_Q) − ψ_i(x_P)| + |y_P − y_Q| ≤ C|x_Q − x_P| + d ≤ C d.

For m ∈ B, λ_{lm} ≥ λ_{il}, so the value at Q of each factor is

  |ψ_l(x_Q) − ψ_m(x_Q)| ≤ C t^{λ_{lm}} ≤ C t^{λ_{il}} ≤ C d.

Expand ∂^α(cΠ) by Leibniz. A typical term:
- puts e derivatives (all in x) on c, giving C t^{s′−e};
- puts the remaining |α| − e derivatives on p ≤ |α| − e of the factors, giving at most ∏ C t^{1−c_i} with Σc_i = |α| − e by (1.1), a ∂_y contributing a constant;
- leaves the other k − p factors underived, each ≤ C d at Q.

Hence the term is at most

  C t^{s′−e} · t^{p−(|α|−e)} · d^{k−p} = C t^{s′} t^{p−|α|} d^{k−p} ≤ C t^{s′} d^{k−|α|},

using p ≤ |α| and t ≥ d/C. So |∂^α(φ_{N(l)} − φ_{N(i)})(Q)| ≤ C t^{s′} d^{k−|α|}.

Altogether, in Case B, |R_α|/d^{k−|α|} ≤ C(t^{s−k} + t^{s′}).

**Uniformity.** Let |P − Q| → 0. In Case A the bound C M^{s−k} → 0 since M ≤ 3d. In Case B with t → 0 the bound tends to 0. In Case B with t ≥ t₀ > 0:
- if P, Q are on different half-branches, then d ≥ c(t₀) > 0, so this does not occur in the limit;
- if they are on the same half-branch, the first term vanishes and the second is ≤ C d · t₀^{s−k−1} → 0.

So (3.1) holds and (Φ_α) is a Whitney field of class C^k on the compact set A. Whitney's extension theorem gives O ∈ C^k(R²) with ∂^αO = Φ_α on A. In particular O|_A = g̃. ∎

**Remarks.**
1. k = 0: the criterion says g is continuous at 0. At an ordinary point (smooth branches, distinct tangents), all contact orders equal 1 and (1.4) is the usual condition "equal k-jets of g along the branches, fitting one Taylor polynomial".
2. At a double point the two half-branches over a side are ψ_± = φ ± β, and (1.4) for S = {+, −} says ((g − T)_+ − (g − T)_−)/(2β) = o(t^{k−1}). Together with the one-branch conditions, this is equivalent to the even/odd criterion of `DifferentiableFunctionsOnCuspsAndTacnodes`.
3. Example, E₆ point y³ = x⁴. There is one real half-branch per side, ψ = x^{4/3} (real cube root), so r = 1 and the criterion reads: g(x, x^{4/3}) − T(x, x^{4/3}) = o(|x|^k) for some T of degree ≤ k. The function |x|^{5/3} on X is C¹ (T = 0) but not C²: the monomials of degree ≤ 2 restrict to exponents 0, 1, 4/3, 2, 7/3, 8/3, so 5/3 cannot be matched. The function |x|^{2/3} on X is not C¹. The same bookkeeping works for y³ = x⁵ (ψ = x^{5/3}).
4. Example, three tangent branches y(y − x²)(y + x²) = 0. Take g = 0, 0, x³ on y = −x², 0, x². It is C¹ with T = 0: the values are o(t), and the two-branch differences are x and x/2, both o(1). It is not C²: for any T of degree ≤ 2, the three-branch divided difference of T is ∂_y²T/2, a constant, while that of g is (x − 0)/(2x²) = 1/(2x), which is unbounded. This is invisible to every jet test at 0 and to every pairwise test.

## 4. Theorem 2 (germs)

**Theorem 2.** Let a be a point of a plane real algebraic curve X over Q^rc. There is an algorithm deciding, for P(x, y, w) ∈ Z[x, y, w_1..w_m], whether there is a germ w at a of a map X → R^m, the restriction of a C^k germ on R², with P(·, w) ≡ 0 on X near a. If there is one, there is one that is semialgebraic on each half-branch.

*Proof.*
1. *Data.* Compute a rational linear change making the y-axis non-tangent, then ε, C₀, and the semialgebraic half-branches ψ_m^σ over each side, all over Q^rc. If no side carries a half-branch, a is isolated and the answer is "yes" iff P(a, w) = 0 has a real solution.
2. *Fibres.* Let V := {(z, w) : z ∈ X, P(z, w) = 0} (closed) and V_z its fibre. For x on side σ, let W_σ(x) := ∏_m V_{(x, ψ_m(x))} ⊂ (R^m)^{r_σ}. For T ∈ (R[x, y]_{≤k})^m and p = (p_m) ∈ W_σ(x), set

     Λ(x; T, p) := max over components and over S with |S| = j + 1 ≤ k + 1 of |[S](p − T)| / |x|^{k−j},

   where [S](p − T) is the divided difference of the numbers p_m − T(x, ψ_m(x)) at the nodes ψ_m(x). Put μ_σ(x; T) := inf_{p∈W_σ(x)} Λ.
3. *Criterion.* A solution germ exists iff there is T with P(a, T(a)) = 0 such that μ_σ(x; T) → 0 as σx → 0⁺ for every side σ.
   - *Necessity.* Apply Theorem 1 (⇒) to a solution w and p_m := w(x, ψ_m(x)) ∈ W_σ(x). Also T(a) = w(a) ∈ V_a.
   - *Sufficiency.* For fixed x with 0 < σx < ε, W_σ(x) is closed and non-empty (since μ_σ < ∞ for small x). Λ(x; T, ·) is continuous and coercive, because the |S| = 1 terms are |p_m − T(x, ψ_m)|/|x|^k. So the minimum is attained. By semialgebraic choice there is a semialgebraic minimiser p^σ(x).
   - Define w := p^σ_m(x) at (x, ψ_m(x)) and w(a) := T(a). Then w is Puiseux on each half-branch, w(a) ∈ V_a, and Λ(x; T, p^σ(x)) = μ_σ(x) → 0, which is (1.4) componentwise. Theorem 1 (⇐) shows that w is a C^k germ. It solves the system.
4. *Decidability.* The criterion reads

     ∃T [P(a, T(a)) = 0 ∧ ∀η > 0 ∃ε′ > 0 ∀σ ∀x (0 < σx < ε′ ⇒ ∃p ∈ W_σ(x) Λ(x; T, p) ≤ η)].

   This is a first-order sentence over Q^rc with semialgebraic data computed from X and P. The number of half-branches per side is fixed and computed. Tarski–Seidenberg decides it. ∎

## 5. Theorem 3 (global)

**Theorem 3.** For every plane real algebraic curve X over Q^rc and every 1 ≤ k < ∞, H10(C^k(X)) is decidable.

*Proof.* This is the proof of Theorem C of `DifferentiableFunctionsOnCuspsAndTacnodes`, with Theorem 2 above at every singular point in place of the double-point test. We use the framework of Theorem 5 of `RealFunctionRingsDimensionDichotomy`:
- a computable graph structure on X whose vertices include the singular points and whose edges are Nash arcs;
- the finitely many connected components C_e of V over each arc;
- the one-sided k-jet sets of `RealFunctionRingsOneVariable` (Lemma 5.1);
- the flexibility Lemma 5.4 there, which joins semialgebraic germs lying in one stratum of a component over an arc by a C^∞ section.

*Criterion.* V has a C^k section over X iff there is a choice of components C_e (one per arc) such that:
1. at every nonsingular vertex, the one-sided k-jet sets of the two adjacent components meet;
2. at every singular vertex a, the condition of Theorem 2 holds with V_{(x, ψ_m(x))} replaced by the fibre of the component chosen on the arc containing the half-branch ψ_m near a;
3. isolated points have non-empty fibres.

*Necessity.* A C^k section is continuous, so over each arc it lies in one component. Condition 2 follows from Theorem 1 (⇒), as in Theorem 2.

*Sufficiency.*
- At a singular vertex, the argmin construction of Theorem 2, run inside the chosen components (closed sets), gives semialgebraic half-sections. After shrinking, each lies in a single stratum and is Nash, and together they form a C^k germ by Theorem 1 (⇐).
- At nonsingular vertices, use Lemma 5.1.
- Along each arc, join the germs at its two ends inside the chosen component by Lemma 5.4.
- The resulting section is locally a C^k restriction everywhere. It is a global element of C^k(X) by a partition of unity, X being closed.

*Decidability.* The component choices are finitely many and each condition is a first-order sentence over Q^rc. ∎

Theorem 3 removes the restriction to ordinary and double points in `DifferentiableFunctionsOnCuspsAndTacnodes`. It covers y³ = x⁴, y³ = x⁵, y(y − x²)(y + x²) = 0 and every other plane curve singularity. The case k = 0 (continuous functions) is in the earlier folders. The case k = ∞ is not addressed here.

## 6. Space curves: the planar-projection route fails

A natural reduction projects a space curve to a plane. It does not preserve C^k rings for k ≥ 2.

Let X ⊂ R³ be the union of the three smooth curves (x, 0, 0), (x, x², 0), (x, 0, x²). Let π(x, y, z) := (x, αx + βy + γz) be any linear projection keeping x that is injective on X near 0. Injectivity forces β, γ, β − γ ≠ 0. The image consists of the three branches y = αx, αx + βx², αx + γx². The function h := z is C^∞ on X. But h∘π^{−1} takes the values 0, 0, x² on these branches, and its second divided difference across them is

  ([αx + βx², αx + γx²]h − [αx, αx + βx²]h)/(γx²) = (1/(γ − β) − 0)/(γx²),

which is unbounded. By Theorem 1 (⇒) with k = 2 (subtracting T changes it by a bounded amount), h∘π^{−1} ∉ C²(π(X)). So C^k(X) ≠ π^*C^k(π(X)), and space curves need a genuinely multivariate interpolation scheme. This case remains open.

## 7. Inputs

- H. Whitney, *Analytic extensions of differentiable functions defined in closed sets*, Trans. AMS 36 (1934): the extension theorem for Whitney fields.
- Mean value theorem for divided differences; Newton interpolation (standard).
- Bochnak–Coste–Roy, *Real Algebraic Geometry*: Puiseux expansions of semialgebraic germs, semialgebraic choice, Tarski–Seidenberg.
- Weierstrass preparation for Nash germs, only to see that the half-branches are graphs y = ψ_m(x) with Puiseux ψ_m.
- For Theorem 3: the folders `RealFunctionRingsDimensionDichotomy` (Theorem 5, graph structure), `RealFunctionRingsOneVariable` (Lemmas 5.1, 5.4), `DifferentiableFunctionsOnCuspsAndTacnodes` (Theorem C).
- Context, not used: E. Bierstone, P. Milman and W. Pawłucki, *Higher-order tangents and Fefferman's paper on Whitney's extension problem*, Ann. of Math. 164 (2006), a general criterion for subanalytic sets via iterated limits of finite differences. C. Fefferman, *Whitney's extension problem for C^m*, Ann. of Math. 164 (2006). E. Bierstone and J.-B. Campesato, arXiv:2610.07210.

## 8. Weakest steps

1. Case B, first term: the claim that all swap steps stay inside the ultrametric ball B. This rests on Lemma 3.3 and the comparison d ≳ t^{λ_{il}}.
2. Uniformity of (3.1) near points of X ∖ {0} close to 0. This is handled by the explicit t-dependent bounds but checked once.
3. Theorem 3 inherits the written-proof status of the companion curve framework.
