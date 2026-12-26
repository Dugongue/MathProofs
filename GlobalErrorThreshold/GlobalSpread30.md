# Sharp order of the global error threshold for principal recovery

Consider symmetric observations $A$ on $n$ sites over an arbitrary field. Let $L$ have rank at most $r\ge1$. Assume every nonzero row combination of $L$ has at least $\Delta$ nonzero coordinates, where $1\le\Delta\le n$. The zero ideal is allowed. Permit arbitrary errors touching an unknown set of at most $p$ sites and at most $m$ further erroneous **ordered** entries elsewhere. Symmetric off-diagonal errors count twice.

The goal is to output a single symmetric matrix of the true rank such that, for every explanation, deleting a small set of sites from both dimensions makes the output and the ideal agree. The deleted sets can differ between explanations. This is a stricter metric than bounding total entrywise disagreement.

## 1. A threshold and its sharpness

**Theorem 1.** Suppose
$$
 s=r+1,\qquad h=\left\lfloor\frac{\Delta}{128s}\right\rfloor,\qquad
 \beta=p+\left\lfloor\frac{m}{h+1}\right\rfloor\le\Delta/128 .
$$
One can simultaneously recover with at most $p+3m/\Delta$ site deletions and return the exact rank. There is a Las Vegas algorithm with expected cost $(r+2)^{O(r)}n^{O(1)}$ on promised inputs, independent of field size. If $\beta\le\Delta/(128s)$ it can instead be made deterministic at the same cost. These bounds use field operations and ordinary polynomial bit operations. No equivariance of the approximate output is required.

In particular $p\le\Delta/256$ and $m\le\Delta^2/(32768s)$ suffice for the randomized result. Even among examples with $p=0$ one cannot extend the rank-independent deletion estimate $O(m/\Delta)$ uniformly to budgets of arbitrarily larger constant times $\Delta^2/s$, as shown below. We make no claim about the optimal constant.

The argument combines disjoint pivot trials with the weighted selection lemma of [Sharp deterministic recovery, Lemma 3](../SharpSpreadThreshold/SpreadThreshold29.md). Two further issues arise when the exceptional set can be a fixed fraction of the support bound. An incorrect trial can overestimate rank, and a good trial may have many residual errors incident with an unknown exceptional set. A two-sided spread test and a fractional covering certificate address them separately.

## 2. Two consequences of weighted selection

We recall the needed statement. For a list of vectors in dimension $j$ and a fixed tolerance $\epsilon=1/16$, one can deterministically select and weight $(j+1)^{O(1)}\log^{O(1)}(2n)$ of them, preserving within factors $1\pm\epsilon$ the count on which every linear functional is nonzero. The cost is $(j+2)^{O(j)}n^{O(1)}$. The same bound covers enumeration of all subsets of at most $j+1$ selected positions, since powers $\log^{O(j+1)}(2n)$ can be absorbed into $(j+2)^{O(j+1)}n^{O(1)}$.

For a matrix $P$ with $j$ columns and a target column $y$, we seek a vector $x$ with at most $u$ mismatches in $Px=y$. Select on the augmented rows $[P\mid y]$, enumerate all invertible $j$-row bases of the selected design rows, solve and verify on the full system. For $j=0$ test the sole prediction. This procedure can miss solutions in general. If every nonzero coefficient vector has prediction weight strictly greater than $2u$, it always finds any qualifying fit. Indeed the selected support weight of every nonzero prediction exceeds the selected weight of the true errors, so some selected correct equations span. The fit is then unique. On an arbitrary design any answer returned still satisfies the tested tolerance.

For a concrete matrix $T$, test its column space by taking a basis matrix and selecting on its rows. Compute the least selected weight among nonzero predictions. To do so enumerate the proper spans of subsets of the selected rows of size at most the number of columns, minimizing the weight outside the span. Every zero set of a nonzero prediction is one of these intersections with a proper span. Conversely every proper span is contained in a hyperplane, so minimization is exact. A zero-dimensional column space passes automatically. Require this selected minimum to be at least $3\Delta/4$. Every matrix of minimum nonzero column support at least $\Delta-\beta$ passes, and every passing matrix has minimum nonzero column support greater than $\Delta/2$.

