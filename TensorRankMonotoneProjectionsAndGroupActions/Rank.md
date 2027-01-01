# Polynomial feasibility at the flattening threshold

Let $k$ be a field. A matrix space is **rank-one generated over $k$** if its rank-one members over $k$ span it. The choice of field matters.

**Theorem.** From a finite system of polynomial equations over $k$ one can construct a list of linearly independent square matrices $B_1,\ldots,B_{r-1},D$ with the following properties.

* Each $B_i$ has rank one. Their span $H$ contains the identity. The remaining matrix $D$ has rank at most two.
* Over every extension field $F/k$, the space $H_F+FD$ is rank-one generated over $F$ exactly when the system has an $F$-point.
* The tensor with the listed matrices as slices has third flattening rank $r$. Its tensor rank over $F$ is $r$ in the solvable case and $r+1$ otherwise.

The construction has polynomial size for systems presented by arithmetic circuits. For a fixed system with a scalar parameter $t$, one can arrange that only **one entry of the last slice** varies, affinely in $t$. In particular all the rank-one slices and their span stay fixed.

The point of the construction is to make the entire hyperplane at infinity harmless. It has a supplied rank-one basis regardless of the equations. A single additional rank-one direction must encode a full solution.

## 1. A separated presentation

Introduce variables for arithmetic gates so that the equations are affine linear constraints and products $z_i z_j=z_\ell$. The values of the new variables are forced. For a scalar parameter, replace all its occurrences by one variable $z_*$ and include just one equation $z_*=t$.

We use two coordinate lists $x,y$ and equations

$$
 Lx=\lambda,\qquad Ry=0,\qquad
 x_{a_j}y_{b_j}=x_{c_j}+y_{d_j}\quad(1\le j\le h).
$$

The $2h$ positions $a_j,c_j$ in the first list are distinct. The $2h$ positions $b_j,d_j$ in the second list are also distinct. To obtain this form, keep the $z_i$ in the first list and copies $w_i$ in the second. For every use of a displayed bilinear equation allocate four fresh positions.

* To identify $z_i$ with $w_i$, use $x_a=0$, $x_c=z_i$, $y_b=0$, $y_d=-w_i$.
* To implement $z_i z_j=z_\ell$, use $x_a=z_i$, $x_c=z_\ell$, $y_b=w_j$, $y_d=0$.

These prescriptions are linear equations within the respective lists. All equations on the second list are homogeneous. Only the right side of one first-list equation need contain $t$. This presentation uses no division or characteristic restriction.

## 2. A linear matrix space with a distinguished entry

Use row blocks indexed by $0,*,i,p'$ for two distinguished rows, the first list, and the rows of $L$. Use column blocks $0,*,j,q'$ for the analogous data of the second list and $R$. Let $s,x,y$ vary freely and prescribe the entries

$$
\begin{aligned}
 M_{00}=M_{0*}=M_{*0}=M_{**}&=s,\\
 M_{i0}=x_i,\qquad M_{0j}&=y_j,\\
 M_{p'0}=(Lx)_p,\qquad M_{p'*}&=\lambda_p s,\\
 M_{0q'}=(Ry)_q,\qquad M_{*q'}&=0,\\
 M_{a_j b_j}&=x_{c_j}+y_{d_j}.
\end{aligned}
$$

All other entries are independent free coordinates. In particular, do not impose the linear equations of Section 1 directly on the parameters of this space.

On the chart $s=1$, a matrix has rank one precisely when every entry equals the product of its entry in column zero and its entry in row zero. The two starred sets of conditions force $Lx=\lambda$ and $Ry=0$. The private cells force exactly the bilinear equations. Conversely a solution fills every remaining cell uniquely by this product rule. The chart and the solution set correspond by polynomial maps in both directions, over every extension field.

## 3. A basis on the hyperplane

