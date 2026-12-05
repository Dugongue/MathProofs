# Proof of the proper-face property

Let \(x,y\) be a blue distance-two pair connected in a proper face. Each edge on its blue trace uses a red intermediate vertex. Successive red intermediates share a blue vertex and are equal or at Hamming distance two. The formal conversion produces red parents \(p=x+i\) and \(q=y+j\) connected by a red trace in the same face.

If either parent direction lies in the difference of \(x,y\), a common red neighbor gives a direct bridge. If the parent directions coincide, the two red parents supply a shared helper. Because red vertices all have odd parity, the translated middle of that bridge is blue and lies in the face.

It remains that the parent directions are distinct and both are outside the endpoint difference. In this case \(p,q\) differ on four coordinates, including the two parent directions. Their spanned face lies in the given proper face. The finite certificate then gives one of three alternatives.

1. A common red helper belongs to the parent span, so it is free in the given face.
2. An available common helper comes with a separator in the facet that pins it. If it is free in the given face it gives a bridge. Otherwise the separator forbids the red path.
3. There is a separator along every coordinate outside the parent span. Since the given face is proper, at least one of these coordinates is pinned, so its separator forbids the red path.

For each of the 22 separator cases, the checker verifies that the selected side contains \(p\), excludes \(q\), and is closed under distance-two red steps with the coordinate pinned. Closure rules out a path in that facet and in every contained face through \(p\). The list contains both orientations of the pair, so the proof does not need any symmetry assumption about the starting vertex. The finite classification is also checked in Lean. It uses the exact 48-point support, checks all distance-four red parent pairs and ordered choices of incident directions, and validates the three alternatives above.

For red endpoints in the same face, the odd-parity red support gives a direct bridge for every distance-two pair. The two theorems combine with the local exchange hypotheses and the explicit global failure to give the face-minimal nine-dimensional witness. [Lean source](FormalProof.md)
