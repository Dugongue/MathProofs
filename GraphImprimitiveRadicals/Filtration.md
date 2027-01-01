# Listing small-generator subgroups and transporting their layers

We work with finite permutation groups by generators. Write $d(D)$ for the minimum number of generators of a $p$-group $D$. We use standard [permutation group operations](https://hdl.handle.net/1813/6282) and [Kantor and Luks on quotients](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). Groups need not be listed element by element. We give the details of the less direct enumeration and transport steps.

## 1. Listing subgroups by rank and index

**Lemma 1.** In a permutation $p$-group $P$ of degree at most $n$, list all $D\le P$ with $d(D)\le r$ and $[P:D]\le p^a$ in time
$$
                  p^{O(ra+r+a)}\operatorname{poly}(n)
$$
for $r\ge1$. The input generator list is understood to be compressed or charged separately. No order bound on $P$ is needed.

For a finite $p$-group $B$ use $\Phi(B)=B^p[B,B]$. The quotient is elementary abelian and every maximal subgroup has index $p$, so a generating list there lifts to generators of $B$. Its dimension equals $d(B)$. This works in presented permutation quotients $B/N$ by using $\Phi(B)N$. Compute the subgroup by normal closure of powers and commutators of generators, since the resulting quotient is abelian of exponent dividing $p$. Extract bases by membership modulo the kernel. Obtain coordinates by successively trying the $p$ possible coefficients of the last remaining basis element and testing membership in the preceding span. We only need primes $p\le n$.

Take a series $P=N_0>\cdots>N_m=1$ with each factor central of order $p$ in $P/N_{i+1}$. To descend, choose an index-$p$ kernel on $N_i$ killing $N_i^p[N_i,P]$. This quotient is nontrivial when $N_i\ne1$, since the $p$-group $P$ fixes a nonzero functional on the nonzero Frattini quotient of $N_i$ by orbit counting on its dual. The length is polynomial since $|P|\le n!$.

At level $i$ store the full preimage $B\ge N_i$ of the subgroup under construction in $P/N_i$. Put $u=d(B/N_i)$ and $j=\log_p[P:B]$. Prune for $u>r$ or $j>a$, since neither number decreases on lifting. At the next step set $C=B/N_{i+1}$ and $Z=N_i/N_{i+1}$. A lift either contains $Z$ and is all of $C$, or is a complement to $Z$ in $C$.

* If $d(C)=u$, the image of $Z$ in $C/\Phi(C)$ is zero. There is no complement, since one would be a subgroup of index $p$ missing $Z$. Inclusion is forced and keeps both parameters.
* Otherwise $d(C)=u+1$. Inclusion increases $u$ by one. The alternatives are all kernels of linear forms on $C/\Phi(C)$ taking a specified generator of $Z$ to $1$. There are $p^u$, and they give exactly the complements since each complement has index $p$. They keep $u$ unchanged and increase $j$ by one. In particular at $u=r$ one must still try the complements if the index permits.

At any fixed depth a path is specified by its choices at rank jumps. Forced steps can be reconstructed. For terminal parameters $u,j$ at that depth there are at most $\binom{u+j}{u}p^{uj}$ such paths, by counting inclusions, omissions and their labels. The depth and the work at each node apart from producing its children are polynomial. This proves the lemma. The output set is independent of the auxiliary series. Normality in $P$ can be tested afterwards.

**Alternative list.** If $t=d(P)$, all kernels of homomorphisms $P\to\mathrm{GL}_r(p)$ can instead be found in $p^{O(tr^2)}\operatorname{poly}(n)$ time for nontrivial $P$. Take $t$ generators by the Frattini test. For each assignment of invertible matrices use the paired generators acting on the original points and a disjoint copy of the $p^r$ vectors. They define a homomorphism precisely when the paired group has order $|P|$, by projection. The pointwise stabilizer of the vector set gives its kernel on the original points. This list too is intrinsic.

## 2. One matrix determines all graded actions

For $D$ put
$$
             D_1=D,\qquad D_{i+1}=D_i^p[D_i,D].
$$
This lower exponent-$p$ central series reaches $1$ by the same fixed-functional argument. Each $D_i/D_{i+1}$ is an elementary abelian central section. In particular $D_2=\Phi(D)$.

**Lemma 2.** Suppose two such groups are to be conjugated on their respective point sets. Given one proposed linear isomorphism on their Frattini quotients, one can determine the induced linear maps on **every** successive section in polynomial time, or reject if inconsistent. This only claims necessary maps. They need not lift to a group isomorphism.

Use compatible lengths and dimensions, allowing no mismatch. Modulo $D_{i+2}$ the subgroup $D_{i+1}$ is central of exponent dividing $p$. Thus $[x,y]$ for $x\in D_i$, $y\in D$ is biadditive in their classes in $D_i/D_{i+1}$ and $D/D_2$. Indeed the commutators are central there, and for fixed $x$ the resulting homomorphism on $D$ kills $D_2$. Also $x^p$ modulo $D_{i+2}$ is unchanged by changing the lift of $x$ by a member of $D_{i+1}$.

The commutators of basis lifts with first-layer basis lifts, together with the powers of individual basis lifts, span $D_{i+1}/D_{i+2}$. After factoring out the indicated commutators the power operation is additive, since the image of $D_i$ then commutes with itself. This argument includes $p=2$, when additivity before that last quotient could fail. Transport this spanning list by the maps already obtained. Check the linear relations and bijectivity. Induction proves the lemma.

It follows also that the kernel on $D/\Phi(D)$ in $\operatorname{Aut}(D)$ is a $p$-group. Indeed it acts trivially on all sections. For an elementary proof, refine these sections to a series with factors of order $p$. Induct on $|D|$ by factoring out its last central subgroup $Z$ of order $p$. The remaining automorphisms trivial on $D/Z$ and on $Z$ embed in $\operatorname{Hom}(D,Z)$ by taking their pointwise differences from the identity.

## 3. Orbit trees and coupled comparisons

For each $D$-orbit form the tree given by successive partitions into $D_i$-orbits. Its root is the orbit itself and the terminal parts are singletons. Repeated partitions can be retained as levels of width one. At a node $B$ at depth $i$ the section $D_i/D_{i+1}$ acts transitively on the children, hence regularly after removing its kernel. The kernels can vary with the node.

With one fixed matrix from Lemma 2, at any pair of corresponding nodes require an intertwining bijection of the child sets under the **same** section map for the whole level. For each possible image of one child propagate the intertwining equations on section generators, testing consistency and bijectivity. Thus there are at most as many maps as children. The maps form a coset of the source centralizer if nonempty. This handles different point kernels and repeated equivalent actions. In particular the restrictions of every genuine conjugator inducing the matrix occur. The product of these local bounds down each path is the size of the $D$-orbit, because its transitive action makes the partitions uniform there.

We record the exact lifting operation used here. Trees with local comparison lists may be stacked, with the leaves of an upper tree indexing the roots of the next forest. Each local list is empty or is a coset of a source group. For the graded lists take the identity section maps for source self-comparisons. For all uses below, composing with source self-maps preserves a comparison list and differences of two comparisons are source self-maps. Compute the initial tree comparison coset bottom up. At each paired node keep only child bijections for which all indicated subtree comparisons exist. For a fixed bijection combine the independent child cosets. Merge the successful cosets $f_i U_i$ by taking one $f_0$ and generating with the $U_i$ and the differences $f_0^{-1} f_i$. This is exact since the union is a coset by the composition properties. Use stabilizer chains to compress generators.

Now impose the original graph, or any fixed-arity relations, on this coset. Use the [tuple recursion](../GraphLocalActions/Verification.md#1-no-local-loss-bound-at-any-level-of-a-visible-tree) as follows. Make depths equal by unary padding if necessary. At a fixed tuple of nodes, split the current coset by the simultaneous image on their immediate children. Its order is bounded by the product of the local group orders at the tuple entries. Enumerate the image with representatives and retain its full kernel. In each branch the child maps are fixed, so process the ordered successor tuples sequentially with the entire surviving coset. At leaves compare relation colors. At every return the union is again a coset if nonempty, since the input source subgroup preserves the tuple region and the imposed condition is transport of all colors in that region. Merge as above.

If the product of local orders down each path is at most $B$, a fixed leaf tuple of arity $l$ is reached at most $B^l$ times. The number of tuples and depth are polynomial for fixed arity and polynomial size trees. The running time is polynomial for polynomial $B$. This operation retains constraints between different branches of the tree. In particular independently choosing a local lift and testing it once would give no such guarantee.

For a group with $d(D)=r$, all choices of the initial matrix cost at most $p^{r^2}$. The later restrictions have only the path cost above, irrespective of the dimensions of the deeper sections. This is the reason for transporting the graded action instead of guessing bases at every level.
