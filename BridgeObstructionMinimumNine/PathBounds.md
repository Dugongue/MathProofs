# Shortest-path restrictions and long bridge obstructions

## Reduction to independent holes

Write the phase of a cube vertex as its output color xor its parity. Cut edges in the output coloring are exactly edges joining equal phases. Paired ordinary exchange through distance three is equivalent to the rule that a vertex which is the unique vertex of its phase in some coordinate square is isolated in its phase graph.

Fix a phase component and restrict to its active-coordinate face. Its outer vertex boundary then consists of isolated vertices of the other phase. Indeed, suppose an axis is active in the component but the neighbor of a component vertex in that axis is missing. Along a path to an edge using the axis, take the first transition from a missing neighbor to a present one. The missing point there is the unique vertex of its phase in that square. If the transition came after an earlier step, its predecessor in the translated path would give a same-phase neighbor, contradicting isolation. Thus the original missing neighbor is isolated. In particular the outer boundary is an independent vertex set. Recolor everything outside this boundary to the component phase. The component and all its restricted-face paths are preserved. The resulting coloring has paired exchange through distance three, since the opposite phase is an independent set of holes.

If a bad pair is chosen with globally shortest connecting path among all bad pairs, every proper subpath of one such shortest path with endpoints at Hamming distance two has length at most four. Otherwise its endpoints would form a shorter bad pair. In particular two vertices separated by at least five steps along the chosen path have Hamming distance at least three, except for the full path's endpoints. At odd separation this follows from the absence of a one-edge chord.

## A four-coordinate core and exact path distances

Suppose an eight-dimensional face-minimal obstruction exists. Choose a globally shortest bad pair \(x,y\) with cut-path length \(L\), and normalize it to \(0,ab\) in phase one. Every connecting path uses all eight coordinates. The two differing axes occur positively and oddly, and the six others occur positively and evenly, so \(L\ge14\).

The first and last directions on a shortest path give retained points \(p=d\) and \(q=abe\), respectively. The missing square corners \(a,b\) are isolated holes. Hence the two directions \(d,e\) are external to \(a,b\) and are distinct, since one common direction would supply a short bridge using the shifted square. The missing translates \(e,abd\) are also isolated holes, by the active-coordinate argument. In the core face on \(D=\{a,b,d,e\}\), those four holes force all eight even vertices to have phase one. The remaining two odd vertices \(ade,bde\) must be holes. If, for example, \(ade\) were retained, the sequence \(0,d,ad,ade,abde,abe,ab\) would connect the bad endpoints within this proper face. The case \(bde\) uses \(bd\) in place of \(ad\).

Set \(u_i=p+i\), \(v_i=q+i\) for \(i\in D\). All eight points are in the distinguished component, by their edges to \(p\) and \(q\). Every pair \(u_i,v_j\) with \(i\ne j\) is at Hamming distance two and is bad. A short bridge would yield a cut path from \(p\) to \(q\) of length at most six, and from \(x\) to \(y\) of length at most eight. The center distance is exactly \(L-2\), since any shorter center path would shorten the original path. Thus each of the twelve off-matching pairs has cut distance exactly \(L\): the center path gives an upper bound \(L\), and global minimality gives the lower bound.

Let \(w_t\) be the point at index \(t\) on any shortest center path, for \(0\le t\le L-2\). Then

\[
d(u_i,w_t)=t+1,
\qquad
d(v_i,w_t)=L-1-t
\quad\text{for every }i\in D.
\]

The two center-path segments yield the upper bounds. If the first bound were strict, choose any \(j\ne i\) and append the segment from \(w_t\) to \(q\) and the edge to \(v_j\). This contradicts distance \(L\) for the off-matching pair. The second bound follows by reversing the path. In particular the center path starts and ends outside its core axes and does not visit any other core-face row. Every proper face containing \(p,q\) keeps them disconnected, because it contains the whole core, and a connection there would give one of the twelve bad pairs in a proper face.

For any extra axis \(c\notin D\), the two shifts \(u_i+c,v_j+c\) with \(i\ne j\) cannot both have phase one. Otherwise they and the shifts of the isolated middle holes give a short bridge. A phase-one translate of a core point in the distinguished component also belongs to that component by the translating edge. In contrast, the translates of the six core holes are phase one without this automatic membership conclusion.

