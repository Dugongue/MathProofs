# String transport through a solvable normal subgroup

Write $\widehat\Gamma_t$ for the groups whose composition factors, including the cyclic ones, all embed in $S_t$. Take $t\ge5$. Let $\mathcal C_h(t)$ consist of groups $G$ with a series
$$
           1=K_0\le K_1\le\cdots\le K_h=K\trianglelefteq G
$$
normal in $G$, each $K_i/K_{i-1}$ nilpotent and $G/K\in\widehat\Gamma_t$. Here $h$ is fixed and $t$ may vary. Equivalently one can take $K$ solvable of Fitting height at most $h$, normal in $G$, with that quotient, by using the characteristic upper Fitting series. All bounds below are of the form
$$
                F_h(t,L)=2^{O_h(\log^2(t+2))}L^{O_h(1)}
$$
in the explicit input size $L$, including the permutation cover and the written action. The constants may depend on $h$.

The class is closed under subgroups and quotients by intersecting or projecting the series. For the top quotient this uses closure of $\widehat\Gamma_t$ under sections. A nontrivial simple quotient of a subgroup of $S_t$ embeds in $S_t$ by choosing a minimal subgroup still mapping onto it and taking the image of a moved-point stabilizer. The latter has proper image of index at most $t$, yielding a faithful action. Intersecting a composition series with a subgroup proves the claim.

**Theorem 1.** In a permutation group or permutation quotient $G$ in $\mathcal C_h(t)$, complete string transport on any explicit $G$-set takes time $F_h(t,L)$. That is, for two strings and an allowed coset one obtains emptiness or a representative and generators of the full source stabilizer, with preimages on the cover. There is no bound on the individual orders of the orbit images, on their indices over their Fitting subgroups, or on the primes or nilpotency classes in the bottom $h$ layers.

One can supply the series or compute one under the promise. Indeed the $h$th term of the upper Fitting series of $G$ contains $K_h$ for every such series by induction and maximality of the Fitting subgroup. Thus the canonical series also works. Compute its terms as products of the largest normal $p$-subgroups on successive permutation quotients, by [Kantor and Luks, P16](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=4). The algorithm need not decide whether the remaining quotient belongs to $\widehat\Gamma_t$.

## 1. The simultaneous induction

Use right actions. Pull back targets by prescribed representatives. We prove the following three assertions together for each height.

* $S_h$ is Theorem 1.
* $A_h$ is complete affine point transport on modules with a permutation source, as in [Affine](Affine.md). Charge the prime and source degree at value.
* $T_h$ is complete table transport with a coset record per row, as in [Tables](Tables.md).

