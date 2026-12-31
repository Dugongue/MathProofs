# One mode suffices for the long-cycle multiplicity test

## 1. Result

Consider a single dense three-tensor in three different spaces over a fixed finite field. Use the geometric hypotheses of [Compression, Sections 1–2](../TensorComparisonBeyondBoundedIncidence/Compression.md), for instance smooth stabilizer schemes and one-dimensional maximal torus weight spaces in each mode. Use the **corrected** Frobenius cycles on those lines. Write $N$ for the explicit input length.

**Theorem 1.** Fix a positive integer $c$ and put $b=\lceil c\log_2(2+N)\rceil$. Suppose that in **one** of the three spaces every length $k>b$ occurs at most $b$ times. Then the exact rational comparison count, with ordinary or special-linear changes of basis or simultaneous determinant prescriptions, is polynomial-time Turing reducible to GI. In particular there is no bound on the lengths in any mode. The other two modes can have completely arbitrary multiplicities. The short lengths in the indicated mode can also have arbitrary multiplicities.

It suffices to have the same property on one side of a proposed support identification, since the cycles will have to match. There is no bound on coefficient incidence or on the primary factors of the coefficient Smith form. These domains include the split GI encodings of [Descent, Section 9](../TensorStabilizersByFlagsAndWeights/Descent.md) on increasing the threshold to at least one. Hence on the domains including these encodings, ordinary and special-linear decisions are each GI-equivalent by polynomial-time Turing reductions. Either two-sided unambiguous placement is equivalent to $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$ and to total $\mathsf{FUP}$ counting on the explicit test domain with zero on failure.

The issue is that the lines of the indicated mode are **not ordered**. Even a single orbit of their orderings may be superpolynomial. We first give a replacement for ordered coordinates in a local lattice construction.

## 2. An unordered set of distinguished columns

Let $A$ be an explicit rational matrix of full column rank, with rows $a_i$. A permutation group $G$ acts by matrix symmetries on the rows and columns, represented by graph vertices. All required support comparisons have been put on a common copy using one identification. An offset $d_i$ modulo $h$, a polynomially bounded power of a prime $s$, is read at each row by the translation of a directed cycle. The required condition is

$$
         d\in(\operatorname{im}_{\mathbb Q} A\cap\mathbb Z^{\text{rows}})\bmod h .
                                                                  \tag{1}
$$

Choose an invariant column subset $J$ such that every row is supported on $J$ and at most two further columns. Suppose the group induced on $J$ has order prime to $s$.

We use the following extra condition on summation. One can impose the sum of variables on a copy of $J$, equivariantly for the indicated action, by a polynomial-size diagram of cyclic addition tables and directed cycles of length $h$. Only the positions of the variables are permuted, with translations on their individual cycles. The diagram must extend all permitted permutations and offsets satisfying the sum, and require the sum of every extension. We give concrete constructions below. The same diagram, with scalar multiplication tables at the leaves, works for weighted sums when the coefficients are transported along with the equation.

**Lemma 2.** Under these hypotheses (1) can be imposed on the row offsets by a polynomial-size graph over the original comparison. All group actions, diagrams and arithmetic in this assertion are assumed explicit with polynomial bit cost. In particular the lemma holds for $J$ partitioned by fixed types into at most $C\log_2(2+N)$ directed cycles per type, with rotations within cycles and arbitrary permutations of equal cycles, provided the induced group on $J$ has order prime to $s$.

**Summation.** For this last case sum on each directed cycle once for each possible starting point in its cyclic order, requiring a common output. Within a type take one variable for the sum over each subset of its cycles. Impose zero on the empty subset, and for every nonempty subset and each distinguished member require addition of that member to the sum on the subset with that member removed. This uses at most $b2^b$ additions for $b$ cycles, sharing the subset outputs. The subsets are attached by incidence to their members and type. Add the outputs of the types in fixed type order. The entire system is equivariant and equivalent to the intended sum by induction on subset size. It remains polynomial even for a growing number of types. Another sufficient case is a group on $J$ with bounded orders of nonabelian composition factors. Use the orbit decomposition and primitive block hierarchies of [Moving sets, Lemma 3](Fibers.md), using a whole polynomial-size orbit of child orders and sharing all outputs at a node.

### A local presentation

Clear one common denominator of $A$. Let $L$ be the integral row lattice. For each ordered tuple of zero to three distinct columns outside $J$, take the set $X$ formed by adjoining the tuple to $J$. Retain the tuple as a record, including different records for the same set. Put

$$
                           L_X=L\cap\mathbb Z^X .
$$

All these lattices have full rank on their coordinates. We seek homomorphisms $L_X\to R=\mathbb Z/h$ agreeing on all pairwise intersections and sending each row $a_i$ to $d_i$ in its containing records. The problem is equivariant even if the two extra coordinates of a row have no preferred order. Include all containing records.

