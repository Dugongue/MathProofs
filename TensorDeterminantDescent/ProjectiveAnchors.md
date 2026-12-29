# Two projective frames with bounded point stabilizers on the lists

Let $F=\mathbf F_q$ be a fixed finite field. Write a covariant three-tensor as a bilinear map
$$
 T:X\times Y\longrightarrow Z
$$
on the duals of its first two modes. Use transporters
$$
 T'(P x,Q y)=R T(x,y).
 \tag{1}
$$
The three determinant prescriptions in this convention are $d_X,d_Y,d_Z\in F^\times$. Invert the first two requested determinants on switching from covariant tensors. In particular the special-linear condition is unchanged.

We give a single ordinary tensor comparison when two modes have accessible spanning lists of lines and the motion of those **lines** can be killed by a bounded tuple. We do not require that the linear maps be determined by the tuple. The pointwise kernel on the lists can have exponential size. A third spanning list is unnecessary, the tensor may be nonconcise, and there is no restriction on the matroids of the two spanning lists.

## 1. Statement and scope

Assume lists of projective points, that is, one-dimensional subspaces, spanning $X$ and $Y$ at the source and analogously at the target. Treat the points as labels in two separate colors, with nonzero representatives fixed in the coordinates. Repeated lines are allowed as separate labels. An ordinary comparison induces or is equipped with label bijections taking each line to its image. We permit additional conditions on the label permutation alone given by bounded-arity colored relations. There are no further restrictions on the linear maps beyond the lines and (1).

**Theorem.** Fix $a$. Suppose some tuple of at most $a$ labels at the source has the following property. Every ordinary automorphism fixing the tuple fixes every line label. Then comparison with all three prescribed determinants reduces deterministically in polynomial time to one ordinary explicit three-tensor comparison over $F$. Neither the tuple nor any comparison or automorphism generators are required as input.

For raw inputs it suffices to attach lists of polynomial size in deterministic polynomial time such that each tensor transporter extends to the lists, the same holds on the source self-comparison, and the stated tuple exists. If the lists are on the duals as in (1), use them directly. This gives a sufficient condition for the special-linear problem on raw inputs. With arbitrary extra line markings the theorem instead concerns the marked problem.

In permutation terminology the hypothesis is a bounded base size for the projected action. It is not implied merely by a polynomial order bound. For example, independent swaps on $r$ disjoint pairs together with $2^r$ fixed labels give a group of order at most the label count but require at least $r$ points in a base.

The argument differs from searching successively for images by an isomorphism oracle. It combines polynomially many possible pointed comparisons into a single test. For clarity we first describe the needed composition rules.

## 2. Arithmetic gated by ordinary comparisons

All uses of a guard mean the following condition. Given an ordinary comparison and a variable in a fixed finite abelian group, the variable is required to be zero unless the comparison succeeds. No verdict is computed in advance.

Represent such a variable by a translation between two copies of the group as a finite set, with every right translation named. Its possible maps are exactly the left translations. Fixed linear equations in additive groups are implemented by the graphs of homomorphisms and addition tables, using intermediate sums, and fixed values by matched singletons. To impose a guard, decorate zero by the source object of the ordinary comparison and every other group element by the target object. Use identical decorations on the two sides. Every nonzero translation maps the source to a target copy and conversely is possible if the two objects are equivalent. Translation by zero always works. If several guards are needed, give them disjoint decorations.

Here is the tensor implementation. Use named spaces with tensors of bounded order. A finite set is represented by its coordinate algebra with pointwise multiplication, forcing a permutation of its primitive idempotents. Relations are marked indicator tensors. At moving positions use direct sums of the decorated spaces, with the algebra acting by the projections, and the sums of the corresponding tensors supported within single positions. Each idempotent forces exactly the comparison between the appropriate summands. The same construction represents the line lists by one module of lines over each coordinate algebra and the linear map from their sum into $X$ or $Y$ giving the representatives. It imposes no preferred scaling on an individual line. Point matches, or matches of specified vectors in the ambient spaces, use ordinary marks. The resulting polynomial-size systems pack over $F$, for instance by *One three-tensor carrying three arbitrary determinant characters* with zero characters. A conjunction uses disjoint names. A polynomial disjunction uses one binary variable per guard, requiring their sum to be one and guarding by the respective tests. It is feasible exactly when at least one succeeds. Only a bounded number of successive layers of these constructions will be used.