## 3. Obtaining a candidate

Fix one explanation. Outside its exceptional set call a site light if its row has at most $h$ discrepancies away from that set. The light set $U$ misses at most $\beta$ sites. Set
$$
 t=p+sh\le\Delta/64.
$$
For any at most $s$ light rows the union of their erroneous positions has size at most $t$. The exceptional columns are charged only once.

Start with no pivot rows and test each row for being a combination of the observed pivots with tolerance $t$ by Section 2. If there are failed tests pick a uniformly random failed row as a new pivot. Repeat until there are no failures or $r$ pivots have been selected. Exclude current pivots from testing.

As long as the pivots are light and their ideal rows independent, every nonzero prediction in this test has support at least $\Delta-t$. A light row passes exactly when its ideal belongs to the pivot span. An ideal relation gives a fit within tolerance and a false relation would have ideal weight at most $2t$. Before the true rank is reached at least $\Delta$ ideal rows lie outside the span. Indeed a functional killing the span but nonzero on the full ideal row space gives a nonzero column combination of $L$. Therefore at least $\Delta-\beta$ light rows fail, with at most $\beta$ other failures. Once the true rank is reached, there might **still** be failures among nonlight rows. For that reason try the following candidate test at **every prefix** of the pivot sequence, including the empty one. With probability at least $(1-\beta/\Delta)^r$ the true rank is reached along a light independent prefix unless a valid candidate has already passed.

For a prefix of length $j$, fit every row to these pivots at tolerance $t$, forming a coefficient matrix $C$ with identity pivot rows and zero rows on failure. In a light independent prefix of the true rank, on $U$ these are the true coefficients. The matrix of true coefficients has column space equal to that of $L$, since the ideal pivot rows are independent. Thus $C$ then has minimum nonzero prediction weight at least $\Delta-\beta$.

Fit each observed pivot column to $C$ with tolerance $t+\beta$. Use the resulting vectors as columns of a $j$ by $j$ matrix $B$. Skip a prefix on failure or nonsymmetry. For the good full prefix the true pivot principal matrix satisfies the tests by the coefficient description, and every returned coefficient is then unique. It follows that $T=CBC^{\mathsf T}$ agrees with $L$ on $U\times U$. To see the factorization, express the ideal rows in the pivot rows and use symmetry to express the columns by the same coefficients. The ideal pivot principal matrix is invertible when $j>0$ because the resulting product has rank $j$. Consequently the good candidate passes the spread test of Section 2.

## 4. The fractional certificate and rank

For each candidate require the spread test. Also solve the following rational linear feasibility system with variables in $[0,1]$:
$$
 \sum_i z_i\le\beta,\qquad \sum_j f_{ij}\le h\ \ (i\in[n]),\qquad
 z_i+z_j+f_{ij}\ge1\quad\text{whenever }A_{ij}\ne T_{ij}.
$$
The good candidate passes by taking $z$ to indicate sites outside $U$ and $f$ to indicate residual errors within $U$. Thus the search can restart on failure and has the claimed expected cost.

For **any** passing candidate let $H=\{i:z_i<1/3\}$. At most $3\beta$ sites have been dropped and each row on $H\times H$ has at most $3h$ residual discrepancies. On $G=H\cap U$, losing at most $4\beta$ sites in total, $T$ and $L$ therefore differ in at most $4h$ entries per row. We prove they agree there and have equal global rank.

