# Fixed normal series with bounds on chief factors

All logarithms are binary. Let $\widehat\Gamma_t$ and $\mathcal C_h(t)$ be as in [String](String.md), with $t\ge5$. Call a group $P$ eligible for a layer at parameter $t$ if

* $P\in\widehat\Gamma_t$, and
* on each chief factor of $P$, the conjugation image **of $P$** has order at most $2^{t^2}$.

The second condition measures the action within the layer. The ambient group may move many of its factors. Every section of a product of copies of $S_t$ is eligible by [Index, Section 1](Index.md). Eligibility passes to sections. Intersect a chief series with a subgroup, refine, and note that centralization on an old factor implies centralization on each corresponding new factor. Pass to quotients by taking a chief series through the denominator. Independence of the chief series follows by Jordan–Hölder with conjugation operators. A series through a normal subgroup also proves closure under finite direct products, using the series of each factor in turn.

Write $\mathcal D_{r,h}(t)$ for the class with a supplied series
$$
             1=N_0\le N_1\le\cdots\le N_r\trianglelefteq U
$$
of subgroups normal in $U$, with every $N_i/N_{i-1}$ eligible and $U/N_r\in\mathcal C_h(t)$. We allow repetitions. Subgroups, quotients and direct products inherit such series. For $r=0$ this is just $\mathcal C_h(t)$.

**Theorem 1.** On a permutation quotient in $\mathcal D_{r,h}(t)$, for fixed $r,h$, the following problems have deterministic cost
$$
                   2^{O_{r,h}(\log^2(t+2))}L^{O_{r,h}(1)}.
$$

* Complete string transport on any explicit action.
* Complete table transport on any explicit row action with arbitrary coset records.
* Complete affine point transport over a prime field with a permutation source for the linear part.
* Complete transport for rational vectors and for explicit families of such vectors, allowing colors and binary multiplicities.
* Intersection of arbitrary subgroup cosets.

Here $L$ includes all explicit data and cover degrees and, in the affine case, the prime and source degree at value as in [Affine](Affine.md). The algorithms work with supplied series. A test of eligibility is not required. In particular the bound is polynomial for $\log^2(t+2)=O(\log(2L))$.

## 1. Induction and auxiliary classes

Induct on $r$, for every fixed $h$. The base follows from [String](String.md), [Affine](Affine.md), [Tables](Tables.md) and [Comparison](Comparison.md). Two fixed rows suffice for intersections by asking to carry each subgroup to its prescribed right coset.

