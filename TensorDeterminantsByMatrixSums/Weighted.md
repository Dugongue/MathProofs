# Prescribed determinants by linear algebra across cuts

**Theorem.** Over each fixed finite field there is a deterministic algorithm for simultaneous determinant recovery on a pair of bilinear tensors. It also returns a minimum-cost comparison for each attainable triple, allowing additive costs on the chosen parameters. Given the binary tree and projections below, its time is

$$
  \operatorname{poly}(N)\,2^{O_q(w)},
$$

where $N$ is the input length including the decomposition, and $w$ is a sum of dimensions measured at each cut and then maximized. In particular logarithmic width suffices for polynomial time without an isomorphism oracle. The algorithm checks the supplied width bound by linear algebra in this same time. It does not require an affine description of inverse matrices.

This is a sufficient result towards [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135). There is no logarithmic width guarantee for arbitrary tensors. The proof is informal.

## 1. Parameters and equations

Let $k=\mathbb F_q$. We seek invertible matrices $F,G,H$ such that

$$
 H A(x,y)=B(Fx,Gy)
$$

for all $x,y$, and we want the possible triples $(\det F,\det G,\det H)$ on the **same** solution. Evaluating on basis pairs gives a vector $R$ of quadratic equations, to be set to zero. Take as parameters $z$ all entries of the three matrices. More generally any affine substitution for the matrices is allowed. For instance eliminate the linear equations first by Gaussian elimination. For the unrestricted answer a substitution must include every genuine comparison, or a polynomial list of substitutions must do so collectively. The default entry coordinates always suffice for coverage. Additional specified quadratic or linear equations are allowed for restricted comparisons.

For each scalar parameter specify a cost for each of its $q$ values, with nonnegative integer costs in binary. A forbidden value may be removed from its domain. Costs and domain restrictions refer to the parameters in use. Set costs to zero and allow every value for ordinary recovery. A single dummy leaf suffices if there are no parameters.

## 2. Width

Use a rooted binary tree with the scalar parameters at the leaves. For each nonroot subtree write $s$ for the variables inside and $t$ for those outside. There are two contributions to the width.

**Equations.** Write

$$
 R(s,t)=A_0(s)+B_0(t)+T(s,t)
$$

by putting the constant on one side and collecting the mixed terms into the bilinear map $T$. Supply surjective linear maps $P,Q$ onto $k^a,k^b$ respectively with

$$
 T(\ker P,\ker Q)=0.
$$

This is checked on bases. One can always take $P$ to be the identity and $Q=0$. For each pair $p,u$ of projected values use fixed linear sections to lift them to $s_0,t_0$. On $Ps=p,Qt=u$ we have

$$
 R(s,t)=L(s)+M(t),\qquad
 L(s)=A_0(s)+T(s,t_0),\qquad
 M(t)=B_0(t)+T(s_0,t)-T(s_0,t_0).
$$

Substitute $s=s_0+\xi$ and $t=t_0+\eta$ in kernel coordinates. Let $U$ and $V$ be the spans of all vector coefficients of the resulting $L$ and $M$, including constants. Ordinary formal coefficients suffice even when the field has two elements. Let $h$ be the maximum dimension of $U\cap V$ over these pairs. The equation contribution is $a+b+h$. There are $q^{a+b}$ pairs to check.

**Determinants.** For each of the three affine matrices write

$$
 X(s,t)=C(s)+D(t).
$$

Split off its constant arbitrarily between the sides. Use the sums of the column spaces of the coefficient matrices of $C$ and of $D$, respectively, including their constant matrices. Let $r_X$ be the dimension of the intersection of these two sums. Define $c_X$ the same way with the row spaces. These quantities can be computed once per cut using the original coordinates, without conditioning on $p,u$. If the combined column spaces or combined row spaces fail to span the ambient space, this matrix is always singular and we return the empty answer.

The width at this cut is

$$
 a+b+h+\sum_{X\in\{F,G,H\}}(r_X+c_X).
