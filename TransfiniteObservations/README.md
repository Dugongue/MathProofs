# Transfinite observations of Newtonian escape

**Five bodies suffice for one probability whose Turing degree exceeds every computable well-order iteration of the hyperjump.** The observation is an exact predicate of the lower growth exponent of a complete orbit. The construction specifies the strength of the predicate. It uses no finite-time decision procedure for that predicate.

There is a second, independent phenomenon. Along **any computably presented well-order** we can choose one universal halting probability per stage so that the whole countable vector is Martin-Löf random for product measure relative to arithmetic truth. Every earlier segment, joined with arithmetic truth, computes exactly the oracle needed at the next cut. These probabilities can be realized by independent events derived from one power.

## The source and the division of work

[OpenAI, *Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), called IV here, is the Newtonian source. Lemma 16.3 supplies a positive lower bound on the volume realizing a prescribed function of a tape, uniform over Borel sets of inputs. Section 17.1 controls finite-rank pullbacks. Theorem 17.1 treats finite Borel ranks. Corollary 17.4 shows why the particular sequence considered there fails infinite product randomness despite the randomness of its finite subvectors.

We use a different sequence and a fixed conditioning event. The volume estimate allows a compact set of powers of Hausdorff dimension zero to retain positive probability even after all atoms are excluded. On that set the remaining arguments use measure, computability, geometry and approximation theory. In particular the high degrees do not follow from smoothness or from the number of bodies alone. The same transfer works for any statistic meeting the calibration hypotheses.

These are written mathematical proofs using the stated OpenAI results. Their Newtonian applications inherit the computer-assisted dependencies of those manuscripts. No independent verification of those inputs or claim of priority is made.

## Proofs

| Question | Result |
|---|---|
| How can a zero-dimensional set retain a continuous probability? | [Calibration](Calibration.md) constructs one compact set and a continuous cumulative coordinate using only finitely many jumps. |
| What is the exact range of possible probabilities? | [Spectrum](Spectrum.md) realizes every uniformly left enumerable word law at every stage, with a matching upper bound. |
| Can all coordinates be random together? | [Randomness](Randomness.md) gives a construction through arbitrary computable limit stages, with exact prefix degrees. |
| How far does one infinite witness take us? | [Hyperjump](Hyperjump.md) identifies the exact analytic and coanalytic probability spectra. A second-level test then exceeds every computable iteration of the hyperjump. |
| Can a fixed smooth function express these tests? | [Fibres](Fibres.md) realizes all analytic tests by distinguishing countable levels from levels of packing dimension one. Every level has Hausdorff dimension zero. |
| What extra strength comes from a unique parameter? | [Unique](Unique.md) characterizes the second ambiguous projective class by the unique countable level of the same function among a prescribed family of levels. |
| What survives independent local noise? | [Noise](Noise.md) proves a gap for four approximation errors. Either the ordinary halting set gives sufficient ranks or every such bound computes the full stage jump without an auxiliary oracle. |
| What survives without conditioning? | [Raw probabilities](Raw.md) gives the exact spectrum on a fixed small interval, retains the example above every iterated hyperjump, and treats the full scalar range for a changed density. |

## How the statements fit together

Take five equal Gaussian bodies, and condition on the single event in the calibration theorem. Split the uniform coordinate into independent streams and use the machines constructed in the randomness proof. For each successful stream interpret its word as a pair. Under computable independent local channels with neither family of rows uniformly tight, rank bounds recover the jump of that stream's stage. The events returning specified words are themselves representable using the single smooth function, because their effective Borel descriptions admit infinite witnesses. The smooth functions changing the level parameter depend on the event index.

The example beyond all iterated hyperjumps has an ordinary relatively open description on the compact set. Its endpoint carries information. The unique-level description expresses the same test using smooth maps with computable derivatives, a quantifier over a compact parameter set and exact countability of a level. The high logical cost is explicit in that observation rule.
