# An exact classification of filtered degree spectra

Let $C$ be a finite zero-one matrix with disjoint marked identity blocks of size four. Let $Y_t$ be its expected-cost sublevel on independent row and column laws. On each marked block let $D_j$ be its disjoint-support sphere. Write $E_t(C)\subseteq\mathbb Z^m$ for the degree vectors on $D_1,\ldots,D_m$ of retractions onto $D_0$, with the orientations in [Spectra.md](Spectra.md).

**Theorem.** As $C$ varies, the functions $t\mapsto E_t(C)$ on $t\ge0$ are exactly the decreasing step functions of the following form.

* The values are computably enumerable subsets of $\mathbb Z^m$.
* There are finitely many breakpoints, all rational. The new value applies at each breakpoint.
* The value is empty for $t\ge1/4$.

In particular one can prescribe any finite chain of such sets and any strictly increasing rational transition times inside $(0,1/4)$. The entries of the matrix still use only zero and one.

## Necessity

Restriction to smaller sublevels preserves every recorded degree. The block contraction in [Marked.md](Marked.md) gives emptiness starting at $1/4$. By [Games.md](Games.md) and the comparison on marks in [Spectra.md](Spectra.md), the vectors are exactly the degree-one slice for maps on the row complex. The latter consists of all row faces $A$ with game value

$$
b(A)=\max_{p\in\Delta(A)}\min_j(p^\top C)_j\le t.
$$

There are only finitely many such values and they are rational by linear programming over a rational polytope. The degree sets are computably enumerable by simplicial approximation as explained in [Spectra.md](Spectra.md). This proves necessity.

## Delaying a single attachment to an exact rational time

We give the combinatorial construction first. Take integers $N,r$ with $0<r/N<1/4$ and set $h=N-r$. Let $A$ be a fresh set of $N$ vertices. Start with a finite core complex $K$ containing a copy $B$ of the barycentric subdivision of $\partial\Delta(A)$. Its vertices are the nonempty proper subsets $F\subset A$ and its simplices are chains of these subsets. These vertices are distinct from the fresh vertices in $A$. Require $B$ to be the full subcomplex on those chain vertices, and suppose every nonface of the core contains a nonface of size at most four.

Adjoin to the core all faces

$$
T\cup\mathcal C,\qquad
T\subseteq A,\quad |T|\le h,\quad
\mathcal C\text{ a chain in }B,\quad
T\subseteq F\ \text{for all } F\in\mathcal C.
$$

Allow the chain to be empty. Call the resulting complex $L$. Use vertices of $L$ as rows and all nonempty faces of $L$ as columns, with cost one for nonincidence. A nonface pair costs at least $1/2$ against every column under uniform mass on the pair. The analogous bound holds for any nonface of size at most four with $1/4$ in place of $1/2$. Thus below $1/4$ the core row complex stays unchanged, and a mixed face involving a fresh vertex must consist of a subset $T\subseteq A$ and a chain $\mathcal C$ as above with all labels containing $T$.

For such a face with $s=|T|>0$ the exact game value is

$$
\max(0,1-h/s).
$$

The uniform law on $T$ gives the lower bound since no column contains more than $h$ fresh vertices. For the upper bound choose a uniform subset of $T$ of size $\min(s,h)$ and use the column consisting of this subset together with $\mathcal C$. Every chain vertex costs zero and every row in $T$ has the displayed expected cost, proving the result by averaging. In particular the full simplex on $A$ enters at $r/N$.

**Before the full simplex enters**, the row complex strongly deformation retracts to the core. To see this, process the nonempty fresh sets $T$ currently present in descending cardinality. Each is proper and hence also has a label vertex $[T]$ in $B$. Among simplices with fresh part exactly $T$, pair every $T\cup\mathcal C$ lacking $[T]$ with the simplex obtained by adding $[T]$. This is allowed since $T$ is contained in every chain label, and the game value is unchanged. Remove these pairs in descending chain length. Every coface with larger fresh part has already been removed, as has every proper chain enlargement except the paired coface. Thus these are elementary collapses. They leave the core fixed.

**At and after the prescribed time**, the row complex consists of the part with proper fresh sets plus the full simplex on $A$. No chain label contains all of $A$. The proper part still collapses onto the core. Inside that part the attaching boundary $\partial\Delta(A)$ is homotopic to its canonical subdivision identification with $B$. Indeed for each nonempty proper $T$ the subcomplex of fresh subsets of $T$ and compatible chains of nonempty subsets of $T$ is a cone with apex $[T]$. These cones are nested under face inclusion and contain both images of the corresponding face. Extend the homotopy face by face inside the cones, using contractibility to fill the boundary of each prism.

