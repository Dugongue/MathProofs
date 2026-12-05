import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.GroupTheory.SpecificGroups.Cyclic

namespace DeterminantProfiles

/-- A representative transporter can be corrected exactly when its image is in the
image of the point stabilizer. -/
theorem transporter_correction {G A X : Type*} [Group G] [Group A] [MulAction G X]
    (f : G →* A) {x y : X} {g : G} (hg : g • x = y) :
    (∃ k : G, k • x = y ∧ f k = 1) ↔
      ∃ h : G, h • x = x ∧ f h = f g := by
  constructor
  · rintro ⟨k, hk, hkf⟩
    refine ⟨k⁻¹ * g, ?_, by simp [hkf]⟩
    rw [mul_smul, hg, ← hk, inv_smul_smul]
  · rintro ⟨h, hh, hhf⟩
    refine ⟨g * h⁻¹, ?_, by simp [hhf]⟩
    have hinv : h⁻¹ • x = x := by
      calc
        h⁻¹ • x = h⁻¹ • (h • x) := congrArg (h⁻¹ • ·) hh.symm
        _ = x := inv_smul_smul h x
    rw [mul_smul, hinv, hg]

/-- Membership in a power subgroup of a finite cyclic group is a single exponent test. -/
theorem cyclic_power_membership {G : Type*} [CommGroup G] [Finite G] [IsCyclic G]
    (d : ℕ) (x : G) :
    (∃ y : G, y ^ d = x) ↔ x ^ (Nat.card G / (Nat.card G).gcd d) = 1 := by
  let n := Nat.card G
  let b := n / n.gcd d
  have hg : n.gcd d ∣ n := Nat.gcd_dvd_left n d
  have hb : b ∣ n := Nat.div_dvd_of_dvd hg
  have hp : (powMonoidHom d : G →* G).range ≤ (powMonoidHom b : G →* G).ker := by
    rintro _ ⟨y, rfl⟩
    change (y ^ d) ^ b = 1
    obtain ⟨c, hc⟩ := Nat.gcd_dvd_right n d
    have hmul : d * b = n * c := by
      calc
        d * b = (n.gcd d * c) * b := congrArg (· * b) hc
        _ = c * (n.gcd d * b) := by ac_rfl
        _ = n * c := by
          rw [show n.gcd d * b = n from Nat.mul_div_cancel' hg, mul_comm]
    rw [← pow_mul, hmul, pow_mul]
    simp [n, pow_card_eq_one']
  have heq : (powMonoidHom d : G →* G).range = (powMonoidHom b : G →* G).ker :=
    Subgroup.eq_of_le_of_card_ge hp (by
      rw [IsCyclic.card_powMonoidHom_range, IsCyclic.card_powMonoidHom_ker]
      exact Nat.le_of_eq (Nat.gcd_eq_right hb))
  change x ∈ (powMonoidHom d : G →* G).range ↔ x ∈ (powMonoidHom b : G →* G).ker
  rw [heq]

/-- The prime-by-prime condition for an element of order t to be a d-th power in
a cyclic group of order n. Only primes dividing t can impose a condition. -/
theorem power_order_prime_criterion {t d n : ℕ} (ht : t ≠ 0) (hd : d ≠ 0) (hn : n ≠ 0) :
    t ∣ n / n.gcd d ↔
      ∀ p : ℕ, p ∣ t → p.Prime → t.factorization p + d.factorization p ≤ n.factorization p := by
  have hb : n / n.gcd d ≠ 0 :=
    Nat.ne_of_gt (Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) (Nat.gcd_dvd_left n d))
      (Nat.gcd_pos_of_pos_left _ (Nat.pos_of_ne_zero hn)))
  rw [← Nat.factorization_le_iff_dvd ht hb, Finsupp.le_def,
    Nat.factorization_div (Nat.gcd_dvd_left n d), Nat.factorization_gcd hn hd]
  simp only [Finsupp.tsub_apply, Finsupp.inf_apply]
  constructor
  · intro h p hpt hp
    have hp' := hp.factorization_pos_of_dvd ht hpt
    have hmin : t.factorization p ≤ n.factorization p -
        min (n.factorization p) (d.factorization p) := h p
    omega
  · intro h p
    change t.factorization p ≤ n.factorization p -
      min (n.factorization p) (d.factorization p)
    by_cases hp : p.Prime
    · by_cases hpt : p ∣ t
      · specialize h p hpt hp
        omega
      · have hz : t.factorization p = 0 := by
          by_contra hnz
          exact hpt (Nat.dvd_of_factorization_pos hnz)
        omega
    · simp [Nat.factorization_eq_zero_of_not_prime t hp]

