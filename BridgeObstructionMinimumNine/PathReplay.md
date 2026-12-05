# Independent replay by shortest paths

The one-parity and eight opposite-edge branches already suffice for the theorem. The shortest-path enumeration below independently checks the case with a nonisolated opposite phase.

The C++ enumerator starts with the core and endpoint labels and generates a shortest globally failing cut path. It only considers paths of lengths 14 through 50, using the proved bound. Holding the first and last core directions fixed, the two difference axes and the four outside axes can be ordered by first use. These symmetries remove duplicate labelings without removing a possible shortest path.

Every prefix is simple and chordless. A proper subpath with distance-two endpoints and at least six edges would itself be a shorter bad pair. Distance-two endpoints four edges apart force their common neighbors to be isolated holes. An isolated hole forces every adjacent vertex into phase one. Distance-three and distance-four restrictions are described in the shortest-path bound note. The port distances of the four-coordinate core give more such constraints.

All 4-faces must be bridge-good. The program enumerates the 1,528 allowed complete phase tables in four coordinates and precomputes their compatible partially assigned tables. It rejects a new forced label when it leaves a four-face with no completion. It also rejects a prefix if the forced positive vertices already give a shorter path between the core ports, or if the remaining allowed rows cannot connect the prefix to the final exit. For the latter test, future rows must avoid earlier path chords and long distance-two subpaths.

Since the remaining case has an opposite-phase edge, that edge must have distance at least three from every row of the witness path and from its positive core. The program maintains the set of still-possible opposite edges. This is a geometric necessary condition. It leaves 64,360 forced assignments after rejecting candidates with a forced proper-facet connection between core ports. The surviving length counts are 9,164 at length 14, 17,252 at 16, 8,536 at 18, 27,752 at 20, and 1,656 at 22. No longer candidate survived.

The SAT replay imposes all paired distance-three exchanges, the four-face bridge constraints, and separator variables in all six facets containing the chosen failed pair. For a model with a bad pair in a proper facet, an additional clause forces either a phase change along its displayed path or a short bridge for that pair. Every refinement is necessary for any coloring with all proper faces bridge-good. All 64,360 cases returned unsatisfiable, with no undecided case.

Save the code from the accompanying source files under their stated names next to one another. The Python scripts use python-sat. Build and replay with a C++20 compiler and Python.

~~~text
g++ -O3 -std=c++20 ShortestBadPath.cpp -o ShortestBadPath
python CheckMinimalPaths.py --seconds 900 --save mixed-path-result.json --stream ./ShortestBadPath 14 50 --local --core --opposite-edge
~~~

For the separate length-18 census, build CanonicalPath.cpp with the same flags. In place of the final stream arguments, use one of the following five lines. For the variant with occurrence counts split over a difference axis and an external axis, the prefix of 3,895,675 assignments can be followed by a replay with the additional enumerator arguments shown last.

~~~text
--stream ./CanonicalPath 8 0 0 --prune
--stream ./CanonicalPath 8 0 1 --prune
--stream ./CanonicalPath 8 0 2 --prune
--stream ./CanonicalPath 8 2 2 --prune
--stream ./CanonicalPath 8 2 3 --prune
--skip-out 3895675
~~~

The checker reports a complete scan only after enumerator exhaustion. A time or conflict budget exit leaves the corresponding assignments undecided.
