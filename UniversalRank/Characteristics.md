# Exact and approximate characteristics of one rank-three matroid

Let $S$ be any computably enumerable set of primes and $T$ any set of primes with computably enumerable complement. Suppose $S\subseteq T$.

**Theorem.** From the two enumerators one can construct a finite simple rank-three matroid with the following properties simultaneously over every field.

* Exact multilinear representations exist precisely in characteristics in $S$. At each such prime every sufficiently large width works over the prime field.
* Approximate multilinear representations with errors tending to zero exist precisely in characteristics in $T\cup\{0\}$. Over infinite fields in these characteristics **every width** admits absolute rank error at most one on every subset.
* At each prime outside $T$ there is a positive normalized gap independent of field and width. A positive rational lower bound can be computed from a rejecting computation.

A width-$d$ representation assigns $d$-spaces to points. The error on a subset is the absolute difference between its sum dimension and $d$ times its rank. Normalized errors divide by $d$. We make no necessity claim about the complexity of arbitrary approximate spectra.

For example assign primes effectively in two columns indexed by programs. In the first admit all primes approximately and just the halting programs exactly. In the second admit none exactly and just the nonhalting programs approximately. Thus both questions for one finite matroid are undecidable, in opposite directions. No computable positive function of the prime bounds the positive gaps below for this example. Otherwise one could enumerate the approximate set by searching finite extensions and widths for error strictly below the proposed bound. Our constructions give the required approximations over finite fields. This contradicts the second column.

