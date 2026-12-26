# Finite dependence and reflection across a lattice layer

For a finite-alphabet random field on $\mathbb Z^d$, assume finite dependence in the sense that restrictions to sets farther apart than some fixed $R$ are independent. Its support consists of configurations all of whose finite restrictions have positive probability. The nearest-neighbor Markov property means that the conditional law in any finite set given the exterior depends only on the sites in the exterior adjacent to that set.

Write a site as $(u,t)\in\mathbb Z^{d-1}\times\mathbb Z$. Let $\theta_j$ denote reflection across $t=j$, acting also on configurations and functions by pullback.

**Theorem.** Suppose the field is stationary, finitely dependent and nearest-neighbor Markov. Assume the following in the last coordinate direction.

1. For every finite rectangular box centered about the plane $t=0$, there exists a reflection-symmetric pattern on its exterior vertex boundary with positive probability.
2. Given any such positive-probability symmetric boundary, the conditional law inside the box is reflection invariant.

Then the entire layers $(X_{u,t})_{u\in\mathbb Z^{d-1}}$ are independent and identically distributed as $t$ varies. If the two hypotheses hold in every coordinate direction, the field is iid.

The first hypothesis holds whenever the support contains a configuration fixed by that reflection, in particular when the support is the whole space of proper $q$-colorings with $q\ge 2$, by using the checkerboard. More generally one may fold any legal configuration of a nearest-neighbor shift defined by site restrictions and allowed edge pairs symmetric in the last direction, provided the field has full support on that shift. The second hypothesis holds if the law is reflection invariant, or if the finite-volume conditional probabilities are given by a reflection-invariant specification. The latter includes translation-invariant nearest-neighbor Gibbs interactions with a symmetric pair potential in the last direction, even if the other directions use different or oriented potentials.

**Application.** No stationary finitely dependent nearest-neighbor Markov field with full support on the proper colorings can be invariant under reflection in even one coordinate direction. The same nonexistence holds for a full-support Gibbs law with a symmetric pair potential in one direction. Indeed independent identically distributed adjacent layers give agreement probability $\sum_i p_i^2>0$ at the ends of a vertical edge, with $p$ the one-site law. This answers the indicated symmetry cases of [Chandgotia and Thorat, Question 9.5](https://arxiv.org/pdf/2605.02226v2#page=63). The theorem does not settle arbitrary directed interactions or supports lacking symmetric boundaries.

## Proof

We use the site-reflection form of reflection positivity, as in [Biskup, Reflection positivity and phase transitions in lattice spin models](https://www.math.ucla.edu/~biskup/PDFs/papers/Prague-School.pdf). The first step transfers positivity from a single boundary condition in each box to the given infinite-volume field.

For real local functions $f,g$ supported on the half-space $t\le j$, put

$$
B_j(f,g)=\mathbb E[f\,\theta_j g].
$$

This form is symmetric and positive semidefinite. To see this, take a box centered about $t=j$ so large that the supports of both functions and their reflections lie inside it at distance greater than $R$ from its exterior vertex boundary. By stationarity the two hypotheses hold there. Condition on a symmetric boundary pattern of positive probability. Finite dependence leaves the joint distribution on the four supports unchanged.

Under this boundary condition, further condition on the sites of the box in the central plane $t=j$. The two open halves inside the box are conditionally independent. Indeed the conditional law in the lower half given its entire exterior depends only on the fixed outer boundary and the central sites, by the Markov property. The halves are reflections of one another in conditional law by the second hypothesis, since the central sites are fixed by reflection. Consequently the conditional expectation of $f\,\theta_j g$ is the product of the conditional expectations of $f$ and $g$. Averaging over the central sites proves the assertion about $B_j$.

Now let $f$ be any centered real local function supported in $t\le -1$. For all sufficiently large integers $j$ we have $B_j(f,f)=0$ by finite dependence. For $j\ge 0$ write $f^{+2}$ for the same function with its observation sites shifted two layers upwards. It is supported on $t\le 1\le j+1$. Reflection of these shifted sites across $j+1$ is reflection of the original sites across $j$. Hence

$$
B_j(f,f)=B_{j+1}(f,f^{+2}).
$$

If $B_{j+1}(f,f)=0$, the right-hand side vanishes by Cauchy–Schwarz for $B_{j+1}$. Descending to $j=0$ gives $B_0(f,f)=0$ and therefore $B_0(f,g)=0$ for every local $g$ supported on $t\le 0$.

Taking reflected test functions, this says that $f$ is uncorrelated with every local function supported on $t\ge 0$. Applying this to centered cylinder indicators proves independence of the two half-spaces, first on cylinders and then on their generated sigma fields. Translation gives independence at every cut, and repeated cuts give independence of any finite list of layers. With the corresponding assumption in all directions, successive coordinate cuts separate the sites of every finite set, proving the iid assertion.