/-- The d-th powers in a finite cyclic group are characterized by the prime
exponents of the order of the target element and of the ambient group. -/
theorem cyclic_power_prime_criterion {G : Type*} [CommGroup G] [Finite G] [IsCyclic G]
    {d : ℕ} (hd : d ≠ 0) (x : G) :
    (∃ y : G, y ^ d = x) ↔
      ∀ p : ℕ, p ∣ orderOf x → p.Prime →
        (orderOf x).factorization p + d.factorization p ≤ (Nat.card G).factorization p := by
  rw [cyclic_power_membership, ← orderOf_dvd_iff_pow_eq_one]
  exact power_order_prime_criterion (orderOf_pos x).ne' hd (Nat.card_pos (α := G)).ne'

#print axioms transporter_correction
#print axioms cyclic_power_membership
#print axioms power_order_prime_criterion
#print axioms cyclic_power_prime_criterion

end DeterminantProfiles

/-!
# Vertexwise determinant-one equivalence of finite-field quiver representations

Fix a finite quiver Q, with arbitrary orientations, multiple arrows and possible loops. A representation V gives an F_q-vector space V_v at every vertex and a linear map for every arrow. Let G be the product of the general linear groups of the nonzero vertex spaces. Write G^1 for the product of their special linear groups. All determinants below are on the vertex spaces with the change-of-coordinates convention A' = P_target A P_source^{-1}.

**Theorem 1 (determinant lattice).** Write V as a sum of pairwise nonisomorphic indecomposables W_i with multiplicities m_i. Let E_i = End_Q(W_i) / rad End_Q(W_i), a field, and let e_i = [E_i:F_q]. Attach the integer column w_i = (dim W_i(v)/e_i)_v to each type. Then the exact determinant image of Aut_Q(V) is the image of the monomial map

    (a_i)_i ↦ ( ∏_i a_i^{w_i(v)} )_v,    a_i ∈ F_q^*.

Each quotient in w_i is integral. Let d_1 | ... | d_r be the positive Smith invariants of the integer matrix with columns w_i. If there are b nonzero vertices, one G-orbit splits into exactly

    (q−1)^{b−r} ∏_{j=1}^r gcd(d_j,q−1)

G^1-orbits. Equality of the full resulting quotient profile is sufficient for an actual determinant-one transporter.

*Proof.* Let B=End_Q(V) and J=rad B. The semisimple quotient is the product of Mat_{m_i}(E_i). This is the standard radical description of the endomorphism algebra of a Krull–Schmidt decomposition. Concretely, mod out by the nonunits in the diagonal indecomposable endomorphism algebras and by the maps between nonisomorphic types. Composition through a different indecomposable has nonunit composite because an invertible composite would split one as a summand of the other. These maps give the radical ideal, or equivalently the primitive idempotents from the summands in each isotypic block give that block of B/J. Here the endomorphism algebra of an indecomposable is local by Fitting's lemma, and its residue division algebra is a field by Wedderburn's little theorem.

Regard V_v as a left B-module through evaluation at v. Its composition factors are the natural column modules S_i = E_i^{m_i}, with multiplicities c_{vi}. Choose an idempotent projecting onto one copy of W_i. Its image in B/J is a primitive matrix idempotent in just the ith factor. Applying an idempotent to a short exact sequence gives an exact sequence of vector spaces (surjectivity follows by projecting an arbitrary lift). The projected S_i has F_q-dimension e_i while the projection kills all other types. The projected V_v is W_i(v). Consequently c_{vi}=dim W_i(v)/e_i=w_i(v).

For a unit of B, its determinant on V_v is the product of its determinants on the composition factors. If its ith residue matrix is g_i, its determinant on S_i over F_q is Norm_{E_i/F_q}(det_{E_i} g_i). For example, the restriction-of-scalars formula follows by extending to an algebraic closure, where separability gives one component per field embedding and determinants multiply. All a_i are independently attainable since B^* surjects onto (B/J)^* (the radical is nilpotent), each matrix determinant is onto E_i^*, and norms of finite-field units are onto by cyclicity. This proves the image assertion.

