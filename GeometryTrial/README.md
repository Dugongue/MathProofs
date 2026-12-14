# Geometric methods across fifty research problems

This collection records a small prospective test of geometric approaches to established mathematical problems. It contains informal candidate proofs, including restrictions on rational cycles, basis rearrangements and tensor isomorphism. **None of the eleven eligible attempts settled its full target.** Proofs received a separate internal review by another AI worker within the same model family. Priority and correctness remain subject to independent review.

## Rational quadratic cycles

For rational c with at most four distinct prime divisors in its reduced denominator, the [four-prime argument](Follow4.md) gives a candidate proof that every rational periodic point of x ↦ x²+c has exact period at most three. [Eliahou and Fares, Theorem 3.16](https://arxiv.org/pdf/1903.08865#page=14) treat at most two primes. The trial reached three. The fourth prime came from follow-up work outside the trial.

After local period restrictions, a hypothetical six-cycle would force one of 7 and 13 to be a good prime. Valuations at the bad primes put the vector of fifteen squared pair sums in a product of finite monomial images. At both test primes this set misses every allowed target. The same test at 11 fails. See the [follow-up review](audit-Follow4.md), [checker](Follow4.py) and [enumeration](Follow4.py.txt). The reviewer of this extension developed the three-prime approach. Another worker reviewed that common argument.

## Proofs and audits

Each row links to a mathematical note and its review. The table gives the final internal assessment. Some notes retain the author's initial assessment. In case of disagreement the review takes precedence.

| Problem | Finding and scope | Review |
|---|---|---|
| [N06 · Flynn–Poonen–Schaefer](N06.md) | Period at most three under the three-prime hypothesis. [Check](N06check.py) and [output](N06check.py.txt). | [Positive case](audit-N06.md) |
| [D05 · Rota’s basis conjecture](D05.md) | For fixed 0 < α < 3−2√2 and sufficiently large rank n, a rearrangement exists if every occurrence hyperplane has size at most n−1+αn. | [Positive case after repair](audit-D05.md) |
| [A04 · Three-tensor isomorphism](A04.md) | Reduction to graph isomorphism on a recognizable graph-isomorphism-hard domain over a fixed finite field, with a tractable subcase. | [Positive case](audit-A04.md) |
| [D01 · White’s quadratic generation question](D01.md) | Quadratic-move diameter at most 3^(k−2) under occurrence girth and hyperplane bounds. Arbitrary two-part redistributions are allowed. | [Positive case](audit-D01.md) |
| [D13 · Square peg](D13.md) | Rectangles of specified aspect on continuous paths making two turns in sufficiently thin elliptic annuli. | [Positive case](audit-D13.md) |
| [A01 · Murphy’s law for Hilbert schemes of points](A01.md) | Extra quadratic obstructions in ordinary TNT frames under the stated axis and retraction hypotheses. | [Method obstruction](audit-A01.md) |
| [N01 · Hilbert’s tenth problem for a cubic](N01.md) | A single cubic cannot simultaneously encode two independent multiplication gates by the indicated finite affine lifts. | [Method obstruction](audit-N01.md) |
| [G10 · Square-root sums](G10.md) | A quarter-power denominator law for a particular family of rational upper certificates. | [Method obstruction](audit-G10.md) |
| [N05 · Potential density on K3 surfaces](N05.md) | Finiteness of simultaneous rational lifts from a fixed general member through specified independent-parameter components. | [Method obstruction](audit-N05.md) |
| [A09 · Plane Jacobian conjecture](A09.md) | A necessary Newton face test. Its added reach over prior tests remains uncertain. | [No progress credit](audit-A09.md) |
| [G01 · Polygon visibility recognition](G01.md) | Boundary forcing under an angular promise. Hardness of the promised ordered problem remains unproved. | [No progress credit](audit-G01.md) |
| [G04 · SIC existence](G04.md) | A prior all-dimensional existence claim was missed during screening. The limited observation receives no score. | [Excluded](audit-G04.md) |

Two failed arguments are retained as historical text. The [withdrawn Rota estimate](withdrawn-D05.txt) lost a factor of n. The main note uses the cumulative estimate obtained in review. The [withdrawn polygon construction](withdrawn-G01.txt) gave unintended visibility on a square. The main note includes the counterexample and the narrower transfer.

## Forecast test

The [50-problem register](Forecasts.csv) includes precise statements, evidence of prominence, literature checks, eight scores, probabilities and outcomes. F means a full solution, P includes positive cases or substantial obstructions to a specific approach, and T means an exact geometric equivalence or sufficient return criterion at the stated scope. These endpoints overlap. Known translations count. Zero forecasts represent less than half a percent. Blank outcomes indicate untested questions.

| Original fit | Eligible | F | P | Positive cases | T | Full-scope T |
|---|---:|---:|---:|---:|---:|---:|
| High | 4 | 0 | 3 | 1 | 4 | 2 |
| Middle | 3 | 0 | 3 | 3 | 3 | 1 |
| Low | 4 | 0 | 3 | 1 | 4 | 1 |

Four workers each received one question per band. Each attempt had the same approximate allowance of five active minutes, two routes, 3,000 reasoning and writing tokens and six computation or search batches. Actual time and hardware use were not metered. Additional verification and follow-up were separate. The main scores include the Rota repair. Excluding it leaves eight progress results, including four positive cases.

The original fit score chose the progress result in 10 of 18 hit–miss pairs with half credit for ties. The original progress forecasts scored 8 of 18. With only positive cases the fit score achieved 13 of 30. The first eight attempts suggested giving more weight to controlling exceptions and returning a conclusion to the target. The three eligible held-out attempts all had the same F, P and T outcomes. They cannot validate a new ordering. On these three the progress Brier loss fell from 0.6044 to 0.3978. A post hoc comparison changing only the reference rate gave 0.4145. Most of the gain came from the higher assumed progress rate.

The [preliminary record](Frozen.json) preceded a balancing change from A06 to A04. The [operative protocol and forecasts](Trial.json) came before the attempts. The [revised weights and forecasts](Revision.json) came after eight attempts and before the final four. G04 was excluded without a replacement attempt. The current register adds G13, P versus NP, as an untested entry only. These local records have no independent timestamp. The sample was deliberately selected, field and worker are confounded, and the broad translation criterion often includes restricted problems. The experiment provides little evidence about predicting full solutions.

## Reproduction

Run from this directory using Python 3.10 or later with assertions enabled. Only the standard library is needed.

~~~sh
python -B Evaluate.py
python -B N06check.py
python -B Follow4.py
~~~

[Evaluate.py](Evaluate.py) checks the forecast records, reconstructs the original note hashes including their line endings and checks the [analysis](analysis.json) and CSV. Its labels encode human-readable judgments from the reviews. The arithmetic programs check the finite enumerations. The mathematical reductions still require proof review.
