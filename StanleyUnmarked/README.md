# Recovering trees without supplied marks

**Stanley’s unrestricted conjecture remains open here.** These six written proofs give sufficient conditions for the ordinary chromatic symmetric function to distinguish a tree from every other tree. All comparisons start with the ordinary invariant. No marked polynomial, vertex names or correspondence between vertices is supplied. No priority claim or Lean verification is asserted.

The [earlier two-mark theorem](../StanleyTreeMethods/TwoMarks.md) recovered a tree from a polynomial recording two indistinguishable sites. The question now is which information about those sites must actually be read. In one result the degree sums on induced subsets suffice. In another, knowing all branches at the ends of an edge suffices without knowing their allocation.

## Two examples

* Start with any tree whose degrees are one or four. Subdivide two distinct edges once or one edge twice. The resulting two vertices of degree two are detectable together. A subset’s degree sum minus its order, reduced modulo three, gives the number of these vertices it contains. [The induced-subset proof](Degrees.md) uses just subsets with one or two components.
* Start with any tree having at least two nonleaves. Choose two nonleaves anywhere. Give every other vertex the same number $p\ge2$ of additional leaf neighbors, leaving both chosen vertices unchanged. [Triangular inversion](LeafCuts.md) recovers the weighted core even though the two sites can disappear from the layer without singletons.

## Which proof applies?

| Data or structure | Result |
| --- | --- |
| [Degree sums](Degrees.md) | A two-site criterion using the generalized degree sequence alone. A subtraction removes the cases where both sites lie in the same one of two components. |
| [Leaf cuts](LeafCuts.md) | Invert the contributions of detached leaves when subset weights reveal cardinalities and numbers of bare sites. |
| [Forests without singletons](Layers.md) | Recover one bare site, two adjacent bare sites or certain separated sites when other weights have a common divisor. A bare site is a nonleaf with no leaf neighbors. |
| [Intervals between bare sites](Intervals.md) | Correct the losses from both ends of a path. A finite test can suffice even when it leaves the arrangement of the interior unresolved. |
| [One end of a central path](Ends.md) | Identifying one side through the stated layers suffices to recover the other. A separate allocation lemma works at any edge once its pooled branches are known. |
| [Missing product weights](Products.md) | Recover a product of $m$ equal-order branch factors with up to $m+1$ highest weights missing. A separate argument identifies the smaller remainder in the stated centroid classes. |

The scope matters in applying these tests. An arbitrarily chosen pair of vertices need not be recognizable from degree sums, and knowing the multiset of branch orders at an edge does not supply the rooted branches required by the allocation lemma.
