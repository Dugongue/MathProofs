# Tensor isomorphism questions

These four research drafts study which changes of basis identify two tensors and how the answer changes when each determinant is prescribed. The numbering groups 28 questions by topic.

| Questions | Main topics | Scope |
|---|---|---|
| [1–7](tier1_problems_1_to_7.md) | Arithmetic witnesses and reductions | The proposed witness bound concerns expanded rational matrices. General decidability uses Sarkisyan’s work. |
| [8–16](tier2_problems_8_to_16.md) | Matrix codes, random tensors and reductions | The density and collision estimates in 12.1 and 8.1 and the arithmetic bound in 16.1 need further justification. |
| [17–21](tier3_problems_17_to_21.md) | Orthogonal, symplectic and unitary actions | The definite-form obstruction concerns polynomial maps. Determinant tests depend on the supplied stabilizer data. |
| [22–28](tier4_problems_22_to_28.md) | Orbit splitting and descent | The trace test concerns geometric orbits in characteristic zero. The finite-field Smith form calculation takes exponent coordinates as input. |

## Evidence and scope

The proposed arguments have not been independently audited or formally verified. The numerical examples are reported checks on individual inputs. They do not prove asymptotic complexity, density or novelty. General polynomial-time comparison of random balanced three-tensors over fixed finite fields and the unrestricted reduction from special-linear to ordinary decision remain unresolved here.

Related material includes the [symplectic reduction](../TIEqTISp.lean), [orthogonal reductions](../OrthogonalTIStandalone.lean), [unitary results](../ClassicalTensorOpenQuestions/Unitary.md), [number-field decision proof](../RationalTensorTransporters/Results.md), [exact mean-time comparison](../TensorMeanTime/Unmarked.md) and [average-case determinant constraints](../AverageCaseSpecialLinearTensorIsomorphism/README.md).
