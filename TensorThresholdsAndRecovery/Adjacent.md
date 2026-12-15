# Two adjacent ranks and a simultaneous subrank test over every field

Let $F$ be a field. A circuit system has variables, the literal $1$, and equations of the forms $uv=w$, $u+v=w$ and $u=v$. Integer polynomial feasibility reduces to this format by repeated squaring, doubling, and auxiliary variables. Zero can be defined by $z+1=1$, and negatives by addition to zero.

**Theorem.** From the system one can construct in deterministic polynomial time a binary tensor $T$ of format $N\times N\times r$, $r\ge N$, simultaneously for all fields. All three flattenings have full rank. The $r$ slices are symmetric, each with at most eight ones and matrix rank at most two. Its ordinary rank $R$ and subrank $Q$ satisfy

$$
(R_F(T),Q_F(T))=
\begin{cases}
(r,N)&\text{if the system has a solution in }F,\\
(r+1,N-1)&\text{otherwise}.
\end{cases}
$$

A basis of $r+1$ rank-one matrices spanning a space containing the slices can always be supplied. The construction also supplies a restriction to the unit tensor of size $N-1$ and a formal degeneration to the unit tensor of size $N$.

For every $k\ge 1$ we have

$$
R_F(T^{\otimes k})=r^k\quad\Longleftrightarrow\quad\text{feasibility over }F\quad\Longleftrightarrow\quad Q_F(T^{\otimes k})=N^k.
$$

Powers group corresponding factors. In the negative case no nonzero auxiliary tensor restores equality with the product of the third flattening ranks. No auxiliary tensor with first two dimensions equal to $a\ge 1$ restores subrank $Na$ either.

## The two branches

We describe a symmetric matrix space $W$ before an invertible change of coordinates. Its distinguished index is $0$. There are two further indices $c,d$, and two disjoint branches $A,B$ carrying the same circuit. In each branch use a central coordinate for every variable and one for the literal. Give each argument occurrence, including each output, its own coordinate. Tie it to its central coordinate by a new equality. Let $l$ count all central and occurrence coordinates per branch and let $P$ count multiplication gates per branch.

Each branch has a selector index $b_J$ for $J=A,B$. Introduce a private activation index for every gate, including each tie, and one additional activation for the literal. To keep the final slices sparse, arrange these indices on a tree. Starting at the selector root, make a path with one vertex at each depth from $1$ through $2g-1$, where $g$ is the number of activations. Attach the $i$th activation as a leaf to the path vertex at depth $2i-1$. The path vertices are auxiliary coordinates.

Impose the following linear conditions on entries of $M=M^\top$. Put $t=M_{00}$ and $s_J=M_{0b_J}$. Require

$$
 M_{0c}=M_{0d}=t,\qquad s_A+s_B=t,\qquad M_{b_A b_B}=0.
$$

For every tree vertex $v$ in branch $J$ require $M_{0v}=(-1)^{\mathrm{depth}(v)}s_J$. In particular all its activation entries in row zero equal $s_J$. Central and occurrence coordinates in row zero are free.

For multiplication, addition and equality with activation $i$ impose, respectively,

$$
 M_{uv}=M_{iw},\qquad M_{iu}+M_{iv}=M_{iw},\qquad M_{iu}=M_{iv}.
$$

Here a tie uses one occurrence and one central coordinate. With $h_J$ the literal central coordinate and $a_J$ its additional activation, impose the single equation

$$
 M_{a_A h_A}+M_{a_B h_B}=M_{cd}. \tag{1}
$$

All unspecified entries, including every positive diagonal, are free. Write $N$ for the size of the matrices and $r=\dim W$.

A rank-one line with nonzero $00$ entry has a unique representative $xx^\top$ with $x_0=1$, by symmetry. Then $x_c=x_d=1$ and the two selectors have sum one and product zero. One branch is active. All its activations are one, so its equations recover exactly a circuit solution with literal one by (1). All activations in the other branch are zero. There the only constraints on its $l$ central and occurrence coordinates are $P$ disjoint products $x_u x_v=0$.

## The span of the rank-one matrices

