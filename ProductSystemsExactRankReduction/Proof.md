# Product systems over Z: exact rank, two products, three products, and the fixed-shape band

Written proof, not independently audited. Informal mathematics; no computation is used anywhere.

Status labels: PROVED (written here in full), KNOWN (cited), CONDITIONAL (on a named statement), OPEN.

## 0. Definitions

**H_n.** An instance is a linear system over Z in unknowns x ∈ Z^N together with n constraints

  λ_i(x) · μ_i(x) = ν_i(x)  (i = 1, …, n),

with λ_i, μ_i, ν_i integer affine forms. Question: is there an integer solution? Adding the dummy constraint 0·0 = 0 shows that H_n is many-one reducible to H_{n+1}, so there is a least m* (possibly ∞) with H_{m*} undecidable.

**Lattice form.** Solve the linear system by Smith normal form. Either it has no integer solution (a no-instance), or x = x_0 + Gy with y ∈ Z^k, G integral of rank k. Substituting, the instance becomes: y ranges over a coset Λ of a sublattice of Z^k (at the start Λ = Z^k), and

  (∗)  a_i(y) b_i(y) = c_i(y)  (i = 1, …, n),

with a_i, b_i, c_i integer-valued affine functions on Λ. The 2n functions a_i, b_i are the **arguments**. Write φ : Q^k → Q^{2n} for the linear part of y ↦ (a_1, b_1, …, a_n, b_n).

**Exact rank.** Call an instance in lattice form **determined** if φ is injective. Then every affine function on Λ, in particular every c_i, is a rational affine function of the 2n arguments (the dual map of an injective linear map is surjective).

## 1. Reduction to determined instances with e exact relations

**Lemma 1.1 (exact rank decomposition). PROVED.** Every H_n instance is computably equivalent to a finite disjunction of instances of the following form: y ranges over a coset Λ′ of a lattice of rank s ≤ 2n, φ is injective on it, and there are e ≤ n linearly independent rational vectors μ_1, …, μ_e ∈ Q^n with

  Σ_i μ_{ji} a_i(y) b_i(y) = (an affine function of y)  (j = 1, …, e),

and no other condition. The number e is the **exact rank** of the disjunct.

*Proof.* Let K = ker φ ∩ Z^k; it is a saturated sublattice, so Z^k = K ⊕ C for a complementary sublattice C, and φ is injective on C ⊗ Q. Write y = κ + γ with κ ∈ K, γ ∈ C (and translate the coset accordingly). The arguments depend only on γ, and c_i(y) = c_i^0(γ) + ψ_i(κ) with ψ : K → Z^n linear. So the instance asks for γ such that the vector v(γ) := (a_i(γ)b_i(γ) − c_i^0(γ))_i lies in the lattice Ψ := ψ(K) ⊆ Z^n (plus the translate coming from the coset; absorb it into c^0). Let ρ = rank Ψ and Ψ_sat = (Ψ ⊗ Q) ∩ Z^n, with index D = [Ψ_sat : Ψ]. Then v ∈ Ψ iff (i) v ∈ Ψ ⊗ Q, which is e := n − ρ independent linear relations Σ μ_{ji} v_i = 0, and (ii) v mod DΨ_sat lies in Ψ/DΨ_sat. Since DZ^n ∩ Ψ_sat = DΨ_sat (Ψ_sat is saturated), condition (ii) for an integer vector v ∈ Ψ_sat depends only on v mod DZ^n, hence only on γ mod D. Splitting γ into its finitely many residue classes mod D, keeping those where (ii) holds, gives the disjunction. Each disjunct has s = rank C ≤ 2n. □

## 2. The shift-and-bound lemma, without the fullness hypothesis

**Lemma 2.1. PROVED.** Let an H_n instance be determined and of exact rank e = n, i.e. every product is individually an affine function: a_i(y)b_i(y) = c_i(y) on a coset Λ with φ injective. Then it is computably equivalent to a finite disjunction of H_{n−1} instances.

*Proof.* By injectivity, write c_i = Σ_j (α_{ij} a_j + β_{ij} b_j) + γ_i with rational α, β, γ (any choice). Put A_i = a_i − β_{ii}, B_i = b_i − α_{ii}. Since a_ib_i − α_{ii}a_i − β_{ii}b_i = A_iB_i − α_{ii}β_{ii}, the instance reads

  A_i B_i = λ_i  (i = 1, …, n),

