# Four more methods for the Universal Engine

Written research proofs for review, using the numbers of [ProofAtlas edition 36, correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Each note gives an argument for a restricted case or a related quantitative result. No proof here settles a full Atlas problem. The Lee-code note discusses a separate preprint claiming the common-radius conjecture. No priority or formal verification is claimed.

| Problem | Main result | Limitation |
| --- | --- | --- |
| [368 · Evasiveness](Evasion.md) | A path certificate bounds the number of inputs forcing every edge query. At order 12 and scale three it gives 246400 inputs of each sign under two explicit tests. | The tests need not hold for an arbitrary increasing property. |
| [420 · Total coloring](Total.md) | Balance color counts across blocks, prescribe missing colors in cliques and coordinate their vertex colors by matching. | The sufficient conditions impose block sizes and restrictions on crossing edges. |
| [442 · Graph packing](Packing.md) | A spectral inequality allows blocks to be removed and restored. A family at the conjectured degree threshold admits many pointwise distinct packings. | Regularity is needed on block pairs used by both graphs. |
| [492 · Lee codes](Lee.md) | Two exterior shells rule out mixed tilings in dimension $n\ge3$ with minimum radius at least $n-1$ and any radius at least $2n-1$. Common radii in that range have an explicit density gap. | Smaller radii are outside the proof. |

## Run the methods

Use Python 3.11 and the standard library in this directory. The [entry point](atlas_engine.py) registers the four methods beside the [previous four](Previous.md) in the explicit planner. Save the following as case.json.

~~~json
{"kind":"evasion","parts":[3,3,3,3],"threshold":6}
~~~

~~~text
python -B atlas_engine.py solve case.json > result.json
python -B atlas_engine.py verify case.json result.json
~~~

The certificate contains a rank bound and the cut groups. The [combined test](test_methods.py) gives inputs for all four new methods and uses all eight extensions in one portfolio. The engine recomputes each extension record during verification. Recognition also evaluates it, so rating can cost as much as solving. The explicit planner is limited to twelve distinct atoms. Enumeration can be exponential.

| Kind | What a true answer establishes | What false means |
| --- | --- | --- |
| evasion | A path certificate for the specified component rule. | The proposed grouping or the search with the given distinguished parts failed. |
| total | A total coloring with the specified degree bound. | Exhaustive finite search excluded that palette. |
| packing | The requested number of block-preserving packings. | The method stalled. In exact mode a surviving core has no block-preserving solution. |
| lee | The shell obstruction rules out the specified tiling. | The bounds are outside the obstruction. |

## Reproduce the checks

~~~text
python -B -m unittest test_evasion test_total test_packing test_lee test_methods
python -B -m unittest test_covers test_planes test_trees
python -B test_atlas.py
python -B test_cubic.py
python -B test_decks.py
~~~

Run with assertions enabled. The tests compare small decision trees, direct coloring checks, permutation searches and shell arithmetic. They include two packings on 1936 vertices, an eight-question budget check and rejection of altered certificates. They do not mechanize the general proofs.
