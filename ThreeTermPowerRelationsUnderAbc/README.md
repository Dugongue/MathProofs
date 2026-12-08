# Three-term power relations under abc: the length-three wall moves to χ ≥ 1

**Status: conditional on abc over Q. Explicit bounds use abc with an explicit constant C(ε). Decidability uses effective abc over Q (abc_Q^eff). Statements marked unconditional use no form of abc. Informal, not independently audited.** The finiteness statements in Theorems 1 and 2 are classical consequences of abc (Fermat–Catalan and Pillai type). What is new is the explicit uniform form, the decidability trichotomy, and the crossing with the read-out and length-three laws of this repository.

> **Note (2026-12-08).** "The genus-one oracle G1, i.e. finiteness of Sha" should read "the genus-one oracle G1, which is Turing-equivalent to computing Mordell–Weil ranks (`afb184d`). Finiteness of Sha, or the rank part of BSD, is a sufficient hypothesis for it." The Euclidean reduction is ≤_T only, as Theorem 3 states. Equivalence with G1 is not established: (2,4,4) is exactly the rank problem for y² = x³ + Dx, and the j = 0 side is open (`174198e`). Summaries elsewhere that write "Euclidean ≡ G1" should be read as ≤.

## The question

The laws of the programme place the creation of undecidability at two keys (BilinearReadOutIgnitionLaw `2eb5f05`, LengthThreeClosingRelationLaw `8d55ded`):
- a cancellative relation of length three;
- a read-out of rank ≥ 2.

Over Z, the abc equation a + b = c with gcd(a, b) = 1 *is* the cancellative length-three relation. A power term A·x^p carries a two-parameter read-out, its base and its exponent. So we ask what abc does to three-term power relations. The answer is that it closes the hyperbolic ones completely and leaves exactly three channels open. Each open channel is realised by an infinite family, and the channel DPRM actually uses is one of them.

## Results

| # | Statement | Form | Status |
|---|---|---|---|
| Thm 1 | Primitive solutions of A x^p + B y^q = C z^r with χ = 1/p + 1/q + 1/r < 1, with exponents also unknown, satisfy max\|term\| ≤ C(1/83)^{83}·\|ABC\|^{84}. Uniformly over all hyperbolic signatures, the solutions with \|x\|, \|y\|, \|z\| ≥ 2 form a finite computable set | explicit abc | proved (classical finiteness; explicit constant ours) |
| Thm 2 | A x^p − B y^q = C ≠ 0 with p, q ≥ 2, (p, q) ≠ (2, 2), \|x\|, \|y\| ≥ 2: max\|term\| ≤ (C(1/11)·\|C\|·\|ABC\|^{12/11})^{11}. So every unbounded family is Pell-type (p = q = 2) | explicit abc | proved (Pillai type, classical under abc) |
| Thm 3 | Signature trichotomy for deciding primitive solvability. Hyperbolic: decidable. Euclidean: ≤_T the genus-one oracle with local conditions, and abc-inert. Spherical: decidable unconditionally | abc_Q^eff for hyperbolic | H: proved; E: proved; S: sketch (Beukers quoted) |
| Thm 4 | The length-three wall under abc: a primitive three-term power relation carries an unbounded parameter only if χ ≥ 1. Non-primitive relations carry one in every signature. All four escape routes are realised | abc_Q^eff | proved |
| Prop 5 | No proved wall moves. Every unconditional Σ⁰₁-completeness of the programme stays. In C[t], where abc holds (Mason–Stothers), H10 is undecidable through the Pell channel X² − (t² − 1)Y² = 1 | none | unconditional |
| Thm 6 | Extreme statement: under abc_Q^eff, an undecidable Diophantine family over Z needs ≥ 3 unknowns, infinitely many instances with an abc-inert component of dimension ≥ 2, unbounded solution sets only on A¹/Pell curves or inert pieces, and exponent read-out only through χ ≥ 1 or non-primitive relations | abc_Q^eff | proved, assembled from Thms 1–4 and AbcCoreLawForDiophantineDecision `ad51da3` |

## 1. Hyperbolic signatures: the read-out cap

