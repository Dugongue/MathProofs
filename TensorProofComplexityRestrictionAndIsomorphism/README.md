# Tensor proof complexity, restriction and isomorphism

These five research drafts address published questions and related problems. The arguments have not been independently refereed. Assumptions and remaining questions are listed below.

## Three starting points

**1. Polynomial Calculus.** For the literal tensor-isomorphism equations with inverse matrices, geometric nonisomorphism has a Nullstellensatz certificate of degree at most $36r^2+12$, where $r$ is the largest flattening rank of either tensor. Thus ordinary Polynomial Calculus has a polynomial upper bound without field equations, the specific existence question in [Galesi, Grochow, Pitassi and She, §7.1](https://arxiv.org/pdf/2305.19320#page=31). The same estimate applies with geometric border rank in §7.4. The proof puts the sixth power of the homogenizing variable in the integral closure of the ideal, then applies a dimension bound for ideal membership. A separate example has connected stabilizers, exponentially large separating degree and constant Polynomial Calculus degree. [Proof and example](Arcs.md)

**2. Integral subrank.** For each sufficiently large fixed $r$, deciding between integral subranks $r-1$ and $r$ is computably enumerable complete. One entry of the tensor varies. All instances attain $r$ over every field, every $\mathbb Z_p$ and every $\mathbb Z/N$ for $N>1$. The key step forces two coordinates of paired unimodular bases to be units, so a bilinear system can be recovered over the integers. The same construction yields integral hardness for every fixed pencil $\operatorname{diag}(zI_c,wI_d)$ with both blocks nonempty and $\max(c,d)$ sufficiently large. This uses the integral Diophantine theorem alone. [Proof, §§7–8](SmallTargets.md)

**3. Rational curves from a fixed source.** For one fixed unit tensor $U_r$, rational degeneration is computably enumerable complete even on an affine line of targets with symmetric slices. Rational exact and Laurent-curve ranks agree on this line and take only the values $r,r+1$. Ordinary rank is always $r$ over every completion and over a fixed quadratic extension. The argument excludes collisions by controlling the tangent spaces of a linear section of the rank-one matrices. The arithmetic step uses the [Bhargava–Burungale preprint](https://arxiv.org/abs/2611.16130v2) and [Poonen's Lemma 8.1](https://math.mit.edu/~poonen/papers/chatelet.pdf#page=9). [Proof, including the symmetric strengthening](UnitCurves.md)

## Additional results

| Question | Result | Manuscript |
|---|---|---|
| Restriction to $W$ | Over every field, all supports of dimension at least two with one larger than two suffice. The remaining concise cube test is a repeated rational zero of the determinant. The rationality condition matters over imperfect fields of characteristic two. | [Small targets, §1](SmallTargets.md) |
| Other rational cube targets | Deterministic polynomial time for restriction to every rational $2\times2\times2$ target, also when the target entries are supplied. | [Small targets, §2](SmallTargets.md) |
| Integral matrix targets $1\times r\times r$ | Decidable for the identity at $r=2$. For $r=3$ only representation of 1 by an irreducible primitive cubic determinant on a lattice of $3\times3$ matrices remains. Completeness holds for every sufficiently large fixed $r$. | [Small targets, §§3–6](SmallTargets.md) |
| Ordered integral cube isomorphism | Unconditionally in SPP. Membership in coNP is equivalent to coNP membership for real quadratic order principality. Under GRH both belong to UP and coUP. | [Integral cubes, §§1–5](Cubes.md) |
| Coupling three generators | Constant many quadratic principality decisions suffice when one conductor divides the least common multiple of the other two. Outside that range even primitive cubes with identical determinant forms and local orbits can exhibit an unbounded residual obstruction. | [Integral cubes, §§6–8](Cubes.md) |
| Integral pencil isomorphism | With squarefree binary determinant and $n\ge3$, isomorphism of $2\times n\times n$ tensors is polynomial-time truth-table equivalent to ideal principality in orders of degree-$n$ commutative étale algebras. Irreducible determinants give number fields. | [Integral cubes, §9](Cubes.md) |
| Finite-field isometries | For bounded tensor order, decision and exact counting cost polynomial time in input length and the largest individual general linear group order among repeated elementary divisors of the asymmetry. Multiplicity-one factors can have arbitrary extension degrees. The general bound is Las Vegas. | [Forms, §§1–7](Forms.md) |
| Recovering witnesses | Search in the split distinct-size case with eigenvalues given is polynomial-time Turing equivalent to finite-field root extraction on soluble inputs. There are also flag and class-two group applications. | [Forms, §§8–10](Forms.md) |

The last two directions refine [Chen, Grochow, Qiao, Tang and Zhang, Question 1.11](https://arxiv.org/pdf/2306.03135#page=10). The integral cube comparison is motivated by [Grochow, Qiao, Stange and Sun, Theorem 1.7](https://arxiv.org/pdf/2611.00735#page=9).

## Remaining boundaries

* The optimal Polynomial Calculus degree and general sparse proof size remain open here. Over a nonclosed field an isomorphism over the algebraic closure precludes any refutation by the literal equations.
* The smallest undecidable integral target sizes remain unknown. The positive integral $I_3$ results use [arithmetic purity for spin groups](https://arxiv.org/pdf/1906.06967#page=4).
* A general reduction from integral cubes to decision alone in real quadratic orders remains open. The factored-discriminant result uses a product of two quadratic fields.
* The isometry bound can still be large for a single large repeated factor. Only the stronger optional width estimate in §9 of the forms paper assumes the Qiao–Zhang affine transporter result.
* The rational undecidability claims in the unit-curve paper and the rational part of the fixed-pencil theorem use the cited Diophantine preprint. The integral hardness proofs are independent of it.
