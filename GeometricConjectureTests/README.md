# Geometric tests of four open problems

These research notes give partial results for independent review. **None claims a full solution of its motivating conjecture or question.** Each note states the hypotheses of the transfer and explains what remains open. The computations check finite parts of the arguments. There is no formal verification or claim of priority.

| Problem | Result | Remaining gap |
|---|---|---|
| [Plane Jacobian conjecture](Keller.md) | Conditional exclusion of geometric degrees 9, 10 and 11. Together with the cited exclusions this would give a lower bound of 12. | Uses identified structural results of a December 2026 preprint. No exclusion in all higher degrees. |
| [Generic border subrank](BorderSubrank.md) | A computable field-independent leading constant with logarithmic additive error for fixed tensor order. In order three the constant is greater than 2.897 and at most 3. | The exact integer in each format remains undetermined. The argument concerns generic tensors of growing size. |
| [Poonen–Voloch density](PlaneCurves.md) | Unconditional height ranges for rational points on random projective plane curves, and a conditional unrestricted result in degrees at least six. | Removal of the cutoff uses a precise Vojta inequality. The general hypersurface conjecture remains open. |
| [Rota's basis conjecture](Rota.md) | An optimal number of whole rows in an online rank-query variant under a high-girth prefix condition, allowing a linear shortfall in girth. | Neither the unrestricted online guarantee in even rank nor the full offline square follows. |

## What the translation gives

The tensor result makes the most direct use of simultaneous incidence constraints. A change of coordinates must impose a prescribed array of coefficients. A possible failure has a dual tensor witness, and specifying its image subspaces and a small box of entries bounds the dimension of all such witnesses. The same boxes give necessary conditions by projecting any candidate degeneration. Comparing the two bounds recovers a statement about the original tensor.

For plane curves the object to count is a lattice of equations through the unknown point. Restricting the equations to a moving line turns rank information into a bound for the point height. For Keller maps the geometry of one fibre supplies an integer bound on the possible branch data of a hypothetical counterexample. For Rota placements the tested subspaces are closures of pairs of columns. One chosen element can improve many ranks simultaneously, and the resulting matching argument also works for abstract matroids.

These arguments need additional information specific to their domains. Mere existence of a geometric encoding would give none of the dimension, height, ramification or assignment bounds.

## Reproducing the finite checks

Use Python 3.10 or later with assertions enabled. No external packages are needed.

* [KellerChecks.py](KellerChecks.py) enumerates pole configurations, possible rectangles and two levels of local splits.
* [BorderChecks.py](BorderChecks.py) verifies the strict rational estimate and tests differentials over three small characteristics.
* [PlaneChecks.py](PlaneChecks.py) maximizes piecewise affine bounds using exact rational numbers.
* [RotaChecks.py](RotaChecks.py) checks small incidence graphs and arithmetic for the online strategy.
