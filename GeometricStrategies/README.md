# Geometric strategies, tensor limits and exact implementation

The aim is to decide when a solution in a geometric model supplies the particular kind of answer needed in the original problem. A new feature here is the ability to constrain a whole strategy. One may prescribe what each player sees, test their responses on every play, and require a single bounded decomposition of all the answers across different plays.

These are proposed research proofs, with internal checks and examples. No claim of priority, external verification or general practical efficiency is made.

## Main results

| Task | What the translation returns | Essential limits |
|---|---|---|
| [Simultaneous strategies](solve/Proof.md) | A computable grid size for closed projective games with arbitrary overlapping observations, uniform over coefficients and characteristics. Finite constructible lists of possible local moves suffice. | Branch choices can require arbitrary functions. With general constructible predicates and two incomparable views even finite response alphabets give an undecidable problem. |
| [Limits of product spans](transfer/Proof.md) | A bound on the order of simultaneous degenerations depending only on the number of slots $r$. For order $d$, ordinary rank is at most $r(dB_r+1)$ when geometric border rank is at most $r$, with explicit $B_r$. | The bound is large. Fixed specializations require nonzero factors. Separate motions for separate outputs can be incompatible. |
| [Dense tensor algorithms](transfer/Decision.md) | A deterministic $F(r)L^{O(1)}$ bit-time test for complex border rank of rational dense input of length $L$, with arbitrary order. Also covers shared motions. | The parameter dependence is very large. Dense length matters. No assumption of a flattening reaching $r$ is required. |
| [A strategy with a global bound](Joint.md) | A computable grid cutoff even with simultaneous border-rank constraints on whole response tables, for scalar outputs integral over the observed inputs. One motion represents each entire table. | Properness of the observable choices and closedness of table tests are used explicitly. |
| [Rational tensor catalysts](arithmetic/Proof.md) | Encode a hypergraph of cover number $\tau$ by two algebras. Both the minimum catalyst mode ranks and the least extension degree are exactly $2^\tau$. Classify all optimal catalysts. | Real, local and congruence isomorphisms can all hold. Computing the global optimum is NP-hard with binary budgets, and counting optima can be #P-hard even with an optimum certificate. |
| [Exact sampling from unknown probabilities](root/Proof.md) | Decide and synthesize a finite machine for arbitrary equations affine in the output law on full-support semialgebraic input models. | Quadratic systems are computably enumerable complete, even for a single biased coin. Even passing arbitrarily many finite algebraic derivative tests need not yield a machine. |

## How the methods fit together

The earlier geometric program realizes whole projective incidence problems, keeps track of the maps between solutions, and tests when one can recover witnesses over the desired field. Three distinctions in that program become operational here.

**From finite to infinite.** For a closed projective game, write one response variable for each observed tuple on a finite grid. Sharing these variables records who has which information. The earlier compactness argument required every grid size. The strategy proof now supplies an effective stopping rule by searching simultaneously for a failed grid and for a generic solution satisfying precise field restrictions. A finite incidence problem can then be represented by projective equations with the same shared variables. The argument allows algebraic dependence on a local input. Insisting on a rational formula or a finite machine changes the problem.

**From a limit to finite data.** For a proposed shared tensor motion, work in the algebra of values on the moving slots. A small set of modes generates the relevant lattice. Bounding a determinant on an algebraic curve bounds the needed motion order. The dense algorithm then learns which combinations of letters are invisible to all remaining products. That last step is useful even with a deficient flattening. It gives a parameterized counterpart to [the variable-rank hardness result](https://hexagonmath.org/2612.02001v1).

**From separate answers to one resource.** A common low-rank response table, a catalyst that works on several edge pairs, and a machine valid on every bias all require a common witness. In the table problem one can recover a finite core by slice bases. For catalysts a Galois action on the common summands survives every rational isomorphism. In sampling, the numerator polynomials must obey the same equations on the entire model. Which of these conditions applies determines whether the method gives an algorithm, a cost formula or an impossibility proof.

## Predictions to check before starting another problem

1. Specify whether the output must be a point, a function, a simultaneous family, a limiting motion or an implementation. Write down the equalities between copies of the same witness.
2. Look for a bound on a **specific** dimension. A bounded number of slots controls motion order. Bounded slice ranks control the size of a table core. A bound on each finite table alone, varying with the table, gives neither conclusion.
3. Check the return map on exceptional inputs. In the joint theorem hidden coefficients may go to infinity, but all actual responses remain integral or projective. In arithmetic, a single coherent action over the base field is stronger than compatible reductions modulo every integer.
4. Separate computability from cost. A cutoff obtained by proof enumeration can settle decidability while remaining unusable for a given finite instance. A parameterized bit bound requires control of the input representation as well as degrees.
5. Try to break the proposed return rule first. The notes give explicit failures for nonclosed tests, incompatible tensor motions, arithmetic descent and exact implementation. They supply tests for future translations, without estimating a universal probability of solving open problems.

## External inputs and verification

Recent prompts for this work include [Long on finite-state simulation](https://hexagonmath.org/2612.01354v1), [polynomial sequence systems](https://hexagonmath.org/2612.00734v1), [Eto on local tensor measurements](https://hexagonmath.org/pdf/2612.01637v1) and [Diao on cancellation](https://hexagonmath.org/2612.01744v1). The notes distinguish motivation from external theorems used in the proofs. They do not require accepting the results of these recent manuscripts.

Use Python 3.11 with assertions enabled. Each checker runs independently with the standard library. The tests exercise finite examples, construction steps and exact identities. They do not establish the mathematical theorems by enumeration.

```text
python -B solve/Check.py
python -B transfer/Check.py
python -B transfer/ProbeCheck.py
python -B JointCheck.py
python -B arithmetic/Check.py
python -B root/Check.py
```

[Recorded results](Results.txt) and [SHA-256 digests](SHA256.txt) are included.
