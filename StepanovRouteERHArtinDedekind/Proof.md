# A Stepanov route to ERH, Artin and Dedekind: a speculative reconstruction

Status: speculative reconstruction from announced statements only; no proof has been released; written argument,
not independently audited.

Source: L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz. Only
statements (all proofs omitted) and a short public announcement are available. The announcement says the ERH proof
goes "via Stepanov", that "more Weil-like ideas aren't quite there yet", that a separate earlier GRH proof exists,
and that for motives "like with Artin I expect automorphy via a particular converse theorem and continuing over the
line", with the case E/Q believed to work.

Labels: KNOWN (cited), KNOWN-IMPLICATION, RECONSTRUCTION (speculative, with a confidence), PROVED (proved here),
KILLED (a candidate mechanism shown not to work).

---

## 0. What exactly is announced (the L-function statements)

- ERH. For every number field F, (s-1) ζ_F(s) extends to an entire function, and every zero with Re s > 0 lies on
  Re s = 1/2. Only Dedekind zeta functions appear.
- Artin. For K a number field, L/K Galois, ρ a nontrivial irreducible complex representation of Gal(L/K): Euler
  factors exist at every finite place (ramified ones via inertia invariants), and the Euler product, for any such
  choice, agrees on Re s > 1 with an entire function. No gamma factors, no functional equation, no automorphy.
- Dedekind. (Quotient) ζ_K/ζ_k is entire for every extension K/k of number fields, Galois or not.
  (Compositum) ζ_{KM} ζ_{K∩M} / (ζ_K ζ_M) is entire for number fields K, M inside a fixed algebraic closure of Q.
- No other statement in the corpus involves a zeta or L-function. The class group and field-counting statements
  (ℓ-torsion ≪ |d|^ε, number fields of given discriminant, Malle-type upper bounds) carry tower-of-exponential
  constants of the same shape as the Diophantine statements, and none of them is a Siegel-type class number lower
  bound or a least-prime bound. This suggests that the field-counting results come from the Diophantine side.

## 1. The derivation DAG for item 7

1. KNOWN-IMPLICATION. ERH ⇒ GRH for all Dirichlet L-functions: ζ_{Q(μ_m)}(s) = ∏_χ L(s, χ*) over characters mod m
   (χ* the primitive character inducing χ), and each L(s,χ*) for χ* ≠ 1 is entire. In the same way ERH gives RH for
   every Hecke L-function of a finite-order character (class field theory: it is a factor of ζ of the class field,
   and it is entire, Hecke).
2. KNOWN-IMPLICATION. ERH + Artin ⇒ RH for every Artin L-function: ζ_L = ∏_ρ L(s,ρ)^{dim ρ}, and if every factor is
   entire, each zero of each factor is a zero of ζ_L. Without Artin, ERH alone controls only the zeros of ζ_L, and
   an Artin L-function could have a zero hidden by a pole of another factor.
3. KNOWN (Aramata 1931, Brauer 1947). ζ_L/ζ_K is entire for L/K Galois. KNOWN (Uchida 1975, van der Waall 1975):
   ζ_K/ζ_k is entire when the Galois closure of K/k is solvable.
4. KNOWN-IMPLICATION. Artin ⇒ Dedekind (Quotient): ζ_K/ζ_k = L(s, Ind_H^G 1 - 1), and Ind_H^G 1 - 1 is a genuine
   character with no trivial constituent (Frobenius reciprocity: the trivial multiplicity in Ind_H^G 1 is 1).
