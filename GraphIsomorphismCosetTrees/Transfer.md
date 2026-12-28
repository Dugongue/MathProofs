# Simultaneous comparison with arbitrary map kernels

We use the notation and structural lemmas of [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1). References by number are to that manuscript. This is a transfer theorem conditional on its cited inputs, including the one-exposure theorem, the chart and point lemmas, and the recognition hypothesis in Theorem 60.6.

## 1. The parameter and the conclusion

Let $T$ be the passing group of Definitions 39.20 and 58.1. An occurrence $y=(\beta,v,D)$ has map kernel $K_y=\{t\in T:t_v\in D\}$. Start with $H_{\rm root}=T$ and for a child $\delta$ of $\beta$ with entering key $e$ set

$$
 H_\delta=H_\beta\cap K_e,\qquad K_{\beta,y}=H_\beta\cap K_y.
$$

Thus $H_\beta$ fixes the original path. Indeed a whole identity map at a designated key fixes the corresponding bare point by the terminal construction, and the labels are fixed by $T$.

For $K\le H$ let $\lambda(H,K)$ be the least length of a chain from $H$ down to $K$ with each term normal in the preceding one and each quotient abelian. Write

$$
 L_\beta=\max_{y\text{ born at }\beta}\lambda(H_\beta,K_{\beta,y}),
 \qquad L=\max_\beta L_\beta
$$

with empty maximum zero. These lengths are finite since $T$ is a finite $p$-group. This length is denoted by $\delta$ in [Abelian steps](Depth.md). The recursively defined next term $K[A,A]$ from $A$ is canonical and attains the minimum. Indeed it is contained in the next term of every eligible chain starting at $A$, and the rule is monotone in $A$.

**Theorem 1.** With the ambient room and recognition conditions of Theorem 60.6, one may use a simultaneous sequence on all grades at each block, for every map kernel. The base-two logarithm of a sufficient uniform block multiplier is

$$
 O_A\bigl((1+L+w\log(2+w))w^3 z\bigr). \tag{1}
$$

One can use the analogous bound with $L_\beta$ at each original block, taking a maximum over children in the end recurrence. At the root the asserted rows generate the annihilator of the true initial output, also with the copies and slot constraints there. Each generator has one perfect lift fixing its occupied positions and values off a frame of rank at most twice the resulting root radius. The dimension must accommodate the radius and the row floor as in Theorem 60.6.

No size of a coset tree enters (1). These trees are used in a proof of locality. They need never be built by an algorithm. If the resulting radius is too large for the field entrance, this estimate alone gives no usable admission there.

**Useful upper bound.** Write $s_y$ for the derived length of the permutation image of $H_\beta$ acting on $H_\beta/K_{\beta,y}$ by left multiplication. Then

$$
 \lambda(H_\beta,K_{\beta,y})\le s_y+2w_0+1. \tag{2}
$$

In fact the image of $H_\beta$ at $v$ normalizes $B^\beta_v$ by Lemma 58.8. Inside the scalar kernel its intersection with $B^\beta_v$ is therefore normal in that image. From $B^\beta_v$ down to $D$ there are at most $w_0$ parent edges by Lemmas 58.10 and 38.20. Pull back the chains of Lemma 38.21 along these edges to obtain subnormal defect at most $1+2w_0$. Apply the bound in [Abelian steps](Depth.md), since the $s_y$-th derived subgroup acts trivially, in particular at the identity coset. While this numerical estimate uses a permutation image, we never charge the module structure of its point stabilizer.

## 2. What the new positions cost

The [tree construction](Trees.md) uses copies of the original block $\beta$ indexed by $aH_\beta$. Write $H=H_\beta$ and $K=K_{\beta,y}$ temporarily. For each original $y$ use the canonical abelian chain $H=A_0\ge\cdots\ge A_l=K$ above. A position in the selected copy has an original name $y$ and a cell $ahA_i$, with $h\in H$. A leaf has $i=l$. These chains are fixed on the uncut system and transport under $J$. Only a filtration of the coefficient $A_i/A_{i+1}$ and the schedule will be chosen at block entry.

