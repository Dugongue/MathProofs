# Subspace transport by successive radicals on large simple modules

Fix $k=\mathbb F_q$. Suppose $P$ is given as a permutation group with composition factors embeddable in $S_t$, $t\ge5$. Let $M$ be a supplied subquotient of a permutation module over $k$ for $P$. Include the permutation domains, submodules and quotient maps in the input length $N$. We seek all elements of $P$ carrying $S\le M$ to $S'\le M$. Initial cosets are allowed by pulling the target back. A nonempty answer consists of one representative and generators of the source stabilizer.

**Theorem.** There is a polynomial-time computable parameter $r$ of $S$ giving deterministic bit complexity
$$
                 2^{O_q((r+\log(t+2))^2)}(N+2)^{O(1)}.
$$
Start at $S$. Whenever a $P$-invariant symmetric or alternating bilinear form on $M$ restricts nontrivially to the current subspace, replace the subspace by its radical for that restriction. Choose the first such form in fixed ordered bases of the two spaces of invariant forms. Stop when neither space gives one. Run the same descent on the annihilator in the dual module. Take $r$ to be the smaller final dimension.

There is no bound on intermediate radical dimensions, on the number of steps or on dimensions of simple constituents of $M$. The algorithm uses the [explicit transport corollary of Ye, Chu and Lin](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/chapters/24-degree.tex) as an external result. In the example below all simple constituents have unbounded dimension, every single invariant pairing leaves a large radical, and the descent finishes with dimension zero.

## Vector transport and the terminal comparison

Vector transport in any supplied permutation subquotient $A/B$ reduces to internal coset intersection. Restrict scalars to $\mathbb F_p$, so the permutation module becomes a direct sum of copies of a prime-field permutation module $F$. Represent $F\rtimes P$ by independent translations on fibers of size $p$ over the permutation domain and include the original faithful action of $P$. This group has composition factors embeddable in $S_{\max(t,5)}$. For lifts $a,b\in A$ of two vectors use the subgroup
$$
          H=\{(u a-a+z,u):u\in P,\ z\in B\}.
$$
The cocycle identity gives generators from lifts of generators of $P$ and translations by a basis of $B$. Intersect with the coset $\{(b-a,u):u\in P\}$ and project to $P$. The result is precisely vector transport. The cited intersection algorithm gives an exponent $O(\log^2(t+2))$ and a fixed polynomial in explicit size and $t$.

For subspaces of dimension $r$, write their inclusions $F_1,F_2:k^r\to M$ in arbitrary bases. Solve $u F_1 v^{-1}=F_2$ by vector transport under $P\times\mathrm{GL}_r(k)$. Use the natural permutation action on all $q^r$ vectors. The natural module is a quotient of the free module on those vectors. Tensor products and duals of permutation subquotients are again such subquotients using Cartesian products and dual coordinate bases. In particular the Hom space required here is available. The new composition parameter is at most $\max(t,q^r,5)$, and projection to $P$ gives the terminal answer. Dimension zero needs no test.

## Reversing one radical step

At each step use the same form on source and target. It is found by generator equations on the original ambient group. Rank or dimension differences reject. Invariance guarantees that any match carries the recorded radicals to one another.

Suppose a step used $\beta$ and took $L$ to $R$. Having already compared the two radicals, pull back the target by a representative and restrict the group to the stabilizer $P_R$ of $R$. Both larger spaces now contain $R$ and lie in $R^{\perp_\beta}$. In the common module
$$
                 D=R^{\perp_\beta}/R
$$
the descended form may be degenerate, but it restricts nondegenerately to $C=L/R$. Define $e_C:D\to D$ by $e_C(v)\in C$ and
$$
               \beta(e_C(v),c)=\beta(v,c)\quad(c\in C).
$$
Linear algebra gives a unique map with image $C$, the identity on $C$. Thus matching the two larger spaces is exactly conjugating their projectors. Necessity uses invariance and uniqueness. Sufficiency uses the images and inverse image in $R^{\perp_\beta}$. This is vector transport on $\operatorname{End}(D)$ by the preceding construction.

Every step uses a subgroup on the original permutation domain. Use closure under subgroups as in [Ye, Chu and Lin, Chapter 3](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/chapters/03-graph-reduction.tex). Construct $D$ each time directly as a subquotient of the original permutation module by taking preimages. Thus the domain for endomorphisms only uses the square of the original permutation domain, regardless of descent length. Compress generators by stabilizer chains. There are at most $\dim M$ strict drops. This proves the theorem including the dual option.

## Two covered modes with no short-support hypothesis

