# A true count can settle competing certificates

Two tests may both supply unique witnesses on their own domains and still create two witnesses on the overlap. There is an asymmetric way to combine them. The last method need only supply the correct answer when it succeeds. Earlier methods may use that answer to decide whether they would have succeeded, **including a unique record of failure**. They need never recognize their own failures on arbitrary inputs without this information.

## 1. Union lemma

Let $h(x)$ be a polynomial-length string with a fixed encoding. For each member of a polynomial list there is a polynomial-time verifier with one valid word on its domain $D_i$ and none elsewhere. Its word gives the true $h(x)$. For every method except the last assume there is a second polynomial-time check on $(x,H)$ with the following property.

* At $H=h(x)$ there is always exactly one word passing this second check. It tells whether $x\in D_i$.
* At other $H$ no property is needed.

All verifiers and bounds are uniform in the index. Then the union has a unique verifier yielding $h(x)$. Guess the index and its valid word. From that word take $H$, require the second checks for **all earlier indices** and require their answers to be negative. Use a fixed format with unique padding. Soundness of the selected method forces the true value before the preceding checks are used. The only possible index is the first success. Conversely that index and its uniquely determined data pass.

One may use a different report at each earlier index provided it is obtained uniquely from any later successful word. A deterministic transformation suffices. Such groupings can be nested. For example, first combine methods that supply two counts. Use their union as the last method in a second union whose earlier tests require just one of the counts. The order of combination matters.

## 2. Checks that give both outcomes at the true count

Let $h$ now be an actual comparison count, zero included. The following checks supply the second check of §1. Each also has a verifier of its own success that needs no supplied count.

**Subgroup and full-order tests on positive comparisons.** For GI, given $h>0$, require a canonical source subgroup of order $h$ with the least map in its comparison coset. Since the full group has exactly order $h$, these data exist and are forced. This step uses no test excluding larger groups. Now apply any deterministic fullness criteria used by [Graphs](Graphs.md) and its cited alternatives to these data. Even when all such criteria fail, this record and the answer bits are unique under the true-count hypothesis. When $h=0$ return failure outright for these positive-only methods. For either tensor action the corresponding rule requiring the order label $h$ and its attachment uses the earlier [unique full-order result](../TensorUniqueMaxima/FullOrder.md). In both settings the [estimates at the winning record](Bounds.md) can be checked in the same way. This includes testing an upper bound on failed translations at the marker obtained from the record.

**Rank tests on a report.** For [the signed selector criterion](Pairing.md) apply the deterministic rank test at the supplied report. It always decides the bound, even on failure. At the true report this decides domain membership. For a factored report supplied as an integer use uniquely verified sorted prime factors on positives. The zero encoding is separate.

**Lists of unit cosets.** For [Cosets](Cosets.md) take the ordinary count. At the true count every required short list exists, because each class has known positive size and a representative can be checked independently. Require all these lists exactly as in that theorem, but now **report** whether any completeness test passed. Their lengths already guarantee exhaustiveness under the true-count hypothesis. If every index is too large the answer is negative with all blanks. At zero the required lists are empty and the exclusions determine the answer. This step works unchanged if the final purpose of the two-count transcript is special-linear comparison.

## 3. Simultaneous applications

**Graphs.** For a single positive comparison take all the applicable positive and signed-report checks from §2, ending with the paired graph test in [Graphs, §5](Graphs.md) filtered by positivity. Each yields the actual count. If the least actual graph map is also desired, the paired test supplies a comparison and the source group by taking the subgroup fixing the side markers and restricting generators to the source. Minimize its coset. Any success giving only the positive count can instead be supplemented with the unique table and attachment of that order as in §2. Thus a further earlier test can be the [rank condition below the least map](Pairing.md), using this same lexicographic order and only the least map as report. Its own success gives that map, and any later successful word yields it. The enlarged union gives positive decision with a unique actual map. The first-map test alone need not provide the count.

For either polarity with a count, combine the signed report test with the paired graph method, retaining the positive-only tests where they apply and omitting the first-map test. This includes zero. Filtering a common transcript by a bit predicate never multiplies the number of words.

**Tensors.** First combine the lists of unit cosets with the [directed graph of mixed pins](Tensors.md) as the last method. Both return $(h_{\rm GL},h_{\rm SL})$. Only the first must answer its own domain question given this pair, and it needs only the first entry. In particular no procedure for deciding the failure of all pin paths from a count is required. The union gives both counts, including the case $h_{\rm GL}>0$ and $h_{\rm SL}=0$.

Next fix either tensor action. Take its signed report test and the positive full-order tests of §2, with the just constructed union as last method, retaining only the specified count as the common answer. This gives an unambiguous verifier of the count on the **union** of the respective domains. Filtering by positivity gives a single verifier meeting both the EP and MNP conditions, and filtering by zero gives the corresponding negative result. Omitting the signed and full-order methods removes their earlier tensor hypotheses. No dependency of the two-count union on those stronger inputs is needed.

**Transfer between the three comparisons.** On the [graph encoding](../ReciprocalComparison/Bridge.md) one graph map gives one special-linear map and $(q-1)^2$ ordinary maps in the displayed coordinates. Thus each graph count is recoverable from either tensor count there. Conversely any graph count gives both tensor counts. On the explicit images, with recognition by reading the slices in the prescribed coordinates and rebuilding, the checks in §2 can be used across the reductions. A graph count method can reconstruct the ordinary count needed to test the unit-coset criterion, and either tensor count method can supply the value needed to test graph subgroup criteria. One can place any one of the methods requiring no preceding failure test of its own last. This is a transfer on the specified images. General ordinary and special-linear counts need not determine one another.

The lemma proves a joint sufficient condition without any upper bound on the size of the intersections of the success domains. It does not assert closure of UP under arbitrary unions, nor that these domains exhaust any of the three unrestricted comparisons.

