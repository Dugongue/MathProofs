# One countable system for diagrams and group actions

Fix a countable group $G$ and a countable partially ordered set $P$. Use the three-bit tests of [Operation.md](Operation.md), with either convention at $1/2$, and identify rules differing only at ties. Give the quotient the product topology of its thresholds.

**Theorem.** There is a single countable system, depending only on $G,P$, with subsystems $S_i$ for $i\in P$, where $S_i\subseteq S_j$ for $i\le j$. The group permutes the sites freely and preserves all ordered triples and each subsystem. Certain sites are designated as parameters, each with two possible threshold values. By prescribing one value per parameter orbit one can realize every diagram consisting of

* compact metrizable $G$-spaces $K_i$ with continuous actions,
* continuous equivariant maps $f_{ij}:K_j\to K_i$ for $i\le j$, with $f_{ii}$ the identity and $f_{ij}f_{jk}=f_{ik}$.

Concretely the quotient of each $S_i$ at the prescribed parameters is equivariantly homeomorphic to $K_i$, and every $f_{ij}$ becomes literal restriction to a subsystem. If the spaces have metrics of diameter at most one, the actions are isometric and the maps are nonexpansive, the homeomorphisms can simultaneously be isometries for the supremum disagreement distance of [Isometry.md](Isometry.md).

Each site has at most three designated triples and distinct triples meet in at most one site. No planarity requirement is imposed on the system with its symmetries and inclusions.

## Binary parameters for closed sets

Use $a=1/32$, $b=1/16$ and the encoding interval of [Isometry.md](Isometry.md). On countably many signals in $[a,b]$ prepare all basic open cylinders given by nonempty finite lists of strict comparisons with dyadic constants. For each cylinder use the construction there to form a minimum $m\in[a,b]$ such that membership means $m>(a+b)/2$.

At a separate site put a scalar $s$ constrained to $\{a,b\}$. This uses a private variable $r$ and the equations $s+r=a+b$, $sr=ab$. They force the unordered pair $\{a,b\}$ and uniquely determine $r$ from $s$. Require

$$
\min(m,s)\le(a+b)/2 .
$$

At $s=a$ this imposes no restriction. At $s=b$ it excludes the cylinder. Even for an inactive constraint every auxiliary threshold remains uniquely determined. The values of $s$ are prescriptions on the observed thresholds of solutions, so the underlying list of triples stays unchanged. Any closed subset of the signal cube is obtained by activating its disjoint cylinders, meaning all basic cylinders disjoint from that subset. This includes the empty subset by covering the cube with such cylinders.

## Object and arrow coordinates

At each object use signals $x_{g,n}$ indexed by $G\times\mathbb N$, with the object index suppressed. Let $G$ act on the first index by left translation. For each nonempty $K_i$ take a compatible metric of diameter at most one, using the given metric in the isometric case, and a countable dense sequence $(s_n)$ in that space. The representation of a point $p$ is

$$
x_{g,n}(p)=a+c\,d(g^{-1}p,s_n),
$$

where $c$ is the same sufficiently small dyadic for all objects. This representation is equivariant for the usual action on arrays, $(h x)_{g,n}=x_{h^{-1}g,n}$. It is continuous in the product topology. The identity coordinates already separate points, so compactness makes it a homeomorphism onto its closed image. For an empty object use the empty image.

For each object include the full cylinder system on its signals. For every strict comparison $i<j$ include the full cylinder system on the combined signals of the two objects. Prescribe the object parameters to select the indicated closed images. Prescribe the arrow parameters to select the closed graphs

$$
\{(x_i(f_{ij}(p)),x_j(p)):p\in K_j\}.
$$

All prescribed closed sets are invariant. To realize the group action freely on the devices, for **each** basic cylinder $C$ put in a family indexed by $h\in G$ testing the translated cylinder $hC$. Keep these copies separate even when the cylinder is repeated. The action sends the copy at $h$ to the one at $gh$ for $g\in G$. Activate the whole family exactly when $C$ misses the selected closed set. All private constants and auxiliary sites are copied in the same manner.

## Sharing and restriction

For each object prepare separate equal copies of every signal for all its potential uses, including those by arrows. Take the one-sided equality paths of [Isometry.md](Isometry.md). Order the occurrences for a coordinate with group index the identity in any fixed way, then transport that order to its translates. This is consistent since the action on signal indices is free. Put the entire paths, including all occurrence sites, in the object block. An arrow block attaches at its reserved sites. Omission of the arrow leaves these sites determined by equality. Use separate private constants and separate ports for repeated occurrences throughout, as in [Cubic.md](Cubic.md). In particular an arrow piece may attach by a fresh equality at each of its reserved sites. All path and gadget incidences satisfy the stated bounds and all sites lie in free orbits.

Include the extra metric sites of [Isometry.md](Isometry.md) in every object block on every group coordinate, with the same indexing transported by the action. The uniform estimates there apply to the cylinder and parameter constraints since the parameters are constant on the chosen fibers and the added minimum is nonexpansive.

Take $S_j$ to consist of the objects $i\le j$ and all arrow blocks between them. Every assignment of thresholds on $S_j$ at the chosen parameters comes from one point $p\in K_j$. Indeed each lower point is forced to equal $f_{ij}(p)$ by its graph. Conversely any $p$ gives all lower points, with all other graph requirements following from composition. All auxiliary coordinates are determined by these points. Every such assignment admits supported rules, using the uniform tie conventions in [Operation.md](Operation.md) and [Cubic.md](Cubic.md). Conversely the argument with intersections of color closures forces every rule to be a threshold. This holds even at the reserved sites for omitted arrows, which remain linked by equality.

Each threshold is a continuous function of $p$ because it uses only finitely many coordinates and continuous arithmetic, with sorting by minima and maxima. Compactness therefore gives the asserted homeomorphism. Its equivariance follows from the construction and uniqueness of all auxiliary values. Restriction from $S_j$ to $S_i$ reads precisely the lower point $f_{ij}(p)$ and the uniquely associated coordinates. The uniform tie conventions also commute with these restrictions and translations.

For the metric assertion, the identity group coordinates of the top object recover $d(p,q)$ as a supremum of threshold differences by the extra metric sites. Every other distance coordinate, before the scaling by $c$, varies by at most $d(p,q)$ by isometry of the actions and nonexpansiveness of the arrows. The same uniform estimates as in [Isometry.md](Isometry.md) bound all remaining threshold differences by $d(p,q)$, using a single choice of $c$ independent of the diagram. This gives equality of distances.

## Two consequences

The entire system with all blocks realizes the inverse limit of the diagram at the same parameters. Its points are exactly the families satisfying all graph requirements, with every other threshold determined continuously. In the metric case its supremum distance is the supremum of the object distances.

For $G=\mathbb Z$ and one object, one fixed permutation of the sites suffices to realize every homeomorphism of a compact metrizable space, up to topological conjugacy on the indicated parameter fiber. Periodic points of each specified period correspond exactly. This uses the product topology when the original action has no specified invariant metric.