For tensors $T:X\otimes Y\to Z$, suppose that the possible first two maps are covered by a specified joint coset of $P$, with $X,Y$ supplied as permutation subquotients. After pulling back by its representative one need only transport $S=\ker T$ inside $M=X\otimes Y$. A rank mismatch rejects. Apply the theorem and map the resulting permutation generators to pairs of matrices. Compute the kernel of this pair action by vector transport on a list of basis vectors of both modules, using direct sums of permutation domains. Divide the permutation stabilizer order by this kernel order.

On the image of $T$ the third map is uniquely determined by descent from the other two. In original bases choose an extension on a complement for the representative and each generator. For image rank $a$ and codimension $j$, the kernel of projection to the pair consists of the identity on the image with arbitrary invertible complementary block and arbitrary shear into the image. It has order $q^{aj}|\mathrm{GL}_j(k)|$ and elementary generators. Thus all transporter counts and witnesses for prescribed determinants follow by multiplying the two group orders, generating the determinant image in $(k^\times)^3$ and translating by the representative. Store witness products in this constant-size group. Every attainable triple has the same count, the stabilizer order divided by the image size. This applies in particular to TI and TI_SL. An imposed coset gives the corresponding restricted comparison.

## Filtered comparison with dense graded relations

In [Theorem 2 on two filtered modes](../FilteredTensorComparison/Filtered.md), write $b$ for the largest local block dimension and retain the specified joint block permutation coset with composition parameter $t$. Drop the entire hypothesis on short generators of the graded relations. For each graded kernel $S_i\le W_i$ use the radical parameter above, computed for the initial diagonal group after pulling back by the prescribed block matching. Let $r$ be the maximum of these parameters. Then TI and TI_SL with these flag and block restrictions, including witnesses and simultaneous determinant counts, take deterministic time
$$
                 2^{O_q((b+r+\log(t+2))^2)}(N+2)^{O(1)} .
$$

Indeed the diagonal group is the extension by the independent local general linear groups, on the disjoint union of the block vector sets. Its composition parameter is at most $\max(t,q^b,5)$. Each grade on either input is a quotient of a permutation module on its block vector sets via the map taking each basis element to its vector. Thus $W_i$, a tensor product of two grades, uses a permutation domain of size at most $q^{2b}(N+2)^{O(1)}$. Compute the transporter of each graded kernel under the initial group by the theorem above. Intersect these cosets in that group by the same explicit intersection theorem. There are polynomially many intersections, and the resulting coset is exactly the one needed at the end of Section 1 of the filtered proof. Sections 2 through 5 then handle the strictly triangular maps, the full kernel and the third mode without further support conditions. The domains used to descend a radical are discarded after each graded comparison. Only the original diagonal group action is needed in subsequent sections.

## Application with no supplied group

Consider a raw injective pencil $A:W\to\operatorname{Hom}(V,U)$ over $k$. Use a fixed integer $s\ge1$. Decompose as a two-vertex module with arrow labels fixed. Group indecomposable summands by the subspace $D\subseteq W^\vee$ spanned by their entries. Form
$$
 E=\bigoplus_D D,\qquad K=\ker(E\to W^\vee),
$$
with the sum map. Let $K_0$ be spanned by all relations supported on at most $s$ blocks. Let $b=\max_D\dim D$ and form the graph on the blocks with two distinct blocks adjacent when some such relation meets both. Assume this graph connected of maximum degree $\Delta$. Color by block dimension.

Fix a source root and try every target root. Use the [bounded-degree graph theorem of Ye, Chu and Lin](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/chapters/01-introduction.tex) on the rooted colored graphs. Colors including the root may be marked by a pendant path of length one plus a positive color index at every vertex and two extra leaves there, so the old vertices are exactly those of degree at least three. The rooted automorphism group has composition parameter $\max(5,\Delta)$ by fixing successive balls and using the neighbor permutations at the preceding ball. Extend it by independent general linear maps on the blocks acting on the disjoint union of their vector sets. This gives parameter at most $\max(5,\Delta,q^b)$.

Use Ye, Chu and Lin's string transport twice. First preserve the multiset of strict summand types at each ordered basis of a block. For such a basis take the coefficient matrices of the pencil summands in it, comparing by strict module isomorphism to assign common colors. Second preserve the membership colors in $K$ on words of support at most $s$. The domains have sizes at most $q^{b^2}(N+2)^{O(1)}$ and $q^{bs}(N+2)^{O(s)}$. The resulting matches carry $K_0$ onto its counterpart. The remaining task on each feasible rooted branch is to transport $K/K_0$ in $E/K_0$. This is a permutation subquotient by the block vector sets. Apply the theorem there with the surviving permutation group.

Use the source self-group after the two string tests fixing the chosen root. Its action is the same one for every nonempty rooted coset. Take $r$ for that action on the source relation. The total bit bound is
$$
             2^{O_{q,s}((1+b+r+\log(\Delta+2))^2)}(N+2)^{O_s(1)}.
$$
One may use any fixed deterministic source root. The residual relation dimension $\dim(K/K_0)$ does not enter the exponent. Check corresponding dimensions, degrees and connectivity before incurring the associated costs on the target.

