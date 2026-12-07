# Exponentials, torus fibres and rigidity over entire functions: proofs

## 0. Setting

O = O(C) is the ring of entire functions of z, M its fraction field (meromorphic functions), K = C(z) ⊂ M. A system is a finite set S ⊂ Q̄[z][x_1, …, x_n] (or Z[z][…]); a solution is a point of O^n. A set D ⊆ O^k is *Diophantine* if D = { x : ∃ y ∈ O^l, S(x, y) = 0 } for a system S; the pairs (x, y) are the *witnesses*.

For f ∈ M with finitely many zeros and poles we write f = R e^h with R ∈ K, h ∈ O (Weierstrass). Such f are called *K-units*.

Two facts used throughout.

**(F1) K is algebraically closed in M.** (A meromorphic function algebraic over K has a convergent Puiseux expansion at ∞, single-valued, hence is meromorphic at ∞, hence rational.) This is Lemma 0.1(b) of the companion package EntireSolutionsOfTranscendenceDegreeOne.

**(F2) Borel's theorem with rational coefficients.** If A_1, …, A_p ∈ K and g_1, …, g_p ∈ O with g_i − g_j non-constant for i ≠ j, and Σ A_j e^{g_j} ≡ 0, then all A_j ≡ 0.
This is Borel's theorem (1897) in its small-function form: rational functions have Nevanlinna characteristic O(log r), whereas e^{g} with g non-constant has characteristic growing faster than any multiple of log r, so rational functions are small with respect to all e^{g_i − g_j}. See e.g. C.-C. Yang and H.-X. Yi, *Uniqueness Theory of Meromorphic Functions* (2003), Chapter 1. Cited, not reproved.

## 1. Constants, evaluation, divisibility, and the exponential criterion

**Lemma 1.1.** The following are Diophantine in O with coefficients in Z[z]:
(a) the set C of constants;
(b) for a Diophantine set A ⊆ C of constants, the relation { (f, a, c) : a ∈ A, f(a) = c };
(c) divisibility { (f, g) : f | g in O }.

*Proof.* (a) x ∈ C iff ∃ y: y^2 = x^5 + 1 (or y^2 = x^3 + 1). An entire solution maps C into an affine curve of genus ≥ 1 with at least one puncture, which is Brody hyperbolic, so it is constant (little Picard after lifting to the universal cover); constants have constant square roots. This is the standard argument (used by Pasten, arXiv 2406.12791, and in the companion package PellEquationsOverEntireFunctions). (b) f(a) = c iff c ∈ C and ∃ q: f − c = (z − a) q. (c) ∃ q: g = f q. ∎

Let

    E := { (c, e^{cz}) : c ∈ C } ⊂ O^2.

**Theorem 1 (exponential criterion).** If E is Diophantine in O with coefficients in Z[z], then Z is Diophantine in O, and H10 over O with coefficients in Z[z] (language {0, 1, +, ·, z}) is undecidable. The same holds if the graph { (h, e^h) : h ∈ O } of the exponential map is Diophantine.

*Proof.* Claim:

    Z = { c ∈ C : ∃ u, e, q ∈ O : (c, u) ∈ E, (1, e) ∈ E, u − 1 = (e − 1) q }.

Here e = e^z and u = e^{cz}. The zeros of e^z − 1 are the points 2πik, k ∈ Z, all simple. So (e^z − 1) | (e^{cz} − 1) in O iff e^{cz} − 1 vanishes at every 2πik, i.e. iff e^{2πikc} = 1 for all k ∈ Z, i.e. (taking k = 1) iff c ∈ Z. The quotient is then entire, since every zero of the divisor is simple. So Z is Diophantine (Lemma 1.1(a) supplies the constant condition). Then any Diophantine equation P(n_1, …, n_r) = 0 over Z is equivalent to: ∃ n_i ∈ O with n_i ∈ Z and P(n) = 0. By the Davis–Putnam–Robinson–Matiyasevich theorem the problem is undecidable.
For the second statement: (c, u) ∈ E iff c ∈ C and (cz, u) lies in the graph. ∎

