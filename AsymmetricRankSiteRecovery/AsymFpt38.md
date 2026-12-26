# Removing the ordinary error budgets from asymmetric repair

We use the model of [Asymmetric Repair Threshold](../AsymmetricRepairThreshold/RectangularThreshold37.md). In particular left sites $I$ and right sites $J$ carry arbitrarily large separate vector spaces. The observed rectangular matrix is $A$. An explanation consists of a matrix $L$ of rank at most $r$ and a trusted rectangle $I_0\times J_0$ missing at most $p$ left sites and $q$ right sites. Here $q$ is an omission budget, **not** a field size. On the trusted rectangle there are at most $a$ erroneous blocks per row site and $b$ per column site. We replace both ordinary budgets by zero if either is zero. The minimum nonzero column and row supports of $L$, counted in sites, are at least $D$ and $E$ respectively. Put $s=r+1$.

**Theorem.** Under the full sharp hypotheses
$$
 D>2p+2b,\qquad E>2q+2a,
$$
$$
 D>2p+2sb\quad\text{or}\quad E>2q+2sa,
$$
$$
 D>3p\quad\text{or}\quad E>3q,
$$
one can deterministically construct an equivariant matrix of the true rank agreeing with every explanation on its entire trusted rectangle in $f(r,p,q)N^{O(1)}$ field and elementary operations. Neither ordinary budget, the field size, nor the local dimensions occur in the parameter factor. We assume the stronger side in the middle condition is specified. By transposition take it to be $E>2q+2sa$.

A central issue is that the weaker side may admit many locally plausible coordinates, even though every genuinely trusted site has unique coordinates. The algorithm keeps lists on that side. Arbitrarily choosing one plausible answer prematurely can lose equivariance.

## 1. Fitting one site with many coordinates

When fitting a scalar column to $j\le r$ predictors, use [weighted selection on blocks](../SharpBlockSpread/LocalThreshold33.md) applied to the augmented columns, with row sites as positions. If all nonzero predictions have support at least $v$ and the allowed number of mismatches is $u$, assume
$$
 (1-\epsilon)v>(1+\epsilon)u.
$$
Enumerating subfamilies of at most $j$ selected sites, solving on a basis from each, and checking the candidates on the whole domain lists **all** solutions. For each solution its selected correct sites must span, since otherwise a nonzero prediction would be supported on the selected errors of that solution. The selected list has size polynomial in $r+1$, $1/\epsilon$ and $\log(2N)$, so the solution list has size at most $((r+1)\epsilon^{-1}\log(2N))^{O(r+1)}$. This uses no enumeration of scalar coordinate choices in a site. The transposed statement holds as well.

We also need all fits of a whole column site by a coefficient matrix, allowing a common set of at most $u=b+p$ faulty row sites.

- If $b\le3p$, branch on violated linear equations, one scalar column at a time with the common deleted set. A minimal inconsistent scalar subsystem uses at most $j+1$ equations. Drop one represented site and recurse up to depth $u$. At consistency stop, since if $v>u$ every remaining system has full predictor rank and the solution is unique. All possible fits are found by following branches inside their discrepancy sets.
- If $b>3p$ and $v>2b$, use the scalar lists with $\epsilon=1/16$. Here $3u<2v$. If a scalar list is empty the block list is empty. If all are singletons verify their combination. Otherwise choose one nonsingleton list and try each of its members. Its discrepancy set $F$ has size at least $v-u$, by comparison with an alternative. For any other scalar list at most one choice can have discrepancies whose union with $F$ has size at most $u$. Indeed the union of two such candidates' discrepancy sets has size at most $2u-|F|\le3u-v<v$. Complete the block in this way and verify the common budget.

Thus the block list size is bounded by $f(r,p)\log^{O(r+1)}(2N)$, including for unbounded site dimension. We can reduce $u$ in the checks without losing any solution. When the assumed support conditions are used only conditionally on a target existing, list generation can still be performed blindly by these rules. In an underdetermined consistent branch in the first case return no solutions from that branch. Every returned answer is verified, and under the promises the lists are complete.

