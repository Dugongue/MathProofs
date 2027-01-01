# Transport through arbitrary fixed sequences of nilpotent and restricted composition factors

For $t\ge5$ let $\widehat\Gamma_t$ consist of groups all of whose composition factors embed in $S_t$, cyclic factors included. This class is closed under extensions and sections. For the latter property, a simple quotient of a subgroup of $S_t$ has a faithful permutation representation of degree at most $t$, by taking a minimal subgroup still mapping onto it and using the image of a moved-point stabilizer. Intersecting a composition series and refining proves the claim. If only the nonabelian composition factors are required to embed, section closure holds by the same argument.

Use right actions. A supplied normal series means that **every** term is normal in the acting group, given on a permutation cover. We allow trivial factors. Write $\mathcal C_h(t)$ for a group with $h$ bottom nilpotent layers and quotient in $\widehat\Gamma_t$. The characteristic upper Fitting series supplies the layers under this promise.

**Theorem 1.** Suppose the supplied series of a permutation quotient has fixed length $s$. At each step the factor is either nilpotent or belongs to $\widehat\Gamma_t$, in any prescribed order. The following complete transport problems have deterministic cost
$$
                     2^{O_s(\log^2(t+2))} L^{O_s(1)} .
$$

* Strings on any explicit action.
* Tables on any explicit row action, with arbitrary subgroup coset records in the acting group.
* Affine points over a prime field, with a permutation source for the linear module.
* Rational vectors in any supplied representation, and explicit families of such vectors allowing colors and binary multiplicities. This includes subset families.
* Intersection of arbitrary subgroup cosets in the acting group.

The size $L$ includes all written data, the degrees of permutation covers and, for affine transport, the prime and source degree at value. A complete answer gives emptiness or a representative and the whole subgroup of solutions for self-comparison. We take the same permutation-source convention as [Affine](../GraphOrbitDescent/Affine.md) and [Ye, Chapter 17](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). We use the fixed-height transport results of [String](../GraphOrbitDescent/String.md), [Tables](../GraphOrbitDescent/Tables.md) and [Comparison](../GraphOrbitDescent/Comparison.md), with their preprint inputs.

In particular $K\trianglelefteq G$, $K\in\widehat\Gamma_t$, $G/K\in\mathcal C_h(t)$ suffices. Compared with the [fixed series theorem](../GraphOrbitDescent/Tower.md) there is no bound on the conjugation images on the chief factors of $K$. There can also be further alternations. We do not assert uniform polynomial dependence on $s$.

## 1. Bookkeeping and small normal subgroups

