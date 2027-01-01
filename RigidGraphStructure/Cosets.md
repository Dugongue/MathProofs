# Moving a multiset of points in implicit permutation actions

All actions are on the right. For a group $K$ given by permutations, allow a list of distinct orbit names $i$ and subgroups $H_i\le K$ given by generators. A point is $(i,H_i x)$, with $x\in K$. Two input multisets of points have finite explicit supports and positive binary weights. The ambient indices $[K:H_i]$ need not be polynomial. The question is to return **all** $g\in K$ sending the first weighted multiset to the second, as emptiness or a representative and generators of the source stabilizer. Distinct names never mix.

This includes matching an unordered collection of local objects with a common action on their parameters. Only comparisons of two specified objects under that action are needed to encode them. Compare every pair, group the objects in the union of the lists into action orbits, choose one reference per orbit and compute its stabilizer and one transporter from it to each member. This gives exactly the displayed representation. Different choices of reference give equivalent actions. No transporter to an object outside the two lists is required.

The problem is related to [Wiebking's multiple-coset isomorphism problem](https://arxiv.org/abs/1911.11257). Here the input specifies one acting group, a list of its homogeneous spaces, and right translation inside each one.

## 1. Small steps

**Theorem 1.** Suppose there is a supplied descending normal series
$$
 K=N_0\ \ge N_1\ \ge\cdots\ge N_l=1
$$
with every term normal in $K$ and polynomially bounded step indices. Then the problem reduces in deterministic polynomial time to ordinary explicit string transport in subgroups of $K$. In particular the problem is polynomial time if also all composition factors of $K$ have bounded order, by [Luks](https://doi.org/10.1016/0022-0000(82)90009-5).

**Proof.** At level $j$ replace each point by $(i,H_i N_j x)$ and add weights at identical points. Normality makes this an equivariant projection. Initially compare just the totals by orbit name. Maintain the full coset matching the projections at level $j$. If nonempty, use its representative to pull the second list back to the same parents. The source stabilizer $U\le K$ now acts on the common occupied parents. All children of these parents, including those of weight zero, form a $U$-set. Over $(i,H_i N_j x)$ they are
$$
 (i,H_i N_{j+1} a x),\qquad a\in N_j.
$$
Enumerate using representatives modulo $N_{j+1}$ and remove duplicates. There are at most $[N_j:N_{j+1}]$ per parent. Compute each generator action by multiplication and subgroup membership. Transport the child weights as a string. Lift through the action retaining its kernel, then restore the representative. This gives the induction statement at $j+1$. At the last level no identifications remain.

There are at most as many occupied parents as original input points. In particular the step indices add in the work estimate up to polynomial factors. They need not have polynomial product. All group operations here use ordinary permutation group algorithms, including orbit traversal, membership, generator reduction and the kernel of an explicit action by adjoining that action to the original representation. $\square$

A subgroup of a product of explicitly given groups of bounded order has the required series. Intersect successively with the kernels of its coordinates. Each new index is at most the order of one coordinate group.

## 2. Arbitrarily large elementary abelian steps

At a step $N=N_j$, $M=N_{j+1}$, suppose $A=N/M$ is elementary abelian over $\mathbb F_p$, with polynomially bounded conjugation image of $K$ on $A$. There is no order bound on $A$. Here and below polynomial bounds have uniform exponents.

**Theorem 2.** Theorem 1 continues to hold allowing any number of these steps if we also allow explicit **subset-family transport** in subgroups of $K$. This operation matches multisets of subsets of an explicit permutation set, with the set elements permuted by the group and the members of the family unordered. No linear transport over a field of exponential size is used.

**Proof.** Use the same induction and alignment. For each occupied parent $b=(i,H_i N x)$ choose one child $z_b$. The entire fiber is a transitive $A$-set by right multiplication. The subgroup $M$ acts trivially by normality. The stabilizer $B_b\le A$ of $z_b$ fixes every child since $A$ is abelian. Thus
$$
 z_b a \longleftrightarrow a+B_b\in V_b=A/B_b
$$
is a coordinate system. For $g\in U$ the map to the fiber over $bg$ is affine, with linear part $L_{b,g}$ induced by $a\mapsto g^{-1}ag$. Indeed $(z_b a)g=(z_b g)(g^{-1}ag)$. The translation is the coordinate of $z_b g$.

In each $U$-orbit of parents take a dual basis at one parent. Close the basis under transport by inverse linear parts, recording the parent as well. Include the zero linear form at every parent even in dimension zero. This gives spanning lists $D_b\subseteq V_b^*$. Their total size is polynomial. A form at the original parent lifts to a form on $A$ and its transports, pulled back to $A$, vary through at most the order of the conjugation image. The extra parent coordinate costs at most the number of occupied parents. This construction does not require the original arbitrary bases to be preserved.

Use the explicit letters $(b,f,c)$, for $f\in D_b$ and $c\in\mathbb F_p$. An affine map $v\mapsto L v+w$ sends such a letter to
$$
 (bg, f L^{-1}, c+(f L^{-1})(w)).
$$
Composition of affine maps gives the action law. Encode a child of coordinate $v$ by the subset
$$
 \{(b,f,f(v)): f\in D_b\}.
$$
The subsets are nonempty, equivariant and injective on the disjoint union of the fibers. Match the family for just the occupied children, carrying their weights. If the subset routine does not allow weights, adjoin a fixed marker letter for each distinct weight. An element matches the two families exactly when it matches the two weighted projections. This proves the step without enumerating a whole fiber.

For effectiveness one may use [Kantor and Luks on permutation quotients](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). Here are more details on the linear data. In a child $(i,H_i M y)$ the preimage of $B_b$ is $N\cap (H_i M)^y$, where $D^y=y^{-1}Dy$. Compute it by first intersecting $H_i$ with $N$ and adjoining $M$, then conjugating. This particular intersection is a kernel under the quotient by the normal subgroup $N$. To locate a child $(i,H_i M y')$ over the same parent, write $y'y^{-1}=h n$ in $H_i N$, with $h\in H_i$ and $n\in N$. Constructive membership with the combined generators and collection modulo $N$ gives such a factorization. Its coordinate is the image of $y^{-1} n y$ modulo $M$ and then $B_b$. Linear coordinates in $N/M$ can also be found by successively adjoining independent generators modulo $M$ and stripping coefficients in reverse order using membership tests and at most $p$ trials each. The prime $p$ divides the order of the permutation cover and hence is at most its degree. $\square$

## 3. The product consequence

**Corollary 3.** Let $K$ be a subgroup of a product of polynomially many permutation groups $G_i$, given on the disjoint union of the coordinate domains, with
$$
 [G_i:F(G_i)]\le L^c
$$
for input size $L$ and a fixed $c$. Here $F$ denotes the Fitting subgroup. Then the two explicit operations in Theorem 2 suffice. If $K$ also has the fixed normal series of [Transport, Theorem 1](../RigidGraphComparison/Transport.md) at parameter $t$, the full cost is $2^{O_s(\log^2(t+2))}L^{O_{s,c}(1)}$ for fixed series length $s$, subject to the inputs of that theorem.

**Proof.** Kill one coordinate at a time. In $G_i$ first descend to $F=F(G_i)$ in one small step. Refine $F$ by characteristic terms with elementary abelian factors central under $F$. For example process the characteristic Sylow subgroups in a fixed order, replacing a current nontrivial $p$-group term $P$ inside the original Sylow group $S$ by $P^p[P,S]$. This decreases strictly. On $P/\Phi(P)$ the $p$-group $S$ has nonzero coinvariants by the fixed vector property on the dual, and the new term kills this quotient of coinvariants. The other Sylow groups commute with $S$. These series are computable by standard permutation group operations, or by refining the upper central series of each Sylow group by powers.

Pull this series back by the coordinate map, intersecting with the kernel of all earlier coordinates. The abelian sections embed into the corresponding sections in $G_i$, so the conjugation image on each has order at most $[G_i:F]$. The new terms are normal in $K$. Theorems 1 and 2 apply. Subgroups inherit the supplied transport series by intersection. All lists, words represented by straight-line programs, actions and subgroup descriptions can be kept polynomial in the original size, independently of the number of stages. $\square$

Only the explicit transport calls in the last cost assertion use the earlier preprint-dependent algorithms. The reductions themselves and the bounded-order product case of Theorem 1 are separate.
