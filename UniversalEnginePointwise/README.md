# Universal Engine extensions for pointwise proofs

The engine can now check six additional kinds of questions and translate rational proofs and counterexamples into integral tensor decompositions. **Goldbach remains unresolved.** These are written mathematical arguments and executable certificate checks. They have not undergone independent peer review or formal verification in Lean. No priority claim is made.

## Why the previous approach stalled

The original engine optimizes observations once a formal problem and a set of supported questions are supplied. Its Boolean portfolio treats distinct questions as independent. Its hidden integer model already allows some dependencies. Neither interface automatically supplies the arithmetic relation linking a prime indicator, a Liouville sign, a switched population and an individual target. A tensor representation preserves a witness if one exists. It gives no procedure for finding the rank lower bound that would exclude every witness.

| Failure observed in the Goldbach work | What the extension does | Remaining obligation |
|---|---|---|
| Two upper estimates discard different composites | [Keep the exact intersection](Signed.md) and optimize correlated lower bounds | An effective lower bound on disagreement for the same switched population |
| A mean improves while every complement can still be composite | [Return matching extremizers](Concentration.md) under the specified caps | A new arithmetic constraint violated by the zero-prime examples |
| An almost-all statement leaves one possible failure | [Test whether a failure forces excessive growth](Propagation.md) or give a sparse abstract example | Establish a transfer law for actual integers and the same bad predicate |
| A fixed short list of summands works on a finite interval | [Produce a progression where a linear rule misses](Menus.md), or exhibit linear menu growth on a ray | Use additional arithmetic structure to select witnesses |
| A rank comparison restates the problem | [Compile, verify and decode sparse integral tensors](Tensor.md) in either direction of a rational alternative | Supply valid inputs or a genuinely stronger lower bound |

## Results that change the search

At target 1328 with both entries in $[605,723]$, two individual finite lower bounds are zero. The joint lower bound is $1/2$. Integrality and symmetry certify at least two ordered prime pairs. This uses a finite sieve with explicit indicators. Its weights differ from the earlier asymptotic argument.

At the fourth-root cutoff, the specified population floors and product caps permit zero-prime measures with means near **0.38708906** and **0.60634596**. Both meet the simultaneous floors throughout the stated cutoff range. Further numerical refinement within this relaxation cannot separate primes from composites. The arithmetic use of these caps depends on the earlier analytic arguments. The extremal calculation alone makes no assertion about which measures arise from primes.

For the even window 100 through 120, among the eleven primes from 3 through 37, a minimum of three choices suffices. There are 31 optimal menus. One is $\{3,5,7\}$. The associated tensor has integral rank 104 at flattening rank 103. With only 3 available, the lower-rank decomposition identifies 102 as a missed target. Of course $102=5+97$. The example distinguishes failure of a restricted search from a counterexample.

## Run the package

Use Python 3.11 or later with assertions enabled. All code uses the standard library. In a source-only distribution extract [the source blocks](Source.md) first. Run the following inside the directory containing the Python files. The redirect examples use a shell that writes UTF-8.

~~~text
python -B regression.py
python -B audit.py
python -B audit.py cover > task.json
python -B extended.py rate task.json
python -B extended.py solve task.json > proof.json
python -B extended.py verify task.json proof.json
~~~

The [interface and cautions](Interface.md) give the answer polarity for every question. The new launcher imports the bundled EngineArithmetic implementation and registers adapters without modifying the nine original modules. Existing scripts can instead import extended before constructing their first profile. The test suite exercises the original examples, each new adapter, a mixed portfolio, both complementary rank witnesses, malformed and modified certificates, finite arithmetic and boundary cases. The code tests the stated finite contracts. It does not certify the analytic hypotheses.

## Next experiment

The most useful additional observation would exclude the zero-prime extremizers or force overlap between the two counts of discarded composites. First test a proposed bound against the extremizers and the joint affine constraints. If a compatible counterexample remains, return it. Otherwise check consistency and use the dual certificate to identify exactly which inequalities the proof needs. The graph optimizer can select a cheapest sufficient set from proposed hypotheses. Proving those hypotheses for the primes remains separate.