It follows that a given map of the core to a sphere extends across this construction with no condition before $r/N$, and extends at and after $r/N$ exactly when its restriction to $B$ is nullhomotopic. Necessity follows from the boundary homotopy and filling simplex. For sufficiency first extend by the collapse retraction of the proper part, and then fill the final simplex using the nullhomotopy. Several constructions with disjoint fresh sets and disjoint designated copies $B$ act independently. No face can mix fresh sets below $1/4$, by the nonface pair bound.

## Choosing the dimension for each switch

For a desired rational time $\tau$ let $d$ be its positive denominator. By [Dirichlet's theorem on primes in progressions](https://upcommons.upc.edu/server/api/core/bitstreams/da7da946-e70c-45a3-8eb4-97b0fa867b31/content#page=21) choose an odd prime $p\equiv-1\pmod d$. Set $N=2p+2$ and $r=N\tau$. Then $r$ is integral. By [Serre's first odd-primary torsion theorem](https://abelprize.no/sites/default/files/2021-09/The%20Abel%20Prize%202003-2007%20The%20first%20years%202003_jean_pierre_serre.pdf#page=23), $\pi_{2p}(S^3)$ contains an element of order $p$. The Hopf fibration induces an isomorphism to $\pi_{2p}(S^2)$ since the fiber is a circle. Thus there is a non-null map

$$
\gamma:S^{N-2}\to S^2.
$$

Introduce in the core an auxiliary two-sphere whose degree $b$ is constrained to be zero or one. Make the inclusion of the designated boundary $B$ homotopic to $\gamma$ followed by inclusion of this auxiliary sphere. Then a map of the core to $S^2$ is null on $B$ exactly when $b=0$. A degree-zero self-map of the two-sphere is null and a degree-one self-map is homotopic to the identity. In particular no knowledge of the action of other degrees on this torsion group is needed.

Here are details of the finite realization. Use the specified abstract $B$ as one end of a collar $|B|\times[0,1]$. On the other end take a subdivision fine enough for a simplicial approximation of $\gamma$ into the auxiliary sphere. The collar can be triangulated with the specified ends by triangulating the side prisms recursively and coning each remaining prism boundary to an interior point. Attach the subdivided end to the auxiliary sphere by adjoining the joins of domain simplices with their image simplices, as in [Spectra.md](Spectra.md). This retracts up to homotopy onto the auxiliary sphere and realizes the desired inclusion. In particular it puts no constraint on core maps before the switch. Use disjoint collars.

Finally subdivide the core relative to the disjoint marked tetrahedral boundaries and the designated copies of $B$, using the facewise rule in [Marked.md](Marked.md). Each $B$ is a chain complex in the sense that its simplices are chains of subsets, so any collection of pairwise compatible vertices there spans a simplex. The retained tetrahedral boundaries have only the four-vertex obstruction. Incompatible vertices from distinct retained pieces form nonface pairs. All other vertices represent faces outside those pieces and pairwise compatibility forces the required chain of faces containing the retained vertices. This verifies both core hypotheses and keeps the designated triangulations intact.

## Realizing the prescribed chain

Let the successive values on $[0,1/4)$ be $S_0\supseteq S_1\supseteq\cdots\supseteq S_l$, with transition times $\tau_i$ for $i\ge1$. Use a common integer tuple $x$ and an integer polynomial description

$$
x\in S_i\quad\Longleftrightarrow\quad \exists u_i\ P_i(x,u_i)=0
$$

for each value, by the integer Diophantine representation theorem used in [Spectra.md](Spectra.md). Use independent witnesses for each equation. Impose in the core

$$
P_0(x,u_0)=0,\qquad b_i^2=b_i,\qquad (1-b_i)P_i(x,u_i)=0\quad(1\le i\le l).
$$

Realize these equations by the two-sphere and four-cell construction of [Spectra.md](Spectra.md), using the target mark of degree one, marked spheres for $x$, and separate auxiliary spheres for the $b_i$. Apply the collar and delayed-attachment construction to each $b_i$ at its time $\tau_i$. Marked columns are the tetrahedral facets with their omitted vertices as labels, giving exactly the required identity blocks.

At level $t<1/4$, every activated switch forces $b_i=0$, while an inactive switch can use $b_i=1$. The possible $x$ therefore form the intersection of $S_0$ and the activated $S_i$. By nesting this is precisely the required value at $t$. The comparison on marked spheres transfers the result from the row complex to the expected-cost sublevel itself. This proves sufficiency.

The argument specifies an existence result from presentations of the constituent sets. It does not give a bound on the size of a smallest realizing matrix.
