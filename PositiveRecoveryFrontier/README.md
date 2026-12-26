# Positivity eliminates the benefit of rank slack in equivariant recovery

**Theorem.** Let a real symmetric observation on a direct sum of site spaces agree with a positive semidefinite ideal of rank at most $r\ge1$, except at up to $p$ arbitrary sites and on a graph $G$ of wrong off-diagonal blocks among the other sites. Diagonal blocks on uncorrupted sites are **exact**. Suppose $G$ has degeneracy at most $d$, maximum degree at most $\Delta$ and at most $m$ edges. The optimal worst-case number of sites lost under equivariant recovery with positive semidefinite output is
$$
 \boxed{\displaystyle \Theta\left(rp+r\min\{\Delta,rd,\sqrt m\}\right)} .
$$
This holds both for an output rank cap of $r$ and for **no output rank cap at all**. Zero loss is meant when the expression vanishes. The upper algorithm is deterministic fixed-parameter tractable in $r,p$ and the integer part of the minimum, counting exact ordered field operations and discrete bit operations. It works on arbitrary block dimensions under site permutations and independent changes of basis. The lower bound already holds under permutations alone for rational scalar observations, all with diagonal one and with a genuine correlation matrix as ideal.

The output is required to be positive semidefinite and to agree on a large principal square with every possible ideal, potentially on different squares. It need not have diagonal one at discarded sites. In particular the lower bound still applies if one insists on correlation output.

With no corrupt sites and only a forest promise, the loss is of order $r^2$ even for unlimited positive semidefinite rank. Without positivity, allowing rank $2r$ suffices for loss of order $r$ by [arbitrary-field recovery](../AllFieldSharpRecovery/README.md). The obstruction below is a negative eigenvalue. One local change makes an entire missing direction available to the Gram representation.

## 1. More general costs

As in [degree-cost recovery](../DegreeCostFrontier/README.md), one can impose any finite list of simultaneous bounds
$$
 \sum_v\Phi_j(\deg_G v)\le M_j,
$$
where each cost is nonnegative, zero at zero, and $\Phi_j(x)/x$ is nondecreasing on positive integers. In this formulation replace the edge budget by the cost list. Set $T=0$ if any cost has $2\Phi_j(1)>M_j$. Otherwise put
$$ T=\max\{x\in\mathbb Z_{\ge0}: x\le\Delta,\quad x\le rd,\quad
 x\Phi_j(x)\le M_j\ \text{for all }j\}. $$
The general answer is $\Theta(rp+rT)$ with absolute constants. Use $\Phi(x)=x$, $M=2m$ for the stated theorem. Assume nonnegative integer graph caps and exact efficient comparisons for the cost functions, or count these comparisons separately.

## 2. Upper bound with rank at most the ideal cap

We use an elementary repair rule. Suppose a symmetric matrix becomes positive semidefinite of rank at most $r$ after at most $u$ site deletions. Enumerate all inclusion-minimal such deletions of size at most $u$. When rank is too large branch at a nonsingular minor of size $r+1$, on its row and column sites. When rank is at most $r$ but positivity fails, take a nonsingular principal submatrix of order equal to the rank. Such a submatrix is obtained by choosing coordinate vectors forming a basis modulo the radical. Its pairing is the nondegenerate quotient and is therefore indefinite or negative in some direction. Branch on its sites. These are witnesses that every extension must hit. At success test minimality. Delete all sites occurring with frequency at least $1/(2r+2)$ among the distinct solutions and zero touching blocks. This costs at most $(2r+2)u$ sites. Any remaining violation would have a witness hit with probability strictly less than one, which is impossible. This intrinsic repair uses ordered linear algebra and bounded branching.

When $T=0$ there can be no wrong edge away from corruptions. Apply the rule directly with $u=p$. For $d\ge1$ a general upper bound is $O(rp+r^2d)$. Use [arbitrary-field recovery](../AllFieldSharpRecovery/README.md) at rank allowance $2r$ to obtain agreement except at $O(p+rd)$ sites. Apply the repair rule at this deletion budget. Intersecting with the original square of agreement gives the asserted bound.