These conditions are equivalent to (1). Here are the details of the local argument, as in [Local presentations, Sections 1–2](../TensorComparisonWithLargeSmithFactors/Local.md). Localize at $s$, which has no effect on maps to $R$. A vector in the lattice supported on at most two coordinates outside $J$ has a well-defined value by the intersection tests. To see that all relations among these vectors are respected, take a zero sum. At an outside coordinate $i$ choose a summand $p$ with least valuation of its nonzero entry there. Replace each other summand $v$ meeting $i$ by $v-(v_i/p_i)p$ and add the removed multiple to the coefficient of $p$. The ratios are integral at $s$. The replacement takes place inside one record because the two supports share $i$ and have at most three outside coordinates in total. The resulting vectors use at most two outside coordinates each, excluding $i$, and the total coefficient of $p$ vanishes. Continue until the entire relation lies in $J$. This proves consistency. Since the original rows are among the vectors used, the prescribed values give a homomorphism $L\to R$. Conversely any such homomorphism gives compatible values. Its values on a free integral basis lift to integers, and extending that lift rationally gives a column witness to (1). The reverse implication follows by evaluating on the rows of an integral point in the rational column image.

### Equivariant coordinates for each record

We now encode these homomorphisms without fixing the order of $J$. Put $M_X=L_X/hL_X$. This is free of rank $|X|$ over $R$. One may use any lattice basis internally. For the stabilizer of the defining tuple the action on $X$ factors through a group $U$ of order prime to $s$, as it fixes the tuple and permutes $J$. The same holds on $M_X$. We claim that for polynomially many copies of the permutation module $R[X]$ there are equivariant maps

$$
                 R[X]^b \ \xrightarrow{\ p_X\ }\ M_X\
                   \xrightarrow{\ i_X\ }\ R[X]^b,
                       \qquad p_X i_X=1.                         \tag{2}
$$

The claim needs care because the lattice need not be saturated in $\mathbb Z^X$. Localize at $s$, let $V=\mathbb Z_{(s)}^X$, and denote the localized lattice by $L'$. The finite module $V/L'$ is killed by a power of $s$. In the finite module $V/sL'$ use first the submodule $L'/sL'$, then alternatively $sV/sL'\simeq V/L'$. Additivity of composition multiplicities shows that $L'/sL'$ and $V/sV$ have the same simple constituents with multiplicities. All simple factors here are killed by $s$. Since $|U|$ is a unit, averaging gives invariant complements over $\mathbb F_s$, so these two reductions are isomorphic as modules.