Deleting fewer than the minimum nonzero row support of a symmetric matrix from both dimensions preserves rank. Indeed the retained columns still span, and restricting their span to the retained coordinates is injective. The new minimum nonzero support loses at most the number of deleted sites. Hence both restrictions here have minimum nonzero support greater than $\Delta/2-4\beta>4sh$ and preserve rank. On any set of at most $s$ rows a linear relation in either restriction holds in the other, since otherwise the discrepancy of the relation would be nonzero with support at most $4sh$. Both ranks are at most $r$. A row basis in one restriction is thus independent in the other, and every remaining row has the identical expression in that basis. This gives equal column spaces via the shared coefficient matrix. Every column difference has weight at most $4h$ by symmetry and belongs to that common space. It must vanish.

## 5. Returning the sharper square

Factor $T=PJP^{\mathsf T}$ with $P$ a basis matrix of its column space. A left inverse $D$ gives $J=DTD^{\mathsf T}$, which is invertible in positive rank. Since $P_G$ has full column rank and the two matrices agree on $G$, we can write $L=QJQ^{\mathsf T}$ with $Q_G=P_G$. Indeed express each row restricted to $G$ uniquely as $q_iJP_G^{\mathsf T}$ using that the principal restriction has full global rank. The resulting $Q$ spans the column space of $L$. Both products agree on columns in $G$ and by symmetry on rows in $G$, and restriction to $G$ is injective on this column space. This proves the factorization.

Fit every observed row on $H$ to $xJP_H^{\mathsf T}$ with tolerance $3\Delta/8$, using Section 2 and zero coefficients on failure. Its design has minimum nonzero prediction weight at least $\Delta-4\beta>3\Delta/4$ from $G$. Every site outside the exceptional set with at most $\Delta/3$ errors away from that set has a correct fit, since $\Delta/3+p+\beta\le3\Delta/8$. The returned coefficients $X$ therefore agree with $Q$ except at most $p+3m/\Delta$ sites. Output $XJX^{\mathsf T}$. All light coefficients are correct, so rank is preserved. For rank zero the same reasoning uses the unique empty coefficient. This analysis works for every explanation of the same input, regardless of how the passing prefix was obtained.

For the deterministic variant perform $\beta+1$ trials, each using only rows not chosen as pivots in earlier trials for the selection step. Use arbitrary fixed order for failed tests. Still fit all rows when testing a candidate. The final pivot sets are disjoint, so one trial has only light pivots. At most $r\beta$ rows are excluded beforehand. As long as the true rank is not reached there are at least $\Delta-\beta-r\beta>0$ eligible light failures. Thus one tested prefix suffices. The complexity follows from the cost in Section 2, ordinary rational linear programming and at most polynomially many trials besides the restart factor. $\square$

## 6. Matching order of the breakdown scale

Take the two symmetric projections with one sign reversed from [Sharp deterministic recovery, Section 4](../SharpSpreadThreshold/SpreadThreshold29.md). Explicitly let $V$ be an $r$ by $2r$ Vandermonde array on distinct rational arguments, $P=V^{\mathsf T}(VV^{\mathsf T})^{-1}V$, and use $P$ and $P-I$. Both have rank $r$ and minimum support $s=r+1$, by the root bound and independence of every $r$ columns of $V$. Replace each entry by a constant square of even side $u$. The new support bound is $\Delta=su$.

The ideals differ exactly on $2r$ diagonal blocks of side $u$. In half these blocks use the first ideal for the observation, and in the other half use the second. Either ideal incurs $m=ru^2\le\Delta^2/s$ errors with $p=0$. Every site has different diagonal values in the two ideals. Thus any common reconstruction must delete at least $ru$ sites for one explanation. Since $m/\Delta=ru/s$, no universal constant in front of $m/\Delta$ works throughout this larger range. This establishes the order of the breakdown scale.

Even in the admissible range the deletion rate itself cannot be improved in order. Take the all-ones matrix of order $\Delta$ and another ideal $vv^{\mathsf T}$ with $v$ one except for $z$ entries equal to two. The common all-ones observation permits either $p=z,m=0$ or $p=0,m=2z\Delta$, and the diagonal forces one deletion cost to be at least $z/2$. Both choices satisfy the hypotheses for sufficiently small positive $z/\Delta$ at fixed rank bound one.
