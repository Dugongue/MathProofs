# Audit and limitations

Four research tracks developed the matrix, finite-observation, descent and effective arguments. A separate worker read each of the matrix, bounded-coherence, descent and effective arguments. The finite-probe proof was rechecked in the integration review, including the idealization bound and the use of the two smaller socle quotients. The joint argument was checked against the hypotheses of its four inputs. All reviews are internal and use the same model family.

## Failure cases retained in the analysis

* **Comparing counts.** A lower cardinality bound on a Gorenstein *retract* does not bound the cost of a mere surjective cover. The optimality argument using arbitrary finite-valued functors does not prove the same cutoff for representable ones. A pullback gives a missing count from smaller diagrams but does not automatically reconstruct every map to another quotient.
* **Comparing local rings.** Maps of rings and local homomorphisms of local rings have different effects. A nonunit may turn into a unit along a map to a fraction field. The arithmetic examples explicitly exclude those switches at one prime. The comparison over all other centres uses a unit change of coordinates.
* **Comparing germs.** Associated points detect equality for separated targets. A doubled closed subset shows why the condition changes for nonseparated targets. Local finite type alone does not replace finite type in the latter assertion.
* **Comparing horizons.** Horizon-dependent matches may disagree on the image of the first child. Compactness with finite branching is an existence proof and gives no general computable choice. The congruence proof expands the scaled polynomial before adding gates. Computing the quotients in separate wires could expose the residues being hidden.
* **Comparing matrix actions.** Reindexings are checked on all completions. Requiring the pattern of observed entries itself to be preserved would impose a stronger condition. In the test compiler an output comparison initially reused a zero pin of the equality chain. The current construction separates those slots. Degree seven is an upper bound, with no optimality claim.
* **Comparing products.** In the joint construction the independent factor changes finite observations across signs. The strong agreement of local diagrams is asserted within each sign separately. The combined levels can have singularities. The smooth theorem is obtained before adjoining these factors.

## Computations

[CheckMatrix.py](CheckMatrix.py) constructs the seven endomorphisms $x\mapsto\pm x^j$ for $1\le j\le3$ and $x\mapsto0$ on the truncated algebra $\mathbb Z[x]/(x^4)$. It checks the complete index action for all 49 compositions. For every fourth-power-zero element modulo 4, 8, 9 and 16 it checks pins, forced coordinate values under reindexing and the resulting degree bound. Checking coordinate rows implies agreement of all their pairings without storing a dense square matrix. It also tests the auxiliary divisibility and unit-rescaling identities for moduli through 50. It is an implementation of this example and does not construct a universal Diophantine polynomial.

[Observations/Check.py](Observations/Check.py) checks the finite homomorphism matrix in a square-zero example, distinguishes counts from the way witnesses map to residue points, and enumerates the suspension formula in small rings. [Descent/Check.py](Descent/Check.py) tests a finite comparison graph model and the local charts. [Effective/Check.py](Effective/Check.py) checks the remaining-depth labels and exhibits incompatible finite-horizon choices in a toy transition system.

See [Results.txt](Results.txt). These tests do not exhaust the geometric statements, supply a formal proof, or decide a noncomputable set.
