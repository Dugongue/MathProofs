# Rank and site parameters alone suffice at the sharp mixed threshold

In [the mixed corruption theorem](../MixedCorruptionThreshold/MixedThreshold35.md) the deterministic search had a factor $(a+2)^{O(p+1)}$ for $p$ unrestricted sites and $a$ faulty blocks per trusted row. Here we remove this factor. We need neither a bound on the local dimensions nor a field-size parameter.

## 1. Statement

An observed symmetric bilinear form $A$ is given on the direct sum of explicitly based spaces at $n$ sites. An explanation is a symmetric form $L$ of rank at most $r\ge1$, together with a trusted set $H$ of at least $n-p$ sites. Each block row of $A-L$ on $H\times H$ has at most $a$ nonzero blocks. Entries touching sites outside $H$ are unrestricted. The site support of a functional is the number of sites where it is nonzero. Every nonzero row combination of $L$ has site support at least $\Delta$.

**Theorem.** Assume

$$
 \Delta>\max\{3p,\,2p+2(r+1)a\}.
$$

Given $r,p,a$, a single equivariant symmetric reconstruction agreeing with **every** explanation on its entire trusted square, and having the true rank, can be computed deterministically in
$$
 ((r+2)(p+2))^{O((r+1)(p+1))}N^{O(1)}
$$
field and elementary operations. The exponent of the explicit length $N$ is independent of all error budgets. For $p\le 2ra$ the sharper bound $(r+2)^{O(r+p+1)}N^{O(1)}$ holds. Equivariance allows site permutations and arbitrary independent changes of basis at the sites.

Both threshold terms are sharp by the examples in Section 5 of the linked theorem. For $p>2ra$ that theorem already gives the required cost since $a\le p$. We address $p\le 2ra$, writing $s=r+1$. In this regime
$$
 \Delta>3p+2a.
$$

The obstacles are that branching over a large discrepancy neighborhood can cost $a$ choices per step, and relaxing each site's discrepancy allowance separately can charge the same omitted sites many times. We certify the **joint** error neighborhood for a small family of bases. This suffices for soundness even if some temporarily retained sites are themselves corrupt. A largest agreement core then removes dependence on those choices.

## 2. Fits and the basis family

Use the weighted selection on blocks from [Sharp Block Spread, Section 2](../SharpBlockSpread/LocalThreshold33.md). When fitting a scalar row to $j\le r$ predictor rows, use relative error $\epsilon=1/(32s)$ on the augmented local column spans. Enumerate selected bases and verify the coefficients on the full current domain. A fit with tolerance $u$ is found whenever one exists and every nonzero coefficient combination has site weight at least $v$ with $(1-\epsilon)v>(1+\epsilon)u$. Such a separation guarantees a selected basis of correct positions. If separation is unknown, every returned fit is still verified at tolerance $u$. Each test takes $(r+2)^{O(r+1)}N^{O(1)}$ operations. We count faulty sites, not individual scalar positions.

For any matrix $T$ of rank at most $r$ on a set $Z$ of sites, form the following family of scalar row bases. Take any basis of all rows. Branch by deleting one of the sites represented in the basis, keeping the full column domain unchanged. At each child take a basis of the remaining rows and continue to depth $p$. Store each basis encountered. This requires at most $(r+1)^{O(p+1)}$ polynomial operations. For every $U\subseteq Z$ missing at most $p$ sites of $Z$, the family contains a basis for the rows on $U$, consisting of rows of $U$. Indeed remove a represented site outside $U$ whenever possible. At termination the stored basis lies in $U$ and spans even the remaining superset.

## 3. Searching for a partial chart

Search for a rank cap $l$ starting at zero. At a node let $Z$ consist of all sites except $d\le p$ already omitted, and put $t=p-d$. Recompute all tests at the node. Branching on a list means trying each single site on it for omission, failing if the budget is exhausted or the list is empty. A requested site, when specified, cannot be omitted.

Scan scalar rows on $Z$. With $j$ earlier pivots test each new row at tolerance $t+(j+1)a$ against the observed pivots. On failure add it as a pivot. If $l+1$ pivots are reached, branch on their sites. Otherwise let $C$ contain the coefficient rows, with identity entries for pivots and zeros in columns introduced later. Fit each observed scalar pivot column to $C$ at tolerance $t+a$. On failure, or if the coefficient columns form a nonsymmetric matrix $B$, branch on the pivot sites. Otherwise let $T=CBC^{\mathsf T}$, including $T=0$ for the empty basis.

Write $D_i$ for the set of block columns on $Z$ where the **whole** block row at $i$ differs between $T$ and $A$. Require the following.

1. For each $i\in Z$, $|D_i|\le t+a$.
2. For each basis in the family of Section 2 for $T$ and each $i\in Z$, the union of $D_i$ and the $D_j$ for the sites of the basis has size at most $t+sa$.

On violation branch on the pivot sites and the sites involved in that test, at most $2r+1$ in total. The potentially large set of discrepant columns is never the branch list. If all tests pass, return the partial chart $(Z,T)$.

### Completeness along a trusted path

