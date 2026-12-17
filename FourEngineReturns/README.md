# Four graph problems revisited with the Universal Engine

These are mathematical proofs for review. Each returns to a gap in a previous argument. **None of the four unrestricted conjectures is resolved here.** The numbering follows [ProofAtlas edition 36, correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json).

| Problem | Earlier limitation | Result here | Remaining obstacle |
| --- | --- | --- | --- |
| [368 · Evasiveness](Evasion.md) | A path construction needed specified negative forests and positive mergers. | An orbit trace handles repeated primes. Component-size thresholds up to any fixed fraction below one third are evasive at every sufficiently large order. | An arbitrary property can fail the acceptance tests. |
| [429 · Berge–Fulkerson](Covers.md) | Odd rims in the earlier routing construction were pentagons. | Insert even gaps to handle odd rims of every length at least five, with explicit lower bounds on the number of ordered covers. | The anchor paths, coloring and synchronization conditions may fail. |
| [432 · Caccetta–Häggkvist](Girth.md) | The earlier argument allowed two abelian orbits. | The sharp bound holds for any cyclic arrangement of three or more abelian orbits with internal and next-orbit arcs, even for unequal sizes. | A general orbit can have several successor orbits. |
| [442 · Graph packing](Packing.md) | The earlier sixteen-block family had a guarantee of order the square root of the vertex count. | The full vertex count of pointwise distinct packings is attained there and in a connected sixty-four-block family at degree equality. | General graph pairs need not have the field and block structure. |

## How the method changes across the proofs

The common question is what information suffices to certify a decision. For evasiveness a single signed trace rules out all cheaper query trees at once. For covers, five colors and a graph of shared choices encode enough information to restore the deleted vertices. For girth, the possible short returns are compressed by the subgroup of translations preserving them. For packing, each overlapping interface can forbid just one field value despite its many edges.

Only the first argument is directly a lower bound on decision-tree price. The other three construct smaller mathematical descriptions of feasible choices or obstructions. Their correctness depends on the structural proofs in the individual notes. No formal verification or priority claim is made.
