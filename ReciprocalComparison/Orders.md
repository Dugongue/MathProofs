# Combining order bounds without choosing a proof path

A partial reason for a symmetry group to be complete may work at one prime and fail at another. Even bounds which are individually off by a factor of two or more can together force the exact group. We give a polynomial-time verifier in which the choice of primes, the paths used for bounds and the choice among overlapping successful tests contribute **no witness bits**.

The theorem gives total languages in UP for graphs and for both ordinary and special-linear tensor comparison over arbitrary explicit finite fields. The domain is specified below in terms of the **true** action. No group, order, factorization or schedule is supplied. This construction does not require a unique full-order record theorem for general matrix groups.

## 1. The action

Use an unknown finite group $H$ inside an explicit group of transformations. We use the following concrete models.

* For graphs take the automorphism group on the vertices of the source. To test both answers at once take the group on two tagged graphs consisting of all permutations preserving the two sides or exchanging them, with an isomorphism on each side. Use the vertex action. Record the orientation by an extra two-point action on side names, even for empty graphs.
* For tensors use the two-sided group of [paired lines](../NegativeIsomorphismCertificates/Lines.md), with either determinant convention. Project to the orientation and the two projective maps on a fixed named slot. Take $H$ to be this **image**. A map in this image acts on tagged projective lines, on unordered pairs containing one line from each side and on side names. The count over a proposed orientation and proposed projective maps has a unique verification, including count zero, by [the one-mode calculation, §4](../NegativeIsomorphismCertificates/Lines.md). Indeed recover a normalized first map, use simultaneous module isomorphism for the other two, then count units with the requisite determinant equations. For each orientation multiply the counts for the two sides. Use the same explicit field, positive dimensions and dense format as in that calculation.
* Alternatively project the two-sided tensor group to the orientation and its actions on the two spaces of centers and graded commutants in [the adjoint construction](Tensors.md). Use the hypotheses of its representation lemma. Here the points can be vectors, subspaces, or pairs from the two spaces. This variant uses the fixed-record counting theorem cited there.

For each image group we have canonical encodings for its elements, multiplication, inversion, equality, and a membership check with exactly one valid certificate on members. The last assertion follows by requiring a positive exact lift count. For the projective action normalize a matrix by its first nonzero entry. For each tensor projection we can also check the size $c$ of the kernel by the same count at the identity. Every fiber of a homomorphism over a member has that size. In the graph cases set $c=1$.

Use a known positive integer $N$ divisible by $|H|$, of polynomial bit length. The factorial bound in the graph case can use the full symmetric group on all vertices times two. In the tensor case use twice the square of the product of the three general linear orders. These are multiples by Lagrange's theorem and passage to an image. A sorted prime factorization of $N$ has exactly one certificate by product, ordering and [deterministic primality testing](https://doi.org/10.4007/annals.2004.160.781). No polynomial-time factoring assertion is used.

Fix a polynomial list $B$ of points whose images determine an element of $H$. For the paired projective action take the orientation point and the paired coordinate lines followed by the pair of lines of the sums of the basis vectors. An element fixing the list has trivial orientation and both projective maps are identity. For the adjoint action pair basis vectors, using tagged vectors instead if dimensions differ. Include the orientation point. Extra points can be added. All lists, bounds and auxiliary actions are fixed by polynomial-time rules on the instance.

## 2. Short tables without a prescribed ordering

Fix a polynomial budget $b\ge1$. Call an ordering of $B$ short for a subgroup $K$ if, at each step, the orbit of the next point under the subgroup fixing all earlier points has size at most $b$. If a short ordering exists, taking the first unused eligible point in a fixed priority order always works. In fact, among any remaining points take the first from a short ordering. All its predecessors in that ordering have already been fixed, so its orbit can only be smaller. This argument also proves that every subgroup of a group with a short ordering has one.

**Lemma.** Every $K\le H$ admitting a short ordering has a unique accepted table describing it. Only such subgroups have tables. Given a short base of an overgroup and polynomially many generators of $K$, one can compute any point stabilizer in $K$ whose point has orbit of size at most $b$, returning polynomially many generators.

**Verification.** Guess the order of the base, one sorted orbit list in each row, and one element per listed image. Require membership in $H$, fixation of earlier points, the claimed image, the size bound, and the identity for the unchanged image. Use the identity as a transversal element there, and require the least possible tuple of remaining images for every **other** representative. Fix a total order on image encodings.

Let $K_i$ be generated by all representatives from row $i$ onward, with trivial last tail. Check from the bottom upward that the row is the orbit for $K_i$, and that its point stabilizer is $K_{i+1}$. For this check insist that the list be closed under the generators and inverses. With $r_y$ the representative at $y$, test
$$
 r_{sy}^{-1}s r_y\in K_{i+1}
