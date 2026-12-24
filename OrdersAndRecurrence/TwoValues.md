# A single discontinuity and the order of arithmetic

Let $`X`$ be countably infinite and $`L=\mathcal P(X)`$, with inclusion and the product topology on $`2^X`$. Consider the semigroup of monotone self-maps of $`L`$ taking **at most two values**. Constants are included. Vary the regularity allowed, and keep only composition in the first-order language.

**Theorem 1.** The following are computable many-one equivalences of sets of true sentences, with full semantics at the higher types. Third-order arithmetic uses numbers, sets of numbers and sets of sets of numbers.

| Allowed maps | First-order theory |
| --- | --- |
| Continuous | True arithmetic |
| Continuous off a fixed point $`D`$, finite or cofinite | True arithmetic |
| Continuous off a fixed infinite coinfinite $`D`$ | True second-order arithmetic |
| At most one discontinuity per map | True second-order arithmetic |
| Baire class one, or Borel | True second-order arithmetic |
| Inverse images of open sets have the Baire property | True third-order arithmetic |
| Arbitrary | True third-order arithmetic |

In the third row one extra map suffices. There is a single two-valued idempotent $`g`$ such that adjoining $`g`$ to the continuous semigroup and closing under composition already gives the indicated equivalence. For a fixed $`D`$ only its finite size, finite cosize or infinite coinfinite status matters. The point is unnamed.

In every row for the full stated class the equivalence survives a second restriction. Keep just the idempotents and only the two binary relations

```math
ef=f,\qquad ef=e \qquad (ef=e\circ f).
```

For the one-extra-map variant the same holds for the idempotents of the generated semigroup. The final two rows, including the higher cardinal version, are proved in [Hereditary sets](Hereditary.md).

## Reading tests from the algebra

The composition of two such maps is constant or has exactly the kernel partition of its right factor. Thus the listed classes are closed under composition. The values of every nonconstant map form a comparable pair, by applying monotonicity at the bottom and top of $`L`$. Its two fibres are a lower set and an upper set. Call the partition a cut.

In the semigroup constants are the left zeros and hence give the points of $`L`$. Idempotents are definable. We give the recovery using just the two relations on idempotents. The first says that the image of $`f`$ is contained in the image of $`e`$, the second that the kernel of $`f`$ is contained in the kernel of $`e`$. These equivalences follow since an idempotent fixes precisely its image. Minimal images are the constants. Thus we can speak of points, of membership in images and of equality of kernels.

Two points are comparable exactly when they occur together in an image. For distinct comparable points choose a coordinate distinguishing them and output the lower or upper point according to its bit. This is a continuous idempotent. The two endpoints are the only points comparable with every point. Choose one as top. For each available nontrivial idempotent kernel, a point $`x`$ different from top is in the cell opposite top precisely when an idempotent with that kernel has image $`\{x,\mathrm{top}\}`$. Indeed the two values must belong to different cells, and conversely assigning those values to their respective cells is monotone with the same regularity. This recoding is available even in the generated semigroup by postcomposition with a continuous two-value map distinguishing the original outputs. Thus both cells are definable.

Oriented inclusion is now recovered by requiring every top cell containing the first point to contain the second. Single-coordinate tests suffice to separate failed comparisons. Choosing the other endpoint reverses the order and exchanges the roles of presence and absence of a coordinate. All constructions can be translated using the Boolean complement in that orientation. One may existentially choose the orientation for the lower bounds. The coding conditions below force the intended arithmetic in every successful interpretation.

In particular points represent all subsets of the set of atoms. Any available nontrivial monotone Boolean test can be read as a cut, by giving it bottom and top as outputs. Constant tests can be handled separately.

## Finite supports and arithmetic

For continuous maps each cut depends on finitely many coordinates by compactness. Finite points $`a`$ are definable by asking that the principal upper set of $`a`$ be an available test, allowing the constant case. For continuity off finite or cofinite $`D`$ use the following refined test. Require that principal upper sets be available for **every** subpoint of $`a`$. This works for both orientations. If $`a`$ were infinite it would have an infinite coinfinite subset $`b`$. The characteristic function of the principal upper set of $`b`$ is discontinuous at every superset of $`b`$, since a basic neighborhood can omit a required bit. There is more than one such point.