where λ_i := Σ_{j≠i}(α_{ij}a_j + β_{ij}b_j) + γ_i + α_{ii}β_{ii} is a rational affine function of the arguments of the *other* constraints, hence of (A_j, B_j)_{j≠i}. Let D be a common denominator of all α, β; every A_i, B_i lies in (1/D)Z, so a nonzero value has absolute value ≥ 1/D. Let c_0 bound the constant terms and c_1 the coefficients of all λ_i written in the shifted coordinates.

Take a solution. If some A_i or B_i is 0, we are in one of 2n *zero cases*. Otherwise put M_i = max(|A_i|, |B_i|), m_i = min(|A_i|, |B_i|) and choose i with M_i maximal. Then

  m_i M_i = |λ_i| ≤ c_0 + c_1 Σ_{j≠i}(|A_j| + |B_j|) ≤ c_0 + 2c_1(n − 1) M_i,

so m_i ≤ 2c_1(n − 1) + c_0/M_i ≤ 2c_1(n − 1) + c_0 D =: β. In every case some argument, say A_i (or B_i), takes a value θ in the finite set (1/D)Z ∩ [−β, β] (θ = 0 included). For each of the finitely many triples (i, side, θ) form the instance obtained by adding the two linear equations

  A_i = θ,  θ·B_i = λ_i

(for side B swap the roles). The second equation is constraint i with A_i = θ substituted, so it is linear; constraint i is now implied. The new instance has n − 1 products and is an H_{n−1} instance after clearing denominators (if θ + β_{ii} ∉ Z the disjunct is empty). Each disjunct implies the original instance, and every solution of the original lies in some disjunct. β, D, c_0, c_1 are computable from the instance. □

Remarks. (a) The earlier package TwoProductSystemsDecidable stated this lemma only for "full" instances (s = 2n, all arguments independent). Independence is never used: the decomposition of c_i into own and other arguments need not be unique; any choice works. (b) The step is the familiar size argument for systems such as ab = c + d, cd = a + b; we claim no priority for it.

**Lemma 2.2 (heredity). PROVED.** In Lemma 2.1, in every disjunct with θ ≠ 0 the remaining instance is again determined (φ restricted to the new coset is injective on the remaining 2n − 2 arguments). In a disjunct with θ = 0 the kernel has dimension ≤ 1, and it is 0 if the 2n − 1 arguments other than B_i are injective on the old coset.

*Proof.* Let v be a direction of the new coset killed by all remaining arguments. Then A_i(v) = 0, and θB_i(v) = λ_i(v) = 0 because λ_i is a combination of remaining arguments. If θ ≠ 0, B_i(v) = 0 too, so all 2n arguments vanish on v and v = 0. If θ = 0, only B_i(v) is unconstrained, so v lies in the kernel of the other 2n − 1 arguments. □

## 3. H_1 and H_2

**Theorem 3.1. PROVED (elementary).** H_1 is decidable.

*Proof.* By Lemma 1.1, disjuncts have e ∈ {0, 1}. For e = 0 there is no condition beyond the coset: decide whether the coset is nonempty. For e = 1 the disjunct is determined with one product individually affine; Lemma 2.1 reduces it to H_0, i.e. to linear systems over Z, decided by Smith normal form. □

**Theorem 3.2. PROVED, using only the classical decidability of one quadratic equation.** H_2 is decidable.

*Proof.* By Lemma 1.1, disjuncts have s ≤ 4 and e ∈ {0, 1, 2}.
- e = 0: coset nonemptiness.
- e = 2: both products individually affine. Lemma 2.1 gives finitely many H_1 instances; Theorem 3.1 decides them. This covers s = 4 and also s ≤ 3, where the earlier package used Baker–Coates.
- e = 1: one relation μ_1 a_1b_1 + μ_2 a_2b_2 = (affine in y) on a coset of rank s ≤ 4. Parametrising the coset, this is a single quadratic equation in at most four integer unknowns. Solvability of one quadratic equation in integers in any number of unknowns is decidable (KNOWN: C. L. Siegel, *Zur Theorie der quadratischen Formen*, Nachr. Akad. Wiss. Göttingen 1972; F. Grunewald and D. Segal, *How to solve a quadratic equation in integers*, Math. Proc. Cambridge Philos. Soc. 89 (1981)). □

