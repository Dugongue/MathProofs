# Four-dimensional obstruction catalogue

A vertex is identified with its binary mask. A **four-face** fixes all but four input coordinates. All exchange and bridge tests on it are performed in the restricted coloring and its own cut components. Equivalence permits coordinate permutations, coordinate bit flips, and swapping the two colors.

Of the 65,536 labeled four-cube colorings, 1,816 satisfy exchange through distance three in both fibers. These form 29 equivalence classes. Exactly four classes fail either component property.

| Smaller fiber, one representative | Labeled colorings in orbit | Even exchange failure | Three-face bridge failure |
|---|---:|---|---|
| $\{1,7,8\}$ | 96 | Smaller fiber | Larger fiber |
| $\{1,2,7,8\}$ | 192 | Smaller fiber | Larger fiber |
| $\{1,2,4,7,8\}$ | 128 | Smaller fiber | |
| $\{0,1,2,4,7,8\}$ | 128 | Smaller fiber | |

The first representative is equivalent to $\{0,6,15\}$ by translation by a cube vertex and permuting coordinates. Every three-dimensional restriction satisfies both properties under the distance-three hypothesis. The table therefore classifies the four face-minimal obstructions for even exchange via the localization theorem. It also classifies the minimal obstructions to the conjunction of even exchange and the three-face bridge. For the bridge tested alone, two four-dimensional classes fail, and there are additional face-minimal obstructions in larger dimension. [Localization](Localization.md) · [Seven-dimensional example](BridgeSeven.md)

## Details of the exhaustive classification

Both ordinary exchange axioms are automatic for endpoint distance at most two. The first check tests all pairs at distance three. It compares explicit feasible-candidate checks with forbidden color masks. Reachability and the two failure tests are computed twice. The first implementation uses cut paths and the characterization of a short move as a two-edge witness or a four-edge detour via a third axis. The second builds the even-neighbor graph directly, computes transitive closure, and uses the graphs of all three-faces for the bridge test. All classifications agree. As a check on the orbit partition the program also counts its orbits by Burnside's lemma. [Executable catalogue](CensusSource.md)

The four-cube count also exactly distinguishes full exchange. Of the 1,816 colorings, 1,256 satisfy both full exchange axioms. Another 16 have both component properties even though one ordinary exchange fails at distance four. These 16 are precisely one antipodal minority pair up to output colors. The other 544 comprise the four listed obstruction orbits.

## Minimum minority size in arbitrary dimension

Even exchange and the bridge both hold when the smaller fiber has at most two vertices. Any global failure exposes a four-face with bad even exchange, and the table requires at least three minority vertices on that face. If the entire smaller fiber has size three and either property fails, all three of its vertices must be in a single four-face and form the first representative there. Pinning all other coordinates to that face exhibits both failures. For the global geometry, the smaller-fiber path still fails the same exchange, and cut edges leaving that four-face can only go through blue leaves of its three minority vertices. Such leaves add no new routes between the original blue endpoints in any three-face. Thus, for both failure types, the minimum minority support in any dimension at least four is three, with one cube-symmetry class after allowing fixed extra coordinates.

