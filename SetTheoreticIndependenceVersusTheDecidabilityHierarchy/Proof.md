# Set-theoretic independence versus the decidability hierarchy: where three Erdős independence results sit

Context note. Written exposition, not independently audited. No new theorem is claimed; the purpose is to locate three concrete ZFC-independence results relative to our analytic/arithmetic decidability hierarchy, and to make precise why they cannot coincide with the open classification questions of this project. The quantitative core is already in `LogicalFormOfDecidabilityQuestions` (Theorem 6), on which this note builds and which it credits.

## 0. The two axes

Our project measures a problem by **where its answer sits in the arithmetical/analytical hierarchy** (Σ⁰_n, Π⁰_n, Σ¹₁, …): this is the logical complexity of the *predicate* "this instance is solvable" over the natural numbers or Baire space. Undecidability here means **no algorithm**, and is a lightface, absolute phenomenon.

A recent external work formalises three results from Erdős's combinatorial set theory and labels them *independence* results: they measure something orthogonal — whether a statement about **uncountable sets** is settled by the axioms of ZFC. The three (with their classical sources):

- **Erdős #1127.** Partitioning ℝ^n (n ≥ 1) into countably many pieces, each with all pairwise distances distinct, is **equivalent to the Continuum Hypothesis** (Erdős–Kakutani 1943, Davies 1972, Kunen 1987); hence independent of ZFC via L and c.c.c. Cohen forcing.
- **Erdős #623.** Existence of an infinite free set for every finitary set-mapping on a set of size ℵ_ω: fails in L (Koepke 1984), holds after Prikry + Lévy collapse from a measurable (Koepke, Komjáth) — independent relative to Con(ZFC + measurable).
- **Erdős #474.** The square-bracket relation 2^{ℵ₀} ↛ [ℵ₁]²₃ holds under CH (so in L), while 2^{ℵ₀} → [ℵ₁]²₃ holds in Shelah's forcing extension from a measurable — independent relative to Con(ZFC + measurable).

The question for us: can any of our open decidability questions be *independent in this sense*, and do these independence phenomena bound any tier of our hierarchy?

## 1. The dividing line: projective absoluteness

The clean separation is quantitative. `LogicalFormOfDecidabilityQuestions`, Theorem 6, records that the statements

- "H10 over R is decidable" and "… is Σ¹₁-complete", for R ranging over continuous, C^k, C^∞, C^ω, Nash, germ, entire-function and C[z] rings,

are **Mostowski-absolute**, and the auxiliary Diophantineness hypotheses are Π¹₂ hence **Shoenfield-absolute**; so none of these can be made independent of ZFC by forcing or inner models. We restate the mechanism and push it against the three Erdős results.

**Fact (Shoenfield 1961).** Every Σ¹₂ and Π¹₂ statement (lightface or with real parameters) is absolute between any two transitive models of ZF containing all the countable ordinals; in particular between V, L, and every forcing extension.

**Consequence for our hierarchy.** Each instance of our Σ¹₁-complete problems — H10 for entire functions of two variables with the exponentials named, the p-adic analogue, polynomial difference equations in sequences, big-Witt-plus-Frobenius (2612.00734) — asserts the existence of an analytic object satisfying an arithmetic matrix. "This instance is solvable" is a Σ¹₁ statement; "this instance is unsolvable" is Π¹₁; the *problem-level* classification statements ("the set of solvable instances is Σ¹₁-complete", "… is decidable") are at worst Π¹₂/Σ¹₂ (quantify over a putative reduction or algorithm, a type-1 object). All of these are therefore **Shoenfield-absolute**. Their truth value is the same in L and in every forcing extension.

**The two axes do not meet at our problems.** Independence of the Erdős kind is forcing-sensitivity: #1127 is *true in one model and false in another* (true under CH, false under ¬CH). A Shoenfield-absolute statement cannot behave this way. Hence:

> No instance, and no classification statement, of our Σ¹₁/Π⁰₁ decidability stock can be independent of ZFC in the manner of Erdős #1127, #623 or #474. Each has a definite truth value fixed across all models of ZFC; the *only* possible obstruction to proving it is Gödel-type incompleteness of a fixed base theory, never forcing or L.

## 2. Why the Erdős results live strictly above the absoluteness ceiling

Symmetrically, none of the three Erdős statements descends into our hierarchy, and the reason is the same ceiling read from the other side.

- **#1127 ≡ CH.** CH is Σ²₁ (a statement about all subsets of ℝ and a well-ordering of them); it is the canonical example *not* covered by Shoenfield absoluteness, and provably forcing-sensitive. The partition statement, being ZFC-equivalent to CH, inherits exactly this status. It is not arithmetic and not even projective in the relevant sense; it quantifies over the power set of the continuum.
- **#623, #474.** These are consistency-relative to a measurable cardinal, i.e. they live above Con(ZFC) itself in consistency strength; they are not bounded by any level of the analytical hierarchy of a real. A measurable cardinal implies the existence of 0#, which already outstrips every lightface projective truth.

So the Erdős independence phenomena are **cardinal-arithmetic/large-cardinal statements**: they bound nothing in the Σ⁰_n / Σ¹₁ / Π¹₁ landscape, and the landscape bounds nothing in them. The decidability hierarchy and the independence hierarchy are separated by the Shoenfield ceiling, with our problems entirely below it and all three Erdős problems entirely above it.

## 3. One contact point, and its limits

There is a single honest point of contact, and it is a non-example. If one *weakened* our rings to permit quantification over arbitrary subsets of an uncountable structure — e.g. "H10 over the ring of all functions ℝ → ℝ, with a well-ordering named" — the solvability predicate could climb past Π¹₂ and become forcing-sensitive. The stock of this project is deliberately on the absolute side: entire functions, Witt vectors, sequence rings and C[z] are coded by reals, keeping every question Σ¹₁ or projective-absolute. The boundary is therefore **the cardinality of the solution space**: countable/Polish solution spaces keep us Shoenfield-absolute; genuinely power-set-of-continuum solution spaces are where CH-type independence could enter. None of our open questions crosses that boundary.

## 4. On 2612.00712 (partial-information Lean architecture)

The companion work *"A Conditional Derivation of the Need for a Version of Lean That Conserves Partial Mathematical Information …"* is a position/architecture paper about proof-assistant information conservation (certified obstruction vs negative verdict, assessment budgets). It states no mathematical theorem that meets the decidability hierarchy, and nothing in it crosses this project; we record that and do not force a connection.

## 5. Status and credits

This is a context note: the absoluteness mechanism and its consequence for our rings are Theorem 6 of `LogicalFormOfDecidabilityQuestions`; the new content here is only the explicit placement of the three named Erdős independence results against that ceiling and the identification of solution-space cardinality as the dividing boundary.

- Shoenfield absoluteness; Lévy, Mostowski absoluteness (standard).
- Erdős–Kakutani (1943), Davies (1972), Kunen (1987) for #1127 ≡ CH; Koepke (1984), Komjáth (1988) for #623; Erdős (1954), Erdős–Hajnal–Rado (1965), Shelah (1988) for #474.
- External work formalising the three independence results in a proof assistant (AI-generated; used here only for its statements, which are classical).
- Repository: `LogicalFormOfDecidabilityQuestions` (Theorem 6), `DiophantineProblemsOverWittVectors`, `FrobeniusAloneOverWittVectors`.