The determinant map G → (F_q^*)^b is onto with kernel G^1. Thus an ordinary orbit's G^1-classes are cosets of the stabilizer determinant image. More explicitly, given P taking V to V', there is a determinant-one transporter precisely when det P belongs to that image: take h in the stabilizer with det h=det P, and P h^{-1} works. Integer unimodular row and column operations act by inverse monomial automorphisms on the target and source tori. Therefore Smith normal form turns the image into the product of d_j-th power subgroups on the first r coordinates and singleton identity groups on the other coordinates. The quotient sizes follow from cyclicity. ∎

**Theorem 2 (one period for all extensions).** For two representations of the same dimension vector over F_q, the set of positive extension degrees s admitting a vertexwise determinant-one isomorphism over F_{q^s} is either empty or exactly the positive multiples of one integer D. In the nonempty case D divides d_r if r>0, and D=1 if r=0. Every prime dividing D divides q−1.

*Proof.* Ordinary equivalence over an extension implies ordinary equivalence over the ground field. Indeed, restriction of scalars gives V^{⊕s} ≅ V'^{⊕s}, and Krull–Schmidt cancels the common factor s in every multiplicity. If ordinary equivalence holds choose one ground-field transporter P.

The same exponent matrix from Theorem 1 computes the correction group over every extension K. The endomorphism algebra after extension is B⊗K, since its equations are linear. Its radical is J⊗K: this ideal is nilpotent and the quotient is semisimple because each E_i⊗K is a direct product of finite extension fields of K. An F_q-composition filtration of V_v remains exact after extension. Each factor S_i⊗K splits as one copy of the natural module over each field in the corresponding product. Thus each of those factors contributes the same w_i(v). There are duplicate columns after extension, which generate the same lattice and yield the same monomial image over K, since their input scalars can be multiplied together. Use a single fixed Smith row transformation on det P to obtain z_1,…,z_b in F_q^*. The acceptance condition is z_j=1 for j>r and membership of z_j in (K^*)^{d_j} for j≤r.

Write t_j for the order of z_j and M_j=t_j∏_{ell|t_j}ell^{v_ell(d_j)}, with the product over prime divisors. If n=q^s−1, a cyclic group of order n has its d_j-th power subgroup of order n/gcd(n,d_j). Membership is equivalent to t_j dividing that order. Prime by prime this is exactly v_ell(n)≥v_ell(t_j)+v_ell(d_j) for every ell|t_j, which is M_j|n. Therefore, if the identity coordinates pass, the period is the least common multiple of the multiplicative orders of q modulo M_j, taking the order modulo 1 as 1.

At a given ell|t_j, q is 1 modulo ell^{v_ell(t_j)}. The binomial theorem shows that raising to ell increases the guaranteed congruence exponent by one. Consequently the order of q modulo ell^{v_ell(t_j)+v_ell(d_j)} divides ell^{v_ell(d_j)}. The order modulo M_j divides d_j, and only primes dividing t_j can divide it. Taking the least common multiple proves the asserted bounds. ∎

**Corollary 3 (sharp square-pencil spectrum).** Among singular square n×n pencils over F_q with n≥1 and the spectral parameter fixed, the maximum number of determinant-one row/column orbits inside one strict-equivalence orbit is gcd(n,q−1). Moreover every divisor of gcd(n,q−1) occurs.

*Proof.* Use the Kronecker quiver whose two arrows are the two slices, with coordinate order target then source. A right block of minimal index i contributes (i,i+1), a left block of index j contributes (j+1,j), and a regular f^e block contributes (e,e), where f is irreducible, including the degree-one block at infinity. The singular block residues are the base field. The finite regular block endomorphism algebra is F_q[t]/(f^e), with residue F_q[t]/(f), so the exponent e is the block dimension divided by the residue degree. The infinity case uses the nilpotent Jordan block in the complementary chart and yields the same exponent.

A singular square pencil has both a right and a left block. Their dimension vectors have a nonzero determinant, so the exponent lattice has full rank; since it has a consecutive-entry column its first Smith invariant is one. The total vector (n,n) lies in the lattice: sum the normalized columns with coefficients equal to multiplicity times residue degree. The determinant of a right column (i,i+1) and (n,n) is −n, so the second Smith invariant, the index of this lattice, divides n. Conversely, for each divisor d of n use the direct sum of a right block of index zero, a left block of index d−1, and (n−d)/d copies of a regular block J_d at one rational eigenvalue. The lattice is generated by (0,1),(d,d−1) and, when present, (d,d), and its index is d. Take d=gcd(n,q−1) for the maximum or any divisor of that integer for the other values. ∎

