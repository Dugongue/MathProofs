# Proof complexity of bounded Manin bilinear systems

Written proof, not independently audited.

## 0. Setting

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p and use the notation of the feasible Manin package (FeasibleManinBilinearSystems, Proof.md, §0–§2): U = Z^m/rad_L, V = Z^n/rad_R, β the induced map, Aut(β), the adjoint ring and its centre C, a primitive idempotent e of C (Lemma 1.1 there), the constant N_B, and the system S_φ built from a 3-CNF φ (Construction 1.2 there). Fix N ≥ N_B.

**Locality of S_φ.** Every row of S_φ mentions at most a constant number L = L_B of unknowns: frame rows mention frame unknowns; the adjoint and centre rows of a ring variable X mention the unknowns of X and the frame; a gate mentions at most three ring variables and the frame; dummy rows mention one dummy and the frame. Every coefficient of S_φ is bounded by a constant depending only on B.

**Two propositional/algebraic encodings of "S_φ has no solution in [−N, N]".** Each unknown is a vector; write its coordinates as y_{w,k} (w an unknown, k a coordinate index).

- *Boolean encoding* Bool_N(S_φ). Boolean variables χ_{w,k,a} for a ∈ [−N, N], read "y_{w,k} = a". Axioms: χ² − χ; Σ_a χ_{w,k,a} − 1; χ_{w,k,a}χ_{w,k,b} for a ≠ b; and, for every row ρ and every grid assignment α of the (at most L·max(m,n)) coordinates mentioned by ρ that violates ρ over Z, the monomial Π χ_{w,k,α(w,k)}. As a CNF: exactly-one clauses plus one clause per forbidden local assignment. All axioms have degree and width bounded by a constant d_0 = d_0(B, N), and there are M = O(n + k) variables when φ has n variables and k clauses.
- *Algebraic encoding* Alg_N(S_φ) over a field F. Variables y_{w,k}; axioms π_N(y_{w,k}) = Π_{a=−N}^{N} (y_{w,k} − a) and, for every row and every output coordinate s ∈ [p], the degree-2 polynomial Σ a_{ij} B_s(u_i, v_j) − c_s. Let H = H(B, N) bound |Σ a_{ij} B_s(u_i, v_j) − c_s| over all rows of S_φ and all grid values; it depends only on B and N. If char F = 0 or char F > max(H, 2N), a grid point satisfies a row over F iff it satisfies it over Z, and the box points are distinct in F.
- *Unboxed algebraic encoding* Alg_∞(S_φ): the row polynomials only.

The CNF φ is encoded over F as usual: x_t² − x_t, and for each clause κ = ℓ_1 ∨ ℓ_2 ∨ ℓ_3 the polynomial Π_i (1 − ℓ̃_i), where ℓ̃ = x_t for ℓ = z_t and ℓ̃ = 1 − x_t for ℓ = ¬z_t.

deg_P(Φ) denotes the minimal degree of a refutation of Φ in proof system P (Nullstellensatz NS or Polynomial Calculus PC, over a stated field), and S_PC(Φ) the minimal number of monomials.

## 1. The substitution from assignments to solutions

**Lemma 1.1 (normalised values for every assignment).** For every σ ∈ {0,1}^n (satisfying or not) put Z_t = σ_t e, Z̄_t = (1 − σ_t)e, P_κ = λ̄_1λ̄_2, P̄_κ = e − P_κ, Q_κ = P_κλ̄_3, E = e, O = 0, standard frame, dummies 0, and lift every class with the chosen lifts. This assignment satisfies every row of S_φ except the rows "Q_κ = 0" of the clauses κ falsified by σ. Every coordinate of every unknown equals a fixed integer (bounded by N_B) times one of: 1, 0, x_t, 1 − x_t, a product of two literal-falsity indicators, or a product of three. So each coordinate is a polynomial f_{w,k}(x) of degree ≤ 3 in at most 3 variables, with values in [−N_B, N_B] on {0,1}^n.

*Proof.* Every ring value lies in {0, e}, and the gates other than Q_κ = 0 hold as identities in C. The unknowns of X are the columns L_X e_i, R_X f_j, which are 0 or the chosen lift of L_e e_i, R_e f_j. Q_κ = e exactly when the three literals are false. ∎

