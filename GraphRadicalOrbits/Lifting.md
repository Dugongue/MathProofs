# Comparing orbit actions and lifting comparisons

The partition here may be any proposal. We compute comparisons preserving the partitions as systems, so the results apply even before proving that a proposed partition is invariant.

## 1. The quotient and local tables

In $Q(X,P)$ record on the cells their sizes, vertex color histograms and internal edge counts. Record on each ordered pair of distinct cells the number of cross edges. A lift necessarily preserves these data. We want the actual image
$$
        \overline S_P \le \operatorname{Aut}Q(X,P)
$$
of the partition stabilizer, with kernel $K_P$. On the truth the image is $G/K_\Delta$, which may differ from $G/R$.

Refine the quotient colors to stability, retaining prior colors and counting neighbors by vertex and pair colors. Pull the resulting colors back to the vertices as extra colors. Use common encodings for all refinements, for instance by processing all relevant pinned copies across both graphs with shared color names.

Fix $a,d\ge1$. For each cell $B$, mark $B$ as a set in the whole graph. For each $\alpha\in B^a$ with repetitions allowed, mark its entries by their positions and perform stable color refinement on the whole graph. For $x\in B$ let $C_B(\alpha,x)$ record its resulting color and the equality pattern of $(\alpha,x)$. Require **one row in each table** with all color classes on $B$ of size at most $d$. Outside vertices may help distinguish entries. No other cells need individual names.