**Corollary 4 (all possible periods, already for singular pencils).** Over fixed F_q, the positive integers that occur as least accepting extension degrees are exactly those whose prime divisors divide q−1. Every such integer occurs for a pair of singular square pencils with fixed parameter.

*Proof.* Necessity is Theorem 2. Given a positive integer D with permitted prime factors, for each ell^k exactly dividing D choose a modulus ell^a for which the order of q is ell^k. This exists because the order is initially one modulo ell, can only stay constant or multiply by ell at each increase of a, and is unbounded (if bounded, one positive power of the integer q would be 1 modulo every ell-power). Since k≥1, a>v_ell(q−1). Set n=∏_{ell|D}ell^{a−v_ell(q−1)}, and use the pencil consisting of a right block of index zero and a left block of index n−1. Its determinant correction image consists exactly of pairs whose first entry is an nth power, with unrestricted second entry. Take an ordinary target presentation obtained by a row change with determinant a generator of F_q^* and identity on columns. The order of the first profile coordinate is q−1. Theorem 2 yields exactly the chosen local orders on primes dividing D and local order one at every other prime. Thus the accepting degrees are multiples of D. If D=1 take identical pencils with n=1. ∎

**Corollary 5 (binary-degree decision without factoring).** Once an ordinary transporter and the integer exponent matrix are known, one can decide determinant-one equivalence over F_{q^s} using a polynomial number of bit operations in the matrix size, the bit lengths of its entries, log q and log(s+1), together with polynomially many operations over F_q. No factorization of q−1 and no construction of the extension are needed for this decision.

