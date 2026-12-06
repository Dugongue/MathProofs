# Reverse mathematics of countable Whitehead extension on a fixed sphere

The finite Manin/Lens constructions use Whitehead-product obstructions to turn integral pairings into extension problems. Here even the signs of degree-one or degree-minus-one choices give separate compactness and canonization thresholds. The target is the fixed \(S^2\). The source pairs have dimension four and admit locally finite CW models. The formulation is by **cellwise finite PL certificates**: for each source cell give a compatible finite subdivision and a PL map, with the boundary data fixed. No conversion of an arbitrary continuous map on an infinite complex into a global simplicial approximation is assumed.

## 1. Fixed finite attachment pieces

Let the spine contain a ray with vertices indexed by the paired variables. For each observed pair include a private edge between its two spine vertices. At each vertex \(v\) attach a variable \(2\)-sphere \(V_v\) and an anchor \(2\)-sphere \(A_v\). In the prescribed subcomplex include the entire spine and every anchor sphere. The given target map sends the spine to the basepoint and sends each anchor by the fixed degree-one map.

Attach the following \(4\)-cells, using based Whitehead products and the fixed spine edge to move the basepoint for a paired sphere. Write \(\iota_S\) for the inclusion of a named sphere. Signs on maps, or sums and differences of maps from a \(3\)-sphere, use the usual reflection and pinch representatives.

- At each vertex attach by \([\iota_{V_v},\iota_{V_v}]-[\iota_{A_v},\iota_{A_v}]\).
- On a pair \(v,w\) of label \(b\in\{-1,1\}\), attach by \([\iota_{V_v},\iota_{V_w}]-b[\iota_{A_v},\iota_{A_v}]\), using its private edge.
- At a vertex pinned to \(+1\) attach by \([\iota_{V_v},\iota_{A_v}]-[\iota_{A_v},\iota_{A_v}]\).

There are finitely many PL attachment templates, and in a matching every vertex is incident to finitely many of them, with a fixed upper bound. If needed, use the mapping-cylinder subdivision of each attachment to give a locally finite simplicial presentation. All maps on a shared finite interface are taken with the same fixed subdivision. The presence or absence of a remote attachment is decided by the edge code, without requiring complete neighbourhood lists.

## 2. Degree calculation and the finite proof library

If a cellwise extension has degree \(d_v\) on \(V_v\), applying its \(2\)-skeleton values to each attaching map gives Hopf invariants respectively
\[
 2(d_v^2-1),\qquad 2(d_vd_w-b),\qquad 2(d_v-1).
\]
To see the coefficient, the attaching map of the top cell in \(S^2\times S^2\) is the mixed Whitehead product. A class of degrees \(a,b\) has cup square \(2ab\) on that top cell. Folding the two spheres gives the square product case. Pinch addition of attaching maps adds the top-cell evaluations. A map that fills the attaching sphere gives zero evaluation, because its cup square pulls back from \(H^4(S^2)=0\). Thus every extension induces a satisfying sign assignment. Only finite simplicial cochains and finite integer degrees are read out. These are finite algebraic calculations in the base system. [Manin and Weinberger on Whitehead pairing obstructions](https://arxiv.org/abs/2007.10632)

Conversely choose fixed based PL maps of degrees \(+1,-1\) on \(S^2\). For each of the finitely many attachment types and allowed sign choices, the induced attaching map into the target is nullhomotopic, by bilinearity of the Whitehead product and equality of the indicated coefficients as multiples of \([\iota,\iota]\). Fix once and for all a finite PL filling of each such map, by relative simplicial approximation of a nullhomotopy. These finitely many certificates are constants independent of the source instance. A satisfying sign set assigns the corresponding fixed PL map to each sphere and the appropriate library filling to each \(4\)-cell. Their boundary maps agree by the way the library is indexed. This gives a single cellwise extension code with base-theory recursive comprehension. The argument uses the finite library and finite cup-product identities, rather than an infinite choice of nullhomotopies.

## 3. Exact reversals

Over \(\mathsf{RCA}_0\), finite-to-infinite extension for these source pairs is equivalent to \(\mathsf{WKL}_0\), even when the variable pairing graph is a matching. The finite hypotheses hold for all finite pieces precisely when the sign constraints are finitely satisfiable. Weak König's lemma produces the sign set and the library gives the extension. In reverse, apply the construction to the disjoint c.e. separation matching and read degrees from the extension. The same proof works if one asks only for a degree-labelled extension certificate, with a library token at each cell.

Choosing an extension whose variable degree signs are lexicographically least is equivalent to \(\mathsf{ACA}_0\). Arithmetical comprehension selects the least sign tuple and the finite library realizes it. For the reverse implication use the range-of-an-injection matching with only positive labels. An explicit all-positive PL extension is already given. Any unobserved variable can be reversed independently, so the canonical signs compute the range. Thus the higher strength is present even with an extension supplied and all non-anchor components of the observation graph of size at most two. [Signed pairing reductions](CompactPairingsAndGeometry.md)
