# Two independent allowances in Gram recovery

**Theorem.** Suppose the hidden real symmetric block form is positive semidefinite of rank at most $r\ge1$. At most $p$ sites are wholly corrupted. Elsewhere the diagonal blocks are exact, and the graph of incorrect pairs has degeneracy at most $d$, maximum degree at most $\Delta$ and at most $m$ edges. Allow the output to have rank at most $r+k$ and at most $v$ negative eigenvalues, counted with multiplicity. Write
$$
 s=\min(r,k+1,v+1),\qquad
 T=\min\{\Delta,rd/s,\sqrt{m/s},m/s\}.
$$
The optimal worst-case number of sites lost in equivariant principal recovery is
$$
 \Theta\left(\frac{rp}{s}+rT\right).
$$

This is over unrestricted site dimensions. The upper bound is deterministic fixed-parameter tractable in $r,p,\lceil T\rceil$ in exact ordered field operations and discrete bit operations. The lower bound permits arbitrary editing. It uses rational observations and ideals with identity diagonal blocks, and only permutation invariance. For budgets smaller than $s$, blocks allow one damaged pair to affect several spectral directions.

The guarantee is simultaneous agreement on a large principal square with each possible ideal, allowing different exceptions. Independent local basis changes and site permutations act on the data. By inertia invariance both output constraints respect these actions. The formula includes zero budgets and either allowance may be unbounded by omitting its term in the minimum defining $s$.

In particular one must relax **both** restrictions to realize the general benefit of rank slack. The proof combines [positive recovery](../PositiveRecoveryFrontier/README.md) with the [degree-cost construction](../DegreeCostFrontier/README.md). A new feature is the use of two different sign changes, one removing rank and the other removing negative directions.

## 1. Rounding a promise of positive repair

Suppose a matrix can be made positive semidefinite of rank at most $r$ by deleting $u$ sites. List all inclusion-minimal such deletions of size at most $u$. Branch on a nonsingular $(r+1)$-minor when rank is too large, and otherwise on the sites of coordinate vectors forming a basis modulo the radical when positivity fails. Such a basis sees the entire inertia. Every extension has to hit the witness. Stop at success and check minimality.

Remove every label in at least a fraction $s/(8r)$ of the distinct listed deletions and zero touching blocks. This costs at most $8ru/s$ sites. The remaining rank is below $r+s$. Indeed a nonsingular minor of order $r+s$ would lose in expectation fewer than $2(r+s)s/(8r)<s$ scalar rows and columns under a uniform listed deletion, whereas each must erase at least $s$ of them.

Now take a principal submatrix on a basis modulo the surviving radical, of order below $2r$. If there were at least $s$ negative eigenvalues, each listed deletion would have to erase at least $s$ of these coordinates by interlacing, since it leaves a positive semidefinite restriction. The expected number erased is below $2rs/(8r)$, a contradiction. Thus both allowances are met by the same invariant choice.

## 2. Upper bound

For maximum degree $D\ge1$ the bounded-degree proof in Section 2 of [positive recovery](../PositiveRecoveryFrontier/README.md) gives a matrix after $O(p+rD)$ omissions, agreeing with each ideal off $O(p+rD)$ sites, which needs at most $2p$ further deletions to be positive semidefinite of rank at most $r$. This is the step using a spanning set independent in the discrepancy graph, before its final repair. Apply Section 1 instead to obtain loss $O(rp/s+rD)$. When $D=0$ apply Section 1 directly to the observation with budget $p$.

For $d\ge1$ take [arbitrary-field recovery](../AllFieldSharpRecovery/README.md) with allowance $2r$ for the preliminary rank. This costs $O(p+rd)$ sites of agreement, so Section 1 gives loss $O(rp/s+r^2d/s)$. When $d=0$ there are no ordinary edge errors.

One can also charge one endpoint of each error as a corruption and use budget $p+m$ in Section 1. Or for $m\ge s$ charge every site of degree greater than $D=\lceil\sqrt{m/s}\rceil$ as an extra corruption. At most $2m/D$ sites are charged, giving $O(rp/s+r\sqrt{m/s})$ by the degree argument. These are promise reductions, requiring no knowledge of the charged sites.

Choose the route giving the minimum term in $T$, resolving zero by the no-edge case. The resulting degree, degeneracy and enlarged corruption budgets used as parameters are bounded in $r,p,\lceil T\rceil$. Thus the indicated running time follows.

## 3. A grid with either spectral obstruction

A useful fact about a symmetry subgroup is that if two invariant arrays agree on a square retaining more than half of every orbit, they agree everywhere. A uniform group element sends the two endpoints of any pair marginally uniformly into their orbits, so with positive probability both land in the retained set.

Assume first $s<r/128$. We describe fillings for $g$ identical grids, each with $l$ rows, $w$ columns and $a$ repeated sites per cell. We use either $l=2,w=1$, or $l=w$ even and at least eight. The site dimension is $b$ on all grids. Perform the scalar constructions below first and tensor every scalar entry with $I_b$. Exactly $q$ grids will be altered, with $qb\ge s$ and $g\ge 16q$. We will ensure $bg(l+w)\le r$.

Number the rows within each grid. Let $R$ be its site-by-row incidence matrix and let $Z$ be its site-by-column incidence matrix, with each nonzero entry replaced by the sign of the corresponding row. A sign flip in one row changes $ZZ^{\mathsf T}$ only on the $w$ complete bipartite graphs between that row's cell and the other cells of the same column. Each has parts of sizes $a,(l-1)a$.

### Rank obstruction when $s=k+1$

