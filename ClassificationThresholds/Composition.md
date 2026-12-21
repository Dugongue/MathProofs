# Composition across stack schedules, polynomial tests and hidden trees

Three separate mechanisms can control the same relation. A stack computation licenses a production. A polynomial computed by the resulting tree selects which relation symbols can be used. Several parses of the same word constrain the rows of each symbol. We give a two-way classification criterion for their composition. In particular a formula for a new source of undecidability can be read directly from the *direction* of the polynomial selector.

## 1. The problem family

Fix the total parsers on a regular set of keys as in [Classifying Boolean constraints](Determination.md), including at least one parser, and a nonempty promised family of stack schedules as in [Stack schedules](Activation.md). The first parser is distinguished. Fix a finite set of policies mapping supports of finite bit lists to subsets of a finite set of tags. Include a constant policy supplying a tag and a one-bit policy supplying a tag precisely on nonzero. These two baseline policies may use a single common tag. A library description has finitely many modes. A mode chooses one policy and the following data.

* Use arbitrary finite decorations on the input word. Each tag in this mode specifies a Boolean relation of the arity of the key. As in the hidden-tree model it is the union of regular row tests, one on each parse. The tags give separate relation names. For all modes use the same decoration alphabet, enlarging by disjoint codes as needed.
* On the first tree a finite bottom-up tree grammar with integer polynomial updates is run, with nondeterministic choices of productions permitted. At a node it sees the tree label and, on leaves, the decoration. Each production may require successful runs of specified finite stack devices on the given schedule language. Each such run starts afresh, independently of all other runs. Its only inputs here are the device specification and schedule language. The run must reach its designated finite output. Each mode may also use productions without any such requirement.
* Grammar productions, licensing runs and key letters carry nonnegative integer vector charges and finite permission requirements. Add charges and unite permissions, charging letters once. Root outputs of the polynomial grammar are tested for nonzero. The policy on their support determines available tags. Any tag supplied by any feasible derivation is enabled at that key. All modes contribute to one library, with distinct names per mode.

The library may additionally specify a finite catalogue (possibly empty) of nonempty Boolean relations. The classification questions are the three structural labels in the Boolean table, using any of the enabled symbols separately per constraint. All inventory coordinates are reusable between constraints. Within a derivation the additive costs are consumed. There is an unrestricted setting as well.

To specify actual instance complexity, use explicit certificates of availability as part of each constraint name. These contain the first tree with productions, integer values in binary at all nodes, and transition sequences for the required runs. Restrict that interpretation to each fixed schedule and library. By Higman's lemma the fixed scattered subword language is regular, so a checker exists even without a uniform way of finding it. Given a finite automaton for it, verification takes polynomial time in the supplied instance length. In particular each fixed polynomial uses only a fixed number of arithmetic operations on the supplied values. Enforce the root selection and budget and reject malformed instances. These certificates contain no assignment bits and are never counted. A fixed finite hard sublanguage can hardwire its certificates. The common-operation algorithms of the Boolean table still apply to all rows after the availability check. Thus these labels have the asserted complexity meanings for this encoding, without assuming that shortest certificates have polynomial length in the undecorated word.

## 2. Three exact conditions

Assume the regular word domain has unbounded length. Define the following common-word test on the fixed parsers. On the first decorated tree, allow a finite polynomial tree grammar as above without licenses, with one integer readout. On each other parse impose a regular test. Ask whether a common decorated key exists on which all those tests pass and **some** first-tree computation has nonzero readout. There are no budgets in this test.

**Theorem.** Each of the following classification tasks has precisely the same decidability criterion, uniformly over library descriptions and promised schedule codes. A hard basis is nonempty exactly when the unrestricted cut is hard.

* Compute all three diagrams as finite bases of hard inventories, with witnessing finite hard sublibraries.
* Recognize the hard branch of any single one of the three tasks in the unrestricted setting.

