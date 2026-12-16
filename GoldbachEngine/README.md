# Universal Engine for Goldbach

**Goldbach remains unresolved.** The Engine now verifies a contiguous finite prefix, optimizes a parity test against explicit zero-pair distributions and checks the arithmetic needed to connect a proposed infinite estimate to finite coverage. It cannot prove the missing uniform estimate.

## What changed

* [Parity](Parity.md) gives an exact sign identity. At the chosen relative cutoffs only two classes of three-prime products imitate a prime. Using ordinary sieve inputs, disagreement on at least 12.63% of retained pairs suffices at a sufficiently large target. Stronger dispersion estimates would reduce this to 9.574%. These are sufficient thresholds, not progress percentages. The counts still contain the unknown prime-pair contribution.
* [Sieve search](SieveSearch.md) and [recovery](Rescue.md) give a separate test for the earlier signed sum. Their combined inequality appears at the end of the parity note. The numerical margins are checked with rational bounds. The analytic arguments require independent review.
* [Transfer](Transfer.md) shows how to certify a parent from a restricted pair at a larger target. [Effective transfer](Effective.md) proves a precise implication from a hypothetical estimate at larger scales. It explains why the example hypothesis may be too strong and identifies the particular residue classes that matter.
* [The transcript](Transcript.md) separates the universal result, conditional calculations and finite coverage. The universal query is deliberately left unresolved. No assumed estimate is registered as a fact.

## Finite audit

For each even integer from 6 through 524288 the program uses the dyadic window containing the target. For 262138 of these it obtains a positive lower bound from the difference between the disagreement count and a switched composite count. The four remaining targets have the following certificates outside that argument. The case 4 is checked separately by 2 + 2. Together these cover all 262143 even targets starting at 4.

| Target | Larger pair | Transferred pair |
|---:|---|---|
| 14 | 56 = 3 + 53 | 3 + 11 |
| 16 | 34 = 3 + 31 | 3 + 13 |
| 62 | 4052 = 3 + 4049 | 3 + 59 |
| 64 | 8254 = 11 + 8243 | 11 + 53 |

This range tests the method. It makes no claim to extend computational records. In a separate replay the earlier 86016 targets include 689 failures and three rounding ambiguities of the old numerical test. All receive positive finite lower bounds from the recovery module. Those windows overlap the contiguous run.

## Run and verify

[Download the complete source and extraction instructions](Source.md) to recreate all 57 release files, including the original notes, JSON inputs and SHA-256 checksums. The readable copies here use flat links for navigation.

Use Python 3.11 with the standard library in the extracted directory. Run without optimization so assertion-based tests are active.

~~~text
python -B goldbach.py status
python -B regression.py
python -B test_goldbach.py
python -B goldbach.py solve example.json
~~~

The optional argument after status is the last dyadic exponent from 3 through 21. The default is 19. The first test suite replays the previous Engine. The second checks individual adapters, altered evidence, 72 minimax problems, independent trial division through 1024, every prefix window, the four repairs, the signed replay and the conditional arithmetic. For a single user-selected problem save the JSON produced by solve and pass its path as the second filename to verify. The status file is a collection of reports with its own replay in the second suite.

| Task kind | Meaning of a true answer |
|---|---|
| parity_budget | The worst error fraction in the specified zero-pair relaxation lies strictly below the requested threshold. |
| parity_window | The finite difference bound is positive at every target in this window. |
| signed_rescue | A verified finite lower bound reaches the requested minimum at this target. |
| sieve_margin | A rational enclosure exceeds the requested coefficient. |
| digit_transfer | A restricted lift exists at the specified depth. |
| tail_cover | The given hypothetical estimate would cover the range beyond the specified endpoint. |

The launcher imports the earlier Engine and registers all six tasks. The finite verifier recomputes the window statistics and uses trial division on the lifts. A false result for one method does not assert the existence of a counterexample. Supporting arguments from the earlier work are in the prior directory. Its program listings document those earlier calculations. The files in this directory are the active implementation.

## The next mathematical question

Can one control the upper tail of the signed sum in equation (1) of the parity note at **each** even target, or force a restricted lift at every target where the sign argument fails? A result on average leaves room for isolated failures. The explicit composite allocation in the transcript shows exactly how the current cell bounds can accommodate zero prime pairs. Neither the finite computation nor the optimization supplies that missing arithmetic information. No analytic proof in this package has been formally verified.