On disjoint finite sets of atoms we can quantify arbitrary bipartite graphs. Read a cut on joins of two atoms, one from each set. Every graph is realized by the finite disjunction of the conjunctions corresponding to its edges. Likewise we can quantify ternary relations on three disjoint finite sets. Perfect matching therefore compares finite sizes, using a fresh disjoint copy to compare overlapping sets. Disjoint union gives addition and a bijection of the third set with the product of the first two gives multiplication. These are first-order conditions on points and cuts. Quotienting by equicardinality interprets ordinary arithmetic.

For the converse, first consider a cut continuous off a finite $`D`$. If it is discontinuous there, its upper cell omits $`D`$, since containing $`D`$ would give an open neighborhood by monotonicity. Every proper superset $`Y`$ of $`D`$ belongs to the upper cell. Indeed union with $`Y`$ sends positive points converging to $`D`$ to positive points converging to $`Y`$, where the test is continuous. Outside the clopen principal upper set of $`D`$ the test is continuous on a compact set and uses finite support. Thus the cut is given by finite data together with equality to $`D`$. Complementation gives the dual description for cofinite $`D`$.

Here are explicit details for the arithmetic upper translation, since the constant maps themselves form an uncountable family. At a finite tuple of map parameters record their finite supports, cut tables, the finite exceptional set or its finite complement when applicable, and the two output subsets per map. Distinguish the finitely many support atoms individually. On all remaining atoms keep the sizes in $`\mathbb N\cup\{\infty\}`$ of the finitely many Boolean cells of the output subsets. This is a complete orbit description under permutations fixing the named finite data, up to renaming the support atoms. When adding a map, choose new distinct support atoms from the cells and split the remaining cell counts according to its two outputs. The only consistency conditions are the indicated finite subtractions and sums, with any infinite cell split having at least one infinite part. Every such extension is realizable. For fixed $`D`$ start with its finite side distinguished.

Monotonicity and equality of the coded cuts are arithmetic tests. For example the input subsets in an inclusion test can be represented by their bits on the finite supports and whether the remainder is empty, full or mixed, with inclusion checked by cell counts. Values of cuts on named outputs and equality of outputs are read from the same records. Composition either collapses the outputs or retains the right cut, so atomic formulas and the idempotent restriction are decided on records. Translating quantification by arithmetic quantification over their extensions gives the first two upper bounds.

## One exceptional point

Write $`D=\{d_0,d_1,\ldots\}`$ and $`X\setminus D=\{e_0,e_1,\ldots\}`$ without repetitions. Consider the monotone test

```math
U(Y)\quad\Longleftrightarrow\quad
\exists j\ \big(e_j\in Y\ \land\ \{d_i:i<j\}\subseteq Y\big).
```

This is open. If any $`d_i`$ is absent, only $`j\le i`$ need be tested locally. If all are present and some $`e_j`$ occurs, the test is locally true. At $`D`$ it is false but arbitrarily close points pass. Thus its unique discontinuity is $`D`$. Let $`g`$ output bottom and top according to $`U`$.

Evaluate this cut at $`(D\setminus\{d_i\})\cup\{e_j\}`$. The answer is one exactly for $`j\le i`$. Hence inclusion of the row neighborhoods gives the usual order of the $`d_i`$. This explanation used names, but the sentence translation needs none. Quantify a point and a cut for which the induced comparison on atoms of the point is a discrete linear order with a least element, no greatest element, and a predecessor at every nonleast element. Require every nonempty subset to have a least element. This last condition is first-order here because all subsets occur as points. These axioms force order type $`\omega`$. Each initial segment below an element is finite. The matching and product tests above on such segments give addition and multiplication of their lengths. If auxiliary finite copies are needed, require a bijection to the given segment, which itself forces finiteness. The entire powerset of this copy of the naturals is present. Thus full second-order arithmetic is interpreted.

For the upper bound for Borel maps use real codes for Borel cuts and the two output subsets. Validity of a well-founded Borel code, membership by a consistent truth assignment on its construction tree, monotonicity, equality and composition are all expressible in second-order arithmetic. For Baire class one one can instead quantify sequences of continuous binary tests converging pointwise, since a separating output coordinate reads the cut. Continuity away from a specified point or away from at most one point is expressed by basic neighborhoods. Take $`D`$ to be the even numbers for the infinite coinfinite case by permutation. Every binary test continuous off one point is Borel, by restricting to its open complement and then adding at most a singleton. The single extra test above belongs even to Baire class one, since its open upper cell is an increasing union of clopen finite subtests. The generated semigroup uses finite compositions with the displayed computably described cut. All upper translations also apply to the idempotent structures. $`\square`$