**Lemma 2.** On each admissible support in the selected copy, every such position has a frame and moving multiplicity $O_A(w)$. The assertion holds also for the original $y$ alone. It is uniform in the depth of the cell and in all prior deletions.

**Proof.** Let $G$ be the current operating subgroup, fixing the original path and $aH$. Its support avoids the high frame for the original address as in Lemma 59.11. In coordinates based at $a$, transport by $g$ acts on $hA_i$ by

$$
 hA_i\longmapsto (a^{-1}g(a))\,g(h)\,A_i(gy).
$$

The first factor is in $H$ and satisfies the cocycle identity. Thus this action is the restriction along a subgroup of $\widehat G=H\rtimes G$, with kernel over the scalar $\widehat P=H\rtimes P_G$, where $P_G=\ker(\pi|_G)$. In this enlarged action the first coordinate $y$ changes by $G$ alone. At $(y,A_i)$ the stabilizer is $A_i\rtimes G_y$. An arbitrary cell is a translate by $H$, preserving the scalar. We use the enlarged group solely to estimate points.

The original name $y$ has the short frame and count of Lemma 59.15 under $G$. At the identity cell the extra kernel interval below $H\rtimes (P_G)_y$ ends at $A_i\rtimes(P_G)_y$. Take a short completion for $y$ containing its projected ordinary mark as in Lemma 59.19. On the complementary scalar take the perfect point lift $B$ in $G_y$. Its component image at $v$ lies in $D$. Indeed it normalizes $D$, its scalar lies in the pointwise scalar of $D$, and the quotient of that part of the normalizer by $D$ is a $p$-group. Perfection kills the image there.

Put $P_D=P_0\cap D$, $P_B=P_0\cap B^\beta_v$ and $N=N_{P_0}(B^\beta_v)$. The interval from $N$ to $P_B$ is static for $B$, since $D\le B^\beta_v$ and the commutators lie in $P_B$. In this notation $P_B$ always denotes the kernel in the upper chart node. From $P_B$ to $P_D$ the relative grades are thin, of moving multiplicity at most $w_0$, by Lemmas 38.5 and 58.10. Here we can use the actual supported scalar. It fixes the ordinary mark and has a common supported subgroup of dimension at least four with a full middle of $D$, by the cap and the site room. Lemma 37.10(3) applies. Pull back via $h\mapsto h_v$ from $H$, whose image is in $N$. By restriction and enlargement of the lower endpoint, the interval $(H,A_i)$ costs at most $w_0$ moving factors, including $i=l$.

For clarity, one can use the relative series from characteristic central elementary layers of $P_0$, intersected with the component image and pulled back, enlarging by the lower endpoint. This series is invariant under $(P_G)_y$ and its action on each factor is trivial by centrality in $P_0$. Adjoining $(P_G)_y$ to every term therefore gives a subnormal series for the extra interval with the same modules. Concatenate with the series for the original name. Lemmas 37.8–37.10 give the actual point grades of the enlarged group on this support. Finally Lemma 37.17 applied to the cocycle subgroup costs at most another $O_A(w)$ axes, with thin grades and no larger moving count on the further support. This proves the lemma. $\square$

## 3. Coefficients and changing positions

At entry to the selected copy write $G^0$ for its operating group. Choose the least mark $\mu$ of the original $y$ under $G^0$, and let

$$
 B^*=\bigl(G^0_y\cap\pi^{-1}T(\mu)\bigr)^\infty.
$$

Here $T(\mu)$ fixes both signed spaces pointwise on the entry support. Let $B$ be the corresponding terminal for the scalar off a short completion of $\mu$. By Lemmas 36.7–36.8, $B^*$ is normally generated by $B$. The least mark is equivariant, so $B^*$ is normal in $G^0_y$.

For each section $C_i=A_i/A_{i+1}$ filter first by powers of $p$, then on each elementary layer by the powers of the augmentation ideal of $\ker(\pi|_{G^0_y})$. This gives a $G^0_y$-invariant filtration. It terminates by unipotence of a finite $p$-group in characteristic $p$, obtained by successively taking fixed vectors in quotients. Every layer has trivial action of that kernel. On $B$ the layers are thin and the sum of their moving multiplicities over the entire chain is at most $w_0$. Indeed pull them back to a subnormal series from $H$ to $K$, and apply Lemma 37.9 to the interval calculation of Lemma 2 followed by Lemma 36.21. Denote the multiplicity for section $C_i$ by $d_i$.

