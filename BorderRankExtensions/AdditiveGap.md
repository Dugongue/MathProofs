# Hardness of approximating border rank within any fixed additive error

**Written proof for independent review.** For each fixed positive integer $s$, there is a polynomial-time reduction from graph three-colorability to the following promise on an integer three-tensor $T$ with $r$ linearly independent symmetric matrix slices.

* **Yes.** The slices span a space with a basis of binary squares. In particular, the ordinary tensor rank over $\mathbb Q$ is $r$.
* **No.** Every nonzero complex combination of the slices has matrix rank at least $s+1$. Both the complex border rank and the complex border cactus rank are at least $r+s$.

The tensor rank and border rank conclusions allow arbitrary, nonsymmetric summands. They hold for ordinary and Euclidean border rank over the reals as well. Thus approximating any of these ranks within any prescribed constant additive error is NP-hard, by choosing $s$ larger than twice the error. The same promise also gives hardness of approximating the **minimum nonzero matrix rank in the slice space** within any fixed factor. In the yes case that minimum is one. The no case has an inverse-polynomial relative distance from the border-rank-at-most-$(r+s-1)$ locus.

The size of the construction grows as $m^{O(\log^2(s+1))}$ for $m$ input vertices. Section 6 first treats rectangular slices and then reduces the symmetric construction’s exponent to $O(\log(s+1))$ and obtains a conditional lower bound for growing additive errors. Neither construction gives a fixed multiplicative gap in tensor border rank. The construction uses the selector of David Ganz, [*Complex Tensor Border Rank Is NP-Hard*](https://hexagonmath.org/2612.02001v1). The change is to test completeness of at least one among many independent partial assignments, imposing that requirement only at the highest available degree. This makes every low-rank moment matrix reveal a solution while letting one coloring span the whole section. To prevent a signed combination of invalid assignments from cancelling, we attach short products of labels to the missing-part functions.

## 1. The selector and the space of moments

Take a simple graph $G$ on $m\ge1$ vertices. We use the classical NP-completeness of [three-colorability](https://doi.org/10.1016/0304-3975(76)90059-1). Form a multipartite compatibility graph with two lists of $m$ ordinary parts and a selector part. Each ordinary part represents a vertex of $G$ and has four labels, three genuine colors and a dummy. The selector labels are $1,2$. Between different ordinary parts of the same list, forbid only equal genuine colors at adjacent vertices of $G$. The two lists are completely joined. Selector $b$ is compatible with everything except the dummies in list $b$. There are no edges within a part.

A partial assignment is any clique, including the empty one. A full assignment meets every part. Its selected list yields a coloring. Conversely a coloring supplies full assignments with either selector. A crucial stronger property is that **all affine linear functions of the label indicators vanishing on the full assignments are spanned by the missing-part functions**
$$
g_P=1-\sum_{i\in P} x_i
$$
whenever a coloring exists. Indeed, fix the coloring on the selected list and make the inactive list all dummies. Changing just one inactive dummy to any color shows that coefficients within that part are equal. Either list can be inactive. Coloring both lists permits toggling the selector and gives the same conclusion for its part. Evaluation on a full assignment fixes the constant coefficient. This argument works over every field.

Set $b_0=\lfloor\log_2 s\rfloor$, $h=2(b_0+1)$ and $d=2h$. Take $d$ independent copies of the compatibility graph, making every pair from different copies compatible. Thus a tuple of partial assignments is a clique of the joined graph. For each clique $S$ let $x_S=\prod_{i\in S}x_i$, including $x_\varnothing=1$. These functions on partial assignments form a basis over any field, since their evaluation matrix is the subset incidence matrix, triangular with diagonal ones. Multiplication is union of sets, with a nonclique product interpreted as zero.

**Enlarged set of generators.** In each copy $b$ retain all label indicators $x_i$ and include also the functions
$$
 z_{P,S}=g_P x_S,\qquad |S|\le b_0
$$
with $P$ any part and $S$ a clique in that same copy. Each generator is idempotent. Let $D_b$ be the span of the $z_{P,S}$ in copy $b$. Whenever there is a coloring, the functions in the span of $1$ and these enlarged generators that vanish on full assignments are exactly $D_b$. Indeed all the new functions vanish there, and the affine linear assertion above handles the rest.

Write $F_j$ for the span of products of at most $j$ enlarged generators across all copies, including the empty product. Consider linear functionals $\ell:F_d\to K$ over a field $K$ satisfying
$$
 \ell(z_1\cdots z_d)=0
 \qquad(z_b\in D_b). \tag{1}
$$
Index rows and columns by all formal products $u$ of at most $h$ enlarged generators, including $1$, and put
$$
 H_\ell(u,v)=\ell(uv).
$$
Products are evaluated as functions, so linear dependencies of these functions cause no ambiguity. The symmetric matrix space of all $H_\ell$ subject to (1) is $W$. Every generating product for $F_d$ occurs as an entry by splitting it into two products of length at most $h$. Thus the representation is injective. Let $r=\dim W$. For the construction use $K=\mathbb Q$. Pad $G$ with isolated vertices so that $m\ge b_0+2$. Then $r>0$. Indeed the product of $b_0+2$ dummy indicators from distinct ordinary parts of one list in the first copy belongs to $F_d$ and is independent of the products in (1). In the original clique basis its degree in that copy is $b_0+2$, while each product in (1) has degree at most $b_0+1$ in that copy. This check is important since the new functions can obey additional dependencies on a no instance.

### Construction and conditioning

All spaces needed here are explicit. Expand products in the original clique basis using the multiplication table. Only cliques of size at most $(b_0+1)d$ occur. It suffices to test (1) on the given generators of the $D_b$. Compute bases of $F_d$ and its indicated subspace by rational elimination, then the quotient dual and its image $W$. For padded $m$ these matrices have dimensions $m^{O(\log^2(s+1))}$, since the number of generators is at most $m^{O(b_0+1)}$ and we use products of length at most $d$. Expanding each product involves at most $5^d$ terms. Determinant bounds give polynomial bit complexity for each fixed $s$. The same rational spaces extend to the indicated complex spaces since all these linear ranks are preserved.

Choose a rational basis of $W$ orthogonal for the Frobenius inner product. For example subtract from each original basis vector its projection onto the earlier original vectors using their Gram matrix. These are rational linear systems of polynomial bit size. Scale each resulting matrix by a power of two to have norm between one and two, testing squared norms by rational comparisons. Clear all denominators with one common positive multiplier and use the matrices as the slices of $T$. The multiplier also has polynomial bit length. These choices give the conditioning used in Section 5.

## 2. Why the yes case spans

Suppose $G$ is colorable. Call a tuple valid if at least one copy is full. Evaluation at a valid tuple satisfies (1), and its matrix is a binary square. We show that these evaluations span all functionals specified by (1).

For copy $b$ let $V_b$ be its full space of functions on partial assignments, and $N_b$ the subspace vanishing on full assignments. In $\bigotimes_b V_b$ the subspace vanishing on valid tuples is precisely $\bigotimes_b N_b$. Indeed the kernel of restriction to tuples full at $b$ has $N_b$ in that factor and unrestricted other factors. Intersect these kernels in bases adapted to $N_b$.

Project each $V_b$ modulo constants. The projection is injective on $N_b$, since there exists a full assignment. On $F_d$ the tensor product projection kills every monomial except those using one enlarged generator from each copy. Thus its image lies in the tensor product of the spaces spanned by the enlarged generators modulo constants. Inside that tensor product, the intersection with the image of $\bigotimes_b N_b$ is the tensor product of the individual intersections. This follows by choosing bases for the intersections and extending them to bases for the two spaces and then for the ambient spaces.

Each individual intersection is the image of $D_b$ by Section 1. Hence a function in $F_d$ vanishing on valid tuples agrees after projection with a combination of products in (1). Both lie in $\bigotimes_b N_b$, where the projection is injective. This proves equality before projection. Dualizing proves the spanning claim. Selecting a basis of evaluations gives ordinary tensor rank $r$, since the coefficients expressing the slices in this basis supply the third factors and flattening gives the lower bound.

## 3. A small-rank moment matrix is atomic

The following argument uses only the clique multiplication table. It applies over any field and does not require positivity. Suppose $H_\ell$ has rank at most $s$. We prove that $\ell$ is a weighted sum of at most $s$ evaluations on tuples of partial assignments. If the rank is $k$, exactly $k$ distinct tuples suffice and are necessary.

**A plateau from divisors.** Let $H_j$ be the principal matrix indexed by products of length at most $j$. Put $j=b_0$. We claim that $\operatorname{rank}H_j=\operatorname{rank}H_{j+1}$. In $H_{j+1}$ every row already belongs to the span of the rows of degree at most $j$. Otherwise there is a product on a set $S$ of $j+1$ distinct generators whose row is outside that span. Write $u_D$ for the product on $D\subseteq S$. The $2^{j+1}$ rows indexed by all these subsets in the larger matrix $H_h$ would be independent. Indeed, if a nontrivial relation holds, choose a largest subset $D$ with nonzero coefficient. Test the relation on all columns of the form $u_{S\setminus D} v$ with $v$ a product of length at most $j+1$. These lengths fit in $h$. By idempotence the $D$ term becomes the row of $u_S$ tested on $v$. Every other term with nonzero coefficient uses only a proper subset of $S$, since no other such subset contains $D$. This contradicts the choice of the row. Independence in $H_h$ would give rank at least $2^{j+1}>s$. Symmetry now gives the same spanning assertion for columns, proving the plateau.

At this plateau take the space $F_{j+1}$ with bilinear form $\langle f,g\rangle=\ell(fg)$ and quotient by its radical to get $V$. Its induced pairing is nondegenerate. The classes of $F_j$ span $V$ by equality of ranks. Multiplication by each enlarged generator $x_i$ (here $i$ ranges over the entire generator list) on these representatives defines an endomorphism $P_i$ of $V$. Indeed if $f\in F_j$ represents zero, then $\ell(x_i f g)=\ell(f\,x_i g)=0$ for every $g\in F_j$, which tests against a spanning set. These maps are self-adjoint. Moreover
$$
 \langle P_i P_l [f],[g]\rangle
   =\ell(x_l f x_i g)
 \qquad (f,g\in F_j).
$$
Thus the $P_i$ commute, are idempotent, and have zero product for incompatible labels. They simultaneously diagonalize over the ground field by splitting into kernels and images. Every joint eigenvalue pattern is the evaluation pattern of a partial assignment. Indeed the original indicators are zero or one and incompatible labels cannot occur together. For each new generator the relation $z_{P,S}=(1-\sum_{i\in P}x_i)x_S$ (using original labels on the right) holds on the class of $1$ because the right side uses at most $j+1$ factors and multiplication up to that length computes the corresponding class. It therefore holds on all of $V$ by commutativity and cyclicity. Since $[1]$ is cyclic by the monomial description, each nonzero joint eigenspace is one-dimensional. They are mutually orthogonal and nondegenerate. The pairing on the components of $[1]$ therefore gives nonzero weights, one per eigenspace. Denote the resulting sum of evaluations by $\ell_0$.

For every monomial of degree at most $j+1$, its class is the corresponding product of the $P_i$ applied to $[1]$. Splitting a monomial into two such pieces and pairing proves that $\ell_0$ agrees with $\ell$ through degree $2j+2$.

**Minimal-degree argument.** The difference $\eta=\ell-\ell_0$ has matrix rank at most $2s$ and vanishes through degree $2j+2$. If a nonzero moment remains, choose a shortest product with nonzero value under $\eta$. Write $S$ for its set of enlarged generators and $D\ge 2j+3$ for its size. Repetitions are excluded by idempotence. Write $x_S$ for their product in this argument. Take rows indexed by all $\lfloor D/2\rfloor$-subsets of $S$ and columns by their respective complements. The resulting submatrix is diagonal with all diagonal entries $\eta(x_S)$. Indeed each other union is a proper subset of $S$. Both sizes of indices are at most $h$, and the rank is $\binom D{\lfloor D/2\rfloor}\ge\binom{2j+3}{j+1}>2s$, impossible. For $j=0$ the right binomial is three and $s=1$. For $j\ge1$ it is at least $2^{j+2}$ by induction starting at ten and more than doubling at each step. Thus the representation is exact through degree $d$. The number of terms equals the rank, since it is the rank of $H_{j+1}$ and the full matrix is a sum of that many rank-one matrices.

**Interpolation on a small set of bits.** On any $q\ge1$ distinct bit patterns all functions can be interpolated by polynomials of degree at most $\lfloor\log_2 q\rfloor$. To isolate some pattern, split on a coordinate that varies and keep the smaller nonempty class. Repeat until one pattern remains. The product of the chosen literals is its indicator on the set and uses at most $\lfloor\log_2 q\rfloor$ factors. Remove this pattern and repeat on the remainder. These polynomials have a triangular evaluation matrix with diagonal ones, proving the claim.

Now impose (1) on a nonzero such functional with $k\le s$ atoms. Suppose an atom is invalid. Choose one missing part in each copy at that atom. By interpolation on the original labels, pick a polynomial of degree at most $b_0$ that singles out the atom among these $k$ patterns. Multiply by the product of the chosen missing-part functions. The result is a combination of products from (1). Indeed expand the polynomial into monomials, group labels by copy and observe that each copy contributes a missing-part function times at most $b_0$ labels. The functional takes the nonzero weight of our chosen atom on this expression, contradicting (1). Hence every atom is valid. With no coloring this is impossible, so every nonzero $H_\ell$ has rank greater than $s$.

## 4. From minimum matrix rank to an additive gap

Here is the general bound used above. If a tensor has $r$ independent third slices and every nonzero matrix in their span has rank at least $\mu$, then
$$
 \underline{\mathrm R}(T)\ge r+\mu-1 .
$$
Indeed, for a sum of $q$ simple tensors one can kill $r-1$ summands by a nonzero linear functional on the $r$-dimensional third space, leaving a matrix of rank at most $q-r+1$. For convergent approximants normalize these functionals and take a subsequential limit. The resulting matrix for the original tensor is nonzero by slice independence and retains the upper bound on rank. Apply this with $\mu=s+1$.

The same estimate holds for complex border cactus rank. Use the closure of spans of finite schemes of length at most $q$ in the three-factor Segre, allowing nonreduced schemes. For a tensor in the span of such a scheme $Z$ with independent slices, trivialize the three line bundles of linear forms on $Z$. This is possible since $Z$ is a disjoint union of spectra of local Artinian algebras. With $A=H^0(Z,\mathcal O_Z)$ of dimension $\operatorname{length} Z$, the trilinear form is
$$
 (a,b,c)\longmapsto \varphi(f(a)g(b)h'(c))
$$
for three linear restriction maps into $A$ and a linear functional $\varphi$ on $A$. Indeed it annihilates every linear equation vanishing on the embedded scheme, so it factors through restriction, extending the resulting functional linearly. In particular $h'$ is injective and $\dim A\ge r$.

Choose an ideal of $A$ of codimension $r-1$ using a composition series of its regular module. The factors have dimension one since the field is algebraically closed. Some nonzero $c$ maps into this ideal, and multiplication by its image has rank at most $q-r+1$. The matrix contracted by $c$ has at most that rank. Existence of such a nonzero $c$ is closed, by projective elimination of $[c]$ from the minors. If the slices are dependent, a zero contraction suffices. This proves the same lower bound after taking closure. The argument uses no additivity assumption for border rank.

The gap also survives every grouped tensor power, with thresholds $r^a$ and $r^a+s$ for $a\ge1$. The slice space is $W^{\otimes a}$. Any nonzero element has a nonzero submatrix in $W$ obtained by fixing the other row and column letters. Thus its minimum rank is at least $\mu$. The yes decomposition tensors directly. For each fixed power the construction remains polynomial in the input size.

## 5. Uniform robustness of the low-rank obstruction

For fixed $s$ there is an $\epsilon_s>0$ independent of graph size such that on every no instance, every $H_\ell\in W$ with maximum absolute entry one has max-entry distance at least $\epsilon_s$ from the complex matrices of rank at most $s$. This is an existence statement for the constant.

Suppose otherwise. Take a sequence of no instances with such normalized matrices approaching rank at most $s$ in max-entry norm. On any bounded number of original vertices, restricting to the induced graph gives the same moment construction with all corresponding selector and dummy labels. Every identity remains true under restriction, since partial assignments on the restricted graph extend by leaving unused vertices empty. Each restricted matrix is a principal submatrix. On a subsequence with fixed labelled induced graph, one may take a further subsequence to get an entrywise limit satisfying (1) and of rank at most $s$.

Choose bounded vertex subsets and a subsequence for which the rank $k$ of such a limit is as large as possible. It is positive because one entry of modulus one uses a bounded number of vertices. The maximum exists since the ranks are integers bounded by $s$. Call these labelled subsets the core. By Section 3 the limit on the core consists of exactly $k$ distinct valid atoms with nonzero weights. Fix one atom $a$ and its weight $c$. By Section 3 choose a polynomial $p$ of degree at most $b_0$ in original label indicators that is one at $a$ and zero at the other core atoms.

For each original label $i$ in the entire current graph, including the selectors in each copy, round
$$
 \ell(p x_i)/c
$$
to the nearest of zero and one with ties settled arbitrarily. Here the core labels in $p$ are identified with the current core. The degree bound ensures that the moment is available. A rounded tuple cannot be valid on a no instance. Its failure has a bounded witness, either two incompatible labels both present, or one completely missing part in every copy. Choose a witness for each graph, enlarge the core by the original vertices involved, and pass to a subsequence with the same labelled configuration of core and witness, including the same rounded bits there. Take a limit on these enlarged sets.

This second limit has rank at least $k$ by restriction and at most $k$ by maximality. Its $k$ valid atoms therefore restrict bijectively to the $k$ core atoms with unchanged weights. To see this explicitly, restriction must leave $k$ distinct atoms or the rank would drop. Two representations by at most $k$ atoms are identical after merging equal patterns, since among their at most $2k$ distinct patterns each can be singled out by an original-label polynomial of degree at most $\lfloor\log_2(2k)\rfloor\le d$. Thus the limiting ratios on the witness are exactly the bits of the unique extension of $a$. Rounding must agree with these bits eventually. A valid extension cannot have the selected failure, a contradiction.

### Distance for the tensor

Divide the integer tensor by its common scaling multiplier for this calculation. Write $n$ for the side of its square slices. Any unit vector of third-mode coefficients contracts the tensor to a matrix of Frobenius norm at least one by orthogonality, hence of max-entry norm at least $1/n$. Its Frobenius distance from the matrices of rank at most $s$ is at least $\epsilon_s/n$. Every tensor of complex border cactus rank at most $r+s-1$ has a unit contraction to a matrix of rank at most $s$ by Section 4. Using that contraction on the difference does not increase the Frobenius norm. The original normalized tensor has Frobenius norm at most $2\sqrt r$, so the relative distance is at least
$$
 \frac{\epsilon_s}{2n\sqrt r}.
$$
Common rescaling preserves the relative bound. In particular the same separation holds for ordinary complex border rank and real Euclidean border rank at the larger threshold. The argument does not estimate $\epsilon_s$ as $s$ grows.

## 6. Rectangular matrices and a growing additive gap

Allowing rectangular slices gives size and bit complexity $m^{O(\log(s+1))}$ instead of $m^{O(\log^2(s+1))}$. The following adjustment retains the rank dichotomy, including the power and border cactus conclusions. A yes basis consists of binary outer products with possibly unequal factors.

Keep $j=\lfloor\log_2 s\rfloor$, but now let $h=4(j+1)$ and $d=2h$. Give original labels cost zero and each added generator $z_{P,S}$ cost $|S|$. A total cost bound is imposed in addition to length.

* Use all products of at most $h$ original labels as rows.
* Use all products of length at most $h$ and total cost at most $j$ as columns.
* Use the span of products of length at most $d$ and total cost at most $j$ for the moment domain. Impose (1) on tuples of generators $z_{P_b,S_b}$ with $\sum_b |S_b|\le j$.

The entry functions span the moment domain. At most $j\le h$ factors have positive cost, and they can all be put on the column side. The remaining factors are original labels or cost-zero missing-part functions. For the latter expand $g_P$ into constants and labels if needed on the row side. Positivity of the slice dimension follows as before from a product of $j+2$ dummy indicators.

### Spanning on yes instances

In copy $b$ let $U_b(c)$ be the span modulo constants of generators of cost at most $c$, and let $\overline N_b$ be the image of the functions vanishing on full assignments. The mixed projection of the moment domain is
$$
 \sum_{\sum c_b\le j} \bigotimes_b U_b(c_b).
$$
As before, only products using exactly one factor in each copy survive. Intersecting this displayed sum with $\bigotimes_b\overline N_b$ gives the same sum with each $U_b(c_b)$ replaced by $U_b(c_b)\cap\overline N_b$. To check this choose in each quotient a basis adapted to the increasing filtration $U_b(c)$ and the single subspace $\overline N_b$. At each stage extend the chosen basis of the previous intersection to a basis of the new intersection, then complete the previous basis and those new vectors to a basis of the stage. Complete at the end in the same way. The assertion follows on tensor products of basis vectors. Each individual intersection is spanned by images of $z_{P,S}$ with $|S|\le c_b$, by the affine assertion of Section 1. Hence the projection argument of Section 2 proves spanning under the modified (1).

### Excluding low rank

Suppose the rectangular matrix has rank at most $s$. Its square submatrix using only original labels on both sides has rank at most $s$. The proof of Section 3 on this submatrix gives at most $s$ weighted partial assignments agreeing with the functional on all original-label monomials through degree $2h$. Indeed the plateau proof needs only $h\ge2(j+1)$, and the minimal-degree proof still works through degree $2h$. Subtract their evaluations on the entire rectangular matrix. The residual has rank at most $2s$.

If it is nonzero, take a shortest admissible product on which the residual does not vanish. Among products of that length choose one minimizing the number of cost-zero missing-part factors. There are none of these, since expanding such a factor into constants and labels yields a nonzero term of shorter length or of the same length with fewer such factors. No generator repeats by idempotence.

Write $p$ for the number of positive-cost factors and $q$ for the number of original labels. We have $p\le j$ and $p+q\le2h$. On expansion the original degree is at most $p+q+j$, so $p+q+j>2h$. In particular $q>2h-2j$. Choose as rows all $h$-subsets of the $q$ labels and as columns their respective complements multiplied by all $p$ remaining factors. The column lengths are $q-h+p\le h$ and their costs are at most $j$. The residual submatrix is diagonal by minimality. Its rank is
$$
 \binom qh \ge 2^{j+2}>2s ,
$$
since $h$ and $q-h$ are both at least $j+2$ and already $\binom{2j+4}{j+2}\ge 2^{j+2}$. This contradiction proves exact agreement on all entries. Finally the interpolation argument of Section 3 uses at most $j$ original labels **in total** in each monomial, so its products with the chosen missing parts are covered by the modified (1). This proves the no case.

### Complexity consequence

A product in this construction has an encoding by $O(h+j)$ labels, part names and delimiters, and expands into terms of degree at most $2h+j$ in the original clique basis. Thus all enumeration and rational linear algebra, including bit lengths and the common rescaling, take $m^{O(\log(s+1))}$ bit operations for padded $m$. All constants in this exponent are absolute. The uniform bound follows by using exact polynomial-time linear algebra on matrices with these dimensions and entries of bit size $O(d+1)$ before elimination, with only a constant number of successive elimination stages.

Let $N$ be the bit length of the resulting explicit tensor input. For every fixed $0<\alpha<1$, a deterministic polynomial-time algorithm estimating any of the indicated tensor ranks to additive error at most
$$
 2^{(\log_2 N)^\alpha}
$$
would imply $\mathrm{NP}\subseteq\mathrm{QP}$, where $\mathrm{QP}$ denotes deterministic quasipolynomial time. Indeed choose a positive integer $\beta$ with $\alpha(1+\beta)<\beta$, and use $s=2^{\lceil\log_2 m\rceil^\beta}$. For all sufficiently large graphs padding is unnecessary, and $\log_2 N=O((\log_2 m)^{1+\beta})$. Thus twice the error is less than $s$ for large $m$. Comparing the estimate with $r+s/2$ decides three-colorability in quasipolynomial time. Finitely many small sizes can be solved by enumeration. This is a conditional consequence for a growing gap, distinct from the unconditional polynomial-time reductions for every fixed additive error.

### The faster bound with symmetric slices

In fact the same running time is available for symmetric slices. Here are the changes needed to keep track of the two cost budgets.

Use $h=6(j+1)$ and $d=2h$. On **both** sides take all products of length at most $h$ and total cost at most $j$. The moment domain is the span of products admitting a split into two such lists. Impose (1) on every tuple of generators admitting this split. As before, expansion into the original clique basis uses degree at most $2h+2j$, and a product has description length $O(h+j)$ in labels and delimiters. The dimension is positive by the same dummy-indicator argument.

In the mixed projection proof, the index set for the sum of tensor products is now the set of cost vectors $(c_b)_{b=1}^d$ admitting a partition of the copies into two sets of size $h$, each of total cost at most $j$. This set is closed under coordinatewise decreases. Hence the same adapted basis proof applies to the sum over these vectors. It gives exactly the specified vanishing subspace and proves the yes case.

For the no case again subtract the atomic representation from the original-label submatrix on both sides and evaluate the difference on the full domain. If any residual is nonzero choose a shortest product with nonzero residual and with as few cost-zero missing-part factors as possible. As before these latter factors are absent. Let $p$ and $q$ count positive-cost factors and original labels respectively. Now $p\le 2j$ and $p+q+2j>2h$, so $q>2h-4j$. Fix one admissible split of the product, with $p_1,p_2$ positive-cost factors on the two sides. Preserve the positive-cost factors of this split on their respective sides. For rows take these row factors times all $(h-p_1)$-subsets of the original labels. For columns take the column factors times the corresponding complements. Each column has length $p_2+q-h+p_1\le h$ and the costs stay within their budgets. Both $h-p_1$ and $q-(h-p_1)$ are at least $j+2$. Off the diagonal the product shortens by idempotence, while remaining admissible since repetitions can simply be removed from the two lists. Thus the rank is at least $2^{j+2}$, again impossible. The final isolating test has total cost at most $j$ across all $d$ copies, so any balanced partition admits it.

This gives the growing-error consequence even with symmetric slices. The fixed-$s$ robustness proof also applies. In any restriction to an induced graph the same split conditions hold, every moment in the domain is a linear combination of entries, and the low-rank atomic representation and its uniqueness are unchanged.