Write $W_0$ for the subspace whose first row vanishes. We show that it is spanned by squares $xx^\top$ in it. Diagonal units and squares of sums of two positive coordinate vectors cover all diagonal entries and all unconstrained pairs. For the remaining entries we can therefore work modulo these directions. In each of the following vectors set $x_0=0$ and all unmentioned coordinates to zero.

* For multiplication set $x_u=x_v=x_w=x_i=1$.
* For addition set $x_i=x_w=1$ and either $x_u=1$ or $x_v=1$.
* For equality set $x_i=x_u=x_v=1$.
* For (1) set $x_c=x_d=x_{a_J}=x_{h_J}=1$ for either choice of $J$.

Each vector satisfies the other constraints. In particular, a tie involves only one occurrence, so it never sets both inputs of another multiplication to one. The displayed choices give a basis on each set of constrained pairs. This proves the claim.

Suppose a solution exists. For each choice of active branch take its solution and set the other branch's central and occurrence coordinates to zero. Then vary each of those inactive coordinates separately from zero to one. All these choices work. Differences of the resulting rows give every central and occurrence direction, and the two original rows give independent selector directions modulo them. Hence these squares together with $W_0$ span $W$.

Now omit just (1), giving a space $W^+$ of dimension $r+1$. The same proof applies with its three pairs free. Both branches admit the all-zero circuit assignment because the literal has become a variable. Thus $W^+$ always has an explicit rank-one basis. If the circuit was infeasible, the rank-one span of $W$ itself is exactly $W_0$, of dimension $r-2l-2$.

## A sparse binary presentation

Change vectors by keeping each tree root coordinate and replacing every other tree coordinate by its old value plus its parent's old value. Keep all non-tree coordinates fixed. This invertible map $B$ has at most three ones per column. An activation leaf column is a single unit vector. Use the congruence $M\mapsto BMB^\top$. It preserves row-zero normalization and all rank and subrank assertions.

Take the following basis of the transformed space.

* The two row-zero parameters $(s_A,s_B)=(1,0),(0,1)$, with other independent parameters zero, give symmetric stars supported on the diagonal $00$ and the three pairs from $0$ to $c,d$ and the selected root. All nonroot tree entries in row zero cancel. Each central or occurrence row parameter gives a single symmetric pair.
* Within the positive tree indices across both branches only the root pair is forbidden, since root coordinates do not change. Use all diagonal units there and the symmetric pair matrices except for the forbidden pair. Take all other positive diagonal units as well.
* For every other free positive pair use the transformed symmetric pair matrix. At most one endpoint belongs to a tree, so there are at most six ones and rank at most two.
* Addition and equality parameters give stars consisting of the activation paired with two coordinates, one being the output for addition. For multiplication use the sum of the two squares of endpoint sums for its two pairs. For (1) use one such sum of squares for each choice of the pair $a_J h_J$ together with $cd$. These disjoint pairs give at most eight ones. All involved tree coordinates are leaves, so these matrices are unchanged.

Before transformation, reading row zero, then off-diagonal parameters, then diagonal entries proves independence and spanning. Replacing the tree-only basis after transformation preserves both. The $N-1$ positive diagonal units and one selector star give full row and column spans, and slice independence gives full third flattening rank. Use these basis matrices as the slices of $T$.

## Exact thresholds and products

Ordinary rank is the fewest rank-one matrices whose span contains the slices, by expanding the third factors in a decomposition. Equality with $r$ is equivalent to a rank-one basis of $W$. The span calculation gives both claimed rank values.

For subrank $N$ the first two maps to the unit tensor must be invertible. Undoing them gives $N$ matrices $u_i v_i^\top$ in $W$ with both families bases. Conversely those bases yield a restriction by changing coordinates and selecting the indicated slice combinations. One normalized square together with all positive diagonal units suffices. In the absence of such a square, every rank-one matrix has zero first row, ruling out the two bases. The positive diagonals alone give size $N-1$. To obtain the formal degeneration retain those diagonals and one selector star, scale positive coordinates in each of the first two modes by $z$, and multiply positive third labels by $z^{-2}$. The constant term is the unit tensor and there are no negative powers.