Set $s=0$. Projection to $(x,y)$ has kernel spanned by the matrix units in the free cells. It suffices to lift bases of the two coordinate lists separately to rank-one matrices.

On each first-list pair $(a_j,c_j)$ choose $e_{a_j}$ and $e_{a_j}+e_{c_j}$, using ordinary unit vectors elsewhere. For a chosen vector $u$ let $U=(0,0,u,Lu)^\top$ in block notation. Use $Ue_0^\top$ for the unit vectors. For the sum on pair $j$ use

$$
 U(e_0+e_{b_j})^\top .
$$

The extra column puts a one at the required private cell. Every other private cell is correct by disjointness. The distinguished rows vanish and column $*$ is zero.

On each second-list pair use $e_{b_j}$ and $e_{b_j}+e_{d_j}$, with unit vectors elsewhere. Write $V=(0,0,v,Rv)^\top$. The lifts are $e_0V^\top$ for unit vectors and $(e_0+e_{a_j})V^\top$ for the sum on pair $j$. Now the distinguished columns vanish and row $*$ is zero. Again all private cells have the required values. The lifts together with the free units are independent and spanning by projection. None depends on $\lambda$.

Let $D$ have $s=1$, both lists zero and all free entries zero. It is the sum of the all-ones distinguished corner and a matrix supported in column $*$, so has rank at most two. Its only dependence on $t$ is the corresponding entry in that column. The whole space is $H\oplus kD$. A rank-one matrix outside $H$ can be divided by its nonzero $s$, and a single such matrix completes the supplied basis of $H$ to a rank-one basis of the space. This proves the equivalence.

## 4. Square spaces, ranks and invertible modes

For a rectangular $m\times n$ space from the construction, take all block matrices

$$
 \begin{pmatrix} M & U\\ V & W\end{pmatrix},
 \quad U\in F^{m\times m},\quad V\in F^{n\times n},\quad W\in F^{n\times m}.
$$

The new blocks are free. Extend the hyperplane basis by their matrix units and extend $D$ by zeros. A rank-one point with $s=1$ projects to one in the original space because its corner is nonzero. The reverse direction uses zero extension. Setting $U,V$ to identities and $M,W$ to zero gives a permutation matrix in the hyperplane. A fixed permutation of columns turns it into the identity and preserves the single varying entry. All constructions are defined over the original field.

The displayed slice basis gives flattening rank $r$ and a decomposition of length at most $r+1$. Any decomposition of length $r$ expresses the slice space inside the span of $r$ rank-one matrices. Equality of dimensions forces this to be a basis of the very same space. Conversely a rank-one basis gives such a decomposition, with the change of slice coordinates invertible. Thus rank $r$ is equivalent to restriction from $\sum_{i=1}^r e_i\otimes e_i\otimes e_i$ with the third map invertible and the first two maps arbitrary. This also explains why the source is fixed when only $t$ varies.

All dimensions, list lengths and entries require only polynomial-size descriptions. Conversely, to test rank-one generation write each input slice as a linear combination of $r$ unknown outer products, where $r$ is the dimension of the independent input list. These are polynomial equations. For general one-invertible-mode restriction use the tensor equations together with an inverse matrix variable. Consequently both questions are equivalent to polynomial feasibility under polynomial-size reductions in the usual explicit field model. This treats one invertible mode. Ordinary tensor isomorphism requires all three.

## 5. Nonisomorphic tensors separated by rank only over large extensions

For each $k\ge 1$ there are two tensors over $\mathbb Q$, and likewise over $\mathbb F_5$, of the same format with first two dimensions $O(k)$ and third dimension $r=O(k^2)$, differing in just one entry, with the following properties.

* Over every finite extension of degree less than $2^k$, both have rank $r+1$. Their slice spaces have **identical sets** of rank-one matrices in the common ambient matrix space.
* Over an extension of degree $2^k$ one has rank $r$ while the other still has rank $r+1$. In particular they are nonisomorphic even over an algebraic closure.