**Bounded degree.** We need a better bound $O(rp+r\Delta)$ for $\Delta\ge1$. Use the intermediate matrix $M$ of [bounded-degree recovery, Sections 2–3](../SharpDegreeRecovery/README.md), with degree parameter $\Delta$. It is equivariant, costs $O(p+r(\Delta+1))$ preliminary omissions, agrees with each ideal outside a further $O(p+r(\Delta+1))$ sites, and differs off the diagonal from the observation on a graph of maximum degree at most $3\Delta$. Replace its diagonal blocks by the observations. Only corrupted sites could lose agreement. As in Section 4 there, put $z=p+r(\Delta+1)$ and minimize
$$ \operatorname{rank} M[X,Y]+(r/z)(|I\setminus X|+|I\setminus Y|) $$
on the current labels $I$, with $M$ now denoting the modified matrix. This is submodular in $X$ and the complement of $Y$, by adjoining missing row coordinate units to the span of the selected columns. Take the largest minimizer in that order. Agreement bounds the optimum by $O(r)$, so keeping $X\cap Y$ costs $O(z)$ and leaves rank $O(r)$.

Trim the principal rows to the largest minimizer of row rank minus $\lambda$ times cardinality, with $\lambda=1/(16(4\Delta+1))$. This costs $O(z)$ more and gives maximum principal weight at most $\lambda$, also after restricting the columns since projection cannot increase a rank deficit. We claim that at most $2p$ additional deletions suffice to reach **both** positivity and rank at most $r$.

Indeed in the analysis remove the remaining $p'\le p$ corruptions. Trim surviving rows to the largest minimizer at $2\lambda$ before projecting the columns. If this loses $l$ additional sites then $2\lambda l\le \lambda(p'+l)$ by comparing the rank deficit to the untrimmed survivors and using the original weight bound. Hence $l\le p'$. On the resulting principal square the discrepancy graph with the ideal has degree at most $4\Delta$, and diagonals agree.

Use the **single-copy** version of [the clean spanning lemma](../SharpDegreeRecovery/README.md). With maximum weight at most $1/(8(b+1))$ and conflict degree at most $b$, there is a spanning set of sites independent in the conflict graph. To see the modification, in the proof there use one scalar row matroid instead of two. On its scalar row labels put conflicts between every pair of rows at adjacent sites. This is an independent-cluster expansion of the graph. For a subset of labels meeting $l'$ sites, its complementary rank deficit is at most $l'/(8(b+1))$. The graph independence complex has connectivity parameter at least $l'/(2(b+1))$ in the homological convention there. Joining with the dual matroid and applying the same color argument gives an independent set spanning the rows.

Apply this with $b=4\Delta$. The principal restriction on the spanning set is an exact principal restriction of the positive semidefinite ideal. Since the selected coordinate vectors span modulo the radical, that restriction realizes every value of the original quadratic form and its full rank. This proves the claim. The repair rule with $u=2p$ now gives total loss $O(z+rp)$ at rank at most $r$.

Finally at $T\ge1$ some constraint fails for $T+1$. If $T=\Delta$ use the degree bound. If $T=rd$ use the degeneracy bound. Otherwise a cost with $(T+1)\Phi_j(T+1)>M_j$ permits fewer than $T+1$ vertices of degree above $T$. Charge them as extra corruptions and use the degree bound with $p+T$ and $T$. All three cases give $O(rp+rT)$ with the claimed parameters.

## 3. The corruption term and small ranks

We will use the following symmetry observation. Suppose the observation is indefinite and has a subgroup of symmetries. If an invariant positive semidefinite prediction equals it on a principal square containing more than half of each orbit, there is a contradiction. For any pair a uniform group element sends each endpoint marginally uniformly into its orbit. With positive probability both land in the square, forcing equality everywhere.

For $p\ge1$ and $r\ge3$ take $q=r+1$ classes of $p$ identical sites each. Use value one within classes and $-1/(q-2)$ across them. The observation is indefinite, while the restriction to $q-1$ classes is the Gram matrix of a regular simplex with repetitions. Reassign the last class to copies of a vector in the first class for the ideal. Only $p$ sites are corrupted. For $q\ge4$, losing fewer than $qp/4$ sites leaves, after ignoring the last class as well, strictly more than half of the transitive observation. This is impossible by the observation above.

For all small ranks one can instead use three equally sized classes with value one within and minus one across. This is indefinite. Reverse the sign on just one pair of classes in both directions. The result is an outer product of signs, a rank-one correlation matrix. Any equivariant prediction has common diagonal, common cross value and common value on distinct sites of one class. Agreement after losing fewer than half a class retains representatives of all three classes, whose different ideal cross values are incompatible. With classes of size $p$ declare one end class corrupted. This also gives $\Omega(p)$ for $r\le2$.

