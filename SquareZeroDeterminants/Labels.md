# Large flag layers carried by lists of vectors

We extend [Determinants from small flag layers with arbitrary stabilizers](Decompositions.md) to unbounded layer dimensions. A polynomial spanning list suffices on an unmeasured layer. In characteristic two it also suffices on a measured layer when the dimension of the relation space is logarithmic. No bound is imposed on the group permuting the list.

## 1. Hypotheses

Use the fixed finite field $K=\mathbf F_q$, bounded tensor order, source markings, flags, candidate lists of step images and good marking hypothesis of Theorem 2 of the linked note. Write $N$ for input length. Call a space measured when its determinant occurs in the prescriptions. On any layer $E_i$ we may retain the original logarithmic dimension hypothesis. The following alternative is allowed.

* In the source quotient supply a polynomial-size spanning list $(v_a)_{a\in I_i}$ of distinct vectors. For every nested candidate pair for this layer supply such a list $(v'_a)_{a\in I_i}$ in its quotient. Use the same index set, with any ordering fixed once per pair.
* Every ordinary marked comparison must carry the source list **as a set** to the list at the actual adjacent pair. It need not respect the ordering. No compatibility is required between lists at different candidate pairs.
* On an unmeasured space there is no further condition. On a measured space using this alternative require characteristic two and $|I_i|-\dim E_i=O(\log N)$.

The transport hypothesis is substantive. Equal cardinality and spanning alone do not imply it. It is enough on unmeasured layers to have transported lists of distinct spanning lines, by using all their nonzero vectors. One can also include a list as part of the ordinary input when its preservation is required. The auxiliary coordinate algebra of its labels then has a transported basis and is itself eligible as one unmeasured layer.

**Theorem.** With these alternatives the same deterministic polynomial-time many-one reduction to one ordinary three-tensor comparison over $K$ holds, including simultaneous product prescriptions.

## 2. Sharing permutations across different candidate configurations

Use Sections 2–3 of the linked note. On a layer using the alternative, replace the shared external linear map by **one permutation** $\pi_i$ between two copies of the abstract set $I_i$. Do not attach vectors to these external copies.

Inside each slot attach the vector list in the actual quotient of that slot, by the linear map from the label coordinate algebra taking the primitive coordinate indicators to the listed vectors. The permutation between slot labels is therefore exactly the one induced by an allowed quotient comparison. In the exchange test use triples consisting of the slot, one of its list labels and one external label. Use equality of indices in the fixed enumerations to place the independent decorations. As in the linked note, if another candidate succeeds the decoration is released. Otherwise the swap is forced and the forward comparison must induce $\pi_i$ on the list. Its inverse serves for the backward comparison.

A true comparison therefore gives consistent external permutations in every required test. Indeed the enumeration at its actual adjacent pair is fixed independently of the set of layers tested alongside it. On a good nonempty branch there is a unique actual pair per layer. The singleton exchange at that pair witnesses a linear isomorphism $x_i$ sending every $v_a$ to $v'_{\pi_i(a)}$. Spanning makes this map unique. All short joint exchanges involving layer $i$ must consequently realize the *same linear map*. This proves the local realization condition (1) of the linked note, even though the construction never put a vector configuration on the external set.

## 3. The measured case

For a measured layer of the new kind let
$$
 T:K^{I_i}\longrightarrow E_i,\qquad e_a\longmapsto v_a,\qquad R=\ker T .
$$
Use primes for the data at a candidate target pair. Use the quotient frames already fixed for the determinant formula of the linked note. In standard coordinates on $K^{I_i}$ let $P$ be the matrix whose columns are a basis of $R$ followed by lifts of the chosen quotient basis through $T$. Use the analogous convention for $P'$.

A forward comparison on the lists has permutation matrix $M$ on $K^{I_i}$, with restriction matrix $B$ on the relations and induced quotient matrix $x_i$. In characteristic two
$$
 1=\det M=\frac{\det P'}{\det P}\det B\det x_i,\qquad
 \det x_i=\frac{\det P}{\det P'}(\det B)^{-1}.                      \tag{1}
$$

To tie this scalar to an external variable, put the relation space and its inclusion inside each slot. Form the dual of its top exterior line, with generator $u$ dual to the wedge of the chosen relation basis. For zero relations use the unit line. Label the nonzero vectors of this line by $t\in K^\times$ via
$$
                           t\longmapsto t\,(\det P)u
$$
and analogously at the target. These are enumerations of the vectors, without an individually marked generator. By (1) the forward map on these indices is multiplication by $\det x_i$.

Use another external label set $K^\times$ with its translations named, once per such layer. It carries a single multiplier. Apply the same equality-of-indices exchange decoration to this label set and the slot line labels, with exactly the same slots and the same release test as for the spanning list. On an active exchange the multiplier is forced to be $\det x_i$. On a released exchange it is unrestricted. The extra exterior algebra has polynomial dimension by the bound on $\dim R$.

We now have every needed layer determinant as a translation, so Sections 4–5 of the linked note apply unchanged, including calibration by the ambient flag frames. On a good branch the short joint comparisons give the maps used in Lemma 1 there. That lemma provides one comparison with the required determinant tuple. In the other direction a genuine comparison supplies every required multiplier and permutation, including on branches with several successful assignments. All additional label sets and decorations have polynomial size. This proves the theorem.

## 4. One measured mode

Consider unitary comparison of balanced cubes over $\mathbf F_4$ with only the first determinant prescribed. Suppose the first mode admits the logarithmic flag data and the second mode has a polynomial transported spanning set of lines. For instance the second mode could have one moving basis of lines, permitting any permutations and rescalings compatible with the cube. Use one layer on the second mode with all nonzero vectors of these lines. The third mode needs no data. Indeed the flattening $A$ from its dual is an isometry, so the projector $AA^*$ and the retained forms give precisely the comparisons on the first two modes, by Section 6 of the linked note. Apply the theorem to those modes. If the line family is an additional required marking, include it before applying the theorem. For a cube without that marking the family must be transported automatically.

There is also a one-measured-mode example where the measured layer itself has arbitrary size and a nonconstant determinant. In a three-tensor system over $\mathbf F_4$ take the first space to be
$$
 X=K^{3s+1}/Kz,\qquad
 z=\sum_{a=0}^{3s-1}\omega^a e_a,\qquad \omega\in K^\times\setminus\{1\},\quad s\ge1 .
$$
Mark the unordered set of images of the standard basis. These vectors are distinct because $z$ has support at least three. They span with one relation. The second and third spaces may have arbitrary dimensions with unordered bases as markings. Take a single layer on every space and measure only $X$. The theorem applies for every tensor with these markings. For example the pure tensor using the last basis image in $X$ and one basis vector in each other space is fixed by cycling the first $3s$ coordinates of the presentation of $X$. The cycle sends $z$ to $\omega^{-1}z$ and has determinant one on the presentation space. Its induced determinant on $X$ is therefore $\omega$. Thus even one relation can carry a phase invisible in the determinant of the permutation matrix.
