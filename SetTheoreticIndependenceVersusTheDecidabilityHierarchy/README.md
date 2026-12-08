# Set-theoretic independence versus the decidability hierarchy

Status: context note, written exposition, not independently audited. No new theorem claimed; it locates three concrete ZFC-independence results relative to our decidability hierarchy and builds on `LogicalFormOfDecidabilityQuestions` Theorem 6.

Two different "undecidabilities" are often conflated. Our project measures the logical complexity of a solvability *predicate* (Σ⁰_n, Σ¹₁, …); undecidability there means no algorithm, and is absolute. A recent formalisation work labels as *independence* three results of Erdős's combinatorial set theory — #1127 (equivalent to CH), #623 and #474 (relative to a measurable cardinal) — where undecidability means unsettled by ZFC and is forcing-sensitive.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Every instance and every classification statement of our Σ¹₁/Π⁰₁ stock (H10 over function/Witt/sequence rings) is Shoenfield- or Mostowski-absolute, so none can be ZFC-independent in the manner of Erdős #1127/#623/#474 | RESTATED from `LogicalFormOfDecidabilityQuestions` Thm 6 |
| 2 | Conversely CH (hence #1127) is Σ²₁ and forcing-sensitive, and #623/#474 are measurable-relative; all three sit strictly above the Shoenfield ceiling and bound no level of the analytical hierarchy | PROVED (standard absoluteness; placement is the note's point) |
| 3 | The dividing line is the cardinality of the solution space: Polish/countable solution spaces stay absolute; power-set-of-continuum solution spaces are where CH-type independence can enter. No open question of this project crosses it | OBSERVATION |
| 4 | 2612.00712 (partial-information Lean architecture) states no theorem meeting the hierarchy; nothing crosses | ASSESSED |

## Known vs new

The absoluteness mechanism and its consequence for our rings are prior art (`LogicalFormOfDecidabilityQuestions`, Theorem 6). New here: the explicit placement of the three named Erdős independence results against that ceiling, and the identification of solution-space cardinality as the exact boundary between the decidability axis and the independence axis.

## Credits

Shoenfield, Lévy, Mostowski (absoluteness); Erdős–Kakutani, Davies, Kunen (#1127 ≡ CH); Koepke, Komjáth (#623); Erdős, Erdős–Hajnal–Rado, Shelah (#474). External formalisation work used only for its (classical) statements. Repository: `LogicalFormOfDecidabilityQuestions`.

Proof: [Proof.md](Proof.md)