Use the two parameter values $t=0,1$ in the system

$
 t=1,\qquad x^{2^k}=2.
$

More explicitly introduce $z_*=t$ and separately require $z_*=1$, retaining both equations even at specialization. Use $k$ squarings and the same presentation in both instances. This gives the claimed dimensions by counting rows, columns and free cells. Only the right side of the parameter equation changes. The $t=0$ system is inconsistent everywhere. With $t=1$ the least extension degree giving a point is $2^k$. Over the rationals this follows from Eisenstein's criterion at 2. Over $\mathbb F_5$ a root must have multiplicative order $2^{k+2}$ since 2 has order four. Conversely a cyclic group of order divisible by $2^{k+2}$ in an extension contains such a root, since the $2^k$-th powers of its subgroup of that order comprise the unique subgroup of order four. The exponent of 2 in $5^j-1$ is $2+v_2(j)$ for $j\ge 1$. Indeed it is two for odd $j$ by reduction modulo eight, and each doubling contributes exactly one via $5^j+1$. This proves the assertion in both fields.

Until a point appears, all rank-one matrices of either space belong to the common hyperplane $H$, so the two sets agree exactly. In fact the rank-one loci in the two **slice coefficient spaces** also coincide there, since the ordered bases of $H$ are identical. Over an algebraic closure only the second system has a point. Rank is invariant under invertible changes in all three modes, giving the separation. This is a statement about these particular invariants. Other invariants may distinguish the tensors already over the ground field.

There is also an exact counting formula. Over a finite extension $F$ of cardinality $Q$, the number of projective rank-one directions outside $H_F$ in the square space equals

$
 Q^{m+n}\,\#\{\text{solutions in }F\}.
$

Indeed each such direction has a unique representative with $s=1$. Before padding the product rule gives a bijection, including the forced gate variables. Padding freely extends the pivot column by $n$ entries and the pivot row by $m$ entries. All other entries are then forced. The final column permutation preserves this count.

## 6. A fixed rational pencil

Use the Davis–Putnam–Robinson–Matiyasevich theorem to fix an integer polynomial whose existential integer solutions, with a nonnegative integer parameter $t$, represent a recursively enumerable complete set. Natural-number quantifiers can be replaced by integer quantifiers using sums of four squares. Invoke the Diophantine definition of the integers in the rationals stated by [Bhargava and Burungale, arXiv:2611.16130v2](https://arxiv.org/abs/2611.16130v2) on each integer unknown. The result is a fixed system over $\mathbb Q$ with that same set of admissible nonnegative integer parameters.

Apply the construction with $t$ introduced as in Section 1. **Using the cited Diophantine definition**, for one fixed format and fixed $r$, deciding between ranks $r$ and $r+1$ on this single-entry family is recursively enumerable complete. So are rank-one generation and the corresponding one-invertible-mode restriction problem. Enumeration of rational witnesses gives the upper bound. This answers the rational questions in the [restriction ladder, Section 4](../TensorRestrictionDecidabilityLadder/Proof.md) with the indicated external input. The equivalence over arbitrary fields does not depend on that input. The proof uses division by a nonzero pivot and makes no integral assertion.

## Provenance

[Kolin Huang’s rank-one basis argument](https://github.com/kolinhuang0427/open-math-results/blob/9e38b0df294ff9d76b13035a53a43b37ca5b7f79/targets/ivanyos-1307.6429-rank1-basis/PROOF.md) motivated the anchored hyperplane approach. The private product cells and separate lifts here allow unrestricted polynomial systems in place of Boolean feasibility. Compare [Ivanyos, Karpinski, Qiao and Santha](https://arxiv.org/abs/1307.6429) on finding generators under a promise, and [Shitov](https://arxiv.org/abs/1611.01559) on general tensor rank. The decision problem here asks for spanning over the specified field. Existence after extension is a different question. This is an informal proof with no claim of priority.