## 2. The objective of the search

Fix a genuine explanation of rank $k$. We aim to obtain left coordinate rows $P$ on a set $W$ containing $I_0$, agreeing there with a full factorization $L=P_*Q_*^{\mathsf T}$ in some frame. Our construction works for every explanation. The frame is arbitrary because any two full factorizations are related by $(P,Q)\mapsto(Pg,Qg^{-{\mathsf T}})$.

Once this is done, list the fits of each right site to the observed values on $W$ with budget $b+p$, using Section 1. The column support of the design is at least $D-p>2b+p$. For $b\le3p$ it exceeds the tolerance, and for $b>3p$ the second list construction applies. Each site of $J_0$ has exactly one fit, its true coordinate. Indeed the true prediction has at most $b$ errors on $I_0$ and an alternative would give a nonzero prediction there with at most $2b+p$ discrepancies. This contradicts $D-p>2b+p$. Retaining only singleton lists on the right and zeroing the other right sites therefore suffices if $W$ and its coordinates are intrinsic. For noncanonical $W$ a further step is needed.

## 3. When $q\le 2ra$

Here $E>3q+2a$. We first find possibly noncanonical charts. At a node the current rectangle is $U\times V$ with $d$ left and $e$ right omissions. Write $p'=p-d$, $q'=q-e$. Branching on a set of sites means trying to omit one and restarting, respecting the separate budgets and a possible required left site.

Try rank caps $l$ from zero upward. Greedily scan scalar rows with $j$ pivots so far, fitting to the observed pivots on $V$ at tolerance $q'+(j+1)a$. Retain any passing coefficients. On failure insert the row as a pivot. Branch on the pivot sites if there are $l+1$ pivots. Form the coefficient matrix $C$ with identity pivot rows and zeros for later additions. Fit each scalar column separately to $C$ at tolerance $p'+b$. On failure branch on the pivots and that column's site. Otherwise form the matrix $T$ of predictions.

These tests use the scalar procedure of Section 1. If the current domain contains the trusted rectangle and the pivots are trusted and independent, nonzero predictions on the row test have weight at least $E-q-ja$ on $J_0$. This exceeds the tolerance by more than $a$, since $E>2q+2sa$. The tolerance is at most $(2r+s)a$. Thus $\epsilon=1/(32s)$ suffices, including the positive-weight, zero-tolerance case. A trusted row passes exactly for true dependence because the ideal discrepancy of any passing relation has support at most $q'+2(j+1)a$ on $J_0$. Thus trusted pivots stay independent. After a completed scan with trusted pivots, $C$ restricted to $I_0$ is a basis of the ideal column space there. The column fit then has minimum weight at least $D-p>p+2b$, and tolerance at most $p+b$. Take $\epsilon=1/(16(p+1))$. Every trusted column fits and its prediction on $I_0$ is exact by the column support bound.

Require at most $a+q'$ discrepant blocks per row site and $b+p'$ per column site. Also construct a family of scalar row bases of $T$, keeping all columns, recursively omitting a site of the current basis and taking another basis for at most $p$ levels. As in [Rank and Site Recovery, Section 2](../RankAndSiteRecovery/RankSite36.md), every subset of rows obtained by deleting up to $p$ sites has a basis in this family. For each family member and each additional left site, require that the union of the discrepant column neighborhoods of their row sites have size at most $sa+q'$. On any failed check branch on the pivots and the tested sites, without branching on their error neighborhoods. Finally require column support of $T$ greater than $p$, branching only on pivots on failure. This test asks whether any deletion of up to $p$ row sites drops rank, checked by the same basis recursion. With trusted pivots and the trusted rectangle present, $T$ has rank at most $k$ and is ideal on that rectangle, so its column support is at least $D-p>p$. Otherwise stated, a passing node is accepted only after all checks.

