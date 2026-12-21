# Connectedness of a self-affine attractor in three dimensions is undecidable

**Theorem.** For ordinary systems of at most 77 diagonal affine contractions of the unit cube with dyadic translations and contraction factors negative powers of two, it is undecidable whether the attractor is connected. The following alternatives already suffice.

* The attractor is connected, locally connected and path connected.
* It has continuum many singleton components and is not locally connected.

Both alternatives contain two solid rectangular boxes of total volume $5/8$. In particular even deciding finiteness or countability of the set of connected components is impossible.

The ingredients are the diagonal test of [Dube](https://www.numdam.org/article/ITA_1994__28_3-4_405_0.pdf) and the undecidability of infinite Post correspondence for nine pairs by [Halava and Harju, Corollary 2](https://users.utu.fi/harju/articles/HalHar_inf9.pdf). We use the version with nonempty words on both sides, as in their construction. Our additional step places the test at a separating plane while filling two boxes away from that plane, using the same system recursively at all scales.

## Two traces

Given at most nine pairs of nonempty words $(u_i,v_i)$, ask if there is an infinite sequence of indices whose two concatenations agree. Encode letters by distinct fixed-length binary words to assume a binary alphabet. Represent the two letters by digits two and five in base eight. For a word $u$ write $f_u(t)=[u]_8+8^{-|u|}t$, where brackets denote the fractional digit string. The two first-level closed intervals are disjoint, so this coding of infinite words is injective. Call the set of coded values $C$.

Let $B=\{(t,t):t\in C\}$. Let $A$ be the set of pairs given by infinite concatenations of corresponding words. Then $A\cap B$ is nonempty exactly in the correspondence yes case.

Use the following maps on $(x,y,z)$:

* two lower maps $(f_a(x), f_a(y),z/8)$, one per letter $a$,
* one upper map $(f_{u_i}(x),f_{v_i}(y),(7+z)/8)$ per pair.


Add two middle maps with the same horizontal part $(x/2,y/2)$, the first with third coordinate $(1+z)/4$, the second with $(2+z)/4$. We call them the lower and upper middle maps. All remaining maps have images strictly between $z=1/16$ and $1/2$ or strictly between $z=1/2$ and $15/16$. Thus the attractor $K$ has exactly $B$ as trace at zero height and $A$ at height one by iterating the forced choice of extreme maps there. Only the middle maps reach $z=1/2$. They meet there precisely if $A/2$ and $B/2$ meet.

## Filling the boxes

Let $I=[5/64,25/64]$ and $J=1-I$. For $H=I,J$ with left endpoint $a$ and length $l=5/16$, use all $32$ maps whose first two coordinates are independent choices of $t\mapsto t/2$ or $t\mapsto(1+t)/2$, and whose third coordinate is
$$
                  z\longmapsto a+jl/8+(z-a)/8
                    \qquad(0\le j<8).
$$
The eight vertical images of $H$ partition $H$ up to shared endpoints. For $H=I$ the whole cube maps between heights $35/512$ and $239/512$, strictly within the stated bounds. Reflection gives the other case. Each subsystem has attractor $[0,1]^2\times H$, hence these boxes belong to $K$.

Consider the intersection graph of first-level images of $K$. Within each box subsystem it is connected because the images contain the corresponding rectangular subdivisions whose intersection graph is connected. Every extreme lower image meets the lower box by applying that map to the upper box, since $J/8$ meets $I$. Similarly each extreme upper image meets the upper box. The lower middle image meets the lower box since $(1+I)/4$ meets $I$, and the upper counterpart follows by reflection. Therefore the graph is connected precisely if the middle images meet.

## Topology at every depth

In the connected-graph case the attractor is connected. Indeed start from the solid cube and iterate the union operator. Each iterate contains $K$, so its images retain the graph edges, and by induction every iterate is connected. Their decreasing intersection is $K$. At every depth we therefore have a finite cover by compact connected sets of uniformly shrinking diameter. At a point, the union of the members containing it is connected and contains a neighborhood of the point by closedness of the others. This proves local connectedness, and path connectedness follows by the Hahn–Mazurkiewicz theorem.

In the disjoint case split the first-level pieces into a lower family (extreme lower, lower middle, lower box) and its upper counterpart. Their unions $K_-,K_+$ are disjoint compact sets. For every $j\ge0$ consider the union of the images of $K_-$ under $j$ extreme lower steps. It is clopen in $K$. To see this, it has height at most $8^{-j}/2$. Any piece deviating from the extreme lower steps at or before step $j$ has height strictly greater than $8^{-(j-1)}/16=8^{-j}/2$. Of the pieces with $j$ initial lower steps, those continuing in $K_+$ are disjoint from the indicated union by injectivity and the disjoint horizontal digit intervals at different lower words. These are finite unions of compact sets, proving the assertion.

Every point of the zero-height trace therefore has its entire connected component at height zero. The trace $B$ is a Cantor set, so these components are singletons. None of its points is isolated. This proves the second alternative and the undecidability assertions.
