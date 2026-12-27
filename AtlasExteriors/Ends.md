# A horofunction obstruction to semistability at an end

ProofAtlas 421 asks whether every end of every finitely presented group is semistable. For the inverse system formulation see [Mihalik's manual](https://arxiv.org/abs/2507.17060). We give a sufficient condition on the Cayley graph and a necessary obstruction in a single limiting distance function. We do not know how to exclude the obstruction in general.

Let $Y$ be a locally finite Cayley graph of an infinite finitely presented group with identity $o$. Use undirected edges. A horofunction here means a pointwise limit

$$
h(x)=\lim_j(d(c_j,x)-d(c_j,o)),\qquad d(c_j,o)\longrightarrow\infty.
$$

These limits exist subsequentially by integrality, the triangle inequality and countability. We do not require geodesic convergence of the centers. All level sets below carry the induced graph structure.

## The alternative

If some end fails semistability, there is a horofunction $h$ for which the component $C$ of $o$ in $\{h\ge-1\}$ contains an infinite component $M$ of $\{h\ge0\}$ containing $o$, and at least one of the following holds.

1. A second infinite component of $\{h\ge0\}$ lies in $C$.
2. There is a ray $x_0=o,x_1,\ldots$ in $C$ satisfying

$$
d_C(x_i,M)=i\qquad(i\ge0).
$$

Here $d_C$ is intrinsic graph distance. In the second case the ray is geodesic in $C$ and $h(x_1)=-1$. Thus it suffices for every such $C$ with $M$ as above that the infinite component be unique there and that every intrinsic geodesic ray from $o$ have even one positive time $i$ with $d_C(x_i,M)<i$. Coarse density of $M$ in $C$ suffices, with no uniformity in $h$. Finite components of the upper level need not be connected to each other at that level.

## Extracting a shortest incompatible path

Use the Cayley two-complex $X$ of a finite presentation on these generators. Fix a geodesic ray representing the end, obtained by passing to a limit of shortest paths to points receding into the end. Such paths after time $n$ stay in the same exterior component as their endpoints at level $n$. Write $U_n$ for the component of $\{d(o,\cdot)\ge n\}$ containing the tail. Adjoin all faces with boundary there to get $X_n$. These give the usual system at this end since relator lengths are bounded, hence the subcomplexes with all vertices outside a ball and the ordinary complements are cofinal, taking the indicated end components.

Failure of the Mittag-Leffler condition gives a fixed $q$ and arbitrarily large $n$ for which the images from $X_n$ to $\pi_1(X_q)$ strictly decrease on passing to $X_{n+1}$. Transport basepoints on the chosen ray. For each such $n$ call a path in $U_n$ between vertices of $U_{n+1}$ replaceable if it is homotopic relative to its endpoints in $X_q$ to a path in $U_{n+1}$. The strict drop supplies a nonreplaceable edge loop based on the ray in $U_{n+1}$, by cellular approximation.

Choose a shortest nonreplaceable edge path $p_n$ among **all** pairs of endpoints, with length $l_n$. Its interior avoids $U_{n+1}$ since replacements concatenate. Its first vertex $v_n$ has distance $n+1$ from $o$ since the first edge leaves that component and stays in $U_n$. Most importantly, writing $p_n(i)$ for the vertex at time $i$, we have

$$
d_{U_n}(p_n(i),U_{n+1})=\min(i,l_n-i).
$$

Indeed a shorter connector to the upper component would split the path into two strictly shorter paths by inserting the connector and its reverse. Both would be replaceable and cancellation gives a replacement of the original. This uses the same connector in both comparisons.

## Taking the limit

Translate by $v_n^{-1}$, putting $c_n=v_n^{-1}o$. Pass to a subsequence yielding $h$. In these coordinates the two levels correspond to thresholds $-1$ and $0$. Every fixed finite path in either limiting superlevel persists in the translated superlevel for all sufficiently large indices. When based at the identity it therefore lies in the translated chosen component. The component $M$ is infinite since the translated upper components contain simple paths of arbitrarily large length starting there, and local finiteness permits diagonal extraction.

For bounded $l_n$, pass to a constant translated path. Its other endpoint also belongs to an infinite upper component by the same extraction. If it belonged to $M$, a fixed finite upper path between the endpoints would persist. The loop made with the original translated path has a fixed finite filling by simple connectivity. Translating back puts that filling in $X_q$ for large $n$, since every vertex in it is within fixed distance of $v_n$ and the filling is connected. This contradicts nonreplaceability and gives alternative 1.

Otherwise take $l_n\to\infty$ and extract a limiting path on each finite prefix. It lies in $C$. A path of length less than $i$ from its $i$th vertex to $M$ inside $C$ would persist together with a fixed upper path from its endpoint to $o$. This contradicts the exact distance formula. The prefix realizes distance $i$, proving alternative 2.

In particular under the sufficient condition, for each fixed $q$ and all sufficiently deep $n$, **every** excursion through $U_n$ between points of $U_{n+1}$ is replaceable in $X_q$. The proof used only the existence of nonreplaceable paths at arbitrarily large levels to derive the alternative.

## A product check

For a direct product of two infinite finitely presented groups with the union generating set, suppose in the first factor every vertex has a neighbor farther from the identity. In the second suppose the distance to some strictly farther vertex is uniformly bounded by $D$. The criterion applies even if the second factor has local maxima.

Indeed every limiting function has form $a(x)+b(y)$ by additivity of distance and subsequence extraction in each factor. From every $x$ one can increase $a$ by one along an edge, by passing the first property to the limit. From every $y$ one can increase $b$ within $D$ steps by the same finite choice argument, so $b$ is unbounded above. Every point of height $-1$ is adjacent to the upper level. To connect two upper points choose a fixed path between their first coordinates and a second coordinate $y_*$ with $b(y_*)$ high enough along this whole path. Choose finite paths from both second coordinates to $y_*$. At each starting point first increase $a$ sufficiently far along an increasing path to accommodate all losses on its chosen second path. Traverse the second path and reverse the increase at $y_*$, remaining in the upper level. Now use the fixed first path. This proves connectivity and the required density.

This example illustrates the criterion on a familiar class. For a general group, local limits can separate portions of an exterior that were connected by very long paths. The argument supplies no way to decide in general whether these paths can be chosen in the required relative homotopy class.
