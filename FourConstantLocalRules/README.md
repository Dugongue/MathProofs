# Can a finite local rule give the exact constant?

These papers test specific routes to the four exact values in [ProofAtlas release 36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They prove restrictions on those routes. The four values themselves remain unresolved.

## What fails, and where

**203. Real Grothendieck constant.** [Two obstructions to sharp Gaussian rounding](Hyperplanes.md) excludes every fixed number of homogeneous halfspace tests, even with arbitrary mixtures. It separately excludes finite mixtures of affine polyhedral rules. [An analyticity test](Strip.md) constrains the Taylor series for arbitrary fixed-dimensional sharp laws. These arguments leave room for unbounded complexity. The earlier [contact](Contact.md) and [arithmetic support](Support.md) proofs are included for the inputs they supply.

**284. Square site threshold.** [Strict improvement of finite windows](Windows.md) shows that no fixed finite menu of the specified unweighted comparisons can reach the critical endpoint. Its proof reroutes two terminal paths so that one ordinary corner alone controls connection. It gives no evaluation at infinite window size and makes no claim for arbitrary signed comparisons.

**366. Square walks.** In [Cancelling both double visits](YangBaxter.md), the only candidate ordinary weight in the span of the rhombus arrays is $\sqrt2-1$. Its reciprocal counts a partially directed model. Allowing one more bridge block already gives strictly larger growth. Even compatible invertible changes of the binary basis on individual edges cannot fix that discrepancy under the local matching hypothesis.

**366 and 499. Square and cubic walks.** [Local replacements](Passages.md) classifies equality in the comparison between the full log growth and the ordinary mean log weight plus $\log\mu$. The only equality cases have no positive second passages and differ from constant weights by endpoint factors. In particular a positive trivalent network connecting all ports introduces an exponential discrepancy under the stated calibration. This is a statement about replacements measured in coarse steps.

The common question from the Universal Engine approach is which distinctions have to survive a change in the observed data. Here those distinctions include local passage weights, access to a second passage, the size of a comparison window and the complexity of a Gaussian partition. A restriction on one observation does not extend to all ways of computing the underlying value.

## Checks and scope

The [window tests](window_checks.py) check 380,620 pairs of ports. The [passage tests](passage_checks.py) verify the local linear constraints and detour geometries in two and three dimensions. The [weight tests](test_weights.py) verify an exact Laurent polynomial identity and 9,330 concatenations. The [earlier rational checks](ContactChecks.py) concern the numerical implications of the contact paper. Run with Python 3.10 or later.

These tests cover finite ingredients. The analytic proofs use cited mathematical inputs, including preprints, and have not been formally verified. No priority or numerical record is claimed.
