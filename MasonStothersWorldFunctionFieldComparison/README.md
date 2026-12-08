# The abc world exists: function fields as the unconditional model for "Manin under abc"

**Status: the function-field statements are unconditional (abc is a theorem there, Mason–Stothers);
the predictions for ℤ and ℚ are conditional on the abc conjecture over ℚ (ineffective or effective as
stated) and are labelled as predictions, not theorems. Informal, not independently audited.**

Over k[t] and k(t), abc holds with ε = 0 and an explicit constant. These rings are therefore a model
in which every abc-type hypothesis of the programme is true, and one can look directly at what stays
undecidable. This package records the function-field rows, isolates the exact failure of abc in
characteristic p, and reads off what the comparison predicts for ℤ and ℚ. Companion packages:
`ABCLogicalStrengthAndDecisionBarrier` (logic) and `UniformABCCurvesNumberFieldsAndTowers` (number
fields, slack law).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Frobenius-depth abc: over a perfect field of characteristic p, coprime a + b = c in k[t], not all constant, satisfy max deg ≤ p^v (n₀(abc) − 1), where p^v is the largest power with a, b, c ∈ k[t^{p^v}]; equality for t^{p^v} + 1 = (t + 1)^{p^v}. So abc fails exactly through Frobenius, and only by the factor p^v | proved, unconditional |
| 2 | Function-field H10 table: in k[t] (char 0, t in the language), F_q[t], ℝ(t) and formally real K(t), F_q(t), ℂ(t₁, t₂), abc holds and H10 is undecidable; every proof runs through a slack-zero channel (torus/Pell, elliptic curves, order) or through Frobenius depth | table of known results |
| 3 | Rigorous counterexample to "abc ⇒ decidability": ℚ̄[t] (with t) is a computable ring with effective ε = 0 abc and effective height bounds on hyperbolic curves, and H10 is undecidable there | proved, unconditional (Denef + Mason–Stothers) |
| 4 | The genus-one residue in the abc world is not governed by a finite Tate–Shafarevich group: for E/ℂ(t) with elliptic surface S, Ш(E) ≅ Br(S) ⊇ (ℚ/ℤ)^{b₂ − ρ}, which is infinite whenever p_g(S) > 0 | known (Grothendieck, Ogg–Shafarevich), recorded as the abc-world analog of the genus-one barrier |
| 5 | Channel bookkeeping: ℂ(t) (H10 open) lacks the order channel (not real), the Frobenius channel (char 0), the norm-form/quaternion channel (Tsen: Br = 0, all norm forms isotropic), and has a degenerate torus channel; ℚ has the quaternion channel and the order | observation from known results |
| P | Predictions for ℤ, ℚ under abc: undecidability uses only slack-zero channels and quadratic-form channels; the curve layer is decided up to genus one; genus one needs Ш as an input independent of abc; no Frobenius-type failure channel exists over ℤ | conditional predictions |

## 1. abc in function fields, exactly

**Mason–Stothers.** Let k be a field and a, b, c ∈ k[t] coprime with a + b = c, not all of a′, b′, c′
zero. Then max(deg a, deg b, deg c) ≤ n₀(abc) − 1, where n₀ is the number of distinct roots in k̄. In
characteristic 0 the derivative condition just says "not all constant".

**Theorem 1 (Frobenius-depth abc; unconditional).** Let k be perfect of characteristic p, and let
a + b = c be coprime in k[t], not all constant. Let v ≥ 0 be the largest integer with
a, b, c ∈ k[t^{p^v}] (finite, as not all are constant). Then

max(deg a, deg b, deg c) ≤ p^v (n₀(abc) − 1),

with equality for (a, b, c) = (t^{p^v}, 1, (t + 1)^{p^v}).

*Proof.* Since k is perfect, every element of k[t^{p^v}] is a p^v-th power in k[t]. So a = Ã^{p^v},
b = B̃^{p^v}, c = C̃^{p^v}, and Ã + B̃ = C̃ because Frobenius is an injective ring map. The triple
(Ã, B̃, C̃) is coprime, and by maximality of v not all of Ã, B̃, C̃ lie in k[t^p]. Over a perfect field
f′ = 0 ⟺ f ∈ k[t^p], so not all derivatives vanish. Mason–Stothers gives
max deg Ã ≤ n₀(ÃB̃C̃) − 1, and n₀ is unchanged by taking p^v-th powers. Multiply the degrees by p^v.
For the example, n₀ = 2 (roots 0 and −1) and the degree is p^v. ∎

So in characteristic p the abc failure set is exactly the set of Frobenius twists of good triples, and
the loss is measured by the single integer v. This makes Frobenius depth a precise "abc-failure
channel".