The criterion is the conjunction of the following conditions.

1. Every schedule language bounds the number of constant blocks and scattered subword coverage is uniformly decidable on the promised family.
2. The common-word test just defined is decidable for the parsers.
3. Every policy is increasing under inclusion of support, with literal inclusion of the selected tag sets.

For one parser condition 2 is automatic by the field case of the [finite extraction argument](Policies.md), intersecting with the parser grammar and the word domain. The same holds when all other tests can be effectively transported to regular tests on the first decorated tree, for example by a common shape with jointly verifiable finite annotations. The pair of fixed parsers constructed in the hidden-tree theorem fails condition 2 already with constant readout one. Thus the criterion gives unconditional decisions for those concrete categories.

**Proof of sufficiency.** By condition 1 and the schedule theorem compute finite lists of minimal requirements with actual witnessing runs. Replace each licensed production by finitely many copies carrying the possible minimal combinations. Independent runs guarantee that the substitutions are feasible together and do not alter any child values. For unlicensed productions nothing changes.

Fix one candidate operation and ask if some relation violates it within a specified downward closed region obtained by excluding finitely many upper orthants of charges. Permissions can be stored as bits. For each mode and tag, guess a minimal positive support $U$ for that tag. By condition 3 availability via this support means exactly that all the flags in $U$ are nonzero, with no conditions on the others. Use their product as the first-tree readout, taking one for the empty product. Integer coefficients matter here. This step would require the tensor construction for a general coefficient algebra and a corresponding extension of condition 2.

Decorate the word further by proposed input rows to the candidate operation. Assign a parser to each row in finitely many ways. Require on each parser acceptance of its assigned rows and rejection of the coordinatewise output. These are regular tests, including on the first parser where they can be merged into the polynomial grammar. Ignore the extra row bits when evaluating the original polynomial data. The allowed charge region can be tested by recording permissions and capping each sum at the greatest threshold used in that coordinate. This too is finite control on the first grammar. Thus condition 2 answers the question. Extra catalogue relations are checked directly.

On success find actual witnesses by enumeration using the computed licenses. Exclude their upper orthants and repeat. Dickson's lemma ensures termination. Minimize the lists and combine one minimum per candidate operation by coordinatewise maximum and permission union to obtain each hard region. This also gives all minimal permission deletions returning to an easy branch at any fixed budget by hitting every affordable minimal hard permission set. A zero-permission hard witness precludes such a repair.

**Proof of necessity.** Throughout, a relation imposing exactly one on the first three bits, with remaining positions free, defeats all six candidates. Full relations defeat none.

To test stack recovery require a single designated stack output on the root rule of an otherwise unrestricted copy of the first parser. Use a constant tag with the exactly-one relation. The library is hard precisely on successful recovery. The schedule theorem forces condition 1.

For condition 2 copy the given polynomial computation and make its nonzero tag available via the one-bit baseline policy. The first parser's row test allows exactly the exactly-one prefixes. Every other parser allows all rows when its specified regular test fails and only the exactly-one prefixes when it passes. The union is hard exactly when an enabled key passes every other test. This is the common-word test.

Finally suppose a tag is present at $S$ and absent at $T=S\cup\{j\}$. Decorate leaves by one of finitely many counters or a padding symbol. Sum unit contributions to obtain arbitrary tuples of natural numbers at the root. Every tuple occurs since lengths are unbounded and unused positions can be padded. Make the flags in $S$ constant one, those outside $T$ zero, and flag $j$ an input Diophantine polynomial of the tuple. On the disappearing tag put the exactly-one relation, on every other tag the full relation. A hard label is now equivalent to a natural zero. No license is required. This proves condition 3 and the theorem.

There is no conflict with the weaker contextual condition for fixed catalogues. Here the input itself chooses the relation for each tag, so it can expose **any** lost tag by assigning it the only hard relation. This identifies the role of the permitted observations in the cutoff.