Fix nonzero integers A, B, C. A solution (x, y, z, p, q, r) of

  A x^p + B y^q = C z^r,  p, q, r ≥ 1,

is **primitive** if the three terms have gcd 1. Because they satisfy a linear relation, they are then pairwise coprime. The signature is χ = 1/p + 1/q + 1/r. If some exponent is 1 then χ > 1. Among integer triples with χ < 1, the maximum of χ is 41/42, attained at (2, 3, 7).

**Theorem 1.** Assume abc with constant C(ε). Every primitive solution with χ < 1 satisfies

  M := max(|Ax^p|, |By^q|, |Cz^r|) ≤ C(1/83)^{83} · |ABC|^{84}.

Hence the set of primitive solutions with χ < 1 and |x|, |y|, |z| ≥ 2 is finite. Every exponent is ≤ log₂ M, so the set is computable under abc_Q^eff, uniformly in (A, B, C) and over all hyperbolic signatures at once.

*Proof.* We have rad(Ax^p · By^q · Cz^r) ≤ |ABC|·|x||y||z| ≤ |ABC|·M^{1/p + 1/q + 1/r} = |ABC|·M^χ. abc gives M ≤ C(ε)(|ABC|·M^χ)^{1+ε}. Take ε = 1/83, so (1 + ε)χ ≤ (84/83)(41/42) = 82/83. Then M^{1/83} ≤ C(1/83)·|ABC|^{84/83}. ∎

*Prior art.* For a fixed signature, finiteness is unconditional (Darmon–Granville 1995, via Faltings) but ineffective. With variable exponents this is the Fermat–Catalan conjecture, a well-known consequence of abc. The explicit uniform exponent 83 is a routine computation, recorded here because the decision procedures below use it.

**Theorem 2 (two terms and a constant).** Assume abc with constant C(ε). Let C ≠ 0. Every solution of A x^p − B y^q = C with p, q ≥ 2, (p, q) ≠ (2, 2) and |x|, |y| ≥ 2 satisfies

  max(|Ax^p|, |By^q|) ≤ (C(1/11)·|C|·|ABC|^{12/11})^{11}.

*Proof.* Let g = gcd(Ax^p, By^q). Then g divides C, and dividing by g gives a coprime abc triple whose radical is ≤ |ABC|·|x||y| ≤ |ABC|·M^{1/p+1/q}. Here 1/p + 1/q ≤ 5/6. abc gives M/|C| ≤ C(ε)(|ABC|·M^{5/6})^{1+ε}. With ε = 1/11 the exponent of M on the right is 10/11. ∎

*Prior art:* Pillai's conjecture with coefficients under abc (folklore; see Waldschmidt's surveys). For fixed (p, q), finiteness and effectivity are unconditional by Baker's method (superelliptic and Thue equations).

**Corollary (Pell necessity).** Under abc, for fixed (A, B, C), all but finitely many solutions of A x^p − B y^q = C with |x|, |y| ≥ 2 have p = q = 2. So every infinite family of such solutions lies on a norm-form conic A x² − B y² = C, i.e. it is a Pell-type family.

## 2. The signature trichotomy for decision problems

Let PRIM(p, q, r) be the problem: given (A, B, C), is there a primitive solution with xyz ≠ 0? Let PRIM(hyp) be the same with exponents also unknown and χ < 1.

**Theorem 3.**
- **(H) χ < 1.** Under abc_Q^eff, PRIM(p, q, r) and PRIM(hyp) are decidable, by bounded search under Theorem 1. Unconditionally, only finiteness for fixed signature is known.
- **(E) χ = 1**, i.e. (2, 3, 6), (2, 4, 4), (3, 3, 3), and (2, 2, ∞) with a constant third term.
  - For the first three, primitive solutions correspond to rational points, with finitely many local conditions, on finitely many computable genus-one curves with j ∈ {0, 1728}. Examples: A Y² + B X³ = C with X = y/z², Y = x/z³ for (2, 3, 6); A X³ + B Y³ = C Z³ for (3, 3, 3). So PRIM ≤_T **G1 with local conditions**, which is the same shape as the QS(4) core Γ.
  - These problems are **abc-inert**: by Riemann–Hurwitz, a genus-one curve has no map to P¹ with hyperbolic orbifold base (AbcCoreLawForDiophantineDecision `ad51da3`, Theorem B(i)). They are decidable under BSD (finiteness of Sha) and unconditionally in analytic rank ≤ 1 (Gross–Zagier, Kolyvagin, Rubin for CM).
  - The case (2, 2, ∞), A x² + B y² = C, is a binary quadratic norm equation and decidable unconditionally.