For $T\ge1$ and $r\le3$ use the same three-class example with size $a=\max(1,\lfloor T/4\rfloor)$. The error graph is $K_{a,a}$, with $a\le d,\Delta$. For $a=1$ the single edge is allowed by definition of $T$. Otherwise each total cost is at most $2a\Phi_j(T)\le M_j$. This gives $\Omega(rT)$ for these ranks.

## 4. One sign change repairs a negative direction

Assume $r\ge4$, $T\ge1$. For $T\ge4$ let $l$ be the largest even integer at most $\min(r,T)/2$ and put $a=\min(d,\lfloor T/(2l)\rfloor)$. Then
$$ T/4\le la\le T/2, $$
since $l\ge\min(r,T)/4$ and $T\le rd$. For $1\le T\le3$ take $l=2,a=1$. Form $g=\lfloor r/(2l)\rfloor$ identical square grids of side $l$, with $a$ scalar sites at every cell. There are $G=gl$ rows in total and $n=Gla=\Omega(rT)$ sites. In each grid mark half the rows positive and half negative.

Let $R$ be the site-by-row incidence matrix, and $Z$ the site-by-column incidence matrix with the nonzero entry at each site replaced by the sign of its row. Columns in different grids have distinct labels. Put $P=I_G-\mathbf1_G\mathbf1_G^{\mathsf T}/G$, and let $\mathbf1$ be the constant site vector. Observe the symmetric array
$$
 A_0=ZZ^{\mathsf T}+RPR^{\mathsf T}-\gamma\mathbf1\mathbf1^{\mathsf T}
$$
for small positive rational $\gamma$ chosen below. The first two terms annihilate $\mathbf1$, by balance and equal row sizes. Hence the observation is indefinite. Grid permutations, column permutations, permutations of rows preserving signs, simultaneous interchange of the two sign classes within any grid, and within-cell permutations preserve the array. They act transitively.

In just one grid change a single positive row to negative in $Z$, obtaining $Z'$. Define
$$
 L_0=Z'Z'^{\mathsf T}+RPR^{\mathsf T}-\gamma\mathbf1\mathbf1^{\mathsf T}.
$$
This time $\mathbf1$ belongs to the span of $[Z',RP]$. In detail, $v$ equal to $-G/2$ times the sum of the changed grid's $l$ columns of $Z'$ is row-constant with mean one. Thus $\mathbf1-v=RPu$, with $u$ the row values of $\mathbf1-v$. This writes $\mathbf1=[Z',RP]c$ with
$$ \|c\|^2\le E=lG^2/4+G(1+G/2)^2. $$
Taking $\gamma=1/(2E+1)$ makes $I-\gamma cc^{\mathsf T}$ positive definite. Since $P$ is an orthogonal projection, $L_0$ is positive semidefinite of rank at most $2G\le r$. Both arrays have the same positive constant diagonal $2-1/G-\gamma$. Divide both by this constant to get the promised unit diagonals and rational entries.

The errors are exactly $l$ disjoint copies of $K_{a,(l-1)a}$, between the flipped cells and the other cells of their columns. They have degeneracy $a$ and maximum degree $(l-1)a$. For $T\ge4$ the degree sum is at most $2(la)^2$ and maximum degree at most $T$, so each cost is at most $2(la)^2\Phi_j(T)/T\le M_j$. In the small case the two stars together give two edges, which need not both fit a single-edge budget. We specify the small-scale modification below.

For $T\ge4$ and $G\ge4$, losing fewer than $n/4$ sites and then excluding the one flipped row leaves more than half the sites. The prediction agrees with the observation there. Transitivity gives the contradiction of Section 3, proving the lower bound.

**Small scales.** If $G<4$ then $r<16$. For bounded $r$ use the three-class construction with $a=\max(1,\lfloor T/32\rfloor)$, giving the same order with a different absolute constant. If $T\le3$ and $r\ge16$, use $l=2,a=1$ but put only **one column** in each grid. Keep two rows of opposite signs, $g=\lfloor r/4\rfloor$ grids, and the same centered row construction with $G=2g$. There is now only one flipped entry of $Z$ and one erroneous edge. The proof of positivity uses the sum of the changed grid's columns as before, now a single column, with the same bound on $E$. The rank is at most $g+G\le r$, transitivity persists, and $n=G=\Omega(rT)$ with $G\ge4$. This proves the lower bound in all cases. $\square$
