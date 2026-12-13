# Quadratic witnesses for subcubic point–line configurations

## Results

A finite bipartite graph prescribes incidences between labelled points and labelled lines of a projective plane. Require injectivity on each side and exactly the specified point–line incidences. Write $X$ for this open part of the incidence scheme. A graph is subcubic if every vertex on both sides has degree at most three. Geometric realizability means $X(\overline K)\ne\varnothing$.

**Theorem.** Let $K$ be any field. For connected subcubic graphs the following hold.

1. Every geometric irreducible component of $X$ is covered birationally by a chart over a rational base, with either a free projective-line parameter or a single binary quadratic equation in that parameter. More precisely, in the quadratic case the component dominates the base and has generic degree at most two over it after base change to $\overline K$. A connected noncubic graph has rational realization space whenever nonempty.
2. If $K$ is infinite and $X$ is geometrically nonempty, there exists a realization over an extension of $K$ of degree at most two. This holds inside any nonempty additional $K$-open of $X$. The degree bound is sharp.
3. For a connected cubic graph with $n$ vertices on each side, at most $2(n+1)$ geometric irreducible components occur. Every geometric component has Galois orbit of size at most two.
4. Geometric realizability is in $\mathrm{BPP}$, uniformly given characteristic zero or a prime characteristic in binary. The same conclusion holds for disconnected graphs. One may also forbid all unlisted collinear triples in a system of triple lines.

For disconnected graphs over an infinite field, the witness field can be taken to be a compositum of at most one extension of degree at most two per cubic component. In particular the test decides realizability over **every infinite quadratically closed field**. Some such fields are computable algebraic extensions of $\mathbb Q$ with computably enumerable complete Hilbert tenth problem. Thus the uniform field-independent reduction of arbitrary polynomial solvability to faithful incidences available above this range cannot hold at simultaneous bounds $(3,3)$. This conclusion leaves open the individual feasibility questions over $\mathbb Q$ and $\mathbb R$.

## Relation to earlier work