- **(S) χ > 1** (signatures (1, q, r), (2, 2, r), (2, 3, 3), (2, 3, 4), (2, 3, 5)). Decidable unconditionally. By Beukers (1998), the primitive solutions are empty or a finite union of polynomial parametrisations obtained from rational points on a computable conic, so existence reduces to Hasse–Minkowski plus local conditions. *Status: sketch, Beukers quoted.*

The trichotomy is the genus trichotomy in disguise. Hyperbolic signatures correspond to curves of genus ≥ 2 (Darmon–Granville), where abc decides. Euclidean signatures correspond to genus 1, which is the G1 residue and abc-inert. Spherical signatures correspond to genus 0, which is unconditional.

## 3. The length-three wall under abc

**Theorem 4.** Assume abc_Q^eff. For fixed coefficients, a family of primitive three-term power relations can carry an unbounded parameter only through signatures with χ ≥ 1. Concretely, the set of primitive solutions with χ < 1 and all bases of absolute value ≥ 2 is a computable finite set (Theorem 1). Non-primitive relations, and primitive relations with χ ≥ 1, are not constrained. Each of the four escape routes carries an infinite family:

| Escape route | Infinite family | Read-out carried |
|---|---|---|
| non-primitive (common factor) | 2^n + 2^n = 2^{n+1}; generally, if (x, y, z) solves x^p + y^q = z^r and L = lcm(p, q, r), so does (λ^{L/p}x, λ^{L/q}y, λ^{L/r}z), for every signature | the scaling parameter λ (or n) |
| spherical | x + iy = (s + it)^r gives x² + y² = (s² + t²)^r, primitive for coprime s, t of opposite parity | two free integers (s, t), polynomially |
| Euclidean | x³ + y³ = 6z³ has the point (17, 37, 21) of infinite order (17³ + 37³ = 55566 = 6·21³; torsion is trivial for cube-free n ≥ 3), so infinitely many primitive solutions | a Mordell–Weil group Z^r, here r ≥ 1 |
| Pell, (2, 2, ∞) | x² − 2y² = 1 | a rank-1 orbit, the exponent n of (3 + 2√2)^n |

So abc moves the wall for three-term power relations from "cancellative length three" to "cancellative length three **and** χ ≥ 1, or a common factor". This is a statement about one natural relation class. It does not touch the ignition theorems of `2eb5f05`, which are unconditional.

**Reading through the read-out law (observation).** The read-out law needs a rank-2 read-out. Among the abc-surviving primitive channels, only the Euclidean one carries a group read-out of rank ≥ 2, through elliptic curves of rank ≥ 2 among the CM twists. The Pell channel carries rank 1, and the spherical channel carries a polynomial image of Z² that is not a group orbit. This is the same Mordell–Weil channel that the known elliptic-curve routes to Diophantine definability exploit. We record it as an observation, not a theorem.

## 4. What abc cannot move

**Proposition 5 (unconditional).**
- **(a)** abc is a bounding statement. If it is true, it is consistent with every proved theorem, so every unconditional Σ⁰₁-completeness of the programme survives every form of abc. Examples: the ignition theorems (`2eb5f05`), (N, ·, Pow) (`2eb5f05`, which involves no ring addition and is therefore abc-free), transmission rows ≡ Th_∃⁰(K) for K ⊇ Z (`0eeaddc`), and DPRM. abc can only decide problems that are currently *open*.
- **(b) The abc world contains undecidability, through Pell.** In C[t], abc holds as a theorem (Mason–Stothers). Yet H10 for C[t], in the language with t, is undecidable (Denef 1978, for R[t] with R any integral domain of characteristic 0). Denef's proof runs through the Pell equation X² − (t² − 1)Y² = 1 over C[t], a (2, 2, ∞) relation: exactly the channel that Theorem 2 leaves open. Over F_q(t), abc again holds for non-p-th powers, and H10 is undecidable (Pheidas 1991; Videla in characteristic 2). As we read Pheidas's proof, the encoding is built on p^s-th power (Frobenius) relations, i.e. on the p-th powers that the function-field abc must exclude.