Fix an explanation with rank $k$ and suppose $l=k$. At a node with $H\subseteq Z$, at most $t$ active sites lie outside $H$. As long as all pivots are trusted, their ideal rows are independent. For the induction, the ideal restricted to $H$ has rank $k$ and support at least $\Delta-p$ since the omitted sites cannot support a nonzero row or column combination. Every nonzero prediction from $j$ ideal-independent observed pivots has weight at least $\Delta-p-ja$ on $H$. The separation of Section 2 holds with $u=t+(j+1)a$. In fact $v=\Delta-p-ja>p+(2s-j)a$, exceeding $u$ by at least $a$ when $a>0$, while $u\le (2r+s)a$. For $a=0$ we have $p=0$ and strict positivity suffices. Thus a trusted row dependent on the pivots passes, because outside $H$ only $t$ positions can be lost. Any returned expression for a trusted row is true there, since an incorrect relation would have ideal support at most $t+2(j+1)a<\Delta-p$.

If all selected pivots are trusted, the finished scan therefore gives the true coefficient matrix on $H$. It cannot have reached $k+1$ pivots. The design on $H$ has minimum support at least $\Delta-p$, so fitting the pivot columns at tolerance $t+a$ recovers their true principal matrix. In particular $B$ is symmetric and $T$ agrees with $L$ on $H\times H$. For any collection of at most $s$ trusted sites the union of their discrepancy neighborhoods has size at most $t+sa$, since all excluded columns are common to the rows. A single trusted site has at most $t+a$ discrepancies.

Consequently every prescribed branch list contains at least one site outside $H$ when the node fails. This proves that a search at rank $k$ succeeds, even when required to keep any one specified site of $H$. The returned chart need not itself contain $H$.

### Soundness without trusted pivots

Consider **any** returned chart at cap $l\le k$. Set $U=Z\cap H$. The ideal restricted to $U$ has rank $k$ and minimum support at least $\Delta-p-d$. Choose from the basis family a basis of the rows of $T[U,Z]$. For each scalar row in $U$ its expression in this basis is a relation involving at most $s$ rows, covered by the second test. The same relation holds in $L[U,U]$. In fact any discrepancy there would be supported on at most
$$
 (t+sa)+sa=p-d+2sa<\Delta-p-d
$$
sites. Thus the dimension of the chosen basis must be at least $k$. Since $T$ has rank at most $l$, all three ranks equal $k$. The common expression coefficients give the column space of $L[U,U]$ and contain every column of $T[U,U]$ in that same space. Each column difference has support at most $t+2a$ by symmetry and the first test, forcing it to vanish. This proves $T[U,U]=L[U,U]$ and excludes every smaller cap.

## 4. An invariant result from noncanonical witnesses

At the first successful cap, repeat the search requiring each site in turn. Keep one chart per successful request and also the initial chart. Their union $W$ contains the trusted set of every explanation by completeness.

For a fixed explanation take a factorization $L=QJQ^{\mathsf T}$ in a column basis with $J$ nonsingular and symmetric. Each chart can be given the same pairing matrix with coordinate rows agreeing on $U=H\cap Z$ by soundness. Indeed after restriction to $U$ both presentations have full rank and the column bases are related by a unique invertible change of coordinates. For any scalar row in the chart its coordinates predict the observed values on $H$ with at most $p+a$ site mismatches. The first test gives at most $t+a$ on $U$ and at most $d$ further sites in $H$ are absent. This prediction is unique since
$$
 \Delta-p>2(p+a).
$$
Thus the charts agree in coordinates wherever they overlap. The algorithm aligns every chart with the initial one using the overlap, which contains a full-rank common trusted restriction by $\Delta>3p$. Let $P$ denote the resulting coordinates on $W$, so $P_H=Q_H$ in the reference frame.

Fit each scalar row on $W$ to $xJP_W^{\mathsf T}$ at tolerance $p+a$. Each site already in $W$ has its chart coordinates as a fit. For a row of a chart this follows on the chart from agreement of the aligned factors and the first test, with at most $d$ other sites of $W$ to add. The design has minimum support at least $\Delta-p$, so the fits are unique. For a new site require success for every scalar row and verify that the entire block row then has at most $p+a$ discrepant sites on $W$. Use only the sites with successful fits. For each such site write $P_i'$ for its fitted block of coordinate rows.

Repeatedly delete any site $i$ with fewer than $n-p-a$ remaining sites $j$ satisfying
$$
 A_{ij}=P_i'J(P_j')^{\mathsf T}.
$$
Count the diagonal. The threshold stays fixed. The largest qualifying subset survives since agreement counts are monotone in the set. It contains $H$ because the rows there have their true coordinates and satisfy the bound within $H$.

To see independence of all choices compare with the conceptual procedure of fitting directly to $Q_H$ on $H$ with the same tolerance, checking whole block rows and then pruning. Every chart point has these conceptual coordinates by uniqueness. Every candidate from fitting on $W$ is a conceptual candidate with the same coefficients. Conversely every site in the final conceptual core has at most $p+a$ absent or mismatching sites combined. Its predicted values on $W$ therefore fit too, since on every site of $W$ the conceptual coordinates agree with the chart. Thus the two final cores coincide. The conceptual description is equivariant under all allowed changes. For basis changes within a site, a block fit is a linear map with a common exceptional set of positions. Testing scalar rows then verifying the whole block recovers exactly this intrinsic condition, by uniqueness of scalar fits.

Return the product on the final core extended by zeros. It has rank $k$ because $H$ remains, and agrees with all explanations on their trusted squares. The zero-rank case uses empty coordinate rows. All choices were auxiliary.

There are at most polynomially many searches, each with branching factor at most $2r+1$ and depth at most $p$. The basis family and linear fits at a node have the time bounds of Section 2. This proves the theorem. $\square$