Keep every elementary layer with a moving factor. Combine every consecutive run of static layers within one section. The combined action of $B^*$ on a static run is trivial. On each layer this follows by normal generation. On the run it follows by perfection, since the automorphisms trivial on an elementary filtration form a $p$-group. To see this, filter such automorphisms by how many steps their difference from identity lowers the filtration. Each successive quotient embeds in a sum of additive groups of maps between the layers.

Thus $C_i$ takes at most $1+2d_i$ additive readings. They specify one translation on the entire fibre of children of the current cell. No new cell becomes a position until all these readings are taken. The action on differences of translations is the linear action of $G^0_y$ on the section. Indeed after choosing an origin in each fibre the action between two fibres is affine with this linear part. Changes of origin cancel from differences. Make the filtrations on representatives of the $G^0$-orbits of original names and transport them. Their invariance ensures consistency.

At any later cell the perfect point lift for a completion of its mark lies in $B^*$. It fixes the original name, and the old mark projects inside the new mark by the invariant-space argument of Lemma 59.19. This argument applies to every cell above the present one, since a cell determines its entire prefix. Each transported subspace is invariant separately, has bounded dimension, and Lemma 59.13 puts its projection inside the least mark. On elementary layers the coefficient action still factors through the scalar. A later complementary scalar has a common supported subgroup of dimension at least four with the first one, since the first omitted only $O_A(w)$ axes in the entry support. Lemma 36.23 transfers thinness, with the same multiplicity by restriction on that common subgroup. This verifies the coefficient hypothesis even at a long completion.

**Lemma 3.** On an unchanged operating group, the moving count at a child cell is at most the count at its parent plus $d_i$, when $C_i$ separates the two.

**Proof.** Take a short support at the child. Its scalar is covered at both points and measures the parent's original count by Lemma 37.10(3). The extra kernel interval is from the parent stabilizer in the operating kernel to the stabilizer of the chosen child there. View the children as a torsor for $C_i$ with this child as origin. In the parent kernel successively stabilize the origin modulo the decreasing subgroups in the full elementary filtration of $C_i$, before static runs were combined. On each step the displacement on the next layer is a homomorphism, since the linear part of every kernel element acts trivially on that layer. Its kernel is the next stabilizer. The map intertwines the perfect child lift and the linear action on the layer, since that lift fixes the origin. Thus the extra interval contributes at most $d_i$ by Section 3 and Lemma 37.9. $\square$

## 4. Scheduling the jumps

The maximum count could increase at every change of position if the changes are staggered poorly. Here is a uniform schedule. A step in which a name waits means a zero coefficient at its current cells. A finished name may wait at its leaves. This includes a zero-length chain with its root as a leaf.

**Lemma 4.** In a block we can use $n=O_A(1+L_\beta+w)$ stages and nonnegative integers $b_j$ such that

$$
 \sum_{j=1}^n b_j=O_A(w\log(2+w)).
$$

After an exact advance at stage $j$ the maximum count increases by at most $b_j$. This works on every inherited restriction.

**Proof.** Put $m_0=\max(1,w_0)$ with integral rounding, and $p_0=\lceil(1+L_\beta)/m_0\rceil$. For each original name run its sections in order. A section of cost $d_i=0$ takes one step. For $d_i>0$, finish its at most $1+2d_i$ readings at the earliest possible stage divisible by

$$
 p_0\,2^{\lceil\log_2 d_i\rceil}.
$$

Wait before starting those readings as necessary. The total waiting per name is at most $2p_0\sum_i d_i\le 2p_0m_0$. Pad to a common positive length respecting the displayed bound on $n$. At stage $j$ let $b_j$ be the largest $d_i$ finishing then, or zero if none. At any dyadic size $2^k\le 2m_0$ there are at most $\lfloor n/(p_0 2^k)\rfloor$ eligible stages. Charging $2^k$ at each gives at most $n/p_0=O_A(m_0)$ for that size. Summing proves the estimate. Lemma 3 gives the assertion on counts. A deletion only removes terms from this maximum. Once chosen, the schedule and $b_j$ remain fixed through every smaller-count call. $\square$