Write $\mathcal C_D$ for groups whose nonabelian composition factors have order at most a fixed $D$. This class is closed under subgroups, quotients and extensions. Intersect a composition series with the subgroup. The factors of the intersected series embed in the original factors. Refining a cyclic factor gives only cyclic factors, and refining a factor of order at most $D$ gives factors of order at most $D$. String comparison on a polynomial-size domain under such an action takes polynomial time, giving a coset. We detail the [Luks recursion](https://ix.cs.uoregon.edu/~luks/iso.pdf) below. Retain the original permutations when acting on tuples.

To compare two tables fix a suitable source row and try all images of its tuple. Match pins and row colors, discarding incompatible counts. In the resulting coset of a subgroup of a product of symmetric groups of degree at most $d$, impose the **entire** table as a string on $(a+1)$-tuples. Unite the branches. This gives the full transporter with source group $L_B=\operatorname{Aut} C_B$. Its chosen tuple stabilizer embeds in a product of copies of $S_d$ and has index at most $n^a$.

Whenever the union is known to be a coset or empty, combine nonempty branches $f_i U_i$ by taking one $f_0$ and generating with all $U_i$ and $f_0^{-1}f_i$. These belong to the solution subgroup and the resulting coset contains every branch. Compress generators by stabilizer chains after each step.

## 2. A fixed bijection of cells

**Theorem 5.** Under the local row test one can compute all graph lifts of a prescribed cell map in polynomial time. The answer is empty or one map times $K_P$. There is no bound on link components or solvability requirement.

Check the quotient data and start with the product of the local table transporters. It includes every lift. Impose the adjacency table, with vertex colors on diagonal entries, one ordered cell pair $(B,C)$ at a time, including repeated cells. Retain the full surviving coset $fU$. The group $U$ fixes each cell setwise but can already couple all of them.

In $U$ take the pointwise stabilizer $J$ of the one or two chosen row tuples. Enumerate its at most $n^{2a}$ cosets $uJ$ by tuple images. On $B\cup C$ the image of $J$ lies in $\mathcal C_{d!}$. In each branch $fuJ$ impose the rectangle by string comparison under this image. Lift the answer using preimages of the representative and generators, adjoining the kernel fixing $B\cup C$ pointwise. Equivalently perform the string recursion on the original permutations, retaining the kernel. Combine successful branches by the coset rule, applicable since the rectangle domain is invariant under $U$.

Thus only one or two local indices enter each step. The inverse image is always taken in the **current** group, preserving earlier couplings. $\square$

## 3. Comparing the induced actions

Fix $u\ge2,h\ge0$. Require that individualizing some tuple of at most $h$ distinct cells makes $Q(X,P)$ discrete under the following process. Refine to stability and split every class of size at most $u$ into singletons, repeating until no further change. The small class splits test discreteness. They do not prescribe a matching by input order.

**Theorem 6.** The local row and quotient tests suffice for deterministic polynomial-time computation of the full partition-preserving comparison coset, including emptiness. Projection gives exactly the induced comparisons on cells. Self-comparison gives $S_P$, $K_P$ and $\overline S_P$.

**Proof.** Find a qualifying source tuple deterministically and try every corresponding target tuple. Discard a branch failing target discreteness by invariance. With corresponding pins, the induction in [Neuen, proof of Lemma 5.2](https://arxiv.org/pdf/2002.06997#page=43) gives a coset covering the quotient comparisons with source group in $\mathcal C_{u!}$. Use the trivial group on the pins and the prescribed bijection. Use the induction through complete refinement and splitting cycles until the partition stops changing over a whole cycle. It maintains a covering coset on each successive class set. The final classes are singletons, and every composition factor of the covering group embeds into $S_u$. Impose the original quotient colors and pins exactly by string comparison. The trivial group also works on an empty tuple.

Color the cells further by the isomorphism types of $C_B$, found by all pairwise table comparisons across both inputs. Restrict the quotient coset accordingly by string comparison. For a surviving representative and each source generator choose arbitrary corresponding table maps on the cells. Adjoin the independent $L_B$ in the source. This gives exactly the coset respecting the quotient constraints and local tables, since two lifts of a given cell map differ by the product of the table groups.

Impose colored adjacency by recursion on **positions** consisting of ordered pairs of cells. A call has a coset $fU$ on all vertices and a $U$-invariant set of active positions. Its action on positions is a section of a subgroup of the initial quotient group and belongs to $\mathcal C_{u!}$. Solutions form a coset if nonempty since the active union of rectangles is invariant under $U$.

* At one position the group fixes the endpoint cells setwise. Use the tuple stabilizer procedure of Theorem 5. Other cells can still move.
* For multiple orbits process them sequentially, using the entire surviving coset for the next orbit. Every remaining orbit stays invariant under each smaller subgroup.
* On a transitive domain of size $z>1$ take a maximal proper invariant equivalence relation, allowing equality. Repeatedly adjoin a pair from different classes and close under equivalence and the generators whenever the result stays proper. The induced action on the $q\ge2$ classes is primitive. By [Babai, Cameron and Pálfy](https://doi.org/10.1016/0021-8693(82)90323-4) its order is at most $q^e$ for a fixed $e$. Branch over cosets of the kernel by enumerating the image with lifts. Within each branch process the $q$ invariant classes of size $z/q$ sequentially. Combine successful branches.

There are at most $z^{e+1}$ leaves by induction, using $\sum_i z_i^{e+1}\le z^{e+1}$ for orbit splits and $q^e q(z/q)^{e+1}=z^{e+1}$ for primitive steps. The depth and overhead per call are polynomial. The same recursion on ordinary string coordinates, ending in a single color comparison, proves the string subroutine above. Unite the outer tuple branches to recover all comparisons without pins. To find the kernel stabilize the cells successively with lifts. $\square$

For instance a connected link graph of degree at most $u$ passes after one pin. Links are recognized by counts and sizes. Once a vertex is individualized, its neighbors split into classes of size at most $u$, so discreteness propagates by distance.

## 4. Counting positive words

**Theorem 7.** Suppose the source alone has exactly one successful partition word in total, yielding $\Delta$ and passes the local row test. Then positive comparison with an arbitrary target has a polynomial verifier with exactly $|\overline S_\Delta|$ words on isomorphic pairs and none on nonisomorphic pairs. Thus a polynomial bound on the **actual** induced group suffices for promise FewP. No bound on $\operatorname{Aut} Q$ is needed.

Use Theorem 5 for the identity cell map to get $K_\Delta$. Guess a graph comparison $f$ and require it to be least in $fK_\Delta$. In input order require $f(i)$ to be the smallest $f(j)$ over the orbit of $i$ under the subgroup fixing all preceding points. These are precisely the images compatible with the already fixed prefix. This gives one word per coset, hence $[G:K_\Delta]$ words.

More generally, color the recovered cells by any deterministic polynomial-time rule, even one using input order. If the quotient with these colors passes the test in Theorem 6, compute the subgroup $U$ preserving the extra colors by self-comparison. Retain the original local tables, ignoring the extra colors there. Require the least map modulo $U$ instead. The count becomes the size of the orbit of that coloring under $\overline S_\Delta$. Thus a polynomial orbit bound suffices even for a superpolynomial induced group. Taking all cells differently colored gives the first assertion.

With unique recovery on both inputs and the original Theorem 6 tests, emptiness and nonemptiness each have a unique certificate on the corresponding side of the promise. The group order and full comparison coset then also have a unique successful word.
