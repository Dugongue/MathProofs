# The exact asymmetric threshold for simultaneous matrix repair

Let $X=\bigoplus_{i\in I} X_i$ and $Y=\bigoplus_{j\in J}Y_j$ be explicitly based spaces over an arbitrary field. A rectangular observation $A$ is a bilinear form on $X\times Y$. An explanation is a rank-at-most-$r$ form $L$ with $r\ge1$, and trusted sets $I_0,J_0$ missing at most $p_X,p_Y$ sites respectively. Inside $I_0\times J_0$ at most $a$ blocks per row site and $b$ blocks per column site may be wrong. Outside this rectangle there are no restrictions. If either ordinary error budget is zero replace both by zero.

A nonzero column combination of $L$ must be nonzero on at least $\Delta_X$ row sites. A nonzero row combination must be nonzero on at least $\Delta_Y$ column sites. These are positive integer lower bounds. Zero forms satisfy both promises. The output must have the rank of every admissible ideal and agree with each ideal everywhere on its own trusted rectangle. In particular the ordinary errors there must be corrected.

## 1. Three independent requirements

**Theorem 1.** Set $s=r+1$. The following conditions together are necessary and sufficient for a universal guarantee over arbitrary fields and site counts.

1. Both individual bounds hold:
$$
 \Delta_X>2p_X+2b,\qquad \Delta_Y>2p_Y+2a.
$$
2. At least one side has the stronger bound:
$$
 \Delta_X>2p_X+2sb\qquad\text{or}\qquad \Delta_Y>2p_Y+2sa.
$$
3. At least one side has the triple-overlap bound:
$$
 \Delta_X>3p_X\qquad\text{or}\qquad \Delta_Y>3p_Y.
$$

The sides that work in the second and third conditions may be different. The guarantee is permutation-equivariant and commutes with independent local basis changes. Necessity uses only scalar sites over the rationals.

**Theorem 2.** In the sufficient range the reconstruction is deterministic in $f(r,p_X,p_Y,a,b)N^{O(1)}$ operations, independent of the field size in the parameter factor. The two support bounds need not be used numerically if the successful sides in conditions 2 and 3 are specified.

For context, [the symmetric mixed threshold](../MixedCorruptionThreshold/MixedThreshold35.md) treats a common row and column set. Rectangularity separates two issues. Row relations can determine both rank and a common column space. Compatibility of the changes of basis needs only one side of a triple overlap to remain spanning.

## 2. Determination on pairwise intersections

Assume the stronger bound is on $Y$, transposing otherwise. A patch is any form on $U\times V$ omitting at most $p_X,p_Y$ sites, with at most $a,b$ ordinary block errors relative to the observation. Impose no support condition initially. Fix an explanation on $I_0\times J_0$ with rank $k$ and ideal $L$.

Deleting fewer than $\Delta_X$ row sites preserves the rank of $L$, since restriction is injective on the column space. Likewise fewer than $\Delta_Y$ column deletions preserve rank. For simultaneous deletions each support bound decreases by at most the number deleted on its own side, since the remaining columns and rows still span their respective original spaces before restriction.

Any patch of rank at most $k$ agrees with $L$ on $(U\cap I_0)\times(V\cap J_0)$. Indeed on that rectangle the ideal has full rank, row support greater than $2sa$ and column support greater than $2b$. The two matrices differ on at most $2a$ blocks per row and $2b$ per column. Any relation among at most $k+1$ scalar rows of the patch holds in the ideal, since otherwise it produces a nonzero row combination supported on at most $2sa$ sites. Thus an ideal row basis remains independent in the patch. It follows that rank is $k$ and that all expression coefficients of the remaining rows are the same. The column spaces therefore coincide. Every column difference belongs to the ideal column space and is supported on at most $2b$ sites, so must vanish.

It follows that $k$ is the minimum patch rank. Every minimum patch has row support at least $\Delta_Y-2p_Y$ and column support at least $\Delta_X-2p_X$, since its overlap with the fixed explanation already has full rank and these support bounds.

Retain minimum patches with row support greater than $p_Y+2sa$ and column support greater than $p_X+2b$. All genuine trusted rectangles are retained. Any two retained patches have full rank and agree on their overlap by the preceding argument, since restricting one patch to the overlap loses at most one additional budget of sites on each side. On identical domains there is at most one retained patch.

## 3. Gluing with a one-sided triple overlap

Factor every retained patch as $PQ^{\mathsf T}$ with $P,Q$ of full column rank $k$, using the row and column site blocks respectively. Such factorizations are unique up to $(P,Q)\mapsto(Pg,Qg^{-{\mathsf T}})$ for an invertible $g$, by taking coordinate bases of the column space. On a full-rank overlap the two factors can therefore be aligned uniquely.

Choose the trusted rectangle of the fixed explanation as a reference and align each patch with it. For two aligned patches, the transition on their pairwise overlap must be the identity. Indeed their triple intersection with the reference loses at most $3p_X$ row sites and $3p_Y$ column sites. If the third condition holds on $X$, the common $P$ factor of the reference on those row sites has full column rank, forcing $g=1$. If it holds on $Y$, the common $Q$ factor forces $g^{-{\mathsf T}}=1$ instead. No joint rank assertion about the triple rectangle is needed.

Use these aligned factors on the respective unions of all retained domains, extending each by zeros elsewhere. Their product is the unique rank-$k$ gluing on the union rectangle, since any such product must induce the same transitions against the reference. This makes the answer intrinsic and equivariant, and proves simultaneous agreement. If $k=0$ the output is simply zero.

## 4. Searching with two omission budgets