$$
for all those generators $s$ and all listed $y$. These elements generate the point stabilizer by following the successive images along a word and telescoping. The reverse inclusion follows from the pins. To test membership in an already checked tail, successively remove the representative of the current image on the left, rejecting a missing image or a nonidentity remainder.

Now check the greedy ordering. At each step explore the orbit of each earlier-priority unused point under the suffix generators, stopping as soon as $b+1$ points appear. For minimization, the possible extensions of $r_y$ form $r_yK_{i+1}$. Successively minimize the images on later base points by multiplying on the right by the corresponding later representatives. At each step the remaining freedom is the next stabilizer. The complete base separates elements. This proves uniqueness, including all attached membership words. Conversely the actual stabilizer chain with these choices passes.

**Stabilizer calculation.** Explore the orbit by the generators, retaining an arbitrary deterministic transversal, and take the generators in the displayed formula for its stabilizer. For size control during successive orbit calculations keep the given short base of the overgroup. To reduce a list of generators, pass each through an initially empty array of slots indexed by the levels and images of the base. At a level, if the element fixes the point continue. If its image has a stored representative remove it on the left and continue. Otherwise store the residual element there and finish that insertion. A final element fixing all points is identity. The retained elements generate the same group by reversing the reductions and all lie in the group. There are at most $|B|b$ slots used, even for any subgroup of $K$.

## 3. Simultaneous tests on many sets of pins

Choose a polynomial family of sets $S$ of points, including the empty set and the full base. Auxiliary points need not be in the base. Write $H_S$ for the pointwise stabilizer, $h_S=|H_S|$, and $K_S=K\cap H_S$. Use polynomially many directed edges $S\to T$ with $S\subset T$. Neither the edges nor the sets need form a chain. Write $x$ for the ordered tuple of new points in $T\setminus S$. Then
$$
 r_{ST}=h_S/h_T=|H_S x|.
$$
An edge can be omitted if its test gives no useful information. The group $K$ is given by **one** table at the empty set.

For each set compute a subgroup $J_S\le K_S$ as follows. Start at $K$ and fix the members of $S$ in greedy order while their individual orbits have size at most $b$, using §2. If all can be fixed this gives exactly $K_S$. If the procedure stalls use the identity subgroup. It is also sound to use the subgroup generated by those original table elements that individually fix $S$ on stalling. Fix the convention in advance. For vertex actions take $b$ at least the number of vertices, so this step always gives the full $K_S$.

For each edge construct upper bounds on $v_p(r_{ST})$ for all primes of $N$. The following explicit tests may be combined by taking the minimum.

* A numerical upper bound $U$ for the number of possible images gives $\lfloor\log_p U\rfloor$ by integer comparisons. The ambient group bound always works. In a linear action an affine space of dimension $a$ containing all possible image vectors gives $q^a$. Such a cover follows, for example, by imposing the comparison equations with pins and inverse identities and projecting the linear consequences as in [paired bounds, §2](../NegativeIsomorphismCertificates/Paired.md).
* For an explicit polynomial-size cover $E$ of $H_S x$, split off the $J_S$-orbits contained in $E$. From each point search with the generators and inverses until the orbit is exhausted or leaves $E$. An orbit meeting the outside cannot occur in the true set of images. The true set is a union of the remaining orbits including $J_S x$. Take the sizes attainable by including this one and any subset of the others. Starting from the compulsory size, for each other orbit take the union of the current sizes with their translate by its size. There are at most $|E|$ positive entries to track. Keep divisors of $N$. Take the largest valuation over this list **separately for each prime**. For graphs, one can take all vertices for one-point steps, or all tuples of fixed length, and intersect with color or pinned adjacency restrictions.
* For a small proposed orbit one can try the complete list $J_S x$ itself. Explore it up to the budget. Apply [the missing-image test](../NegativeIsomorphismCertificates/Lines.md) or [the adjoint version](Tensors.md) at the chosen fixed degree to certify it as a cover. In the graph case impose permutation equations, graph preservation, the pins and exclusion of all listed images, and test membership of 1 in the degree-bounded span of equation multiples. To exclude a tuple, require at least one coordinate to differ, by setting the product of its indicated permutation entries to zero. All these checks are sound because any omission supplies a common zero. Unsuccessful checks give no extra bound. One can likewise check any longer polynomial list of candidates for containment of the orbit.

Use a fixed polynomial collection of these procedures with deterministic priorities and uniquely verified auxiliary data where required. They need only be sound for the proposed $K\le H$. No proof of a shortest path or a preferred subset of orbits is guessed.