At cap $k$ a path keeping the trusted rectangle always succeeds because any failed check with trusted pivots must involve a nontrusted site. For soundness take any acceptance at cap at most $k$. Restrict to $I_0\cap U$ and $J_0\cap V$. The ideal still has rank $k$. Take from the family a basis of the rows on $I_0\cap U$ before restricting columns. Their row expressions hold in the ideal on the intersection, since the discrepancy of a relation has support at most
$$
 sa+q'+sa<E-q-e.
$$
Thus the basis has size $k$ and the common row expressions put the predicted column space on that intersection inside the ideal one. Every column difference has support at most $b+p'+b<D-p-d$, so vanishes. This proves the cap and exact overlap assertions.

Keep a chart from the first successful cap and one for each successful required-left-site test. The left union $W$ contains $I_0$. Align each chart's factorization with the ideal on its trusted overlap, for the proof only. Each left coordinate predicts the observations on $J_0$ within $a+q$, by the chart's row test and the at most $e$ missing positions. This prediction is unique since $E-q>2(a+q)$. Thus the aligned left factors coincide wherever shared.

To implement this alignment, choose any one chart as reference. The column support check ensures the left coordinates on every pairwise overlap span, since passing from either left domain to the intersection loses at most $p$ further sites. Hence the transition is uniquely obtained from those coordinates alone.

### Making the answer intrinsic

Call the right lists of Section 2 the initial right labels. Choose a temporary representative of each nonempty list. Fit every scalar left row against these representatives on the nonempty sites with tolerance $2q+a$. Nonzero predictions there have weight at least $E-q>2q+2a$, so again $\epsilon=1/(32s)$ suffices. Filter the scalar answers for at least $|J|-q-a$ agreements with **some** label at each counted site. This implies at most $q+a$ misses on $J_0$, so at most one scalar answer survives per row. Combine the answers for each left site, if all exist, requiring the same agreement count with a common label at each counted site for all its rows.

Prune the two sides simultaneously until stable. Delete a left label with fewer than $|J|-q-a$ matching right sites, counting a site once if any live label matches. Delete a right label with fewer than $|I|-p-b$ matching left sites. All trusted labels survive, since the temporary choices are correct on $J_0$, the allowed losses outside $J_0$ suffice for every trusted left row, and the trusted pair alone meets both thresholds.

Compare two runs in the frame of the same ideal. Left labels in either run, including the initial coordinates on either $W$, miss at most $q+a$ observations on $J_0$, so they coincide wherever both defined. Thus every final right label of the first run already fits on the second $W$ within $p+b$ losses, counting even positions without a surviving left label as losses. It occurs in the second initial lists. Every final left label of the first run misses at most $q+a$ observations on $J_0$ and hence at most $2q+a$ among the temporary representatives of the second. It is therefore enumerated and passes the filters using the transferred right labels. This whole stable system survives the second pruning. Reversing the comparison proves equality. The argument also compares runs after transporting the sites and local coordinates by arbitrary permutations and basis changes, since all final tests concern whole blocks and true scalar fits are exhaustively enumerated.

Use surviving left labels and singleton surviving right lists, putting zero elsewhere. Their product has rank $k$ and is intrinsic. The trusted rectangle was arbitrary.

## 4. When $q>2ra$

In this case $a$ is bounded in terms of $q$ (take $r\ge1$). For $b\le3p$ the bounded-budget algorithm in [Asymmetric Repair Threshold, Section 4](../AsymmetricRepairThreshold/RectangularThreshold37.md) already suffices. Suppose $b>3p$. Thus $D>3p$.

Consider **all** rank-at-most-$k$ patches on $U\times V$ with $d\le p$, $e\le q$ omissions, row errors at most $a$, column errors at most $b+p-d$, and row support greater than $q+2sa$. Every genuine trusted rectangle is included. Each patch agrees with the fixed ideal on the intersection and has rank $k$. Indeed there the ideal has row support at least $E-q-e>2sa$. Any relation of at most $s$ patch rows holds in the ideal, by the bound of $2a$ discrepant positions per row. Expressing the rows in a basis gives full rank and equality of column spaces. A column difference has weight at most $2b+p-d<D-p-d$, forcing agreement. The patch therefore has column support at least $D-p-d>2b$.