Here are details to ensure the claim is effective over arbitrary fields. In a linear fit to $j$ predictors, one equation block is one site and may have many scalar equations. Testing whether at most $u$ site deletions suffice takes $(j+2)^{O(u+1)}N^{O(1)}$ operations. On inconsistency branch on deleting each site represented by a minimal inconsistent scalar subsystem, which has at most $j+1$ equations by elimination. Each successful fit must discard one of these sites. On failure, shrink to an inclusion-minimal failing set by repeated tests. It contains at most $(j+1)(u+1)$ sites. Indeed for each such site a discrepancy vector of site weight at most $u+1$ witnesses failure there by minimality. These vectors lie in the span of the target and predictors. A basis of them covers all the sites by its supports.

Try rank caps $l=0,\ldots,r$. A node has a remaining rectangle with some row and column omissions already used. Branch lists may contain sites of either kind. Omit one listed site, respect the respective budget and restart on the smaller rectangle. Sites requested to remain cannot be omitted. We show correctness up to the first success by fixing a retained target inside the current rectangle of rank at most $l\le k$.

Scan scalar rows. Fit each to the $j$ pivot rows so far with at most $(j+1)a$ faulty column sites. On success use the coefficients. On failure insert the row as a pivot and add its row site and the minimal failing column sites to an exception list. If the target contains that entire list, its pivot rows are independent by induction. A target dependence would give a fit on the failing witness. Furthermore every returned expression for a retained row is true in that target. Its failure there could be supported on at most $2(j+1)a$ positions, strictly below the target support. If there are $l+1$ pivots, branch on the exception list.

Otherwise form the row coefficient matrix with identity coefficients for pivots and zeros for later additions. Assuming the target contains the list, its restriction to retained rows is a basis matrix for the target column space. Fit each scalar column to this matrix with tolerance $b$ on row sites. On failure branch on the exception list, the column's own site and its failing witness. Every returned fit for a retained column must be exact on target rows by the column support bound.

The resulting product has rank at most $l$. If a block row exceeds the budget, branch on its site, any $a+1$ offending column sites and the exception list. Use the transposed test for a faulty block column. A passing product is a patch. It cannot occur below rank $k$. At rank $k$ require the support bounds for retention. Testing whether a support is at most $T$ amounts to finding at most $T$ site deletions on that side lowering rank. Take a basis of at most $k$ scalar rows or columns and branch on deleting each represented site, recomputing a basis whenever the rank has not dropped. This takes $(k+1)^{O(T+1)}N^{O(1)}$ time. If the patch fails retention, reject the node. A retained target within it would coincide with the patch on its rectangle by Section 2 applied with the target as the higher-support matrix. Both have the same rank, so passing to the target cannot kill a nonzero row or column combination. Support could not increase under this restriction.

Every rejection or branch therefore preserves the existence test for retained targets. Every branch list is bounded in terms of the parameters and depth is at most $p_X+p_Y$. The first successful rank is $k$. Repeat with each row site and each column site separately required. One witness per successful request suffices. Align them all with the first returned patch on pairwise overlaps and use the requested factor rows. Section 3 proves correctness independently of the auxiliary choices.

## 5. Necessity

We give examples allowing arbitrarily many sites as needed, since the guarantee is universal.

**An individual bound fails.** Suppose $\Delta_Y\le2p_Y+2a$. Take $2p_Y+2a$ column sites and at least $\Delta_X$ row sites. Use the all-ones rank-one ideal and change a single row to all twos for the other ideal. Each explanation omits one of two disjoint sets of $p_Y$ columns and trusts all rows. On the $2a$ common columns split the special row equally between the two values. On the singly trusted columns copy the corresponding ideal. The column error budget is respected since either $a=0$ or $b\ge1$. If $a>0$ the two prescriptions conflict on the common rectangle.

When $a=0$ there are no common columns in that construction. Instead split $2p_Y$ columns into two halves and observe ones on the first half and zeros on the second. A rank-one all-ones ideal can trust the first half and the zero ideal can trust the second. Their required ranks differ. Transpose for failure on the other side.

**Both stronger bounds fail.** It suffices to consider $a,b\ge1$. Start with the two $2r$ by $2r$ matrices $P$ and $P-I$ where $P$ projects orthogonally onto the row space of a rational $r$ by $2r$ Vandermonde matrix. Both have rank $r$ and any $r$ rows or any $r$ columns are independent in each. This follows from the polynomial root bound and independence of each $r$ Vandermonde columns. Replace each entry by a constant rectangle of height $2b$ and width $2a$. Add $2p_X$ single rows and $2p_Y$ single columns to both ideals by extending their full-rank factorizations. Choose each new vector outside the finitely many spans that would destroy independence of any $r$ distinct groups on that side, treating new sites as singleton groups. Thus minimum column support is $2p_X+2sb$ and minimum row support is $2p_Y+2sa$.

Give each explanation its own half of the added rows and columns in addition to the common core. On the common core the two ideals differ only on the diagonal rectangles. Use a checkerboard pattern taking the first ideal on one parity and the second on the other, which gives exactly $a$ discrepancies per row and $b$ per column for each explanation. Elsewhere copy whichever prescription applies, filling unused entries arbitrarily. The common core requires incompatible repairs.

**Neither triple bound holds.** Use three groups of $p_X$ rows and three groups of $p_Y$ columns. Give the nine rectangles the signs
$$
 \begin{pmatrix}1&1&-1\\1&1&1\\-1&1&1\end{pmatrix}.
$$
For each pair of group indices trust the two corresponding row groups and column groups. The observed rectangle extends to a rank-one product of nonzero signs on the whole array, meeting the support bounds. The three trusted rectangles together cover every entry, yet the sign matrix has determinant $-4$. A rank-one simultaneous output is impossible. $\square$
