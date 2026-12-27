# Determinant recovery from nonspanning contraction vectors

Work over $k=\mathbb F_3$ with concise trilinear forms on $U,V,W$. For a projective point $[x]$ of $U$ over the algebraic closure take both image spaces of its contraction, in $V^*$ and $W^*$. Call these the two supports of the point. They are independent of vector normalization.

**Theorem.** Suppose a polynomial-size intrinsic list of projective points in one mode can be recovered on both inputs, including Frobenius action and coordinates over fields of polynomial degree. Suppose its points have rank at most $r$ and their supports span both opposite dual spaces. The entire sign coset reduces deterministically to ordinary tensor isomorphism over $k$ with polynomially many queries and $2^{O(r^2)}\operatorname{poly}(N)$ work and query size for table length $N$. The points themselves need not span. No search for points in the other modes is required.

The same conclusion holds if supports collected from several lists cover any two dual spaces. One can also include directly recovered subspaces of dimension at most $r$ in either dual. For instance the chart procedure of *Determinant recovery from long Frobenius orbits with vanishing contraction determinants* supplies points for fixed degree and rank without any bound on the number of orbits. Only the extraction part of that procedure is used.

## Transporting the supports

Recover one attainable permutation of the lists and generators of the projected source automorphisms by successive point pins and point stabilizers. For a point of degree $e$ use the actual ternary maps extended to the degree-$e$ field and mark the line by inclusion. Basis arrows $v\mapsto v\otimes c$ for field basis elements $c$ force scalar extension. For a partial assignment test all possible next images against the original tables and complete each successful prefix by the same tests. Taking one such completion for each possible next image with earlier points fixed gives stabilizer transversals, proving the generation claim. An empty transporter is detected first.

Fix such a permutation. In each covered dual, order the Frobenius orbits of supports and form successive sums of whole orbits. These spaces descend to rational spaces by Frobenius invariance, for example by uniqueness of reduced row echelon form. Use the matched order on the target, using inverse transpose for dual transport. Within one rational step extend to the orbit field and add the individual supports in order modulo the previous rational space. The refined jumps have dimension at most $r$, even with overlaps and repetitions.

The third space embeds by contraction in the product of the two covered duals. Filter the product lexicographically by the rational flags, refining one factor at a time, and intersect with this embedded space. Each rational quotient embeds in the product of two steps. Extend it separately to the field of degree the least common multiple of the two orbit lengths, at most their product. Refine by the same product construction on the two split flags and intersections. This gives jumps of size at most $r^2$. All these flags are carried to their partners by every lift of the fixed permutation.

Apply the exterior multiplication construction of *Determinant transport through large nonsplit simple factors*. On each refined quotient of dimension $d$ force its top exterior map by the successive exterior products. These require dimension at most $2^d$ over the step field. Multiply top line scalars by field multiplication and the target-to-source ratio of adapted basis determinants. The result on each rational step is a ground-field scalar, linked by field inclusion to a ternary line. Multiply over the rational flag with the same basis corrections. Dualization preserves ternary signs. All maps can be packed using distinct ports, coordinate projections and identity arrows as in that construction, then reduced by [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

Test the eight signs over the projected identity, each projected generator and one projected transporter. The identity fiber supplies the kernel image. Together with one sign triple per generator it generates the source image, which one translates by one transporter triple. This proves the theorem. The same flags mark determinants on compatible subquotients by intersection and projection, so the transfer theorem for nonconcise restrictions applies as well.

## A family where every rank-two locus misses a linear fraction

Let $p>7$ be prime and $n=7p$. Over the algebraic closure take indices modulo $n$, write $S$ for the multiples of seven and put
$$
T=\sum_i x_i y_i z_i-\sum_i x_i y_{i+1} z_{i+3}
+\sum_{i\in S} x_i y_{i+2} z_{i+5}.
$$
Use descent by cubing coefficients and shifting coordinate vectors by seven in each mode. Thus rational vectors satisfy $x_{i+7}=x_i^3$ and likewise for the other modes. Each rational space is seven copies of the degree-$p$ field. The displayed formula descends by simultaneous shift invariance.

In each mode the rank-two projective locus consists of exactly the $6p$ coordinate points outside the exceptional residue class, respectively $0,2,5$ modulo seven. In particular it fails to span in **every** mode. Nevertheless every ordered contraction pair is absolutely simple, and all nonzero rational contractions have rank at least $n/35$.

### Degeneration and the minors

Assign integer weights $c_i$ to $z_i$, equal to one on residue five and zero elsewhere. Assign weights $-(c_i+c_{i+1}+c_{i+2})$ to $y_i$ and $c_{i+1}+c_{i+2}$ to $x_i$. Both original sums have weight zero and every added term has weight one. Scaling coordinates by these powers of a parameter gives a polynomial family with special fiber the two-sum tensor. Every nonzero fiber is isomorphic to $T$.

The special fiber is absolutely simple in every pair by the support proof in *Determinant recovery from long Frobenius orbits with vanishing contraction determinants*. Failure of strict expansion at dimension $j$ is closed. Indeed it asks for a $j$-space mapping into a $j$-space under all labels, a closed incidence projected from a product of projective Grassmannians. Failure on the general fiber would persist at zero. Hence $T$ is absolutely simple too.

In any mode write the labels as $t_i$. For the special fiber the cubic minors span all mixed cubics by the cycle matching argument of the same note. Thus modulo the subspace of pure cubes the minors still span for $T$, since rank cannot increase on specialization and all nonzero fibers differ by diagonal changes.

For each exceptional label its pure cube is itself a minor up to sign. For $i\in S$ take the three rows and columns given by the three occurrences of that label. Here are the index sets after subtracting $i$, with the remaining modes in their original order.

| Label | Rows | Columns |
|---|---|---|
| $x_i$ | $0,1,2$ | $0,3,5$ |
| $y_{i+2}$ | $2,1,0$ | $2,4,5$ |
| $z_{i+5}$ | $5,2,0$ | $5,3,2$ |

In the first case the row zero forces column zero, row one forces three and row two takes five. In the second row zero forces five, row one forces four and row two takes two. In the third row zero forces two, row two then takes three and row five takes five. No other exceptional edge occurs in these windows. The unique matching proves the claim.

At every ordinary axis the rank is exactly two, so no other pure cubes occur. The minor span is therefore precisely the mixed cubics plus the exceptional cubes. This proves the locus description and the degree-three chart test in any rational frame. Indeed on a chart $\lambda(t)=1$ each cross product $t_i t_j$ is represented by $\lambda t_i t_j$. Each pure cube reduces using $\lambda t_i^2$ if $\lambda_i\ne0$. Otherwise $t_i^2$ itself is represented by mixed cubics and multiplication closure kills $t_i^3$. These linear span assertions descend.

### Coverage and the rational rank bound

For the ordinary $x_i$ the two supports have coordinate indices $\{i,i+1\}$ and $\{i,i+3\}$. Both unions are full since the omitted indices are separated by seven. The theorem thus recovers all signs using just this one locus.

Finally any nonzero rational label has at least $p$ nonzero coordinates. In each mode the diagonal entries are exactly these label coordinates and every row and column has at most three entries. Among the indices with nonzero diagonal join two indices if either cross entry occurs. The graph has maximum degree at most four, so a greedy independent set has size at least $p/5$. The corresponding submatrix is nonsingular diagonal. This proves the rational rank bound, although all the geometric points used by the algorithm have rank two.
