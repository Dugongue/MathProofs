# An all-level counterexample with projective quantum measurements

The counterexamples in [the joint cohomology criterion](Joint.md) use only compatible probability distributions. Here the same failure occurs for the support of a pure quantum state with local rank-one projective measurements. We address [Carù's Conjecture 9.1](https://arxiv.org/pdf/1807.04203#page=44) with its original quantifier over descendants.

**Theorem.** There is a two-party model with 18 measurements per party, four outcomes per measurement and local Hilbert spaces of dimension four with the following properties.

* The support has no global section.
* At every original section and every joint level the cohomological test fails to detect logical contextuality. At every level the strong test fails too.
* The conclusions about formal extensions hold with integral coefficients and hence after reduction to any nonzero coefficient ring with identity.

## From orthogonality to exact supports

Let $`V`$ be any finite set of at least three distinct real rays in dimension four. Choose one unit representative per ray and identify the real Euclidean space with the quaternions, using inner product $`\operatorname{Re}(\bar v w)`$. At each ray use on both sides the orthonormal basis
```math
 b_a(v)=v t e_a,\qquad (e_1,e_2,e_3,e_4)=(1,\mathbf i,\mathbf j,\mathbf k)
```
for a single unit quaternion $`t`$ to be chosen. These are real vectors defining projectors on $`\mathbb C^4`$. This uses the four-dimensional orthogonal design underlying the quantum colouring construction of [Cameron et al., Proposition 12](https://arxiv.org/pdf/quant-ph/0608016#page=5). We need control of the entire support, including the questions on nonorthogonal rays.

For distinct $`v,w`$ the imaginary part of $`\bar v w`$ is nonzero. Choose $`t`$ so that the three imaginary coordinates of $`\bar t\bar v w t`$ are all nonzero for every distinct pair. Such a simultaneous choice exists. For each pair and coordinate the vanishing equation is a real homogeneous polynomial in the four coordinates of $`t`$, nonzero as a polynomial since quaternionic conjugation by units rotates any given unit imaginary vector to any other. Indeed for unit imaginary $`u,v'`$ with $`v'\ne-u`$, the nonzero quaternion $`u+v'`$ intertwines them by $`u(u+v')=(u+v')v'`$. For opposite vectors use an orthogonal imaginary unit. The finite product of the nonzero polynomials is nonzero, so a real point avoids all their zero sets. Normalize it.

Use the state $`\frac12\sum_{l=1}^4 |l\rangle\otimes|l\rangle`$. Its amplitude at outcomes $`a,b`$ of questions $`v,w`$ is
```math
 \frac12\langle b_a(v),b_b(w)\rangle
 =\frac12\operatorname{Re}(\bar e_a\bar t\bar v w t e_b).
```
For $`a=b`$ this is half the real part of $`\bar v w`$. For $`a\ne b`$ it is up to sign half one imaginary coordinate of $`\bar t\bar v w t`$, by cyclic invariance of the real part and the quaternion multiplication rules. Thus the support on the complete bipartite measurement cover is exactly as follows.

| Questions | Allowed answers |
|---|---|
| Same ray | Equal pairs |
| Orthogonal rays | Unequal pairs |
| Distinct nonorthogonal rays | All pairs |

A global section is therefore precisely a proper four-colouring of the orthogonality graph. The diagonal questions identify the two parties' assignments.

## Why every section escapes detection

Prescribe an allowed pair at $`(v,w)`$. Give both copies of each ray the same provisional colour. Choose these colours to match the prescribed section, and to satisfy every context in the row of $`v`$. This is possible since each other ray contributes only one such constraint. Take the corresponding basis vectors throughout that row and on the diagonal.

On every remaining pair the support is either complete or consists of all unequal pairs. In both cases the bipartite support graph is connected. Between the two provisional colours use a path in this graph with coefficients alternately $`+1,-1`$, starting and ending with $`+1`$. It gives the prescribed point marginals on both sides. We have thus obtained a compatible integral formal family. The entire row of $`v`$ is pure and its intersection graph is a clique containing the specified context. The [line graph criterion and lifting proof](Joint.md) now give the asserted failure at every level. This argument works for each original section separately.

## The parity obstruction

Take the 18 real rays of [Cabello, Estebaranz and García-Alcaine, equations (1)–(9)](https://arxiv.org/pdf/quant-ph/9706009#page=3). The nine orthogonal tetrads there use each ray twice. In a proper four-colouring each tetrad uses any fixed colour once, so that colour has nine incidences. Counting twice the number of rays of that colour gives an even number, a contradiction. This proves strong contextuality and completes the theorem.

With cycles as in [Definition 6.2](https://arxiv.org/pdf/1807.04203#page=19), allowing chords, there is even a cycle through all contexts. The complete bipartite graph on the two sets of 18 questions has all degrees even, so an Euler circuit lists the contexts once each with consecutive ones intersecting, including the last and first. For the stronger requirement of a chordless contextual cycle through every section, the separate nine-outcome example in [Joint](Joint.md) gives that property without a quantum realization assumption.