$$

The sum counts the three slots separately, even if their matrices coincide. Let $w$ be the maximum, taking zero for an empty set of cuts. In particular the choice of the tree is part of the bound. Fixing a tree and using a specified rule to choose projections gives an algorithm directly on tensor entries. For a prescribed logarithmic threshold one can stop the width test before enumerating any projection range exceeding the threshold.

## 3. A short list of minors

For fixed $X$ of size $m$, choose a basis of the output space consisting of a complement in the inside column span, a basis of the common space, and a complement in the outside span, in this order. Do the same in the dual input space for the row spans. Thus in suitable row and column coordinates, the matrix $C$ can use only the first and middle row blocks and first and middle column blocks. The matrix $D$ can use only the middle and last blocks.

Expanding the determinant by multilinearity in columns and then by Laplace expansion gives

$$
 \det X(s,t)=\sum_{\alpha=1}^{d_X} f_\alpha(s)g_\alpha(t),
 \qquad d_X\le 2^{r_X+c_X}.
$$

Indeed the minor of $C$ must use every first-block row and column and no last-block row or column. Choose subsets of the two middle blocks with total selected row count equal to total selected column count, including the first blocks. Multiply the corresponding minor of $C$ by the complementary minor of $D$ and the Laplace sign. An empty minor has determinant one. The fixed factor converting back to the original bases goes on one side. This expansion is valid also for singular partial matrices. Computing the $f_\alpha(s)$ on one assignment takes at most $2^{r_X+c_X}$ ordinary minor evaluations.

For a requested $\delta\in k^\times$ the equality indicator on this field is

$$
 1-(\det X-\delta)^{q-1}.
$$

Its constant coefficient as a polynomial in $\det X$ is zero. Thus for every outside assignment and every such $\delta$, this indicator is a linear functional on the same vector

$$
 \Phi_X(s)=\bigoplus_{j=1}^{q-1}f(s)^{\otimes j}.
$$

Take $\Phi(s)=\Phi_F(s)\otimes\Phi_G(s)\otimes\Phi_H(s)$. Every triple indicator is a linear functional on this vector for fixed $t$. Its dimension is bounded by

$$
 (q-1)^3 2^{(q-1)\sum_X(r_X+c_X)}.
$$