We may append a trivial top factor in $\widehat\Gamma_t$ and combine consecutive such factors. For a fixed sequence of layer types, subgroups and quotients inherit the sequence by intersection and image. Direct products with groups in $\widehat\Gamma_t$ inherit it by placing the added group at the top. These statements include effective series construction via full preimages on the cover. Whenever a joint action embeds into a product we use the inverse images of the product series. We use [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for normal intersections, series, Sylow subgroups, kernels and lifts in permutation quotients.

**Lemma 2.** Let $J\trianglelefteq B$ be nilpotent of order at most $M$, with a series of the indicated types supplied on $B/J$. In polynomial time in the presentation size and $M+t$, find a subgroup $D$ of $B$ with the same sequence of types, $DJ=B$, and list its cosets.

If the bottom term of $B/J$ is nilpotent, write $E$ for its preimage. Starting with $D=B$, for each prime dividing $|E|$ take a Sylow subgroup $P$ of $D\cap E$ at that prime. The group $P(D\cap J)$ is normal in $D$ by nilpotence modulo $D\cap J$. By Sylow conjugacy,
$$
                         D=N_D(P)(D\cap J).
$$
Replace $D$ by $N_D(P)$, using conjugate traversal of size at most $M$. It retains surjectivity modulo $J$. The corresponding Sylow subgroup in the new intersection with $E$ is normal. This property passes to further subgroups for each processed prime, so the final $D\cap E$ is nilpotent and the higher series follows by intersection.

Suppose instead the first term is in $\widehat\Gamma_t$ and write $E$ for its preimage. Let $J_>$ be the product of the Sylow subgroups of $J$ at primes above $t$. It is normal in $B$ and $E/J_>$ belongs to $\widehat\Gamma_t$. Take a complement $C$ to $J_>$ in $E$ by Schur–Zassenhaus. Construct it by the chief-series procedure in [Transitive, Lemma 2](Transitive.md) with $w=t$, applied to $E$. By conjugacy of complements $B=N_B(C)J_>$. Thus the normalizer $D_0$ is computable by traversal with at most $M$ conjugates. If $E=B$ take $D=C$. Otherwise $D_0/C$ has nilpotent normal subgroup
$$
                      (D_0\cap E)/C \simeq D_0\cap J_>
$$
of order at most $M$, with quotient $B/E$ whose first factor is nilpotent. Apply the preceding paragraph and lift through $C$. This gives the required layers. The resulting subgroup contains $C$ and surjects modulo $E$, so it surjects modulo $J$ since $E=CJ$. The total index is at most $M$. $\square$

## 2. Prepending nilpotent layers

Assume the full list of algorithms for a class $\mathcal E$ defined by one fixed sequence. We first obtain it with any fixed number of additional nilpotent layers below $\mathcal E$. It suffices to add one at a time. This argument is used also on shorter sequences inside the main induction.

Let $P$ be the new bottom nilpotent subgroup. We specify the changes to the simultaneous induction in [String, Section 3](../GraphOrbitDescent/String.md).

1. On each $P$-orbit, the induced group of its stabilizer has a transitive nilpotent normal subgroup. All its nonabelian composition factors embed in $S_t$ by the hypotheses and section closure. By [Nilpotent](Nilpotent.md) this local group belongs to $\mathcal C_a(w)$ for an absolute constant $a$ and $w$ polynomial in $t+\log(2L)$. Use the previous fixed-height string theorem for the local comparison. Encode one record per orbit, compare independent projections by the table algorithm in $\mathcal E$ and restore the central elementary layers of $P$ as in String. At each step the part of $P$ in the current subgroup acts by translations on the finer fiber. Modulo those translations the affine problem lies in $\mathcal E$. Correcting by the translation subgroup gives the whole transporter.
2. The named-label algorithm of [Tables, Lemma 2](../GraphOrbitDescent/Tables.md) now applies. Merging the center orbits uses a polynomial-order nilpotent subgroup over which the quotient is in $\mathcal E$. Use Lemma 2 above to pass to polynomially many cosets in that class. The tuple comparisons use tables in $\mathcal E$. Restoring marks uses the string result of step 1.
3. In [Affine, Sections 2–4](../GraphOrbitDescent/Affine.md) use the same defining-characteristic difference filtration, projection by translations and decomposition for a nilpotent group of coprime order. The local leaf image there is nilpotent of polynomial order, so Lemma 2 again supplies the required cosets. The local affine calls and the call on the fixed space use $\mathcal E$, and step 2 compares all leaves simultaneously. The permutation sources are preserved by precisely the restrictions and subquotients in Affine.
4. [Tables, Theorem 3](../GraphOrbitDescent/Tables.md) applies with the affine result of step 3. For rational vectors apply [Comparison, Section 1](../GraphOrbitDescent/Comparison.md) with Lemma 2 above for the polynomial-order nilpotent leaf images and step 2 for named components. Families follow by the same moment argument. Two fixed table rows give arbitrary coset intersection.

This proves the nilpotent extension step. In particular one extra abelian kernel below $\mathcal E$ is harmless in subsequent local tests.

## 3. Prepending a factor in $\widehat\Gamma_t$

Now take $K\trianglelefteq U$, $K\in\widehat\Gamma_t$ and $U/K\in\mathcal E$. We make explicit the generality needed from [Transitive](Transitive.md) and [Linear](Linear.md).

* In Linear, Corollary 3 replace $\mathcal C_h(t)$ by $\mathcal E$. For the automorphism image $L$ there, all nonabelian composition factors embed in $S_t$. [Transitive, Lemma 2](Transitive.md) supplies the solvable subgroup $Q$ of order $|L|_{>w}$ by existence alone, so the proof of the $D^7$ bound goes through. The joint map at the end now embeds the subgroup modulo $Z(J)$ in the product of a member of $\mathcal E$ with a member of $\widehat\Gamma_w$. Use Section 2 for the abelian kernel. Thus every indicated local calculation still has the claimed algorithms on polynomially many cosets.
* [Transitive, Theorem 4](Transitive.md) gives **one strict restriction** on moving tables whose rows are fixed by $K$, given all pairwise transporters of named contents. It works with $\mathcal E$ at the top. Indeed at the base it uses tables in $U/K$. For an affine action descending to that quotient it uses its affine algorithm. The other abelian local tests use the preceding bullet. At a nonabelian vertex the action on the simple factors has a transitive normal subgroup in $\widehat\Gamma_t$. Its large-prime part is polynomial by Transitive, Corollary 3, which needs only the bound on nonabelian factors in the quotient. The indicated small-index subgroup of the vertex group then embeds in a product of $U/K$ and a member of $\widehat\Gamma_w$. Thus both vertex tests use the enlarged $\mathcal E$. Inner corrections are unchanged.

We have not assumed the ability to restrict an arbitrary subgroup coset to a new subgroup in $U$. In the next two paragraphs each strict restriction is followed by rebuilding the input from the original action.

**Strings.** For a $K$-orbit $\Delta$ of the string domain, $K^\Delta$ is transitive and normal in the action of $U_\Delta$ on $\Delta$. Transitive, Corollary 3 permits full local comparison by splitting into at most $|\Delta|^3$ cosets and applying string transport in $\widehat\Gamma_w$. Encode the whole string by these restrictions, with one name per orbit. For any two named restrictions first move the orbit and pull the target back, then use this local comparison. This supplies the pairwise data. Use the single search just proved, and after a strict restriction replace $U$ by the new group, $K$ by its intersection with that group, and recompute orbits. A fixed string is handled by equality with the pulled-back target.

**Affine points.** Use the original prime-field representation on the current subgroup. When the source moves, find a moving layer of the radical filtration of the algebra generated by $K$ as in [Modular, Lemma 3](../GraphOrbitDescent/Modular.md). The filtration is $U$-invariant. Starting with the largest space, test movement modulo the next. If fixed there, reject unequal projections or move the origin to the source in the common fiber and continue. The first moving quotient has semisimple linear action of $K$. This use of Modular is just the filtration and decomposition there and needs no chief-image bound.

Use one row for each isotypic space $W$ with the corresponding component as content. A map acts by its linear part and the projection of its offset at the destination. This is a genuine action by the cocycle identity. The names are fixed by $K$. For pairwise transport move the names together first, then take
$$
           R=\ker(K\to\operatorname{GL}(W)),\qquad
           B=U_W/R,\qquad J=K/R .
$$
The constituents over the algebraic closure have common kernel $R$ on $K$. The first bullet applies to $B,J$ with $D=\dim W$ by Linear, Corollary 3. Since $R$ can act by translations, first factor out their image. It is an invariant vector subspace, and the comparison there on the quotient by translations is an affine problem for $B$. Use the indicated polynomially many cosets with the inherited permutation source, lift through $R$, correct representatives and stabilizer generators by translations, and include the translation kernel. This supplies all the pairwise maps.

A single search on this moving table gives rejection or a proper restriction preserving all solutions. At a restart use the original affine points again, recomputing the filtration and components. In particular restriction to a subgroup is never presumed to preserve semisimplicity. The algorithm ends by rejecting or by finding the whole current coset valid.

**Intersection.** Given two cosets in $U$, impose equality of the two entries in their product modulo $K$ first by the algorithms in $\mathcal E$. Concretely, intersect the projected cosets there, lift one common element and lift the diagonal of the intersection subgroup by matching generator images and including the two independent kernels. Restore equality down a $U$-chief series in $K$ by [Equalizer, Section 2](../GraphOrbitDescent/Equalizer.md). The abelian steps are affine with permutation source and the nonabelian steps impose a graph of a permutation on compact letters. These use only the just established affine and string algorithms in subgroups of $U\times U$, which have the same hypotheses using $K\times K$. No faithful action of the quotient on the original cover is required.

**Tables.** For names fixed by $K$, arbitrary intersections now allow each restart to rebuild the original records restricted to the new subgroup. Repeat the single search to give full comparison in this case. For moving rows, use one outer record per $K$-orbit $\Delta$ on rows. To compare two named restrictions first match their orbits. In $D=U_\Delta$ put $P=K_{(\Delta)}$. We have
$$
                         D/P\hookrightarrow U/K\times D^\Delta .
$$
By Transitive, Corollary 3 take a polynomial-index subgroup of $D^\Delta$ in $\widehat\Gamma_w$, and its preimage $D'$ in $D$. Then $P\trianglelefteq D'$ fixes all the local rows, belongs to $\widehat\Gamma_t$, and $D'/P$ belongs to the enlarged $\mathcal E$. A series is obtained from the product through the displayed embedding. Compare locally on each coset by the fixed-row algorithm. The raw pairwise transporters can be restricted to each coset by intersection, already proved in $U$. Combining these calculations supplies the complete transporter of named restrictions, including self-comparisons. Encode the outer records from these data and apply the fixed-row algorithm once again, now with $K,U$. This gives a single element on all restrictions and the whole transporter.

**Rational vectors.** Use [Rational, Sections 3–4](../GraphOrbitDescent/Rational.md) for the rational isotypic decomposition and the Galois orbit of constituents. Only those parts of that argument are needed. For each component use the same $R,B,J$ as in the affine case. Now the action on the component kills $R$. The first bullet again supplies the local rational comparison in polynomially many cosets, and fixed-row tables couple all components. Use [the moment comparison lemma](../GraphOrbitExtensions/AllSets.md) to handle families, since each subgroup retains the hypotheses.

## 4. Induction and cost

Begin with the top member of $\widehat\Gamma_t$, using the height-zero results in the cited proofs. Extend down the prescribed series. Section 2 uses only the algorithms already obtained and the fixed-height theorem for a local transitive action. Section 3 can use one extra application of Section 2 to the previously obtained class, before handling the new factor in $\widehat\Gamma_t$. Neither of these calls uses Section 3 on the current class. This is induction on the original sequence, with a bounded number of auxiliary steps for each layer.

All subgroup generators can be recompressed on the fixed covers. Each search has at most the logarithm of the cover order in strict descents and there are at most that many strict restarts. Row counts and dimensions inside a search obey the polynomial bounds in Transitive. The local coset lists, modules and source degrees have polynomial sizes in the input to that stage. The recursive uses of already proved group classes have bounded depth for fixed $s$. Parameter enlargements take $t$ to fixed polynomials in $t+\log(2L)$, preserving the bound because $\log^2\log(4L)=O(\log(2L))$. This proves Theorem 1. $\square$