**Lemma 1.2 (local completeness on a grid).** Let A be a set of polynomial axioms over a set Λ of variables, |Λ| ≤ c, containing x² − x for each x ∈ Λ (respectively π_N(y) for each y ∈ Λ, over F with char 0 or > 2N). If g vanishes at every point of {0,1}^Λ (respectively [−N, N]^Λ) satisfying A, then g = Σ h_a a with deg(h_a a) ≤ max(deg g, D(c, N, deg A)), a constant. In particular g has an NS (hence PC) derivation from A of constant degree.

*Proof.* Let δ_α be the indicator polynomial of the grid point α (product of univariate Lagrange indicators, degree ≤ 2N per variable). Modulo the univariate axioms, g ≡ Σ_α g(α)δ_α, the difference being an explicit combination of univariate axioms of degree ≤ max(deg g, 2Nc). For α violating some a ∈ A, δ_α a ≡ a(α)δ_α modulo the univariate axioms with a(α) ≠ 0, so δ_α = a(α)^{-1}(δ_α a − (δ_α a − a(α)δ_α)) is an explicit combination. Points satisfying A have g(α) = 0. ∎

## 2. The transfer theorem

**Theorem 2.1 (PROVED).** There are constants c_1, c_2 depending only on B and N such that for every unsatisfiable 3-CNF φ, every field F, and P ∈ {NS, PC}:

  (deg_P(φ) − c_2)/3 ≤ deg_P(Bool_N(S_φ)) ≤ c_1·deg_P(φ) + c_2.

The same holds for Alg_N(S_φ) over every F with char F = 0 or char F > max(H, 2N). For sizes, S_PC(Bool_N(S_φ)) ≤ S_PC(φ)·K^{deg} + poly(n + k) with K = K(B, N) and deg the degree of the given refutation of φ.