So **m* ≥ 3**. The upper bound is in the package UniversalProductCountReconciled (m* ≤ 99, conditional on a preprint universal system).

**Audit of the earlier package TwoProductSystemsDecidable.** Theorem 2 (H_2 decidable) is correct; its case e = 2, s ≤ 3 relied on Baker–Coates and on a classification of the intersection of two quadrics in A^3 that was only sketched. Lemma 2.1 removes both: the only deep input is now Siegel / Grunewald–Segal. Its Theorem 4 (explicit bound for the cubic family (★)) is a special case of Lemma 2.1 and checks out. In its Theorem 5 the final sentence ("these curves are exactly the curves isomorphic to A¹") is only sketched; nothing else depends on it.

## 4. Three products: what is decided and what is left

Apply Lemma 1.1 to an H_3 instance: disjuncts have s ≤ 6 and e ∈ {0, 1, 2, 3}. For e = 2 the free part Ψ ⊗ Q is a line spanned by a primitive v = (v_1, v_2, v_3) ∈ Z^3: the product vector P = (a_ib_i)_i satisfies P − c(y) ∈ Q·v plus a congruence. Call |{i : v_i ≠ 0}| the **support** of the disjunct.

**Theorem 4.1. PROVED** (the case e = 1 uses Siegel / Grunewald–Segal). The following H_3 disjuncts are decidable:
(a) e = 0;
(b) e = 1 (one quadratic equation in at most six unknowns);
(c) e = 3 (Lemma 2.1, then Theorem 3.2);
(d) e = 2 with support 1.

*Proof of (d).* If v = e_3, products 1 and 2 are individually affine, and product 3 is constrained only by a_3b_3 − c_3(y) ∈ mZ for a fixed m, a condition on y mod m. Split into residue classes; in each surviving class drop constraint 3. What is left is an H_2 instance: Theorem 3.2. □

**The residual class R_3** consists of the disjuncts with e = 2 and support 2 or 3:
- support 2 (v = (v_1, v_2, 0)): one product is individually affine, a_3b_3 = c_3(y), and the other two are tied by one relation v_2 a_1b_1 − v_1 a_2b_2 = (affine);
- support 3: two relations, each linking two products.
In both cases the disjunct is a pair of quadratic equations in at most six unknowns.

**Proposition 4.2 (exact obstruction). PROVED.** (a) H_3 is decidable if and only if R_3 is decidable (as a set of instances). (b) Lemma 2.1 fails on R_3 for a precise reason: no product is bounded by the others, because the free direction lets a coupled pair of products be simultaneously large with a bounded combination. (c) R_3 (support 2) contains: integral points on every Weierstrass cubic y² = x³ + Ax + B (products x·x = p, x·p, y·y with y·y − x·p = Ax + B; decidable by Baker–Coates), integral points on every quartic y² = x⁴ + Ax² + Bx + C (products x·x = p, p·p, y·y; genus ≤ 1, decidable), and the "product × Pell" systems pq = λ(r, t), r² − 2t² = λ′(p, q), whose status is OPEN.

*Proof.* (a) by Lemma 1.1 and Theorem 4.1. (c): the argument maps are (x, x, x, p, y, y), injective in (x, p, y); the product x·x is individually affine and the other two are tied by one relation, so e = 2 with v = (0, 1, 1). For (b), in the product × Pell example, along the lattice points of a strip |r − √2 t| ≤ C the products r·r and t·t are both of size ≍ |t|² while r² − 2t² = O(|t|), so neither is bounded by an affine function of the other arguments. □

So the decidability of H_3 is equivalent to the decidability of these pairs of quadrics. We know no recognised open problem inside R_3, and none of the standard methods (size argument; circle method, which needs many variables; fibration over the products, which needs k ≥ 2n + 1) applies to the support-2 and support-3 strata in general.

## 5. The fixed-shape band

