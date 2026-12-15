# Concise tensors, rational graph capacities and feedback

A tensor can have an identity slice and a basis of rank-one matrices for all its remaining slices, with every product among those matrices zero. How difficult is it to decide whether the tensor reaches the smallest possible border rank? The first three results concern this restricted form. The fourth allows one exception.

## At the flattening bound

**Real versus complex border rank.** [The decision theorem](Hardness.md) gives $\exists\mathbb R$-completeness for binary concise tensors of format $q\times q\times q$ with the stated slice structure and at most sixteen ones per nonidentity slice. Real Euclidean border rank is either $q$ or $q+1$. A supplied Gaussian-rational solution certifies complex border rank $q$ in both cases. Every negative instance stays above $q^a$ at every positive grouped power $a$, even though its asymptotic rank over the rationals is $q$. The certificate establishes a degeneration. It gives no assertion of an exact length-$q$ decomposition.

**Every characteristic.** A separate binary reduction in the [same proof](Hardness.md) gives NP-hardness over the algebraic closure of any field for both border rank and border cactus rank. The gap is again $q$ versus $q+1$. The geometric starting point is the slice method of David Ganz in [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1). The [corner lemmas](Corner.md) prove the circuit degeneration, the ideal argument for powers and the two binary constructions used here.

**Arbitrary equations with their multiplicities.** For an acyclic arithmetic network on $r$ vertices with affine-linear edge weights, the [affine section theorem](Concise.md) realizes the output ideal in dimension $50r+1$ in each mode. The full inverse-image ideal persists at every grouped power, including for border cactus rank. The same equations cut out a section of the principal component of commuting tuples and, in characteristic zero, of the variety of reductions.

**Degree in a single entry.** Allow one rank-two slice among the nonidentity slices. Along an explicit infinite sequence of dimensions, the [one-entry theorem](OneEntry.md) gives binary concise tensors for which every separating equation needs degree $2^{\Omega(\sqrt q)}$ in one prescribed coordinate. The proof identifies the full ideal on that line and also applies to equations for commuting tuples.

## A single smooth orbit

The [orbit theorem](SingleOrbit.md) places an arbitrary affine scheme of finite type over the complex numbers in a linear section of one special-linear orbit of irreducible cubics. The parameter family meets at most two orbits and avoids the boundary of the accepted orbit. The same construction handles alternating three-forms and two-step Lie algebras with center of dimension two. The proof gives a product description of the transporter scheme. For the underlying three-tensors the ideal survives grouped powers and tensoring by any fixed nonzero auxiliary tensor, even with independent changes of basis.

## Graphs and channels

**Rational Shannon capacities.** The [partition construction](Rational.md) realizes every nonintegral rational $r$ of reduced denominator $k$ with $r\ge5k+1$ on $O(k^2+r)$ vertices. For most residues $4k$ suffices. A related pair differs by a single edge that strictly lowers capacity while preserving independence number. The graph of prescribed capacity is explicit. The choice of the critical edge in the related pair is existential.

**Private feedback and deletion.** The [coding theorem](Feedback.md) bounds the optimal list success exponent by finite-block formulas for bounded emissions driven by a strictly positive autonomous finite-state Markov chain. The receiver sees only the concatenated word. For independent binary deletions, telling just the sender which symbols survived strictly improves the success exponent at every rate above no-feedback capacity. The proof also gives the exact infimum randomness coefficient for a dictionary under optimal disclosure and subsequent binary questions. Feedback strictly increases this coefficient for every positive polynomial reliability exponent.

## Online consequences

The [dictionary argument](Transfers.md) derives common failure inputs from the game of [Yingchareonthawornchai and Zuzic](https://arxiv.org/abs/2612.15100v1) and uses [Kuszmaul's construction](https://arxiv.org/pdf/2209.06038#page=8) for the converse under disclosure. It also gives deterministic dynamic lower bounds in linear storage for the tensor thresholds, orbit tests and fixed rational graph thresholds above. The bounds charge cell probes during online operations and allow free preprocessing of a fixed initial object.
