# A finite extremal pattern for weighted walks

In the binary pair setting of [Walks.md](Walks.md), the threshold is the reciprocal square of the supremum of the spectral radii of weighted paths traced by directed walks. Here we reduce that supremum to finitely described patterns and exhibit matching entropy witnesses.

Use the same directed graph of literals. An arc $i\to j$ has positive weight $b$ and encodes the test on $\bar i,j$ with price $b^{-2}$. Let $N$ be the number of literal vertices.

**Theorem.** One of the following patterns realizes the supremum, taking a limit of longer finite portions where applicable.

* A finite simple path.
* A periodically repeated simple directed cycle.
* A simple path with a simple directed cycle repeated indefinitely at one or both ends.

The joining path may have length zero. The cycles and path need not be disjoint. Some optimal law in [the entropy formula](EntropyRounding.md) is supported on the tests used by that pattern. In particular at most $3N$ distinct directed arcs are needed to describe a witness, independently of how many times they are traversed.

## A direction test on tight arcs

Choose any maximizing center probabilities $x_i$, with $x_{\bar i}=1-x_i$. At $t=\Gamma>0$ the arc inequalities are

$$
(1-x_i)x_j\ge t b^2.
$$

Call equality arcs tight, and on them set $\lambda_{ij}=x_j/(1-x_i)>0$. For this part reason on the directed graph of tight arcs alone.

A vector $h$ would give strict first-order improvement on every tight arc if

$$
h_j>\lambda_{ij}h_i
$$

and it points into the box at coordinates zero and one. We may ask for $h_i>0$ at zero and $h_i<0$ at one. If such a vector exists, so does its reflection $h'_i=-h_{\bar i}$ because the reflected tight arc has reciprocal multiplier. Averaging gives a vector satisfying the complement equations infinitesimally. A sufficiently small positive step would then raise the minimum test cost, contradicting optimality.

For a cycle let its multiplier be the product of the $\lambda$ values around it. The failure of the strict direction implies one of the following alternatives.

1. A simple cycle has multiplier one.
2. A directed path leads from a vertex of mass zero or a simple cycle of multiplier less than one to a vertex of mass one or a simple cycle of multiplier greater than one.

To prove this, suppose neither alternative holds. Mark all vertices reachable from a vertex of mass zero or a simple cycle of multiplier less than one, including those starting vertices. No marked vertex has mass one, every cycle in the marked set has multiplier below one, and no arc leads out of that set. Here the cycle assertion follows by decomposing a closed walk into simple cycles. Increase all marked internal multipliers by the same factor slightly greater than one so every simple cycle still has product below one. Set $h_i$ at each marked vertex to the largest product along any marked walk ending there, allowing an empty walk with product one. This is finite since cycles can be removed to increase the product. Appending edges gives the strict inequalities for the original multipliers.

On unmarked vertices reverse the internal arcs and reciprocate their multipliers. Each cycle again has product below one. The same construction gives positive values, whose negatives satisfy the desired original inequalities. All arcs between the two parts now go from negative to positive, and the signs at zero and one are correct. This contradicts failure of the strict direction and proves the alternatives.

## Realizing the extremal pattern

In the first alternative traverse the unit-multiplier cycle periodically. In the second choose a shortest connecting path, hence simple, and use the indicated repeated cycles at the ends that have them. Write the resulting ordered vertices as $i_j$. Give one position any positive amplitude and propagate in both available directions by

$$
z_{j+1}^2=z_j^2\frac{1-x_{i_j}}{x_{i_{j+1}}}.
$$

All ratios are positive and finite on tight arcs. A cycle of multiplier one gives periodic amplitudes. A repeated cycle at the left end gives exponential decay toward the left because its multiplier is less than one, and at the right end there is exponential decay toward the right. A finite left endpoint has mass zero and a finite right endpoint has mass one.

On each arc the amplitude choice gives equality in

$$
2\sqrt\Gamma\, b_j z_j z_{j+1}
\le (1-x_{i_j})z_j^2+x_{i_{j+1}}z_{j+1}^2.
$$

Summing on a finite portion from $l$ through $r$ gives the Rayleigh quotient for its weighted adjacency matrix, multiplied by $\sqrt\Gamma$, equal to

$$
1-\frac{x_{i_l}z_l^2+(1-x_{i_r})z_r^2}
{\sum_{j=l}^r z_j^2}.
$$

The correction is zero at genuine finite ends. On decaying tails the numerator contributions vanish, and on a periodic walk the numerator stays bounded while the denominator grows. Thus the supremum is attained in the stated limiting sense by [the walk bound](Walks.md).

## Matching the entropy witness

Assign to each traversal of an arc the mass

$$
z_j^2(1-x_{i_j})=z_{j+1}^2x_{i_{j+1}}.
$$

For the periodic case take one cyclic period. Otherwise use the whole pattern, where the total is finite by the tail estimates. Normalize and combine masses belonging to the same test, including opposite presentations of a test.

At each vertex occurrence the incoming test asks for its literal and the outgoing test asks for the opposite. Their masses are $z_j^2x_{i_j}$ and $z_j^2(1-x_{i_j})$ respectively. At a missing end the omitted mass is zero. Consequently at each observed site the induced conditional law of the requested bit agrees with its center probabilities. Every test receiving mass is tight. These are exactly the two equalities in the entropy bound of [EntropyRounding.md](EntropyRounding.md), so the constructed distribution attains its minimum. This gives the same numerical threshold from a directed walk and from a law on finitely many original tests.
