# Geometric IPS circuits and PSPACE-complete derivative bits

For a binary matrix $M$ of rank $r>0$ in characteristic two, the Boolean residuals $y_i=x_i^2-x_i$ together with $z=1+x^{\mathsf T}My$ have minimum geometric IPS degree exactly $3\cdot 2^{r-1}$. When $M$ is an implicitly indexed middle derivative matrix, testing whether that degree is one modulo five is PSPACE-complete. The same matrices have field-independent rank and give quadratic geometric circuit lower bounds in characteristic zero.

These notes extend three constructions in [Kolin Huang's open-math-results at the source revision](https://github.com/kolinhuang0427/open-math-results/tree/d1fa85ff4ff0facb5db49b76e52af41016f9d18d). They use the distinction between ordinary IPS, which can access the original variables, and geometric IPS, which sees only the equation outputs. See [Grochow and Pitassi](https://arxiv.org/abs/1404.3820). All certificates use formal identities.

| Proof | Scope |
|---|---|
| [Real chambers](Chambers.md) | Quadratic product lower bounds for all annihilators of Huang's two Boolean examples, with arbitrary degree and reuse |
| [Frobenius](Frobenius.md) | Polynomial-size unrestricted-degree geometric proofs for the cube example in every fixed positive characteristic and a finite-field extension |
| [Matrix identities](Matrices.md) | Exact minimum degree, an observation lower bound for equal-trace targets, and failure of geometric certification for inversion |
| [Rank bits](RankBits.md) | One fixed bit of the middle or total derivative dimension on sparse multilinear forms is PSPACE-complete over each fixed field |
| [Secant equations](SecantBits.md) | Three bits on a single irreducible equation of a tensor secant variety |
| [Degree transfer](DegreeTransfer.md) | Exact geometric degree from matrix rank and PSPACE-completeness of a single residue for succinct systems |

The procedures and bounds do not settle polynomial simulation for unrestricted-degree geometric IPS in general or separate P from PSPACE. The input to the derivative-bit problems is an explicit sparse form. The degree-residue hardness uses a succinct matrix description. These are informal proofs.