**Remark.** The criterion uses divisibility in O as an infinite conjunction of evaluations, one at each zero of e^z − 1. This is the one tool that O has and the companion analyses of the Pell route lack: the Pell winding numbers are invisible to evaluation and to divisibility (PellEquationsOverEntireFunctions, Theorems 8–9) because the solution group contains the divisible factor exp(wO). The set E has no such factor: each c gives exactly one function. Section 3 shows that this rigidity is exactly what the familiar witness types cannot produce.

## 2. Zariski closures of K-units: monomial cosets

Let t = (t_1, …, t_N) be K-units, t_i = R_i e^{h_i}. Put

    M_t := { m ∈ Z^N : t^m ∈ K },    W_t := { τ ∈ G_m^N : τ^m = t^m for all m ∈ M_t }  (over K).

**Lemma 2.1.** (a) m ∈ M_t iff m·h := Σ m_i h_i is constant.
(b) M_t is saturated: if n m ∈ M_t with n ≥ 1 then m ∈ M_t.
(c) W_t is a coset t·H_t of the subtorus H_t = { τ : τ^m = 1, m ∈ M_t }, which is connected; W_t is geometrically irreducible over K.

*Proof.* (a) t^m = R^m e^{m·h}; it lies in K iff e^{m·h} ∈ K; a zero-free entire function that is rational is constant. (b) If (t^m)^n ∈ K then t^m ∈ M is algebraic over K, so t^m ∈ K by (F1). (c) A subtorus defined by a saturated lattice is connected; a coset of a connected torus is geometrically irreducible (and is defined over K because the values t^m lie in K). ∎

**Theorem 2 (closure is a monomial coset).** The Zariski closure of the point t over K is W_t. Equivalently: a Laurent polynomial P ∈ K[τ^{±1}] vanishes at τ = t iff it vanishes on W_t.

*Proof.* "If" is clear since t ∈ W_t. Conversely let P = Σ_m c_m τ^m with P(t) = 0. Group the exponents m in the support into classes modulo M_t. For two exponents in different classes, (m − m')·h is non-constant (Lemma 2.1(a)). Choose a representative m_0 in each class. For m in the class of m_0, e^{m·h} = κ_m e^{m_0·h} with κ_m ∈ C^*. So

    0 = P(t) = Σ_{classes} A_{[m_0]} e^{m_0·h},    A_{[m_0]} := Σ_{m ∈ [m_0]} c_m R^m κ_m ∈ K,

and the exponents m_0·h of different classes differ by non-constant functions. By (F2) every A_{[m_0]} = 0, i.e. Σ_{m ∈ [m_0]} c_m t^m = 0 for each class. On W_t, for m in the class, τ^m = τ^{m_0} τ^{m − m_0} = τ^{m_0} t^{m − m_0}, hence Σ_{m ∈ [m_0]} c_m τ^m = τ^{m_0} t^{−m_0} Σ_{m ∈ [m_0]} c_m t^m = 0. Summing over classes, P vanishes on W_t. ∎

This is the moving-coefficient (rational coefficients) form of the classical theorems of Borel and Green on holomorphic curves in algebraic tori (Green, Amer. J. Math. 1975: the Zariski closure of an entire curve in (C^*)^N is a translate of a subtorus).

**Corollary 3 (unit systems collapse to constants).** Let S ⊂ Q̄[z][u_1, …, u_N] and require each u_i to be a unit of O (add u_i v_i = 1). Then S has a solution in units of O iff it has a solution in Q̄^*. Hence H10 over O for systems all of whose unknowns are constrained to be units is decidable, in every fibre dimension.

*Proof.* A unit solution is t = (e^{h_1}, …, e^{h_N}), R = 1, so t^m ∈ K means t^m ∈ C^* (Lemma 2.1(a)). W_t is defined by τ^m = γ(m) with γ: M_t → C^* a homomorphism; since C^* is divisible, γ extends to Z^N, giving c ∈ (C^*)^N with c^m = γ(m) on M_t, i.e. c ∈ W_t. By Theorem 2, S(z, c) = 0 identically in z. Expanding in powers of z, c is a C-point of a variety defined over Q̄, so it has a Q̄-point (Nullstellensatz), with nonzero coordinates by the v_i-equations. Conversely constants are units. Solvability over Q̄^* is decidable. ∎

Examples covered: fibres which are complements of hyperplanes, e.g. the unit equation u_1 + u_2 + u_3 = 1 (P^2 minus four lines, a surface fibre), any product of split tori with polynomial coupling, norm-type equations whose norm splits over K. All have entire solutions only when they have constant ones.

## 3. Rigidity needs dimension two and non-torus witnesses

**Definition.** D ⊆ O^k is *finitely determined* if there are a finite set Σ ⊂ C and N ≥ 0 such that two elements of D with the same N-jets at all points of Σ coincide.

E is finitely determined (Σ = {0}, N = 0: the first coordinate c is the constant c(0), and it determines e^{cz}). So is the polynomial Pell set, and so is any set of the form { (c, φ_c) } with φ_c determined by c.

A witness (x, y) is of *monomial type* if there are K-units t_1, …, t_N and Laurent polynomials Φ ∈ K[τ^{±1}]^{k+l} with (x, y) = Φ(t). (All torus-coordinate witnesses are of this type: Pell solutions for split d, products of split tori, unit equations; also line-type coordinates after composing with a unit, see Theorem 4(b).)

**Theorem 4 (non-rigidity of low witnesses).** Let D be defined by S, and (x, y) a witness with x ∉ K^k (some coordinate transcendental over K). Suppose either
(a) (x, y) is of monomial type; or
(b) trdeg_K K(x, y) = 1 and the Zariski closure of the witness is of line, split-torus or twisted-torus type in the sense of the companion classification.
Then for every finite Σ ⊂ C and N ≥ 0 there is x' ∈ D, x' ≠ x, with the same N-jets as x at every point of Σ. In particular D is not finitely determined.

*Proof.* (a) Let B ⊂ C be a finite set containing Σ, the poles of the coefficients of Φ, and the zeros and poles of the t_i. Let λ_1, …, λ_r ∈ Z^N be a basis of { λ : m·λ = 0 for all m ∈ M_t } (the cocharacters of H_t). For entire k_1, …, k_r put

    t'_i := t_i · exp( Σ_j λ_{j,i} k_j ),    (x', y') := Φ(t').