## 5. From the sequence to rows

Use the lifted diagrams, cuts and restrictions in [Coset trees](Trees.md). We summarize the interfaces to the locality theorem here.

* The uncut assignments contain all tuple actions. Restricting to the diagrams based at the identity recovers old witnesses, so the attainable initial outputs agree by recognition. On inherited domains the difference group and its additive homomorphism use the actual retained tests. The composition argument in that note is needed even if all the current sections are abelian.
* At each visit take the equivariant least marks on the actual support as in Lemma 59.19. Lemma 2 and Section 3 give $r,m=O_A(w)$ and the coefficient requirement of Definition 45.15. A current position determines every earlier position on its tree path. Its pointwise perfect lift fixes these positions, so their old projected marks lie in the current mark by Lemma 59.13. This gives exactly the current positions with marks in the frame. Repeated readings of a coefficient keep the same sites and marks. When advancing to children the new star at the same frame restricts the old one. At full frame the witness test is unchanged with the additional prescription.
* For a row call keep the old star as the new entire source. The tests and the group of differences on that star are unchanged. The new subgroup preserves it, since all earlier filters are preserved over the complementary scalar. Lemma 37.18 then decreases every positive current count and fixes every zero-count position, as in Lemma 59.26. The least-mark and point calculations above work on the smaller support. The schedule is inherited even when many positions have vanished.
* At the end the short-test and child-entry arguments in [Coset trees](Trees.md) use Lemma 2 including at leaves. They give the same $O_A(w)+\Lambda_d$ charge for selecting one child, where $d$ is its original depth. Once all current actions are prescribed the separate child problems can be combined.

Use $E,F$ of Definition 60.2 with a sufficient fixed increase of the site constants. Let $R_{\rm end}$ denote the radius required at the end of the block. At stage $j$ with maximum moving count at most $u$ use radius

$$
 R_j(u)=F^{\,n-j+1+u+\sum_{k=j}^n b_k}R_{\rm end}.
$$

The successor after an exact advance uses at most $R_j(u)/F$ by Lemma 4, including the last step. At the same stage the sum of the smaller-count radii is at most $2R_j(u)/F$ for $F\ge2$. These are precisely the two estimates used in Lemma 60.5. More explicitly, Lemma 53.7 gives complete locality at the successor radius. Proposition 45.23 supplies the hereditary row cost $1+\sum_{v<u} R_j(v)$ and the floor in (45.7) by induction on $u$. Theorem 53.8 absorbs these quantities and the successor radius into $R_j(u)$ for sufficiently large absolute multiplier in $F$. This proves locality by descending induction on the stages, with the separate initial output costing at most $1+m$ more factors at the root.

Since $\log_2 F=O_A(w^3 z)$ by (53.6), the bound (1) follows. The end recurrence takes the maximum of $2E$ and the incoming radii plus their individual entering frame charges. The root row conclusion follows by Corollary 53.10 exactly as in Theorem 60.6. $\square$

## 6. Range and limitations

For example, when $L=O_A(x^{3/2})$ the logarithmic block multiplier is $O_A(x^3/\sqrt z)$ using $w=O_A(\sqrt{x/z})$. Over a path of height $O_A(\sqrt x)$ these multipliers contribute $O_A(x^{7/2})$ in the logarithm. This is a bound on the product of multipliers in the stated regime. All other lengths, admission floors and earlier comparisons must still be accounted for.

For unrestricted presentations one can use the smaller of the two complete row bounds, here and in Theorem 60.6, whenever its hypotheses hold. This comparison is made for the entire initial output of a presentation. Mixing the witness systems halfway down a branch would require a separate theorem. The examples in [Abelian steps](Depth.md) and [Deep classes](Correction.md) explain why neither bounding every $L$ by chart rank nor discarding an arbitrary deep tail gives the missing uniform estimate.