The simultaneous bound is raised in [The decidability frontier of Diophantine problems, §8](https://hexagonmath.org/2612.00860v1). The proof builds on [B. Roy, Sparse Point-Line Incidence Systems, §§10–12](https://arxiv.org/abs/2612.08355). Roy gives the constructive outside base, induced-cycle quadratic, and a polynomial identity testing algorithm for geometric **reducedness** in characteristic zero. The additional step here is to detect every component, including reduced ones on the scalar locus of a particular return map. An ordered family of induced cycles provides independent actual motions when all its return maps are scalar. We give the details in arbitrary characteristic.

## Constructing the base

A graph all of whose nonempty induced subgraphs have a vertex of degree at most two is 2-degenerate. Remove such vertices successively and construct the objects in reverse order. With zero earlier neighbours a vertex is free in a projective plane. With one it is free on a projective line. With two it is the unique join or meet, since distinctness is required. The two free choices are locally projective bundles, trivial over a dense open. All remaining exclusions are open conditions. A nonempty exact space obtained this way is smooth, geometrically integral and rational of dimension $2|V|-|E|$. The same argument applies after any further open restrictions.

Every connected subcubic graph that is not cubic is 2-degenerate, as is every proper induced subgraph of a connected cubic graph. Indeed, a nonempty induced subgraph of minimum degree three would retain every neighbour of each retained vertex.

Suppose henceforth that the graph is connected cubic, with $2n$ vertices and $3n$ edges. Every irreducible component of a nonempty geometric realization space has dimension at least $n$ by the dimension bound for $3n$ equations in a smooth space of dimension $4n$. A four-cycle would force two distinct lines to contain two distinct common points, so it may be rejected.

## The return equation

Choose an induced cycle with consecutive points $P_i$ and lines $R_i=P_iP_{i+1}$, indexed cyclically modulo $s$. Each $P_i$ has one outside neighbour, a carrier line $L_i$, and each $R_i$ has one outside neighbour, a point $Q_i$. Nonadjacent repetitions are permitted. The outside graph has $2n-2s$ vertices and $3n-4s$ edges, so its nonempty exact space has dimension $n$. Restrict to the open base $B$ where $L_i\ne L_{i+1}$ and $Q_i$ is off both carriers. These conditions hold for every realization, since two distinct lines cannot share two distinct points. We may assume $B$ is nonempty.

Represent lines by covectors and points by columns. Projection through $Q_i$ from $L_i$ to $L_{i+1}$ is the projectivity induced by

$$
T_i=Q_i L_{i+1}-L_{i+1}(Q_i) I_3 .
$$

Starting at a point $v\in L_0$, successive projections recover the points and joining each to its projection centre recovers the cycle lines. Let $M$ be the return on the two-dimensional vector space of $L_0$, in a local basis. Exactly one equation remains,

$$
F(v)=\det(v,Mv)=0 .
$$

Indeed the last projection must give the initial point. Distinctions and forbidden incidences impose only open conditions on this construction. Thus the entire realization space is an open in this relative quadratic hypersurface in a projective-line bundle, including over special outside positions. The equation is identically zero on the fibre precisely for scalar return. On a scalar fibre any nonempty exact open is a genuine family of motions.

## Choosing cycles that see every component

**Lemma.** Every finite simple graph has a list of $|E|-|V|+c$ induced cycles, with $c$ the number of connected components, such that each cycle contains an edge absent from all preceding cycles. The list can be constructed in polynomial time.

**Proof.** Delete a vertex $v$ and first use the list for the smaller graph. In each component of the smaller graph containing neighbours of $v$, form an auxiliary graph on those neighbours. Join two of them if they can be linked by a path whose interior contains no neighbour of $v$. This graph is connected by splitting paths at each intervening neighbour. Choose a rooted spanning tree of the auxiliary graph and process edges from parent to child in an order introducing one new child at a time. Each edge supplies a shortest such path, which is chordless. Adding the two edges to $v$ gives an induced cycle with a fresh edge from $v$ to the new child. If $d$ is the degree of $v$ and $h$ the number of components containing neighbours, the number of new cycles is $d-h$, exactly the increase in cycle rank. Shortest paths can be found by deleting the other neighbours for each pair. This proves the lemma.

Apply the lemma to get $n+1$ cycles. Work over $\overline K$ and fix an irreducible component $Y$ with its reduced structure. If one listed return is generically nonscalar on $Y$, the projection of $Y$ to its outside base has generically finite fibres. The lower dimension bound $\dim Y\ge n$ and the base dimension $n$ imply dominance. The generic equation has degree two and gives generic degree at most two, allowing inseparability.

Suppose instead that every listed return is scalar at a general point $x$ of $Y$. Choose $x$ smooth on $Y$ and off the other components. Each of the $n+1$ scalar fibres gives a curve through $x$ in $Y$, at least locally. These curves come from open parts of projective lines and hence factor through the reduction. For each curve differentiate in a local parameter at its initial point. All cycle points have nonzero velocity, because all projections are projectivities. Outside objects are fixed.

For an edge $(p,\ell)$ record the rate $\ell(\dot p)$ using fixed homogeneous representatives at $x$. Adding a radial term does not change this scalar. For each motion the edge rates vanish outside the cycle. Indeed an outside line containing a moving point is fixed, and points outside are fixed. At a cycle point the velocity is nonzero along its outside carrier, so pairing it with either distinct incident cycle line gives a nonzero rate. Thus each motion has nonzero rates exactly on its cycle edges. The fresh-edge property makes these motions linearly independent, in every characteristic.

It follows that $\dim Y=\dim T_xY\ge n+1$. Projection to any of the listed outside bases has fibre dimension at most one, so it must dominate and its generic fibre has dimension one. The return is then generically scalar on that base. This proves detection of every component.

Over each chosen geometric base the generic open fibre has at most two irreducible components, including the scalar case. Dominating components of the total space correspond to these generic components. Summing over the list proves the bound $2(n+1)$. Since the chosen projection is defined over $K$, every Galois conjugate of a dominating component dominates the same base, proving the orbit bound.

## Specialization and exact tests

Here are explicit tests on a generic outside base. They also justify passage from generic detection to witnesses over small extensions. Use a rational chart over $K$ and a rational basis for the initial carrier. Write $v=(t,1)$, and check the remaining point $(1,0)$ separately. In the affine chart put $f(t)=F(t,1)$. Write the exact open requirements as a product $g(t)\ne0$. For a vector inequality $w\ne0$ use a factor $\sum_j a_jw_j$ with independent new indeterminates for that inequality. At a fixed algebraic root this factor is nonzero over the purely transcendental extension exactly when the vector is nonzero. A general nonempty further open can first be restricted to a nonempty basic open on an affine patch.

Over the rational function field of the parameters, including the auxiliary indeterminates, the following tests are exhaustive.

* If $f=0$ identically, require $g\ne0$ as a polynomial.
* If $f$ is a nonzero constant, the affine chart contributes nothing.
* Otherwise the affine chart succeeds exactly when $f$ does **not** divide $g^2$. In fact, every root of $f$ is forbidden if and only if each distinct root is a root of $g$. Squaring accounts for multiplicities at most two, even in characteristic two.
* At infinity require $F(1,0)=0$ and all exclusions to pass there.

A successful generic test survives on a nonempty open of the parameter space by keeping denominators, pivots, leading coefficients and the relevant nonzero coefficients nonvanishing. Vanishing identities continue to hold. For infinite $K$ this open has a $K$-point. A surviving root of the specialized polynomial has degree at most two, and when the return is scalar one can simply choose a legal $K$-point. This proves the witness assertion. Noncubic components use the free construction alone. For disconnected systems choose the component witnesses and then move each by an independent projectivity over their compositum. Generic projectivities avoid all cross-component coincidences, forbidden incidences and, when required, unlisted collinear triples. Each unwanted equality is a proper closed condition by transitivity on points and on pairs of distinct points, and the field is infinite.

For the complexity assertion, represent each free plane choice by a free three-vector, each free pencil choice by a cross product with a free three-vector, and each determined choice by a cross product. These choices dominate the outside base whenever it exists, since every legal choice lifts to free parameters. At each stage zero-vector and exactness exclusions are polynomial nonidentity tests. The resulting integer circuits have polynomial size with common subexpressions retained. Generic basis pivots are selected by the same tests. On a cycle the projected point and each join with a fixed centre are linear in the initial vector. Exclusion factors thus have bounded degree in $t$, and their product has polynomial degree in $t$, even when testing every unlisted triple. Compute coefficients and the remainder modulo $f$ using polynomially many circuit operations, clearing denominators or storing numerator and denominator separately. A polynomial number of adaptive polynomial identity tests suffices.

For clarity, the bit model allows characteristic zero or a promised prime $p$ written in binary. For a division-free integer circuit of size $s$ with small constants, total degrees and the logarithm of the sum of absolute coefficients are at most $2^{O(s)}$ by induction. In characteristic zero reduce modulo a random prime of sufficiently large $O(s+1)$ bit length. A fixed nonzero coefficient has at most $2^{O(s)}$ prime divisors, so by the prime number theorem the bad-prime probability can be made less than $1/8$. Sampling uniformly among integers of this length and testing primality takes polynomial expected time and can be capped with small failure probability. In characteristic $p$ use an extension of $\mathbb F_p$ of degree $O(s+1)$ large enough that its cardinality exceeds eight times the degree bound. One can sample monic polynomials and test irreducibility by modular Frobenius powers and gcds. The usual count of irreducibles gives success probability at least $1/(2d)$ per trial in degree $d$, again allowing a polynomial cap. In either case random evaluation and the Schwartz–Zippel bound give bounded error. Amplify per query and use a union bound along the correct adaptive path. This proves the stated bit-complexity bound for geometric nonemptiness. It makes no claim about a test for rational points over the input prime field.

## Sharpness and the field obstruction

For the Möbius–Kantor configuration take eight points with lines

$$
ACR,\ ADT,\ ASU,\ BCU,\ BDS,\ BRT,\ CST,\ DRU .
$$

Exactness forces $A,B,C,D$ to be a projective frame. Normalize to the three standard basis points and $(1,1,1)$. The four lines through pairs of frame points give

$$
R=(1,0,r),\quad S=(1,s,1),\quad T=(t,1,1),\quad U=(0,1,u).
$$

The remaining incidences give $su=rt=st=1$ and $r+u=1$. Thus $r=s$, $t=u=1-r$, and $r^2-r+1=0$. Conversely all other triple determinants reduce to elements of $\{\pm1,\pm r,\pm(1-r)\}$, so every root gives an exact realization. In particular degree two is necessary over $\mathbb Q$. In characteristic three the normalized equation is $(r+1)^2=0$, giving a nonreduced cubic example there.

Already the field of complex constructible numbers and $\overline{\mathbb Q}$ have identical answers to all subcubic tests but different answers to $x^3=2$. Both are quadratically closed, and the former is a union of towers of quadratic extensions. Hence no one field-independent decision reduction using these incidences can work for all infinite fields.

There is also a fixed-field separation. Choose a computably enumerable complete set $S$ and a computable sequence of distinct primes $p_i\equiv1\pmod3$. Let $E_i$ be the unique cubic subfield of $\mathbb Q(\zeta_{p_i})$. Form $L$ as the compositum of $E_i$ for $i\in S$, then close $L$ under successive quadratic extensions inside $\overline{\mathbb Q}$ to obtain $K$. For each finite selection of primes the cyclotomic Galois group is the product of the individual groups by the Chinese remainder theorem. Thus the cyclic cubic fields are jointly linearly disjoint. For $i\notin S$ we have $[LE_i:L]=3$, which cannot be absorbed by any finite quadratic tower over $L$. For $i\in S$ we have $E_i\subset K$.

A defining polynomial for $E_i$ can be computed by summing the powers of $\zeta_{p_i}$ over the unique index-three subgroup of the multiplicative group modulo $p_i$. The three coset sums are distinct by linear independence of the nonzero powers, and their monic product of linear factors has integer coefficients. Since $E_i/\mathbb Q$ is normal, this polynomial has a root in $K$ exactly for $i\in S$. The field $K$ admits a computable presentation. In a computable copy of the algebraic numbers enumerate the selected cubic generators, dovetail field operations and adjoining square roots, discard duplicates by exact algebraic equality, and index by enumeration order. Searches for results of field operations terminate. Integer-coefficient polynomial solvability is therefore computably enumerable complete over $K$, while subcubic incidence feasibility over $K$ is in $\mathrm{BPP}$.