Suppose now that a list of guards $E_{i,j}$ has exactly one true $j$ for each $i$. On this promise we can evaluate an arithmetic branching program whose edge labels are affine linear forms in the indicators $[E_{i,j}]$ over $F$. Such a program is a directed acyclic graph with a designated start and end. Its value is the sum over paths of the products of their edge labels. Use additive variables for values reaching each vertex, with one at the start. To multiply a variable $x$ by $[E_{i,j}]$, split
$$
 x=\sum_l x_l,\qquad x_l=0\text{ unless }E_{i,l}\text{ succeeds},
$$
and take $x_j$. Additivity and fixed scalar multiplication implement the other operations and the path recurrence. When there are several true guards the split is not necessarily unique, but evaluation at **any one consistent selection** of true guards gives feasible arithmetic equations, by routing the entire input of every split according to that selection.

Determinants of matrices of such affine forms admit polynomial-size programs. For a matrix with leading entry $a$, remaining row $u$, column $v$ and trailing block $B$, use
$$
 \chi_A(t)=\chi_B(t)\big(t-a-u(tI-B)^{-1}v\big).
$$
In descending powers of $t$ the new coefficient vector is obtained from the old one by a linear transformation using $1,-a$ and $-uB^jv$ for $j$ below the matrix size. This follows on expanding the inverse formally at infinity. Each matrix-power entry is a polynomial-size layered path sum using the original affine forms. Cascade the successive linear transformations from the empty matrix, replacing each transition by its own program, and read the constant coefficient with sign $(-1)^{\dim A}$. No division is required in the program. A polynomial-size list of such programs may feed a final affine equation.

## 3. Anchored branches

Choose any basis $x_i$ from the source $X$ representatives and any basis $y_j$ from the source $Y$ representatives. Let $M_X,M_Y$ be their column matrices in the given coordinates. Put
$$
 w_{ij}=T(x_i,y_j).
$$
Choose a list $\mathcal B$ of pairs indexing a basis of the span of the $w_{ij}$. If this span is all of $Z$, write $M_Z$ for the column matrix of that basis in its chosen order. Check the dimensions and the rank of the output span at both ends first, rejecting mismatches.

Take a conjunction over all possible source anchor tuples of distinct labels of length at most $a$, including the empty tuple. For each one take a disjunction over all possible ordered target images. In each branch require an ordinary comparison of the two full systems with those point matches. All further guards in the branch include these same point matches.

Call a source anchor good if it satisfies the hypothesis of the theorem. For any good anchor and any fixed image with a successful ordinary comparison, the label permutation of that comparison is unique. Indeed two such comparisons differ by an automorphism fixing the anchor. In the soundness proof we need only the conditions for this anchor. Completeness will use an actual prescribed comparison at every source anchor, so no recognition of good anchors is necessary.

Let $x'_i,y'_j$ denote the given target representatives at the images of the selected source basis labels. These are **unknown** to the reduction. Under a true comparison they are bases. Denote their column matrices by $M'_X,M'_Y$ and set $w'_{ij}=T'(x'_i,y'_j)$. If $M_Z$ was defined, use $M'_Z$ with columns $w'_{ij}$ for the same pair list $\mathcal B$. These matrices have entries affine linear in guard indicators on every good branch with an ordinary comparison. For $X,Y$ take the ordinary anchored comparisons with one more image specified. For a column of $M'_Z$ take the ordinary anchored comparisons with **both** images specified. The entries are the respective sums of known coordinates over candidates multiplied by their indicators. Thus Section 2 gives ordinary tests for equality of each of the needed determinants to a fixed value. A genuine choice of matching images yields a correct evaluation also on other branches.

## 4. Lifting the projective scalars

Fix a generator of $F^\times$ and write $[c]$ for the exponent of $c$ in $S=\mathbb Z/(q-1)$. If $q=2$ all determinant prescriptions on invertible maps are automatic, so suppose $q>2$. For an actual anchored comparison write
$$
 P x_i=\alpha_i x'_i,\qquad Q y_j=\beta_j y'_j,\qquad
 R w_{ij}=\alpha_i\beta_j w'_{ij}.
 \tag{2}
$$
Although the basis images as labels are unique on good branches, the nonzero multipliers may be highly nonunique.

For every subset of at most four of the selected source basis labels introduce weights in $S$ on all assignments to these labels of target labels and nonzero multipliers. The weight is zero unless an ordinary anchored comparison realizes the assignment. The guard just specifies the additional point matches and the images of the selected basis vectors as vectors. Require that the weights at the empty assignment give one and that summing over any one extra label and its multiplier returns the weight at the restriction. Thus every list has total weight one. Noninjective assignments have zero weight automatically. There is no column restriction. The system has polynomial size.

Define $a_i,b_j\in S$ as the singleton weighted sums of the exponents of the multipliers at $x_i,y_j$ respectively. We claim that **on a good branch**, these exponents can be used simultaneously on the chosen bases in (2) to give a tensor transporter.

