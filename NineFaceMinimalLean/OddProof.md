# A direct geometric check for the odd-support eight-cube

**Theorem.** In an eight-dimensional coloring whose red support consists of odd vertices, if every proper coordinate face has the three-face bridge property, then the full cube has that property.

An even vertex can use a short bridge to another even vertex at Hamming distance two if and only if they have a common red neighbor or use the same auxiliary direction to reach red neighbors. Two red neighbors in the latter case share an even neighbor. Red pairs at Hamming distance two always have a bridge. The graph on red centers, with edges between Hamming-distance-two centers, gives their cut connectivity in every coordinate face.

## Geodesic cases

Suppose the full cube has a bad pair. Translate it to \(0,3\). Choose one red neighbor of each endpoint. Their directions are distinct and neither is among the difference axes. Permute coordinates so the chosen parents are \(p=4\) and \(q=11\). Write additions of coordinate masks using xor.

A shortest red path from \(p\) to \(q\) uses all axes, since a proper face containing the parents needs to leave all four differing axes free and would also contain the failed pair. Its length is at least six. It is at most 20 because its \(L+1\) even-neighbor stars have size eight, consecutive stars overlap in exactly two vertices, and none of the other stars intersect. Thus \(6L+8\le128\).

The geodesic enumeration uses the following implications.

- Two separated vertices of the path at Hamming distance four have no common red middle when their separation is at least three steps. For red endpoints \(r,s\) and distinct \(a,b\) in their four difference axes, the even vertices \(r+a,s+b\) are connected inside the face spanned by the subpath. A short bridge gives a red path from \(r\) to \(s\) of length at most three. Therefore a gap of four steps or longer with distance-four endpoints must span the full cube.
- A three-step gap with distance-four endpoints uses at most one axis \(d\) outside the four difference axes. It must use that axis. Otherwise every bridge would have to use one of the absent common middles. In the spanned face \(d\) is the unique possible auxiliary direction. The twelve choices of \(a,b\) force the eight red rows \(r+a+d,s+a+d\).
- A two-step subpath has red antipodes and a red middle in a four-face. A good four-face has either two complementary red middles or at least three red middles. A proposed geodesic prefix must therefore allow such a selection. If some possible middles are absent, the rows common to all remaining allowed selections are forced red.
- Forced red rows may neither give a shorter path from the start to the current row nor connect the two parents within a proper facet. These conditions are checked by red graph reachability. Ordering first occurrences among interchangeable coordinates preserves one representative of every path.

The independent C++ and Python enumerators agree on all terminal paths and all their forced literals. The numbers of paths at red lengths 6, 7, 8, and 9 are 368, 456, 96, and 12. No retained prefix reaches depth 10. Translate the parents to \(0,15\), then identify paths under separate permutations of the four difference axes and four external axes, and under path reversal accompanied by xor with 15. This gives 32 geometric shapes. Each shape has twelve ordered choices of the directions from its parents to the even endpoints.

## Implication check

Each case records a set of red vertices and a set of absent vertices. The procedure extends those sets by four direct implications.

**Four-faces.** Translate red antipodal parents to \(0,15\) and put the two chosen blue endpoints at \(1,13\). Absence of a short bridge excludes the four possible red centers \(3,5,9,12\). The two remaining possible centers \(6,10\) are noncomplementary and either one connects the parents. Conversely, coordinate permutations are transitive on singleton middle sets and on unordered pairs of noncomplementary middles. Thus the precise bad supports have an antipodal pair plus either one middle or two noncomplementary middles. The checker independently tests this on the 256 supports in a parity class, then computes the agreeing completions of each partial pattern. It rejects an empty set of completions and retains each literal common to every completion.

**Alternative paths.** Separately exclude any candidate red row whose addition would allow a shorter path between \(p,q\), or would connect them in a proper facet. For an adjacent pair of candidate red rows do the same test for a path using both. For example, if a forced red path to a neighbor of \(u\) has length \(i\), and a forced red path from a neighbor of \(v\) to \(q\) has length \(j\), then \(u,v\) cannot both be red when \(i+j+3<L\). The corresponding rule with both path segments in a proper facet has no length restriction.

**Full pair.** The two common square middles of \(0,3\) are absent. For each auxiliary direction at most one of its two translated endpoints is red. An assignment making both red gives a short bridge and closes the case.

**Proper faces.** For two forced red parents \(r,s\) at distance four connected in a proper face, every ordered choice of distinct difference axes \(a,b\) requires a short bridge between \(r+a,s+b\). For that pair, the alternatives are the two individual common red middles and the two-red choices corresponding to auxiliary directions in the face. Remove alternatives containing an absent row or a forbidden pair. No remaining alternative closes the case. Any row required by every remaining alternative is forced red.

If these implications do not yet close a case, select an unresolved proper-face bridge. Its surviving alternatives are a disjunction already required by the hypothesis. Check each by adding its red center or centers. This is a geometric case distinction on actual short witnesses. The procedure does not branch on arbitrary color assignments.

The original 932 normalized cases all close in 4,672 tree nodes. The deepest case takes seven splits. Every split has three or four alternatives. The leaves comprise 1,464 impossible four-face patterns, 1,742 required proper bridges without a viable witness, 378 forbidden paths, and 132 short bridges for the full pair. This proves the theorem without SAT or a resolution trace.

## Replay

The source requires Python with its standard library and a C++20 compiler. First generate the terminal paths, then optionally reproduce them with the independent Python implementation. Finally run the direct implication verifier.

\[
\begin{array}{l}
\texttt{g++ -std=c++20 -O3 OddGeodesic.cpp -o OddGeodesic.exe}\\
\texttt{./OddGeodesic.exe 6 0 10000 20 | Set-Content -Encoding ascii skeletons.txt}\\
\texttt{python OddGeodesicReplay.py skeletons.txt}\\
\texttt{python OddDirect.py skeletons.txt --branch --depth 10}
\end{array}
\]

The quotient verifier checks all twelve directions for each of the 32 shapes independently of which original normalized inputs were retained. Invoke it with \(\texttt{python OddShapes.py skeletons.txt}\).

The independent-hole result follows by filling the even holes and using the classified minimal proper four- and seven-faces. See the independent-hole argument for the preservation of a bad full pair and for the possible even deletions in the seven-dimensional example.
