# Face-minimal bridge obstructions in unbounded dimension

**Theorem.** For every even \(n\ge 10\), there is a Boolean coloring on \(n\) coordinates whose two fibers satisfy ordinary delta exchange through distance three. The coloring fails the three-face bridge property and every proper coordinate face satisfies it, with reachability recomputed within that face. Consequently no absolute bound on the dimension of a face detecting a bridge failure holds under paired exchange through distance three.

The three-face bridge property requires every distance-two pair in one even-neighbor component to have an even-neighbor path in a coordinate face of dimension at most three. An even-neighbor edge joins two same-color vertices by two cube edges through a vertex of the opposite color. Thus paths of even-neighbor edges are the even steps of paths along cut edges.

## Construction

Use a four-coordinate low word \(\ell\), two single bits \(\alpha,\omega\), and a block \(v\) of \(k=n-6\) coordinates. Let the odd low words \(p=0100\) and \(q=1011\) be antipodal. The five coordinate faces below give the allowed support. Color their odd-parity vertices red and all other vertices blue.

| Face | Fixed coordinates | Free coordinates |
| --- | --- | --- |
| \(F_0\) | \(\omega=0,\ v=0^k,\ \ell=p\) | \(\alpha\) |
| \(F_1\) | \(\alpha=1,\ \omega=0,\ \ell=p\) | \(v\) |
| \(F_2\) | \(v=1^k\) | \(\alpha,\omega,\ell\) |
| \(F_3\) | \(\alpha=0,\ \omega=1,\ \ell=q\) | \(v\) |
| \(F_4\) | \(\alpha=0,\ v=0^k,\ \ell=q\) | \(\omega\) |

Two distinct red vertices at distance at most three are at distance two, and in that case the target supplies the required exchange. The blue fiber satisfies ordinary exchange at every distance. If a required first flip from blue reaches red, the target must differ in another coordinate. Flipping any such coordinate takes the red vertex to even parity, hence to blue.

All blue odd vertices are isolated in the cut graph. The red vertices in an even-neighbor component are connected by two-coordinate moves, and their even blue neighbors are the remaining vertices of the corresponding cut component. A red pair at distance two has a direct bridge through either even intermediate.

## Which even blue pairs can fail

Fix a face of the ambient cube and take even blue vertices \(x,y\) in the same cut component at distance two, without a short bridge in that face. Choose any red neighbors \(r=x+i\) and \(s=y+j\) in the face, where addition denotes a coordinate flip. The axes \(i,j\) lie outside the two axes of \(x\triangle y\), since either internal red neighbor would give a direct bridge. Moreover \(i\ne j\). A shared external axis would give a four-step alternating path using the two red neighbors and an even intermediate. Thus \(r,s\) differ on the four axes consisting of the difference axes and \(i,j\). The four-face they span contains \(x,y\) and lies in the face under consideration.

If \(r,s\) are in the same support face \(F_t\), their four-face lies in \(F_t\), so it contains all its odd-parity points as red vertices. This gives a direct bridge.

Consecutive support faces meet at one even vertex. This uses even \(k\): the junctions have low word \(p\) or \(q\), exactly one of \(\alpha,\omega\) set, and \(v\) either zero or all ones. Their free axis sets are disjoint. Relative to the junction, the supports of \(r,s\) are disjoint odd sets with total size four. Name the parents \(a,bcd\) after translating to the junction and possibly interchanging \(r,s\). The four-face contains red points \(a,b,c,d,bcd\). If \(i=a\), then \(x\) is the junction and \(y\) is a pair from \(\{b,c,d\}\), so one of its singletons is a common red neighbor. If \(i,j\in\{b,c,d\}\), singleton \(i\) is a common red neighbor. If \(j=a\) and \(i\in\{b,c,d\}\), external axis \(a\) shifts \(x,y\) to red singleton \(i\) and red triple \(bcd\). This gives a short bridge. All these witnesses use only the four axes of \(r\triangle s\).

For nonconsecutive faces the only distances at most four that can occur are as follows.

- Between \(F_0,F_4\), the distance-four parents are the unique red vertices of these two faces. Their high bits are all zero and their low words are \(p,q\).
- Between \(F_0,F_2\) or \(F_4,F_2\), the forced difference in \(v\) has size \(k\). When \(k>4\) there are no such parent pairs. When \(k=4\), distance four requires the parents to agree in \(\alpha,\omega,\ell\). For \(F_0,F_2\), this means \(\alpha=\omega=0,\ell=p\) at both parents. The two even endpoints then have those same fixed bits and low word, with \(v\) of weights one and three. If \(\alpha\) is free in the chosen face, flipping it gives a red \(F_1\)-neighbor at both endpoints, hence a short bridge. If \(\alpha\) is fixed at zero, \(F_1\) is absent. The sole red \(F_0\)-vertex has no red neighbor by a two-coordinate move in any other support face, so the two parents cannot be connected. The \(F_4,F_2\) case follows by switching \(\alpha,\omega\) and \(p,q\).

The remaining nonconsecutive pairs differ in all four low axes and in at least one of \(\alpha,\omega\). Thus any failed bridge must have the bottom two red vertices, one from \(F_0\) and one from \(F_4\), as its red parents.

## The necessary face is the whole cube

There is no two-coordinate red edge between nonconsecutive support faces, even at \(k=4\). Connecting the two bottom red parents must therefore visit \(F_1,F_2,F_3\) in order. A coordinate face containing such a path must free \(\alpha\) to meet \(F_1\), every axis of \(v\) to meet \(F_2\), and \(\omega\) to meet \(F_3\), since both parents have these bits zero. It also frees all four low axes because the parents have antipodal low words. This proves that every proper face has the bridge property.

In the whole cube, the odd-parity vertices of each \(F_t\) are connected by two-coordinate red moves. At each junction, choose one red cube neighbor in each support face, which is possible because each face has a free coordinate. The chosen pair gives a red two-coordinate edge across the even junction. Thus the two bottom parents lie in a single cut component.

Take \(x,y\) with high bits all zero and low words \(0000,0011\), respectively. Their unique red neighbors are the two bottom parents. Those neighbors use different low axes outside the two difference axes of \(x,y\). Thus \(x,y\) have no direct bridge and no short bridge using one extra axis, yet are connected in the full cube. The same argument gives 12 bad pairs in total, by choosing distinct axes for the two blue neighbors of the antipodal red parents.

## Exact check in dimension ten

The standalone checker evaluates both distance-three exchange axioms directly on all three-faces. It visits all free-axis masks and all pinned assignments with red vertices, since a face without red has no cut edges. It tests red connectivity by two-coordinate edges and then checks every pair of the even blue neighbors at distance two. Faces of dimension at most three automatically satisfy the bridge property. [Independent verifier](EvenBridgeSource.md)

| Dimension | Faces | Faces containing red | Failed pairs |
| ---: | ---: | ---: | ---: |
| 4 | 13,440 | 5,159 | 0 |
| 5 | 8,064 | 4,386 | 0 |
| 6 | 3,360 | 2,468 | 0 |
| 7 | 960 | 876 | 0 |
| 8 | 180 | 180 | 0 |
| 9 | 20 | 20 | 0 |
| 10 | 1 | 1 | 12 |
