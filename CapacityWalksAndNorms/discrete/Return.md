# A return probability of one quarter on a transitive graph

[Orenshtein and Shinkar, §4.3 question 12](https://arxiv.org/pdf/1101.5711v4#page=19) ask about zero-one laws for ever returning and infinitely often returning to the initial vertex of the uniform greedy edge walk. The law for **ever returning** fails even for an infinite connected transitive simple graph of degree four. We also characterize infinite returns in even degree.

## The example

Take the line graph of the infinite three-regular tree. This graph is transitive because the tree is edge-transitive. Every vertex belongs to two triangles, one from each endpoint of its tree edge. Removing that vertex separates the two sides. Its first step enters one triangle, and by symmetry any first step has the same return probability.

From a vertex $v$ step into a fresh triangle $v,u,w$, first reaching $u$. At $u$ there are three unused choices. One goes directly to $w$. The other two enter the next triangle at $u$ on the side away from $v$. To get back to $v$ from that side one must first return to $u$. If this happens, the two edges from $u$ into that triangle have been consumed and the step to $w$ is forced. The identical alternatives at $w$ determine whether the walk gets back to $v$. No repeated edge can intervene before the return, since every arrival at a vertex other than the start leaves odd positive unused degree during this first trail.

The two outward branches at $u,w$ are disjoint and all fresh choices can be sampled independently there. If $x$ denotes the probability of return after taking the specified first edge, this gives
$$
                       x=(1/3+2x/3)^2 .
$$
It is the **smaller** solution. Indeed iterate the right hand side starting at zero. The successive values give the probabilities of returning while bounding the depth of the explored triangles. Each finite return has finite depth, so their increasing limit is $x$. Iteration is bounded by the smaller fixed point $1/4$, proving $x=1/4$. This answers part (b) negatively.

## A dichotomy for even degree

Let the graph be connected, countable, locally finite and vertex-transitive with positive even degree. Write $b$ for the probability of at least one return. Then the probability of infinitely many returns is
$$
 \begin{cases}
 1 &\text{if } b=1 \text{ and simple random walk is recurrent},\\
 0 &\text{otherwise}.
 \end{cases}
$$

This generalizes the planar mirror argument in §3 of the source paper. Use the [independent uniform local pairings](Proof.md) on the infinite graph. Components in the paired edge set are finite circuits or doubly infinite trails. The exposure construction works up to every finite time. Each finite fresh excursion returns to its start and removes precisely the finite circuits meeting that start. To see the issue for an infinite trail, cut the pairings at the start as in the finite construction. An incident infinite trail has at least one infinite ray left attached there, since a vertex has only finitely many incidences. Exhausting the start would require traversing that whole ray. Thus an excursion initiated on such a trail cannot end. An infinite fresh excursion permits only finitely many visits to each vertex.

Before any exposure, departure along an incidence on an infinite ray after cutting the starting vertex precludes a return. The first step is uniform independently of the pairings. Hence $b=1$ implies that almost surely no infinite trail meets the starting vertex, and transitivity and countability imply that all components are finite. Conversely if $b<1$, the presence of some infinite trail has positive probability. Its existence is unchanged by modifying finitely many pairings. Indeed such a modification cuts only finitely many components at finitely many places, and reconnecting the pieces cannot turn an infinite ray into a union of finite circuits. The tail zero-one law therefore gives an infinite trail almost surely.

On infinitely many returns the walk visits every vertex infinitely often almost surely. At any infinitely visited vertex all incident edges are eventually used, and subsequent departures sample all neighbors infinitely often. Apply this successively over the countable connected graph. An infinite trail makes this impossible, since none of its edges is consumed by any finite excursion and an infinite excursion prevents infinite returns.

When all circuits are finite, every fresh excursion is finite. Deleting these excursions leaves simple random walk on the same graph, since they each return to their own starting vertex. On an infinite graph the repeated steps continue indefinitely because each excursion exhausts its start. On finite graphs simply continue the walk after edge cover. Fresh traversals contribute only finitely many arrivals at any fixed vertex, proving the formula.

This gives the zero-one conclusion in part (a) for even degree and the proposed equivalence on recurrent simple-walk graphs of even degree. On the example the two probabilities are zero and one quarter. Both events there fail to occur almost surely, so the example does not disprove the equivalence between the two probability-one assertions. The general odd-degree case of part (a) is outside this argument.