Both function-field cases fit Theorem 4: undecidability enters through the channels that abc leaves open, never through the hyperbolic ones.

## 5. The extreme statement

**Theorem 6.** Assume abc_Q^eff. Let 𝒳 be a computable family of Diophantine problems over Z with undecidable solvability. Then:
1. Infinitely many members have ≥ 3 unknowns (two-unknown equations are decidable; AbcCore Corollary C3).
2. Infinitely many members have an **abc-inert component of dimension ≥ 2**: log-special (log Calabi–Yau, rationally connected, …) or log general type with no hyperbolic orbifold fibration, for instance smooth tame surfaces in A³ (AbcCore Theorems A(2), B).
3. On the abc-reducible pieces, solution sets are finite unions of points and integral points of A¹- and Pell-type curves (AbcCore Theorem A(3)). Every unbounded solution family therefore lives on such curves or on inert pieces.
4. Any read-out of unbounded exponents through primitive three-term power relations has signature χ ≥ 1, i.e. passes through genus one or genus zero, Pell included. Otherwise it is non-primitive (Theorems 1, 2, 4).

The DPRM machinery satisfies each of 1–4. It uses Pell equations, the (2, 2, ∞) channel, for exponentiation. Its universal systems (9 unknowns over N, 11 over Z) are assembled from quadrics and norm forms, which have log-special geometry (an observation about the known constructions, not a theorem about all of them). Theorem 6 says that under abc this architecture is not a historical accident: within the reach of abc, the Pell / quadric / genus-one channels are the *only* ones available.

**The most extreme consequence obtained.** Under effective abc, every Σ⁰₁-complete Diophantine family over Z needs abc-inert surfaces. Every exponent read-out it uses through primitive three-term power relations is Pell-type, spherical or Euclidean. Hyperbolic read-out is finite and computable.

**What stays open even under abc.**
- ν(Z) ∈ [3, 11].
- The genus-one oracle G1, i.e. finiteness of Sha. This includes the Euclidean signatures and the QS(4) core Γ.
- The log Calabi–Yau cores: sums of three cubes, QS(4) Δ and H_3.

abc cannot reach them by any argument that applies it to values of rational functions, because they are inert.

## Open questions

1. Is PRIM(hyp) decidable unconditionally? This would need effective Faltings for the Darmon–Granville curves.
2. Can a *non-primitive* three-term power relation with χ < 1 carry a rank-2 read-out (e.g. through the gcd pattern), and does it ignite together with addition?
3. Is there an undecidable Diophantine family over Z in which every exponent read-out is Euclidean (genus one) rather than Pell? This would be an elliptic-curve-based DPRM over Z.
4. Uniform abc over number fields: which three-term relations over O_K with variable K become decidable?

## Credits and prior art

Masser and Oesterlé (abc); Darmon–Granville 1995 (generalised Fermat, finiteness via Faltings); Beukers 1998 (spherical case); Tijdeman, Pillai, Mihăilescu (Catalan); Baker (Thue and superelliptic equations); Elkies (abc ⇒ Mordell); Mason, Stothers (function-field abc); Denef 1978 (H10 for polynomial rings via Pell); Pheidas 1991, Videla (rational function fields over finite fields); Gross–Zagier, Kolyvagin, Rubin; Matiyasevich, Davis–Putnam–Robinson, Jones, Z.-W. Sun (universal systems). Repository laws: BilinearReadOutIgnitionLaw `2eb5f05`, LengthThreeClosingRelationLaw `8d55ded`, CreateTransmitImportChannelsOfUndecidability `0eeaddc`, AbcCoreLawForDiophantineDecision `ad51da3`, ManinDecidabilityMapUnderEffectiveAbc `7c6bb1b`. All are earlier informal, unaudited packages.