For context see [Kühne, Pendavingh and Yashfe](https://arxiv.org/abs/2012.07361) on multilinear characteristics and [Kühne and Yashfe](https://arxiv.org/abs/2206.03465) on almost multilinear representability.

## 1. A computation with three outcomes

Count the characteristic $p$, then run the two enumerations in parallel. Accept on seeing $p$ in $S$, reject on seeing it outside $T$ in the second enumeration, and otherwise continue. Use natural counters with increment, guarded decrement and zero test, as in [the rank cone construction](RankCone.md). The start state is never reentered. An accepting state has no outgoing obligations. The reject space is zero.

On an active space $E$ use commuting unit coordinates $U,C,Z_i$ and a commuting additive register $A$. Partition by orthogonal branch projections commuting with the coordinates. The sum for each state is its projection. Initially on the start projection $P$ set $C=Z_i=I$ and $A=0$. Require $C-I$ invertible on every nonstart state. Each step preserves $U$, multiplies the clock $C$ by $U$ and represents counter $h_i$ by $Z_i=U^{h_i}$. Increment and decrement multiply by $U$ and $U^{-1}$. Starting with the first transition repeatedly increment $A$ by one and increment the first counter until the updated $A$ is zero. This never ends in characteristic zero. In characteristic $p$ it takes $p$ steps. Then simulate the enumerations. Use zero and nonzero branches for each guard. A tested difference must vanish on the zero branch or be invertible on the nonzero branch. Include inverses by equations in their corners.

From each nonterminal branch inject into two copies of the next state using two maps with a joint left inverse. Each component $L$ satisfies $YL=Lf_Y$ on its source for every coordinate $Y$ with update $f_Y$. Impose supports. Inject $E$ into three copies of $P$, and the ambient space into two copies of $E$. Use an idempotent for $E$ and its corner identity throughout the active equations. The last two injections require no intertwining. These are finite polynomial equations in square matrices.

### Necessity

For solutions up to rank $o(d)$ work modulo negligible ranks as in [Section 4](RankCone.md). The start has normalized dimension at least $1/6$. After $j$ steps of the deterministic run it maps injectively into the collection of copies of the current state. The component maps $L$ from the start satisfy
$$
 CL=LU^j,\qquad Z_iL=LU^{h_i(j)},\qquad AL=L a(j)
$$
on the start with the actual counter and additive values. They also intertwine $U$.

Indeed after each step $j>0$ the nonreturn guard and joint injection force $U^j-I$ to have negligible kernel on the start, making it invertible there modulo negligible rank. Before choosing the next branch every counter is at most $j$, so the requisite comparisons with zero are already valid. For a positive counter the projection onto a wrong zero branch kills each component because its composition on the right with $U^{h_i(j)}-I$ vanishes. For a zero counter the nonzero branch inverse excludes the wrong branch. The additive test has a fixed scalar value. Thus the entire image is in the right branch, giving the next injection and coordinate identities by composition. This proves the induction. Rejection would inject positive mass into zero.

For an exact finite solution a nonterminating trajectory is impossible. Apply the induction without errors for every finite initial segment. Over an algebraic closure choose an eigenvector of $U$ on the start. Its eigenvalue has infinite order by nonreturn. At each step some nonzero image is an eigenvector of $C$ with a new eigenvalue, contradicting finite dimension.

### Sufficiency

For a run through time $j$ put blocks of sizes $2^j,2^{j-1},\ldots,1$ on the visited configurations from time zero. Use a scalar $U$ of order greater than $j$, taking a finite extension if needed. Use the specified coordinate values and map each nonfinal block isomorphically to two copies of the next. Combining within a branch gives a left inverse since distinct transitions land in distinct time blocks. The rank comparisons hold with the whole space active. If the last state accepts this is exact. After restriction to the prime field an exact active model of size $h$ permits all ambient widths from $kh$ to $2kh$ by taking $k$ copies and a zero corner.

On a continuing path stop at a singleton and set its outgoing maps to zero. Only one left inverse equation fails, in rank one. Every positive width works over infinite fields since the active sizes $2^{j+1}-1$ allow widths from that size to twice that size. The next interval starts at the next integer. Restriction of scalars preserves normalized error. For reduction to signed quadratic sums use intermediate variables, evaluating operations exactly and testing final comparisons.

## 2. A finite incidence system

We use the following convention. A width-$d$ representation of rank three can equally be given by surjective linear forms on triples of $d$-vectors, with the joint maps of rank $d$ times matroid rank. Take row spaces to pass to subspaces and choose bases for the converse. A basis triple gives independent coordinates, and a collinear triple gives a linear dependence in which each form can be recovered from the other two.

Start with a finite list of integer polynomial equations on noncommuting variables and the identity. By introducing variables for intermediate operations, use only signed sums of variables, the identity and ordered products of two variables, set equal to zero. Negatives are signs on terms. Include a dummy variable if needed.

For each variable make two lists of **four** new symbols, one left list and one right list. Require equality of the two sums by a signed equation. In the old equations replace each variable by its left sum, using the right sum instead at every right factor of a product, then distribute. Introduce a product label for each ordered pair of a left symbol $L$ and a right symbol $R$, with intended value $LR$. Use all pairs, whether needed or not. Products now count as individual terms in the signed equations. Add the tautology $1-1=0$ so at least one equation is present.

### Cyclic lists

For each signed equation choose an odd $m\ge7$ and use a cycle of $2m$ edges indexed from zero. Even positions have positive sign and odd positions negative. Place the terms in the first half, matching their signs, at positions separated by at least three in cyclic distance modulo $m$. This is possible by leaving the first and last positions of the first half vacant and choosing $m$ large. At their opposite positions put zero. At every remaining opposite pair put a fresh common padding label used only on this pair. The two signs cancel. Consecutive edges have different labels even across the ends of the list.

In a cyclic interval of length at most $m$ no padding pair occurs twice. An interval of length at least two contains at least one padding label, and one of length at least three contains at least two. These statements follow by reduction of positions modulo $m$. They apply also to the shorter of the arcs joining two distinct vertices.

### Points and lines

The points are named for their intended linear forms in independent coordinates $u,v,w$. Names are formal at this stage. Write $\mathcal D$ for the identity, all left and right symbols, all product labels and all padding labels. Let $\mathcal F$ omit the right symbols from $\mathcal D$ and $\mathcal G$ omit the left symbols. The zero label is separate.

| Points | Intended forms |
|---|---|
| $U,V,W$ | $u,v,w$ |
| $F_a$ for $a\in\mathcal F$ | $a^{-1}u+w$ |
| $G_b$ for $b\in\mathcal G$ | $bv+w$ |
| $H_c$ for $c\in\mathcal D$ | $u-cv$ |
| Left vertices of each cycle | $w+tv$ |
| Right vertices of each cycle | $u+w+tv$ |

Here $t$ is the height of that vertex. Use $H_0=U$. Each cycle starts at a left vertex and alternates sides, traversing edge zero first. Its vertices are all new points.

Declare the following lines, making every remaining pair a two-point line.

* The line at infinity contains $U,V$ and all $H_c$.
* The horizontal axis contains $U,W$ and all $F_a$.
* The left vertical line contains $V,W$, all $G_b$ and all left vertices.
* The right vertical line contains $V,F_1$ and all right vertices.
* Declare the triples $F_a,G_b,H_c$ for $a=1,c=b$ or $b=1,c=a$ whenever the indicated points exist. Also declare $F_L,G_R,H_{LR}$ for every left and right pair.
* For each cycle edge with label $c$, declare the triple of its endpoints and $H_c$.

Two distinct listed lines meet in at most one point. For the product triples this uses the distinct ordered labels, with neither a left nor a right symbol itself a product. For the cycles it uses the distinct adjacent labels. Thus this defines a simple rank-three matroid independently of the solvability of the equations. Explicitly, take all noncollinear triples as bases. For basis exchange the two retained points determine a unique line and the other basis has a point off it. The axes $U,V,W$ form one basis.

## 3. Matrix solutions give the exact ranks

Suppose the equations have a solution of size $d$ over an infinite field. For each list of four symbols choose the first three to be independent scalar parameters times the identity, and take the last to be the prescribed matrix minus their sum. Use independent scalar parameters also for all padding labels. Evaluate ordered products in order. For each cycle start with a fresh scalar parameter times the identity as height and propagate by
$$
 t_{\rm right}=t_{\rm left}-c.
$$
The signed equation is precisely the closing condition. The intended forms above therefore satisfy the required incidences, since $a(F_a-G_b)=u-abv$ and the right form minus the left form is $u-cv$.

We next show that all unintended triples are bases on one common nonempty open set. It suffices to prove each required determinant is a nonzero rational function. All parameters are central. The following details are important in finite characteristic.

### Before adding the cycle vertices

Any three or fewer symbols from one list are independent scalar variables up to fixed matrix translations, by an invertible affine change of parameters. The same holds across separate lists. Consequently all nonzero labels are invertible generically, as are the differences of distinct labels including zero. Indeed after this change each label has highest homogeneous part a scalar monomial times the identity. These monomials are distinct, counting a left and right symbol as different variables even when they belong to the same original unknown. A nonzero highest scalar part gives a nonzero determinant by taking its $d$th power.

For $a\in\mathcal F$, $b\in\mathcal G$, $c\in\mathcal D\cup\{0\}$ the difference $ab-c$ is likewise generically invertible unless the corresponding product was declared. Each list contributes at most three distinct symbols here. Equality of the formal monomials can only come from the identity cases or a left symbol followed by a right symbol. In particular the reverse product of these two symbols never appears as another candidate on the same pair of axes. This is why the left and right lists are separate.

For clarity, two points on any one of the three original lines span its coordinate plane by these invertibilities. Each point off that line has invertible missing coefficient. The only other triples to check are $F_a,G_b,H_c$, for which elimination uses $ab-c$ up to multiplication by units. This verifies every triple among the original points. In particular there is no assumption that the given solution has invertible variables.

### Including all cycle vertices

Regard affine points as $Xu+Yv+w$. Their horizontal coordinates $X$ are zero, $I$, or one of the $a^{-1}$. Distinct horizontal coordinates have invertible differences. Heights on a single vertical line have invertible differences between distinct points. For a vertex versus an original point or a point from a different cycle this follows from the independent starting height. For two vertices of the same cycle on the same side, the intervening shorter arc has even length at least two. Its sum contains a free padding variable with coefficient $1$ or $-1$.

Two distinct directions at infinity together with any affine point form a basis. For one direction and two affine points the vertical direction $V$ just tests the horizontal coordinates. For $H_c$, elimination tests
$$
Y_2-Y_1+(X_2-X_1)c.
$$
If only one of the two points is from a given cycle, its starting height makes the determinant nonzero. For opposite sides of the same cycle, neighboring vertices give exactly their declared label by the label difference test. For nonneighbors the shorter arc has odd length at least three, so at least one of its two or more free padding symbols remains even after comparison with $c$. Equal horizontal coordinates were treated above.

For three affine points, two with equal horizontal coordinate settle the question by the height difference test. With all three horizontal coordinates distinct and a cycle vertex present, either one cycle contributes a single point, or two vertices come from the same cycle and the third point is original. In the first case subtract the other two forms to recover a relation with invertible horizontal coefficient. Eliminate $u$ and use the single free starting height as the leading scalar coefficient on $v$. In the second case subtract the two cycle forms first, obtaining an invertible horizontal coefficient and cancelling the common starting height. Comparing either vertex with the third point now leaves that height free after eliminating $u$. This proves all required invertibilities.

Every pair is in some basis, so the line conditions give exactly rank two on each line, and all larger sets have the required ranks. The construction works over any infinite extension of the original field. In positive characteristic, for a solution over a finite field it works over **every sufficiently large finite extension** of that field by the elementary polynomial zero bound applied to the finite product of all needed numerator and denominator polynomials.

## 4. Recovering the equations with controlled errors

Suppose all subset errors are bounded by $e$. Use ordinary dimensions and $O(e)$ with effective constants depending only on the finite construction. We detail why rank perturbations at the incidence stage cannot change the computation. If $e$ is at least a fixed positive fraction of $d$, the lower bound at a rejected prime can simply be decreased to that fraction.

The three axes span up to codimension $O(e)$ and are independent up to $O(e)$. For instance the total restriction of all forms to a basis triple has kernel dimension at most $2e$ in the effective source, since the joint rank of all points is at most $3d+e$. Pass to independent coordinates by taking a complement of this kernel and padding the image of the axis triple inside the full space of triples. Extend all other forms arbitrarily to that full space on the missing complement, keeping the axes the coordinate projections. Restriction and extension change every joint rank by $O(e)$. This uses the form convention of Section 2, identifying the coordinate rows with the given subspaces.

For a point on an axis line, discard the coefficient of the missing coordinate, of rank $O(e)$ by the line test. Each of the two other coefficients is invertible up to $O(e)$ by the pair tests with the axes. Make each invertible by a change of rank equal to its nullity. By output relabelings and changes of the input bases normalize $F_1=u+w,G_1=v+w$. All the axis forms can now be written exactly as in the table with invertible coefficients for nonzero labels, initially allowing separate values on the three lines. In particular normalize the coefficient of $u$ in $H_c$ to identity. For a declared triangle of the three lines, quotienting by the first two forms gives defect exactly $\operatorname{rank}(ab-c)$ in the table notation. Thus the identity triangles identify the copies up to rank $O(e)$, and the product triangles impose the ordered products up to that error.

On the left vertical use the same two-axis argument with $V,W$. On the right use $V,F_1$, which extend to an exact basis with $U$. This gives the indicated linear heights after output normalizations and $O(e)$ changes. Subtracting the two vertex forms on an edge now gives the height comparison with its direction up to rank $O(e)$ by the triple test. Summing the edge relations around each cycle cancels all padding. The two sums of shares for each unknown agree up to rank $O(e)$, and distributivity and the product comparisons give every original equation up to rank $O(e)$. These operations also prove the exact converse at $e=0$.

All constants can be computed by accumulating dimension losses. Restricting a source costs at most its codimension, changing a form costs at most the rank of the change in any joint rank, and errors of sums and products add by telescoping. For a rejected prime apply the same accounting to the finite induction in Section 1. For each step expand the two component maps for each prior copy, adding the equation costs and the earlier errors. Injectivity loses at most the left inverse defect. To bound the kernel of $U^j-I$ on the start, compose the length comparisons with the nonreturn inverse on each output and add the injection loss. To cancel a previous power difference on the right add its kernel bound, by extending the inverse on its image. This is exactly the finite rank accounting in [Section 7 of the cone proof](RankCone.md). At rejection we obtain $d/6\le K e$ for a computable positive integer $K$, giving the asserted field-independent gap.

## 5. Approximation and descent

For continuing computations use the matrices of Section 1 in Section 3. Traverse each cycle up to its last edge. The final comparison then has residual of rank at most one. Require the first and last positions in the first half to be vacant when placing the signed terms. The closing label is consequently fresh padding. When a shorter arc crosses the closing edge, the height formula changes by a fixed matrix independent of the padding and starting height. All free-parameter arguments still work. For the closing pair against another direction the free closing padding variable still occurs with coefficient plus or minus identity. Thus every basis remains exact. Only the closing triples may have an error, of at most one by subtraction. Every other rank-two set is exact by the declared line list. This proves the infinite field assertion. At an admitted prime take a finite accepting trajectory as soon as the singleton cutoff reaches the accepting time, using exact active blocks of the earlier sizes and simply stopping on the accepting block. The active size then becomes the sum of the blocks through acceptance.

For precision, for cutoff $j$ at or beyond acceptance time $T$ take active dimension $2^{j-T}(2^{T+1}-1)$. These sizes double, so their allowable intervals still cover every width from the first one on. For $j<T$ use the previous truncation. There is no need for an outgoing map at acceptance.

Over finite fields work first in a sufficiently large finite extension and restrict scalars. Both rank defects and widths multiply by the extension degree. For exact representations at an admitted prime the matrix system over the prime field works in consecutive dimensions $h,h+1$ for large $h$. For each sufficiently large extension degree $l$, Section 3 gives matroid representations at both widths. Descending at $l$ and $l+1$ yields four widths with gcd one. Direct sums add widths, and nonnegative sums of these four integers contain all large integers, by generating all residues modulo the first. This completes the written proof.
