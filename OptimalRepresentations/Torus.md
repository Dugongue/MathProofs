# A known distance, a known shortest path and a hard count

There are polynomial-time constructions from a Boolean formula $f$ to flat tori with labelled endpoints such that the squared distance is a known integer $4m$, a minimizing path is supplied, and the exact number of constant-speed shortest geodesics between the endpoints is

$$
2^{4m}(1+\#\mathrm{SAT}(f)).
$$

The torus is a quotient of the standard side-two flat torus by a free elementary abelian group of translations. Its shortest lattice vectors are exactly the signed coordinate vectors doubled. The dimension and the logarithm of the group order are at most linear in the size of the formula including the input list.

## Local tables

Introduce a selector to accept the all-zero input with selector zero or any satisfying input with selector one. Use Boolean gates of fan-in at most two, with one local truth table per gate, one free bit table per input and a unary requirement of output one. In each table identify repeated wire names. The rows of a gate table are the assignments to its incident wires satisfying the gate. There are at most four rows per table. Rows agreeing on shared wires give exactly one complete table choice per accepted assignment. There is a known choice.

To bound occurrences one may split every wire with many uses into copies connected by a chain of equality tables. Concretely assign a different copy to every original table occurrence and connect consecutive copies by equality. Each wire now occurs in at most three tables. This operation preserves choices bijectively. We use these tables also in the [coding construction](Codes.md).

## A binary system

Give every row a binary coordinate. Impose odd sum on each table, and for consecutive occurrences of each wire equate the sums of the row coordinates where the wire is one. Write this as $Hz=b$. If there are $m$ tables, every solution has weight at least $m$. At equality there is exactly one row per table and the remaining equations enforce agreement. Thus the weight-$m$ solutions are in bijection with the accepted assignments. The supplied assignment gives one such solution $z_0$.

Repeat each coordinate four times, enforcing equality within each group by a chain and testing the original system on the first copies. Denote the enlarged system by $H'x=b'$, its kernel by $C$ and the repeated solution by $x_0$. Each check involves at most eight coordinates, and each coordinate is used in at most eight checks, since a table row concerns at most three wires with at most two comparisons each. Every nonzero word of $C$ has weight at least eight, by the even table checks and repetition.

## Geodesics

In dimension $n$ equal to the enlarged coordinate count put

$$
\Lambda=\{v\in\mathbb Z^n:v\bmod 2\in C\}.
$$

The standard torus $\mathbb R^n/2\mathbb Z^n$ maps onto $\mathbb R^n/\Lambda$ by quotienting by $C$. Translations act freely. A nonzero lattice vector is either even or has squared norm at least eight. The shortest vectors are therefore precisely $\pm2e_i$. A lattice basis can also be given directly, by using binary systematic generator rows of $C$ lifted to integers along with twice the unit vectors on the nonpivot coordinates. These generate the full even sublattice by doubling the systematic rows and clearing their nonpivot entries.

Between zero and the class of $x_0$, lift a path starting at zero. Its endpoint must lie in $x_0+\Lambda$ and its length is unchanged since the quotient is locally Euclidean. The shortest lifts are straight segments to the closest vectors of the coset, uniquely parametrized at constant speed on $[0,1]$. For a given parity vector the minimal squared norm equals its weight and every odd coordinate independently takes either sign. Distinct lifts from zero give distinct paths by uniqueness of lifting.

The distance squared is therefore $4m$ and the path count is $2^{4m}(1+\#\mathrm{SAT}(f))$ in these units. The coordinate sign changes descend to isometries fixing both endpoints. Each orbit consists of all lifts with one parity vector. Thus the number of shortest paths modulo this specified sign group is precisely $1+\#\mathrm{SAT}(f)$.

Counting paths or their sign orbits on these inputs is #P-complete under polynomial-time metric reductions. Guess the signed closest vector, or the nonnegative representative for orbits, and check its squared norm and syndrome against the supplied data. This is a total #P test agreeing on the constructed family. The existence of another orbit is NP-hard. Because dimension grows linearly, adding as many unconstrained input bits as the original formula size before the selector makes even a deterministic $2^{o(n)}$ factor estimate of either count sufficient for a polynomial-time satisfiability test. Divide by the known sign factor when counting individual paths and separate one from at least two to the number of added bits by their geometric mean.
