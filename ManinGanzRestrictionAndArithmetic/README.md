# Manin–Ganz · How much information does a reduction preserve?

These five papers study equations, extension of continuous maps, finite local rules and orbits of matrices. A single distinction connects the proofs. Knowing that a translation preserves existence may leave the number of solutions, the simplest possible solution and the ability to choose one completely undetermined. The useful question is what happens **over each input**.

## Three places to start

**1. A smooth family with prescribed integral image.** Take any integer polynomial $P(x)$. Add variables $s_1,\dots,s_8,z,v,w$ and put
$$
Q=\sum_{i=1}^8s_i(s_i-1)+8P(x)^2(2z-1)^2,\qquad H=Q(Q+1).
$$
Use the one equation
$$
H^2v+H-w^2=0.
$$
The projection to $x$ is smooth of relative dimension ten. Its integral image is exactly $P(x)=0$. Over every proper overring of $\mathbb Z$ in $\mathbb Q$ it is surjective on points. Over any finite commutative ring $A$ each fibre on points has precisely $|A|^{10}$ elements. Thus even the entire collection of these counts can agree with affine space while the integral decision problem has any prescribed computably enumerable degree. See [Theorem C and §6](Reductive.md). This construction can be read independently of the group theory.

**2. A cutoff computed from cohomology.** Let $Y$ be simply connected and finite. Take the first degree $D$ of a relation among minimal rational cohomology generators, beyond graded commutativity. If there is none, set $D=\infty$. Below $D$ there is a uniform extension algorithm for finite markings on infinite cyclic covers of finite complexes. At finite $D$ a single universal cover already gives $\Sigma^1_1$-complete extension, although all compact pieces admit extensions. See [Theorems 1–3](Cutoff.md). For $\mathbb CP^m$ this gives $D=2m+2$, including examples in which the controlling relation is far above quadratic.

**3. A deck group can change the answer.** Take the fixed target $S^2\cup_2 D^3$. It is rationally acyclic. With one translation, extension is decidable in all dimensions. With two translations, extension is decidable through dimension three and $\Pi^0_1$-complete in dimension four. For any finitely presented group the corresponding extension problem recovers the seeded domino problem on that group. See [Theorems 1–3](Torsion.md).

## Reading guide

| Paper | What can be transferred |
| --- | --- |
| [Realizing closed relations by a single periodic system](Universality.md) | A fixed list of integer quadratics realizes closed relations on raw streams, including their coordinate projections. Existence, surjectivity and Borel choice have respective complexities $\Sigma^1_1,\Pi^1_2,\Sigma^1_2$. |
| [The extension cutoff on infinite cyclic covers](Cutoff.md) | A rational obstruction gives an arithmetic interpretation. A continuous choice of witnesses and a continuous way of reading them back suffice to transfer the section questions even when the homotopy classes over each witness are numerous. |
| [Torsion, covers and the seeded domino problem](Torsion.md) | A nonzero Whitehead pairing supplies Boolean circuits, including in finite characteristic. Finite homotopy groups give a reverse interpretation by finite local constraints. |
| [A root-system dichotomy for arithmetic in group cores](Reductive.md) | Equations using $ab^{-1}a$ with pins realize all affine schemes of finite type over $\mathbb Z$ as soon as one simple root component has rank at least two. Products of rank-one factors remain decidable over $\mathbb Z$. |
| [Arithmetic in affine matrix orbits](Orbits.md) | The Jordan form separates first-order theories. Two synchronized copies of a rational shear implement integer multiplication with unique auxiliary values. One copy has decidable existential theory. |

Two self-maps of one complex suffice to interpret full second-order arithmetic in a first-order theory of relative classes. The maps are idempotent on classes. The graph construction appears in [§6 for the two-sphere](Universality.md), [§10 for every finite rational cutoff](Cutoff.md), and [§6 for a rationally acyclic Moore target](Torsion.md).

## Using the results

* To transfer **existence**, check that every valid input admits witnesses and that every witness decodes correctly. A single maximal ideal for all sites suffices for the Boolean construction.
* To transfer **choice**, check that witnesses can be chosen and read back over the same visible input, with the required regularity. Merely knowing that two spaces are homeomorphic does not specify the behavior of a projection.
* To transfer **counts over arbitrary rings**, check the scheme isomorphism including every auxiliary coordinate. Even equal finite-ring counts on all fibres need not recover the integral image.

These are written research proofs. Only the general high-rank decision procedure in the semisimple orbit paper assumes the announced effective Subspace Theorem, with the exact hypothesis stated there. Its unconditional finite-list reduction isolates what that hypothesis supplies. The homotopy, group-core and smooth hypersurface results do not use that announcement. A separate Lean proof verifies the integral obstruction for $H=Q(Q+1)$ in the first example.