These block matches are exactly the possible label actions. Strict basis changes preserve entry spans. Label changes permute the strict summands up to strict equivalence by Krull–Schmidt. Conversely a block match carrying $K$ to its counterpart descends to $W^\vee$, and the strict types guarantee that the induced label action lifts to the two endpoints. Use a fixed successful match and the rooted self-stabilizer with one self-match for every attainable root image to recover the full action. On block vectors the label action is faithful since the blocks span. Compute the order by a permutation stabilizer chain and lift generators and a representative by strict module isomorphism. The kernel on the endpoints is the unit group of the strict endomorphism algebra $F$. Its order is $|\operatorname{rad}F|\prod_j|\mathrm{GL}_{d_j}(k_j)|$ for the semisimple quotient $\prod_j\operatorname{Mat}_{d_j}(k_j)$. Its determinant image is generated by lifts of one diagonal matrix per factor whose first entry has norm generating $k^\times$. Indeed the radical kernel acts unipotently, and determinants on each endpoint are products of the norms of factor determinants raised to their simple multiplicities. This gives all prescribed counts and witnesses as above.

Use [Chistov, Ivanyos and Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) for finite algebra and module decomposition and [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) for strict module isomorphism. For each prime dividing $q-1$, start with an element generating the corresponding primary part of $k^\times$ and extract successive roots of that prime degree in $k_j$ until reaching the full primary order there. Each extraction exists by cyclicity, and its degree is bounded since $q$ is fixed. The norm then generates the primary part downstairs. Combining the parts gives the required lifts without searching for a generator of the entire extension field.

## A separation on large irreducibles

Work over $\mathbb F_3$. For a power of four $m\ge4$, let $H_a$ be the Sylvester matrix of order $a$, the iterated tensor power of the order-two matrix with rows $(1,1),(1,-1)$. Then $H_a^{\mathsf T}H_a=aI$. Give each of $W_1,W_2$ dimension $5m$ and put $X=W_1\oplus W_2$. Inside $X$ form a $5m$-dimensional space $K$ by a direct sum on disjoint coordinates as follows.

* Inside $W_1$ use the graph of $H_m$ on $2m$ coordinates. Do the same independently inside $W_2$.
* Between the remaining coordinates of the two spaces use the graph of $H_m$ on $m$ coordinates from each and the graph of $H_{2m}$ on $2m$ coordinates from each, directed from $W_1$ to $W_2$.

Let $D$ be the diagonal sign change negating the output half of every graph. Then $K\cap DK=0$. Let $Y$ have dimension $m$ with a chosen basis. In $X\otimes Y$ use the relation
$$
              S=\bigoplus_j K_j\otimes k y_j,
$$
where at least one $K_j$ equals $K$, at least one equals $DK$, and every $K_j$ is one of these two. Take $T$ to be the quotient map by $S$. It is concise by the zero intersection, the properness of each $K_j$ and surjectivity.

Use independent signed cyclic permutation groups on $W_1,W_2,Y$, each generated by all individual sign changes and a full cycle. These give supplied permutation sources on signed coordinate vectors with composition parameter five. Each natural space and each of the two tensor blocks $W_i\otimes Y$ is simple. Indeed projections onto individual indices are obtained from differences of sign changes and the identity, and the cycles connect all indices. The group order is exponential in $m$. This is the covered comparison with the specified group action.

Every invariant bilinear form on $X\otimes Y$ is a scalar $a$ times the dot product on the first tensor block plus a scalar $b$ times the dot product on the second. Distinct coordinates have different sign characters and the cycles act transitively within each block. On each copy of $K$ or $DK$ its restriction on the four graph summands has matrices
$$
                     2aI,\qquad 2bI,\qquad (a+b)I,\qquad (a-b)I .
$$
At least one coefficient vanishes for every $(a,b)$ over $\mathbb F_3$. Thus every single invariant form has radical dimension at least $m^2$ on $S$. For a nonzero pair exactly one coefficient vanishes. On that radical another invariant form restricts nondegenerately. The descent finishes with $r=0$ in two steps.

Finally both $S$ and its annihilator have growing minimum coordinate support. For a nonzero vector $v$ of length $a$, its translates on the elementary abelian group of order $a$ span a space of dimension at least $a/|\operatorname{supp}v|$, since the union of supports of a basis of translates covers all coordinates. In the Sylvester transform these translates differ by diagonal signs. Their span therefore has dimension at most $|\operatorname{supp}(H_a v)|$. The product of the two support sizes is at least $a$. The same argument works on the dual graph, which exchanges the two halves and uses the negative transpose. Every nonzero word in either relation space thus has support at least $2\sqrt m$. The two-step calculation requires no bounded-support generating set and no small simple constituent on either input mode.