*Proof.* Use polynomial-time integer Smith operations with unimodular transformations to compute z_j and d_j. An algorithm for rectangular matrices of arbitrary rank with multipliers is given by [Sergeraert](https://arxiv.org/html/2411.02422v1). For each d=d_j>0, compute r_0≡q^s−1 mod ((q−1)d) by binary exponentiation, then g=gcd(d,r_0). This g is gcd(d,q^s−1). Both r_0 and q^s−1 are multiples of g. Since their difference is divisible by (q−1)g, r_0/g≡(q^s−1)/g mod q−1. Test z_j^{r_0/g}=1 in F_q. Test the remaining coordinates directly against one. These are exactly the power-group tests in Theorem 2. ∎

**Corollary 6 (decision from raw quiver matrices).** Over each fixed characteristic, vertexwise determinant-one equivalence of arbitrary finite-quiver representations over F_{q^s} is decidable in deterministic polynomial time in the raw matrix input length and log(s+1), with q given in an effective finite-field representation. In variable characteristic, there is a Las Vegas polynomial-time decision algorithm.

*Proof.* On the direct sum of the vertex spaces, include all coordinate projectors and each arrow matrix extended by zero outside its source and target. Simultaneous conjugacy of the resulting two families forces the conjugating matrix to be vertexwise and is exactly ordinary quiver isomorphism. Apply Theorem 2 of [Chistov, Ivanyos and Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) to find the ordinary transporter or rule one out. The matrix algebra generated by the projectors and arrows can be presented on the input pair simultaneously by block-diagonal realization and iterative span closure under multiplication by generators. Its dimension is at most the square of the total dimension of the two direct sums. Thus their module-decomposition theorem applies to either represented module over that finite-dimensional algebra. It finds indecomposable summands in Las Vegas polynomial time and in deterministic time polynomial in input length and characteristic. For each summand compute its endomorphism algebra by linear equations and use the radical algorithm in their proof of Theorem 1 to obtain the dimension of its division quotient. This supplies the weight matrix. Repeated isomorphic summands yield repeated columns, so no separate isomorphism grouping is required. Apply Corollary 5. ∎

## Allowing a determinant-one change of the two slice labels

Now a full three-mode equivalence satisfies P M(z) Q^{-1} = M'(H z) with P, Q, H all determinant one, and H a 2×2 matrix. The regular spectral support is the set of distinct points in the geometric projective line corresponding to the homogeneous regular elementary divisors, including infinity. This definition includes rectangular and singular pencils.

**Theorem 7 (three or more geometric spectral points).** For two pencils over F_q with one support of size h≥3 and endpoint dimensions at most N, full three-mode equivalence over F_{q^s} holds exactly when s is a multiple of one of at most 2h(h−1)(h−2) positive integers. This list can be empty. Each integer can be bounded by 2N^8, or by 2N^7 for square pencils. In particular, if the pencils are fully special-linearly equivalent over the algebraic closure, an extension of at most the indicated degree suffices.

*Proof.* A label transformation induces a projective transformation carrying one support to the other. If their sizes differ there is no equivalence. Otherwise choose three distinct source points. A projective transformation is determined by their ordered images, giving at most h(h−1)(h−2) candidates. Each projective candidate has at most two lifts to SL_2 over the algebraic closure, because they differ by a scalar whose square is prescribed. Discard projective maps that fail to transport the support or whose lifts do not give ordinary row/column equivalence over the algebraic closure.

For each remaining lift H, let m be its field degree over F_q (the least m such that all entries belong to F_{q^m}). A finite extension contains H exactly when m divides its degree. The two pencils M(z) and M'(Hz) are ordinarily equivalent over F_{q^m}, by ordinary descent in Theorem 2: an algebraic-closure transporter uses finitely many coefficients, hence is defined over a finite extension of F_{q^m}. Apply Theorem 2 over F_{q^m} to these two fixed-label quiver representations. Their determinant-one row/column acceptance condition is empty or has the form D_H | s/m. This gives a period mD_H for H, and taking their union is equivalent to existence of the full three-mode transporter.

Each of the six spectral points determining H projectively has field degree at most N, since its minimal homogeneous polynomial contributes its degree to the regular part of the given pencil. The field generated by these points has degree given by the least common multiple of the six degrees, at most N^6. Over it the unique projective map has a matrix representative: construct it by writing each of the two triples in a projective coordinate frame and taking the transition map. The determinant-one lift is available over an extension of at most degree two of that field, so m≤2N^6. For the two-vertex quiver the nonzero integer columns have entries between 0 and N; for a rank-two lattice, the largest invariant factor is at most the gcd of the nonzero 2×2 minors and hence at most N². At rank one it is the gcd of the entries and is at most N. Thus D_H≤N². For square pencils the rank-two case is singular and its largest invariant factor divides N by Corollary 3 (or divides the actual size if smaller). The regular square case has rank one. This proves the bounds. ∎

**Theorem 8 (empty regular spectral support).** For pencils with no regular blocks over F_q, full three-mode equivalence over an extension holds precisely when determinant-one row/column equivalence holds for the original fixed labels. The acceptable degrees are therefore either empty or the multiples of one period as in Theorem 2.

*Proof.* For every H∈SL_2, its action on the labels can be absorbed into a determinant-one automorphism of each singular Kronecker block, all over the field of H. For a left block of index i≥1 identify the two arrows with the pencil of multiplication by z, from Sym^{i−1}(F²) to Sym^i(F²). In the ordinary monomial bases, multiplication by the two variables gives exactly the two staircase matrices. The equality

    Sym^i(H) M(z) Sym^{i−1}(H)^{-1} = M(Hz)

follows from functoriality of multiplication in the symmetric algebra in every characteristic. Both coordinate maps have determinant one. Indeed det Sym^j(H)=(det H)^{j(j+1)/2}, as seen over an algebraic closure by triangularizing H and multiplying the diagonal monomial eigenvalues. The index-zero case has a zero arrow and an identity correction. Transposition gives the result for a right block, with inverse-dual changes on the vertices, also of determinant one. Take direct sums and conjugate by any ordinary Kronecker change of bases to obtain the same absorption for an arbitrary purely singular pencil in its given frames. If P M(z) Q^{-1}=M'(Hz), then M'(Hz)=U M'(z) V^{-1} for such U,V. Hence U^{-1}P and V^{-1}Q give an actual fixed-label special-linear equivalence. The converse uses H=I. ∎

**Theorem 9 (one or two geometric spectral points).** With one geometric regular point, full three-mode equivalence over finite extensions is empty or a single divisibility progression. With two points, it is a union of at most four divisibility progressions. In these cases every listed period can be taken at most 4N³, where the two endpoint dimensions are at most N.

*Proof for rational support.* A singleton geometric support is rational. If a two-point support is rational point by point, choose determinant-one label representatives for each of the two ordered matchings. The action on an ordered pair is transitive because any matrix sending two distinct lines to the desired lines can have its determinant adjusted by rescaling either basis vector on its source. The analogous argument works for a singleton by completing the line to a basis. For each matching, take one such representative H₀ and check ordinary fixed-label equivalence between M(z) and M'(H₀ z), discarding the branch if it fails. Other maps in the branch have the form S H₀, with S fixing the target support pointwise. We compute the row and column determinant changes associated to S; the fixed-label image from Theorem 1 and these changing-label determinant pairs together give exactly all possible corrections. Indeed any fixed-label transporter to M'(H₀ z) composed with a lift of S gives an ordinary transporter to M'(S H₀ z), and any other such transporter differs from it by a fixed-label stabilizer of M(z).

Choose target label coordinates (a,b) so its first point lies at a=0. A regular block at this point is M(a,b)=aI+bJ, with J multiplication by t on F[t]/(t^e). The point stabilizer has a matrix S=[[u,0],[v,u⁻¹]]. On this algebra set c(t)=u+vt and f(t)=u⁻¹t/c(t). Substitution T_f is invertible because the coefficient of t is u⁻², and multiplication L_c is invertible because c has nonzero constant coefficient. The row and column maps L_c T_f and T_f satisfy

    (L_c T_f) M(a,b) T_f^{-1} = M(S(a,b)).

The substitution is triangular in the monomial basis, with j-th degree diagonal u⁻²ʲ. Multiplication by c has constant diagonal u. The determinant pair for this block is therefore (u^{e(2−e)},u^{e(1−e)}), independent of v. Singular blocks admit determinant-one lifts by Theorem 8. When a second rational point lies at b=0, its pointwise stabilizer has v=0, and the same calculation with a and b exchanged gives the negative of that exponent vector on its blocks. Taking direct sums, all extra determinants from S belong to the monomial image of a single additional integer column, the sum of all first-point contributions minus all second-point contributions. Every value of u is attained. The augmented lattice is therefore fixed over every extension and the cyclic-Smith argument of Theorem 2 gives at most one period per matching.

*Proof for nonrational support.* A nonrational two-point support consists of a Frobenius-conjugate pair of degree two. Over F_{q²} both supports split and the preceding argument handles all even degrees. If one support splits over F_q and the other does not, an odd extension cannot carry one to the other. If both are nonrational, each ordered matching has a representative H₀ in SL_2(F_q). In fact, take a vector v representing a point in the first pair and w representing its chosen image in the second, over E=F_{q²}. The vectors v,v^q form a basis, as do w,w^q. Map v to c w and v^q to c^q w^q. This commutes with Frobenius, and its determinant is Norm_{E/F_q}(c) times a fixed nonzero base-field ratio, so norm surjectivity lets us choose determinant one.

Over every odd extension K, the remaining label change S fixes each point in a conjugate pair. Write its entries as [[α,β],[γ,δ]], and represent each regular target block as aI+bT on K[t]/(g^e), where g is the common irreducible quadratic and T multiplies by t. This form is available because neither point is at infinity. The multiplier is now c(t)=α+γt, and the substitution is f(t)=(β+δt)/c(t). For each root λ of g, fixing the corresponding point means f(λ)=λ. Invertibility of S ensures c(λ)≠0, and f'(λ)=c(λ)⁻², so substitution is an automorphism of the local algebra. Over a splitting field, the determinants on this block are the same products as in the rational computation, with u replaced by c(λ) on each factor. The two numbers c(λ) are the two eigenvalues of Sᵗ on the lines spanned by (1,λ), so their product is one. Both row and column determinants are one. Singular blocks also contribute one. Thus at odd degrees the extra stabilizing label maps can all be absorbed by determinant-one row and column changes, and one uses just the fixed-label test for each of the two base-field representatives H₀. Those representatives also give legitimate maps at even degrees, so one can include their entire fixed-label progressions without restricting them to odd degrees. Together with the two progressions over F_{q²} this proves the claimed union.

For the bound, each augmented-column entry has absolute value at most N², because each regular block contribution has absolute value at most e² and the sum of block lengths is at most N. The original columns have entries at most N. The second Smith invariant is bounded by 2N³ since it is at most the absolute value of any nonzero 2×2 minor. In rank one the first invariant is bounded by N². In rank zero the period is one. The extension degree used to split the points is at most two, so all listed periods are at most 4N³. ∎

## Verification and context

The nine statements above have written proofs. The companion Lean file verifies transporter correction, the finite-cyclic power membership test, the prime-by-prime condition used in Theorem 2, and their combined prime test.
-/
