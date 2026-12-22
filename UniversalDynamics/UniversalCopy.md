# One unit-rate network with undecidable stability across its conservation classes

There is a single conservative bimolecular mass-action network, all rates one, with a fixed algebraic target $E$ in the unit probability simplex. The input is a rational vector of conserved totals in the relative interior of their simplex. Attraction, minimal attraction and Lyapunov stability of the corresponding section of $E$ within its stoichiometric compatibility class are simultaneously $\Sigma^0_1$-hard.

The inputs can be required to approach the uniform totals at any prescribed effective positive rate. Moreover the same reduction tests this ambient property of the **unchanged** target $E$ at the marked section. Does some relative neighborhood of that section in the entire simplex converge uniformly in distance to $E$? Negative instances fail even the condition that points sufficiently close to the section stay close to $E$ for all forward times.

## Construction

Take the fixed row and column alphabets of [F2](../FixedReplicator/README.md). Individuals carry three letters $(l,i,j)$, a permanent tag and two changeable actions. Use one tag for each triple $(k,i,j)$ where $k$ is row or column, two additional baseline tags (one per coordinate) and one idle tag. Each donor of a baseline tag causes a recipient to copy the indicated action. A donor of tag $(k,i,j)$ does so only if its own actions are $(i,j)$. An idle donor does nothing. Include every indicated reaction with distinct before and after states once, leaving the donor unchanged, at unit rate.

For each recipient tag any single action change can be mediated by a baseline donor. Thus the reaction span contains all within-tag differences by connectedness and equals their span since tags never change. Compatibility classes are precisely the sections with given tag marginal $\lambda$. Write

$$
E=\{\lambda\otimes x\otimes y:x_*y_*=0\}
$$

with all three marginals varying. This is cut out on the simplex by the two-by-two minors of the flattenings and the vanishing of the mass of the starred pair. Write $E_\lambda$ for its section.

For a product distribution the effective payoff tables are

$$
A_{ij}=\lambda_{\mathrm{row}}+\lambda_{(\mathrm{row},i,j)},\qquad
B_{ij}=\lambda_{\mathrm{col}}+\lambda_{(\mathrm{col},i,j)}
$$

where the single subscripts indicate baselines. Starting with uniform tag weights, add a positive rational multiple of the two F2 payoff tables to their corresponding triple weights, compensating the total by the idle weight. Take the multiplier sufficiently small to retain positivity and any specified positive proximity to uniform. Constant baselines cancel and the multiplier effects a common time change.

## Why the entire class works

For a general distribution define $v_k$ to be the vector of masses of enabled donors by the offered letter in coordinate $k$ and $s_k$ its sum. Its sum is at least the baseline tag mass. Along any trajectory the distribution evolves by the identity on tags and separate time-dependent linear Markov evolutions on the action coordinates with generators $v_k\mathbf 1^T-s_k I$. Indeed differentiating this tensor product with coefficients evaluated on the trajectory gives exactly the copying equation. Each pair of columns of the corresponding transition matrix has difference multiplied by $\exp(-\int s_k)$. Expanding the initial distribution into atoms therefore bounds the distance in summed absolute values from the product of the current marginals by $2\sum_k\exp(-\int s_k)$, by replacing the two action factors successively. For a complete trajectory in a class with positive baseline weights, sending the initial time to minus infinity proves independence at every time. On products the marginal equations $\dot x=v_{\mathrm{row}}-s_{\mathrm{row}}x$ and its column counterpart are exactly the claimed replicator system. Products remain products by the same tensor evolution.

For a halting input the absence of a tropical path in F2 and [Yuan and Sun, Lemma 10.2](https://hexagonmath.org/pdf/2612.05984v1) give a compact neighborhood $W$ of the programmed totals in the tag simplex with positive baseline masses and common $r,\gamma,\theta>0$ such that on products throughout $W$

$$
Z(0)\le r\quad\Longrightarrow\quad Z(t)\le Z(0)^\theta e^{-\gamma t},\qquad Z=x_*y_* .
$$

Use the compact phase space with totals in $W$. A full past staying in $Z\le r$ consists of products by the preceding argument, and hence ends at $Z=0$ by letting the length of the past tend to infinity. The compact full-past criterion proved in [Algebra, Theorem D](Algebra.md) gives uniform attraction of the part of $E$ over $W$. Its attracting neighborhood contains an ambient neighborhood of the central section because the programmed totals are interior to $W$. Taking the singleton class instead proves attraction there, hence stability. Any proper attracting invariant subset of the section would restrict on products to a proper attracting invariant subset of the game content, contradicting minimality.

For a nonhalting input the exterior backward witness from F2 lifts to a product trajectory in the exact class. It approaches the section backwards but reaches a fixed point outside the closed set $E$. This disproves both stability conditions and both uniform attraction conditions. It also excludes minimal attraction. The arbitrarily small choice of multiplier above is made before knowing which case holds.

