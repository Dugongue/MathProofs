# When a limiting span gives an exact answer

## 1. The issue

A translator might encode solutions as points on a projective variety, and success as the existence of a basis of such points for a given vector space. A closed geometric test can supply a **limit** of spaces with these bases. Even if the limiting point scheme is finite and reduced, the basis may fail to survive. In §6 two rational tensors have exactly the same reduced six-point section in their common ambient matrix space. Both have rank seven. One has border rank six and the other has border rank seven.

We give an exact test for what a **single vector** can acquire in a limit of spans, allowing arbitrarily many cancellation scales. This yields a complete boundary test when at most one dimension of the span is lost, including when the limiting points split into a relation and unrelated spectators. The test has the following features.

* It works for rank-one matrices, squares of vectors and simple bivectors. It involves ordered subsets, quotients, and ranks of ordinary matrices over the ground field. There are no unbounded series variables.
* Whenever an arc works, there is a witness with polynomial factors of degree at most twice the number of points and with scalar coefficients that are single Laurent monomials.
* A minimal dependence of $r$ limiting points needs only **one quotient rank**. Independent losses on disjoint groups can be handled simultaneously. In general one-vector tests alone are only necessary for a whole limiting space.

For context, see [Buczyński and Landsberg on subspace rank](https://arxiv.org/abs/0909.4262), [Huang, Michałek and Ventura on the distinction between a span of limits and a limit of spans](https://arxiv.org/abs/1912.13174), and [Jelisiejew and Mańdziuk on limits of saturated ideals](https://arxiv.org/abs/2210.13579). The use of slice spaces, Grassmannians and reduced-point collision tests is standard. Our focus is the elimination of the scalar degeneration problem, with its explicit witnesses and its application to a specified section. These arguments make no claim of priority.

## 2. A finite test for moving generators

Let $F$ be a field, and use one of the following settings. Matrices are viewed as tensors with column factors, so $(A/U)\otimes(B/V)$ is the simultaneous quotient of both factors. For symmetric and alternating matrices take the same quotient on both sides. We assume characteristic different from two in these last two settings.

| Setting | Atom $P_i$ | Slot count $w$ | Projection data for a set $L$ |
|---|---|---:|---|
| Rectangular | $u_i v_i^t\in A\otimes B$ | 1 | $U=\langle u_i:i\in L\rangle$, $V=\langle v_i:i\in L\rangle$ |
| Symmetric | $u_i u_i^t\in A\otimes A$ | 1 | $U=V=\langle u_i:i\in L\rangle$ |
| Alternating | $u_i v_i^t-v_i u_i^t\in A\otimes A$ | 2 | $U=V=\langle u_i,v_i:i\in L\rangle$ |

The rectangular assertion works over any field. For the other two take $F$ algebraically closed. All three arguments use formal power series, so the rectangular assertion over a nonclosed field is about arcs over that field. In particular it is not an assertion about descent of geometric points.

**A moving presentation of $Y$.** Let $P_1,\ldots,P_r$ be a list with prescribed factors. Factors may be zero, and a bivector may have dependent factors. We ask whether one can move each factor in $F[[t]]$ with the specified constant term, obtaining $P_i(t)$, and take $c_i(t)\in F((t))$ such that
$$
 \sum_i c_i(t)P_i(t)=Y+O(t).
$$
Here $O(t)$ has all entries divisible by $t$ in the power series ring. Neither the factors nor the coefficients depend on any distinguished norm. The data include the two factors even if their current product is zero.

**The test.** Start with budget $d=0$, the list of all indices, and $Y$ in the original spaces. At any stage either finish or remove a nonempty layer $L$ of remaining indices. Conditions always use the factors in the **current quotient**.

1. To remove $L$, require some $\lambda_i\in F^\times$ for every $i\in L$ satisfying
$$
 \operatorname{rank}\sum_{i\in L}\lambda_i P_i\le d .
$$
If $a=\dim U$ and $b=\dim V$ for that layer, update
$$
 d\longleftarrow d+w|L|-a-b .
$$
Project the remaining factors and $Y$ to the quotients by $U,V$, and delete $L$.
2. To finish with remaining indices $J$, require some $\mu_i\in F$, possibly zero, satisfying
$$
 \operatorname{rank}\left(Y-\sum_{i\in J}\mu_i P_i\right)\le d .
$$

The budget counts ordinary matrix rank. It stays even for alternating forms. A candidate sequence never needs a negative budget, by the elementary inequality $\operatorname{rank}(UV)\ge\operatorname{rank}U+\operatorname{rank}V-m$ through an $m$-dimensional middle space, applied to the weighted sum. The next state depends only on the set $S$ of all indices removed so far. The factors are projected by the spans for $S$ and the budget is $w|S|-\dim U_S-\dim V_S$ by telescoping.

**Theorem 1.** A moving presentation exists if and only if the test has a successful sequence of layers. If that sequence uses $l$ layers, the factors can be polynomials of degree at most $2l$. A coefficient at layer $j=1,\ldots,l$ can be taken to be $\lambda_i t^{-2(l-j+1)}$. The unremoved coefficients can be constants.

Thus at most $2^r$ subset states and $3^r$ candidate layer transitions suffice, plus one finishing test per state. Each transition test involves at most $r$ scalar variables, nonvanishing constraints and ordinary minors, even if the original formal arcs had arbitrarily high order. A scalar rank test over a given field can itself be difficult. Over an effectively presented algebraically closed field with effective polynomial arithmetic the resulting tests are finite by ideal membership, using an extra inverse variable for any nonvanishing product. This is no assertion of polynomial time.

## 3. Necessity by block elimination

During the necessity argument allow a residual matrix of rank at most $d$ over $F((t))$:
$$
 \operatorname{rank}\left(Y(t)-\sum_{i\in J}c_i(t)P_i(t)\right)\le d,\qquad Y(t)=Y+O(t). \tag{2}
$$
Initially take $Y(t)$ to be the actual sum. In intermediate steps it is enough that the left and right factors have the stated constant terms. They may move independently even when they originally belonged to a symmetric or alternating presentation. More precisely for the latter settings write each moving atom as a matrix product through $w$ slots, whose two outer matrices at zero are the prescribed ones. Use the lengths, spans and rank tests from the table on those specializations. This permits different moving row and column quotient maps with identical specializations.

If the coefficients have no pole, reduce (2) modulo $t$ using minors to finish. Otherwise let $l_0>0$ be the largest pole order, and $L$ the terms attaining it. Multiply by $t^{l_0}$. Denote the leading-layer sum after scaling by $M(t)$ and put
$$
 R(t)=t^{l_0}\left(Y(t)-\sum_{i\in J\setminus L} c_i(t)P_i(t)\right).
$$
Then $R(0)=0$ and $\operatorname{rank}(M-R)\le d$. In particular $M(0)$ passes the layer test. Write $h=\operatorname{rank}M(0)$. Using a fixed invertible $h$-minor over $F[[t]]$, split $M-R$ as a rank-$h$ matrix $D(t)$ plus a matrix of rank at most $d-h$ vanishing at zero. This is ordinary Schur elimination, with $D$ the selected columns times the inverse pivot block times the selected rows. When $h=0$ take $D=0$.

Write $M-D=XZ$ as a matrix product through $m=w|L|+h$ slots. The first slots come from the active atoms with their scaled unit coefficients. The last $h$ slots factor $-D$ by the indicated pivot formula. At zero the product is zero. The span of columns of $X(0)$ is $U$, and the row span of $Z(0)$ is $V$ in transposed coordinates, since the additional columns and rows at zero belong to these spaces. Moreover
$$
 \operatorname{rank}(XZ-R)\le d-h.
$$

Choose coordinates adapted to $U,V$ and take the first $a$ rows of $X$ and first $b$ columns of $Z$. By a change of basis of the middle module over $F[[t]]$ we have
$$
 X=\begin{pmatrix}I_a&0&0\\ x&L'&M'\end{pmatrix},\qquad
 Z=\begin{pmatrix}T&N\\ I_b&y\\0&O\end{pmatrix},
$$
where all letters vanish at zero. Indeed choose a right inverse of the top rows of $X$, then project the first $b$ columns of $Z$ into the kernel of those rows along that inverse. They remain independent at zero because $X(0)Z(0)=0$. Complete them to a basis of the kernel by lifting a basis at zero. The last block has size $m-a-b$.

Multiply on the left by $(-x,I)$ and on the right by the block column with top block $-y$ and bottom block $I$. The product $XZ$ becomes $M'O$ of rank at most $m-a-b$. Thus the transformed $R$ has rank at most
$$
 d-h+m-a-b=d+w|L|-a-b .
$$
Divide by $t^{l_0}$. The result is (2) in the next quotient because the two projection maps reduce at zero to the ordinary quotient maps. This proves necessity after finitely many deletions.

## 4. Sufficiency with bounded poles

Use the following stronger induction assertion at budget $d$. One can write a moving presentation with up to $d$ extra rank-one terms with **free** factors in $F((t))$, used with coefficient one. In the symmetric case these are squares. In the alternating case use $d/2$ free simple bivectors. Denote the sum of these free terms by $D(t)$. Each free factor has pole order at most $l$, the number of remaining layers, and no prescribed initial value. The target identity has the form
$$
 \sum_{i\in J}c_i(t)P_i(t)+D(t)=Y+O(t).
$$
The prescribed coefficients are the monomials in Theorem 1. When finishing immediately, the required decomposition follows by ordinary matrix rank, diagonalization of symmetric forms with square roots, or symplectic pairs for alternating forms. Zero slots may be appended.

Suppose the first layer $L$ passes. The matrix $-\sum_{i\in L}\lambda_i P_i$ can be factored using $d$ free slots of the indicated type, whose initial factors lie inside the active spans. This holds by factoring within those spans. Thus at time zero the weighted active factors together with the free factors have zero product through $m=w|L|+d$ slots, with full active column and row spans $U,V$.

Use the induction assertion in the next quotient, with $d'=m-a-b$ free slots and $l-1$ layers. Lift every remaining prescribed factor to the original space, keeping its specified constant term. Let $S(t)$ be the sum of the remaining prescribed terms, with the coefficients from that recursion, omitting its free terms. Define
$$
 R(t)=t^{2l}(Y-S(t)).
$$
All entries are divisible by $t^2$. In adapted coordinates the lower right block satisfies
$$
 R_{22}(t)=t^{2l}D'(t)+O(t^{2l+1}),
$$
where $D'$ is the free sum in the quotient. We now manufacture $R(t)$ to this accuracy with the original active and free slots.

**Rectangular case.** In the constant adapted bases of §3 for the zero product, take
$$
 X=\begin{pmatrix}I&0&0\\0&R_{21}&t^l P\end{pmatrix},\qquad
 Z=\begin{pmatrix}R_{11}&R_{12}\\I&0\\0&t^l Q\end{pmatrix},\qquad D'=PQ
$$
through the $d'$ remaining slots. The product has exactly the first three required blocks and lower right $t^{2l}D'$. Undo the constant middle change of basis. The first $w|L|$ slots then have their prescribed initial factors with weights $\lambda_i$ (absorb and restore each nonzero constant on the left). The free factors have the desired initial values. In this construction $t^l$ times each recursive free factor of pole order at most $l-1$ vanishes at zero. To unscale, put $t^{-2l}$ on the active weights, and divide both sides of each free factor pair by $t^l$. These new free factors have pole order at most $l$, as required.

**Symmetric and alternating cases.** Write $\epsilon=1$ for symmetric and $\epsilon=-1$ for alternating. The active terms with their weights and the free terms are encoded by a fixed invertible form $H$ on the slots. A symmetric block is $[\lambda_i]$ and an alternating block is $\lambda_i\begin{pmatrix}0&1\\-1&0\end{pmatrix}$, using weight one on the free slots. The required product is $XHX^t$. The first $a$ rows of the constant $X$ are an independent totally isotropic frame. Choose a dual frame pairing to the identity, and make the dual frame isotropic by subtracting suitable combinations of the original rows. Explicitly, if the dual Gram matrix is $B$, add $-B/2$ times the original frame to the dual frame. The orthogonal complement is nondegenerate, of dimension $d'=m-2a$. Use a basis there giving the standard form $H'$ for the free slots of the next quotient. Hence our constant data in these adapted coordinates are the top rows $(I,0,0)$ and zero lower rows, with
$$
 H=\begin{pmatrix}0&I&0\\\epsilon I&0&0\\0&0&H'\end{pmatrix}.
$$
Take
$$
 X=\begin{pmatrix}I&\epsilon R_{11}/2&0\\0&\epsilon R_{21}&t^l P\end{pmatrix},
 \qquad D'=P H'P^t .
$$
Using $R^t=\epsilon R$ gives $XHX^t$ with the required blocks, again replacing the last by $t^{2l}D'$. Undo the constant basis changes and divide the original free vectors by $t^l$, as above. Scaling the active coefficients instead by $t^{-2l}$ gives the desired induction identity. At the initial budget there are no free terms. Finally truncate each prescribed factor at degree $2l$. Since the prescribed poles have order at most $2l$, this does not change the result modulo $t$. This proves Theorem 1.

## 5. Returning from limits of spaces

Work now over an algebraically closed field as in the table. Let $X\subset\mathbf P E$ be the Segre of simple matrices, the Veronese of squares or the Grassmannian of simple bivectors in its indicated ambient space. Let $W\subset E$ have dimension $r$. The question is whether $W$ belongs to the Zariski closure in the Grassmannian of the spans of $r$ independent points of $X$. Call this a limiting basis. An exact basis consists of $r$ such independent points already in $\mathbf P W$.

**Theorem 2.** Suppose the scheme $Z=X\cap\mathbf P W$ is finite and reduced.

1. An exact basis exists precisely when the points of $Z$ span $W$. A limiting basis requires $r$ distinct points of $Z$ such that **every** $Y\in W$ passes Theorem 1 for that same list. In particular if $|Z|<r$ there is no limiting basis.
2. If $r$ distinct points of $Z$ span a hyperplane $S$ in $W$, choose **one** $Y\in W\setminus S$. A limiting basis specializing to precisely these points exists if and only if $Y$ passes Theorem 1. Consequently if every $r$-subset spans dimension at least $r-1$, this is a complete finite test for a limiting basis. An $r$-subset already spanning $W$ needs no layer test.
3. Suppose the $r$ points form a circuit, meaning they are dependent with every proper sublist independent. Let $U,V$ be their full factor spans, of dimensions $a,b$, and let $\bar Y$ be the projection into the quotient of both factors. The single test is
$$
 \operatorname{rank}\bar Y\le wr-a-b .
$$
Thus if every dependent $r$-subset is a circuit and every such test fails, a limiting basis forces an exact basis.
4. More generally for a prescribed $r$-subset spanning $S$ of codimension $j$ in $W$, suppose $Y_1,\ldots,Y_j$ represent a basis of $W/S$. If each passes the test on a separate sublist of the $r$ points, with the sublists pairwise disjoint, a limiting basis exists.

**Proof.** Use the closure of the graph of the span map on the open set of independent $r$-tuples in $X^r$. Its projection to the Grassmannian is closed by projectivity. Each limit arises from a power series arc with independent generic tuple. To recall the standard curve argument, at a point in the closure take an irreducible component approached by the open set. Unless already in the open, cut successively by hypersurfaces through the point avoiding all positive-dimensional components through it of both the current variety and the closed boundary. Prime avoidance and the principal ideal theorem keep the boundary dimension strictly smaller locally until a curve through the point meeting the open is obtained. Normalize and complete at a point above it. The residue field is the given algebraically closed field. Projective point arcs lift to factors with prescribed initial representatives using ordinary affine coordinate charts of the product, projective space or Grassmannian.

Two limiting generators cannot coincide projectively. Otherwise normalize them by a common linear functional taking value one at their common representative and take the first nonzero coefficient of their difference. It is nonzero, annihilated by that functional, and belongs to $W$ by the moving linear equations of the span. Subtracting the polynomial equations of $X$ shows it is tangent to the affine cone at the common point. This gives a nonzero tangent to $Z$, contradicting reducedness. For any $Y\in W$, lift it to a moving vector in the varying span, possible by a Grassmann chart. Solving for its coordinates in the independent generators over $F((t))$ gives Theorem 1. This proves part 1.

For part 2, use the moving presentation of $Y$ along with the moving atoms for any $r-1$ of the specialized points giving a basis of $S$. Their $r$ limits are independent. Thus the generic moving atoms span dimension $r$ and their Grassmann limit is exactly $W$. For a circuit the first nonempty layer must use all points, since the initial budget is zero. The relation exists with all coefficients nonzero and finishing immediately after that layer gives part 3. For part 4 take the prescribed moving presentations simultaneously, keeping unused atoms fixed. A basis of $S$ and the $j$ additional vectors have independent limits as before. This proves the claimed sufficiency. For overlapping lists the separate motions might be incompatible. $\square$

**Tensor consequence.** In the rectangular case write a three-tensor with $r$ independent third slices spanning $W$. Border rank at most $r$ is equivalent to a limiting basis. Indeed a sum of $r$ simple tensors with independent slices has its slice space spanned by their $r$ rank-one matrices. Full slice rank is open and the span map is regular there. Conversely any limiting basis gives slice approximations by lifting an ordered basis of $W$ in a Grassmann chart and expanding over the moving points. This yields a degeneration by $r$ simple tensors. The same statements hold for decompositions into squares times vectors or simple bivectors times vectors in their respective settings, without claiming that the corresponding restricted ranks agree with unrestricted rank.

**Quantitative consequence.** With a certificate from parts 2–4, let $l$ be the maximum number of layers used. Choose as target slices a basis from the stationary limits in $S$ and the additional vectors. The motion of these slices is a sum of $r$ atoms times coefficient vectors. Each coefficient vector has only constants and the specified Laurent monomials. Clearing a common $t^{-2l}$ pole yields polynomial factors of degree at most $2l$ in each of the three modes, with sum
$$
 t^{2l}T+O(t^{2l+1})
$$
of degree at most $6l$. A constant slice basis change does not affect these bounds. In particular in the rectangular case
$$
 \operatorname{rank}(T^{\otimes N})\le (4lN+1)r^N
$$
with corresponding modes grouped. Indeed the sum after dividing by $t^{2l}$ is a polynomial of degree at most $4l$, so its $N$th power at zero is a linear combination of evaluations at $4lN+1$ distinct nonzero scalars. Each evaluation has rank at most $r^N$. This familiar interpolation step is the argument behind tensor degeneration bounds, as in [Christandl, Jensen and Zuiddam](https://arxiv.org/abs/1705.09379). The contribution here is the explicit uniform pole and degree bound in these cases. For $l=0$ use the constant decomposition.

## 6. An identical reduced section with opposite border answers

Work in characteristic zero. Embed three-by-three matrices as the upper left block of four-by-four matrices, with standard columns $e_i$. Let
$$
 G=\begin{pmatrix}1&1&1\\1&2&3\\1&3&6\end{pmatrix},
 \quad b=(1,2,4,0)^t,\qquad D=e_1e_1^t.
$$
Take the six individual row and column matrices of $G$ (zero outside that row or column), spanning
$$
 S=\{\operatorname{diag}(x)G+G\operatorname{diag}(y)\}.
$$
Their unique relation is the equality of the row and column sums since every entry is nonzero. Thus they form a circuit and $\dim S=5$. Each factor span has dimension three. Define
$$
 Y_+=D+e_4 b^t,\qquad Y_-=D+e_4e_4^t,\qquad W_\pm=S+\langle Y_\pm\rangle .
$$

**The section of $S$.** Write $H$ for the entrywise reciprocal of $G$, of determinant $-1/36$. If $uv^t$ has full row and column support in the three-by-three block, dividing entries by those of $G$ gives the rank-three matrix $\operatorname{diag}(u)H\operatorname{diag}(v)$. This contradicts the rank-at-most-two additive form $x_i+y_j$. If a row vanishes then $y$ is constant, and only one row can be nonzero since the rows of $G$ are independent. The column case is the transpose. Thus precisely the six indicated projective points occur.

At the atom on row $i$, a rank-one tangent has every row $k\ne i$ proportional to row $i$ of $G$. Therefore in $S$ the vector $y$ must lie in the intersection for those two $k$ of the planes spanned by the all-ones row and the row of ratios $G_{ij}/G_{kj}$. This intersection consists only of constant rows, since after dividing by row $i$ the three spanning vectors are the three rows of $H$. Hence the other rows vanish and the tangent in $S$ is radial. The column case follows by symmetry.

**The section is unchanged for both extensions.** For $W_+$, if the fourth row is nonzero, a rank-one point would require the upper block of $Y_+$ to belong to $S+F^3 b^t$ in its first three rows. It does not. The three rows of $G$ as individual matrices, its first two column matrices, the three $e_i b^t$ for $i\le3$, and $D$ have determinant $-24$ when flattened as nine columns in row-major order on the three-by-three block. For $W_-$ a nonzero fourth row would instead require $D\in S$. At the six old points the fourth row of a tangent must be proportional to the row factor of that point, and neither $b^t$ nor $e_4^t$ is such a row factor. Thus both intersections are the identical six-point reduced scheme.

**The answer changes.** Choose the first five indicated atoms and $Y_\pm$ as third slices of $T_\pm$. The quotient budget is $6-3-3=0$. The fourth-by-fourth corner is zero for $Y_+$ and one for $Y_-$. By Theorem 2 the respective border ranks are six and seven. Both ordinary ranks are seven since neither admits a rank-one basis and each last slice costs just two terms. An explicit degeneration for the plus case is obtained by writing $Y_+=\sum_{i=1}^6 c_i \dot P_i$, where $c_i=+1$ on rows and $-1$ on columns and $\dot P_i$ is a rank-one tangent at atom $P_i$. Such a sum exists since the row and column factors span their respective three-spaces and $Y_+$ has zero corner. Move each pair of factors linearly to realize its tangent. The relation divided by $t$ then supplies the missing slice.

**Unbounded additive gap with reduced sections.** The direct sum on disjoint modes of $k$ copies of $T_+$ has ordinary rank $7k$ and border rank $6k$. Its slice space is block diagonal, so every rank-one point is confined to a single block. At such a point all other diagonal blocks of any tangent vanish, and the section again consists of exactly $6k$ reduced points. Flattening and the direct sum of the displayed degenerations give the border claim.

To prove the exact lower bound, write $S_*$ for the $5k$-dimensional sum of the $S$ blocks. If $R$ rank-one matrices span a space containing the full slice space, their images modulo $S_*$ span dimension at most $R-5k$. Thus a representative for the sum of the $k$ extra slices modulo $S_*$ is a combination of at most $R-5k$ rank-one matrices. Every representative is block diagonal with rank at least two in each block, so $R-5k\ge2k$. This argument needs no additivity conjecture for tensor rank.

## 7. Simultaneous rank constraints of arbitrary size

Let generator $i$ be a tuple of matrices $P_{ih}$ indexed by a finite set of channels $h$. In each channel fix one of the three matrix types, a common size, and rank caps $\rho_{ih}$ allowed to depend on both indices. In alternating channels the caps are even. Use an algebraically closed field of characteristic different from two, or any field if there are only rectangular channels. Assume $\operatorname{rank}P_{ih}\le\rho_{ih}$. A motion can replace $P_{ih}$ by **any** power series matrix of that type and rank at most $\rho_{ih}$ with the same constant term. The scalars $c_i(t)$ must work **simultaneously** for all channels.

**Theorem 3.** Theorem 1 holds for these tuples with the following changes.

* Keep separate budgets $d_h$, initially zero. Use the same layers, weights $\lambda_i$ and final coefficients $\mu_i$ in every channel. Impose the rank inequalities separately with their respective budgets.
* In channel $h$, on removing $L$ project by the images in the current quotient of the **original** column and row spans for $P_{ih}$, $i\in L$. With dimensions $a_h,b_h$ the budget increment is $\sum_{i\in L}\rho_{ih}-a_h-b_h$. Compute these spans before multiplying projected factors together.

Successful motions admit polynomial factors of degree at most $2l$, so matrix entries can be taken of degree at most $4l$. The same $2^r$ subset states and $3^r$ layer transitions suffice, independently of the sizes, the number of channels and the caps. The rank and coefficient tests within each transition depend on these data.

**Proof.** In each rectangular channel a generator factors through $\rho_{ih}$ slots. A symmetric generator is a sum of $\rho_{ih}$ squares and an alternating one a sum of $\rho_{ih}/2$ simple bivectors. Take minimal factorizations at zero and pad them with zero slots. The spans of the initial elementary vectors on the two sides are precisely the actual column and row spans. After taking a quotient retain the vectors themselves, even when an individual projected matrix becomes zero.

Every allowed motion admits such initial factorizations after one common substitution $t\mapsto t^2$. Indeed over the power series ring successively pivot on a nonzero entry of least valuation. In the rectangular case independent row and column operations clear its column and row, since all entries are divisible by the pivot. In the symmetric case a diagonal entry of minimal valuation can be obtained by adding two basis vectors if necessary since two is a unit. Use simultaneous operations on rows and columns. In the alternating case split off the two-coordinate alternating pivot block, clearing both rows and columns by paired operations. This yields powers of $t$ times units on the nonzero diagonal entries or alternating blocks. After substitution split the doubled valuations evenly between factors, absorbing units on one side or taking square roots of units in symmetric channels (lift the nonzero constant root coefficient by coefficient). Undo the basis changes. Every positive-valuation slot now has both factors zero at specialization, and the valuation-zero slots give minimal factorizations. Their particular bases do not affect the test.

The proof of §3 applies within each channel, grouping all slots of each generator with its **single** prescribed coefficient. The scales defining the layers and the leading coefficients depend only on the shared Laurent coefficients. Conversely §4 constructs each channel independently with exactly the specified monomial scalars, since the induction uses the total number of slots and keeps the prescribed weights by groups. This proves the simultaneous assertion. $\square$

For caps independent of $i$, let $X$ be the projectivization of the direct product of the determinantal cones with their indicated types. Over an algebraically closed field parts 1–4 of Theorem 2 apply with these changes, replacing the circuit inequality by one per channel. Indeed the arc and tangent argument uses only projectivity and the reduced section, and a projective arc lifts in any affine chart to the required tuples of power series matrices. Sharing scalar coefficients while allowing independent factor motions in each channel is essential here. Theorem 3 does not remove the simultaneous-motion proviso in §5.


## 8. Greedy elimination and a bound in terms of the survivors

The exponential dependence on the original number of generators in the finite test can be wasteful. In this section use the single-channel conventions of Theorem 1 or the grouped conventions of Theorem 3.

**Theorem 4.** At any state find any nontrivial linear relation on the remaining projected matrices (tuples across channels), and immediately remove its support as the next layer. This preserves solvability for **every** target simultaneously. Repeat until the remaining tuples are linearly independent. The surviving index set, projected data up to canonical identifications and budgets are independent of the choices. If the resulting budgets are all zero, membership in the remaining ordinary span decides the question.

**Proof.** Use the nonzero coefficients of the relation as the layer weights. These give rank zero in every channel. Write $L$ for the support. After removing *any* other set $T$ the relation still holds on $L\setminus T$ since the discarded terms project to zero. Hence in every channel
$$
 d_h(T\cup L)\ \ge\ d_h(T)
$$
by the rank inequality of §2 applied to this projected zero sum. Here $T$ denotes removals beyond the current state. If the support has become empty, the budgets agree.

Given a successful sequence, insert $L$ at the front, delete those indices from every later layer and omit empty layers. After each old prefix $T$ the new quotient is a further quotient of the old one. All old matrix sums, including the final residual, therefore project to the new sums using the same surviving coefficients. Their ranks cannot increase and the budgets cannot decrease relative to the old prefix. This proves success of the modified sequence. The reverse implication is immediate.

In any terminal state without a relation, every support removable by these greedy steps must already have been removed. Indeed project the first relation to this terminal state. Any surviving support gives a contradiction. Induct on the steps, now that each earlier quotient maps to the terminal quotient. This proves uniqueness, using the telescoping formula of §2. With zero budgets only a relation could permit a further layer. $\square$

**A bound for the residual decision.** Let $n$ be the number of survivors and $p$ the maximum, over channels, of the total number of slots of those survivors in that channel. Over algebraically closed fields the decision takes at most
$$
 f(n,p)\,\operatorname{poly}(\text{explicit input size})
$$
field operations and equality tests, for a computable $f$. In Theorem 1 alone $p=wn$, so only $n$ is needed. Neither the initial number of generators nor the accumulated budgets enter $f$. For the bare arc problem the input includes the prescribed matrices or factors and explicit dimensions. The bound concerns arithmetic operations, without a coefficient height estimate.

To prove this, perform the greedy phase by linear algebra. Each remaining state and transition is computable up to its scalar rank tests by linear algebra as well. For a single channel the variable part of each tested matrix is supported in a block of at most $p$ rows and $p$ columns in adapted bases, from the surviving factor spans. Pivots in the complementary lower right block contribute a fixed rank and can be cleared using only field constants, preserving affine linearity of the upper left block. What remains has form
$$
 \begin{pmatrix}A(z)&B\\ C&0\end{pmatrix},
$$
where only $A$ depends on the scalar variables $z$. Its rank is $\operatorname{rank}B+\operatorname{rank}C$ plus the rank of $A$ modulo the column span of $B$ and the row span of $C$. Indeed adapt bases to these two spans, then use the pivots of $B$ and $C$ to clear the corresponding rows and columns in $A$. The resulting variable rank test involves only a matrix of size at most $p$ by $p$ regardless of the budget.

Impossible and automatic rank tests can now be recognized when the adjusted threshold is negative or at least the smaller dimension. Otherwise take the minors. Across all channels, retain a basis of the span of the resulting polynomials in at most $n$ scalar variables of degree at most $p$. At most $\binom{n+p}{p}$ remain. Nonzero weights are imposed by a single extra variable inverting their product. Existence for each resulting bounded format can be tested by quantifier elimination for algebraically closed fields with the coefficients as parameters (see [the compression argument](../Compression.md)). For each format this gives a finite formula uniformly over all characteristics. The number of states and transitions after the greedy phase is bounded in $n$ alone, giving the claim. This argument bounds decision given the list. Searching for lists in a geometric section is a separate task.


## 9. Scope of the return test

There are two different sources of error in a basis translation. Reducedness of a finite section forbids a collision. The layer test controls the directions created when distinct limiting points satisfy relations. Counting points or checking tangents alone misses the second source. For a circuit the extra test has size given by the two quotient spaces and involves no search for a family of motions. When many relations overlap, the single-vector analysis is still useful for exclusion but the problem of simultaneous motions remains. The test does not turn arbitrary geometric point existence into rational point existence.

[Check.py](Check.py) verifies the six-point linear algebra, an explicit polynomial degeneration, and sample layer constructions by exact arithmetic. It also compares every greedy choice with the unrestricted layer test on all 3,876 multisets of four pairs of two-dimensional binary vectors, including zero factors, against all 16 targets. These finite checks supplement the proof.