These facts also restrict edges in the opposite phase. Translate \(p\) to zero so that the six core holes have core weight two. In high weight zero or one, every point of the opposite phase is isolated: the original six core holes are isolated, their single high translates are in phase one, and every other opposite-phase point of high weight one is adjacent to a core point in the distinguished component. A nonisolated opposite-phase point of high weight two must translate a core hole. Its two high-weight-one predecessors are in phase one, as any opposite-phase predecessor would have an opposite-phase neighbor. If its core word were a retained base point, either predecessor would join the distinguished component by a translating edge, forcing isolation of the high-weight-two point. Therefore an opposite-phase edge touching high weight two can only go up to weight three while keeping core weight two. Also, in each of the two predecessor layers, the four core corner neighbors of the weight-two word must be opposite-phase holes. Any retained corner would put the predecessor in the distinguished component. This forces both center translates in those two predecessor layers into phase one, since an opposite-phase center translate would be isolated and all its shifted core neighbors would then have phase one.

## Two exact small-distance restrictions

In a phase graph obtained by deleting independent holes, consider vertices \(x,y\) at Hamming distance \(d\) in their spanned coordinate face. An inward direction means one of the coordinates on which they differ. Let \(A\) be the available inward directions at \(x\) and \(B\) the available inward directions at \(y\).

If \(d=3\) and \(A,B\) are both nonempty, a monotone path of length three exists. Directions \(i\in A,j\in B\) with \(i\ne j\) give such a path directly. If that choice is impossible, both sets are the same singleton. Among the other directions one can choose a missing singleton and an adjacent missing co-singleton, contradicting independence of the holes. Thus a subpath with distance-three endpoints and more than three steps forces all three inward neighbors at at least one endpoint to be holes.

If \(d=4\), \(A,B\) are nonempty, and there is no monotone path, there are only two possibilities. Both inward sets are the same singleton, or both are full and all six middle-rank vertices are holes. To prove this, translate \(x\) to the empty set and let \(D\) be the coordinate difference set. A middle pair \(S\subseteq D\) meeting \(A\) and with complement meeting \(B\) would provide a monotone path, so it must be a hole. Independence then forces \(S\subseteq A\) and \(D\setminus S\subseteq B\). If \(|A|=1\), every pair formed from its one member and an outside direction forces \(B\subseteq S\). Intersecting these pairs gives the singleton claim. If \(|A|=2\), the crossing pairs force \(B\) empty. If \(|A|=3\), the crossing pairs force \(B\) to be the singleton outside \(A\), contrary to the singleton case with the endpoints exchanged. Hence the remaining possibility is \(A=B=D\), forcing all six holes. Both exceptional patterns disconnect the antipodes within their four-face. In the singleton case the available rank-one vertex contains the singleton coordinate and the available rank-three vertex omits it, and their rank-two neighbors are disjoint.

## An absolute length cap in dimension eight

In a hypothetical face-minimal obstruction on eight coordinates, select a globally shortest bad pair and let its cut-path length be \(L=2s\). All eight axes are used, so \(L\ge14\). A gap-four pair of path vertices at Hamming distance two is witnessed by a transition word \(d,a,b,d\) on three distinct axes. Repeating an axis sooner gives a repeated vertex or a one-edge chord. Starts of such folds are separated by at least three steps. Starts one step apart give the five-step word \(d,a,b,d,a\) and a one-edge chord. Starts two steps apart give the six-step word \(d,a,b,d,c,b\), with distance zero or two between its endpoints. The first case repeats a vertex, and in the second the endpoints would form a shorter bad pair. The number of folds is therefore at most \((L-1)/3\).

Take the \(s+1\) and \(s\) vertices in the two path parities, respectively, and count the edges induced by each set in its halved cube, where edges join vertices at Hamming distance two. The two counts sum to \(L\) plus the number of folds. Indeed the edges arise from gap two, folds at gap four, and the one edge between the global endpoints. No other gap gives Hamming distance two.

The adjacency operator of an eight-dimensional halved cube has degree 28 and least eigenvalue \(-4\). For a parity-cube character indexed by a set of size \(t\), summing the sign changes over all two-coordinate flips gives eigenvalue \(((8-2t)^2-8)/2\). These characters span by restriction from the full cube. Projecting the indicator of a subset of size \(u\) onto constants and their orthogonal complement gives at least \(u^2/8-2u\) induced edges, using that each parity cube has 128 vertices. Thus

\[
\frac{(s+1)^2+s^2}{8}-2(2s+1)\ \,\le\ \, L+\frac{L-1}{3}.
\]

At \(L=52\) the left side exceeds the right side, and the difference is increasing for larger \(L\). Hence \(L\le50\). This bounds the range of minimal path lengths that an exhaustive path search needs to cover; it does not exclude all lengths in the range.