Using just the minors without the powers would preserve nonvanishing but could lose prescribed nonzero values. Keeping a linear basis avoids losing a nonempty fiber when its cardinality vanishes in the field. This use of linear independence is related to [Fomin, Lokshtanov, Panolan and Saurabh on representative families](https://arxiv.org/abs/1304.4626) and [Kundu, Nandi and Saurabh on polynomial certificates for matroid completions](https://arxiv.org/abs/2611.16333). Here the extensions must preserve three field values, as well as the equations and the cost bound.

## 4. Combining the lists

At a leaf form all permitted assignments to that variable. At an internal node form the Cartesian product of the two retained child lists, keeping actual assignments. For a nonroot node compress these candidates as follows.

For each candidate $s$ use $p=Ps$ and try all $u$. Discard this occurrence if $L(s)\notin U\cap V$. Otherwise put it into the class indexed by $(p,u,L(s))$. There are at most $q^{a+b+h}$ classes. In each class process candidates from lowest to highest total inside cost. Retain a candidate precisely when its vector $\Phi(s)$ increases the span of the retained vectors of this class. Pass up the union of the retained assignments. One may remove duplicates.

For correctness fix any outside assignment $t$ completing some candidate $s$ with a specified triple. Take $u=Qt$. Since $L(s)=-M(t)$, this occurrence was placed into its class. In that class all replacements satisfy the same equations against this $t$. If the candidate was dropped, its vector is a combination of retained vectors of no greater cost. The triple indicator takes value one on the dropped vector. It must be nonzero on at least one such retained vector, and therefore that assignment has exactly the requested triple. The outside assignment has stayed fixed.

Inductively, given any full solution, first replace the inside of the left child, keeping the entire outside of that child fixed. Then replace the right child, preserving also the new left assignment. The resulting pair occurs among the current candidates. The preceding argument supplies a retained replacement when required. At the root just evaluate every remaining solution condition, determinant and cost directly. Taking the best candidate for each triple proves the claim, including witness recovery. At no stage are linear combinations themselves returned as assignments.

Each list has size at most the number of classes times the feature dimension. Products of two such bounds, polynomial-time field linear algebra on the lists, and the bit lengths of the costs all fit the claimed time. There is no search over matrices of order $w$ at a separator, which could cost $q^{\Theta(w^2)}$.

## 5. A family with large independent matrix choices and a shared scalar

The following concise tensors give an example in which the width bound applies after elementary preprocessing. Start with the complete graph on four vertices. Replace each edge by a path, the six lengths being $3,4,5,6,7,t$ with $t\ge8$. Write $m$ for the number of vertices in the new graph. In the dual of $Y=k^m$ take the list $\mathcal L$ consisting of each coordinate $\ell_i$ and each sum $\ell_i+\ell_j$ on an edge of the new graph. Let $r=\lceil\log_2 m\rceil$ and set

$$
 X=Z=\bigoplus_{\ell\in\mathcal L} k^r,\qquad
 A(x,y)_\ell=\ell(y)x_\ell.
$$

Every mode is concise. The labels span the dual, every output block is hit on its own, and a nonzero input block can be detected by a label evaluation.

First compare $A$ to itself. The rank of $A(-,y)$ is $r$ times the number of nonvanishing labels at $y$. Thus the induced map $G$ must permute the label lines in the dual. To justify this over small fields, sum the number of vanishing labels over the vectors in any hyperplane. Its matching label lines contribute $q^{m-1}$ each and every other line contributes $q^{m-2}$. This determines the multiplicity for that hyperplane from ordinary integer counts.

The only dependent triples of distinct label lines are the two endpoints and their edge sum. Indeed three edge sums alone would require a cycle of length three since a vertex appearing once forces a coefficient to vanish. Two edge sums with one coordinate leave at least one vertex appearing once. The other cases follow from independence of the coordinates. The lines appearing in at least two triples are exactly the coordinate lines, by the minimum degree. Hence any permutation induced by $G$ gives a graph automorphism. The four vertices of degree three are distinguished collectively. The distinct path lengths force every original edge to be fixed setwise, then every original vertex and each path pointwise. Preservation of the coordinate lines and the sums along the connected graph makes $G=\lambda I$ for some $\lambda\ne0$.

Now the block $(i,j)$ of the tensor equation reads $\ell_j H_{ij}=\lambda\ell_i F_{ij}$. Distinct labels are independent in pairs. Thus only matching blocks survive, and the full answer consists of arbitrary invertible $F_i$ of size $r$ together with $H_i=\lambda F_i$ and the common scalar. The same analysis handles comparisons against an explicitly specified change of bases of $A$ by undoing those bases and translating the requested determinants. In particular one can take a diagonal change on the output without any auxiliary data, reading its nonzero factors from the entries at the corresponding labels.

Use a separate branch for each of the $q-1$ possible scalars. Order the tree by blocks, keeping each pair of corresponding entries of $F_i,H_i$ together as siblings. The equations are then disjoint scalar equalities and at most one is split at a cut. Thus $a=b=0$, $h\le1$. Each cut splits at most one matrix block, so the row and column intersections together contribute at most $4r$ for $F,H$ and nothing for the fixed $G$. This gives polynomial time even with arbitrary separate entry costs or forbidden entries on the variable blocks. A single unrestricted block has

$$
 |\mathrm{GL}_r(k)|=q^{r^2}\prod_{j=1}^r(1-q^{-j})=q^{\Theta(r^2)}
$$

choices, superpolynomial in the displayed family size. Unweighted decision for this example also follows directly from the block description. The extra flexibility is that optimizing the entry costs need not respect a group action.
