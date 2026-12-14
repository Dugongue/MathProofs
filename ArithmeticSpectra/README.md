# Arithmetic spectra, tensor witnesses and integral solvability

**A family can have the same solutions over every finite ring up to natural bijections, the same arithmetic zeta function and the same periodic packet counts, while the existence of an integer solution encodes the halting problem.** Even the smooth affine case with geometrically integral rational fibres allows this. Which local witnesses come from a common rational point is essential information.

These are informal proofs and reproducible tests. The motivating [question by Steven Strogatz](https://x.com/stevenstrogatz/status/2132131767465230677) brings together spectral, dynamical, geometric and information-theoretic views of arithmetic. The question prompted the comparison. The mathematical sources are [Deninger's Primes, Knots and Periodic Orbits](https://arxiv.org/abs/2301.11643) and [Eto's introduction to arithmetic tensor geometry](https://hexagonmath.org/pdf/2612.01637v1), together with the primary results cited in the notes. The constructions below are our responsibility.

## One example to keep in mind

Take a polynomial $F(t,z)$ whose integer zeros in $z$ encode a computation on input $t$. Set $c=6F(t,z)$, $d=2y+c$. Ask that $x,y,x+d$ be units and that

$$
 A(x-c)+Bd=1.
$$

Over the integers the three units are signs, so $|6F|\le4$ and $F=0$. Every zero lifts. Over a local ring the last equation lets us change coordinates whenever a forbidden value of $x$ merges with another. The [three explicit charts](Periodic/Periodic.md) show that, even keeping $z$ visible, the resulting point functor is indistinguishable from the one for $F$ identically zero on finite rings. The construction applies to the integer bilinear systems of [Manin's bilinear conjecture and the decidability of map extension](https://hexagonmath.org/pdf/2612.00484v2) and also works directly from universal Diophantine equations.

## Results and logical dependencies

| Question | Result | Proof |
|---|---|---|
| Which arithmetic observations stay fixed? | All finite-ring points with their maps, local counts, closed-point multiplicities, Deninger packet lengths with multiplicities and the zeta function. The integral decision problem can be computably enumerable complete. | [Periodic](Periodic/Periodic.md) |
| What restores the missing information? | Compatibility in the fraction fields recovers integral points. Minimum witness heights have no computable general bound. Repeated unit conditions extend the construction to characteristic-zero domains of bounded unit rank. | [Descent and number rings](Descent.md) |
| What do counts see that rank misses? | For a hyperelliptic family, counts through extension degree $g$ recover the genus-$g$ spectrum. For infinitely many genera, degree $g-1$ can fail even with all statistics invariant under rotation. Constant-rank examples realize the Katz–Sarnak symplectic limit. | [Spectral](Spectral/Spectral.md) |
| Can specifically arithmetic linking signs be read? | A normalized count modulo $2g+1$ recovers quadratic residue signs. One pencil realizes the extension property of the countable random graph or tournament. | [Linking](Linking.md) |
| How much does it cost to prepare multiplication over a number field? | For a single product of pairwise shared indices the rate in the embedding metric is half the triangle perimeter times the binary logarithm of the degree, under the stated precision conditions. An integral basis change can make the cost in the raw coefficient metric arbitrarily small. | [Tensor](Tensor/Tensor.md) |
| Can these phenomena coexist? | Prescribe hyperelliptic spectra at finitely many places, keep the least solution-field degree and local data fixed, and retain an undecidable integral decision problem in the same family. | [Joint construction](Joint.md) |

The [product theorem for tensor restriction](Periodic/Periodic.md) used here is the prior construction in `GeometricConstraintSolvers/Arithmetic.md`, §§1–4. Its precise input is given in Periodic §4. It keeps the scheme of compatible linear maps up to affine, unit and general linear factors. The catalyst interpretation additionally uses the distinct extraction theorem in `TensorPrices/Catalysts.md`, with hypotheses restated in Tensor. All geometry before these transfers can be read independently of those research proofs. Ordinary tensor rank, the space of transformations with one invertible mode, and the cost of preparing a catalyst measure different things.

## What the analogies establish

* **Weil and Grothendieck.** A finite-field trace is recovered after removing known factors from a witness count. The point functor on all rings determines an affine scheme. Restricting that functor to finite rings loses information here, even for varieties admitting a common partition into isomorphic pieces.
* **Montgomery, Dyson, Berry and Keating.** In this example a global rotation preserves the spacing statistics but can change the arithmetic trace. The random matrix statement is about a fixed-genus symplectic ensemble over finite fields. No claim about the GUE statistics of number-field zeros or a quantum Hamiltonian follows.
* **Deninger.** Closed points count packets of periodic orbits, with period given by the logarithm of the norm. This leaves the flow, its individual orbits and their mutual arrangement undetermined. The sign calculation uses quadratic reciprocity. It is separate from the count of packets.
* **Connes and Scholze.** The distinction between separate local data and their comparison maps gives a reason to study richer structures on arithmetic spaces. No trace formula for a noncommutative space or theorem on absolute shtukas is derived here.
* **Arithmetic tensor geometry.** Eto emphasizes controlling a common quantity by independent geometric and arithmetic arguments. Here a trace average in embedding coordinates preserves a diagonal tensor while restoring rationality. Clearing denominators lets the archimedean and divisibility estimates act on the same minor. The integral section problem shows why even exact local spectra need not bound the size of a global witness.

## Assumptions and verification

No Riemann hypothesis is used for the separation, spectral reconstruction or single-product cost. The extension of the cost theorem to subexponentially many summands assumes [Arithmetic tensor geometry, Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). Descent §4 states separately what the announced Dedekind zero theorem would add. We have not independently certified either external formal development. The number-ring application invokes [Koymans–Pagano](https://arxiv.org/abs/2412.01768) and [Evertse–Schlickewei–Schmidt](https://arxiv.org/abs/math/0409604). The basic integral example needs neither.

Internal reviews used four research tracks within one model family. Independent mathematical verification and priority review remain open. In particular, the classical arithmetic theorems, equidistribution result, twist identities and universal graph construction are inputs or precedents.

Run with Python 3.10 or later and assertions enabled from this directory.

~~~sh
python -B Periodic/Check.py
python -B Spectral/Check.py
python -B Tensor/Check.py
python -B CheckJoint.py
~~~

[Recorded test output](Results.txt) covers finite charts, zeta expansions, curve counts, trace denominators, a wire construction and linking signs. The computations do not verify undecidability or limiting statements.
