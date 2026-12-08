# Adams Frobenius descent and the archimedean gap: proofs

Notation. Λ = Z[q, q^{-1}] with the Adams Frobenius F_m(f)(q) = f(q^m) for m ≥ 2 (the canonical F₁-model of
G_m in Borger's sense). For a ∈ C^× write ev_a : Λ → C, f ↦ f(a). The Weil height on Q̄ is h. In F_q(t) the
Artin–Schreier operator is ℘(w) = w^p − w.

Tags: PROVED (complete argument here), KNOWN (cited), RECONSTRUCTION (reading of a cited argument).

---

## 1. Where the Frobenius channel enters the function-field proofs (KNOWN, recalled)

In Pheidas's proof that H10(F_q(t)) is undecidable (q odd; Videla for q even) and in its extensions to global
function fields (Shlapentokh, Eisenträger), the relation "y is a p^s-th power of x for some s" is made
existential using the absolute Frobenius x ↦ x^p. The forward half of the characterisation is the telescoping
identity

    t^{p^s} − t = ℘(t + t^p + ... + t^{p^{s−1}}),          (1.1)

which needs ℘ to be additive. The converse half is a pole count: if w has a pole of order k at a place v, then
℘(w) has a pole of order pk there, so negative valuations of elements of ℘(K) are divisible by p at every place
("pole law"), and orders at the two places 0 and ∞ of t are read modulo powers of p. (Architecture recalled from
Pheidas 1991 and Videla 1994; the exact form of the converse should be checked against the sources.)

Three ingredients are used: (F) a Frobenius that is a ring endomorphism moving t to t^p; (AS) an additive
operator ℘ = F − id whose image obeys an integer pole law; (P) integer pole orders at every place, including ∞.
Sections 2–5 show what survives of (F), (AS), (P) in characteristic 0.

## 2. Exact Frobenius on one element (PROVED)

**Theorem 2.1.** Let K be a number field, R ⊆ K a subring, φ : R → R a unital ring endomorphism, m ≥ 2, and
a ∈ R with φ(a) = a^m. Then a = 0 or a is a root of unity whose order N is prime to m.

*Proof.* R is torsion-free and R ⊗ Q is the Q-span L of R inside K, a Q-subalgebra of a finite field extension,
hence a field. φ ⊗ Q is a Q-algebra endomorphism of L. Its kernel is an ideal of the field L not containing 1,
so it is 0; then φ ⊗ Q is an injective Q-linear endomorphism of the finite-dimensional space L, hence an
automorphism σ of L, and σ(a) = a^m. The Weil height is invariant under field automorphisms and h(a^m) = m h(a).
So m h(a) = h(a), h(a) = 0, and by Kronecker's theorem a = 0 or a is a root of unity. If a = ζ has order N, then
σ(ζ) = ζ^m has order N because σ is injective, so gcd(m, N) = 1. ∎

Comparison. In characteristic p the absolute Frobenius is a ring endomorphism of every F_p-algebra and moves every
non-constant element of F_q(t) to an element of p times its height. Theorem 2.1 says that in a number field no
subring carries a ring endomorphism that is an exact m-th power on even one element of positive height. The
obstruction K1 of ObstructionsAbsoluteFrobeniusDerivation (lifts of Frobenius modulo p for all elements and all p
force F = Q) is the "approximate, all elements" version; Theorem 2.1 is the "exact, one element" version, and it
holds over every number field including Q.

## 3. Descent of the Adams Frobenius along specialisations (PROVED)

Say that F_m *descends along a* if F_m(ker ev_a) ⊆ ker ev_a, i.e. f(a) ↦ f(a^m) is a well-defined map on
ev_a(Λ) = Z[a, a^{-1}]. When it is well defined it is automatically a ring endomorphism sending a to a^m.

**Theorem 3.1.** Let a ∈ C^× and m ≥ 2.
(i) If a is transcendental, F_m descends along a.
(ii) If a is algebraic, F_m descends along a if and only if a is a root of unity of order N with gcd(m, N) = 1.
In that case the induced map is the automorphism σ_m : ζ ↦ ζ^m of Z[ζ_N], i.e. the Artin symbol of m in
Gal(Q(ζ_N)/Q) ≅ (Z/N)^×.
(iii) In case (ii) the F_m-orbit of a, {a^{m^s} : s ≥ 0}, is finite, of size the order of m in (Z/N)^×. In case
(i) it is infinite.

*Proof.* (i) ker ev_a = 0. (ii) If F_m descends, the induced ring endomorphism of Z[a, a^{-1}] ⊆ Q(a) sends a to
a^m, so Theorem 2.1 applies: a is a root of unity of order N prime to m. Conversely, if a = ζ is a primitive N-th
root of unity with gcd(m, N) = 1, then ker ev_ζ = Φ_N(q)Λ, and Φ_N(q^m) vanishes at every primitive N-th root of
unity (their m-th powers are again primitive N-th roots), so Φ_N(q) divides F_m(Φ_N(q)) and the kernel is
preserved. The induced map sends ζ to ζ^m. (iii) is immediate. ∎

**Corollary 3.2.** The points of the q-line at which the Adams Frobenius F_m acts on the residue ring are: all
transcendental points, and the cyclotomic points of order prime to m. At algebraic points the induced action is
a Galois automorphism of Q(ζ_N) with finite orbits. At q = 1 (the copy Δ of Spec Z, N = 1) it is the identity.

Reading. In F₁ language the cyclotomic points are the F_{1^N}-points (F_{1^N} = {0} ∪ μ_N, Kapranov–Smirnov) and
the induced action is the Frobenius of F_{1^∞} over F₁, i.e. Gal(Q^ab/Q) ≅ Ẑ^× through the cyclotomic character.
So the Adams Frobenius reaches algebraic numbers only inside Q^ab, and there only as Galois action with finite
orbits. This is a precise form of "Frobenius has legs at Δ" (AdamsFixedPointsForceLegs, 15f4db4): on Δ itself the
Frobenius is trivial, and away from the cyclotomic locus it is not a function of the specialised value at all.

## 4. The q-line realises (F), (AS), (P) (PROVED)

**Proposition 4.1.** On Λ, F_m is an additive ring endomorphism, ℘_m := F_m − id is additive, and

    q^{m^s} − q = ℘_m(q + q^m + ... + q^{m^{s−1}}).          (4.1)

For f ∈ Λ, let ord_∞ f = −deg_q f and ord_0 f = lowest exponent. If ord_∞ f = −d < 0 then
ord_∞ ℘_m(f) = −md; if ord_∞ f ≥ 0 then ord_∞ ℘_m(f) ≥ 0. Symmetrically at q = 0. So the pole law holds at both
places of G_m with integer orders.

*Proof.* Additivity is clear, (4.1) telescopes. If f has leading term c q^d with d > 0, then F_m f has leading
term c q^{md} and md > d, so ℘_m(f) has degree md. If deg f ≤ 0, both F_m f and f have degree ≤ 0. The case
q = 0 is the same with lowest exponents. ∎

So the function-field mechanism exists verbatim over Z, but on the transcendental line: the q-line is a
"function field over Z". This is consistent with what is already known: Z[q] and Q(q) have undecidable H10
unconditionally (Denef 1978, polynomial rings over domains of characteristic 0 and K(t) for formally real K).
Theorem 3.1 says the mechanism cannot be pushed down to any algebraic specialisation of positive height.

## 5. Integer pole laws in characteristic 0 (PROVED)

Let K be a field. For an additive subgroup A ⊆ K, an absolute value |·| on K, an integer m ≥ 1 and a scale λ > 0,
say that A obeys the *mod-m pole law at |·|* if every a ∈ A with |a| > 1 satisfies dist(log|a| / λ, mZ) < 1/4.
(For ℘(F_q(t)) at a place v, with λ = log q^{deg v}, the distance is 0 at every place; this is the law used in §1.)

**Theorem 5.1 (archimedean places).** If |·| is archimedean, the only additive subgroup of K obeying a mod-m pole
law at |·| (any m ≥ 1, any λ > 0) is A = 0.

*Proof.* |·| restricted to Q is a power of the usual absolute value (Ostrowski), so |n| = n^c with c ∈ (0, 1].
Let 0 ≠ a ∈ A. Then na ∈ A for all n ≥ 1, and u_n := log|na| / λ = (c log n + log|a|)/λ tends to infinity with
increments u_{n+1} − u_n = (c/λ) log(1 + 1/n) tending to 0. Choose n_0 with increments < 1/8 for n ≥ n_0 and
u_{n_0} > 0. The sequence then enters every interval of length 1/8 to the right of u_{n_0}, in particular an
interval around mk + 1/2 (k large) of radius 1/16, where the distance to mZ is at least 7/16 > 1/4, and there
|na| > 1. Contradiction. ∎

**Proposition 5.2 (finite places).** Let K have characteristic 0 and a discrete valuation v with residue
characteristic ℓ and e = v(ℓ) ≥ 1. If an additive subgroup A obeys "v(a) < 0 ⇒ m | v(a)" and contains an element
with v(a) < −e, then m | e.

*Proof.* ℓa ∈ A and v(ℓa) = v(a) + e < 0, so m divides both v(a) and v(a) + e. ∎

The transported Pheidas argument needs the law at places where elements of the orbit have arbitrarily deep poles,
so Proposition 5.2 restricts it to places whose absolute ramification index is divisible by m, and Theorem 5.1
excludes every archimedean place. In F_q(t) the law holds at every place because the prime field F_p is bounded at
every place; in characteristic 0 the prime field Z is unbounded at the archimedean places and has positive
valuation at ℓ.

## 6. Characteristic one and hyperfields (PROVED, small)

**Proposition 6.1.** In a semiring S with 1 + 1 = 1 the only element with an additive inverse is 0. Hence no
operator of the form F − id exists on a characteristic-one semiring other than on 0.

*Proof.* x + x = x(1 + 1) = x. If x + y = 0 then x = x + (x + y) = (x + x) + y = x + y = 0. ∎

**Proposition 6.2.** Let T = R ∪ {−∞} be Viro's tropical hyperfield: multiplication is ordinary addition, and the
hyperaddition is a ⊞ b = {max(a, b)} for a ≠ b and a ⊞ a = [−∞, a]; the hyperinverse of a is a. Then
F_m(a) = ma is a hyperfield endomorphism, the Artin–Schreier hyperoperator ℘_m(a) = F_m(a) ⊞ a equals {ma} for
a > 0, and repeated hypersums a ⊞ ... ⊞ a contain a and nothing larger. So T escapes both Theorem 5.1 and
Proposition 6.1 and obeys the pole law with λ = 1 on integral values.

*Proof.* For a ≠ b, F_m(a ⊞ b) = {m max(a, b)} = ma ⊞ mb; for a = b, m[−∞, a] = [−∞, ma] = ma ⊞ ma.
Multiplicativity is m(a + b) = ma + mb. For a > 0, ma ≠ a and ma ⊞ a = {ma}. A hypersum of copies of a is a
subset of [−∞, a] containing a. ∎

T retains only the archimedean size (it is the image of C under log|·| with Maslov dequantisation of the
addition), so it carries no Diophantine information about K by itself. It shows the three constraints are not
jointly contradictory.

## 7. The gap, stated as requirements (summary of §§2–6 with K1, K3 and 15f4db4)

A structure that transports the Frobenius channel of the function-field undecidability proofs to a number field K
must have:

- G1 (ultrametric infinity). The archimedean places must carry integer orders compatible with addition. By
  Theorem 5.1 this cannot happen inside K or any field of characteristic 0 with its archimedean absolute values.
- G2 (not idempotent). The archimedean component must keep (hyper)inverses: by Proposition 6.1 a
  characteristic-one component (the Connes–Consani scaling site, R_max) has no Artin–Schreier operator.
  Multivalued addition (Proposition 6.2) is the minimal escape among the standard F₁ frameworks.
- G3 (correspondence, not map). By Theorems 2.1 and 3.1 the Frobenius cannot descend to K except on cyclotomic
  points, where orbits are finite. So the link to K must be a relation (an existential definition of the
  exponent relation D_m of FunctionFieldUndecidabilityTransportDictionary), not a ring map.
- G4 (legs). On the Diophantine locus Δ ≅ Spec O_K the Frobenius is trivial or undefined (Corollary 3.2; legs
  forced at Δ by 15f4db4). Any argument must read Frobenius data off Δ and bring back only a definable relation.
- G5 (heights). For the height side, Cartier-type relations are product-formula neutral (K3), so the saving must
  come from the new archimedean metric, not from the derivative step.

G1, G2 and G3 are new here in this form; G4 and G5 restate 15f4db4 and K3 in the Diophantine setting.

## References

Borger (Λ-rings and the field with one element, 2009). Kapranov–Smirnov (cohomology determinants and reciprocity
laws: number field case, 1995 preprint). Connes–Consani (the arithmetic site 2014; geometry of the scaling site
2017; the hyperring of adèle classes 2011). Viro (hyperfields for tropical geometry I, 2010). Pheidas (Hilbert's
tenth problem for fields of rational functions over finite fields, Invent. Math. 1991). Videla (Hilbert's tenth
problem for rational function fields in characteristic 2, 1994). Shlapentokh (Hilbert's tenth problem: an
introduction to logic, number theory and computability, 2007). Eisenträger (global function fields of
characteristic 2, 2003). Denef (Diophantine problem for polynomial rings and fields of rational functions, 1978).
Kronecker (algebraic integers with all conjugates on the unit circle). Ostrowski.