**Propagation.** For each $p\mid N$ use variables $d_S=v_p(h_S)$. Begin with upper bounds $v_p(N)$, set the full base bound to zero and include any exact terminal values. For an edge bound $a_{ST,p}$ the two inequalities are
$$
 d_S\le d_T+a_{ST,p},\qquad d_T\le d_S.
$$
Repeatedly take the indicated minima until stationary. The integer bounds can decrease at most the number of sets times the bit length of $N$ per prime. Write $u_p$ for the final bound at the empty set. Every update preserves a true upper bound. Equivalently this takes shortest paths in a graph with the given costs and zero reverse costs. The minimizing paths can differ from prime to prime.

**Theorem.** Accept the table precisely if
$$
                   |K|=\prod_{p\mid N}p^{u_p}.
$$
The domain defined by a short base for $H$ and success of this test with $K=H$ belongs to UP. The table supplies the exact image group and the order of the original group, without any hypothesis on inputs outside the domain.

Indeed $|K|$ divides $|H|$, which divides the displayed product. Acceptance forces $K=H$. Repeating all tests with that table gives precisely the defining domain test. Conversely its true table succeeds on the domain. The empty product handles $N=1$. This proves both uniqueness and total soundness. It is also sound to use an independent numerical upper bound less than $2|K|$ as an alternative acceptance rule on the same table.

One can combine polynomially many different families of pins and bounds on this **same action**. Run every family on the same table and take the union of their constraints. The domain contains the union of their individual success domains whenever the master base permits a short ordering there. To combine several different separating bases for that action, concatenate them. Any short constituent base can go first, after which all remaining points are fixed. Thus a single greedy ordering of the concatenation suffices. Use the largest budget for this master table. If a test depends on its own ordering or representatives, reconstruct its own table from the master generators with its original budget. Explore each candidate orbit up to that budget, fix each greedy choice by the stabilizer calculation of §2, then minimize the transversals on the resulting base. The master base controls generator storage throughout. Skip the constituent if its own ordering stalls. This reproduces its original data on every success, even for the fallback using individual representatives. Membership checks already established for the master generators extend to all products by group closure. Even if different systems each leave a different prime unresolved, the combined test can succeed.

## 4. From tables to comparison

For a single graph source, append the least map from that graph to the target under right multiplication by $K$. At each vertex its image must be least among the images of the current point orbit under the subgroup fixing predecessors. This gives exactly one isomorphism on a positive comparison with verified source. For both polarities use instead the paired group in §1. The same paired argument applies to the two tensor actions. Existence of an exchanging element is equivalent to some table generator exchanging the sides. If there is none, output zero. Otherwise the number of actual maps in one direction is
$$
                      \sqrt{c|H|/2}.
$$
Indeed the unprojected paired group has two orientations and independent choices on the two sides, each having the same number of maps. Integer square root and the count at the identity cost polynomial time with the stated unique transcripts. Thus the domain conjoined with either outcome, or with any polynomial-time test of the exact count, is in UP.

There is a useful **positive-only** variant. For the tensor projective action on a single source certify its projected self-group by §§1–3, with no orientation. Guess a projected comparison, checked by a positive lift count. The projected comparisons form one right coset of the verified group. Minimize on the short base as in §2. This gives exactly one comparison word on the eligible positives. Its actual count is the size of the projected group times the fiber count. No negative certificate or target domain test is needed.

## 5. Why the separate primes matter

Take a graph with two named pairs $U,V$ and a third named set $W=U\times V$. Each pair vertex in $W$ is adjacent exactly to its two endpoints. Then $K=H=\operatorname{Sym}(U)\times\operatorname{Sym}(V)$, since the endpoint actions determine the rest. Let $u\in U,v\in V$. Use the two paths starting by fixing $u$ or $v$, then fixing both, then the full base.

To see the arithmetic effect, use deliberately coarse covers $U\cup W$ and $V\cup U$ for the two initial images. For the next step use the actual opposite named pair. Once both endpoints are pinned the remaining points are forced by their colors and incidences, so the terminal index is one. At the true table the first cover gives candidate sizes $2,6$ and the second gives $2,4$. The next steps both give size two. Along the first path the resulting order bound by divisibility is $12$, along the second it is $8$. Neither numerical bound is strictly below twice the true order. Taken together they force a divisor of $\gcd(12,8)=4$. This example illustrates the gain **for these bounds**, without a claim that the graph is difficult. The same arithmetic works independently on disjoint copies with distinct names, with the same two initial choices per copy. Chains which use only the first choice give $12^m$ and those using only the second give $8^m$, while the common bound is exactly $4^m$.

The criterion requires enough information to force the full order. For example if a prime can still divide the index after all upper tests, the equality test need not accept. The proof supplies no universal bound on short bases in succinct actions or on the strength of the available orbit covers.