**Consequences that are theorems in the abc world.** The ε = 0 function-field forms of the classical abc
consequences are all known. They include Davenport's bound deg(f³ − g²) ≥ ½ deg f + 1 (Hall's conjecture
over ℂ[t]), Szpiro's inequality for elliptic surfaces, the non-existence of nonconstant coprime
solutions of x^p + y^q = z^r with 1/p + 1/q + 1/r < 1 (Fermat–Catalan over ℂ[t]), and effective height
inequalities for algebraic points on non-isotrivial curves over function fields of characteristic 0
(Vojta's conjecture for curves over function fields: McQuillan, Yamanoi). In the language of
`UniformABCCurvesNumberFieldsAndTowers`, the slack law holds over function fields unconditionally.

## 2. The function-field rows: abc holds, H10 is still undecidable

H10 with the indicated constants in the language. "Channel" names the structure the undecidability
proof reads integers out of. "Slack" refers to −χ in the slack law: slack-zero objects are the
torus 𝔾_m and its twists (−χ = 0, Pell) and elliptic curves (−χ = 0). abc gives no information on
either.

| Ring/field | abc | H10 | Channel of the undecidability proof | Slack |
|---|---|---|---|---|
| k[t], char 0, t in language (incl. ℂ[t], ℚ̄[t]) | Mason–Stothers, ε = 0 | undecidable (Denef 1978) | Pell: x² − (t² − 1) y² = 1 | 0 (torus) |
| F_q[t], t in language | Thm 1 (depth-corrected) | undecidable (Denef 1979) | Pell over F_q[t], with Frobenius identities among solutions | 0 (torus) + Frobenius |
| ℝ(t), K(t) for K formally real | Mason–Stothers | undecidable (Denef 1978) | an elliptic curve of rank one over K(t) plus the order (sums of squares) | 0 (elliptic) + order |
| F_q(t), t in language | Thm 1 | undecidable (Pheidas 1991 odd q; Videla 1994 even q) | p^s-th power relation, i.e. unbounded Frobenius depth | abc-failure set |
| ℂ(t₁, t₂) and higher transcendence degree | Mason–Stothers in each variable | undecidable (Kim–Roush 1992; Eisenträger) | elliptic curves over ℂ(t₁) as read-out in t₂ | 0 (elliptic) |
| K(t), K inside a p-adic field (all number fields) | Mason–Stothers | undecidable (Kim–Roush; Degroote–Demeyer) | quadratic forms over the p-adic place plus elliptic/Pell read-out | 0 + quadratic-form |
| ℂ(t), equivalently ℚ̄(t) for ℤ[t]-systems | Mason–Stothers, ε = 0 | **open** | none of the above is available (§4) | — |
| k(t) with only ℤ-coefficients, k infinite | Mason–Stothers | equals H10(k) (specialise t) | inherited from k | — |

(ℂ(t) and ℚ̄(t) have the same solvable ℤ[t]-systems: a ℂ(t)-solution involves finitely many
transcendental constants, which can be specialised to algebraic values avoiding the finitely many
denominators that occur.)

**Theorem 3 (unconditional).** The ring ℚ̄[t], with t a constant of the language, is computable. In it:

1. abc holds effectively with ε = 0 (Mason–Stothers);
2. points on non-isotrivial hyperbolic curves over ℚ̄(t) satisfy effective height bounds (slack law over
   function fields);
3. H10 is undecidable (Denef's theorem for polynomial rings over integral domains of characteristic 0).

Hence the abstract implication "effective abc + effective hyperbolic height bounds ⇒ decidable H10" has
a computable counterexample. Any argument that decides a Diophantine problem over ℤ from abc must
use something that fails over ℚ̄[t]. In practice that is the number-theoretic content of search
bounds on specific families, never a structural property of abc rings.

*Proof.* (1) and (2) are cited above. (3): Denef proves that ℤ is Diophantine in R[t] over ℤ[t] for
every integral domain R of characteristic 0, using the Pell equation x² − (t² − 1) y² = 1, whose
solutions (x_n, y_n) satisfy y_n(1) = n. ∎

## 3. Genus one in the abc world

`UniformABCCurvesNumberFieldsAndTowers` (Theorem A) shows that under effective abc the rational-point
problem for curves over number fields reduces to genus one, and that finiteness of Ш closes the
genus-one layer. In the abc world the second input is false in general.

**Fact 4 (Grothendieck; Ogg–Shafarevich).** Let E/ℂ(t) be non-isotrivial with minimal elliptic surface
S → ℙ¹. Then Ш(E/ℂ(t)) ≅ Br(S), and Br(S) contains (ℚ/ℤ)^{b₂(S) − ρ(S)}. Since b₂ − ρ ≥ 2 p_g(S), Ш is
infinite (divisible) whenever p_g(S) > 0, e.g. for elliptic K3 surfaces.

So in a world where every abc-type statement holds with ε = 0, the genus-one layer can have infinite
divisible Ш. The descent argument that decides genus one over number fields (given Ш finite) has no
analog there, and we know of no decision procedure for C(t)-points on genus-one curves over ℚ̄(t).

**Reading.** This is the function-field shadow of the zero slack at g = 1. abc controls nothing in
genus one, and the finiteness of Ш is a separate arithmetic input. It is true over number fields
conjecturally, false over ℂ(t), and known over F_q(t) exactly when the Tate conjecture holds for the
surface (Artin–Tate, Milne).

## 4. Channels: why ℂ(t) is open and what that says about ℚ

Every undecidability proof in the table reads ℤ out of one of the following:

- **Torus (Pell):** a twisted 𝔾_m with a rank-one unit group, slack zero.
- **Elliptic:** an elliptic curve of rank one whose multiples can be recognised, slack zero.
- **Order:** an ordering, through sums of squares, used to bound or recognise integers.
- **Frobenius depth:** the p^s-th power relation, which is exactly the abc-failure set of Theorem 1.
- **Quadratic forms / quaternions:** local–global for norm forms over a field with nontrivial Brauer
  group. These are the routes of Koenigsmann, Poonen and the announced definition of ℤ in ℚ.

For ℂ(t) (and ℚ̄(t)):

- there is no order (ℂ(t) is not formally real) and no Frobenius (characteristic 0);
- the torus channel is degenerate: ℂ(t) is C₁ (Tsen), so every norm form from a quadratic extension
  represents every element, and twisted tori carry no arithmetic;
- the quadratic-form channel is absent: Br(ℂ(t)) = 0, so every quaternion algebra splits;
- elliptic curves of positive rank exist (Lang–Néron, Shioda), but no existential way is known to
  recognise the multiples nP without one of the previous channels.

That is a precise sense in which ℂ(t) is "the abc world with every auxiliary channel removed", and
there H10 is open.

**Predictions for ℤ and ℚ (conditional on abc over ℚ; heuristic where marked).**

P1. Under any form of abc, Diophantine undecidability over ℤ arises only through slack-zero channels
(torus, elliptic) or quadratic-form channels, never through hyperbolic loci. *Partially proved:* under
effective abc, fibres of dimension ≤ 1 are decidable (`UniformABCCurvesNumberFieldsAndTowers`,
Theorem E). MRDP uses the torus, and H10(O_K) for all K uses elliptic curves of stable rank. Both are
consistent.

P2. There is no Frobenius-type channel over ℤ: under ineffective abc the abc-failure set E_ε is finite
for every ε (`ABCLogicalStrengthAndDecisionBarrier`, Lemma 1.0). The char-p channel, which lives on
the infinite abc-failure set of Theorem 1, has no analog. *Proved, given abc.*

P3. The genus-one layer over ℚ is not decided by abc. Its decision needs Ш finiteness (or an
equivalent cohomological input), and ℂ(t) shows that abc-type hypotheses are compatible with infinite
Ш. *Heuristic: a model, not an independence proof.*

P4. ℚ versus ℂ(t): both satisfy abc. ℚ has the order (ℝ) and a rich Brauer group, which is what the
announced definition of ℤ in ℚ uses. ℂ(t) has neither. So abc does not separate ℚ from ℂ(t) on H10.
If H10(ℚ) is undecidable while H10(ℂ(t)) is decidable, the difference lies in the quadratic-form and
order channels, not in heights. *Heuristic.*

P5. F_p(t) with constants only from F_p (t not named) is open. By Theorem 1 the Frobenius channel is
present but cannot be anchored to t. The same comparison predicts that an anchor-free Frobenius-depth
read-out is the missing ingredient there, not anything abc-like.

## What the abc world shows abc cannot reach

1. Torus and elliptic read-outs (slack zero): undecidability in k[t], F_q[t], K(t), ℂ(t₁, t₂) coexists
   with ε = 0 abc.
2. Genus-one existence: infinite Ш coexists with ε = 0 abc.
3. Any structural implication "abc ⇒ decidable": refuted by ℚ̄[t] (Theorem 3).

## Open questions

1. Is existence of ℚ̄(t)-points on genus-one curves over ℚ̄(t) decidable?
2. Is H10(ℂ(t)) decidable? By §4 any undecidability proof would need a new channel, readable on positive
   rank elliptic curves without order, Frobenius or Brauer classes.
3. Is there a function-field model in which abc holds with ε = 0, H10 is decidable, and the curve layer
   is fully decidable? It would be the true "abc world" target for ℚ.

## Credits

R. C. Mason (1984), W. W. Stothers (1981): the polynomial abc theorem. H. Davenport (1965). L. Szpiro
(function-field Szpiro inequality). M. McQuillan, K. Yamanoi (Vojta's inequality for curves over
function fields). J. Denef (1978, 1979). T. Pheidas (1991). C. Videla (1994). K. H. Kim and F. W. Roush
(1992 and later). K. Eisenträger. C. Degroote and J. Demeyer. A. Grothendieck (*Le groupe de Brauer
III*), A. Ogg and I. Shafarevich (Ш over function fields). M. Artin and J. Tate, J. Milne (finiteness of
Ш and the Tate conjecture). C. Tsen. S. Lang and A. Néron; T. Shioda (Mordell–Weil lattices).
J. Koenigsmann, B. Poonen (definability of ℤ in ℚ). What is new here is the Frobenius-depth form of
the function-field abc as the exact abc-failure channel, the channel bookkeeping against the slack law,
and the predictions P1–P5 for the programme.
