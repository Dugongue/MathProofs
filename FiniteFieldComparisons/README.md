# Finite-field comparisons and sparse matrix completions

These research notes connect diagram isometries, matrix completion and sign distributions. Each note numbers its own theorems.

## Main paths through the material

| Topic | Where to look | Main conclusion |
|---|---|---|
| Binary-field implication | [Origins and assumptions](00-origins.md) | Ganz connects determinant witnesses to root search. Zhang is the binary-field input. |
| Odd characteristic | [01](01-odd-characteristic.md) | Constructive lifting, all four classical factors, signs, image, counting and root equivalence |
| First applications | [02](02-first-crossovers.md) | Additive threshold on signs, Hanner comparison, rank-one support and linked tensors |
| All fixed characteristics | [03](03-all-fields.md) | Binary shear independence, general determinant alphabet, pure tensors, higher-rank completion |
| Graphs and geometry | [04, sections 1–4](04-further-results.md) | A single binary full-rank count encodes the Tutte polynomial. Sparse masks encode chromatic number. |
| Tensor algorithms | [04, section 5](04-further-results.md) | Bounded individual multilinear ranks suffice at fixed field, regardless of total shared dimensions. |
| Determinant predicates | [04, section 6](04-further-results.md) | With monomial equations, fixed extra predicates split according to coset closure. |
| Sign moments | [04, sections 7–8](04-further-results.md) | Exact defect for each coset at even powers and a rigidity theorem at other powers |
| Further variants, corrections and boundaries | [05](05-variants-and-limits.md) | Alternative reductions, scope changes and unresolved questions |
| Tests and implementation | [06](06-verification.md) | Recorded results, scope and instructions for the four code listings in Markdown |

## What the different qualifications mean

- **Fixed field** means the number of field elements is constant. Brute-force root search is polynomial here.
- **Fixed characteristic** permits the extension degree to grow. The polynomial-time construction conclusions for unrestricted determinant systems in that regime use the cited candidate results. Decision and counting in the base comparison problems do not use those logarithm assumptions.
- **Written proofs** have not been formally verified or independently peer reviewed. No priority claim is made. In particular the external papers are inputs to the claims attributed to them.
- **Finite controls** test formulas and small instances. They do not certify general algorithms.

In 01 the local reference [D] denotes Anonymous. In 03 and 04 the shorthand [D], [C] and [S] refers to notes 01, 02 and 03 respectively, with [A] for Anonymous in 03. Reference labels are local to each file.
