# Exact witnesses and Euclidean costs in tensor geometry

**Main result.** Given a finite polynomial system $X$ over a field $k$, the geometric solver can turn it into a pair of tensors $S,T$. A catalyst is a nonzero auxiliary tensor $C$ supplied to the conversion and returned intact. The conversion uses one linear map on each of the three grouped factors. For every positive integer $n$ the problem is
$$
 S^{\otimes n}\otimes C\ \longrightarrow\ T^{\otimes n}\otimes C .
$$

If $X$ has a point over an algebraic closure, the minimum possible dimensions of the three supports of $C$ are simultaneously
$$
 (d,d,d),\qquad d=\min\{[E:k]\mid E/k\text{ finite and }X(E)\ne\varnothing\}.
$$
If there is no geometric point, no catalyst works. Over a perfect field the minimum value of **every** normalized spectral point on the catalyst is exactly $d$. These results in [Catalysts](Catalysts.md) and [Prices](Prices.md) are independent of the recent manuscripts.

**Conditional geometric interpretation.** Assume [OpenAI's Euclidean pricing theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf). For three sites forming a triangle of perimeter $p$ and a perfect ground field, the least possible price of a working catalyst is
$$
 \boxed{\frac p2\log_2 d.}
$$
Here the original three local maps remain separate. The site placement is used to measure the auxiliary resource. A single minimum-degree field multiplication tensor attains the bound at every placement and every power. This is the precise link between arithmetic information in a search space and a Euclidean invariant.

The conversion from $S$ to $T$ passes **every** spectral price inequality before adding a catalyst, even for an inconsistent system. One must ask how expensive a returned witness resource has to be. Measuring only the proposed input and output can miss the entire obstruction.

## A small example

Use $X=\{z^2+z+1=0\}$ over the field of two elements. Neither zero nor one solves the equation. No exact power conversion works on its own. Over the four-element field there is a root. Its multiplication tensor, expressed in a binary basis, gives exactly the missing resource. It has dimensions $2,2,2$, and the three conversion maps return it unchanged. On a unit equilateral triangle its conditional price is $3/2$.

The included program builds the compact tensor pair, finds the extension witness, converts the three extension matrices to binary block matrices, contracts them against the source and multiplication tensor, and tests equality against the required output. It also checks a common six-dimensional catalyst for this quadratic and a cubic. A negative control deliberately breaks one map and checks that the verifier rejects it.

## How the methods connect

The two linked posts proposed a common explanation for several announcements. [The dependency map](ReleaseMap.md) tracks the nineteen OpenAI manuscripts and separates their claims from those in the Alpöge announcement. A specific common antecedent in the zeta work is the use of high multiplicity in Stepanov's method. The accessible December statement archive does not supply a comparison between absolute shtuki and tensor prices. A proof of that proposed identification would require a definition of the objects and a translation preserving operations, local measurements and the nonvanishing argument.

The construction here combines three questions which can give different answers on the very same input.

| Question | What the method keeps | Where to look |
|---|---|---|
| Which witnesses exist over a specified ring? | A solution chart and, in the labelled construction, an entire scheme of maps up to explicit factors | [Earlier arithmetic construction](../GeometricConstraintSolvers/Arithmetic.md) and [exact powers](ExactPowers.md) |
| What is invisible after allowing a small overhead? | A one-parameter family and an explicit bound of $n+1$ copies at power $n$ | [Exact powers, Sections 3–5](ExactPowers.md) |
| How much reusable information is needed for an exact solution? | A field of definition extracted from an arbitrary working catalyst | [Catalysts](Catalysts.md), [prices](Prices.md) and [joint tasks](Joint.md) |

The original [geometric solver](../GeometricConstraintSolvers/README.md) supplies other inputs through its transformations of projective conditions, matrix completions, games and finite-field questions. Use a transformation only for the outputs it preserves. For instance an affine projector presentation retaining field-valued existence over every extension preserves least point degrees. Recovering counts or a metric on the input requires further control.

## Consequences and boundary cases

* [One catalyst for several problems](Joint.md) proves that a common catalyst measures the cost of obtaining solutions in **one field**. A quadratic and a cubic over the binary field can require dimension six together. With many square-root tests, independence versus one shared determinant changes the minimum from $2^h$ to two. The algebraic examples are unconditional. Realizing the parameters as specified elliptic periods requires the period preprint.
* [Centroids](Centroid.md) and [finite étale algebras](Etale.md) classify every working catalyst for a second family. Finding one root of a generic degree-$m$ polynomial requires dimension $m$ in the affine encoding. Splitting its entire algebra requires $m!$ in the algebra comparison. In the latter pair the input and output have identical spectral values. There is also an explicit six-dimensional rational example with local isomorphisms at every place and modulo every positive integer but no rational restriction in either direction at any power.
* [Integral lifts](Prices.md) use the proposed arithmetic tensor inequality to bound the complex cost of any integer tensor lifting a binary catalyst. The minimum over all such lifts is sharp. The proof covers overlapping placements of separate tasks.
* [Frobenius and multiplicity](Frobenius.md) connect classical point counting with the tests. On an explicit elliptic curve the minimum catalyst dimension changes from one to two when the request goes from 25 to 26 distinct points. Extension-catalyst tests recover the point counts defining a zeta series.
* [Period queries](PeriodQueries.md) transfer a conditional orbit theorem to quantified algebraic questions. The same note gives an unconditional source of freely chosen generic coefficients. This supplies explicit generic instances for the [border-subrank formula](../ExactGenericBorderSubrank/README.md) and [constant estimates](../TensorCoefficientBounds/README.md). The exact leading constant is still undetermined.

## Running the integrated solver

Use Python 3.10 or later with SymPy and assertions enabled. From the project root run

```text
python -B TensorPrices/BinaryCatalysts.py
python -B TensorPrices/RunChecks.py
```

The second command exercises the original solver and the extension. It includes the sparse tensor checks, three-mode binary contractions, negative controls, the Laurent identities, subgroup calculations, finite-field splitting, Jacobian tests on the period chart and the direct curve counts. The separate large C++ computation in the earlier [coefficient proof](../TensorCoefficientBounds/README.md) has its own reproduction instructions.

For a custom instance, run the following from the project root. Inputs to the program are explicit SymPy polynomials with integer coefficients. The parameter pins in the original solver are also supported.

```python
import sys
sys.path[:0] = ["GeometricConstraintSolvers", "TensorPrices"]
from sympy import Symbol
from engine import Problem
from TensorCompiler import TensorCompiler
from BinaryCatalysts import least_degree, catalyst_maps, verify_maps

x = Symbol("x")
problem = Problem([x], [x**2 + x + 1])
compiler = TensorCompiler(problem)
field, (point,) = least_degree([problem], limit=3)
maps = catalyst_maps(compiler, field, point)
assert verify_maps(compiler, field, maps)
print(compiler.metadata(), field.d, point)
```

The compiler streams slices of the compact diagonal-source version and constructs map columns for supplied solutions. It omits the private labels needed to parametrize every map in the stronger scheme theorem. The binary extension search enumerates a finite range and is intended for small instances. A failure to find a point through a specified degree is only a bounded exclusion. The results do not constitute a general algorithm for rational points.

## Status

These are research proofs for independent review. The software checks are finite and do not certify the general proofs. No priority claim or formal verification is made. The exact tensor constructions, catalyst extraction, joint theorem, algebra classification and curve example do not require the proposed solutions to the large number-theory conjectures. The geometric pricing, modular estimate and claims about specified periods each name the preprint used. External manuscripts and announcement archives are linked for attribution and are not redistributed here.