Consequently images of all equivariant maps $R[X]\to M_X$ span modulo $s$. Indeed a map between reductions lifts linearly by freeness, and averaging a lift over $U$ preserves the given equivariant reduction. Find generators of the group of all equivariant maps by linear congruences on group generators. Their images span modulo $s$, hence generate $M_X$ by iteration since $s$ is nilpotent in $R$. Take these maps together as $p_X$. A section exists by freeness and an equivariant one by averaging. Compute $i_X$ by the linear equations in (2) with equivariance. There is no enumeration of $U$. Lattice intersections, presentations, solutions and generator lists here have polynomial bit cost by [integer normal forms](https://doi.org/10.1137/0208040).

Make the choices on one representative of each record orbit and transport to the other records. Stabilizer equivariance gives independence of the transporters. Construct the same data on intersections, indexed by ordered pairs of records, whose stabilizers fix each outside coordinate in the union. The inclusions of intersection lattices induce natural maps $j_{ZX}:M_Z\to M_X$ for $Z=X\cap Y$. We need no injectivity assertion about reductions of inclusions.

### Equations in permutation coordinates

Use one cycle variable for each coordinate of a functional $u_X$ on $R[X]^b$. Require

$$
              u_X=u_X i_X p_X.
$$

Then $u_X=f_X p_X$ for the functional $f_X=u_X i_X$ on $M_X$, and all such functionals are obtained. On intersection records require

$$
          u_X i_X j_{ZX}p_Z=u_Y i_Y j_{ZY}p_Z .
$$

These are precisely the agreement tests, by surjectivity of $p_Z$. Require also $u_X i_X(a_i\bmod hL_X)=d_i$ for the rows contained in $X$. The matrices used for the equations are transported with the records. All free indices now transform by permutations, including copy indices which are fixed on each record orbit. Each scalar output uses weighted sums over copies of $J$ and a fixed list of at most three extra coordinates per copy. Use the summation construction, adding the copies in their given order. Each application can have its own private intermediate variables. Use the multiplication and addition tables, equality and marked zeros of [Compression, Section 6](../TensorComparisonBeyondBoundedIncidence/Compression.md). These tables concern differences of cycle coordinates under a map, so all constraints are homogeneous on the offsets, as required.

All records, coordinates and equations are attached to the data defining them by colored incidences. An original permutation therefore induces exactly the intended correspondence on equation indices. The auxiliary translations extend whenever the equations have solutions and impose precisely those equations on restriction. Only tuples of length at most three and their pairs, polynomial-size matrices and polynomial-size diagrams per output are needed. This proves Lemma 2. $\square$

## 3. Shortening the rotations before choosing the distinguished mode

Return to [Frobenius phases, Lemma 2](Prime.md). After a support identification by GI use the common colored support group. For each residual prime $s$ the lemma gives terminal offsets modulo $hw$, with terminal lattice equal to the reduction of the saturated rational column image of

$$
                       A_*=\begin{pmatrix} w B_0\ell\\ I\end{pmatrix}.
$$

The columns are the phases in the active cycles. The rows of $B_0$ are the distinct coefficient exponent rows after restriction to active lines and aggregation into phases. In particular one original occurrence contributes to at most one phase. Multiplication by $\ell$ may have lost this sparsity.

On an active cycle of length $k$ with phase period $d\mid k$, the block of $\ell$ is the matrix with entries determined by the residues of $k-1-j$ modulo $d$ in the cyclic inverse formula. In terms of the successor matrix $P_d$ on its phases this is

$$
          -\frac{\sum_{j=0}^{d-1} q^{d-1-j}P_d^j}{q^k-1}
              =\frac{q^d-1}{q^k-1}(P_d-qI)^{-1}.
$$

In particular $\ell$ is invertible on the phase space. **Change the columns**, multiplying $A_*$ on the right by $(w\ell)^{-1}$. This preserves the rational column image exactly and therefore preserves the terminal lattice at every precision. The upper rows are now $B_0$ itself. The lower block on the cycle is

$$
                 \frac{q^k-1}{w(q^d-1)}(P_d-qI).
$$

Every lower row has at most two nonzero entries. This change is equivariant, and its rational coefficients have polynomial bit length. When there are no active phases the terminal lattice is zero and one simply marks zero offsets.

Take $J$ to consist of the active phases in the indicated mode. Every coefficient row has at most two entries outside $J$ since it uses each other mode just once. This is the precise reason that **only one mode** is needed. We must still ensure that the action on $J$ is of order prime to $s$. Using the original lines for this step could leave rotations of order divisible by $s$.

Let $b$ be the common rounded logarithmic cutoff in Theorem 1. Choose $w=s^f$ by rounding up a polynomial bound at least $m q^b$, where $m$ is the total line and coefficient row count. For odd $q$ also dominate all the $2$-parts of $q^k-1$ for $k\le m$. These are $O_q(m)$ by factoring differences of squares. Thus at two there is no active cycle, and $w$ remains polynomial for the fixed field. For odd $s$ with active cycles set $e=\operatorname{ord}_s(q)$. For each active length $k$ write $a=v_s(q^k-1)$. We have $e\mid k$, $e\le s-1$ and

$$
                   s^a=s^{v_s(q^e-1)}s^{v_s(k)}
                              \le(q^e-1)m.
$$

This follows by successive binomial expansion, since $e$ is prime to $s$. Activity gives $e>b$, so every active length exceeds $b$ and $s>b$. The group permuting active cycles in the indicated mode lies in a product of symmetric groups of degrees at most $b$, hence has order prime to $s$. Moreover $f\ge v_s(k)$, so $q^{k/s^{v_s(k)}}-1$ has valuation $a-v_s(k)\ge a-f$. The phase period $d=\operatorname{ord}_{s^{a-f}}(q)$ therefore divides $k/s^{v_s(k)}$. All rotations on the phases have order prime to $s$. The kernel over cycle permutations is a subgroup of a product of those rotation groups. This proves the order assertion for $J$.

Apply Lemma 2 at modulus $hw$ to the transformed matrix, with type given by original cycle length. The phase cycles are distinguished by membership in original cycles even when their periods are equal. Attach the equations on the terminal cycles of the phase construction. Each comparison is permitted exactly when it extends through these diagrams. The copies at different primes can be independent over the shared support. Use GI to obtain a graph transporter with generators and project to the lines. This gives exactly the coefficient and corrected Frobenius comparisons by the phase lemma. Restore simultaneous determinant equations and counts by [Compression, Section 5](../TensorComparisonBeyondBoundedIncidence/Compression.md). The two-sided complexity equivalences follow by the split hardness construction and unambiguous simulation of the decision queries as in [Affine conditions, Section 6](Affine.md). This proves Theorem 1. $\square$

## 4. A version not requiring any one mode to pass globally

For each prime separately it suffices to choose a union $J$ of invariant sets of active phases satisfying the order and summation assumptions of Lemma 2 and meeting all but at most two coordinates of the support of **each** row of $B_0$. The same column change works for arbitrary field sizes, with complete finite-field factorization used in addition to GI. Higher arity and repetitions are allowed in this version. For an explicit test over fixed fields take **all** active cycles of those named-space and length types whose multiplicity is at most $b$. Require the residual support sizes outside this union to be at most two. No single mode need obey the multiplicity bound, and different primes can use different parts of the support. The proof in Section 3 applies without further change.

For example, split nonzero rows into regions, where in each region at least one of the three mode occurrences in every fully active row lies in a type of multiplicity at most $b$. There need be no common choice of mode across the regions, and no disjointness or degree bound on the regions. This condition uses only the original support and lengths. The algebraic version using the distinct aggregated rows can additionally exploit cancellations in signed slots.
