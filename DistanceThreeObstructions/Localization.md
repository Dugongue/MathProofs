# Four-face localization for component even exchange

Work with Boolean colorings whose two output fibers satisfy ordinary delta-matroid exchange for pairs at distance at most three. A face means a coordinate restriction obtained by fixing bits. All graphs on a face are computed from the restricted coloring.

**Theorem.** If every four-dimensional face has even delta-matroid components in both colors, the entire cube has both even delta-matroid components and the three-face bridge property in both colors. Consequently every failure of either component property contains a four-face with a failure of even exchange. The face need not have a bridge failure.

## The four-face input

The four-cube catalogue gives the following finite implication. A coloring with both distance-three exchange axioms and even components either satisfies both full exchange axioms, or one color consists of exactly two antipodal points. This implication is certified by the catalogue's exhaustive comparison of full exchange and even components. In particular an exchange call at distance four is valid whenever one can exhibit a third vertex of the endpoints' color in the four-face they span. [Four-cube catalogue](Catalogue.md)

Write a tuple as its set of flipped coordinates from a chosen starting point. Concatenated letters denote a set. Call a move short when its endpoints are at distance two and some alternating cut path joins them on at most three coordinates. A cut path alternates output colors along single-coordinate cube edges. Short moves generate the same components as the original even-neighbor graph. They have either a two-edge direct witness, or a four-edge witness using a helper coordinate first and last. In the latter case, if the base square is monochromatic, the translated endpoints have the opposite color and at least one translated middle vertex has the base color. This is exact because the two unused corners of the base square have cut degree at most one in the witnessing face.

## Overlapping moves can be contracted

For distinct endpoints normalize two overlapping moves to red vertices $\varnothing,ac,ab$. The shared coordinate is $c$. If either $a$ or $b$ is blue, there is a direct short move between the endpoints. Thus assume both are red. If both given moves are direct, the concatenated path is already in the face on $a,b,c$.

Suppose exactly one is direct. Reverse endpoints if necessary so that $\varnothing\to ac$ is direct. Then $c$ is blue. If $abc$ is blue the outer pair has a short move via helper $c$. Otherwise $abc$ is red. The second move has a helper $e$ and gives blue $ace,abe$. The helper is distinct from $a,b,c$: it is outside $b,c$ by definition, and $e=a$ would require blue $b$. Apply blue exchange from $abe$ towards $c$ in coordinate $e$. The four-face contains blue $ace$ in addition to the endpoints, so exchange applies. Its candidates $ab,b,a,abc$ are all red, a contradiction.

Suppose both moves are indirect, with helpers $d,e$ outside $a,b,c$. The first gives blue $d,acd$ and a red middle $ad$ or $cd$. In the second alternative, red exchange from $a$ towards $cd$ in direction $d$ forces $ad$ red, since $d,acd$ are blue. The second helper gives blue $ace,abe$. If $e=d$, then $abd$ is blue and the short move via $d$ works. Otherwise it suffices again to force blue $abd$.

Assume $abd$ red. The exchange call from blue $abe$ towards blue $d$ in coordinate $e$ has only red candidates $ab,b,a,abd$. Hence in their four-face on $a,b,d,e$ the only blue vertices are $d,abe$. In particular $ae,ad,ade,de,bde,e$ are red. There is an original even-neighbor path $d,acd,ace,abe$ in blue, through red intermediates $ad,ac,ae$. In the face on $a,c,d,e$ the path $d,acd,ace$ and local even exchange in direction $e$ force $cde$ blue, since the other candidates are $ade,e$. In the face on $b,c,d,e$ with $a$ fixed to one, the path $abe,ace,acd$ and even exchange in direction $d$ force $abcde$ blue, since the other candidates are $ade,abd$. Now blue exchange from $cde$ towards $abe$ in direction $c$ takes place in the face on $a,b,c,d$ with $e$ fixed. The third blue vertex $abcde$ guarantees that exchange applies there. Its candidates $de,ade,bde,e$ are all red. This contradiction proves that $abd$ is blue and contraction is possible.

Identical changed pairs return to the starting vertex and can be deleted.

## Completion by a six-face lemma

The exact normalized checker verifies the following implication on every cube of dimension at most six: if both fibers obey exchange through distance three and all its four-faces have even components, then that cube has even components and short witnesses for every distance-two pair in a component. It checks all labeled cases through dimension five and uses cube symmetries on one splitting facet in dimension six. This gives a direct independent proof of localization, including disjoint replacement, without relying on any hypothesis about active-direction reachability from distance-three exchange. [Six-face check](SixFaceCheck.md)

For two successive short moves, their witnessing faces have at most three free coordinates apiece. They share a vertex, so together they lie in a face on at most six coordinates. For an overlap, apply the bridge in that face to contract the endpoint pair. For disjoint moves, apply even exchange in that face at the requested coordinate and then its bridge property to both replacement moves. Both new short witnesses lift to the original cube.

Take a shortest short-move walk between vertices in one component. Adjacent moves have disjoint changed pairs by contraction. Slide the later of two repeated coordinates left across intervening disjoint moves until adjacent to its earlier occurrence. All replacements preserve the length. The resulting overlap contradicts shortestness. Hence all coordinates change exactly once or zero times according to the endpoint difference. Move any requested differing coordinate to the first step to prove even exchange. A shortest walk for a distance-two pair has one step, which gives the bridge.

## A sufficient condition for bridge localization alone

Suppose every four-face has the bridge property. If every distance-four pair in a cut component has a cut path of length four, the full cube has the bridge property. Indeed, take a connected distance-two pair with no short bridge. Its two middle vertices in the base square are isolated in the opposite phase by the active-axis argument. Thus the first and last cut directions on a connecting path are external and distinct. The immediate neighbors along those directions differ in precisely four axes. A cut path of length four between them stays in their four-face. Adding the first and last edges gives a bridge failure in that four-face, a contradiction. [Active-axis argument](SevenClassification.md)