Recall the fixed-shape setting (package ProductSystemsFixedShapeBand): instances of H_n with s unknowns and r linear equations, k = s − r; generic decidability means an algorithm correct on all instances outside a proper Zariski-closed set E of the coefficient space. That package proved generic decidability for k ≥ 2n + 1 (integral Hasse principle by fibration and Ekedahl's sieve, its Theorem 2.4) and for k ≤ n + 1, leaving the band n + 2 ≤ k ≤ 2n, first open cases n = 3, k ∈ {5, 6}.

**Theorem 5.1. PROVED.** Let k ≤ 2n. Outside the proper Zariski-closed set E = {the 2n argument forms do not span (Q^k)*} the instance is determined with e = n, hence (Lemma 2.1) computably equivalent to a finite disjunction of H_{n−1} instances.

*Proof.* For generic data, 2n linear forms on Q^k with k ≤ 2n span the dual space; the failure locus is the vanishing of all k × k minors of the 2n × k matrix of linear parts, a proper closed set (pulled back along the dominant map from instance data to lattice data, as in ProductSystemsFixedShapeBand §1). On the complement φ is injective, so each c_i is affine in the arguments: e = n. □

**Corollary 5.2. PROVED for n = 3 (using Theorem 3.2).** For n = 3 the band {5, 6} is closed: every instance at shapes k ≤ 6 outside E is decidable. Together with Theorem 2.4 of ProductSystemsFixedShapeBand for k ≥ 7, **H_3 is generically decidable at every shape.** In fact more is true: every determined H_3 instance of exact rank 3 is decidable, at any shape, generic or not.

**Corollary 5.3. PROVED (given the cited Theorem 2.4).** If H_{n−1} is decidable, then H_n is generically decidable at every shape. In particular, at the threshold level m* (the least undecidable n), H_{m*} is generically decidable at every shape: its undecidability lives entirely in the proper Zariski-closed set of non-determined instances (k ≤ 2n) and in the exceptional set of Theorem 2.4 (k ≥ 2n + 1).

**Remark 5.4 (what the band was).** The band was open because both the fibration method (positive-dimensional fibres over the products, needs k ≥ 2n + 1) and Runge's method (rational boundary points of a curve, needs k = n + 1) fail there. The size argument uses neither: it works because, at k ≤ 2n, the products are functions of their own factors, so the largest product has a bounded factor. Geometrically, integer points of a generic member at k ≤ 2n lie on finitely many hyperplane sections {a_i = θ} and {b_i = θ}, recursively; for n = 2, k = 4 this re-proves that integral points on these log Calabi–Yau surfaces are not Zariski dense, in contrast with Markoff-type surfaces.

**Remark 5.5 (n ≥ 4).** For n = 4 the band {6, 7, 8} reduces to H_3 instances. By Lemma 2.2, disjuncts with θ ≠ 0 stay determined and recurse to H_2; the only disjuncts that may leave the determined class are θ = 0 disjuncts, which acquire a one-dimensional free direction (a support-≥ 2 relation as in R_3). Deciding these is OPEN; they are exactly where R_3-type instances enter.

## 6. Weakest steps and what was not checked

1. Theorem 3.2 (and Theorem 4.1(b)) rest on the decidability of a single quadratic equation over Z (Siegel 1972; Grunewald–Segal 1981), quoted, not re-read here.
2. Corollaries 5.2–5.3 for k ≥ 2n + 1 rest on Theorem 2.4 of ProductSystemsFixedShapeBand (a written proof with an internal adversarial check, not independently audited).
3. Lemma 1.1 is written in full; the handling of the coset translate in the residue split is routine but was checked only once.
4. Not checked: whether R_3 contains an instance whose decidability is a recognised open problem; whether R_3 can be decided by a fibration over the single determined product (support 2).

## 7. Sources

- C. L. Siegel, Zur Theorie der quadratischen Formen, Nachr. Akad. Wiss. Göttingen, Math.-Phys. Kl. II (1972).
- F. Grunewald, D. Segal, How to solve a quadratic equation in integers, Math. Proc. Cambridge Philos. Soc. 89 (1981).
- A. Baker, J. Coates, Integer points on curves of genus 1, Proc. Cambridge Philos. Soc. 67 (1970) (only for the examples in Proposition 4.2(c)).
- Packages TwoProductSystemsDecidable, ProductSystemsFixedShapeBand, BilinearUsesAndIsotopes, MultiplicativeComplexityThresholds in this repository.