Let $V$ be the slice space of a nonzero auxiliary tensor. If $W\otimes V$ has a rank-one basis, evaluate the auxiliary row and column at a fixed coordinate pair nonzero on some member of $V$. This maps onto $W$ and takes each basis member to a matrix of rank at most one. Hence $W$ must have a rank-one basis. For a full subrank restriction of a product with first two dimensions $Na$, some left basis vector has a nonzero entry at $(0,\alpha)$. Pair it with its right vector and fix an auxiliary column $\beta$ at which that right vector has a nonzero block. The resulting block in $W$ is rank one with nonzero first row. Symmetry forces its $00$ entry to be nonzero. This proves both negative assertions. Positive certificates tensor together.

## Counting over finite fields

If $F=\mathbb F_q$ and the system has $D$ solutions, the number of normalized rank-one lines is

$$
 2D(2q-1)^P q^{l-2P}.
$$

There are two active choices, $2q-1$ choices for each inactive pair with product zero, and $q$ choices for each remaining inactive coordinate. In the grouped $k$th power the count with nonzero diagonal entry at $(0,\ldots,0)$ is the $k$th power of this integer. Indeed every symmetric rank-one matrix is a scalar multiple of a square, and a grouped square in the slice space is invariant under exchanging row and column in each separate copy. Thus every two-by-two minor of its vector flattened across that copy vanishes. The vector factors across copies and contracting the other copies puts each individual square in $W$. Normalization makes the resulting tuple unique. The dimension of the rank-one span likewise raises to the $k$th power.

For the circuit encoding [bounded equations](Sections.md), $D=mC$ in the notation there. The same time and space estimates therefore give both adjacent rank decisions, the normalized count in factored form for every power, and a rank-one basis of the single-copy slice space when feasible. The input here includes the circuit construction data.

## Prescribing both thresholds over a tower of fields

Fix $q=p^a$ and any finite list of positive pairs $(b_i,c_i)$. There is **one** binary tensor as in the theorem for which the lower rank and the higher subrank occur simultaneously over $\mathbb F_{q^d}$ exactly on
$$
 \bigcup_i \{d\ge c_i\mid b_i\text{ divides }d\}.
$$
This remains true for the two flattening thresholds at every grouped power. The construction also controls the number of normalized lines. We make no size claim in the binary encodings of the cutoffs.

For branch $i$ use a monic irreducible polynomial over $\mathbb F_p$ of degree $ab_i$ and ask for a root. Such polynomials exist by the finite-field structure theorem and can be found by enumeration. In $\mathbb F_{q^d}$ this gives exactly $ab_i$ distinct roots if $b_i\mid d$ and none otherwise, by the Frobenius orbit length. Also ask for an ordered tuple of $n_i=q^{c_i-1}+1$ pairwise distinct elements by requiring the product of differences to have an inverse. This enforces $d\ge c_i$.

Use idempotent selector variables, with pairwise products zero and sum one. This chooses exactly one branch in every field. Multiply each residual equation by its selector and force every independent input of an unselected branch to zero by multiplying it by one minus that selector. This includes the inverse variable. Compute the arithmetic gates everywhere so every intermediate value is determined. Lifting coefficients to integers gives a circuit of the required form. For the empty list use $0=1$. Consequently the count to substitute for $D$ in the normalized-line formula is exactly

$$
 D(d)=\sum_{i\,\mid\, b_i\mid d,\ c_i\le d}
       ab_i\prod_{j=0}^{n_i-1}(q^d-j).
$$

In particular the same tensor can leave and reenter the two optimal thresholds along successive degrees, while the one-copy rank is always one of two adjacent integers.

## Complexity consequence

For a fixed field $F$, deciding equality of rank with the indexing flattening bound on this family and deciding full subrank on the very same input are both polynomial-time equivalent to polynomial feasibility over $F$ with integer coefficients. The construction gives one direction. For the reverse, write the entries of a length-$r$ sum of pure tensors or the three maps giving a full restriction as unknowns and impose the coordinate identities. These are polynomially many equations of degree at most three. As background for the general rank problem see Marcus Schaefer and Daniel Štefankovič, [*The Complexity of Tensor Rank*](https://arxiv.org/abs/1612.04338). The simultaneous adjacent values above follow from the explicit two-branch construction.