*Proof. Lower bound (from the encoding to φ).* Substitute χ_{w,k,a} := ι_a(f_{w,k}(x)), the multilinear polynomial in the ≤ 3 variables of f_{w,k} that is 1 exactly when f_{w,k}(x) = a; it has degree ≤ 3. (For Alg_N substitute y_{w,k} := f_{w,k}(x).) Under the substitution:
- the univariate axioms and exactly-one axioms become polynomials vanishing on all of {0,1}^n and involving ≤ 3 (resp. ≤ 6) variables, hence derivable from the x² − x by Lemma 1.2 in constant degree;
- a forbidden-assignment monomial of a row ρ becomes a polynomial g in at most 9 variables (ρ mentions at most three ring variables, each depending on at most three x's; the frame is constant); by Lemma 1.1 it vanishes at every Boolean point unless ρ is the row Q_κ = 0 and κ is falsified there. In the first case g is in the Boolean ideal; in the second, g vanishes on every Boolean point satisfying κ, and Lemma 1.2 with A = {clause κ} ∪ {x² − x} derives it in constant degree.
A PC refutation maps under a substitution by polynomials of degree ≤ 3 to a PC derivation of 1 from the substituted axioms, in degree ≤ 3·(original degree): multiplication by a variable becomes multiplication by a degree-≤ 3 polynomial, which is a sum of products of variables. An NS certificate Σ h_a a = 1 maps to Σ h_a(f) a(f) = 1, and each a(f) is an explicit constant-degree combination of φ's axioms. This gives a refutation of φ of degree ≤ 3·deg + c_2.

*Upper bound (from φ to the encoding).* For a variable t let Λ_t consist of the coordinates (Boolean variables χ) of the frame and of the unknowns of E, O, Z_t, Z̄_t, and let A_t be the axioms mentioning only Λ_t. For a clause κ let Λ_κ add the unknowns of the three Z's and Z̄'s of κ and of P_κ, P̄_κ, Q_κ, with axioms A_κ. These are constant-size. On a grid point satisfying A_t, the frame is g·(standard) for some g ∈ Aut(β) with all frame lifts in the box (frame lemma), E carries g·e, and Z_t is an idempotent of C below e, hence 0 or e (Lemma 1.1 of the feasible Manin package, applied in the g-frame: the frame lemma and the centre compiler are local to these rows). Define the readout r_t as the multilinear polynomial in Λ_t that is 1 at a grid point iff the classes of the unknowns of Z_t equal those of E. Then:
- r_t² − r_t vanishes on all Boolean points, so it is derivable in constant degree;
- the clause polynomial Π_i (1 − ℓ̃_i(r)) vanishes on every grid point satisfying A_κ, because the local gates force Q_κ = Π(literal falsity) and Q_κ = 0; Lemma 1.2 derives it from A_κ in constant degree.
Substituting x_t := r_t (degree ≤ D_1 = |Λ_t|) into a refutation of φ gives a refutation of Bool_N(S_φ) of degree ≤ D_1·deg + c_2, for NS and PC alike. Each r_t has at most K = 2^{|Λ_t|} monomials, which gives the size bound. For Alg_N the same argument uses the Lagrange form of Lemma 1.2; the hypothesis on char F makes local grid solutions over F coincide with those over Z. ∎

**Corollary 2.2 (PROVED, modulo the cited lower bounds).** For every nonzero B, N ≥ N_B and every field F, there are explicit (and random) families of B-systems S_n with O(n) unknowns and rows, solvable in no box [−N, N] (indeed with no integer solution), such that:
- (a) deg_PC(Bool_N(S_n)) = Ω(n) and S_PC(Bool_N(S_n)) = exp(Ω(n)) over every field;
- (b) every depth-d Frege refutation of the CNF Bool_N(S_n) has size exp(n^{ε_d}) for some ε_d > 0;
- (c) on the other hand, for B-systems from Tseitin formulas over F = F_2, PC refutations of Bool_N(S_n) have degree O(1) and polynomial size, while over fields of characteristic ≠ 2 they need degree Ω(n).

*Proof.* (a) Take S_n = S_φ for a random 3-CNF φ with Δn clauses (Δ a large constant). Such φ need PC degree Ω(n) over every field (Ben-Sasson–Impagliazzo for characteristic ≠ 2, Alekhnovich–Razborov over every field). Theorem 2.1 gives degree Ω(n); the encoding has M = Θ(n) Boolean variables and constant initial degree, so the size–degree relation of Impagliazzo–Pudlák–Sgall, S ≥ exp(Ω((D − d_0)²/M)), gives exp(Ω(n)). (b) Take φ = Tseitin formulas of 3-regular expanders, a 3-CNF needing depth-d Frege size exp(n^{ε_d}) (Ben-Sasson 2002). A depth-d Frege refutation of Bool_N(S_φ) becomes, after substituting for each χ a constant-size formula in at most three x's, a depth-(d + O(1)) refutation of the substituted clauses, each of which follows from a clause of φ (or is a tautology) by a constant-size proof (Lemma 1.1). (c) Over F_2 Tseitin formulas have constant-degree polynomial-size PC refutations (Gaussian elimination on parities), which Theorem 2.1 transfers; over characteristic ≠ 2 they need linear degree (Buss–Grigoriev–Impagliazzo–Pitassi), which transfers. ∎

**Corollary 2.3 (IPS; PROVED).** The Ideal Proof System size of refuting Bool_N(S_φ) (or Alg_N(S_φ) under the characteristic hypothesis) and that of refuting φ are polynomially related. Hence superpolynomial IPS lower bounds for box-bounded B-systems hold iff they hold for 3-CNFs, and by Grochow–Pitassi either would imply algebraic circuit lower bounds (VP ≠ VNP in the form stated there).

*Proof.* If C(w, ȳ) is an IPS certificate for the encoding (C(w, 0) = 0, C(w, a(w)) = 1), set C′(x, z̄) := C(f(x), (Σ_k h_{a,k}(x) z_k)_a), where a(f(x)) = Σ_k h_{a,k}(x) b_k(x) are the constant-size expressions of the substituted axioms in φ's axioms b_k from the proof of Theorem 2.1. Then C′(x, 0) = 0 and C′(x, b(x)) = C(f(x), a(f(x))) = 1. The reverse direction is the same with x := r. The overhead is a constant-size circuit per axiom. ∎

## 3. Without the box

**Proposition 3.1 (PROVED).** Let K be a field of characteristic 0. If φ is unsatisfiable, S_φ has no solution over K. Consequently, by Hilbert's Nullstellensatz, the unboxed encoding Alg_∞(S_φ) has an NS refutation over Q, and by the lower-bound half of Theorem 2.1 (which never used the box axioms of the encoding) every such NS or PC refutation over a characteristic-0 field has degree ≥ (deg(φ) − c_2)/3. For random 3-CNFs this is Ω(n).

*Proof.* The adjoint algebra and its centre are cut out by linear equations over Z, so over K they become 𝒜 ⊗ K and C_K = C ⊗ K. The frame lemma holds over K: the frame rows define maps (A, D) with β_K(Au, Dv) = β_K(u, v), injective because β_K has zero radicals. In the normalised frame the gates force the values of ring variables into C_K. C_K is a finite product of local Artinian K-algebras, whose only idempotents are 0 and 1, so e = Σ_{k ∈ I} e_k for the primitive idempotents e_k of C_K below e, with I ≠ ∅ because e ≠ 0. An idempotent Z ≤ e is Σ_{k ∈ J} e_k for some J ⊆ I. Projecting to the factor of a fixed k ∈ I, the values Z_t e_k ∈ {0, e_k} define a Boolean assignment σ^k, and Q_κ e_k = e_k exactly when σ^k falsifies κ. Q_κ = 0 forces every σ^k to satisfy φ. ∎

*Remark 3.2.* The point is that the Boolean encoding of the feasible Manin package survives every characteristic-0 base change, although e need not stay primitive (example: C = {(a, b) ∈ Z² : a ≡ b mod 2}, where e = 1 splits over Q). The splitting only multiplies the number of Boolean copies of φ. The upper bound on the degree of unboxed refutations is OPEN: the frame ranges over the infinite group Aut(β)(K), and the local completeness Lemma 1.2 is unavailable.

## 4. Self-check

- Lemma 1.1 is used for all σ, not only satisfying ones; this is what makes the lower-bound substitution sound. Checked against the gates of Construction 1.2: Z_tZ_t = Z_t, Z_tE = Z_t, Z_t + Z̄_t = E, P_κ = λ̄_1λ̄_2, P_κ + P̄_κ = E, Q_κ = P_κλ̄_3 hold for every σ; only Q_κ = 0 can fail.
- The upper bound needs the local semantics (frame determines g, E = e, Z_t ∈ {0, e}) from rows inside Λ_t. The frame lemma uses only frame rows; Z_t ∈ C uses the adjoint and centre rows of Z_t; Z_t² = Z_t and Z_tE = Z_t are gates of Z_t. All are inside Λ_t.
- Characteristic: the Boolean encoding is a CNF and works over every field. The algebraic encoding needs char 0 or > max(H, 2N) so that local grid solutions over F are integer solutions.
- Weakest step: the cited lower bounds (Alekhnovich–Razborov over every field; Ben-Sasson's bounded-depth Frege bound for Tseitin) are quoted, not re-proved; the constants c_1, c_2, K are not made explicit.

## References

M. Alekhnovich, A. Razborov, Lower bounds for polynomial calculus: non-binomial case, FOCS 2001 / Proc. Steklov Inst. 242 (2003). E. Ben-Sasson, R. Impagliazzo, Random CNF's are hard for the polynomial calculus, FOCS 1999 / Comput. Complexity 19 (2010). E. Ben-Sasson, Hard examples for the bounded depth Frege proof system, Comput. Complexity 11 (2002). S. Buss, D. Grigoriev, R. Impagliazzo, T. Pitassi, Linear gaps between degrees for the polynomial calculus modulo distinct primes, JCSS 62 (2001). R. Impagliazzo, P. Pudlák, J. Sgall, Lower bounds for the polynomial calculus and the Groebner basis algorithm, Comput. Complexity 8 (1999). J. A. Grochow, T. Pitassi, Circuit complexity, proof complexity, and polynomial identity testing: the Ideal Proof System, J. ACM 65 (2018). F. Manin, Rational homotopy type and computability, arXiv:2007.10632. Repository package FeasibleManinBilinearSystems.