Align the factors in the ideal frame on the intersection. Any two patches have equal left coordinates wherever shared. To see this, on their mutual rectangle the common left sites include the triple overlap with $I_0$, which spans by $D>3p$. The common right sites preserve both ranks by the row support check. Their row relations of size at most $s$ coincide by the row error bound and the remaining row support greater than $2sa$. Hence their left factors there differ by an invertible transformation fixed on a spanning set, the triple overlap. The transformation is the identity.

Consequently the union $W$ of all these left domains and its coordinates are intrinsic up to frame. One witness per possible required left site suffices to produce them, using the same alignment on common left sites. Section 2 then finishes the repair.

### Finding witnesses with a large column budget

As above try caps $l$ up to first success. At a node with current omissions $d,e$ reason conditionally on a target patch of rank at most $l\le k$ inside the node, with omissions $d',e'$.

Scan scalar rows against $j$ pivots with tolerance $(j+1)a$, by exact bounded branching. For each failure insert the pivot and record its site and a minimal failing witness of column sites. Such a witness has size at most $(j+1)((j+1)a+1)$. Indeed by minimality each site is covered by a discrepancy vector on the witness of weight at most $(j+1)a+1$, and a basis of these vectors covers their union. Shrinking by repeated tests finds one.

Branch on every recorded site, and also consider the case that all recorded sites belong to the target. In that case each pivot is independent in the target by its failing witness, since dependence would supply a fit there. Each successful expression on a target row is true there since its discrepancy in the target has support at most $2(j+1)a$. Thus $l+1$ pivots rule this case out. Otherwise the pivot coefficient matrix $C$ on target rows is a basis matrix of the target column space. In particular its minimum nonzero weight there exceeds $2b$.

List the whole column-site fits to $C$ with tolerance $b+p-d$ using Section 1. Every target column has its true fit listed, since adding $d'-d$ rows costs at most that many extra sites. Branch by omitting any one empty-list column if one exists. Otherwise at most
$$
 q+4ra
$$
lists can be nonsingletons if a target containing the recorded sites exists. Indeed for each nonsingleton target column site take an alternative to its true fit and choose one scalar column where the coefficients differ. The prediction difference on target rows has weight greater than $2b$ and at most $2(b+p)$. The true fit must err on more than $b-p$ sites in that support because the alternative errs on at most $b+p$. All chosen differences belong to a common space of dimension at most $r$, so their supports together have size at most $2r(b+p)$ by taking a basis. Counting true errors there gives at most $2ra(b+p)/(b-p)\le4ra$ such column sites. At most $q$ other sites occur outside the target.

Reject the case if this bound fails. Otherwise try all assignments of one fit to each list, which includes a choice exact throughout the target. On any row budget violation branch on that row site and any $a+1$ offending column sites. This preserves a target for its exact choice. If all row budgets pass, test the row support threshold $q+2sa$ by rank-drop branching on column bases. On failure discard this choice. An exact choice on a target has the same rank as that target, so restriction to it preserves rank and cannot increase minimum support. A passing choice already gives a patch.

Thus each successful branch is sound, and at least one branch preserves any existing target up to acceptance. If rank zero is possible the same overlap argument forces the true rank zero and one returns zero.

## 5. Cost

All omission trees have depth at most $p+q$. The branching and the lists, including their bounded products in Section 4, cost at most $f(r,p,q)\log^{g(r,p,q)}(2N)$ choices per node, each with polynomial work apart from parameter factors. The number of scalar rows, sites, pruning steps and required-site tests is polynomial apart from the same types of factors. Any resulting parameter-dependent power of $\log(2N)$ is bounded by a parameter factor times $N$. This proves the claimed bound. $\square$