Then t'^m = t^m for m ∈ M_t, so t' ∈ W_t. Since S(Φ(τ)) ∈ K[τ^{±1}] vanishes at t, it vanishes on W_t (Theorem 2), so S(x', y') = 0 wherever defined. Choose k_j = ε_j ℓ with ε ∈ C^r and ℓ a polynomial vanishing to order N' at every point of B, with ℓ(z_1) = 1 for a point z_1 chosen below. Near b ∈ B, t'_i = t_i (1 + O((z − b)^{N'})), so Φ(t') − Φ(t) is O((z − b)^{N' − P_b}) where P_b bounds the pole orders at b of the monomials of Φ(t) (each a product of coefficients and powers of the t_i); taking N' ≥ max_b P_b + N + 1, (x', y') is holomorphic at B and has the same N-jets as (x, y) there. Off B everything is holomorphic. So (x', y') is an entire witness and x' ∈ D.
It remains to make x' ≠ x. Write the coordinate x_1 (say transcendental) as x_1(ε) = Φ_1(t·λ(e^{εℓ})) = Σ_{ν ∈ Z^r} C_ν e^{(ν·ε) ℓ} with C_ν ∈ M. Here ν = (m·λ_1, …, m·λ_r) for the monomial τ^m, and C_ν = Σ_{m ↦ ν} c_m t^m. Suppose C_ν ≡ 0 for all ν ≠ 0. Let F be an algebraic closure of M; it contains an algebraic closure K̄ of K. Since H_t is a connected torus with cocharacter basis λ, H_t(F) = { λ(s) : s ∈ (F^*)^r }, so W_t(F) = t·H_t(F) and Φ_1(t·λ(s)) = C_0 = x_1 for every s: Φ_1 takes the single value x_1 on W_t(F). W_t is a non-empty K-variety, so it has a point τ_0 ∈ W_t(K̄) ⊂ W_t(F), and x_1 = Φ_1(τ_0) ∈ K̄. So x_1 ∈ M is algebraic over K, hence in K by (F1), a contradiction. So some C_ν ≢ 0 with ν ≠ 0; choose z_1 ∉ B where all C_ν are holomorphic and that C_ν is nonzero, and the polynomial ℓ with ℓ(z_1) = 1. Then ε ↦ x_1(ε)(z_1) = Σ C_ν(z_1) e^{ν·ε} is a non-constant exponential polynomial on C^r, so some ε gives x'_1(z_1) ≠ x_1(z_1).
(b) Split torus: by the companion classification the coordinates are Laurent polynomials over K in one K-unit t, which is case (a). Line type: the coordinates are polynomials over K in one meromorphic function t with finitely many poles on the closure; replace t by t' = t + ε ℓ with ℓ as above, and argue as in (a) (now x_1(ε)(z_1) is a non-constant polynomial in ε). Twisted torus: the coordinates are σ-symmetric Laurent polynomials in f with coefficients rational on the double cover X (PellEquationsOverEntireFunctions, §4); replace f by f·e^{w ε ℓ} with ℓ as above. The jet-freedom argument of Lemma 3 there gives holomorphy and the jets, and x_1 is non-constant in ε at a generic point by the same algebraicity argument (a coordinate constant in f would be algebraic over K). ∎

**Corollary 5 (what a Diophantine definition of E must look like).** In any Diophantine definition of E, every witness (c, e^{cz}, y) with c ≠ 0 has trdeg_K K(e^{cz}, y) ≥ 2, is not of monomial type, and its Zariski closure is not of line or torus type. If moreover one assumes the big Picard theorem for families with hyperbolically embedded fibres in the form "entire sections of hyperbolic fibrations are algebraic", the closure is not of hyperbolic type either.

*Proof.* If a witness over (c, e^{cz}) were of one of the excluded kinds, Theorem 4 with Σ = {0}, N = 0 would give (c', u') ∈ E with c'(0) = c, hence c' = c, and u' ≠ e^{cz}, impossible. Trdeg 0 would make e^{cz} rational. Trdeg 1 closures are hyperbolic (excluded by the companion Theorem 1, unconditionally cited big Picard for curve families), line or torus type. The last sentence is the same argument for higher-dimensional hyperbolic closures, under the stated assumption. ∎

**Corollary 6 (no finitely determined transcendental set from tori).** No finitely determined Diophantine set containing a transcendental element can be defined using only monomial-type witnesses (split tori, unit equations, polynomial couplings of these, split Pell). In particular these cannot define E, the exponential graph, or any analogue of Denef's set { (n, x_n, y_n) } with transcendental members.

## 4. What remains

The remaining room for a Diophantine definition of E (and hence, by Theorem 1, for undecidability) is: witnesses of transcendence degree ≥ 2 whose Zariski closure over K is neither of monomial type nor hyperbolic. By the companion results it must also not be a twisted torus of rank one. The candidates are:

1. twisted tori of rank ≥ 2 (norm-one tori of non-split extensions of K) and their subvarieties: Theorem 2 needs Borel's theorem on a finite branched cover of C (algebroid functions); we expect the analogous coset statement and hence non-rigidity, but did not write it;
2. A^1-ruled fibres that are not products (Danielewski-type surfaces x y = p(z, w)), and fibres of log Kodaira dimension 0 or 1 that are not tori;
3. semi-abelian fibres minus divisors in non-isotrivial families, where log Bloch–Ochiai type theorems in families would be needed.

The criterion of Theorem 1 also shows what a positive answer must achieve: a single existential formula pinning down e^{cz} from c, i.e. Diophantine access to the derivation or to composition.

## Status

Cited, not reproved: Borel's theorem with small (rational) coefficients; little Picard; Weierstrass factorisation; Hilbert's Nullstellensatz; the DPRM theorem; the companion classification of transcendence-degree-one entire solutions (which cites the big Picard theorem for families of curves of genus ≥ 2) and the companion Pell jet-freedom lemma. Everything else is proved above.