5. PROVED. Artin ⇒ Dedekind (Compositum). Let N be a Galois number field containing K and M, G = Gal(N/Q),
   H1 = Gal(N/K), H2 = Gal(N/M). Then KM is the fixed field of H1 ∩ H2 and K ∩ M is the fixed field of the subgroup
   ⟨H1, H2⟩. By Artin formalism,
   ζ_{KM} ζ_{K∩M} / (ζ_K ζ_M) = L(s, θ), θ = Ind_{H1∩H2} 1 + Ind_{⟨H1,H2⟩} 1 - Ind_{H1} 1 - Ind_{H2} 1.
   For an irreducible representation V, Frobenius reciprocity gives the multiplicity of V in Ind_H 1 as dim V^H.
   Since V^{⟨H1,H2⟩} = V^{H1} ∩ V^{H2}, the multiplicity of V in θ is
   dim V^{H1∩H2} + dim(V^{H1} ∩ V^{H2}) - dim V^{H1} - dim V^{H2} = dim V^{H1∩H2} - dim(V^{H1} + V^{H2}) ≥ 0,
   because V^{H1} + V^{H2} ⊂ V^{H1∩H2}. For V trivial the multiplicity is 1 - 1 = 0. So θ is a genuine character with
   no trivial constituent, and L(s,θ) is a product of Artin L-functions of nontrivial irreducibles, entire under
   Artin. ∎ (Statements of this compositum type are discussed in the literature, e.g. Murty–Raghuram's variations on
   Dedekind's conjecture; the short proof above is included for completeness.)
6. Consequently the announced Dedekind file is a corollary of the Artin file, and the ERH file is logically
   independent of both. That the authors still state Dedekind separately, and in this compositum form, is used as a
   fingerprint in section 5.
7. KNOWN-IMPLICATION (unannounced corollaries of the ERH file exactly as stated): Hooley's 1967 proof of Artin's
   primitive root conjecture uses precisely RH for the Dedekind zeta functions of the Kummer fields Q(μ_k, a^{1/k}).
   So the ERH file implies Artin's primitive root conjecture. Also: Littlewood's effective class number bounds
   L(1,χ_d) ≫ 1/log log |d|, an effective Brauer–Siegel theorem, effective Chebotarev with square-root error
   (Lagarias–Odlyzko), least prime ideal in a Chebotarev class polynomial in the discriminant (Lagarias–Montgomery–
   Odlyzko), and determinism of Miller's primality test (Miller 1976, Bach 1990).

## 2. Bombieri's version of Stepanov over a finite field (the template)

KNOWN (Stepanov 1969 onward; Bombieri, Séminaire Bourbaki exp. 430, 1973). Let C/F_q be smooth projective of genus g,
q = p^{2a} a square with q > (g+1)^4, P0 ∈ C(F_q), N = #C(F_q). Write L(m) = H^0(C, O(m P0)).

- S1 (auxiliary space). For f_i ∈ L(A), g_i ∈ L(B), consider F = Σ_i f_i^{√q} g_i^q. If √q A < q, then F = 0 forces a
  relation only of the expected kind: choosing g_i from a basis with distinct pole orders at P0, the map
  (f_i) ↦ Σ f_i^{√q} g_i^q is injective. So the space has dimension about ℓ(A)·ℓ(B).
- S2 (restriction to the Frobenius graph). On rational points, g^q(x) = g(Frob x) = g(x). So F agrees on C(F_q) with
  G = Σ f_i^{√q} g_i ∈ L(√q A + B). Linear algebra: if ℓ(A) ℓ(B) > √q A + B + 1 - g, choose (f_i) ≠ 0 with G ≡ 0.
  Then F ≠ 0 (by S1) but F vanishes at every point of C(F_q) \ {P0}.
- S3 (multiplicity for free). F = (Σ f_i g_i^{√q})^{√q} is a √q-th power, because the √q-th power map is additive in
  characteristic p. So each zero has order ≥ √q.
- S4 (degree). F ∈ L(√q A + q B), so √q (N - 1) ≤ √q A + q B.
- S5 (parameters). With ℓ(m) ≥ m + 1 - g, choosing A and B of size about √q + g satisfying the inequality of S2
  and dividing S4 by √q gives (Bombieri's optimisation) N ≤ q + 1 + (2g+1)√q.
- S6 (lower bound, Bombieri's twist trick). For a Galois cover X → P^1 with group G, the twisted counts
  N_σ = #{x : Frob x = σ x} satisfy Σ_σ N_σ = |G| (q+1) up to ramified points; each N_σ is the count of a twisted form
  of X, so S5 bounds each from above; subtracting gives a lower bound for N_1, hence for any quotient X/H.
- S7 (all extensions; rationality). Apply S1–S6 over F_{q^n} for all n: |Σ_i α_i^n| ≤ C q^{n/2} with C independent of
  n. Then Σ_n (Σ_i α_i^n) t^n converges for |t| < q^{-1/2}, so every |α_i| ≤ √q; the functional equation gives
  equality.

Note what is NOT used: no cohomology, no intersection theory, no positivity (Castelnuovo–Severi / Hodge index). That
is the sense in which Stepanov is "less Weil-like".

## 3. The transport to Spec O_K: five inputs, two of them new

The arithmetic counterpart of "#C(F_{q^n}) for all n" is the prime-power count ψ_K(x) = Σ_{N𝔞 ≤ x} Λ_K(𝔞) for all
real x ("Frobenius of size x"), and the counterpart of S7 is:

- KNOWN (Landau; see Ingham, The Distribution of Prime Numbers). If ψ_K(x) = x + O(x^{θ+ε}), then ζ_K'/ζ_K is
  holomorphic on Re s > θ, so ζ_K has no zeros there. With θ = 1/2 and the functional equation this is RH for ζ_K.

So a Stepanov proof of ERH must prove ψ_K(x) = x + O_{K,ε}(x^{1/2+ε}) by an auxiliary-function argument. The five
inputs, matched to S1–S5:

- (I1) Riemann–Roch with dimension counts for "functions of degree ≤ D" on Spec O_K ∪ {∞}. KNOWN in Arakelov form:
  h^0 of Arakelov divisors (van der Geer–Schoof 2000; Groenewegen 2001), deg D - log √|d_K| + O(1) lower bounds.
- (I4) Degree bound: a nonzero section vanishes to total weighted order at most its degree. KNOWN: product formula.
- (I5) Trace formula: fixed-point counts ↔ zeros. KNOWN: Weil's explicit formula (1952), the arithmetic
  Lefschetz formula in the reading of Deninger and Connes.
- (I2) A Frobenius-twisted self-product. A space of sections on a "square" Spec O_K ×_abs Spec O_K, with a twisted
  diagonal Γ_x (graph of the size-x Frobenius) such that pulling back along Γ_x and along the diagonal Δ agree on
  the "points" of Γ_x ∩ Δ (the prime powers of norm x, in the sense of (I5)), and pullback along Γ_x multiplies
  degrees by x on the second factor (the arithmetic version of g ↦ g^q). NEW.
- (I3) A multiplicity mechanism: an additive half-Frobenius (size √x) on the first factor, so that auxiliary
  sections are √x-th powers along it and vanish to order ≥ √x at every fixed point. NEW.

RECONSTRUCTION (confidence moderate, 0.5): the "right definition" (absolute shtuka) is exactly what supplies (I2) and
(I3). Shtuka-style: a vector bundle on the absolute square with a modification along the graph of Frobenius, as in
Drinfeld's shtukas on X × X with Frob × id. Two features fit the announcement:

- A Frobenius FLOW (all real sizes x, as in Connes' scaling action on the adele class space, or Deninger's flow)
  automatically contains the half-Frobenius √x. Bombieri needs q to be a square; for a flow this is free. The
  exponent 1/2 of RH is the balance point √q A ≈ q B in S5.
- The same square supplies a derivation: differentiation along the first factor kills everything pulled back from the
  second factor (the arithmetic counterpart of d(g^q) = 0). This is the relative derivation that a Mason–Stothers /
  Kodaira–Spencer proof of abc needs on Spec Z. So one definition unlocks both the Stepanov argument and the
  Diophantine height inequalities, consistent with "everything was ready" once it was found.

KILLED (as the supplier of (I2)/(I3)):
- Borger's λ-structure on Z alone: the Adams operations ψ^n act as the identity on Z, so the Frobenius graph
  coincides with the diagonal and S2 carries no information. λ-structures are needed on a thickening (Witt vectors),
  not on Z itself.
- Buium's p-derivations alone: one prime at a time, with no flow across primes; they give a local multiplicity
  mechanism at p but no global fixed-point count, so (I5) cannot be invoked. They remain plausible for the
  Diophantine side.
- Weil-type positivity on Spec Z × Spec Z (an arithmetic Hodge index or Castelnuovo inequality). This is excluded by
  the announcement ("Weil-like ideas aren't quite there"), not killed mathematically.

## 4. The lower bound, Siegel zeros, and Artin

### 4.1 One-sided bounds leave exactly the Siegel zeros

PROVED (standard argument). Suppose only the upper bound ψ_K(x) ≤ x + C x^θ holds for x ≥ x0. Then
G(x) = x + C x^θ - ψ_K(x) ≥ 0, and its Mellin transform ∫ G(x) x^{-s-1} dx equals
1/(s-1) + C/(s-θ) + ζ_K'(s)/(s ζ_K(s)) plus a function holomorphic on Re s > 0. The pole at s = 1 cancels. By
Landau's theorem on Mellin transforms of nonnegative functions, the abscissa of convergence σ_c is a singularity on
the real axis. For real s > θ the only possible singularities are real zeros of ζ_K. So: an upper bound alone gives
"no zeros in Re s > θ" if and only if ζ_K has no real zeros in (θ, 1). The same holds for a lower bound alone.

Consequence (KNOWN-IMPLICATION): the Stepanov upper bound S5 alone cannot exclude Siegel zeros. The arithmetic version
of Bombieri's twist step S6 is where Siegel zeros must be excluded. The natural version: for L/K Galois with group G,
the Chebotarev counts ψ(x; C) satisfy Σ_C ψ(x; C) = ψ_K(x). An upper bound for each class, plus an exact count for a
base object, gives a lower bound for each class. Over F_q the base is P^1 with exact count q + 1. Over Z the base must
be an absolute object whose count is exactly the main term x (the pole at s = 1), with Spec O_K a Galois-twistable
cover of it. RECONSTRUCTION (confidence low, 0.3): the definition provides such a base; otherwise the Siegel zero
obstruction is the main obstacle.

### 4.2 Artin off the line, and "continuing over the line"

KNOWN-IMPLICATION. Suppose Stepanov bounds hold for every Chebotarev class in L/K:
ψ(x; C) = (|C|/|G|) x + O(x^{1/2+ε}). Then for every nontrivial irreducible χ, Σ_𝔭 χ(Frob_𝔭) log N𝔭 (over prime
powers) is O(x^{1/2+ε}). So -L'/L(s,χ) is holomorphic on Re s > 1/2. L(s,χ) is meromorphic (Brauer), so it has
neither zeros nor poles on Re s > 1/2. The functional equation (Artin, via Brauer) maps Re s < 1/2 to Re s > 1/2 with
χ replaced by the conjugate character (also nontrivial and irreducible). So the only possible poles lie ON Re s = 1/2.

KILLED (as a way to finish Artin): no count bound, one-sided or two-sided, sees the sign of the multiplicity. A pole
at ρ contributes +x^ρ/ρ to the explicit formula and a zero contributes -x^ρ/ρ. Both are O(x^{1/2}). Heilbronn-
character positivity does not finish either: θ_{s0} = Σ_χ ord_{s0}L(s,χ) · χ restricts to a genuine character on
every cyclic subgroup (Hecke L-functions are entire), but this does not force θ_{s0} to be genuine. Stark's lemma
(Stark 1974) finishes only when ord_{s0} ζ_L ≤ 1, that is, under simplicity of zeros, which nothing here gives.

RECONSTRUCTION (confidence 0.45). "Continuing over the line" is literally removing possible poles on Re s = 1/2,
through a converse theorem that tolerates poles. Supporting facts:
- KNOWN (Booker, Annals 158 (2003)): a non-automorphic L-function of a 2-dimensional complex Galois representation
  over Q has infinitely many poles. KNOWN (Booker–Krishnamurthy, IMRN 2014): Weil's converse theorem with finitely
  many poles allowed for the untwisted L-function.
- Every twist of an Artin L-function by a finite-order Hecke character is again an Artin L-function. So the whole
  twist family entering a GL(1)-twist converse theorem is controlled by the Stepanov bound (no zeros or poles off the
  line), and all twists satisfy functional equations.
- The "particular converse theorem" would then be a GL(n) converse theorem with GL(1) twists only, poles allowed on
  the critical line, giving automorphy (strong Artin) and hence holomorphy (Godement–Jacquet). For n ≥ 3 such a
  theorem would itself be new (Cogdell–Piatetski-Shapiro need GL(n-2) twists).

Competing reading (confidence 0.35): the definition yields a Galois-equivariant cohomology H^1(Spec O_L) with a
Frobenius flow, with L(s,ρ) = regularised det of the flow generator on the ρ-isotypic part of H^1. Then Artin and
Dedekind are formal, as Weil's proof of Artin holomorphy over function fields is: H^0 and H^2 carry only the trivial
representation. Stepanov is used only for the size of eigenvalues. Under this reading the converse-theorem sentence
refers to motives only, and "like with Artin" means "as for strong Artin". The Compositum fingerprint (section 5)
favours a Galois-equivariant space; the converse-theorem sentence favours 4.2.

### 4.3 Why ERH and Artin are proved, but GRH is labelled separate

RECONSTRUCTION (confidence 0.6). Stepanov transports exactly to L-functions that have function-field counterparts
counted by Frobenius fixed points: Dedekind zetas and Artin L-functions, i.e. weight-zero Artin motives. Over a
function field with finite constant field, every idele class character is of finite order times |·|^s, because the
degree-zero idele class group is profinite. So Grössencharacters of infinite order (with nontrivial archimedean
angle) and Maass forms have no counterpart, no fixed-point interpretation, and fall outside a Stepanov argument. A
"GRH" covering them, or general automorphic L-functions, needs a different and harder proof. This matches the
announced split: ERH via Stepanov; GRH separate and "hard-fought".

### 4.4 Why "E/Q works" and motives need a converse theorem

RECONSTRUCTION (confidence 0.55). For E/Q, Frobenius counts #E(F_p) = p + 1 - a_p are fixed-point counts on the
arithmetic surface, so a Stepanov bound
Σ_{p^k ≤ x} (α_p^k + β_p^k) log p = O(x^{1+ε}) (unitary normalisation x^{1/2+ε})
is the natural target. Because E/Q is modular (Wiles; Taylor–Wiles; Breuil–Conrad–Diamond–Taylor), L(E,s) is entire
with a functional equation, so there is no pole-on-the-line problem and the bound alone gives RH for L(E,s). For a
general motive M, the bound continues -L'/L(s,M) only across the line of absolute convergence into the half-plane
right of the centre ("continuing over the line" in the second sense). Meromorphy, the functional equation and the
left half need automorphy, hence a converse theorem. This fits the announcement precisely: E/Q is the case where the
automorphy input is already known.

## 5. Forensics: what the statement normalisations say

- ERH is stated for Dedekind zetas of all number fields, not for Hecke or automorphic L-functions. This is consistent
  with 4.3. RH for Dirichlet L-functions is not stated separately, which is consistent with it being an immediate
  corollary (item 1).
- Artin is stated over an arbitrary base K, with Euler factors at ramified places, and only as holomorphy. Nothing
  about functional equations, conductors or automorphy appears. Strong Artin is not announced. If the 4.2 mechanism
  is right, strong Artin (at least in dimension 2, via Booker's theorem) is an unannounced by-product: a falsifiable
  prediction.
- Dedekind is stated both for non-Galois quotients and in the compositum form. Both are formal corollaries of Artin
  (items 4–5). The compositum form is the characteristic polynomial of Frobenius on H^{H1∩H2}/(H^{H1}+H^{H2}) for a
  G-module H: the natural statement for someone who has a Galois-equivariant space. Weak evidence for the competing
  reading of 4.2.
- None of the class group or field-counting statements uses zeta input (no Siegel bound, no least prime). Their
  constants match the Diophantine statements. So L-function results do not appear to feed the Diophantine results
  (consistent with ERH being a sibling consequence of the definition, not an ingredient).
- Only the half-plane Re s > 0 is stated for zeros. This matches a proof that bounds zeros on Re s > 1/2 and reflects
  them with the functional equation, the shape a Landau/Mellin finish (section 3) produces.

## 6. Predictions not in the announcement (falsifiable)

1. Artin's primitive root conjecture (Hooley's argument needs exactly the announced ERH). High confidence that this
   follows from the announced statements; no new input needed.
2. Effective unconditional Chebotarev with square-root error, a polynomial bound for the least prime in a Chebotarev
   class, effective Siegel (no exceptional zero), and effective Brauer–Siegel. High confidence they follow from ERH;
   their absence from the list is a minor puzzle (perhaps judged routine).
3. Strong Artin, at least for 2-dimensional representations over Q (Booker 2003 plus Artin holomorphy for all
   twists). Medium confidence.
4. RH for L(E,s) over Q, and for L-functions of modular forms of all weights. Medium (announcement says "believed to
   work").
5. Not predicted: simplicity of zeros, linear independence of ordinates, RH for Grössencharacters of infinite order or
   for Maass forms (these need archimedean input with no function-field counterpart).
6. Effective explicit constants in ψ_K(x) - x of the form C √x log x (log x + log |d_K|) (the Stepanov degree count
   produces explicit constants, as in Bombieri's (2g+1)√q, with g replaced by log|d_K|).

## 7. Ranking of reconstructions

1. (0.45) Absolute shtuka gives a Frobenius-twisted square with a flow and a relative derivation. Stepanov–Bombieri
   S1–S5 transported via (I1)–(I5) gives an upper bound. An arithmetic twist step S6 against an exact-count absolute
   base gives the lower bound and excludes Siegel zeros. Chebotarev-class bounds put Artin zeros and poles on the
   line; a pole-tolerant GL(1)-twist converse theorem removes the poles ("continuing over the line"). Dedekind
   follows from Artin.
2. (0.35) Same Stepanov core, but the definition also yields a Galois-equivariant H^1, making Artin and Dedekind
   formal; the converse theorem concerns motives only.
3. (0.1) The ERH proof is Stepanov-type only in the auxiliary-polynomial sense (in the style of Heath-Brown's
   treatment of character sums) applied to some zeta-related exponential sum, with no geometric Frobenius at all.
   Disfavoured because nothing then explains Artin or Dedekind.
4. (0.1) Something else.

## 8. Weakest steps and open points

- (I2)/(I3) are interfaces, not constructions. No known structure on Spec Z gives a nontrivial Frobenius graph with
  the q-th power identity on fixed points.
- The arithmetic twist step S6 (exact-count base) is the place where Siegel zeros must die. Nothing known suggests
  how; this is the least supported step of the reconstruction.
- The pole-tolerant GL(1)-twist converse theorem for n ≥ 3 is not known.
- Uniformity: S7 needs constants independent of the Frobenius size x, the counterpart of g fixed while n → ∞.
  Arithmetically g becomes log |d_K|, which is fixed, so this is fine. But the Arakelov Riemann–Roch error terms in
  (I1) must be uniform in x, which is not automatic.
- Not checked: any primary source beyond the statements and the announcement; the details of Murty–Raghuram; whether
  the Booker–Krishnamurthy pole allowance covers infinitely many poles on a line.

## References

- L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz.
- S. A. Stepanov, papers on the number of points of hyperelliptic curves (1969–1972).
- E. Bombieri, Counting points on curves over finite fields (d'après S. A. Stepanov), Sém. Bourbaki exp. 430 (1973).
- A. Weil, Sur les "formules explicites" de la théorie des nombres premiers (1952).
- E. Landau; A. E. Ingham, The Distribution of Prime Numbers (1932).
- H. Aramata (1931/33); R. Brauer (1947); K. Uchida (1975); R. W. van der Waall (1975).
- H. M. Stark, Some effective cases of the Brauer–Siegel theorem, Invent. Math. 23 (1974).
- C. Hooley, On Artin's conjecture, J. reine angew. Math. 225 (1967).
- J. C. Lagarias, A. M. Odlyzko (1977); Lagarias, Montgomery, Odlyzko (1979).
- G. L. Miller (1976); E. Bach (1990).
- A. R. Booker, Poles of Artin L-functions and the strong Artin conjecture, Ann. of Math. 158 (2003) 1089–1098.
- A. R. Booker, M. Krishnamurthy, Weil's converse theorem with poles, IMRN 2014.
- J. W. Cogdell, I. I. Piatetski-Shapiro, Converse theorems for GL_n (1994, 1999).
- G. van der Geer, R. Schoof, Effectivity of Arakelov divisors and the theta divisor of a number field (2000).
- C. Deninger, papers on dynamical systems and the explicit formulas (1990s); A. Connes, trace formula and the zeros
  of the Riemann zeta function (1999); J. Borger, λ-rings and the field with one element; A. Buium, arithmetic
  differential equations; V. Drinfeld, shtukas.
- M. R. Murty, A. Raghuram, variations on a conjecture of Dedekind (2000).
- A. Wiles; R. Taylor–A. Wiles (1995); C. Breuil, B. Conrad, F. Diamond, R. Taylor (2001).