To prove this, fix the common image labels. Any further $X$ line has a representative $\sum u_i x_i$ and its target representative has coordinates $u'_i$ in the $x'_i$. For one actual ordinary comparison the supports of $u,u'$ agree. For every two indices in the support,
$$
 [\alpha_i]-[\alpha_{i'}]
     =[u'_i/u_i]-[u'_{i'}/u_{i'}].
$$
Every supported two-label assignment therefore satisfies this fixed affine equation. Summing against the weights and using the marginals gives it for $a_i-a_{i'}$. All pairwise ratios agree, so the constructed map preserves this line match as well. The same holds on $Y$. This accounts also for repeated lines and for all the additional relational requirements, since the permutation is unchanged.

One true ordinary comparison shows that the $w'_{ij}$ for $(i,j)\in\mathcal B$ are a basis of the target output span. For any pair expand
$$
 w_{ij}=\sum_{(k,l)\in\mathcal B} c_{ij,kl}w_{kl},
 \qquad
 w'_{ij}=\sum_{(k,l)\in\mathcal B} c'_{ij,kl}w'_{kl}.
$$
Again the supports in these expansions agree, by (2). For every nonzero coefficient the corresponding equation is
$$
 [\alpha_i]+[\beta_j]-[\alpha_k]-[\beta_l]
    =[c_{ij,kl}/c'_{ij,kl}].
 \tag{3}
$$
This is a fixed affine equation on at most four labels. Even if these coefficients are not known to the reduction, every supported assignment on those labels satisfies (3). Summing with total weight one and using the marginals proves it for the new exponents. Consequently the map on the independent output vectors specified by (2) works on every $w_{ij}$, including zero vectors. This proves the claim. Extend to the whole output space by any invertible map between complements. When the complement is nonzero its multiplier on one basis vector realizes an arbitrary final determinant.

We finally impose the determinant requirements. Take a disjunction over the possible nonzero values $t_X,t_Y$ for $\det M'_X,\det M'_Y$, including $t_Z$ for $\det M'_Z$ only in the full-output-rank case. There are constantly many choices at fixed $F$. Use Section 3 to check these values. Require
$$
 \sum_i a_i=[d_X\det M_X/t_X],\qquad
 \sum_j b_j=[d_Y\det M_Y/t_Y],
$$
and, if the output span is full,
$$
 \sum_{(i,j)\in\mathcal B}(a_i+b_j)
      =[d_Z\det M_Z/t_Z].
$$
These are linear equations over $S$ implemented by Section 2. Determinants in dimension zero are one, and the formulas use empty sums in that case.

If the constructed comparison succeeds, an accepted branch for the good anchor has the unique image data, hence the correct matrix determinants. The scalar reconstruction produces exactly the prescribed comparison. Conversely any prescribed comparison supplies at every source anchor a winning image branch, routes each arithmetic split by its actual images, and sets weight one on each actual restriction and zero elsewhere. This proves the theorem.

The argument only uses a constant number of nested packing steps. All field computations for the input construction, including exponents in the fixed field, have polynomial cost. All final unknown maps are over $F$.

## 5. What the tuple has to determine

With actual vector labels one obtains a broader elementary version of the arithmetic argument. Consider an arbitrary ordinary marked tensor comparison having permutation labels and bounded anchors as above. Suppose the requested quantities are computable on each actual label permutation by polynomial-size arithmetic branching programs over $F$ with inputs affine in indicators of matches on bounded tuples. Require that all actual comparisons on that permutation have the specified program values. Then the same anchor conjunction, image disjunction and guarded splits evaluate prescribed values with a single ordinary comparison. In particular one may use an independent selected list of columns spanning each of several roles as long as their vector images are determined by bounded-tuple matches and given by these affine formulas. The argument applies to determinants of induced restrictions or quotients in arbitrary known frames when their entries are given in this way.

For example, on an arbitrary permutation code comparison with bounded base on the coordinates, choose an information set on the source. The images of those coordinates in a target generator matrix give the corresponding minor in transported order. Its determinant, with the known source calibration, reads the induced determinant or its inverse according to the convention on frames. No minor restrictions, Gram condition or lift to another characteristic are needed here.

In the projective theorem, fixing the basis **lines** does not suffice to determine the scalar part. The local equations in Section 4 are what allow reconstruction of a genuine common transporter. Arbitrary coupled conditions on extra linear maps do not automatically admit such equations. In particular a small abstract stabilizer, a chosen basis without transportable labels, or a bound on the number of its generators does not by itself provide the hypotheses of this proof.