In each grid use $l/2+1$ positive rows and $l/2-1$ negative rows. With $P_l=I_l-\mathbf1\mathbf1^{\mathsf T}/l$ observe
$$ ZZ^{\mathsf T}+RP_lR^{\mathsf T}. $$
Divide by its constant diagonal $2-1/l$. Different grids have zero cross entries. In the ideal flip one positive row in each of $q$ grids. The observed rank per grid before tensoring is $w+l-1$. The only column combinations of $Z$ constant on each row are multiples of the sign vector repeated across columns. This vector has nonzero mean, so cannot lie in the centered row span. After a flip its mean is zero, and the rank drops by exactly one. Both arrays are positive semidefinite.

After tensoring, pad the two arrays by as many identical additional rank-one summands as needed to bring the ideal rank to exactly $r$. Each summand is a disjoint all-ones square on as many new scalar sites as there are original grid sites in total. Cross terms are zero. The observed rank is $r+qb>r+k$.

### Inertia obstruction when $s=v+1$

Choose $g$ divisible by $q$. Use $q$ identical bundles of $g/q$ grids with balanced signs in each grid. In a bundle let $R,Z$ now be block sums over its grids and set $G=l g/q$. Use
$$ ZZ^{\mathsf T}+RP_G R^{\mathsf T}-\gamma\mathbf1\mathbf1^{\mathsf T}, $$
where $P_G$ centers across all rows of the bundle and $\gamma>0$ is small rational. The constant vector gives a negative direction. In the ideal flip a positive row in just one grid per bundle. The resulting $Z'$ has the property that $-G/2$ times the sum of its changed grid's columns is row-constant of mean one. Thus $\mathbf1$ belongs to the span of $[Z',RP_G]$. Writing $\mathbf1=[Z',RP_G]c$ shows that any $\gamma<1/(1+\|c\|^2)$ gives positive semidefiniteness after the flip. Divide both matrices by $2-1/G-\gamma$, choosing $\gamma<1/4$. Use zero entries between bundles. After tensoring, the ideal has rank at most $bg(w+l)\le r$, while the observation has at least $qb>v$ negative eigenvalues.

In either construction every orbit needed on the grid sites has size at least a quarter of their total number $n=glwa$. Indeed grids are interchangeable in the rank construction, and bundles and grids within bundles in the inertia construction. Column permutations, sign-preserving row permutations and within-cell permutations preserve the data. Each nonempty sign class has at least a quarter of the rows. Padding classes have their own full permutations. The changed rows occupy at most $n/32$ sites. Loss below $n/16$ would therefore leave agreement with the observation on more than half of each orbit after dropping those rows as well. This forces equality and violates the relevant output constraint. Since $s<r$, at least one of the two obstructions applies.

## 4. Choosing scales

For the grid arguments take $s<r/1024$ and always use
$$ g=q\left\lfloor\frac{r}{qb(l+w)}\right\rfloor . $$

**Whole corruptions.** For $p>0$ take $l=2,w=1$, $q=\min(p,s)$, $b=\lceil s/q\rceil$ and $a=\max(1,\lfloor p/s\rfloor)$. Then $s\le qb\le2s$ and $g\ge16q$. All changes touch the $qa\le p$ sites of flipped rows. The grid size is of order $ra/b$, at least a constant times $rp/s$.

**Ordinary edges at small scales.** If $T=0$ nothing is needed. For $0<T<32$ use the same two-row construction with $q=\min(m,s)$, $b=\lceil s/q\rceil$, $a=1$. There is one edge per damaged grid and both graph caps are at least one. The loss is $\Omega(r\min(1,m/s))=\Omega(rT)$ in this range.

**Larger scales.** For $T\ge32$ take $q=s,b=1$, and let $l=w$ be the largest even integer at most $\min(T/2,r/(32s))$. This gives $l\ge8$ and $g\ge16q$. Put $a=\min(d,\lfloor T/(2l)\rfloor)$. Then
$$ T/64\le la\le T/2, $$
using $T\le rd/s$ and $d\ge1$. The changed graph has degeneracy at most $a$, maximum degree at most $la$ and at most $s(la)^2\le m$ edges. The site count is $\Omega(rla)=\Omega(rT)$.

## 5. Large allowances

Suppose $s\ge r/1024$. For whole corruptions compare two possible rank-one sign Gram matrices, one constant and the other changing signs on half of $2p$ sites. With the first observed, the second is explained by corrupting those $p$ sites. Their agreement requires losing at least $p$ sites in total across the two explanations. This gives order $rp/s$ in this regime.

For $0<T<4096$ compare two rank-$u$ ideals on $u=\min(r,m)$ disjoint pairs. Take one orthogonal unit direction per pair with either identical or opposite vectors within each pair. Observing the first gives the second as an explanation with $u$ wrong edges. Their common restriction requires losing at least $u$ sites. This gives $\Omega(rT)$ since $T\le m/s$ and the range is bounded.

For $T\ge4096$ take $r$ classes of $a=\lfloor T/1024\rfloor$ sites. Observe the identity and take the ideal with one all-ones block per class. The error graph has degree and degeneracy at most $a-1\le d,\Delta$ in the sense of both bounds, and at most $ra^2/2\le m$ edges since $m\ge sT^2$. The prediction must have constant off-diagonal entries on scalar sites. For $r\ge2$, retaining more than half the sites forces both a within-class and an across-class pair, impossible. For $r=1$ replace the all-ones block by a sign Gram matrix with signs as evenly divided as possible. Retaining more than three quarters forces both signs and a same-sign pair, again impossible.

Combining the two lower terms by their maximum proves the claimed order. $\square$