We will enlarge $t$ to fixed polynomials in $t+\log(2L)$. Such changes preserve the cost since $\log^2\log(4L)=O(\log(2L))$. Series are obtained by intersection, projection, normal preimages or upper Fitting series on permutation quotients. Refer to [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for group operations.

Fix the step from $r-1$ to $r$. Write $\mathcal E=\mathcal D_{r-1,h}(t)$, allowing the stated parameter enlargement and any fixed increase of $h$. We first give two consequences of the induction hypothesis.

**Small logarithmic order.** If $J\trianglelefteq B$ belongs to $\widehat\Gamma_t$, $\log |J|\le b$ polynomial in $t+\log(2L)$ and $B/J\in\mathcal E$, then $B$ is also in the enlarged $\mathcal E$. If $r=1$, use [Actions, Lemma 1](Actions.md) with $k=0$. Otherwise lift the first layer of $B/J$ across $J$. It is still in $\widehat\Gamma_t$. On chief factors inside $J$ its action has order at most $2^{b^2}$ since each factor has at most $2^b$ elements and hence at most $b$ generators in a minimal generating list. On higher chief factors the previous bound holds.

**Added nilpotent layers.** Put a fixed number $s$ of nilpotent layers in $\widehat\Gamma_t$ below $\mathcal E$, with all terms normal in the ambient group. All algorithms of Theorem 1 are available for this auxiliary class. Induct on $s$. Write $P$ for the bottom nilpotent term and call the class for $s-1$ the shorter class.

First prove string transport as in [String, Section 3](String.md). On each $P$-orbit $\Delta$, the induced group of its stabilizer has transitive nilpotent normal subgroup $P^\Delta$. Take $J$ to be the image of the intersection of that stabilizer with the full normal subgroup below the $\mathcal C_h$ quotient, including the nilpotent layers and all $r-1$ eligible layers. Then $J\in\widehat\Gamma_t$, its ambient quotient is in $\mathcal C_h$, and $P^\Delta\trianglelefteq J$. Use [Normalizer, Corollary 2](Normalizer.md) to put the induced group in an enlarged $\mathcal C_{h+3}$, since a nilpotent group centralizes its chief factors. Thus the local string comparisons are available. Project the resulting records modulo $P$ and restore central elementary layers successively. As in String the top table comparison and each affine comparison after quotienting by common translations use only the shorter class.

In [Tables, Lemma 2](Tables.md), [Affine](Affine.md) and [Comparison, Section 1](Comparison.md) every use of Tables, Lemma 1 removes a polynomial-order nilpotent group arising as a section of $P$ above which the quotient belongs to the shorter class. If $s=1$, the preceding small logarithmic order argument already puts the whole group in the shorter class. For $s>1$ use the Sylow normalizer argument of Tables, Lemma 1 with the first nilpotent term of the shorter class. The normalizers retain surjectivity, the combined first term becomes nilpotent and stays in $\widehat\Gamma_t$, and the index is at most the order removed. This supplies all required coset lists.

Now Tables, Lemma 2 applies using the string algorithm just proved and tables in the shorter class. In Affine use the same difference filtration of the defining-characteristic Sylow subgroup of $P$, translation quotients and coprime decomposition. Its local affine calls are in the shorter class by the preceding paragraph. Tables, Theorem 3 then gives arbitrary table transport using that affine result. Comparison uses the same replacement in its rational decomposition, followed by the family argument. This proves the auxiliary induction. In particular we may work over $\mathcal E$ with two nilpotent layers at the bottom and a small logarithmic order group in $\widehat\Gamma_t$ between them and $\mathcal E$.

## 2. One strict restriction for a table

Take $U\in\mathcal D_{r,h}(t)$ and put $K=N_1$. We establish the following operation. The table is supplied with pairwise transporters of its named records, and $K$ fixes all row names. Determine if all maps work, reject, or return a coset of a proper subgroup retaining every solution. At present we perform **only one search**, without restarting on the records. This distinction avoids assuming subgroup intersection for general permutation quotients.

Use [Cells, Sections 1–2](Cells.md) with $B=U$, $C=K$, keeping the table denominators $R\le K$. The base table algorithm is now the one in $U/K\in\mathcal E$. There are two changes to the proof.

**Separation.** Instead of kernels on a faithful small action, take the family of kernels $P_i$ of $K$ acting on its own chief factors. Use one name per distinct kernel. This family is permuted by $U$ by Jordan–Hölder with operators. Compute the kernels on the permutation cover and compare subgroups to obtain the name permutations. The number of names is at most $\log|K|$ and $[K:P_i]\le2^{t^2}$. If $U_i$ stabilizes such a name, $U_i/P_i$ belongs to the enlarged $\mathcal E$ by Section 1.

In the abelian step of [Local, Sections 2–3](../GraphOrbitExtensions/Local.md), a simple moving linear subquotient $V$ comes from copies of an elementary abelian section $E/R$ of $K$ indexed by the current rows. Intersect the chief series of $K$ with $E$, pass to images modulo $R$, take powers over the rows and pass to the subquotient. This gives a filtration by $K$-submodules, each step centralized by its corresponding $P_i$ because $K$ fixes the rows. At the first strict drop from $V$, the corresponding difference space $[V,P_i]$ is proper. The intersection of all these difference spaces is $U$-invariant and hence zero. The offset calculation of Local uses only normality in $K$ and the nontrivial socle of its linear image after the translation case has been removed. Thus projected affine coordinates can be compared by the affine algorithm in $U_i/P_i$. The permutation source uses independent copies of the preimages of $E,R$ on the original cover. As in Local the coordinates give a moving table in a larger denominator. When the linear image of $K$ is trivial after the translation step one instead uses the affine algorithm in $U/K$.

**Vertex groups.** In the radical-free step a selected vertex $D$ is a minimal normal subgroup of $K/R$. Its conjugation image there has order at most $2^{t^2}$ by eligibility, hence $|D|\le2^{t^2}$ by centerlessness. Its simple factors are in $\widehat\Gamma_t$ and number at most $t^2$. Thus the compact action of [Cells, Section 2](Cells.md) uses at most $3t^3\log t$ letters per vertex. The group for each vertex test embeds in the product of $U/K$ and a symmetric group of that degree. This is in the enlarged $\mathcal E$. All inner corrections use tables in $\widehat\Gamma_t$. The maximality argument excluding a surjection from the remaining quotient to the selected conjugation image needs only trivial radical, as in [the link proof, Section 2](../GraphOrbitExtensions/Links.md).

These replacements suffice through every denominator of a single search. The needed record restrictions within that search are point constraints and normal intersections. There is no arbitrary restriction to a new search group. After a strict restriction we will rebuild the data from the original objects.

## 3. Strings and linear actions before arbitrary intersection

**Strings.** Let $\Delta$ be any orbit of $K$ on the supplied domain. For its stabilizer in $U$, take the images on $\Delta$ of $K$ and of the intersection of the stabilizer with $N_r$. These are $N,J$ in [Normalizer, Corollary 2](Normalizer.md). Indeed $N$ is transitive and eligible by passage to an image, $J\in\widehat\Gamma_t$ by extension closure and the remaining quotient is a section of $U/N_r$. Hence the induced local group belongs to the indicated enlarged $\mathcal C_{h+3}$. As in [Actions](Actions.md), encode a row per orbit, comparing named restricted strings by that local algorithm. Apply Section 2. At each strict restriction pull back the target, intersect the series with the new group, and repeat on the original strings with fresh orbits. This gives the full answer.

**Affine points.** Suppose the source moves, having first checked equality if it is fixed. Let $V$ be the linear space. Take the algebra of the action of $K$ and filter $V$ by powers of its radical as in [Modular, Lemma 3](Modular.md). This filtration is $U$-invariant. Work down from the largest space. If the source moves modulo the next space, pass to that affine quotient and stop reducing. Otherwise reject a mismatched quotient point, or move the origin to the source and continue on the common invariant fiber. Since the source moves, this gives a moving point on one layer with semisimple linear action of $K$. Every solution for the original points solves this comparison.

Take the isotypic spaces $W$ of this layer over the prime field. They are permuted by $U$ and fixed as names by $K$. Use components of the points as contents, including zeros. These named contents have a genuine action. A map carries a component by the restriction of its linear part plus the projection of its offset to the destination component. Composition follows by the direct sum and the cocycle identity.

To compare a pair of named contents, match the spaces first, then work in $B=U_W$. Put $R=\ker(K\to\operatorname{GL}(W))$, normal in $B$ and computable by the linear kernel algorithm. For $J=K/R$, [Modular, Lemmas 1–3](Modular.md) give
$$
                    \log[J:F_2(J)]\le\operatorname{poly}(t,\log(2L)).
$$
Here one may use the logarithm of the permutation cover degree to bound prime powers in element orders, since an element of the quotient has a permutation lift. Thus $B/R$ is covered by Section 1. Indeed $B/K$ belongs to $\mathcal E$, then one inserts the small logarithmic order group $J/F_2(J)$ and the two nilpotent layers of $F_2(J)$.

There may still be translations by $R$. Their image $Z$ is a $B$-invariant subspace of $W$. Compare modulo $Z$ by the auxiliary affine algorithm in $B/R$. The linear permutation source survives all the subquotients, restrictions and passage to this image. Correct representatives and stabilizer generators by translations from $R$ and include the translation kernel, as in [String, Section 3](String.md). This gives the entire pairwise transporter.

Now apply Section 2 to these components. The table moves, so success gives a strict restriction. Restart with the **original** affine points under that restricted group. In particular no semisimplicity of the restriction of an earlier layer to a smaller subgroup is presumed. We obtain full affine transport before using arbitrary intersections.

## 4. Arbitrary records and rational vectors

Apply [Equalizer, Theorem 1](Equalizer.md) with the string and affine algorithms just proved. This solves arbitrary subgroup coset intersection even when the original group is a permutation quotient. Its only table dependency is the height algorithm for the top quotient.

If $K$ fixes the rows, apply Section 2 repeatedly, each time rebuilding the initial records restricted to the current subgroup by the intersection algorithm. For general tables group the rows into $K$-orbits $\Delta$. The local action $U_\Delta^\Delta$ is in an enlarged $\mathcal C_{h+3}$ by the string argument above. Put $P=K_{(\Delta)}$. Since
$$
                  U_\Delta/P\hookrightarrow U/K\times U_\Delta^\Delta ,
$$
this quotient belongs to the enlarged $\mathcal E$. Use the induced series from the product, intersecting it with the embedded image. Equivalently below the $\mathcal C$ quotient one can take the preimages of the prescribed layers of $U/K$ intersected with the pointwise kernel on $\Delta$. Since $P$ is eligible and fixes the local rows, the fixed-row case with bottom layer $P$ compares entire restrictions. As in [Actions, Theorem 2](Actions.md), these local answers give the pairwise transporters for the outer table with names fixed by $K$. Use the fixed-row case once more.

Finally for a rational vector take rational isotypic components for $K$ as in [Rational, Sections 3–4](Rational.md). For a component $W$ the image $J$ on it admits a faithful absolutely irreducible representation of degree at most the original dimension. Use [Modular, Lemma 2](Modular.md) in characteristic zero. As above, $U_W/\ker(K\to\operatorname{GL}(W))$ is covered by Section 1. Apply the auxiliary rational algorithm there, encode the pairwise answers and compare the table of components. Families now follow by [moment comparison](../GraphOrbitExtensions/AllSets.md) since all subgroups inherit the hypotheses.

## 5. Cost

All restarts strictly decrease the group order, so their number is at most the logarithm of the original cover order. Each single search has the corresponding strict denominator bound. Data at a restart are rebuilt from the original inputs, with group generators compressed on the same cover. A search keeps the polynomial dimension and row bounds of Cells, using at most the logarithm of the cover order for the additional chief kernels and vertices. An affine restart starts with the original representation and source, and auxiliary source degrees from copies grow only by polynomial factors. Within a single search the codes are subgroup cosets on the same cover. Local calls which use the enlarged parameters are on polynomial-size data in $L+t$.

The order of proof at each $r$ is Section 1 with at most two added nilpotent layers as needed, one search, strings and affine points, intersections, fixed rows, arbitrary rows, rational vectors and families. No step makes a recursive call to itself on a smaller subgroup with growing input. Calls to earlier steps can be composed a fixed number of levels deep for fixed $r,h$. This proves the stated cost. $\square$