At height zero these are preprint results of [Ye, Chapters 4–5, 17, 22 and 24](https://hexagonmath.org/pdf/2701.00751v1). See also the [author's text](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). We use these results as inputs. Canonical answers with full transporters yield pairwise transport. All group computations below keep permutation covers, use polynomial presentations and membership words, and lift kernels and cosets. See [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf).

For $h\ge1$ the order of proof is essential.

1. Prove $S_h$ here using $A_{h-1},T_{h-1}$ and the earlier [local transport theorem](../GraphOrbitExtensions/Local.md). That theorem uses the height-zero preprint results.
2. Apply [Tables, Lemmas 1–2](Tables.md) using $S_h$ and the smaller-height table algorithm. Then prove $A_h$ in [Affine](Affine.md) using these lemmas and $A_{h-1}$.
3. Finish $T_h$ by [Tables, Theorem 3](Tables.md), using $A_h$.

Only fixed-depth polynomial compositions occur for fixed $h$. In particular no step assumes $S_h$ to prove itself.


## 2. The local index bound

**Lemma 2.** Let a solvable permutation group $D$ on $m\ge1$ points have a transitive nilpotent normal subgroup $N$. Then
$$
                            [D:F(D)]\le m^3,
$$
where $F(D)$ denotes the largest nilpotent normal subgroup.

**Proof.** Identify the domain with a product of prime coordinates. The $p$-coordinate is the set of orbits of the product of the other Sylow subgroups of $N$. This gives a bijection because a point stabilizer in $N$ is the product of its Sylow intersections, obtained by taking powers. Normality of $N$ implies that $D$ acts coordinatewise since each of these orbit relations is invariant. On each coordinate the projected group is solvable and normalizes a transitive $p$-group. It suffices to bound the index of a normal $p$-subgroup there by the cube of that coordinate's size, since the common preimage of these subgroups embeds in a product of $p$-groups of distinct primes and is nilpotent.

Consider one coordinate, of size $b$, and its transitive $p$-group $P$. In a nontrivial transitive image take the subgroup of the center killed by $p$, of order $p^a$. This is elementary abelian, characteristic, and acts freely since a central permutation fixing a point fixes the orbit. Partition by its orbits and repeat on the faithful quotient action of $P$ until one point remains. Write the successive dimensions as $a_i$, so $\prod_i p^{a_i}=b$.

The ambient coordinate group preserves the chain and acts by conjugation on each of these elementary abelian groups. In the kernel of all the linear actions, a permutation fixing the parent blocks of one layer acts by translations on their children, since it centralizes the regular elementary abelian action there. Passing down the chain proves this kernel is a $p$-group. For each linear image take a composition series of its natural module. The kernel on the direct sum of the simple factors is unitriangular in an adapted basis, hence a $p$-group. The remaining solvable group is faithful and completely reducible, of order at most $p^{3a_i}$ by [Wolf's bound](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/A58664580E594A2488D6F9398B3841EC/S0008414X00033149a.pdf/solvable_and_nilpotent_subgroups_of_glnq_m.pdf#page=1). Intersecting the preimages gives a normal $p$-subgroup of index at most $\prod_i p^{3a_i}=b^3$. This proves the lemma. $\square$


## 3. All local restrictions and a common lift

Suppose $h\ge1$. Let $P=K_1$ be the bottom nilpotent normal subgroup. A row is a $P$-orbit $\Delta$ in the string domain, and a content is the restricted string together with the name of this orbit. The action on rows factors through $G/P$.

First compute full transport between each pair of named contents occurring on either side, including self-comparisons. Move the named rows to one another by orbit traversal, rejecting an impossible match. We need complete string transport in the action of $G_\Delta$ on $\Delta$. In that image the normal subgroup induced by $K\cap G_\Delta$ is solvable and contains the transitive normal nilpotent group induced by $P$. Its quotient in the sense of the ambient group modulo that solvable image is a section of $G/K$, hence belongs to $\widehat\Gamma_t$. By Lemma 2 its local Fitting index is at most $|\Delta|^3$. Apply [Local, Theorem 1](../GraphOrbitExtensions/Local.md) to these explicit induced groups and lift through the action kernel. This uses only height-zero external inputs, for every $h$.

Encode the contents by records in $G$. For each equivalence class under transport pick one reference. Its stabilizer $D$ and the right coset $Dg$ of maps from the reference to each occurrence are available by the pairwise calculations. Right multiplication is exactly transport. Equivalence and coset equality detect equality of named contents.

Choose a descending series
$$
                    P=P_0>P_1>\cdots>P_s=1
$$
normal in $G$, with elementary abelian layers central in $P/P_{j+1}$. One can take a chief refinement inside $P$, since a minimal nontrivial normal subgroup inside a nilpotent normal group is elementary abelian and central in that group. This follows by intersecting with the center and taking characteristic primary and prime-torsion subgroups. The length is at most $\log_2|G|$.

At resolution $j$ replace each record $Dg$ by $DP_j g$, retaining the type. This tests equality up to a separate correction from $P_j$ at every row. At $j=0$ the problem is a table in $G/P$. Apply $T_{h-1}$ and lift back the entire answer. Keep the resulting representative and source stabilizer. At each further step pull the target back by the representative so that the old records match exactly.

Suppose the current group is $B$ and the current resolution is $j<s$. In one matched coarse record the choices at the next resolution form a torsor for a quotient of $E=P_j/P_{j+1}$. Choose the source finer record as origin. If its stabilizer in $E$ is $J_i$, record the displacement in $E/J_i$. These coordinates, including target displacements, follow by intersecting the record transporter with $P_j$ and reducing modulo $P_{j+1}$. These are intersections with normal subgroups on the original cover. They are polynomial by quotient membership, lifting and kernels.

The resulting choice space is the direct sum of the $E/J_i$ over the rows. A map sends a row to its image, conjugates the displacement and adds the displacement of the chosen origin. This gives a known affine action of $B$. Its linear part has a permutation source. Indeed take independent copies of the preimages of $P_j$ and $P_{j+1}$ in the original permutation cover, one per row. On the product of the row set and the cover domain, the simultaneous action of the preimage of $B$ permutes these copies and acts by conjugation. The section is a sum of copies of $E$, and one takes the indicated quotient. Its source degree is at most the number of rows times the cover degree.

The subgroup $C=B\cap P$ fixes every row and centralizes $E$, so acts by translations. Their image $W$ is a $B$-invariant vector subspace. Use $A_{h-1}$ on the affine space modulo $W$, since its action factors through $B/C\le G/P$. The linear permutation source persists. If a solution exists, lift a representative to $B$ and correct the discrepancy in $W$ by a translation from $C$. Do the same for each stabilizer generator, now correcting its action on the source. Include the kernel of the translation map in $C$. These generate the full new stabilizer by projection. Lifts of translations are obtained by linear algebra on generator images, and the kernel by representing the additive image with disjoint prime cycles for basis vectors.

At the last step the records are the original named strings. All stages give exact transporters at their resolution. The calls are sequential, with compressed generators on the same cover and spaces of dimension bounded by the number of rows times $\log_2|G|$. Empty domains give the full group. This proves $S_h$. $\square$
